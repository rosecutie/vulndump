-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Workspace = game:GetService("Workspace");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local AssetAudio = require(script_Parent.AssetAudio);
local AssetImages = require(script_Parent.AssetImages);
local GameAudio = require(script_Parent.GameAudio);
local LazySkeletonConfig = require(script_Parent.LazySkeletonConfig);
local u1 = {};
local u2 = AssetImages.Get(LazySkeletonConfig.BATTLE_SHEET);
local u3 = AssetImages.Get(LazySkeletonConfig.BUTTONS_SHEET);
local u4 = AssetImages.Get(LazySkeletonConfig.TARGET_SHEET);
local u5 = AssetImages.Get(LazySkeletonConfig.FX_SHEET);
local Font_fromEnum_ret = Font.fromEnum(Enum.Font.Arcade);
local Font_fromEnum_ret2 = Font.fromEnum(Enum.Font.Cartoon);
local Color3_new_ret = Color3.new(0, 0, 0);
local Color3_new_ret2 = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(12, 16, 24);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 0);
local Color3_fromRGB_ret3 = Color3.fromRGB(74, 232, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(210, 34, 42);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 255, 0);
local Color3_fromRGB_ret6 = Color3.fromRGB(200, 62, 230);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 42, 48);
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 34, 46);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 16, 28);
local Color3_fromRGB_ret10 = Color3.fromRGB(118, 242, 166);
local Color3_fromRGB_ret11 = Color3.fromRGB(172, 184, 198);
local u6 = {
    [0] = 1,
    [1] = 0,
    [2] = -1,
    [3] = 0
};
local u7 = {
    [0] = 0,
    [1] = 1,
    [2] = 0,
    [3] = -1
};
local u8 = {
    [0] = 270,
    [1] = 0,
    [2] = 90,
    [3] = 180
};
local u9 = nil;

function u1.IsOpen() -- Line: 98
    -- upvalues: u9 (ref)
    return u9 ~= nil;
end;

function u1.DeliverReward(p10: table) -- Line: 102
    -- upvalues: u9 (ref)
    if u9 and u9.onReward then
        u9.onReward(p10);
    end;
end;

local u11 = { 2, 2, 14, -1, 9, -1, 8, 7, 5, -1, 2, 5, 7, -1, 0, 0, 0, 0, 14, -1, 9, -1, 8, 7, 5, -1, 2, 5, 7, -1, 10, -1 };
local u12 = { 2, -1, 2, -1, 2, -1, 2, -1, 0, -1, 0, -1, 0, -1, 0, -1, 10, -1, 10, -1, 10, -1, 10, -1, 9, -1, 9, -1, 10, -1, 12, -1 };

local function makePool(p13: string, p14: string, p15: number, p16: number, p17: number, p18: string?, p19: boolean) -- Line: 150
    -- upvalues: SoundService (copy)
    local v20 = {};

    for i = 1, p16 do
        local Sound = Instance.new("Sound");
        Sound.Name = "LazySkel_" .. p13 .. tostring(i);
        Sound.SoundId = p14;
        Sound.Volume = p15;

        if p19 then
            Sound.Parent = SoundService;
        end;

        table.insert(v20, Sound);
        local _ = i;
    end;

    return {
        nextIdx = 1,
        fallback = false,
        sounds = v20,
        fallbackKey = p18,
        pitchJitter = p17
    };
end;

local function makeAudioRig(p21: userdata?) -- Line: 169
    -- upvalues: RunService (copy), makePool (copy), LazySkeletonConfig (copy), SoundService (copy), u2 (copy), u3 (copy), u4 (copy), u5 (copy), ContentProvider (copy), GameAudio (copy), AssetAudio (copy), u11 (copy), u12 (copy)
    local u22 = RunService:IsRunning();
    local u23 = {
        voice = makePool("Voice", LazySkeletonConfig.VOICE_ID, 0.42, 4, 0.04, nil, u22),
        charge = makePool("Charge", LazySkeletonConfig.BLASTER_CHARGE_ID, 0.46, 6, 0.04, "PowerNode", u22),
        shoot = makePool("Shoot", LazySkeletonConfig.BLASTER_SHOOT_ID, 0.52, 6, 0.04, "Laser", u22),
        hurt = makePool("Hurt", LazySkeletonConfig.HURT_ID, 0.56, 4, 0.03, "BattleDamage", u22)
    };
    local DEATH_ID = LazySkeletonConfig.DEATH_ID;
    local v24 = {};
    local Sound = Instance.new("Sound");
    Sound.Name = "LazySkel_" .. "Death" .. tostring(1);
    Sound.SoundId = DEATH_ID;
    Sound.Volume = 0.65;

    if u22 then
        Sound.Parent = SoundService;
    end;

    table.insert(v24, Sound);
    u23.death = {
        nextIdx = 1,
        fallback = false,
        fallbackKey = "BattleBreak",
        pitchJitter = 0,
        sounds = v24
    };
    u23.slash = makePool("Slash", LazySkeletonConfig.SLASH_ID, 0.62, 2, 0.02, "BattleAttack", u22);
    local ENCOUNTER_ID = LazySkeletonConfig.ENCOUNTER_ID;
    local v25 = {};
    local Sound2 = Instance.new("Sound");
    Sound2.Name = "LazySkel_" .. "Encounter" .. tostring(1);
    Sound2.SoundId = ENCOUNTER_ID;
    Sound2.Volume = 0.64;

    if u22 then
        Sound2.Parent = SoundService;
    end;

    table.insert(v25, Sound2);
    u23.encounter = {
        nextIdx = 1,
        fallback = false,
        fallbackKey = "BattleSelect",
        pitchJitter = 0,
        sounds = v25
    };
    u23.flash = makePool("Flash", LazySkeletonConfig.FLASH_ID, 0.56, 2, 0.02, "BattleSelect", u22);
    u23.slam = makePool("Slam", LazySkeletonConfig.SLAM_ID, 0.64, 3, 0.03, "BattleImpact", u22);
    u23.ding = makePool("Ding", LazySkeletonConfig.DING_ID, 0.5, 3, 0.02, "BattleHover", u22);
    u23.heal = makePool("Heal", LazySkeletonConfig.HEAL_ID, 0.58, 2, 0, "BattleHeal", u22);
    u23.select = makePool("Select", LazySkeletonConfig.SELECT_ID, 0.52, 2, 0, "BattleSelect", u22);
    u23.hover = makePool("Hover", LazySkeletonConfig.HOVER_ID, 0.42, 3, 0, "BattleHover", u22);
    local v26 = {};

    for i = 1, 6 do
        local Sound3 = Instance.new("Sound");
        Sound3.Name = "LazySkelSynth" .. tostring(i);
        Sound3.Volume = 0.24;
        Sound3:SetAttribute("Music", true);
        Sound3:SetAttribute("ScreenMusic", true);

        if u22 then
            Sound3.Parent = SoundService;
        end;

        table.insert(v26, Sound3);
        local _ = i;
    end;

    local u27 = {
        destroyed = false,
        preloadDone = false,
        theme = nil,
        synthActive = false,
        synthStep = 0,
        synthAcc = 0,
        synthNext = 1,
        musicMuted = false,
        lastHurtAt = 0,
        pools = u23,
        synthPool = v26,
        playerGui = p21,

        Play = function() -- Line: 211, Name: Play
        end,

        PlayHurt = function() -- Line: 212, Name: PlayHurt
        end,

        StartMusic = function() -- Line: 213, Name: StartMusic
        end,

        StopMusic = function() -- Line: 214, Name: StopMusic
        end,

        SetMusicMuted = function() -- Line: 215, Name: SetMusicMuted
        end,

        StepMusic = function() -- Line: 216, Name: StepMusic
        end,

        Destroy = function() -- Line: 217, Name: Destroy
        end
    };

    if u22 then
        task.spawn(function() -- Line: 221
            -- upvalues: u2 (ref), u3 (ref), u4 (ref), u5 (ref), u23 (copy), ContentProvider (ref), u27 (copy)
            local u28 = {
                u2,
                u3,
                u4,
                u5
            };

            for _, v in pairs(u23) do
                for _, v2 in ipairs(v.sounds) do
                    table.insert(u28, v2);
                end;
            end;

            pcall(function() -- Line: 228
                -- upvalues: ContentProvider (ref), u28 (copy)
                ContentProvider:PreloadAsync(u28);
            end);

            if u27.destroyed then
                return;
            end;

            u27.preloadDone = true;

            for _, v in pairs(u23) do
                local v29 = v.sounds[1];

                if v29 and (not v29.IsLoaded or v29.TimeLength <= 0.005) then
                    v.fallback = true;
                end;
            end;
        end);
    end;

    function u27.Play(p30: table, p31: string) -- Line: 240
        -- upvalues: u22 (copy), GameAudio (ref), AssetAudio (ref)
        if not u22 or p30.destroyed then
            return;
        end;

        local v32 = p30.pools[p31];

        if not v32 then
            return;
        end;

        local v33 = v32.sounds[v32.nextIdx];
        v32.nextIdx = v32.nextIdx % #v32.sounds + 1;

        if v32.fallback or not v33.IsLoaded and p30.preloadDone then
            if v32.fallbackKey then
                GameAudio.Play(v32.fallbackKey);

                return;
            end;

            local v34 = p31 == "voice" and AssetAudio.Note("bass", 4);

            if v34 then
                local v35 = p30.synthPool[p30.synthNext];
                p30.synthNext = p30.synthNext % #p30.synthPool + 1;
                v35.SoundId = v34;
                v35.Volume = 0.24;
                v35.PlaybackSpeed = 1.45 + math.random() * 0.08;
                v35.TimePosition = 0;
                v35:Play();
            end;

            return;
        end;

        local pitchJitter = v32.pitchJitter;
        v33.PlaybackSpeed = pitchJitter <= 0 and 1 or 1 - pitchJitter + math.random() * pitchJitter * 2;
        v33.TimePosition = 0;
        v33:Play();
    end;

    function u27.PlayHurt(p36) -- Line: 267
        -- upvalues: u22 (copy)
        if not u22 or p36.destroyed then
            return;
        end;

        local os_clock_ret = os.clock();

        if os_clock_ret - p36.lastHurtAt < 0.056 then
            return;
        end;

        p36.lastHurtAt = os_clock_ret;
        p36:Play("hurt");
    end;

    function u27.StartMusic(u37) -- Line: 275
        -- upvalues: u22 (copy), LazySkeletonConfig (ref), SoundService (ref)
        if not u22 or (u37.destroyed or u37.theme) then
            return;
        end;

        if u37.playerGui then
            u37.playerGui:SetAttribute("ScreenMusic", true);
        end;

        local Sound3 = Instance.new("Sound");
        Sound3.Name = "LazySkeletonTheme";
        Sound3.SoundId = LazySkeletonConfig.THEME_ID;
        Sound3.Looped = true;
        Sound3.Volume = u37.musicMuted and 0 or 0.48;
        Sound3:SetAttribute("Music", true);
        Sound3:SetAttribute("ScreenMusic", true);
        Sound3.Parent = SoundService;
        u37.theme = Sound3;
        Sound3:Play();
        task.delay(2.5, function() -- Line: 291
            -- upvalues: u37 (copy), Sound3 (copy)
            if u37.destroyed or (u37.theme ~= Sound3 or not Sound3.Parent) then
                return;
            end;

            if not Sound3.IsLoaded or Sound3.TimeLength <= 0.1 then
                u37.synthActive = true;
            end;
        end);
    end;

    function u27.StopMusic(p38) -- Line: 299
        p38.synthActive = false;

        if p38.theme then
            p38.theme:Stop();
            p38.theme:Destroy();
            p38.theme = nil;
        end;
    end;

    function u27.SetMusicMuted(p39: table, p40: boolean) -- Line: 308
        p39.musicMuted = p40;

        if p39.theme then
            p39.theme.Volume = p40 and 0 or 0.48;
        end;
    end;

    function u27.StepMusic(p41: table, p42: number) -- Line: 315
        -- upvalues: u22 (copy), u11 (ref), AssetAudio (ref), u12 (ref)
        if not p41.synthActive or (p41.musicMuted or (not u22 or p41.destroyed)) then
            return;
        end;

        p41.synthAcc = p41.synthAcc + p42;

        while p41.synthAcc >= 0.09615384615384616 do
            p41.synthAcc = p41.synthAcc - 0.09615384615384616;
            p41.synthStep = p41.synthStep % #u11 + 1;
            local v43 = u11[p41.synthStep];

            if v43 >= 0 then
                local v44, v45 = AssetAudio.Note("electric_guitar", v43);

                if v44 then
                    local v46 = p41.synthPool[p41.synthNext];
                    p41.synthNext = p41.synthNext % #p41.synthPool + 1;
                    v46.SoundId = v44;
                    v46.Volume = 0.22;
                    v46.PlaybackSpeed = 2 ^ ((v43 - v45) / 12);
                    v46.TimePosition = 0;
                    v46:Play();
                end;
            end;

            local v47 = u12[p41.synthStep];

            if v47 >= 0 then
                local v48, v49 = AssetAudio.Note("bass", v47);

                if v48 then
                    local v50 = p41.synthPool[p41.synthNext];
                    p41.synthNext = p41.synthNext % #p41.synthPool + 1;
                    v50.SoundId = v48;
                    v50.Volume = 0.25;
                    v50.PlaybackSpeed = 2 ^ ((v47 - v49) / 12);
                    v50.TimePosition = 0;
                    v50:Play();
                end;
            end;
        end;
    end;

    function u27.Destroy(p51) -- Line: 351
        p51.destroyed = true;
        p51:StopMusic();

        if p51.playerGui then
            p51.playerGui:SetAttribute("ScreenMusic", nil);
        end;

        for _, v in pairs(p51.pools) do
            for _, v2 in ipairs(v.sounds) do
                v2:Stop();
                v2:Destroy();
            end;
        end;

        for _, v in ipairs(p51.synthPool) do
            v:Stop();
            v:Destroy();
        end;
    end;

    return u27;
end;

local function makeBox(p52: userdata, p53: string, p54, p55, p56: number, p57: number) -- Line: 375
    local Frame = Instance.new("Frame");
    Frame.Name = p53;
    Frame.BackgroundColor3 = p54;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p57;
    Frame.Parent = p52;

    if p56 > 0 then
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = p55;
        UIStroke.Thickness = p56;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter;
        UIStroke.Parent = Frame;
    end;

    return Frame;
end;

local function makeSprite(p58: userdata, p59: string, p60: string, p61, p62, p63: number) -- Line: 393
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p59;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = p60;
    ImageLabel.ImageRectOffset = p61;
    ImageLabel.ImageRectSize = p62;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p63;
    ImageLabel.Parent = p58;

    return ImageLabel;
end;

local function makeLabel(p64: userdata, p65: string, p66: string, p67: userdata, p68: number, p69, p70: number) -- Line: 406
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p65;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p67;
    TextLabel.TextSize = p68;
    TextLabel.TextColor3 = p69;
    TextLabel.Text = p66;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.ZIndex = p70;
    TextLabel.Parent = p64;

    return TextLabel;
end;

local function setPose(p71: userdata, p72: string) -- Line: 422
    -- upvalues: LazySkeletonConfig (copy)
    p71.ImageRectOffset = LazySkeletonConfig.POSES[p72] or LazySkeletonConfig.POSES.idle1;
    p71.ImageRectSize = LazySkeletonConfig.CELL;
end;

local function buildUiTree(p73: userdata, p74: userdata) -- Line: 505
    -- upvalues: Color3_new_ret (copy), u5 (copy), LazySkeletonConfig (copy), u2 (copy), Font_fromEnum_ret2 (copy), Color3_fromRGB_ret3 (copy), u4 (copy), Color3_fromRGB_ret7 (copy), Color3_new_ret2 (copy), Color3_fromRGB_ret (copy), Font_fromEnum_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), u3 (copy), Color3_fromRGB_ret11 (copy), InventoryChrome (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "LazySkeletonBattleGui";
    ScreenGui.DisplayOrder = 84;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
    ScreenGui:SetAttribute("TransientModal", true);
    ScreenGui.Parent = p74;
    local Frame = Instance.new("Frame");
    Frame.Name = "StageRoot";
    Frame.BackgroundColor3 = Color3_new_ret;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 1;
    Frame.Parent = ScreenGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "BlackoutCurtain";
    Frame2.BackgroundColor3 = Color3_new_ret;
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 36;
    Frame2.Visible = false;
    Frame2.Parent = Frame;
    local redSoul = LazySkeletonConfig.FX.redSoul;
    local FX_CELL = LazySkeletonConfig.FX_CELL;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "IntroTopianHeart";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u5;
    ImageLabel.ImageRectOffset = redSoul;
    ImageLabel.ImageRectSize = FX_CELL;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 60;
    ImageLabel.Parent = Frame;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Size = UDim2.fromOffset(26, 26);
    ImageLabel.Visible = false;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Stage640x480";
    Frame3.BackgroundTransparency = 1;
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.5);
    Frame3.Size = UDim2.fromOffset(640, 480);
    Frame3.ZIndex = 2;
    Frame3.Visible = false;
    Frame3.Parent = Frame;
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "StageScale";
    UIScale.Scale = 1;
    UIScale.Parent = Frame3;
    local idle1 = LazySkeletonConfig.POSES.idle1;
    local CELL = LazySkeletonConfig.CELL;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "SkeletonBoss";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = u2;
    ImageLabel2.ImageRectOffset = idle1;
    ImageLabel2.ImageRectSize = CELL;
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = 6;
    ImageLabel2.Parent = Frame3;
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Position = UDim2.fromOffset(320, 140);
    ImageLabel2.Size = UDim2.fromOffset(146, 146);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "SweatDrop";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_fromEnum_ret2;
    TextLabel.TextSize = 22;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.Text = ";;";
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = Frame3;
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.Position = UDim2.fromOffset(362, 102);
    TextLabel.Size = UDim2.fromOffset(30, 30);
    TextLabel.Visible = false;
    local v75 = LazySkeletonConfig.SLASH_FRAMES[1];
    local CELL2 = LazySkeletonConfig.CELL;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "SlashArc";
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Image = u4;
    ImageLabel3.ImageRectOffset = v75;
    ImageLabel3.ImageRectSize = CELL2;
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel3.ZIndex = 14;
    ImageLabel3.Parent = Frame3;
    ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel3.Position = UDim2.fromOffset(320, 140);
    ImageLabel3.Size = UDim2.fromOffset(128, 128);
    ImageLabel3.Visible = false;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "MissLabel";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = Font_fromEnum_ret2;
    TextLabel2.TextSize = 38;
    TextLabel2.TextColor3 = Color3_fromRGB_ret7;
    TextLabel2.Text = "MISS";
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel2.TextWrapped = true;
    TextLabel2.ZIndex = 15;
    TextLabel2.Parent = Frame3;
    TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel2.Position = UDim2.fromOffset(320, 74);
    TextLabel2.Size = UDim2.fromOffset(160, 48);
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.Visible = false;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_new_ret;
    UIStroke.Thickness = 2;
    UIStroke.Parent = TextLabel2;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "SpeechBubble";
    Frame4.BackgroundColor3 = Color3_new_ret2;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 12;
    Frame4.Parent = Frame3;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_fromRGB_ret;
    UIStroke2.Thickness = 2;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.LineJoinMode = Enum.LineJoinMode.Miter;
    UIStroke2.Parent = Frame4;
    Frame4.AnchorPoint = Vector2.new(0, 0.5);
    Frame4.Position = UDim2.fromOffset(406, 128);
    Frame4.Size = UDim2.fromOffset(212, 118);
    Frame4.Visible = false;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Tail";
    Frame5.BackgroundColor3 = Color3_new_ret2;
    Frame5.BorderSizePixel = 0;
    Frame5.Rotation = 45;
    Frame5.Size = UDim2.fromOffset(14, 14);
    Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame5.Position = UDim2.new(0, -1, 0.5, 0);
    Frame5.ZIndex = 11;
    Frame5.Parent = Frame4;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "BubbleText";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = Font_fromEnum_ret2;
    TextLabel3.TextSize = 18;
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.Text = "";
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel3.TextWrapped = true;
    TextLabel3.ZIndex = 13;
    TextLabel3.Parent = Frame4;
    TextLabel3.Position = UDim2.fromOffset(12, 8);
    TextLabel3.Size = UDim2.new(1, -22, 1, -16);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "ArenaBox";
    Frame6.BackgroundColor3 = Color3_new_ret;
    Frame6.BorderSizePixel = 0;
    Frame6.ZIndex = 6;
    Frame6.Parent = Frame3;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.Color = Color3_new_ret2;
    UIStroke3.Thickness = 5;
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke3.LineJoinMode = Enum.LineJoinMode.Miter;
    UIStroke3.Parent = Frame6;
    Frame6.Position = UDim2.fromOffset(32, 250);
    Frame6.Size = UDim2.fromOffset(576, 140);
    Frame6.ClipsDescendants = true;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "BlasterLayer";
    Frame7.BackgroundTransparency = 1;
    Frame7.Position = UDim2.fromOffset(0, 0);
    Frame7.Size = UDim2.fromOffset(640, 480);
    Frame7.ClipsDescendants = false;
    Frame7.ZIndex = 18;
    Frame7.Parent = Frame3;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "NarratorWrap";
    Frame8.BackgroundTransparency = 1;
    Frame8.Position = UDim2.fromOffset(22, 18);
    Frame8.Size = UDim2.new(1, -44, 1, -30);
    Frame8.Visible = false;
    Frame8.ZIndex = 8;
    Frame8.Parent = Frame6;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Star";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = Font_fromEnum_ret;
    TextLabel4.TextSize = 18;
    TextLabel4.TextColor3 = Color3_new_ret2;
    TextLabel4.Text = "*";
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel4.TextWrapped = true;
    TextLabel4.ZIndex = 8;
    TextLabel4.Parent = Frame8;
    TextLabel4.Position = UDim2.fromOffset(0, 1);
    TextLabel4.Size = UDim2.fromOffset(24, 28);
    TextLabel4.TextWrapped = false;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Body";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = Font_fromEnum_ret;
    TextLabel5.TextSize = 18;
    TextLabel5.TextColor3 = Color3_new_ret2;
    TextLabel5.Text = "";
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel5.TextWrapped = true;
    TextLabel5.ZIndex = 8;
    TextLabel5.Parent = Frame8;
    TextLabel5.Position = UDim2.fromOffset(28, 0);
    TextLabel5.Size = UDim2.new(1, -28, 1, 0);
    TextLabel5.LineHeight = 1.45;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "SubMenu";
    Frame9.BackgroundTransparency = 1;
    Frame9.Position = UDim2.fromOffset(18, 12);
    Frame9.Size = UDim2.new(1, -36, 1, -22);
    Frame9.Visible = false;
    Frame9.ZIndex = 9;
    Frame9.Parent = Frame6;
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "FightBar";
    Frame10.BackgroundTransparency = 1;
    Frame10.Size = UDim2.fromScale(1, 1);
    Frame10.Visible = false;
    Frame10.ZIndex = 10;
    Frame10.Parent = Frame6;
    local TARGET_RECT = LazySkeletonConfig.TARGET_RECT;
    local TARGET_SIZE = LazySkeletonConfig.TARGET_SIZE;
    local ImageLabel4 = Instance.new("ImageLabel");
    ImageLabel4.Name = "EyeReticle";
    ImageLabel4.BackgroundTransparency = 1;
    ImageLabel4.Image = u4;
    ImageLabel4.ImageRectOffset = TARGET_RECT;
    ImageLabel4.ImageRectSize = TARGET_SIZE;
    ImageLabel4.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel4.ZIndex = 11;
    ImageLabel4.Parent = Frame10;
    ImageLabel4.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel4.Position = UDim2.fromScale(0.5, 0.45);
    ImageLabel4.Size = UDim2.fromOffset(512, 108);
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "SweepCursor";
    Frame11.BackgroundColor3 = Color3_new_ret2;
    Frame11.BorderSizePixel = 0;
    Frame11.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame11.Position = UDim2.new(0.05, 0, 0.5, 0);
    Frame11.Size = UDim2.new(0, 10, 1, 12);
    Frame11.ZIndex = 13;
    Frame11.Parent = ImageLabel4;
    local UIStroke4 = Instance.new("UIStroke");
    UIStroke4.Color = Color3_new_ret;
    UIStroke4.Thickness = 2;
    UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke4.LineJoinMode = Enum.LineJoinMode.Miter;
    UIStroke4.Parent = Frame11;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "FightHint";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = Font_fromEnum_ret;
    TextLabel6.TextSize = 11;
    TextLabel6.TextColor3 = Color3_fromRGB_ret2;
    TextLabel6.Text = "PRESS SPACE / Z OR TAP TO STRIKE!";
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel6.TextWrapped = true;
    TextLabel6.ZIndex = 12;
    TextLabel6.Parent = Frame10;
    TextLabel6.AnchorPoint = Vector2.new(0.5, 1);
    TextLabel6.Position = UDim2.new(0.5, 0, 1, -4);
    TextLabel6.Size = UDim2.new(0.96, 0, 0, 16);
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
    local Frame12 = Instance.new("Frame");
    Frame12.Name = "Bullets";
    Frame12.BackgroundTransparency = 1;
    Frame12.Size = UDim2.fromScale(1, 1);
    Frame12.ZIndex = 10;
    Frame12.Parent = Frame6;
    local redSoul2 = LazySkeletonConfig.FX.redSoul;
    local FX_CELL2 = LazySkeletonConfig.FX_CELL;
    local ImageLabel5 = Instance.new("ImageLabel");
    ImageLabel5.Name = "Soul";
    ImageLabel5.BackgroundTransparency = 1;
    ImageLabel5.Image = u5;
    ImageLabel5.ImageRectOffset = redSoul2;
    ImageLabel5.ImageRectSize = FX_CELL2;
    ImageLabel5.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel5.ZIndex = 16;
    ImageLabel5.Parent = Frame6;
    ImageLabel5.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel5.Size = UDim2.fromOffset(16, 16);
    ImageLabel5.Visible = false;
    local Frame13 = Instance.new("Frame");
    Frame13.Name = "StatusRow";
    Frame13.BackgroundTransparency = 1;
    Frame13.Position = UDim2.fromOffset(32, 398);
    Frame13.Size = UDim2.fromOffset(576, 26);
    Frame13.ZIndex = 8;
    Frame13.Parent = Frame3;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 0);
    UIListLayout.Parent = Frame13;
    local Attribute = p73:GetAttribute("TopianName");
    local string_upper = string.upper;

    if typeof(Attribute) ~= "string" or Attribute == "" then
        Attribute = p73.Name;
    end;

    local v76 = string_upper(Attribute);

    if #v76 > 10 then
        v76 = v76:sub(1, 10);
    end;

    local function makeStat(p77: number, p78: string, p79: string, p80: number) -- Line: 731
        -- upvalues: Font_fromEnum_ret (ref), Color3_new_ret2 (ref), Frame13 (copy)
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = p78;
        TextLabel7.LayoutOrder = p77;
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel7.Size = UDim2.new(0, 0, 1, 0);
        TextLabel7.FontFace = Font_fromEnum_ret;
        TextLabel7.TextSize = 15;
        TextLabel7.TextColor3 = Color3_new_ret2;
        TextLabel7.Text = p79;
        TextLabel7.TextWrapped = false;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel7.ZIndex = 8;
        TextLabel7.Parent = Frame13;

        if p80 > 0 then
            local UIPadding = Instance.new("UIPadding");
            UIPadding.PaddingRight = UDim.new(0, p80);
            UIPadding.Parent = TextLabel7;
        end;

        return TextLabel7;
    end;

    makeStat(1, "Name", v76, 18);
    makeStat(2, "LV", "LV 19", 22);
    makeStat(3, "HpTag", "HP", 10);
    local Frame14 = Instance.new("Frame");
    Frame14.Name = "HpBack";
    Frame14.LayoutOrder = 4;
    Frame14.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame14.BorderSizePixel = 0;
    Frame14.Size = UDim2.fromOffset(112, 21);
    Frame14.ZIndex = 8;
    Frame14.Parent = Frame13;
    local Frame15 = Instance.new("Frame");
    Frame15.Name = "KrFill";
    Frame15.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame15.BorderSizePixel = 0;
    Frame15.Size = UDim2.fromScale(1, 1);
    Frame15.ZIndex = 9;
    Frame15.Parent = Frame14;
    local Frame16 = Instance.new("Frame");
    Frame16.Name = "HpFill";
    Frame16.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame16.BorderSizePixel = 0;
    Frame16.Size = UDim2.fromScale(1, 1);
    Frame16.ZIndex = 10;
    Frame16.Parent = Frame14;
    local Frame17 = Instance.new("Frame");
    Frame17.Name = "BarSpacer";
    Frame17.LayoutOrder = 5;
    Frame17.BackgroundTransparency = 1;
    Frame17.Size = UDim2.fromOffset(10, 1);
    Frame17.Parent = Frame13;
    local v81 = makeStat(6, "KrTag", "KR", 12);
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "HpNum";
    TextLabel7.LayoutOrder = 7;
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel7.Size = UDim2.new(0, 0, 1, 0);
    TextLabel7.FontFace = Font_fromEnum_ret;
    TextLabel7.TextSize = 15;
    TextLabel7.TextColor3 = Color3_new_ret2;
    TextLabel7.Text = "92 / 92";
    TextLabel7.TextWrapped = false;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel7.ZIndex = 8;
    TextLabel7.Parent = Frame13;
    local Frame18 = Instance.new("Frame");
    Frame18.Name = "ActionButtons";
    Frame18.BackgroundTransparency = 1;
    Frame18.Position = UDim2.fromOffset(32, 430);
    Frame18.Size = UDim2.fromOffset(576, 44);
    Frame18.ZIndex = 8;
    Frame18.Parent = Frame3;
    local v82 = { {
            key = "FIGHT",
            x = 0
        }, {
            key = "ACT",
            x = 155
        }, {
            key = "ITEM",
            x = 310
        }, {
            key = "MERCY",
            x = 466
        } };
    local v83 = {};

    for _, v in ipairs(v82) do
        local v84 = LazySkeletonConfig.BTN_COL[v.key] or 0;
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = "Btn_" .. v.key;
        ImageButton.BackgroundTransparency = 1;
        ImageButton.BorderSizePixel = 0;
        ImageButton.Position = UDim2.fromOffset(v.x, -16);
        ImageButton.Size = UDim2.fromOffset(110, 76);
        ImageButton.Image = "";
        ImageButton.AutoButtonColor = false;
        ImageButton.ZIndex = 8;
        ImageButton.Parent = Frame18;
        local Vector2_new_ret = Vector2.new(v84 * LazySkeletonConfig.BTN_CELL.X, 0);
        local BTN_CELL = LazySkeletonConfig.BTN_CELL;
        local ImageLabel6 = Instance.new("ImageLabel");
        ImageLabel6.Name = "Art";
        ImageLabel6.BackgroundTransparency = 1;
        ImageLabel6.Image = u3;
        ImageLabel6.ImageRectOffset = Vector2_new_ret;
        ImageLabel6.ImageRectSize = BTN_CELL;
        ImageLabel6.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel6.ZIndex = 8;
        ImageLabel6.Parent = ImageButton;
        ImageLabel6.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel6.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel6.Size = UDim2.fromOffset(110, 42);
        ImageLabel6.ScaleType = Enum.ScaleType.Stretch;
        table.insert(v83, {
            key = v.key,
            btn = ImageButton,
            art = ImageLabel6
        });
    end;

    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "DodgeHint";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = Font_fromEnum_ret;
    TextLabel8.TextSize = 9;
    TextLabel8.TextColor3 = Color3_fromRGB_ret11;
    TextLabel8.Text = "";
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel8.TextWrapped = true;
    TextLabel8.ZIndex = 20;
    TextLabel8.Parent = Frame3;
    TextLabel8.Position = UDim2.fromOffset(12, 8);
    TextLabel8.Size = UDim2.fromOffset(290, 16);
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel8.TextWrapped = false;
    TextLabel8.Visible = false;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "TouchJump";
    TextButton.AnchorPoint = Vector2.new(1, 1);
    TextButton.Position = UDim2.new(1, -18, 1, -18);
    TextButton.Size = UDim2.fromOffset(96, 62);
    TextButton.BackgroundColor3 = InventoryChrome.ButtonColors.Secondary;
    TextButton.BorderSizePixel = 0;
    TextButton.FontFace = Font_fromEnum_ret;
    TextButton.TextSize = 15;
    TextButton.TextColor3 = InventoryChrome.ButtonColors.Text;
    TextButton.Text = "JUMP";
    TextButton.AutoButtonColor = false;
    TextButton.Visible = false;
    TextButton.ZIndex = 28;
    TextButton.Parent = Frame;
    local UIStroke5 = Instance.new("UIStroke");
    UIStroke5.Color = Color3_fromRGB_ret3;
    UIStroke5.Thickness = 3;
    UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke5.LineJoinMode = Enum.LineJoinMode.Miter;
    UIStroke5.Parent = TextButton;
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "ScreenTap";
    TextButton2.BackgroundTransparency = 1;
    TextButton2.Text = "";
    TextButton2.Size = UDim2.fromScale(1, 1);
    TextButton2.ZIndex = 24;
    TextButton2.Visible = false;
    TextButton2.Parent = Frame;

    return {
        gui = ScreenGui,
        root = Frame,
        blackoutCurtain = Frame2,
        introHeart = ImageLabel,
        stage = Frame3,
        stageScale = UIScale,
        bossSprite = ImageLabel2,
        sweatLbl = TextLabel,
        slashSprite = ImageLabel3,
        missLabel = TextLabel2,
        bubble = Frame4,
        bubbleText = TextLabel3,
        arenaBox = Frame6,
        blasterLayer = Frame7,
        narratorWrap = Frame8,
        narratorBody = TextLabel5,
        subMenuFrame = Frame9,
        fightBarFrame = Frame10,
        fightCursor = Frame11,
        fightCursorStroke = UIStroke4,
        bulletLayer = Frame12,
        soulImg = ImageLabel5,
        hpKrFill = Frame15,
        hpFill = Frame16,
        statusKrTag = v81,
        statusHpNum = TextLabel7,
        actionBtns = v83,
        ACTION_DEFS = v82,
        dodgeHintLbl = TextLabel8,
        touchJumpBtn = TextButton,
        screenTap = TextButton2
    };
end;

function u1.CloseBattle() -- Line: 915
    -- upvalues: u9 (ref)
    if u9 then
        local v85 = u9;
        u9 = nil;
        v85.cleanup();
    end;
end;

function u1.OpenBattle(u86: table) -- Line: 923
    -- upvalues: u1 (copy), Players (copy), makeAudioRig (copy), GuiService (copy), buildUiTree (copy), LazySkeletonConfig (copy), Workspace (copy), u5 (copy), u8 (copy), UserInputService (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret6 (copy), Color3_new_ret2 (copy), u9 (ref), Color3_fromRGB_ret8 (copy), u6 (copy), u7 (copy), Color3_fromRGB_ret10 (copy), u2 (copy), Font_fromEnum_ret (copy), InventoryChrome (copy), Color3_fromRGB_ret2 (copy), RunService (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret7 (copy), Color3_new_ret (copy), TweenService (copy)
    u1.CloseBattle();
    local LocalPlayer = Players.LocalPlayer;
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local u87 = makeAudioRig(PlayerGui);
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local u88 = buildUiTree(LocalPlayer, PlayerGui);
    local Attribute = PlayerGui:GetAttribute("DialogOpen");
    PlayerGui:SetAttribute("DialogOpen", true);
    local u89 = {
        closed = false,
        mode = "encounter",
        turn = 0,
        hp = 92,
        kr = 0,
        krTick = 0,
        hitAcc = 0,
        spareReady = false,
        friendlyCount = 0,
        punIndex = 0,
        apologyIndex = 0,
        missIndex = 0,
        snacksLeft = {},
        selectedAction = 1,
        subSelected = 1,
        subItems = {},
        uiScale = 1,
        stageCenterX = 640,
        stageCenterY = 360,
        curX1 = 32,
        curY1 = 250,
        curX2 = 608,
        curY2 = 390,
        tgtX1 = 32,
        tgtY1 = 250,
        tgtX2 = 608,
        tgtY2 = 390,
        narFull = "",
        narChars = 0,
        narTyping = false,
        narTickClock = 0,
        soulBlue = false,
        gravDir = 1,
        slamming = false,
        slamNonLethal = false,
        soulX = 320,
        soulY = 320,
        soulVx = 0,
        soulVy = 0,
        grounded = false,
        soulMoved = false,
        dragTouch = nil,
        dragLast = nil,
        touchJumpHeld = false,
        bossPose = "idle1",
        bossOffsetX = 0,
        bossOffsetY = 0,
        bossOffsetTargetX = 0,
        bossOffsetTargetY = 0,
        shakeTime = 0,
        shakeMag = 0,
        animClock = 0,
        missFloatT = 0,
        talkFull = "",
        talkLen = 0,
        talkAcc = 0,
        talkDone = false,
        talkAfter = nil,
        talkHold = 0,
        barPos = 0.05,
        barDir = 1,
        barStruck = false,
        slashTimer = 0,
        shatterTimer = 0,
        shatterCracked = false,
        shatterBurst = false,
        shards = {},
        dodgeTime = 0,
        dodgeDur = 8,
        phaseIdx = 0,
        blackoutUntil = 0,
        spawnedEvents = {},
        bones = {},
        platforms = {},
        blasters = {},
        telegraphs = {},
        endingKind = "",
        sentFinish = false,
        rewardBox = nil
    };

    for _, v in ipairs(LazySkeletonConfig.SNACKS) do
        table.insert(u89.snacksLeft, v);
    end;

    local u90 = {};
    local u91 = {};

    local function applyViewportScale() -- Line: 1005
        -- upvalues: Workspace (ref), u88 (copy), u89 (copy)
        local CurrentCamera = Workspace.CurrentCamera;
        local v92;

        if CurrentCamera then
            v92 = CurrentCamera.ViewportSize;
        else
            v92 = Vector2.new(1280, 720);
        end;

        local X = v92.X;
        local Y = v92.Y;
        local v93;

        if X < Y then
            local math_min_ret = math.min((X - 14) / 640, (Y - 130) / 480);
            v93 = math.max(0.46, math_min_ret);
            local math_floor_ret = math.floor((Y - v93 * 480 - 92) * 0.45);
            local v94 = math.max(24, math_floor_ret) + v93 * 480 * 0.5;
            u88.stage.Position = UDim2.fromOffset(math.floor(X * 0.5), (math.floor(v94)));
            u89.stageCenterX = X * 0.5;
            u89.stageCenterY = v94;
            u88.touchJumpBtn.AnchorPoint = Vector2.new(0.5, 1);
            u88.touchJumpBtn.Position = UDim2.new(0.5, 0, 1, -24);
            u88.touchJumpBtn.Size = UDim2.fromOffset(148, 60);
        else
            local math_min_ret = math.min((X - 20) / 640, (Y - 14) / 480);
            v93 = math.max(0.55, math_min_ret);
            u88.stage.Position = UDim2.fromScale(0.5, 0.5);
            u89.stageCenterX = X * 0.5;
            u89.stageCenterY = Y * 0.5;
            u88.touchJumpBtn.AnchorPoint = Vector2.new(1, 1);
            u88.touchJumpBtn.Position = UDim2.new(1, -18, 1, -18);
            u88.touchJumpBtn.Size = UDim2.fromOffset(96, 60);
        end;

        u89.uiScale = v93;
        u88.stageScale.Scale = v93;
    end;

    local function syncArenaFrame() -- Line: 1034
        -- upvalues: u89 (copy), u88 (copy)
        local math_round_ret = math.round(u89.curX1);
        local math_round_ret2 = math.round(u89.curY1);
        local math_round_ret3 = math.round(u89.curX2 - u89.curX1);
        local math_max_ret = math.max(40, math_round_ret3);
        local math_round_ret4 = math.round(u89.curY2 - u89.curY1);
        local math_max_ret2 = math.max(40, math_round_ret4);
        u88.arenaBox.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);
        u88.arenaBox.Size = UDim2.fromOffset(math_max_ret, math_max_ret2);
    end;

    local function resizeArena(p95: number, p96: number, p97: number, p98: number, p99: boolean?) -- Line: 1043
        -- upvalues: u89 (copy), syncArenaFrame (copy)
        u89.tgtX1 = p95;
        u89.tgtY1 = p96;
        u89.tgtX2 = p97;
        u89.tgtY2 = p98;

        if p99 then
            u89.curX1 = p95;
            u89.curY1 = p96;
            u89.curX2 = p97;
            u89.curY2 = p98;
            syncArenaFrame();
        end;
    end;

    local function shake(p100: number, p101: number) -- Line: 1051
        -- upvalues: ReducedMotionEnabled (copy), u89 (copy)
        if ReducedMotionEnabled then
            return;
        end;

        u89.shakeMag = math.max(u89.shakeMag, p100);
        u89.shakeTime = math.max(u89.shakeTime, p101);
    end;

    local function triggerBlackout(p102: number) -- Line: 1057
        -- upvalues: u89 (copy), u88 (copy), u87 (copy)
        u89.blackoutUntil = u89.dodgeTime + p102;
        u88.blackoutCurtain.BackgroundTransparency = 0;
        u88.blackoutCurtain.Visible = true;
        u87:Play("flash");
    end;

    local function setNarratorText(p103: string, p104: boolean?) -- Line: 1064
        -- upvalues: u89 (copy), u88 (copy), ReducedMotionEnabled (copy)
        local string_gsub_ret = string.gsub(p103, "^%*%s*", "");
        u89.narFull = string_gsub_ret;
        u88.narratorBody.Text = string_gsub_ret;
        u88.narratorWrap.Visible = true;

        if p104 or ReducedMotionEnabled then
            u89.narChars = utf8.len(string_gsub_ret) or #string_gsub_ret;
            u89.narTyping = false;
            u88.narratorBody.MaxVisibleGraphemes = -1;

            return;
        end;

        u89.narChars = 0;
        u89.narTyping = true;
        u89.narTickClock = 0;
        u88.narratorBody.MaxVisibleGraphemes = 0;
    end;

    local function setSoulMode(p105: boolean, p106: number?) -- Line: 1081
        -- upvalues: u89 (copy), u88 (copy), u5 (ref), LazySkeletonConfig (ref), u8 (ref), UserInputService (ref), Workspace (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret11 (ref)
        u89.soulBlue = p105;

        if p106 == nil then
            if not p105 then
                u89.gravDir = 1;
            end;
        else
            u89.gravDir = p106;
        end;

        u88.soulImg.Image = u5;
        local v107;

        if p105 then
            v107 = LazySkeletonConfig.FX.blueSoul;
        else
            v107 = LazySkeletonConfig.FX.redSoul;
        end;

        u88.soulImg.ImageRectOffset = v107;
        u88.soulImg.ImageRectSize = LazySkeletonConfig.FX_CELL;
        u88.soulImg.Size = UDim2.fromOffset(16, 16);
        u88.soulImg.Rotation = p105 and (u8[u89.gravDir] or 0) or 0;
        local TouchEnabled = UserInputService.TouchEnabled;

        if not TouchEnabled then
            if Workspace.CurrentCamera == nil then
                TouchEnabled = false;
            else
                TouchEnabled = Workspace.CurrentCamera.ViewportSize.X < 620;
            end;
        end;

        local v108;

        if u89.mode == "dodge" then
            if p105 then
                v108 = TouchEnabled;
            else
                v108 = p105;
            end;
        else
            v108 = false;
        end;

        u88.touchJumpBtn.Visible = v108;

        if u89.mode == "dodge" then
            if p105 then
                u88.dodgeHintLbl.Text = TouchEnabled and "DRAG TO MOVE | TAP JUMP AWAY FROM WALL" or "WASD/ARROWS MOVE | SPACE OR AWAY-KEY TO JUMP";
                u88.dodgeHintLbl.TextColor3 = Color3_fromRGB_ret3;

                return;
            end;

            u88.dodgeHintLbl.Text = TouchEnabled and "DRAG TO DODGE | STAND STILL FOR CYAN" or "WASD / ARROWS TO DODGE | STAND STILL FOR CYAN";
            u88.dodgeHintLbl.TextColor3 = Color3_fromRGB_ret11;
        end;
    end;

    local function teleportSoul(p109: number, p110: number) -- Line: 1106
        -- upvalues: u89 (copy), u88 (copy)
        u89.soulX = math.clamp(p109, u89.curX1 + 8 + 2, u89.curX2 - 8 - 2);
        u89.soulY = math.clamp(p110, u89.curY1 + 8 + 2, u89.curY2 - 8 - 2);
        u89.soulVx = 0;
        u89.soulVy = 0;
        u89.grounded = false;
        u89.slamming = false;
        u88.soulImg.Position = UDim2.fromOffset(math.round(u89.soulX - u89.curX1), (math.round(u89.soulY - u89.curY1)));
    end;

    local function refreshHpUi() -- Line: 1116
        -- upvalues: u89 (copy), u88 (copy), Color3_fromRGB_ret6 (ref), Color3_new_ret2 (ref)
        local math_floor_ret = math.floor(u89.hp + 0.5);
        local math_max_ret = math.max(0, math_floor_ret);
        local math_floor_ret2 = math.floor(u89.kr + 0.5);
        local math_max_ret2 = math.max(0, math_floor_ret2);
        local math_max_ret3 = math.max(0, math_max_ret - math_max_ret2);
        u88.hpKrFill.Size = UDim2.fromScale(math.clamp(math_max_ret / 92, 0, 1), 1);
        u88.hpFill.Size = UDim2.fromScale(math.clamp(math_max_ret3 / 92, 0, 1), 1);
        local v111;

        if math_max_ret2 > 0 then
            v111 = Color3_fromRGB_ret6;
        else
            v111 = Color3_new_ret2;
        end;

        u88.statusKrTag.TextColor3 = v111;
        u88.statusHpNum.Text = string.format("%02d / %02d", math_max_ret, 92);
        u88.statusHpNum.TextColor3 = v111;
    end;

    local function refreshActionButtons() -- Line: 1128
        -- upvalues: u89 (copy), u88 (copy), LazySkeletonConfig (ref)
        local v112 = u89.spareReady or u89.turn >= 8;

        for i, v in ipairs(u88.actionBtns) do
            local v113;

            if u89.mode == "menu" then
                v113 = i == u89.selectedAction;
            else
                v113 = false;
            end;

            local v114;

            if v.key == "MERCY" and v112 then
                v114 = LazySkeletonConfig.BTN_COL.MERCY_GOLD;
            else
                v114 = LazySkeletonConfig.BTN_COL[v.key] or 0;
            end;

            v.art.ImageRectOffset = Vector2.new(v114 * LazySkeletonConfig.BTN_CELL.X, (v113 and 1 or 0) * LazySkeletonConfig.BTN_CELL.Y);
        end;
    end;

    local function clearShards() -- Line: 1140
        -- upvalues: u89 (copy)
        for _, v in ipairs(u89.shards) do
            v.frame:Destroy();
        end;

        table.clear(u89.shards);
    end;

    local function clearDodgeEntities() -- Line: 1145
        -- upvalues: u89 (copy)
        for _, v in ipairs(u89.bones) do
            v.frame:Destroy();
        end;

        table.clear(u89.bones);

        for _, v in ipairs(u89.platforms) do
            v.frame:Destroy();
        end;

        table.clear(u89.platforms);

        for _, v in ipairs(u89.blasters) do
            v.skull:Destroy();
            v.beamOuter:Destroy();
            v.beam:Destroy();
        end;

        table.clear(u89.blasters);

        for _, v in ipairs(u89.telegraphs) do
            v.frame:Destroy();
        end;

        table.clear(u89.telegraphs);

        for _, v in ipairs(u89.shards) do
            v.frame:Destroy();
        end;

        table.clear(u89.shards);
    end;

    local function finishBattle(p115: string) -- Line: 1161
        -- upvalues: u89 (copy), u86 (copy)
        if u89.sentFinish then
            return;
        end;

        u89.sentFinish = true;
        u89.endingKind = p115;
        pcall(u86.onFinish, p115);
    end;

    local function close() -- Line: 1168
        -- upvalues: u89 (copy), u86 (copy), clearDodgeEntities (copy), u87 (copy), u90 (copy), PlayerGui (copy), Attribute (copy), u88 (copy), u9 (ref)
        if u89.closed then
            return;
        end;

        u89.closed = true;

        if not (u89.sentFinish or u89.sentFinish) then
            u89.sentFinish = true;
            u89.endingKind = "flee";
            pcall(u86.onFinish, "flee");
        end;

        clearDodgeEntities();
        u87:Destroy();

        for _, v in ipairs(u90) do
            v:Disconnect();
        end;

        table.clear(u90);
        PlayerGui:SetAttribute("DialogOpen", Attribute);
        u88.gui:Destroy();

        if u9 and u9.gui == u88.gui then
            u9 = nil;
        end;
    end;

    local function spawnTelegraph(p116: number, p117: number, p118: number, p119: number, p120: number, p121: boolean?) -- Line: 1188
        -- upvalues: u89 (copy), Color3_fromRGB_ret8 (ref), u88 (copy), u87 (copy)
        local Frame = Instance.new("Frame");
        Frame.Name = "DangerTelegraph";
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromOffset(math.round(p116 - u89.curX1), (math.round(p117 - u89.curY1)));
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret = math.round(p118);
        local math_max_ret = math.max(6, math_round_ret);
        local math_round_ret2 = math.round(p119);
        Frame.Size = UDim2_fromOffset(math_max_ret, (math.max(6, math_round_ret2)));
        Frame.BackgroundColor3 = Color3_fromRGB_ret8;
        Frame.BackgroundTransparency = 0.62;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 9;
        Frame.Parent = u88.bulletLayer;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = Color3_fromRGB_ret8;
        UIStroke.Thickness = 2;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter;
        UIStroke.Parent = Frame;

        if p121 ~= false then
            u87:Play("ding");
        end;

        table.insert(u89.telegraphs, {
            timer = 0,
            frame = Frame,
            stroke = UIStroke,
            x = p116,
            y = p117,
            w = p118,
            h = p119,
            dur = p120
        });
    end;

    local function spawnBone(p122: number, p123: number, p124: number, p125: number, p126: number, p127: number, p128: boolean, p129: number, p130: number?, p131: number?, p132: number?, p133: number?, p134: number?) -- Line: 1222
        -- upvalues: u88 (copy), Color3_fromRGB_ret3 (ref), Color3_new_ret2 (ref), u5 (ref), LazySkeletonConfig (ref), u89 (copy)
        local Frame = Instance.new("Frame");
        Frame.Name = p128 and "CyanBone" or "WhiteBone";
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Size = UDim2.fromOffset(math.round(p124), (math.round(p125)));
        Frame.BackgroundTransparency = 1;
        Frame.ZIndex = 11;
        Frame.Parent = u88.bulletLayer;
        local v135;

        if p128 then
            v135 = Color3_fromRGB_ret3;
        else
            v135 = Color3_new_ret2;
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Shaft";
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Position = UDim2.fromScale(0.5, 0.5);
        Frame2.BackgroundColor3 = v135;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 11;
        Frame2.Parent = Frame;
        local boneCap = LazySkeletonConfig.FX.boneCap;
        local FX_CELL = LazySkeletonConfig.FX_CELL;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "CapA";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = u5;
        ImageLabel.ImageRectOffset = boneCap;
        ImageLabel.ImageRectSize = FX_CELL;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = 12;
        ImageLabel.Parent = Frame;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.ImageColor3 = v135;
        local boneCap2 = LazySkeletonConfig.FX.boneCap;
        local FX_CELL2 = LazySkeletonConfig.FX_CELL;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "CapB";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = u5;
        ImageLabel2.ImageRectOffset = boneCap2;
        ImageLabel2.ImageRectSize = FX_CELL2;
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.ZIndex = 12;
        ImageLabel2.Parent = Frame;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.ImageColor3 = v135;

        if p125 < p124 then
            local math_round_ret = math.round(p125 * 1.45);
            local math_clamp_ret = math.clamp(math_round_ret, 11, 20);
            local UDim2_new = UDim2.new;
            local v136 = -math.min(8, p124 * 0.2);
            local math_round_ret2 = math.round(p125 * 0.64);
            Frame2.Size = UDim2_new(1, v136, 0, (math.max(5, math_round_ret2)));
            ImageLabel.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
            ImageLabel.Position = UDim2.new(0, 2, 0.5, 0);
            ImageLabel.Rotation = 270;
            ImageLabel2.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
            ImageLabel2.Position = UDim2.new(1, -2, 0.5, 0);
            ImageLabel2.Rotation = 90;
        else
            local math_round_ret = math.round(p124 * 1.45);
            local math_clamp_ret = math.clamp(math_round_ret, 11, 20);
            local UDim2_new = UDim2.new;
            local math_round_ret2 = math.round(p124 * 0.64);
            Frame2.Size = UDim2_new(0, math.max(5, math_round_ret2), 1, -math.min(8, p125 * 0.2));
            ImageLabel.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
            ImageLabel.Position = UDim2.new(0.5, 0, 0, 2);
            ImageLabel2.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
            ImageLabel2.Position = UDim2.new(0.5, 0, 1, -2);
            ImageLabel2.Rotation = 180;
        end;

        local v137 = p130 or 0;
        local v138 = p122 + (p131 or 0);
        local v139 = p123 + (p132 or 0);
        local v140;

        if v137 > 0 then
            v140 = v138;
        else
            v140 = p122;
        end;

        local v141;

        if v137 > 0 then
            v141 = v139;
        else
            v141 = p123;
        end;

        Frame.Position = UDim2.fromOffset(math.round(v140 - u89.curX1), (math.round(v141 - u89.curY1)));
        table.insert(u89.bones, {
            age = 0,
            waveAmp = 0,
            waveFreq = 0,
            wavePhase = 0,
            frame = Frame,
            x = v140,
            y = v141,
            baseX = p122,
            baseY = p123,
            w = p124,
            h = p125,
            vx = p126,
            vy = p127,
            cyan = p128,
            life = p129,
            riseDur = v137,
            riseStartX = v138,
            riseStartY = v139,
            retractAt = p133 or 999,
            retractDur = p134 or 0.08
        });
    end;

    local function spawnWallBoneStab(u142: number, u143: number, p144: number, u145: number, p146: boolean?) -- Line: 1298
        -- upvalues: u89 (copy), spawnTelegraph (copy), ReducedMotionEnabled (copy), spawnBone (copy)
        local tgtX1 = u89.tgtX1;
        local tgtY1 = u89.tgtY1;
        local tgtX2 = u89.tgtX2;
        local tgtY2 = u89.tgtY2;
        local v147 = (tgtX1 + tgtX2) * 0.5;
        local v148 = (tgtY1 + tgtY2) * 0.5;
        local u149 = tgtX2 - tgtX1;
        local u150 = tgtY2 - tgtY1;

        if u142 == 1 then
            spawnTelegraph(v147, tgtY2 - u143 * 0.5, u149 - 6, u143, p144, p146);
        elseif u142 == 3 then
            spawnTelegraph(v147, tgtY1 + u143 * 0.5, u149 - 6, u143, p144, p146);
        elseif u142 == 2 then
            spawnTelegraph(tgtX1 + u143 * 0.5, v148, u143, u150 - 6, p144, p146);
        else
            spawnTelegraph(tgtX2 - u143 * 0.5, v148, u143, u150 - 6, p144, p146);
        end;

        local turn = u89.turn;
        task.delay(p144, function() -- Line: 1313
            -- upvalues: u89 (ref), turn (copy), ReducedMotionEnabled (ref), u145 (copy), u142 (copy), u149 (copy), tgtX1 (copy), tgtY2 (copy), u143 (copy), tgtY1 (copy), spawnBone (ref), u150 (copy), tgtX2 (copy)
            if u89.closed or (u89.mode ~= "dodge" or u89.turn ~= turn) then
                return;
            end;

            if not ReducedMotionEnabled then
                u89.shakeMag = math.max(u89.shakeMag, 5);
                u89.shakeTime = math.max(u89.shakeTime, 0.12);
            end;

            local v151 = u145 + 0.16;

            if u142 == 1 or u142 == 3 then
                local math_floor_ret = math.floor((u149 - 10) / 14);
                local math_max_ret = math.max(1, math_floor_ret);
                local v152 = tgtX1 + (u149 - (math_max_ret - 1) * 14) * 0.5;

                for i = 0, math_max_ret - 1 do
                    local v153;

                    if u142 == 1 then
                        v153 = tgtY2 - u143 * 0.5;
                    else
                        v153 = tgtY1 + u143 * 0.5;
                    end;

                    local v154;

                    if u142 == 1 then
                        v154 = u143 + 8;
                    else
                        v154 = -(u143 + 8);
                    end;

                    spawnBone(v152 + i * 14, v153, 10, u143, 0, 0, false, v151, 0.055, 0, v154, u145 + 0.055, 0.09);
                    local _ = i;
                end;

                return;
            end;

            local math_floor_ret = math.floor((u150 - 10) / 14);
            local math_max_ret = math.max(1, math_floor_ret);
            local v155 = tgtY1 + (u150 - (math_max_ret - 1) * 14) * 0.5;

            for i = 0, math_max_ret - 1 do
                local v156;

                if u142 == 2 then
                    v156 = tgtX1 + u143 * 0.5;
                else
                    v156 = tgtX2 - u143 * 0.5;
                end;

                local v157;

                if u142 == 2 then
                    v157 = -(u143 + 8);
                else
                    v157 = u143 + 8;
                end;

                spawnBone(v156, v155 + i * 14, u143, 10, 0, 0, false, v151, 0.055, v157, 0, u145 + 0.055, 0.09);
                local _ = i;
            end;
        end);
    end;

    local function slamSoul(p158: number, p159: boolean?, p160: number?, p161: number?, p162: number?, p163: boolean?) -- Line: 1342
        -- upvalues: setSoulMode (copy), u89 (copy), u6 (ref), u7 (ref), u88 (copy), LazySkeletonConfig (ref), spawnWallBoneStab (copy)
        setSoulMode(true, p158);
        u89.slamming = true;
        u89.slamNonLethal = p163 == true;
        u89.grounded = false;
        u89.soulVx = u6[p158] * 980;
        u89.soulVy = u7[p158] * 980;
        u89.bossPose = "flare";
        local bossSprite = u88.bossSprite;
        bossSprite.ImageRectOffset = LazySkeletonConfig.POSES.flare or LazySkeletonConfig.POSES.idle1;
        bossSprite.ImageRectSize = LazySkeletonConfig.CELL;
        u89.bossOffsetTargetX = u6[p158] * 26;
        u89.bossOffsetTargetY = u7[p158] * 14;
        task.delay(0.24, function() -- Line: 1353
            -- upvalues: u89 (ref)
            if not u89.closed then
                u89.bossOffsetTargetX = 0;
                u89.bossOffsetTargetY = 0;
            end;
        end);

        if p159 then
            spawnWallBoneStab(p158, p160 or 46, p161 or 0.36, p162 or 0.24, true);
        end;
    end;

    local function spawnPlatform(p164: number, p165: number, p166: number, p167: number, p168: number) -- Line: 1364
        -- upvalues: u88 (copy), Color3_fromRGB_ret10 (ref), Color3_new_ret2 (ref), u89 (copy)
        local bulletLayer = u88.bulletLayer;
        local Frame = Instance.new("Frame");
        Frame.Name = "Platform";
        Frame.BackgroundColor3 = Color3_fromRGB_ret10;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 10;
        Frame.Parent = bulletLayer;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = Color3_new_ret2;
        UIStroke.Thickness = 2;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter;
        UIStroke.Parent = Frame;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromOffset(math.round(p164 - u89.curX1), (math.round(p165 - u89.curY1)));
        Frame.Size = UDim2.fromOffset(math.round(p166), 9);
        table.insert(u89.platforms, {
            h = 9,
            frame = Frame,
            x = p164,
            y = p165,
            w = p166,
            vx = p167,
            life = p168
        });
    end;

    local function spawnBlaster(p169: number, p170: number, p171: number, p172: number, p173: number, p174: number?) -- Line: 1375
        -- upvalues: Color3_fromRGB_ret3 (ref), u88 (copy), Color3_new_ret2 (ref), u2 (ref), LazySkeletonConfig (ref), ReducedMotionEnabled (copy), u87 (copy), u89 (copy)
        local math_rad_ret = math.rad(p171);
        local math_cos_ret = math.cos(math_rad_ret);
        local math_sin_ret = math.sin(math_rad_ret);
        local v175 = p171 - 90;
        local v176 = v175 + (math.random(0, 1) == 0 and -115 or 115);
        local v177 = p174 or 26;
        local v178 = v177 >= 40 and 84 or 62;
        local v179 = p169 + math_cos_ret * 450;
        local v180 = p170 + math_sin_ret * 450;
        local Frame = Instance.new("Frame");
        Frame.Name = "BlasterBeamOuter";
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromOffset(math.round(v179), (math.round(v180)));
        Frame.Size = UDim2.fromOffset(4, 900);
        Frame.Rotation = v175;
        Frame.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame.BackgroundTransparency = 0.72;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 17;
        Frame.Parent = u88.blasterLayer;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "BlasterBeam";
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Position = UDim2.fromOffset(math.round(v179), (math.round(v180)));
        Frame2.Size = UDim2.fromOffset(2, 900);
        Frame2.Rotation = v175;
        Frame2.BackgroundColor3 = Color3_new_ret2;
        Frame2.BackgroundTransparency = 0.78;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 18;
        Frame2.Parent = u88.blasterLayer;
        local blasterLayer = u88.blasterLayer;
        local blasterIdle = LazySkeletonConfig.POSES.blasterIdle;
        local CELL = LazySkeletonConfig.CELL;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "DragonSkull";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = u2;
        ImageLabel.ImageRectOffset = blasterIdle;
        ImageLabel.ImageRectSize = CELL;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = 19;
        ImageLabel.Parent = blasterLayer;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(v178, v178);
        local v181;

        if ReducedMotionEnabled then
            v181 = v175;
        else
            v181 = v176;
        end;

        ImageLabel.Rotation = v181;
        ImageLabel.Position = UDim2.fromOffset(math.round(p169 - math_cos_ret * (ReducedMotionEnabled and 0 or 135)), (math.round(p170 - math_sin_ret * (ReducedMotionEnabled and 0 or 135))));
        ImageLabel.ImageTransparency = ReducedMotionEnabled and 0 or 0.5;
        u87:Play("charge");
        table.insert(u89.blasters, {
            timer = 0,
            fired = false,
            skull = ImageLabel,
            beamOuter = Frame,
            beam = Frame2,
            tx = p169,
            ty = p170,
            skullRestX = p169,
            skullRestY = p170,
            angle = v175,
            spinStart = v176,
            dx = math_cos_ret,
            dy = math_sin_ret,
            chargeDur = p172,
            fireDur = p173,
            beamWidth = v177
        });
    end;

    local function spawnCorridorPair(p182: number, p183: number, p184: number, p185: number, p186: number) -- Line: 1433
        -- upvalues: u89 (copy), spawnBone (copy)
        local tgtY1 = u89.tgtY1;
        local tgtY2 = u89.tgtY2;
        local math_max_ret = math.max(10, p184 - p185 * 0.5 - tgtY1);
        local math_max_ret2 = math.max(10, tgtY2 - (p184 + p185 * 0.5));
        spawnBone(p182, tgtY1 + math_max_ret * 0.5, 10, math_max_ret, p183, 0, false, p186);
        spawnBone(p182, tgtY2 - math_max_ret2 * 0.5, 10, math_max_ret2, p183, 0, false, p186);
    end;

    local u187 = nil;
    local u188 = nil;

    local function showResultScreen(p189: string, p190: string, p191: string, p192) -- Line: 1448
        -- upvalues: u89 (copy), clearDodgeEntities (copy), u88 (copy), Font_fromEnum_ret (ref), Color3_new_ret2 (ref), InventoryChrome (ref), u87 (copy), Color3_fromRGB_ret2 (ref), LazySkeletonConfig (ref), refreshHpUi (copy), u188 (ref), u187 (ref), close (copy), Color3_fromRGB_ret3 (ref)
        u89.mode = p189 == "defeat" and "defeat" or "ending";
        clearDodgeEntities();
        u88.blackoutCurtain.Visible = false;
        u88.bubble.Visible = false;
        u88.soulImg.Visible = false;
        u88.touchJumpBtn.Visible = false;
        u88.dodgeHintLbl.Visible = false;
        u88.fightBarFrame.Visible = false;
        u88.screenTap.Visible = false;
        u88.narratorWrap.Visible = false;
        u88.sweatLbl.Visible = false;
        u89.tgtX1 = 32;
        u89.tgtY1 = 250;
        u89.tgtX2 = 608;
        u89.tgtY2 = 390;

        for _, child in ipairs(u88.subMenuFrame:GetChildren()) do
            child:Destroy();
        end;

        u88.subMenuFrame.Visible = true;
        local subMenuFrame = u88.subMenuFrame;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "ResTitle";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Font_fromEnum_ret;
        TextLabel.TextSize = 22;
        TextLabel.TextColor3 = p192;
        TextLabel.Text = p190;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel.TextWrapped = true;
        TextLabel.ZIndex = 10;
        TextLabel.Parent = subMenuFrame;
        TextLabel.Position = UDim2.fromOffset(0, 4);
        TextLabel.Size = UDim2.new(1, 0, 0, 28);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        local subMenuFrame2 = u88.subMenuFrame;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "ResSub";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = Font_fromEnum_ret;
        TextLabel2.TextSize = 12;
        TextLabel2.TextColor3 = Color3_new_ret2;
        TextLabel2.Text = p191;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel2.TextWrapped = true;
        TextLabel2.ZIndex = 10;
        TextLabel2.Parent = subMenuFrame2;
        TextLabel2.Position = UDim2.fromOffset(0, 36);
        TextLabel2.Size = UDim2.new(1, 0, 0, 38);
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
        u89.rewardBox = TextLabel2;
        local Frame = Instance.new("Frame");
        Frame.Name = "ResActions";
        Frame.BackgroundTransparency = 1;
        Frame.Position = UDim2.new(0, 0, 1, -40);
        Frame.Size = UDim2.new(1, 0, 0, 38);
        Frame.ZIndex = 11;
        Frame.Parent = u88.subMenuFrame;

        local function makeResBtn(p193: string, p194, p195: number, u196: function) -- Line: 1484
            -- upvalues: Color3_new_ret2 (ref), InventoryChrome (ref), Font_fromEnum_ret (ref), Frame (copy), u87 (ref)
            local TextButton = Instance.new("TextButton");
            TextButton.Name = "ResBtn_" .. p193;
            TextButton.AnchorPoint = Vector2.new(0.5, 0.5);
            TextButton.Position = UDim2.fromScale(p195, 0.5);
            TextButton.Size = UDim2.fromOffset(180, 38);
            local v197;

            if p194 == Color3_new_ret2 then
                v197 = InventoryChrome.ButtonColors.Secondary;
            else
                v197 = InventoryChrome.ButtonColors.Primary;
            end;

            TextButton.BackgroundColor3 = v197;
            TextButton.BorderSizePixel = 0;
            TextButton.FontFace = Font_fromEnum_ret;
            TextButton.TextSize = 14;
            TextButton.TextColor3 = InventoryChrome.ButtonColors.Text;
            TextButton.Text = p193;
            TextButton.AutoButtonColor = false;
            TextButton.ZIndex = 12;
            TextButton.Parent = Frame;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = p194;
            UIStroke.Thickness = 2;
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke.LineJoinMode = Enum.LineJoinMode.Miter;
            UIStroke.Parent = TextButton;
            TextButton.Activated:Connect(function() -- Line: 1505
                -- upvalues: u87 (ref), u196 (copy)
                u87:Play("select");
                u196();
            end);
        end;

        if p189 ~= "defeat" then
            makeResBtn("BACK TO STARLIGHT", Color3_fromRGB_ret3, 0.5, close);

            return;
        end;

        makeResBtn("TRY AGAIN", Color3_fromRGB_ret2, 0.3, function() -- Line: 1512
            -- upvalues: u89 (ref), LazySkeletonConfig (ref), refreshHpUi (ref), u87 (ref), u188 (ref), u187 (ref)
            u89.hp = 92;
            u89.kr = 0;
            u89.krTick = 0;
            u89.hitAcc = 0;
            u89.turn = 1;
            u89.spareReady = false;
            u89.friendlyCount = 0;
            table.clear(u89.snacksLeft);

            for _, v in ipairs(LazySkeletonConfig.SNACKS) do
                table.insert(u89.snacksLeft, v);
            end;

            refreshHpUi();
            u87:StartMusic();
            u87:SetMusicMuted(false);
            u188("idle1", "back already? alright, let\'s go again.", function() -- Line: 1525
                -- upvalues: u187 (ref)
                u187();
            end);
        end);
        makeResBtn("LEAVE", Color3_new_ret2, 0.7, close);
    end;

    local function triggerDefeat() -- Line: 1535
        -- upvalues: u89 (copy), refreshHpUi (copy), clearDodgeEntities (copy), u88 (copy), u87 (copy), u5 (ref), LazySkeletonConfig (ref), ReducedMotionEnabled (copy)
        if u89.mode == "shatter" or u89.mode == "defeat" then
            return;
        end;

        u89.hp = 0;
        u89.kr = 0;
        refreshHpUi();
        u89.mode = "shatter";
        u89.shatterTimer = 0;
        u89.shatterCracked = false;
        u89.shatterBurst = false;
        u89.slamming = false;
        clearDodgeEntities();
        u88.blackoutCurtain.Visible = false;
        u88.touchJumpBtn.Visible = false;
        u88.dodgeHintLbl.Visible = false;
        u88.sweatLbl.Visible = false;
        u87:StopMusic();
        u87:Play("death");
        u88.soulImg.Image = u5;
        u88.soulImg.ImageRectOffset = LazySkeletonConfig.FX.redSoul;
        u88.soulImg.ImageRectSize = LazySkeletonConfig.FX_CELL;
        u88.soulImg.Size = UDim2.fromOffset(16, 16);
        u88.soulImg.Rotation = 0;
        u88.soulImg.ImageTransparency = 0;
        u88.soulImg.Visible = true;

        if ReducedMotionEnabled then
            return;
        end;

        u89.shakeMag = math.max(u89.shakeMag, 7);
        u89.shakeTime = math.max(u89.shakeTime, 0.22);
    end;

    local function applyContinuousHit(p198: number, p199: number) -- Line: 1563
        -- upvalues: u89 (copy), u87 (copy), ReducedMotionEnabled (copy), refreshHpUi (copy), triggerDefeat (copy)
        if u89.mode ~= "dodge" then
            return;
        end;

        local v200 = u89;
        v200.hitAcc = v200.hitAcc + p198;

        if u89.hitAcc < p199 then
            return;
        end;

        local v201 = u89;
        v201.hitAcc = v201.hitAcc - p199;
        local v202 = u89;
        v202.hp = v202.hp - 1;

        if u89.hp > 1 then
            u89.kr = math.min(40, u89.kr + 1, u89.hp - 1);
        end;

        u87:PlayHurt();

        if not ReducedMotionEnabled then
            u89.shakeMag = math.max(u89.shakeMag, 2.5);
            u89.shakeTime = math.max(u89.shakeTime, 0.05);
        end;

        refreshHpUi();

        if u89.hp <= 0 then
            triggerDefeat();
        end;
    end;

    u188 = function(p203: string, p204: string, p205: function) -- Line: 1580
        -- upvalues: u89 (copy), u88 (copy), LazySkeletonConfig (ref), refreshActionButtons (copy)
        u89.mode = "bossTalk";
        u89.bossPose = p203;
        local bossSprite = u88.bossSprite;
        bossSprite.ImageRectOffset = LazySkeletonConfig.POSES[p203] or LazySkeletonConfig.POSES.idle1;
        bossSprite.ImageRectSize = LazySkeletonConfig.CELL;
        u88.subMenuFrame.Visible = false;
        u88.fightBarFrame.Visible = false;
        u88.soulImg.Visible = false;
        u88.touchJumpBtn.Visible = false;
        u88.dodgeHintLbl.Visible = false;
        u88.bubble.Visible = true;
        u88.bubbleText.Text = "";
        u89.talkFull = p204;
        u89.talkLen = 0;
        u89.talkAcc = 0;
        u89.talkDone = false;
        u89.talkHold = 0;
        u89.talkAfter = p205;
        u88.screenTap.Visible = true;
        refreshActionButtons();
    end;

    u187 = function() -- Line: 1601
        -- upvalues: clearDodgeEntities (copy), u88 (copy), u89 (copy), LazySkeletonConfig (ref), setNarratorText (copy), refreshActionButtons (copy)
        clearDodgeEntities();
        u88.blackoutCurtain.Visible = false;
        u89.mode = "menu";
        u88.bubble.Visible = false;
        u88.subMenuFrame.Visible = false;
        u88.fightBarFrame.Visible = false;
        u88.soulImg.Visible = false;
        u88.touchJumpBtn.Visible = false;
        u88.dodgeHintLbl.Visible = false;
        u88.screenTap.Visible = false;
        local v206;

        if u89.turn >= 6 then
            v206 = u89.turn < 8;
        else
            v206 = false;
        end;

        u88.sweatLbl.Visible = v206;
        u89.tgtX1 = 32;
        u89.tgtY1 = 250;
        u89.tgtX2 = 608;
        u89.tgtY2 = 390;

        if u89.turn >= 8 then
            u89.bossPose = "sleep";
            local bossSprite = u88.bossSprite;
            bossSprite.ImageRectOffset = LazySkeletonConfig.POSES.sleep or LazySkeletonConfig.POSES.idle1;
            bossSprite.ImageRectSize = LazySkeletonConfig.CELL;
            u89.spareReady = true;
            setNarratorText(LazySkeletonConfig.PHASE_NARRATION[8], false);
        else
            u89.bossPose = "idle1";
            local bossSprite = u88.bossSprite;
            bossSprite.ImageRectOffset = LazySkeletonConfig.POSES.idle1 or LazySkeletonConfig.POSES.idle1;
            bossSprite.ImageRectSize = LazySkeletonConfig.CELL;
            local math_clamp_ret = math.clamp(u89.turn, 1, #LazySkeletonConfig.PHASE_NARRATION);
            setNarratorText(LazySkeletonConfig.PHASE_NARRATION[math_clamp_ret], false);
        end;

        refreshActionButtons();
    end;

    local function once(p207: string) -- Line: 1632
        -- upvalues: u89 (copy)
        if u89.spawnedEvents[p207] then
            return false;
        end;

        u89.spawnedEvents[p207] = true;

        return true;
    end;

    local function stepPhase0(p208: number) -- Line: 1639
        -- upvalues: u89 (copy), u88 (copy), u87 (copy), syncArenaFrame (copy), teleportSoul (copy), slamSoul (copy), setSoulMode (copy), spawnCorridorPair (copy), spawnBlaster (copy)
        local v209;

        if u89.spawnedEvents.p0_init then
            v209 = false;
        else
            u89.spawnedEvents.p0_init = true;
            v209 = true;
        end;

        if v209 then
            u89.blackoutUntil = u89.dodgeTime + 0.14;
            u88.blackoutCurtain.BackgroundTransparency = 0;
            u88.blackoutCurtain.Visible = true;
            u87:Play("flash");
            u89.tgtX1 = 239;
            u89.tgtY1 = 226;
            u89.tgtX2 = 404;
            u89.tgtY2 = 391;
            u89.curX1 = 239;
            u89.curY1 = 226;
            u89.curX2 = 404;
            u89.curY2 = 391;
            syncArenaFrame();
            teleportSoul(320, 308);
            slamSoul(1, true, 48, 0.42, 0.24);
        end;

        if p208 >= 1.15 then
            local v210;

            if u89.spawnedEvents.p0_sine_start then
                v210 = false;
            else
                u89.spawnedEvents.p0_sine_start = true;
                v210 = true;
            end;

            if v210 then
                setSoulMode(false);
                u89.tgtX1 = 133;
                u89.tgtY1 = 251;
                u89.tgtX2 = 508;
                u89.tgtY2 = 391;
                u89.bossPose = "idle1";
            end;
        end;

        if p208 >= 1.4 and p208 <= 3.7 then
            local math_floor_ret = math.floor((p208 - 1.4) / 0.13);
            local v211 = "p0_sin_" .. tostring(math_floor_ret);
            local v212;

            if u89.spawnedEvents[v211] then
                v212 = false;
            else
                u89.spawnedEvents[v211] = true;
                v212 = true;
            end;

            if v212 then
                spawnCorridorPair(518, -310, math.sin(math_floor_ret * 0.56) * 34 + 321, 54, 1.55);
            end;
        end;

        if p208 >= 4.25 then
            local v213;

            if u89.spawnedEvents.p0_box2 then
                v213 = false;
            else
                u89.spawnedEvents.p0_box2 = true;
                v213 = true;
            end;

            if v213 then
                u89.tgtX1 = 239;
                u89.tgtY1 = 226;
                u89.tgtX2 = 404;
                u89.tgtY2 = 391;
            end;
        end;

        if p208 >= 4.45 then
            local v214;

            if u89.spawnedEvents.p0_gb1 then
                v214 = false;
            else
                u89.spawnedEvents.p0_gb1 = true;
                v214 = true;
            end;

            if v214 then
                spawnBlaster(182, 308, 0, 0.52, 0.34, 28);
                spawnBlaster(321, 168, 90, 0.52, 0.34, 28);
                spawnBlaster(460, 308, 180, 0.52, 0.34, 28);
                spawnBlaster(321, 446, 270, 0.52, 0.34, 28);
            end;
        end;

        if p208 >= 5.25 then
            local v215;

            if u89.spawnedEvents.p0_gb2 then
                v215 = false;
            else
                u89.spawnedEvents.p0_gb2 = true;
                v215 = true;
            end;

            if v215 then
                spawnBlaster(192, 180, 45, 0.52, 0.34, 28);
                spawnBlaster(450, 180, 135, 0.52, 0.34, 28);
                spawnBlaster(450, 436, 225, 0.52, 0.34, 28);
                spawnBlaster(192, 436, 315, 0.52, 0.34, 28);
            end;
        end;

        if p208 >= 6.05 then
            local v216;

            if u89.spawnedEvents.p0_gb3 then
                v216 = false;
            else
                u89.spawnedEvents.p0_gb3 = true;
                v216 = true;
            end;

            if v216 then
                spawnBlaster(182, 308, 0, 0.48, 0.34, 28);
                spawnBlaster(321, 168, 90, 0.48, 0.34, 28);
                spawnBlaster(460, 308, 180, 0.48, 0.34, 28);
                spawnBlaster(321, 446, 270, 0.48, 0.34, 28);
            end;
        end;

        if p208 >= 6.85 then
            local v217;

            if u89.spawnedEvents.p0_gb4 then
                v217 = false;
            else
                u89.spawnedEvents.p0_gb4 = true;
                v217 = true;
            end;

            if v217 then
                spawnBlaster(168, 308, 0, 0.6, 0.48, 52);
                spawnBlaster(474, 308, 180, 0.6, 0.48, 52);
            end;
        end;
    end;

    local function stepPhase1(p218: number) -- Line: 1686
        -- upvalues: u89 (copy), setSoulMode (copy), teleportSoul (copy), spawnBone (copy)
        local v219;

        if u89.spawnedEvents.p1_init then
            v219 = false;
        else
            u89.spawnedEvents.p1_init = true;
            v219 = true;
        end;

        if v219 then
            u89.tgtX1 = 133;
            u89.tgtY1 = 251;
            u89.tgtX2 = 508;
            u89.tgtY2 = 391;
            setSoulMode(true, 1);
            teleportSoul(320, 376);
        end;

        if p218 >= 0.45 and p218 <= 7.2 then
            local math_floor_ret = math.floor((p218 - 0.45) / 0.58);
            local v220 = "p1_w_" .. tostring(math_floor_ret);
            local v221;

            if u89.spawnedEvents[v220] then
                v221 = false;
            else
                u89.spawnedEvents[v220] = true;
                v221 = true;
            end;

            if v221 then
                spawnBone(516, 377, 10, 26, -248, 0, false, 1.95);
                spawnBone(516, 289, 10, 74, -248, 0, false, 1.95);

                if math_floor_ret % 2 == 1 then
                    spawnBone(126, 376, 10, 24, 236, 0, false, 1.95);
                    spawnBone(126, 287, 10, 70, 236, 0, false, 1.95);
                end;
            end;
        end;
    end;

    local function stepPhase2(p222: number) -- Line: 1708
        -- upvalues: u89 (copy), setSoulMode (copy), teleportSoul (copy), spawnBone (copy)
        local v223;

        if u89.spawnedEvents.p2_init then
            v223 = false;
        else
            u89.spawnedEvents.p2_init = true;
            v223 = true;
        end;

        if v223 then
            u89.tgtX1 = 133;
            u89.tgtY1 = 251;
            u89.tgtX2 = 508;
            u89.tgtY2 = 391;
            setSoulMode(true, 1);
            teleportSoul(320, 376);
        end;

        for i, v in ipairs({ {
                at = 0.4,
                cyan = true
            }, {
                at = 0.72,
                cyan = false
            }, {
                at = 1.24,
                cyan = true
            }, {
                at = 1.56,
                cyan = false
            }, {
                at = 2.08,
                cyan = true
            }, {
                at = 2.4,
                cyan = false
            }, {
                at = 2.95,
                cyan = true
            }, {
                at = 3.26,
                cyan = false
            } }) do
            if v.at <= p222 then
                local v224 = "p2_r_" .. tostring(i);
                local v225;

                if u89.spawnedEvents[v224] then
                    v225 = false;
                else
                    u89.spawnedEvents[v224] = true;
                    v225 = true;
                end;

                if v225 then
                    if v.cyan then
                        spawnBone(514, 336, 11, 108, -295, 0, true, 1.65);
                    else
                        spawnBone(514, 377, 11, 24, -295, 0, false, 1.65);
                    end;
                end;
            end;
        end;

        for i, v in ipairs({ {
                at = 4.35,
                cyan = false
            }, {
                at = 4.74,
                cyan = true
            }, {
                at = 5.14,
                cyan = false
            }, {
                at = 5.54,
                cyan = true
            }, {
                at = 5.94,
                cyan = false
            }, {
                at = 6.34,
                cyan = true
            }, {
                at = 6.76,
                cyan = false
            }, {
                at = 7.14,
                cyan = true
            } }) do
            if v.at <= p222 then
                local v226 = "p2_l_" .. tostring(i);
                local v227;

                if u89.spawnedEvents[v226] then
                    v227 = false;
                else
                    u89.spawnedEvents[v226] = true;
                    v227 = true;
                end;

                if v227 then
                    if v.cyan then
                        spawnBone(126, 336, 11, 108, 295, 0, true, 1.65);
                    else
                        spawnBone(126, 377, 11, 24, 295, 0, false, 1.65);
                    end;
                end;
            end;
        end;
    end;

    local function stepPhase3(p228: number) -- Line: 1755
        -- upvalues: u89 (copy), setSoulMode (copy), spawnPlatform (copy), teleportSoul (copy), spawnTelegraph (copy), spawnBone (copy), spawnBlaster (copy)
        local v229;

        if u89.spawnedEvents.p3_init then
            v229 = false;
        else
            u89.spawnedEvents.p3_init = true;
            v229 = true;
        end;

        if v229 then
            u89.tgtX1 = 113;
            u89.tgtY1 = 231;
            u89.tgtX2 = 548;
            u89.tgtY2 = 391;
            setSoulMode(true, 1);
            spawnPlatform(320, 338, 72, -110, 4.5);
            spawnPlatform(455, 338, 66, -110, 5.5);
            spawnPlatform(210, 294, 66, 110, 5.5);
            teleportSoul(320, 320);
            spawnTelegraph(330, 378, 428, 24, 0.55, true);
        end;

        if p228 >= 0.55 then
            local v230;

            if u89.spawnedEvents.p3_spikes then
                v230 = false;
            else
                u89.spawnedEvents.p3_spikes = true;
                v230 = true;
            end;

            if v230 then
                for i = 122, 540, 14 do
                    spawnBone(i, 379, 10, 24, 0, 0, false, 9.5, 0.14, 0, 28);
                    local _ = i;
                end;
            end;
        end;

        if p228 >= 0.9 and p228 <= 8.6 then
            local math_floor_ret = math.floor((p228 - 0.9) / 1.15);
            local v231 = "p3_pl_" .. tostring(math_floor_ret);
            local v232;

            if u89.spawnedEvents[v231] then
                v232 = false;
            else
                u89.spawnedEvents[v231] = true;
                v232 = true;
            end;

            if v232 then
                spawnPlatform(566, 340, 64, -115, 5);
                spawnPlatform(96, 294, 64, 115, 5);
            end;
        end;

        if p228 >= 1.15 and p228 <= 8.5 then
            local math_floor_ret = math.floor((p228 - 1.15) / 0.85);
            local v233 = "p3_gb_" .. tostring(math_floor_ret);
            local v234;

            if u89.spawnedEvents[v233] then
                v234 = false;
            else
                u89.spawnedEvents[v233] = true;
                v234 = true;
            end;

            if v234 then
                local v235 = ({ 276, 316, 356 })[math.random(1, 3)];

                if math_floor_ret % 2 == 0 then
                    spawnBlaster(70, v235, 0, 0.56, 0.3, 28);

                    return;
                end;

                spawnBlaster(570, v235, 180, 0.56, 0.3, 28);
            end;
        end;
    end;

    local function stepPhase4(p236: number) -- Line: 1792
        -- upvalues: u89 (copy), setSoulMode (copy), teleportSoul (copy), slamSoul (copy)
        local v237;

        if u89.spawnedEvents.p4_init then
            v237 = false;
        else
            u89.spawnedEvents.p4_init = true;
            v237 = true;
        end;

        if v237 then
            u89.tgtX1 = 239;
            u89.tgtY1 = 226;
            u89.tgtX2 = 404;
            u89.tgtY2 = 391;
            setSoulMode(false);
            teleportSoul(320, 308);
        end;

        for i, v in ipairs({ 0.35, 1.22, 2.05, 2.86, 3.64, 4.4, 5.14, 5.86, 6.56 }) do
            if v <= p236 then
                local v238 = "p4_s_" .. tostring(i);
                local v239;

                if u89.spawnedEvents[v238] then
                    v239 = false;
                else
                    u89.spawnedEvents[v238] = true;
                    v239 = true;
                end;

                if v239 then
                    local math_random_ret = math.random(0, 3);

                    if math_random_ret == u89.lastSlamDir then
                        math_random_ret = (math_random_ret + 1) % 4;
                    end;

                    u89.lastSlamDir = math_random_ret;
                    slamSoul(math_random_ret, true, 50, math.max(0.32, 0.42 - i * 0.01), 0.22);
                end;
            end;
        end;
    end;

    local function stepPhase5(p240: number) -- Line: 1811
        -- upvalues: u89 (copy), setSoulMode (copy), teleportSoul (copy), spawnBlaster (copy), spawnBone (copy)
        local v241;

        if u89.spawnedEvents.p5_init then
            v241 = false;
        else
            u89.spawnedEvents.p5_init = true;
            v241 = true;
        end;

        if v241 then
            u89.tgtX1 = 121;
            u89.tgtY1 = 186;
            u89.tgtX2 = 526;
            u89.tgtY2 = 391;
            setSoulMode(false);
            teleportSoul(320, 290);
        end;

        if p240 >= 0.45 and p240 <= 8.35 then
            local math_floor_ret = math.floor((p240 - 0.45) / 0.56);
            local v242 = "p5_gb_" .. tostring(math_floor_ret);
            local v243;

            if u89.spawnedEvents[v242] then
                v243 = false;
            else
                u89.spawnedEvents[v242] = true;
                v243 = true;
            end;

            if v243 then
                local v244 = math.random() * 3.141592653589793 * 2;
                local v245 = u89.soulX + math.cos(v244) * 195;
                local math_clamp_ret = math.clamp(v245, 52, 588);
                local v246 = u89.soulY + math.sin(v244) * 195;
                local math_clamp_ret2 = math.clamp(v246, 42, 438);
                local math_atan2_ret = math.atan2(u89.soulY - math_clamp_ret2, u89.soulX - math_clamp_ret);
                spawnBlaster(math_clamp_ret, math_clamp_ret2, math.deg(math_atan2_ret), 0.54, 0.28, 26);
            end;
        end;

        if p240 >= 1.5 and p240 <= 7.8 then
            local math_floor_ret = math.floor((p240 - 1.5) / 1.8);
            local v247 = "p5_bone_" .. tostring(math_floor_ret);
            local v248;

            if u89.spawnedEvents[v247] then
                v248 = false;
            else
                u89.spawnedEvents[v247] = true;
                v248 = true;
            end;

            if v248 then
                local v249 = math_floor_ret % 2 == 0;
                spawnBone(v249 and 115 or 532, 240, 10, 96, v249 and 240 or -240, 0, false, 2.2);
                spawnBone(v249 and 532 or 115, 345, 10, 96, v249 and -240 or 240, 0, true, 2.2);
            end;
        end;
    end;

    local function stepPhase6(p250: number) -- Line: 1840
        -- upvalues: u89 (copy), clearDodgeEntities (copy), u88 (copy), u87 (copy), syncArenaFrame (copy), setSoulMode (copy), teleportSoul (copy), spawnBlaster (copy), spawnBone (copy), spawnCorridorPair (copy), slamSoul (copy), spawnPlatform (copy)
        for i, v in ipairs({ 0, 1.75, 3.5, 5.25, 7.05, 8.8 }) do
            if v <= p250 then
                local v251 = "p6_cut_" .. tostring(i);
                local v252;

                if u89.spawnedEvents[v251] then
                    v252 = false;
                else
                    u89.spawnedEvents[v251] = true;
                    v252 = true;
                end;

                if v252 then
                    clearDodgeEntities();
                    u89.blackoutUntil = u89.dodgeTime + 0.22;
                    u88.blackoutCurtain.BackgroundTransparency = 0;
                    u88.blackoutCurtain.Visible = true;
                    u87:Play("flash");

                    if i == 1 then
                        u89.tgtX1 = 239;
                        u89.tgtY1 = 226;
                        u89.tgtX2 = 404;
                        u89.tgtY2 = 391;
                        u89.curX1 = 239;
                        u89.curY1 = 226;
                        u89.curX2 = 404;
                        u89.curY2 = 391;
                        syncArenaFrame();
                        setSoulMode(false);
                        teleportSoul(320, 308);
                        spawnBlaster(182, 308, 0, 0.54, 0.3, 28);
                        spawnBlaster(321, 168, 90, 0.54, 0.3, 28);
                        spawnBlaster(460, 308, 180, 0.54, 0.3, 28);
                        spawnBlaster(321, 446, 270, 0.54, 0.3, 28);
                    elseif i == 2 then
                        u89.tgtX1 = 133;
                        u89.tgtY1 = 251;
                        u89.tgtX2 = 508;
                        u89.tgtY2 = 391;
                        u89.curX1 = 133;
                        u89.curY1 = 251;
                        u89.curX2 = 508;
                        u89.curY2 = 391;
                        syncArenaFrame();
                        setSoulMode(true, 1);
                        teleportSoul(320, 376);
                        spawnBone(512, 336, 11, 108, -305, 0, true, 1.4);
                        spawnBone(592, 377, 11, 24, -305, 0, false, 1.5);
                        spawnBone(128, 377, 11, 24, 280, 0, false, 1.5);
                    elseif i == 3 then
                        u89.tgtX1 = 178;
                        u89.tgtY1 = 226;
                        u89.tgtX2 = 462;
                        u89.tgtY2 = 391;
                        u89.curX1 = 178;
                        u89.curY1 = 226;
                        u89.curX2 = 462;
                        u89.curY2 = 391;
                        syncArenaFrame();
                        setSoulMode(false);
                        teleportSoul(250, 308);

                        for i2 = 0, 7 do
                            local v253 = math.sin(i2 * 0.8) * 34 + 308;
                            spawnCorridorPair(i2 * 42 + 472, -315, v253, 56, 1.65);
                            local _ = i2;
                        end;
                    elseif i == 4 then
                        u89.tgtX1 = 239;
                        u89.tgtY1 = 226;
                        u89.tgtX2 = 404;
                        u89.tgtY2 = 391;
                        u89.curX1 = 239;
                        u89.curY1 = 226;
                        u89.curX2 = 404;
                        u89.curY2 = 391;
                        syncArenaFrame();
                        teleportSoul(320, 308);
                        slamSoul(2, true, 50, 0.44, 0.24);
                    elseif i == 5 then
                        u89.tgtX1 = 121;
                        u89.tgtY1 = 266;
                        u89.tgtX2 = 526;
                        u89.tgtY2 = 391;
                        u89.curX1 = 121;
                        u89.curY1 = 266;
                        u89.curX2 = 526;
                        u89.curY2 = 391;
                        syncArenaFrame();
                        setSoulMode(true, 1);
                        spawnPlatform(320, 332, 66, 0, 1.6);
                        spawnPlatform(320, 294, 66, 0, 1.6);
                        teleportSoul(320, 316);

                        for i2 = 128, 520, 16 do
                            spawnBone(i2, 378, 10, 24, 0, 0, false, 1.6);
                            local _ = i2;
                        end;

                        spawnBone(522, 286, 10, 44, -260, 0, false, 1.6);
                        spawnBone(126, 338, 10, 62, 260, 0, false, 1.6);
                    else
                        u89.tgtX1 = 239;
                        u89.tgtY1 = 226;
                        u89.tgtX2 = 404;
                        u89.tgtY2 = 391;
                        u89.curX1 = 239;
                        u89.curY1 = 226;
                        u89.curX2 = 404;
                        u89.curY2 = 391;
                        syncArenaFrame();
                        setSoulMode(false);
                        teleportSoul(320, 308);
                        spawnBlaster(192, 180, 45, 0.54, 0.34, 30);
                        spawnBlaster(450, 180, 135, 0.54, 0.34, 30);
                        spawnBlaster(450, 436, 225, 0.54, 0.34, 30);
                        spawnBlaster(192, 436, 315, 0.54, 0.34, 30);
                    end;
                end;
            end;
        end;

        if p250 >= 6.08 then
            local v254;

            if u89.spawnedEvents.p6_cut4_b then
                v254 = false;
            else
                u89.spawnedEvents.p6_cut4_b = true;
                v254 = true;
            end;

            if v254 then
                slamSoul(3, true, 50, 0.36, 0.22);
            end;
        end;
    end;

    local function stepPhase7(p255: number) -- Line: 1901
        -- upvalues: u89 (copy), teleportSoul (copy), slamSoul (copy), clearDodgeEntities (copy), setSoulMode (copy), spawnCorridorPair (copy), u88 (copy), u87 (copy), syncArenaFrame (copy), spawnTelegraph (copy), ReducedMotionEnabled (copy), spawnBone (copy), spawnBlaster (copy)
        local v256;

        if u89.spawnedEvents.p7_init then
            v256 = false;
        else
            u89.spawnedEvents.p7_init = true;
            v256 = true;
        end;

        if v256 then
            u89.tgtX1 = 239;
            u89.tgtY1 = 226;
            u89.tgtX2 = 404;
            u89.tgtY2 = 391;
            teleportSoul(320, 308);
            slamSoul(1, true, 48, 0.4, 0.2);
        end;

        if p255 >= 0.82 then
            local v257;

            if u89.spawnedEvents.p7_s2 then
                v257 = false;
            else
                u89.spawnedEvents.p7_s2 = true;
                v257 = true;
            end;

            if v257 then
                slamSoul(0, true, 48, 0.36, 0.2);
            end;
        end;

        if p255 >= 1.6 then
            local v258;

            if u89.spawnedEvents.p7_s3 then
                v258 = false;
            else
                u89.spawnedEvents.p7_s3 = true;
                v258 = true;
            end;

            if v258 then
                slamSoul(2, true, 48, 0.36, 0.2);
            end;
        end;

        if p255 >= 2.38 then
            local v259;

            if u89.spawnedEvents.p7_s4 then
                v259 = false;
            else
                u89.spawnedEvents.p7_s4 = true;
                v259 = true;
            end;

            if v259 then
                slamSoul(3, true, 48, 0.36, 0.2);
            end;
        end;

        if p255 >= 3.25 then
            local v260;

            if u89.spawnedEvents.p7_tunnel_init then
                v260 = false;
            else
                u89.spawnedEvents.p7_tunnel_init = true;
                v260 = true;
            end;

            if v260 then
                clearDodgeEntities();
                setSoulMode(false);
                u89.tgtX1 = 34;
                u89.tgtY1 = 246;
                u89.tgtX2 = 606;
                u89.tgtY2 = 386;
                teleportSoul(210, 316);
            end;
        end;

        if p255 >= 3.55 and p255 <= 7.8 then
            local math_floor_ret = math.floor((p255 - 3.55) / 0.145);
            local v261 = "p7_sin_" .. tostring(math_floor_ret);
            local v262;

            if u89.spawnedEvents[v261] then
                v262 = false;
            else
                u89.spawnedEvents[v261] = true;
                v262 = true;
            end;

            if v262 then
                spawnCorridorPair(616, -355, math.sin(math_floor_ret * 0.48) * 38 + 316, 50, 1.95);
            end;
        end;

        if p255 >= 9.05 then
            local v263;

            if u89.spawnedEvents.p7_cut1 then
                v263 = false;
            else
                u89.spawnedEvents.p7_cut1 = true;
                v263 = true;
            end;

            if v263 then
                clearDodgeEntities();
                u89.blackoutUntil = u89.dodgeTime + 0.16;
                u88.blackoutCurtain.BackgroundTransparency = 0;
                u88.blackoutCurtain.Visible = true;
                u87:Play("flash");
                u89.tgtX1 = 239;
                u89.tgtY1 = 226;
                u89.tgtX2 = 404;
                u89.tgtY2 = 391;
                u89.curX1 = 239;
                u89.curY1 = 226;
                u89.curX2 = 404;
                u89.curY2 = 391;
                syncArenaFrame();
                setSoulMode(false);
                teleportSoul(320, 308);
                local tgtX1 = u89.tgtX1;
                local tgtY1 = u89.tgtY1;
                local tgtX2 = u89.tgtX2;
                local tgtY2 = u89.tgtY2;
                local _ = (tgtX1 + tgtX2) * 0.5;
                local u264 = tgtX2 - tgtX1;
                local u265 = tgtY2 - tgtY1;
                spawnTelegraph(tgtX1 + 23, (tgtY1 + tgtY2) * 0.5, 46, u265 - 6, 0.38, true);
                local turn = u89.turn;
                local u266 = 0.22;
                local u267 = 2;
                local u268 = 46;
                task.delay(0.38, function() -- Line: 1313
                    -- upvalues: u89 (ref), turn (copy), ReducedMotionEnabled (ref), u266 (copy), u267 (copy), u264 (copy), tgtX1 (copy), tgtY2 (copy), u268 (copy), tgtY1 (copy), spawnBone (ref), u265 (copy), tgtX2 (copy)
                    if u89.closed or (u89.mode ~= "dodge" or u89.turn ~= turn) then
                        return;
                    end;

                    if not ReducedMotionEnabled then
                        u89.shakeMag = math.max(u89.shakeMag, 5);
                        u89.shakeTime = math.max(u89.shakeTime, 0.12);
                    end;

                    local v269 = u266 + 0.16;

                    if u267 == 1 or u267 == 3 then
                        local math_floor_ret = math.floor((u264 - 10) / 14);
                        local math_max_ret = math.max(1, math_floor_ret);
                        local v270 = tgtX1 + (u264 - (math_max_ret - 1) * 14) * 0.5;

                        for i = 0, math_max_ret - 1 do
                            local v271;

                            if u267 == 1 then
                                v271 = tgtY2 - u268 * 0.5;
                            else
                                v271 = tgtY1 + u268 * 0.5;
                            end;

                            local v272;

                            if u267 == 1 then
                                v272 = u268 + 8;
                            else
                                v272 = -(u268 + 8);
                            end;

                            spawnBone(v270 + i * 14, v271, 10, u268, 0, 0, false, v269, 0.055, 0, v272, u266 + 0.055, 0.09);
                            local _ = i;
                        end;

                        return;
                    end;

                    local math_floor_ret = math.floor((u265 - 10) / 14);
                    local math_max_ret = math.max(1, math_floor_ret);
                    local v273 = tgtY1 + (u265 - (math_max_ret - 1) * 14) * 0.5;

                    for i = 0, math_max_ret - 1 do
                        local v274;

                        if u267 == 2 then
                            v274 = tgtX1 + u268 * 0.5;
                        else
                            v274 = tgtX2 - u268 * 0.5;
                        end;

                        local v275;

                        if u267 == 2 then
                            v275 = -(u268 + 8);
                        else
                            v275 = u268 + 8;
                        end;

                        spawnBone(v274, v273 + i * 14, u268, 10, 0, 0, false, v269, 0.055, v275, 0, u266 + 0.055, 0.09);
                        local _ = i;
                    end;
                end);
                local tgtX12 = u89.tgtX1;
                local tgtY12 = u89.tgtY1;
                local tgtX22 = u89.tgtX2;
                local tgtY22 = u89.tgtY2;
                local _ = (tgtY12 + tgtY22) * 0.5;
                local u276 = tgtX22 - tgtX12;
                local u277 = tgtY22 - tgtY12;
                spawnTelegraph((tgtX12 + tgtX22) * 0.5, tgtY22 - 23, u276 - 6, 46, 0.38, false);
                local turn2 = u89.turn;
                local u278 = 0.22;
                local u279 = 1;
                local u280 = 46;
                task.delay(0.38, function() -- Line: 1313
                    -- upvalues: u89 (ref), turn2 (copy), ReducedMotionEnabled (ref), u278 (copy), u279 (copy), u276 (copy), tgtX12 (copy), tgtY22 (copy), u280 (copy), tgtY12 (copy), spawnBone (ref), u277 (copy), tgtX22 (copy)
                    if u89.closed or (u89.mode ~= "dodge" or u89.turn ~= turn2) then
                        return;
                    end;

                    if not ReducedMotionEnabled then
                        u89.shakeMag = math.max(u89.shakeMag, 5);
                        u89.shakeTime = math.max(u89.shakeTime, 0.12);
                    end;

                    local v281 = u278 + 0.16;

                    if u279 == 1 or u279 == 3 then
                        local math_floor_ret = math.floor((u276 - 10) / 14);
                        local math_max_ret = math.max(1, math_floor_ret);
                        local v282 = tgtX12 + (u276 - (math_max_ret - 1) * 14) * 0.5;

                        for i = 0, math_max_ret - 1 do
                            local v283;

                            if u279 == 1 then
                                v283 = tgtY22 - u280 * 0.5;
                            else
                                v283 = tgtY12 + u280 * 0.5;
                            end;

                            local v284;

                            if u279 == 1 then
                                v284 = u280 + 8;
                            else
                                v284 = -(u280 + 8);
                            end;

                            spawnBone(v282 + i * 14, v283, 10, u280, 0, 0, false, v281, 0.055, 0, v284, u278 + 0.055, 0.09);
                            local _ = i;
                        end;

                        return;
                    end;

                    local math_floor_ret = math.floor((u277 - 10) / 14);
                    local math_max_ret = math.max(1, math_floor_ret);
                    local v285 = tgtY12 + (u277 - (math_max_ret - 1) * 14) * 0.5;

                    for i = 0, math_max_ret - 1 do
                        local v286;

                        if u279 == 2 then
                            v286 = tgtX12 + u280 * 0.5;
                        else
                            v286 = tgtX22 - u280 * 0.5;
                        end;

                        local v287;

                        if u279 == 2 then
                            v287 = -(u280 + 8);
                        else
                            v287 = u280 + 8;
                        end;

                        spawnBone(v286, v285 + i * 14, u280, 10, 0, 0, false, v281, 0.055, v287, 0, u278 + 0.055, 0.09);
                        local _ = i;
                    end;
                end);
            end;
        end;

        if p255 >= 9.9 then
            local v288;

            if u89.spawnedEvents.p7_cut2 then
                v288 = false;
            else
                u89.spawnedEvents.p7_cut2 = true;
                v288 = true;
            end;

            if v288 then
                clearDodgeEntities();
                u89.blackoutUntil = u89.dodgeTime + 0.16;
                u88.blackoutCurtain.BackgroundTransparency = 0;
                u88.blackoutCurtain.Visible = true;
                u87:Play("flash");
                teleportSoul(320, 308);
                local tgtX1 = u89.tgtX1;
                local tgtY1 = u89.tgtY1;
                local tgtX2 = u89.tgtX2;
                local tgtY2 = u89.tgtY2;
                local _ = (tgtX1 + tgtX2) * 0.5;
                local u289 = tgtX2 - tgtX1;
                local u290 = tgtY2 - tgtY1;
                spawnTelegraph(tgtX2 - 23, (tgtY1 + tgtY2) * 0.5, 46, u290 - 6, 0.38, true);
                local turn = u89.turn;
                local u291 = 0.22;
                local u292 = 0;
                local u293 = 46;
                task.delay(0.38, function() -- Line: 1313
                    -- upvalues: u89 (ref), turn (copy), ReducedMotionEnabled (ref), u291 (copy), u292 (copy), u289 (copy), tgtX1 (copy), tgtY2 (copy), u293 (copy), tgtY1 (copy), spawnBone (ref), u290 (copy), tgtX2 (copy)
                    if u89.closed or (u89.mode ~= "dodge" or u89.turn ~= turn) then
                        return;
                    end;

                    if not ReducedMotionEnabled then
                        u89.shakeMag = math.max(u89.shakeMag, 5);
                        u89.shakeTime = math.max(u89.shakeTime, 0.12);
                    end;

                    local v294 = u291 + 0.16;

                    if u292 == 1 or u292 == 3 then
                        local math_floor_ret = math.floor((u289 - 10) / 14);
                        local math_max_ret = math.max(1, math_floor_ret);
                        local v295 = tgtX1 + (u289 - (math_max_ret - 1) * 14) * 0.5;

                        for i = 0, math_max_ret - 1 do
                            local v296;

                            if u292 == 1 then
                                v296 = tgtY2 - u293 * 0.5;
                            else
                                v296 = tgtY1 + u293 * 0.5;
                            end;

                            local v297;

                            if u292 == 1 then
                                v297 = u293 + 8;
                            else
                                v297 = -(u293 + 8);
                            end;

                            spawnBone(v295 + i * 14, v296, 10, u293, 0, 0, false, v294, 0.055, 0, v297, u291 + 0.055, 0.09);
                            local _ = i;
                        end;

                        return;
                    end;

                    local math_floor_ret = math.floor((u290 - 10) / 14);
                    local math_max_ret = math.max(1, math_floor_ret);
                    local v298 = tgtY1 + (u290 - (math_max_ret - 1) * 14) * 0.5;

                    for i = 0, math_max_ret - 1 do
                        local v299;

                        if u292 == 2 then
                            v299 = tgtX1 + u293 * 0.5;
                        else
                            v299 = tgtX2 - u293 * 0.5;
                        end;

                        local v300;

                        if u292 == 2 then
                            v300 = -(u293 + 8);
                        else
                            v300 = u293 + 8;
                        end;

                        spawnBone(v299, v298 + i * 14, u293, 10, 0, 0, false, v294, 0.055, v300, 0, u291 + 0.055, 0.09);
                        local _ = i;
                    end;
                end);
                local tgtX12 = u89.tgtX1;
                local tgtY12 = u89.tgtY1;
                local tgtX22 = u89.tgtX2;
                local tgtY22 = u89.tgtY2;
                local _ = (tgtY12 + tgtY22) * 0.5;
                local u301 = tgtX22 - tgtX12;
                local u302 = tgtY22 - tgtY12;
                spawnTelegraph((tgtX12 + tgtX22) * 0.5, tgtY12 + 23, u301 - 6, 46, 0.38, false);
                local turn2 = u89.turn;
                local u303 = 0.22;
                local u304 = 3;
                local u305 = 46;
                task.delay(0.38, function() -- Line: 1313
                    -- upvalues: u89 (ref), turn2 (copy), ReducedMotionEnabled (ref), u303 (copy), u304 (copy), u301 (copy), tgtX12 (copy), tgtY22 (copy), u305 (copy), tgtY12 (copy), spawnBone (ref), u302 (copy), tgtX22 (copy)
                    if u89.closed or (u89.mode ~= "dodge" or u89.turn ~= turn2) then
                        return;
                    end;

                    if not ReducedMotionEnabled then
                        u89.shakeMag = math.max(u89.shakeMag, 5);
                        u89.shakeTime = math.max(u89.shakeTime, 0.12);
                    end;

                    local v306 = u303 + 0.16;

                    if u304 == 1 or u304 == 3 then
                        local math_floor_ret = math.floor((u301 - 10) / 14);
                        local math_max_ret = math.max(1, math_floor_ret);
                        local v307 = tgtX12 + (u301 - (math_max_ret - 1) * 14) * 0.5;

                        for i = 0, math_max_ret - 1 do
                            local v308;

                            if u304 == 1 then
                                v308 = tgtY22 - u305 * 0.5;
                            else
                                v308 = tgtY12 + u305 * 0.5;
                            end;

                            local v309;

                            if u304 == 1 then
                                v309 = u305 + 8;
                            else
                                v309 = -(u305 + 8);
                            end;

                            spawnBone(v307 + i * 14, v308, 10, u305, 0, 0, false, v306, 0.055, 0, v309, u303 + 0.055, 0.09);
                            local _ = i;
                        end;

                        return;
                    end;

                    local math_floor_ret = math.floor((u302 - 10) / 14);
                    local math_max_ret = math.max(1, math_floor_ret);
                    local v310 = tgtY12 + (u302 - (math_max_ret - 1) * 14) * 0.5;

                    for i = 0, math_max_ret - 1 do
                        local v311;

                        if u304 == 2 then
                            v311 = tgtX12 + u305 * 0.5;
                        else
                            v311 = tgtX22 - u305 * 0.5;
                        end;

                        local v312;

                        if u304 == 2 then
                            v312 = -(u305 + 8);
                        else
                            v312 = u305 + 8;
                        end;

                        spawnBone(v311, v310 + i * 14, u305, 10, 0, 0, false, v306, 0.055, v312, 0, u303 + 0.055, 0.09);
                        local _ = i;
                    end;
                end);
            end;
        end;

        if p255 >= 10.75 then
            local v313;

            if u89.spawnedEvents.p7_cut3 then
                v313 = false;
            else
                u89.spawnedEvents.p7_cut3 = true;
                v313 = true;
            end;

            if v313 then
                clearDodgeEntities();
                u89.blackoutUntil = u89.dodgeTime + 0.16;
                u88.blackoutCurtain.BackgroundTransparency = 0;
                u88.blackoutCurtain.Visible = true;
                u87:Play("flash");
                teleportSoul(320, 308);
                local tgtX1 = u89.tgtX1;
                local tgtY1 = u89.tgtY1;
                local tgtX2 = u89.tgtX2;
                local tgtY2 = u89.tgtY2;
                local _ = (tgtX1 + tgtX2) * 0.5;
                local u314 = tgtX2 - tgtX1;
                local u315 = tgtY2 - tgtY1;
                spawnTelegraph(tgtX1 + 24, (tgtY1 + tgtY2) * 0.5, 48, u315 - 6, 0.38, true);
                local turn = u89.turn;
                local u316 = 0.22;
                local u317 = 2;
                local u318 = 48;
                task.delay(0.38, function() -- Line: 1313
                    -- upvalues: u89 (ref), turn (copy), ReducedMotionEnabled (ref), u316 (copy), u317 (copy), u314 (copy), tgtX1 (copy), tgtY2 (copy), u318 (copy), tgtY1 (copy), spawnBone (ref), u315 (copy), tgtX2 (copy)
                    if u89.closed or (u89.mode ~= "dodge" or u89.turn ~= turn) then
                        return;
                    end;

                    if not ReducedMotionEnabled then
                        u89.shakeMag = math.max(u89.shakeMag, 5);
                        u89.shakeTime = math.max(u89.shakeTime, 0.12);
                    end;

                    local v319 = u316 + 0.16;

                    if u317 == 1 or u317 == 3 then
                        local math_floor_ret = math.floor((u314 - 10) / 14);
                        local math_max_ret = math.max(1, math_floor_ret);
                        local v320 = tgtX1 + (u314 - (math_max_ret - 1) * 14) * 0.5;

                        for i = 0, math_max_ret - 1 do
                            local v321;

                            if u317 == 1 then
                                v321 = tgtY2 - u318 * 0.5;
                            else
                                v321 = tgtY1 + u318 * 0.5;
                            end;

                            local v322;

                            if u317 == 1 then
                                v322 = u318 + 8;
                            else
                                v322 = -(u318 + 8);
                            end;

                            spawnBone(v320 + i * 14, v321, 10, u318, 0, 0, false, v319, 0.055, 0, v322, u316 + 0.055, 0.09);
                            local _ = i;
                        end;

                        return;
                    end;

                    local math_floor_ret = math.floor((u315 - 10) / 14);
                    local math_max_ret = math.max(1, math_floor_ret);
                    local v323 = tgtY1 + (u315 - (math_max_ret - 1) * 14) * 0.5;

                    for i = 0, math_max_ret - 1 do
                        local v324;

                        if u317 == 2 then
                            v324 = tgtX1 + u318 * 0.5;
                        else
                            v324 = tgtX2 - u318 * 0.5;
                        end;

                        local v325;

                        if u317 == 2 then
                            v325 = -(u318 + 8);
                        else
                            v325 = u318 + 8;
                        end;

                        spawnBone(v324, v323 + i * 14, u318, 10, 0, 0, false, v319, 0.055, v325, 0, u316 + 0.055, 0.09);
                        local _ = i;
                    end;
                end);
                local tgtX12 = u89.tgtX1;
                local tgtY12 = u89.tgtY1;
                local tgtX22 = u89.tgtX2;
                local tgtY22 = u89.tgtY2;
                local _ = (tgtX12 + tgtX22) * 0.5;
                local u326 = tgtX22 - tgtX12;
                local u327 = tgtY22 - tgtY12;
                spawnTelegraph(tgtX22 - 24, (tgtY12 + tgtY22) * 0.5, 48, u327 - 6, 0.38, false);
                local turn2 = u89.turn;
                local u328 = 0.22;
                local u329 = 0;
                local u330 = 48;
                task.delay(0.38, function() -- Line: 1313
                    -- upvalues: u89 (ref), turn2 (copy), ReducedMotionEnabled (ref), u328 (copy), u329 (copy), u326 (copy), tgtX12 (copy), tgtY22 (copy), u330 (copy), tgtY12 (copy), spawnBone (ref), u327 (copy), tgtX22 (copy)
                    if u89.closed or (u89.mode ~= "dodge" or u89.turn ~= turn2) then
                        return;
                    end;

                    if not ReducedMotionEnabled then
                        u89.shakeMag = math.max(u89.shakeMag, 5);
                        u89.shakeTime = math.max(u89.shakeTime, 0.12);
                    end;

                    local v331 = u328 + 0.16;

                    if u329 == 1 or u329 == 3 then
                        local math_floor_ret = math.floor((u326 - 10) / 14);
                        local math_max_ret = math.max(1, math_floor_ret);
                        local v332 = tgtX12 + (u326 - (math_max_ret - 1) * 14) * 0.5;

                        for i = 0, math_max_ret - 1 do
                            local v333;

                            if u329 == 1 then
                                v333 = tgtY22 - u330 * 0.5;
                            else
                                v333 = tgtY12 + u330 * 0.5;
                            end;

                            local v334;

                            if u329 == 1 then
                                v334 = u330 + 8;
                            else
                                v334 = -(u330 + 8);
                            end;

                            spawnBone(v332 + i * 14, v333, 10, u330, 0, 0, false, v331, 0.055, 0, v334, u328 + 0.055, 0.09);
                            local _ = i;
                        end;

                        return;
                    end;

                    local math_floor_ret = math.floor((u327 - 10) / 14);
                    local math_max_ret = math.max(1, math_floor_ret);
                    local v335 = tgtY12 + (u327 - (math_max_ret - 1) * 14) * 0.5;

                    for i = 0, math_max_ret - 1 do
                        local v336;

                        if u329 == 2 then
                            v336 = tgtX12 + u330 * 0.5;
                        else
                            v336 = tgtX22 - u330 * 0.5;
                        end;

                        local v337;

                        if u329 == 2 then
                            v337 = -(u330 + 8);
                        else
                            v337 = u330 + 8;
                        end;

                        spawnBone(v336, v335 + i * 14, u330, 10, 0, 0, false, v331, 0.055, v337, 0, u328 + 0.055, 0.09);
                        local _ = i;
                    end;
                end);
            end;
        end;

        if p255 >= 11.65 then
            local v338;

            if u89.spawnedEvents.p7_spiral_init then
                v338 = false;
            else
                u89.spawnedEvents.p7_spiral_init = true;
                v338 = true;
            end;

            if v338 then
                clearDodgeEntities();
                u89.tgtX1 = 220;
                u89.tgtY1 = 206;
                u89.tgtX2 = 420;
                u89.tgtY2 = 400;
                setSoulMode(false);
                teleportSoul(320, 250);
            end;
        end;

        if p255 >= 11.95 and p255 <= 15.85 then
            local math_floor_ret = math.floor((p255 - 11.95) / 0.16);
            local v339 = "p7_sp_" .. tostring(math_floor_ret);
            local v340;

            if u89.spawnedEvents[v339] then
                v340 = false;
            else
                u89.spawnedEvents[v339] = true;
                v340 = true;
            end;

            if v340 then
                local v341 = math_floor_ret * 24 % 360;
                local math_rad_ret = math.rad(v341);
                spawnBlaster(320 - math.cos(math_rad_ret) * 165, 303 - math.sin(math_rad_ret) * 165, v341, 0.56, 0.24, 26);
            end;
        end;

        for i, v in ipairs({ {
                at = 16.75,
                dir = 2
            }, {
                at = 17.18,
                dir = 0
            }, {
                at = 17.64,
                dir = 3
            }, {
                at = 18.14,
                dir = 1
            }, {
                at = 18.7,
                dir = 2
            }, {
                at = 19.32,
                dir = 1
            } }) do
            if v.at <= p255 then
                local v342 = "p7_th_" .. tostring(i);
                local v343;

                if u89.spawnedEvents[v342] then
                    v343 = false;
                else
                    u89.spawnedEvents[v342] = true;
                    v343 = true;
                end;

                if v343 then
                    if i == 1 then
                        clearDodgeEntities();
                        u89.tgtX1 = 239;
                        u89.tgtY1 = 226;
                        u89.tgtX2 = 404;
                        u89.tgtY2 = 391;
                    end;

                    slamSoul(v.dir, false, 0, 0, 0, true);
                end;
            end;
        end;
    end;

    local u344 = {
        [0] = 8.15,
        [1] = 8.2,
        [2] = 8.6,
        [3] = 10.2,
        [4] = 7.75,
        [5] = 9.4,
        [6] = 10.5,
        [7] = 20.1
    };

    local function stepPhaseSpawner() -- Line: 2002
        -- upvalues: u89 (copy), stepPhase0 (copy), stepPhase1 (copy), stepPhase2 (copy), stepPhase3 (copy), stepPhase4 (copy), stepPhase5 (copy), stepPhase6 (copy), stepPhase7 (copy)
        local phaseIdx = u89.phaseIdx;
        local dodgeTime = u89.dodgeTime;

        if phaseIdx == 0 then
            stepPhase0(dodgeTime);

            return;
        end;

        if phaseIdx == 1 then
            stepPhase1(dodgeTime);

            return;
        end;

        if phaseIdx == 2 then
            stepPhase2(dodgeTime);

            return;
        end;

        if phaseIdx == 3 then
            stepPhase3(dodgeTime);

            return;
        end;

        if phaseIdx == 4 then
            stepPhase4(dodgeTime);

            return;
        end;

        if phaseIdx == 5 then
            stepPhase5(dodgeTime);

            return;
        end;

        if phaseIdx == 6 then
            stepPhase6(dodgeTime);

            return;
        end;

        stepPhase7(dodgeTime);
    end;

    local function u346(p345: number) -- Line: 2016
        -- upvalues: clearDodgeEntities (copy), u89 (copy), u344 (copy), u88 (copy), setSoulMode (copy), teleportSoul (copy), refreshActionButtons (copy)
        clearDodgeEntities();
        table.clear(u89.spawnedEvents);
        u89.mode = "dodge";
        u89.phaseIdx = p345;
        u89.dodgeTime = 0;
        u89.dodgeDur = u344[p345] or 8.2;
        u89.hitAcc = 0;
        u89.lastSlamDir = -1;
        u89.slamNonLethal = false;
        u88.bubble.Visible = false;
        u88.narratorWrap.Visible = false;
        u88.subMenuFrame.Visible = false;
        u88.fightBarFrame.Visible = false;
        u88.screenTap.Visible = false;
        u88.dodgeHintLbl.Visible = true;
        u88.soulImg.Visible = true;
        u88.soulImg.ImageTransparency = 0;
        u88.sweatLbl.Visible = p345 >= 6;
        setSoulMode(false);
        teleportSoul(320, 308);
        refreshActionButtons();
    end;

    local function startNextBossTurn() -- Line: 2040
        -- upvalues: u89 (copy), u187 (ref), LazySkeletonConfig (ref), u188 (ref), u346 (ref)
        if u89.turn >= 8 then
            u187();

            return;
        end;

        local math_clamp_ret = math.clamp(u89.turn, 1, #LazySkeletonConfig.PHASE_LINES);
        u188(u89.turn >= 4 and "flare" or "idle2", LazySkeletonConfig.PHASE_LINES[math_clamp_ret], function() -- Line: 2047
            -- upvalues: u346 (ref), u89 (ref)
            u346(u89.turn);
        end);
    end;

    local function finishFightStrike() -- Line: 2055
        -- upvalues: u88 (copy), u89 (copy), u86 (copy), u87 (copy), ReducedMotionEnabled (copy), LazySkeletonConfig (ref), u188 (ref), showResultScreen (copy), Color3_fromRGB_ret2 (ref), startNextBossTurn (copy)
        u88.slashSprite.Visible = false;
        u88.fightBarFrame.Visible = false;

        if u89.turn >= 8 then
            if not u89.sentFinish then
                u89.sentFinish = true;
                u89.endingKind = "win";
                pcall(u86.onFinish, "win");
            end;

            u87:Play("slam");

            if not ReducedMotionEnabled then
                u89.shakeMag = math.max(u89.shakeMag, 10);
                u89.shakeTime = math.max(u89.shakeTime, 0.32);
            end;

            local v347;

            if u86.wonBefore then
                v347 = LazySkeletonConfig.WIN_REMATCH_LINE;
            else
                v347 = LazySkeletonConfig.WIN_FIGHT_LINE;
            end;

            u188("dodge", v347, function() -- Line: 2065
                -- upvalues: u86 (ref), showResultScreen (ref), Color3_fromRGB_ret2 (ref)
                showResultScreen("win", "YOU WON!", u86.wonBefore and "REMATCH CLEARED! YOU STILL GOT THE MOVES." or "UNLOCKED: BAD TIME SURVIVOR + 1 GEM + 50 LUNARIUM!", Color3_fromRGB_ret2);
            end);

            return;
        end;

        u89.bossPose = "dodge";
        local bossSprite = u88.bossSprite;
        bossSprite.ImageRectOffset = LazySkeletonConfig.POSES.dodge or LazySkeletonConfig.POSES.idle1;
        bossSprite.ImageRectSize = LazySkeletonConfig.CELL;
        u89.bossOffsetTargetX = u89.missIndex % 2 == 0 and -68 or 68;
        u89.missIndex = u89.missIndex % #LazySkeletonConfig.MISS_LINES + 1;
        u88.missLabel.Visible = true;
        u89.missFloatT = 0.001;
        task.delay(0.85, function() -- Line: 2081
            -- upvalues: u89 (ref), u88 (ref)
            if not u89.closed then
                u89.bossOffsetTargetX = 0;
                u88.missLabel.Visible = false;
                u89.missFloatT = 0;
            end;
        end);
        u188("dodge", LazySkeletonConfig.MISS_LINES[u89.missIndex], function() -- Line: 2088
            -- upvalues: startNextBossTurn (ref)
            startNextBossTurn();
        end);
    end;

    local function resolveFightStrike() -- Line: 2093
        -- upvalues: u89 (copy), u88 (copy), LazySkeletonConfig (ref), u87 (copy), ReducedMotionEnabled (copy)
        if u89.barStruck or u89.mode ~= "fightBar" then
            return;
        end;

        u89.barStruck = true;
        u89.mode = "slashAnim";
        u89.slashTimer = 0;
        u88.screenTap.Visible = false;
        u88.slashSprite.ImageRectOffset = LazySkeletonConfig.SLASH_FRAMES[1];
        u88.slashSprite.Visible = true;
        u87:Play("slash");

        if ReducedMotionEnabled then
            return;
        end;

        u89.shakeMag = math.max(u89.shakeMag, 5);
        u89.shakeTime = math.max(u89.shakeTime, 0.14);
    end;

    local function openSubMenu(p348: table) -- Line: 2108
        -- upvalues: u89 (copy), u88 (copy), Font_fromEnum_ret (ref), InventoryChrome (ref), u5 (ref), LazySkeletonConfig (ref), u87 (copy), u187 (ref), refreshActionButtons (copy)
        u89.mode = "submenu";
        u89.subSelected = 1;
        table.clear(u89.subItems);
        u88.narratorWrap.Visible = false;

        for _, child in ipairs(u88.subMenuFrame:GetChildren()) do
            child:Destroy();
        end;

        u88.subMenuFrame.Visible = true;
        local v349 = #p348 <= 2 and 1 or 2;
        local math_ceil_ret = math.ceil(#p348 / v349);
        local math_max_ret = math.max(1, math_ceil_ret);
        local math_floor_ret = math.floor(110 / math_max_ret);
        local math_min_ret = math.min(34, math_floor_ret);

        for i, v in ipairs(p348) do
            local math_floor_ret2 = math.floor((i - 1) / v349);
            local v350 = v349 == 2 and ((i - 1) % v349 == 0 and 0 or 0.51) or 0;
            local TextButton = Instance.new("TextButton");
            TextButton.Name = "Sub_" .. tostring(i);
            TextButton.BackgroundTransparency = 1;
            TextButton.Position = UDim2.new(v350, 24, 0, math_floor_ret2 * math_min_ret);
            TextButton.Size = UDim2.new(v349 == 2 and 0.48 or 1, -26, 0, math_min_ret);
            TextButton.FontFace = Font_fromEnum_ret;
            TextButton.TextSize = #p348 > 5 and 13 or 15;
            TextButton.TextColor3 = InventoryChrome.ButtonColors.Text;
            TextButton.Text = "* " .. v.label;
            TextButton.TextXAlignment = Enum.TextXAlignment.Left;
            TextButton.TextYAlignment = Enum.TextYAlignment.Center;
            TextButton.AutoButtonColor = false;
            TextButton.ZIndex = 10;
            TextButton.Parent = u88.subMenuFrame;
            local subMenuFrame = u88.subMenuFrame;
            local v351 = "SubHeart_" .. tostring(i);
            local redSoul = LazySkeletonConfig.FX.redSoul;
            local FX_CELL = LazySkeletonConfig.FX_CELL;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = v351;
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = u5;
            ImageLabel.ImageRectOffset = redSoul;
            ImageLabel.ImageRectSize = FX_CELL;
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.ZIndex = 11;
            ImageLabel.Parent = subMenuFrame;
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.Position = UDim2.new(v350, 11, 0, math_floor_ret2 * math_min_ret + math.floor(math_min_ret * 0.5));
            ImageLabel.Size = UDim2.fromOffset(14, 14);
            ImageLabel.Visible = i == 1;
            table.insert(u89.subItems, {
                btn = TextButton,
                heart = ImageLabel,
                onPick = v.onPick,
                gold = v.gold == true
            });
            TextButton.MouseEnter:Connect(function() -- Line: 2149
                -- upvalues: u89 (ref), i (copy), u87 (ref)
                if u89.mode == "submenu" and u89.subSelected ~= i then
                    u89.subSelected = i;
                    u87:Play("hover");

                    for i2, v2 in ipairs(u89.subItems) do
                        v2.heart.Visible = i2 == i;
                    end;
                end;
            end);
            TextButton.Activated:Connect(function() -- Line: 2158
                -- upvalues: u89 (ref), u87 (ref), v (copy)
                if u89.mode == "submenu" then
                    u87:Play("select");
                    v.onPick();
                end;
            end);
        end;

        local TextButton = Instance.new("TextButton");
        TextButton.Name = "SubBack";
        TextButton.AnchorPoint = Vector2.new(1, 1);
        TextButton.Position = UDim2.new(1, 0, 1, 2);
        TextButton.Size = UDim2.fromOffset(118, 22);
        TextButton.BackgroundTransparency = 1;
        TextButton.FontFace = Font_fromEnum_ret;
        TextButton.TextSize = 11;
        TextButton.TextColor3 = InventoryChrome.ButtonColors.Text;
        TextButton.Text = "[X] BACK";
        TextButton.TextXAlignment = Enum.TextXAlignment.Right;
        TextButton.AutoButtonColor = false;
        TextButton.ZIndex = 11;
        TextButton.Parent = u88.subMenuFrame;
        TextButton.Activated:Connect(function() -- Line: 2180
            -- upvalues: u89 (ref), u87 (ref), u187 (ref)
            if u89.mode == "submenu" then
                u87:Play("hover");
                u187();
            end;
        end);
        refreshActionButtons();
    end;

    local function activateAction(p352: string) -- Line: 2189
        -- upvalues: u89 (copy), u87 (copy), u88 (copy), refreshActionButtons (copy), openSubMenu (copy), setNarratorText (copy), LazySkeletonConfig (ref), u188 (ref), startNextBossTurn (copy), refreshHpUi (copy), u86 (copy), showResultScreen (copy), Color3_fromRGB_ret3 (ref), close (copy)
        if u89.mode ~= "menu" then
            return;
        end;

        u87:Play("select");

        if p352 ~= "FIGHT" then
            if p352 == "ACT" then
                openSubMenu({
                    {
                        label = "Check",

                        onPick = function() -- Line: 2209, Name: onPick
                            -- upvalues: u88 (ref), setNarratorText (ref), LazySkeletonConfig (ref), u188 (ref), startNextBossTurn (ref)
                            u88.subMenuFrame.Visible = false;
                            setNarratorText(LazySkeletonConfig.CHECK_TEXT, false);
                            u188("idle1", "1 atk, 1 def. can\'t keep dodging forever. keep attacking.", function() -- Line: 2212
                                -- upvalues: startNextBossTurn (ref)
                                startNextBossTurn();
                            end);
                        end
                    },
                    {
                        label = "Tell a Pun",

                        onPick = function() -- Line: 2219, Name: onPick
                            -- upvalues: u88 (ref), u89 (ref), LazySkeletonConfig (ref), setNarratorText (ref), u188 (ref), startNextBossTurn (ref)
                            u88.subMenuFrame.Visible = false;
                            u89.punIndex = u89.punIndex % #LazySkeletonConfig.ACT_PUNS + 1;
                            local v353 = LazySkeletonConfig.ACT_PUNS[u89.punIndex];
                            local v354 = u89;
                            v354.friendlyCount = v354.friendlyCount + 1;

                            if u89.friendlyCount >= 2 and u89.turn >= 3 then
                                u89.spareReady = true;
                            end;

                            setNarratorText(v353.narration, false);
                            u188("idle2", v353.quip, function() -- Line: 2226
                                -- upvalues: startNextBossTurn (ref)
                                startNextBossTurn();
                            end);
                        end
                    },
                    {
                        label = "Apologize",

                        onPick = function() -- Line: 2233, Name: onPick
                            -- upvalues: u88 (ref), u89 (ref), LazySkeletonConfig (ref), setNarratorText (ref), u188 (ref), startNextBossTurn (ref)
                            u88.subMenuFrame.Visible = false;
                            u89.apologyIndex = math.min(u89.apologyIndex + 1, #LazySkeletonConfig.ACT_APOLOGIZE);
                            local v355 = LazySkeletonConfig.ACT_APOLOGIZE[u89.apologyIndex];
                            local v356 = u89;
                            v356.friendlyCount = v356.friendlyCount + 1;

                            if u89.friendlyCount >= 2 and u89.turn >= 3 then
                                u89.spareReady = true;
                            end;

                            setNarratorText(v355.narration, false);
                            u188("idle1", v355.quip, function() -- Line: 2240
                                -- upvalues: startNextBossTurn (ref)
                                startNextBossTurn();
                            end);
                        end
                    }
                });

                return;
            end;

            if p352 ~= "ITEM" then
                if p352 == "MERCY" then
                    local u357 = u89.spareReady or u89.turn >= 8;
                    openSubMenu({
                        {
                            label = u357 and "Spare (Ready!)" or "Spare",
                            gold = u357,

                            onPick = function() -- Line: 2278, Name: onPick
                                -- upvalues: u88 (ref), u357 (copy), u89 (ref), u86 (ref), u87 (ref), LazySkeletonConfig (ref), u188 (ref), showResultScreen (ref), Color3_fromRGB_ret3 (ref), setNarratorText (ref), startNextBossTurn (ref)
                                u88.subMenuFrame.Visible = false;

                                if not u357 then
                                    setNarratorText("* You tried to spare him. Survive past Phase 2 and ACT friendly first.", false);
                                    u188("dodge", "nah. not buying it yet, pal. survive a bit longer first.", function() -- Line: 2292
                                        -- upvalues: startNextBossTurn (ref)
                                        startNextBossTurn();
                                    end);

                                    return;
                                end;

                                if not u89.sentFinish then
                                    u89.sentFinish = true;
                                    u89.endingKind = "spare";
                                    pcall(u86.onFinish, "spare");
                                end;

                                u87:StopMusic();
                                local v358;

                                if u86.wonBefore then
                                    v358 = LazySkeletonConfig.WIN_REMATCH_LINE;
                                else
                                    v358 = LazySkeletonConfig.WIN_SPARE_LINE;
                                end;

                                u188("idle1", v358, function() -- Line: 2284
                                    -- upvalues: u86 (ref), showResultScreen (ref), Color3_fromRGB_ret3 (ref)
                                    showResultScreen("spare", "SPARED!", u86.wonBefore and "PACIFIST REMATCH COMPLETE! GOOD VIBES ONLY." or "PACIFIST CLEAR! UNLOCKED BAD TIME SURVIVOR + 1 GEM + 50 LUNARIUM!", Color3_fromRGB_ret3);
                                end);
                            end
                        },
                        {
                            label = "Flee",

                            onPick = function() -- Line: 2300, Name: onPick
                                -- upvalues: u88 (ref), u89 (ref), u86 (ref), u87 (ref), u188 (ref), LazySkeletonConfig (ref), close (ref)
                                u88.subMenuFrame.Visible = false;

                                if not u89.sentFinish then
                                    u89.sentFinish = true;
                                    u89.endingKind = "flee";
                                    pcall(u86.onFinish, "flee");
                                end;

                                u87:StopMusic();
                                u188("idle2", LazySkeletonConfig.FLEE_LINE, function() -- Line: 2304
                                    -- upvalues: close (ref)
                                    close();
                                end);
                            end
                        }
                    });
                end;

                return;
            end;

            if #u89.snacksLeft == 0 then
                setNarratorText("* Your pockets are completely empty. Not even a stray ketchup packet.", false);

                return;
            end;

            local v359 = {};

            for i, v in ipairs(u89.snacksLeft) do
                local v361 = {
                    label = string.format("%s (+%d)", v.name, v.heal),

                    onPick = function() -- Line: 2256, Name: onPick
                        -- upvalues: u89 (ref), i (copy), v (copy), refreshHpUi (ref), u87 (ref), u88 (ref), setNarratorText (ref), u188 (ref), startNextBossTurn (ref)
                        table.remove(u89.snacksLeft, i);
                        u89.hp = math.min(92, u89.hp + v.heal);
                        local v360 = u89.kr - math.floor(v.heal * 0.6);
                        u89.kr = math.max(0, v360);
                        refreshHpUi();
                        u87:Play("heal");
                        u88.subMenuFrame.Visible = false;
                        setNarratorText(v.note, false);
                        u188("idle2", v.quip, function() -- Line: 2264
                            -- upvalues: startNextBossTurn (ref)
                            startNextBossTurn();
                        end);
                    end
                };
                table.insert(v359, v361);
            end;

            openSubMenu(v359);

            return;
        end;

        u89.mode = "fightBar";
        u89.barPos = 0.05;
        u89.barDir = 1;
        u89.barStruck = false;
        u88.narratorWrap.Visible = false;
        u88.subMenuFrame.Visible = false;
        u88.fightBarFrame.Visible = true;
        u88.fightCursor.Position = UDim2.new(u89.barPos, 0, 0.5, 0);
        u88.screenTap.Visible = true;
        refreshActionButtons();
    end;

    for i, v in ipairs(u88.actionBtns) do
        v.btn.MouseEnter:Connect(function() -- Line: 2314
            -- upvalues: u89 (copy), i (copy), u87 (copy), refreshActionButtons (copy)
            if u89.mode == "menu" then
                if u89.selectedAction ~= i then
                    u89.selectedAction = i;
                    u87:Play("hover");
                end;

                refreshActionButtons();
            end;
        end);
        v.btn.Activated:Connect(function() -- Line: 2323
            -- upvalues: u89 (copy), i (copy), refreshActionButtons (copy), activateAction (copy), v (copy)
            if u89.mode == "menu" then
                u89.selectedAction = i;
                refreshActionButtons();
                activateAction(v.key);
            end;
        end);
    end;

    local function tryBlueJump(p362) -- Line: 2335
        -- upvalues: u89 (copy), u6 (ref), u7 (ref)
        if u89.mode ~= "dodge" or not (u89.soulBlue and (u89.grounded and not u89.slamming)) then
            return;
        end;

        local gravDir = u89.gravDir;
        local v363;

        if p362 == nil or (p362 == Enum.KeyCode.Space or gravDir == 1 and (p362 == Enum.KeyCode.W or p362 == Enum.KeyCode.Up)) or (gravDir == 3 and (p362 == Enum.KeyCode.S or p362 == Enum.KeyCode.Down) or gravDir == 2 and (p362 == Enum.KeyCode.D or p362 == Enum.KeyCode.Right)) then
            v363 = true;
        elseif gravDir == 0 then
            v363 = p362 == Enum.KeyCode.A and true or p362 == Enum.KeyCode.Left;
        else
            v363 = false;
        end;

        if not v363 then
            return;
        end;

        u89.soulVx = -u6[gravDir] * 305;
        u89.soulVy = -u7[gravDir] * 305;
        u89.grounded = false;
    end;

    local function isJumpHeld() -- Line: 2349
        -- upvalues: u89 (copy), u91 (copy)
        if u89.touchJumpHeld or u91[Enum.KeyCode.Space] then
            return true;
        end;

        local gravDir = u89.gravDir;

        if gravDir == 1 then
            return u91[Enum.KeyCode.W] == true and true or u91[Enum.KeyCode.Up] == true;
        end;

        if gravDir == 3 then
            return u91[Enum.KeyCode.S] == true and true or u91[Enum.KeyCode.Down] == true;
        end;

        if gravDir == 2 then
            return u91[Enum.KeyCode.D] == true and true or u91[Enum.KeyCode.Right] == true;
        end;

        return u91[Enum.KeyCode.A] == true and true or u91[Enum.KeyCode.Left] == true;
    end;

    u88.screenTap.Activated:Connect(function() -- Line: 2362
        -- upvalues: u89 (copy), u88 (copy), LazySkeletonConfig (ref), u87 (copy), ReducedMotionEnabled (copy)
        if u89.mode == "fightBar" then
            if not u89.barStruck then
                if u89.mode ~= "fightBar" then
                    return;
                end;

                u89.barStruck = true;
                u89.mode = "slashAnim";
                u89.slashTimer = 0;
                u88.screenTap.Visible = false;
                u88.slashSprite.ImageRectOffset = LazySkeletonConfig.SLASH_FRAMES[1];
                u88.slashSprite.Visible = true;
                u87:Play("slash");

                if ReducedMotionEnabled then
                    return;
                end;

                u89.shakeMag = math.max(u89.shakeMag, 5);
                u89.shakeTime = math.max(u89.shakeTime, 0.14);
            end;
        elseif u89.mode == "bossTalk" then
            if not u89.talkDone then
                u89.talkLen = #u89.talkFull;
                u88.bubbleText.Text = u89.talkFull;
                u89.talkDone = true;

                return;
            end;

            if u89.talkAfter then
                local talkAfter = u89.talkAfter;
                u89.talkAfter = nil;
                talkAfter();
            end;
        end;
    end);
    u88.touchJumpBtn.InputBegan:Connect(function(p364) -- Line: 2378
        -- upvalues: u89 (copy), u6 (ref), u7 (ref)
        if p364.UserInputType == Enum.UserInputType.Touch or p364.UserInputType == Enum.UserInputType.MouseButton1 then
            u89.touchJumpHeld = true;

            if u89.mode == "dodge" and (u89.soulBlue and u89.grounded) then
                if u89.slamming then
                    return;
                end;

                local gravDir = u89.gravDir;
                u89.soulVx = -u6[gravDir] * 305;
                u89.soulVy = -u7[gravDir] * 305;
                u89.grounded = false;
            end;
        end;
    end);
    u88.touchJumpBtn.InputEnded:Connect(function() -- Line: 2384
        -- upvalues: u89 (copy)
        u89.touchJumpHeld = false;
    end);
    table.insert(u90, UserInputService.InputBegan:Connect(function(p365, p366) -- Line: 2388
        -- upvalues: u89 (copy), u91 (copy), close (copy), tryBlueJump (copy), u88 (copy), LazySkeletonConfig (ref), u87 (copy), ReducedMotionEnabled (copy), u187 (ref), refreshActionButtons (copy), activateAction (copy)
        if u89.closed then
            return;
        end;

        if p365.UserInputType == Enum.UserInputType.Touch then
            if u89.mode == "dodge" and not p366 then
                u89.dragTouch = p365;
                u89.dragLast = p365.Position;
            end;

            return;
        end;

        local KeyCode = p365.KeyCode;
        u91[KeyCode] = true;

        if u89.mode == "dodge" then
            if KeyCode == Enum.KeyCode.Escape then
                close();

                return;
            end;

            tryBlueJump(KeyCode);

            return;
        end;

        if u89.mode == "fightBar" then
            if KeyCode == Enum.KeyCode.Space or (KeyCode == Enum.KeyCode.Return or KeyCode == Enum.KeyCode.Z) then
                if not u89.barStruck then
                    if u89.mode ~= "fightBar" then
                        return;
                    end;

                    u89.barStruck = true;
                    u89.mode = "slashAnim";
                    u89.slashTimer = 0;
                    u88.screenTap.Visible = false;
                    u88.slashSprite.ImageRectOffset = LazySkeletonConfig.SLASH_FRAMES[1];
                    u88.slashSprite.Visible = true;
                    u87:Play("slash");

                    if ReducedMotionEnabled then
                        return;
                    end;

                    u89.shakeMag = math.max(u89.shakeMag, 5);
                    u89.shakeTime = math.max(u89.shakeTime, 0.14);

                    return;
                end;
            elseif KeyCode == Enum.KeyCode.X or (KeyCode == Enum.KeyCode.Backspace or KeyCode == Enum.KeyCode.Escape) then
                u87:Play("hover");
                u187();
            end;

            return;
        end;

        if u89.mode == "bossTalk" then
            if KeyCode == Enum.KeyCode.Space or (KeyCode == Enum.KeyCode.Return or KeyCode == Enum.KeyCode.Z) then
                if not u89.talkDone then
                    u89.talkLen = #u89.talkFull;
                    u88.bubbleText.Text = u89.talkFull;
                    u89.talkDone = true;

                    return;
                end;

                if u89.talkAfter then
                    local talkAfter = u89.talkAfter;
                    u89.talkAfter = nil;
                    talkAfter();

                    return;
                end;
            elseif KeyCode == Enum.KeyCode.Escape then
                close();
            end;

            return;
        end;

        if u89.mode == "menu" then
            if KeyCode == Enum.KeyCode.A or KeyCode == Enum.KeyCode.Left then
                u89.selectedAction = u89.selectedAction <= 1 and 4 or u89.selectedAction - 1;
                u87:Play("hover");
                refreshActionButtons();

                return;
            end;

            if KeyCode ~= Enum.KeyCode.D and KeyCode ~= Enum.KeyCode.Right then
                if KeyCode == Enum.KeyCode.Return or (KeyCode == Enum.KeyCode.Z or KeyCode == Enum.KeyCode.Space) then
                    activateAction(u88.ACTION_DEFS[u89.selectedAction].key);

                    return;
                end;

                if KeyCode == Enum.KeyCode.Escape then
                    close();
                end;

                return;
            end;

            u89.selectedAction = u89.selectedAction >= 4 and 1 or u89.selectedAction + 1;
            u87:Play("hover");
            refreshActionButtons();

            return;
        end;

        if u89.mode ~= "submenu" then
            if (u89.mode == "ending" or u89.mode == "defeat") and KeyCode == Enum.KeyCode.Escape then
                close();

                return;
            end;

            if u89.mode == "ending" and (KeyCode == Enum.KeyCode.Return or (KeyCode == Enum.KeyCode.Space or KeyCode == Enum.KeyCode.Z)) then
                close();
            end;

            return;
        end;

        local v367 = #u89.subItems;

        if KeyCode == Enum.KeyCode.X or (KeyCode == Enum.KeyCode.Backspace or KeyCode == Enum.KeyCode.Escape) then
            u87:Play("hover");
            u187();

            return;
        end;

        if v367 <= 0 or KeyCode ~= Enum.KeyCode.W and (KeyCode ~= Enum.KeyCode.Up and (KeyCode ~= Enum.KeyCode.A and KeyCode ~= Enum.KeyCode.Left)) then
            if v367 <= 0 or KeyCode ~= Enum.KeyCode.S and (KeyCode ~= Enum.KeyCode.Down and (KeyCode ~= Enum.KeyCode.D and KeyCode ~= Enum.KeyCode.Right)) then
                if v367 > 0 and (KeyCode == Enum.KeyCode.Return or (KeyCode == Enum.KeyCode.Z or KeyCode == Enum.KeyCode.Space)) then
                    u87:Play("select");
                    u89.subItems[u89.subSelected].onPick();
                end;

                return;
            end;

            u89.subSelected = v367 <= u89.subSelected and 1 or u89.subSelected + 1;
            u87:Play("hover");

            for i, v in ipairs(u89.subItems) do
                v.heart.Visible = i == u89.subSelected;
            end;

            return;
        end;

        if u89.subSelected > 1 then
            v367 = u89.subSelected - 1;
        end;

        u89.subSelected = v367;
        u87:Play("hover");

        for i, v in ipairs(u89.subItems) do
            v.heart.Visible = i == u89.subSelected;
        end;
    end));
    table.insert(u90, UserInputService.InputChanged:Connect(function(p368) -- Line: 2485
        -- upvalues: u89 (copy)
        if u89.closed or u89.mode ~= "dodge" then
            return;
        end;

        if p368 == u89.dragTouch and u89.dragLast then
            local v369 = (p368.Position - u89.dragLast) / math.max(0.45, u89.uiScale);
            u89.dragLast = p368.Position;

            if u89.soulBlue then
                if u89.gravDir == 1 or u89.gravDir == 3 then
                    u89.soulX = math.clamp(u89.soulX + v369.X * 1.15, u89.curX1 + 8 + 2, u89.curX2 - 8 - 2);

                    if math.abs(v369.X) > 0.6 then
                        u89.soulMoved = true;
                    end;
                else
                    u89.soulY = math.clamp(u89.soulY + v369.Y * 1.15, u89.curY1 + 8 + 2, u89.curY2 - 8 - 2);

                    if math.abs(v369.Y) > 0.6 then
                        u89.soulMoved = true;
                    end;
                end;
            else
                u89.soulX = math.clamp(u89.soulX + v369.X * 1.15, u89.curX1 + 8 + 2, u89.curX2 - 8 - 2);
                u89.soulY = math.clamp(u89.soulY + v369.Y * 1.15, u89.curY1 + 8 + 2, u89.curY2 - 8 - 2);

                if math.abs(v369.X) > 0.6 or math.abs(v369.Y) > 0.6 then
                    u89.soulMoved = true;
                end;
            end;
        end;
    end));
    table.insert(u90, UserInputService.InputEnded:Connect(function(p370) -- Line: 2506
        -- upvalues: u89 (copy), u91 (copy)
        if p370 == u89.dragTouch then
            u89.dragTouch = nil;
            u89.dragLast = nil;
        end;

        if p370.KeyCode then
            u91[p370.KeyCode] = nil;
        end;
    end));

    local function moveToward(p371: number, p372: number, p373: number) -- Line: 2519
        if math.abs(p372 - p371) <= p373 then
            return p372;
        end;

        if p371 >= p372 then
            p373 = -p373;
        end;

        return p371 + p373;
    end;

    table.insert(u90, RunService.RenderStepped:Connect(function(p374) -- Line: 2524
        -- upvalues: u89 (copy), u87 (copy), syncArenaFrame (copy), u88 (copy), LazySkeletonConfig (ref), ReducedMotionEnabled (copy), refreshHpUi (copy), u2 (ref), Color3_fromRGB_ret9 (ref), u188 (ref), showResultScreen (copy), Color3_fromRGB_ret7 (ref), Color3_new_ret2 (ref), Color3_new_ret (ref), finishFightStrike (copy), u91 (copy), u6 (ref), u7 (ref), isJumpHeld (copy), stepPhaseSpawner (copy), Color3_fromRGB_ret3 (ref), applyContinuousHit (copy), clearDodgeEntities (copy), u187 (ref)
        if u89.closed then
            return;
        end;

        local math_min_ret = math.min(p374, 0.045);
        local v375 = u89;
        v375.animClock = v375.animClock + math_min_ret;
        u87:StepMusic(math_min_ret);

        if u89.curX1 ~= u89.tgtX1 or (u89.curY1 ~= u89.tgtY1 or (u89.curX2 ~= u89.tgtX2 or u89.curY2 ~= u89.tgtY2)) then
            local v376 = math_min_ret * 1350;
            local curX1 = u89.curX1;
            local tgtX1 = u89.tgtX1;

            if math.abs(tgtX1 - curX1) > v376 then
                local v377;

                if curX1 < tgtX1 then
                    v377 = v376;
                else
                    v377 = -v376;
                end;

                tgtX1 = curX1 + v377;
            end;

            u89.curX1 = tgtX1;
            local curY1 = u89.curY1;
            local tgtY1 = u89.tgtY1;

            if math.abs(tgtY1 - curY1) > v376 then
                local v378;

                if curY1 < tgtY1 then
                    v378 = v376;
                else
                    v378 = -v376;
                end;

                tgtY1 = curY1 + v378;
            end;

            u89.curY1 = tgtY1;
            local curX2 = u89.curX2;
            local tgtX2 = u89.tgtX2;

            if math.abs(tgtX2 - curX2) > v376 then
                local v379;

                if curX2 < tgtX2 then
                    v379 = v376;
                else
                    v379 = -v376;
                end;

                tgtX2 = curX2 + v379;
            end;

            u89.curX2 = tgtX2;
            local curY2 = u89.curY2;
            local tgtY2 = u89.tgtY2;

            if math.abs(tgtY2 - curY2) > v376 then
                if curY2 >= tgtY2 then
                    v376 = -v376;
                end;

                tgtY2 = curY2 + v376;
            end;

            u89.curY2 = tgtY2;
            syncArenaFrame();
        end;

        if u89.bossPose == "idle1" or u89.bossPose == "idle2" then
            local bossSprite = u88.bossSprite;
            local v380 = math.floor(u89.animClock * 2.6) % 2 == 0 and "idle1" or "idle2";
            bossSprite.ImageRectOffset = LazySkeletonConfig.POSES[v380] or LazySkeletonConfig.POSES.idle1;
            bossSprite.ImageRectSize = LazySkeletonConfig.CELL;
        end;

        local v381 = u89;
        v381.bossOffsetX = v381.bossOffsetX + (u89.bossOffsetTargetX - u89.bossOffsetX) * math.min(1, math_min_ret * 15);
        local v382 = u89;
        v382.bossOffsetY = v382.bossOffsetY + (u89.bossOffsetTargetY - u89.bossOffsetY) * math.min(1, math_min_ret * 15);
        local v383 = (ReducedMotionEnabled or u89.bossPose == "sleep") and 0 or math.sin(u89.animClock * (u89.turn >= 6 and 7.2 or 3.8)) * 2.4;
        u88.bossSprite.Position = UDim2.fromOffset(math.round(320 + u89.bossOffsetX), (math.round(140 + u89.bossOffsetY + v383)));

        if u88.sweatLbl.Visible then
            local sweatLbl = u88.sweatLbl;
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_round_ret = math.round(366 + u89.bossOffsetX);
            local v384 = math.sin(u89.animClock * 9) * 3 + 102;
            sweatLbl.Position = UDim2_fromOffset(math_round_ret, (math.round(v384)));
        end;

        if u89.missFloatT > 0 and u88.missLabel.Visible then
            local v385 = u89;
            v385.missFloatT = v385.missFloatT + math_min_ret;
            local v386 = math.min(1, u89.missFloatT / 0.28) * 3.141592653589793 * 0.5;
            local v387 = math.sin(v386) * 16;
            u88.missLabel.Position = UDim2.fromOffset(320, (math.round(74 - v387)));
        end;

        if u89.narTyping and u88.narratorWrap.Visible then
            local v388 = u89;
            v388.narChars = v388.narChars + math_min_ret * 38;
            local v389 = utf8.len(u89.narFull) or #u89.narFull;
            local math_floor_ret = math.floor(u89.narChars);

            if v389 <= math_floor_ret then
                u89.narTyping = false;
                u88.narratorBody.MaxVisibleGraphemes = -1;
            elseif u88.narratorBody.MaxVisibleGraphemes < math_floor_ret then
                u88.narratorBody.MaxVisibleGraphemes = math_floor_ret;
                local string_sub_ret = string.sub(u89.narFull, math_floor_ret, math_floor_ret);
                local os_clock_ret = os.clock();

                if u89.mode == "menu" and (string_sub_ret ~= " " and (string_sub_ret ~= "\n" and os_clock_ret - u89.narTickClock >= 0.052)) then
                    u89.narTickClock = os_clock_ret;
                    u87:Play("hover");
                end;
            end;
        end;

        if u89.shakeTime > 0 then
            local v390 = u89;
            v390.shakeTime = v390.shakeTime - math_min_ret;
            local v391 = (math.random() * 2 - 1) * u89.shakeMag * u89.uiScale;
            local v392 = (math.random() * 2 - 1) * u89.shakeMag * u89.uiScale;
            u88.stage.Position = UDim2.fromOffset(math.round(u89.stageCenterX + v391), (math.round(u89.stageCenterY + v392)));
        else
            u88.stage.Position = UDim2.fromOffset(math.round(u89.stageCenterX), (math.round(u89.stageCenterY)));
            u89.shakeMag = 0;
        end;

        if u89.kr > 0 and (u89.hp > 1 and (u89.mode ~= "shatter" and (u89.mode ~= "defeat" and u89.mode ~= "ending"))) then
            local v393 = u89.kr >= 40 and 0.05 or (u89.kr >= 30 and 0.1 or (u89.kr >= 20 and 0.18 or (u89.kr >= 10 and 0.33 or 0.66)));
            local v394 = u89;
            v394.krTick = v394.krTick + math_min_ret;

            if v393 <= u89.krTick then
                local v395 = u89;
                v395.krTick = v395.krTick - v393;
                local v396 = u89;
                v396.kr = v396.kr - 1;
                u89.hp = math.max(1, u89.hp - 1);
                refreshHpUi();
            end;
        end;

        if u89.mode == "shatter" then
            local v397 = u89;
            v397.shatterTimer = v397.shatterTimer + math_min_ret;

            if u89.shatterTimer >= 0.34 and not u89.shatterCracked then
                u89.shatterCracked = true;
                u88.soulImg.Image = u2;
                u88.soulImg.ImageRectOffset = LazySkeletonConfig.POSES.brokenHeart;
                u88.soulImg.ImageRectSize = LazySkeletonConfig.CELL;
                u88.soulImg.Size = UDim2.fromOffset(48, 48);

                if not ReducedMotionEnabled then
                    u89.shakeMag = math.max(u89.shakeMag, 9);
                    u89.shakeTime = math.max(u89.shakeTime, 0.25);
                end;
            end;

            if u89.shatterTimer >= 0.92 and not u89.shatterBurst then
                u89.shatterBurst = true;
                u88.soulImg.Visible = false;

                for i = 1, 6 do
                    local v398 = -2.670353755551324 + (i - 1) * 0.43982297150257105 + (math.random() - 0.5) * 0.25;
                    local v399 = 95 + math.random() * 85;
                    local Frame = Instance.new("Frame");
                    Frame.Name = "HeartShard" .. tostring(i);
                    Frame.BackgroundColor3 = Color3_fromRGB_ret9;
                    Frame.BorderSizePixel = 0;
                    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
                    Frame.Size = UDim2.fromOffset(6, 6);
                    Frame.Position = UDim2.fromOffset(math.round(u89.soulX - u89.curX1), (math.round(u89.soulY - u89.curY1)));
                    Frame.ZIndex = 16;
                    Frame.Parent = u88.bulletLayer;
                    local shards = u89.shards;
                    local v400 = {
                        frame = Frame,
                        x = u89.soulX,
                        y = u89.soulY,
                        vx = math.cos(v398) * v399,
                        vy = math.sin(v398) * v399 - 55
                    };
                    table.insert(shards, v400);
                    local _ = i;
                end;
            end;

            for _, v in ipairs(u89.shards) do
                v.vy = v.vy + math_min_ret * 440;
                v.x = v.x + v.vx * math_min_ret;
                v.y = v.y + v.vy * math_min_ret;
                v.frame.Position = UDim2.fromOffset(math.round(v.x - u89.curX1), (math.round(v.y - u89.curY1)));
            end;

            if u89.shatterTimer >= 1.65 then
                for _, v in ipairs(u89.shards) do
                    v.frame:Destroy();
                end;

                table.clear(u89.shards);
                u88.soulImg.Visible = false;
                u188("dodge", LazySkeletonConfig.DEFEAT_LINE, function() -- Line: 2646
                    -- upvalues: showResultScreen (ref), Color3_fromRGB_ret7 (ref)
                    showResultScreen("defeat", "GAME OVER", "YOU RAN OUT OF HP. STAY DETERMINED AND TRY AGAIN.", Color3_fromRGB_ret7);
                end);
            end;

            return;
        end;

        if u89.mode == "slashAnim" then
            local v401 = u89;
            v401.slashTimer = v401.slashTimer + math_min_ret;
            local v402 = math.floor(u89.slashTimer / 0.055) + 1;
            local math_clamp_ret = math.clamp(v402, 1, #LazySkeletonConfig.SLASH_FRAMES);
            u88.slashSprite.ImageRectOffset = LazySkeletonConfig.SLASH_FRAMES[math_clamp_ret];
            local v403 = math.floor(u89.slashTimer * 24) % 2 == 0;
            local v404;

            if v403 then
                v404 = Color3_new_ret2;
            else
                v404 = Color3_new_ret;
            end;

            u88.fightCursor.BackgroundColor3 = v404;
            local v405;

            if v403 then
                v405 = Color3_new_ret;
            else
                v405 = Color3_new_ret2;
            end;

            u88.fightCursorStroke.Color = v405;

            if u89.slashTimer >= 0.22 then
                finishFightStrike();
            end;

            return;
        end;

        if u89.mode == "bossTalk" then
            if u89.talkDone then
                local v406 = u89;
                v406.talkHold = v406.talkHold + math_min_ret;

                if u89.talkHold >= 1.45 and u89.talkAfter then
                    local talkAfter = u89.talkAfter;
                    u89.talkAfter = nil;
                    talkAfter();
                end;
            else
                local v407 = u89;
                v407.talkAcc = v407.talkAcc + math_min_ret;

                while u89.talkAcc >= 0.025 and u89.talkLen < #u89.talkFull do
                    local v408 = u89;
                    v408.talkAcc = v408.talkAcc - 0.025;
                    local v409 = u89;
                    v409.talkLen = v409.talkLen + 1;
                    local v410 = u89.talkFull:sub(u89.talkLen, u89.talkLen);
                    u88.bubbleText.Text = u89.talkFull:sub(1, u89.talkLen);

                    if v410 ~= " " and (v410 ~= "." and u89.talkLen % 2 == 1) then
                        u87:Play("voice");
                    end;
                end;

                if u89.talkLen >= #u89.talkFull then
                    u89.talkDone = true;
                    u89.talkHold = 0;

                    return;
                end;
            end;

            return;
        end;

        if u89.mode == "fightBar" and not u89.barStruck then
            local v411 = u89;
            v411.barPos = v411.barPos + u89.barDir * math_min_ret * 1.25;
            local v412 = math.floor(u89.animClock * 12) % 2 == 0;
            local v413;

            if v412 then
                v413 = Color3_new_ret2;
            else
                v413 = Color3_new_ret;
            end;

            u88.fightCursor.BackgroundColor3 = v413;
            local v414;

            if v412 then
                v414 = Color3_new_ret;
            else
                v414 = Color3_new_ret2;
            end;

            u88.fightCursorStroke.Color = v414;

            if u89.barPos < 0.96 then
                u88.fightCursor.Position = UDim2.new(u89.barPos, 0, 0.5, 0);

                return;
            end;

            u89.barPos = 0.96;

            if not u89.barStruck then
                if u89.mode ~= "fightBar" then
                    return;
                end;

                u89.barStruck = true;
                u89.mode = "slashAnim";
                u89.slashTimer = 0;
                u88.screenTap.Visible = false;
                u88.slashSprite.ImageRectOffset = LazySkeletonConfig.SLASH_FRAMES[1];
                u88.slashSprite.Visible = true;
                u87:Play("slash");

                if ReducedMotionEnabled then
                    return;
                end;

                u89.shakeMag = math.max(u89.shakeMag, 5);
                u89.shakeTime = math.max(u89.shakeTime, 0.14);
            end;

            return;
        end;

        if u89.mode == "dodge" then
            local v415 = u89;
            v415.dodgeTime = v415.dodgeTime + math_min_ret;

            if u88.blackoutCurtain.Visible and u89.dodgeTime >= u89.blackoutUntil then
                u88.blackoutCurtain.Visible = false;
            end;

            local v416 = 0;
            local v417 = 0;

            if u91[Enum.KeyCode.A] or u91[Enum.KeyCode.Left] then
                v416 = v416 - 1;
            end;

            if u91[Enum.KeyCode.D] or u91[Enum.KeyCode.Right] then
                v416 = v416 + 1;
            end;

            if u91[Enum.KeyCode.W] or u91[Enum.KeyCode.Up] then
                v417 = v417 - 1;
            end;

            if u91[Enum.KeyCode.S] or u91[Enum.KeyCode.Down] then
                v417 = v417 + 1;
            end;

            local soulX = u89.soulX;
            local soulY = u89.soulY;
            local v418 = u89.curX1 + 8 + 2;
            local v419 = u89.curX2 - 8 - 2;
            local v420 = u89.curY1 + 8 + 2;
            local v421 = u89.curY2 - 8 - 2;

            if u89.soulBlue then
                local gravDir = u89.gravDir;
                local v422 = u6[gravDir];
                local v423 = u7[gravDir];

                if u89.slamming then
                    local v424 = u89;
                    v424.soulX = v424.soulX + u89.soulVx * math_min_ret;
                    local v425 = u89;
                    v425.soulY = v425.soulY + u89.soulVy * math_min_ret;
                    local v426;

                    if gravDir == 1 and v421 <= u89.soulY or (gravDir == 3 and u89.soulY <= v420 or gravDir == 2 and u89.soulX <= v418) then
                        v426 = true;
                    elseif gravDir == 0 then
                        v426 = v419 <= u89.soulX;
                    else
                        v426 = false;
                    end;

                    if v426 then
                        u89.soulX = math.clamp(u89.soulX, v418, v419);
                        u89.soulY = math.clamp(u89.soulY, v420, v421);
                        u89.soulVx = 0;
                        u89.soulVy = 0;
                        u89.slamming = false;
                        u89.grounded = true;
                        u87:Play("slam");

                        if not ReducedMotionEnabled then
                            u89.shakeMag = math.max(u89.shakeMag, 9);
                            u89.shakeTime = math.max(u89.shakeTime, 0.16);
                        end;

                        if u89.slamNonLethal and u89.hp > 1 then
                            u89.hp = math.max(1, u89.hp - 1);
                            refreshHpUi();
                        end;
                    end;
                else
                    if gravDir == 1 or gravDir == 3 then
                        u89.soulX = math.clamp(u89.soulX + v416 * 178 * math_min_ret, v418, v419);
                    else
                        u89.soulY = math.clamp(u89.soulY + v417 * 178 * math_min_ret, v420, v421);
                    end;

                    local v427 = u89.soulVx * v422 + u89.soulVy * v423 < 0 and not isJumpHeld() and 1.65 or 1;
                    local v428 = u89;
                    v428.soulVx = v428.soulVx + v422 * 780 * v427 * math_min_ret;
                    local v429 = u89;
                    v429.soulVy = v429.soulVy + v423 * 780 * v427 * math_min_ret;
                    local v430 = u89.soulX + u89.soulVx * math_min_ret;
                    local v431 = u89.soulY + u89.soulVy * math_min_ret;
                    u89.grounded = false;

                    if gravDir == 1 and u89.soulVy >= 0 then
                        for _, v in ipairs(u89.platforms) do
                            local v432 = v.y - v.h * 0.5;

                            if v.x - v.w * 0.5 - 4 <= v430 and (v430 <= v.x + v.w * 0.5 + 4 and (soulY + 8 <= v432 + 6 and v432 <= v431 + 8)) then
                                v431 = v432 - 8;
                                u89.soulVy = 0;
                                u89.grounded = true;
                                v430 = math.clamp(v430 + v.vx * math_min_ret, v418, v419);
                                break;
                            end;
                        end;
                    end;

                    if v419 <= v430 then
                        u89.soulVx = 0;

                        if gravDir == 0 then
                            u89.grounded = true;
                        end;
                    elseif v430 <= v418 then
                        u89.soulVx = 0;

                        if gravDir == 2 then
                            u89.grounded = true;
                            v419 = v418;
                        else
                            v419 = v418;
                        end;
                    else
                        v419 = v430;
                    end;

                    if v421 <= v431 then
                        u89.soulVy = 0;

                        if gravDir == 1 then
                            u89.grounded = true;
                        end;
                    elseif v431 <= v420 then
                        u89.soulVy = 0;

                        if gravDir == 3 then
                            u89.grounded = true;
                            v421 = v420;
                        else
                            v421 = v420;
                        end;
                    else
                        v421 = v431;
                    end;

                    u89.soulX = v419;
                    u89.soulY = v421;
                end;
            else
                if v416 ~= 0 and v417 ~= 0 then
                    v416 = v416 * 0.7071;
                    v417 = v417 * 0.7071;
                end;

                u89.soulX = math.clamp(u89.soulX + v416 * 178 * math_min_ret, v418, v419);
                u89.soulY = math.clamp(u89.soulY + v417 * 178 * math_min_ret, v420, v421);
            end;

            local v433 = (math.abs(u89.soulX - soulX) > 0.35 or math.abs(u89.soulY - soulY) > 0.35) and true or u89.soulMoved;
            u89.soulMoved = false;
            u88.soulImg.Position = UDim2.fromOffset(math.round(u89.soulX - u89.curX1), (math.round(u89.soulY - u89.curY1)));
            stepPhaseSpawner();

            for i = #u89.telegraphs, 1, -1 do
                local v434 = u89.telegraphs[i];
                v434.timer = v434.timer + math_min_ret;
                local v435;

                if v434.timer >= v434.dur then
                    v434.frame:Destroy();
                    table.remove(u89.telegraphs, i);
                    v435 = i;
                else
                    local v436 = math.sin(v434.timer * 34) * 0.5 + 0.5;
                    v434.frame.Position = UDim2.fromOffset(math.round(v434.x - u89.curX1), (math.round(v434.y - u89.curY1)));
                    v434.frame.BackgroundTransparency = v436 * 0.22 + 0.52;
                    v434.stroke.Transparency = v436 * 0.35;
                    v435 = i;
                end;
            end;

            for i = #u89.platforms, 1, -1 do
                local v437 = u89.platforms[i];
                v437.life = v437.life - math_min_ret;
                v437.x = v437.x + v437.vx * math_min_ret;
                local v438;

                if v437.life <= 0 then
                    v437.frame:Destroy();
                    table.remove(u89.platforms, i);
                    v438 = i;
                else
                    v437.frame.Position = UDim2.fromOffset(math.round(v437.x - u89.curX1), (math.round(v437.y - u89.curY1)));
                    v438 = i;
                end;
            end;

            local v439 = false;
            local v440 = false;

            for i = #u89.bones, 1, -1 do
                local v441 = u89.bones[i];
                v441.life = v441.life - math_min_ret;
                v441.age = v441.age + math_min_ret;
                v441.baseX = v441.baseX + v441.vx * math_min_ret;
                v441.baseY = v441.baseY + v441.vy * math_min_ret;

                if v441.riseDur > 0 and v441.age < v441.riseDur then
                    local v442 = v441.age / v441.riseDur;
                    local v443 = 1 - (1 - v442) * (1 - v442);
                    v441.x = v441.riseStartX + (v441.baseX - v441.riseStartX) * v443;
                    v441.y = v441.riseStartY + (v441.baseY - v441.riseStartY) * v443;
                elseif v441.age >= v441.retractAt then
                    local v444 = (v441.age - v441.retractAt) / math.max(0.02, v441.retractDur);
                    local math_clamp_ret = math.clamp(v444, 0, 1);
                    v441.x = v441.baseX + (v441.riseStartX - v441.baseX) * math_clamp_ret;
                    v441.y = v441.baseY + (v441.riseStartY - v441.baseY) * math_clamp_ret;
                else
                    v441.x = v441.baseX;
                    v441.y = v441.baseY;
                end;

                local v445;

                if v441.life <= 0 then
                    v441.frame:Destroy();
                    table.remove(u89.bones, i);
                    v445 = i;
                else
                    v441.frame.Position = UDim2.fromOffset(math.round(v441.x - u89.curX1), (math.round(v441.y - u89.curY1)));
                    local v446;

                    if math.abs(u89.soulX - v441.x) < v441.w * 0.44 + 5.5 then
                        v446 = math.abs(u89.soulY - v441.y) < v441.h * 0.46 + 5.5;
                    else
                        v446 = false;
                    end;

                    if v446 and (not v441.cyan or v433) then
                        v445 = i;
                        v439 = true;
                    else
                        v445 = i;
                    end;
                end;
            end;

            for i = #u89.blasters, 1, -1 do
                local v447 = u89.blasters[i];
                v447.timer = v447.timer + math_min_ret;
                local v448;

                if v447.timer < v447.chargeDur then
                    if not ReducedMotionEnabled then
                        local math_clamp_ret = math.clamp(v447.timer / 0.2, 0, 1);
                        local v449 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret) * (1 - math_clamp_ret);
                        v447.skull.Position = UDim2.fromOffset(math.round(v447.skullRestX - v447.dx * 135 * (1 - v449)), (math.round(v447.skullRestY - v447.dy * 135 * (1 - v449))));
                        v447.skull.Rotation = v447.spinStart + (v447.angle - v447.spinStart) * v449;
                        v447.skull.ImageTransparency = (1 - v449) * 0.5;
                    end;

                    local v450 = v447.timer / v447.chargeDur;
                    local v451 = math.sin(v447.timer * 38) * 0.5 + 0.5;
                    local v452 = math.floor(v450 * 4 + v451 * 2) + 2;
                    v447.beamOuter.BackgroundColor3 = Color3_fromRGB_ret3;
                    v447.beamOuter.BackgroundTransparency = 0.68 - v450 * 0.34 - v451 * 0.12;
                    v447.beamOuter.Size = UDim2.fromOffset(v452, 900);
                    v447.beam.BackgroundColor3 = Color3_new_ret2;
                    v447.beam.BackgroundTransparency = 0.78 - v450 * 0.36;
                    local beam = v447.beam;
                    local UDim2_fromOffset = UDim2.fromOffset;
                    local math_floor_ret = math.floor(v452 * 0.45);
                    beam.Size = UDim2_fromOffset(math.max(1, math_floor_ret), 900);
                    v448 = i;
                elseif v447.timer < v447.chargeDur + v447.fireDur then
                    if not v447.fired then
                        v447.fired = true;
                        local skull = v447.skull;
                        skull.ImageRectOffset = LazySkeletonConfig.POSES.blasterFire or LazySkeletonConfig.POSES.idle1;
                        skull.ImageRectSize = LazySkeletonConfig.CELL;
                        v447.skull.Rotation = v447.angle;
                        v447.skull.ImageTransparency = 0;
                        u87:Play("shoot");

                        if not ReducedMotionEnabled then
                            u89.shakeMag = math.max(u89.shakeMag, 6);
                            u89.shakeTime = math.max(u89.shakeTime, 0.16);
                        end;
                    end;

                    local v453 = (v447.timer - v447.chargeDur) / v447.fireDur;

                    if not ReducedMotionEnabled then
                        local v454 = (1 - (1 - math.min(1, v453 * 1.6)) ^ 2) * 26 + v453 * 22;
                        v447.skull.Position = UDim2.fromOffset(math.round(v447.skullRestX - v447.dx * v454), (math.round(v447.skullRestY - v447.dy * v454)));
                    end;

                    v447.skull.ImageTransparency = v453 <= 0.72 and 0 or (v453 - 0.72) / 0.28;
                    local v455;

                    if v453 < 0.12 then
                        v455 = 0.72 + v453 / 0.12 * 0.38;
                    else
                        v455 = 1.1 - v453 * 0.54;
                    end;

                    local math_max_ret = math.max(5, v447.beamWidth * v455);
                    v447.beamOuter.BackgroundColor3 = Color3_fromRGB_ret3;
                    v447.beamOuter.BackgroundTransparency = 0.3 + v453 * 0.58;
                    v447.beamOuter.Size = UDim2.fromOffset(math.round(math_max_ret + 14), 900);
                    v447.beam.BackgroundColor3 = Color3_new_ret2;
                    v447.beam.BackgroundTransparency = v453 <= 0.68 and 0 or (v453 - 0.68) / 0.32;
                    v447.beam.Size = UDim2.fromOffset(math.round(math_max_ret), 900);

                    if v453 < 0.84 then
                        local v456 = u89.soulX - v447.tx;
                        local v457 = u89.soulY - v447.ty;

                        if v456 * v447.dx + v457 * v447.dy >= -8 and math.abs(v456 * -v447.dy + v457 * v447.dx) < math_max_ret * 0.44 + 5.5 then
                            v448 = i;
                            v439 = true;
                            v440 = true;
                        else
                            v448 = i;
                        end;
                    else
                        v448 = i;
                    end;
                else
                    v447.skull:Destroy();
                    v447.beamOuter:Destroy();
                    v447.beam:Destroy();
                    table.remove(u89.blasters, i);
                    v448 = i;
                end;
            end;

            if v439 then
                applyContinuousHit(math_min_ret, v440 and 0.026 or 0.033);

                if u89.mode ~= "dodge" then
                    return;
                end;
            else
                u89.hitAcc = 0.033;
            end;

            if u89.dodgeTime >= u89.dodgeDur and u89.mode == "dodge" then
                u88.blackoutCurtain.Visible = false;

                if u89.phaseIdx == 0 then
                    u89.turn = 1;
                    clearDodgeEntities();
                    u89.tgtX1 = 32;
                    u89.tgtY1 = 250;
                    u89.tgtX2 = 608;
                    u89.tgtY2 = 390;
                    u188("idle1", LazySkeletonConfig.OPENING_AFTER_LINE, function() -- Line: 2982
                        -- upvalues: u87 (ref), u187 (ref)
                        u87:StartMusic();
                        u187();
                    end);

                    return;
                end;

                local v458 = u89;
                v458.turn = v458.turn + 1;
                u187();
            end;
        end;
    end));
    applyViewportScale();
    syncArenaFrame();
    refreshHpUi();

    if Workspace.CurrentCamera then
        local PropertyChangedSignal = Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize");
        table.insert(u90, PropertyChangedSignal:Connect(applyViewportScale));
    end;

    u9 = {
        gui = u88.gui,
        cleanup = close,

        onReward = function(p459: table) -- Line: 3004, Name: onReward
            -- upvalues: u89 (copy)
            if u89.rewardBox and (u89.rewardBox.Parent and p459.firstTime) then
                u89.rewardBox.Text = string.format("UNLOCKED: %s + %d GEM + %d LUNARIUM!\nEQUIP IN WRENCH YOURSELF -> TITLES.", string.upper(p459.title), p459.gems, p459.lunarium);
            end;
        end
    };
    task.spawn(function() -- Line: 3017
        -- upvalues: Workspace (ref), LocalPlayer (copy), u89 (copy), u88 (copy), u87 (copy), ReducedMotionEnabled (copy), TweenService (ref), u86 (copy), LazySkeletonConfig (ref), u188 (ref), u346 (ref)
        local CurrentCamera = Workspace.CurrentCamera;
        local v460;

        if CurrentCamera then
            v460 = CurrentCamera.ViewportSize;
        else
            v460 = Vector2.new(1280, 720);
        end;

        local v461 = v460.X * 0.5;
        local v462 = v460.Y * 0.5;
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart or Character:FindFirstChild("HumanoidRootPart");
        end;

        if CurrentCamera and (Character and Character:IsA("BasePart")) then
            local v463, v464 = CurrentCamera:WorldToViewportPoint(Character.Position + Vector3.new(0, 0.15, 0));

            if v464 and v463.Z > 0 then
                v461 = math.clamp(v463.X, 24, v460.X - 24);
                v462 = math.clamp(v463.Y, 24, v460.Y - 24);
            end;
        end;

        local math_round_ret = math.round(24 * u89.uiScale);
        local math_max_ret = math.max(18, math_round_ret);
        local math_round_ret2 = math.round(16 * u89.uiScale);
        local math_max_ret2 = math.max(14, math_round_ret2);
        u88.introHeart.Position = UDim2.fromOffset(math.round(v461), (math.round(v462)));
        u88.introHeart.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
        u88.introHeart.Visible = true;
        u87:Play("encounter");

        for i = 1, 3 do
            if u89.closed then
                return;
            end;

            u88.root.BackgroundTransparency = 0;
            u88.introHeart.Visible = true;
            task.wait(0.075);
            local v465;

            if i < 3 then
                if u89.closed then
                    return;
                end;

                u88.root.BackgroundTransparency = 1;
                u88.introHeart.Visible = false;
                task.wait(0.07);
                v465 = i;
            else
                v465 = i;
            end;
        end;

        if u89.closed then
            return;
        end;

        task.wait(0.08);

        if u89.closed then
            return;
        end;

        local v466 = u89.stageCenterX + 0 * u89.uiScale;
        local v467 = u89.stageCenterY + 68 * u89.uiScale;

        if not ReducedMotionEnabled then
            local v468 = TweenService:Create(u88.introHeart, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                Position = UDim2.fromOffset(math.round(v466), (math.round(v467))),
                Size = UDim2.fromOffset(math_max_ret2, math_max_ret2)
            });
            v468:Play();
            v468.Completed:Wait();
        end;

        if u89.closed then
            return;
        end;

        u88.introHeart.Visible = false;
        u88.stage.Visible = true;

        if u86.rematch then
            u188("flare", u86.intro or LazySkeletonConfig.REMATCH_PUNCH, function() -- Line: 3077
                -- upvalues: u346 (ref)
                u346(0);
            end);

            return;
        end;

        u188("idle1", u86.intro or LazySkeletonConfig.BATTLE_INTRO, function() -- Line: 3082
            -- upvalues: u188 (ref), LazySkeletonConfig (ref), u346 (ref)
            u188("flare", LazySkeletonConfig.OPENING_SURPRISE_LINE, function() -- Line: 3083
                -- upvalues: u346 (ref)
                u346(0);
            end);
        end);
    end);
end;

return u1;