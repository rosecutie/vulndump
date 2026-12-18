-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local WinterSeason = require(script.Parent.WinterSeason);
local u1 = {};
local u2 = {
    MenuTheme = {
        id = "rbxassetid://97047425681507",
        volume = 0.35
    },
    MenuThemeWinter = {
        id = "rbxassetid://127844294010469",
        volume = 0.35,
        peak = 12
    },
    BattleTheme = {
        id = "rbxassetid://90128825269802",
        volume = 0.42
    },
    RiftLobby = {
        id = "rbxassetid://103430352841325",
        volume = 0.4,
        music = true
    },
    DinerTheme = {
        id = "rbxassetid://118263777115170",
        volume = 0.4,
        music = true
    },
    RiftBattle1 = {
        id = "rbxassetid://139205475884743",
        volume = 0.42,
        music = true,
        battle = true
    },
    RiftBattle2 = {
        id = "rbxassetid://80436215982585",
        volume = 0.42,
        music = true,
        battle = true
    },
    RiftBoss = {
        id = "rbxassetid://109993864111921",
        volume = 0.45,
        music = true,
        battle = true
    },
    BattleHover = {
        id = "rbxassetid://89389288662394",
        volume = 0.14
    },
    BattleUltimate = {
        id = "rbxassetid://98871989611927",
        volume = 0.55
    },
    BattleVictory = {
        id = "rbxassetid://137961253468802",
        volume = 0.7
    },
    BattleDefeat = {
        id = "rbxassetid://89850194331887",
        volume = 0.65
    },
    BattleSelect = {
        id = "rbxassetid://97557396970169",
        volume = 0.23
    },
    BattleBasicConfirm = {
        id = "rbxassetid://105173529206464",
        volume = 0.28
    },
    BattleSkillConfirm = {
        id = "rbxassetid://89271100450968",
        volume = 0.36
    },
    BattleFireRelease = {
        id = "rbxassetid://130467738166878",
        volume = 0.42
    },
    BattleFireImpact = {
        id = "rbxassetid://105504831592879",
        volume = 0.37,
        voices = 3
    },
    BattleWaterRelease = {
        id = "rbxassetid://80353426977502",
        volume = 0.41
    },
    BattleWaterImpact = {
        id = "rbxassetid://77693194272789",
        volume = 0.43,
        voices = 3
    },
    BattleEarthRelease = {
        id = "rbxassetid://120179379189411",
        volume = 0.41
    },
    BattleEarthImpact = {
        id = "rbxassetid://125646701094088",
        volume = 0.45,
        voices = 3
    },
    BattleAirRelease = {
        id = "rbxassetid://76514234492657",
        volume = 0.42,
        start = 0.034
    },
    BattleAirImpact = {
        id = "rbxassetid://115045403752179",
        volume = 0.38,
        voices = 3
    },
    BattleBreak = {
        id = "rbxassetid://109756094995993",
        volume = 0.56,
        voices = 2
    },
    BattleShield = {
        id = "rbxassetid://81922007795200",
        volume = 0.4,
        voices = 2
    },
    BattleHeal = {
        id = "rbxassetid://71772632202515",
        volume = 0.36,
        voices = 2
    },
    BattleSlash = {
        id = "rbxassetid://96804553994055",
        volume = 0.55,
        voices = 2,
        battleEffect = true
    },
    BattleGong = {
        id = "rbxassetid://114736950503685",
        volume = 0.6,
        battleEffect = true
    },
    Jump = {
        id = "rbxassetid://119981133538864",
        volume = 0.5
    },
    JumpWater = {
        id = "rbxassetid://130876795491622",
        volume = 0.5,
        voices = 2
    },
    JumpChicken = {
        id = "rbxassetid://124161076307239",
        volume = 0.5,
        voices = 2
    },
    JumpLegendbot = {
        id = "rbxassetid://118357998790259",
        volume = 0.5,
        voices = 2
    },
    ExscAirJump = {
        id = "rbxassetid://111441066289767",
        volume = 0.62,
        voices = 3
    },
    Trampoline = {
        id = "rbxassetid://98049505972727",
        volume = 0.5,
        voices = 4
    },
    Terraform = {
        id = "rbxassetid://72510783745818",
        volume = 0.65
    },
    Switch = {
        id = "rbxassetid://72334652031620",
        volume = 0.55
    },
    Switch2 = {
        id = "rbxassetid://125598459779857",
        volume = 0.55,
        voices = 2
    },
    GateOpen = {
        id = "rbxassetid://110404798382466",
        volume = 0.6
    },
    GateClose = {
        id = "rbxassetid://88497749014097",
        volume = 0.6
    },
    Pinball = {
        id = "rbxassetid://127914322723307",
        volume = 0.6,
        voices = 4
    },
    SlotStart = {
        id = "rbxassetid://77115826090594",
        volume = 0.6
    },
    SlotWin = {
        id = "rbxassetid://98019297390239",
        volume = 0.65
    },
    WheelSpin = {
        id = "rbxassetid://122589826561334",
        volume = 0.6
    },
    Gong = {
        id = "rbxassetid://114736950503685",
        volume = 0.6
    },
    FlameGo = {
        id = "rbxassetid://112537043349529",
        volume = 0.6
    },
    Checkpoint = {
        id = "rbxassetid://97801437279687",
        volume = 0.6
    },
    Sungate = {
        id = "rbxassetid://134871210172101",
        volume = 0.6
    },
    Hellgate = {
        id = "rbxassetid://90343379442628",
        volume = 0.6
    },
    Forcefield = {
        id = "rbxassetid://81922007795200",
        volume = 0.6
    },
    Punch = {
        id = "rbxassetid://93362861748766",
        volume = 0.55,
        voices = 2
    },
    PunchMiss = {
        id = "rbxassetid://76514234492657",
        volume = 0.5,
        start = 0.034,
        voices = 2
    },
    FireHoseSpray = {
        id = "rbxassetid://107580013341964",
        volume = 0.5,
        voices = 4
    },
    Laser = {
        id = "rbxassetid://73866399665207",
        volume = 0.55,
        voices = 2
    },
    Heart = {
        id = "rbxassetid://133355731153849",
        volume = 0.55,
        voices = 2
    },
    Gunshot = {
        id = "rbxassetid://111525983629852",
        volume = 0.55,
        voices = 2
    },
    ArrowThwip = {
        id = "rbxassetid://127670571326351",
        volume = 0.55,
        voices = 2
    },
    Shotgun = {
        id = "rbxassetid://121457521869084",
        volume = 0.55,
        voices = 2
    },
    Obelisk = {
        id = "rbxassetid://73299846900549",
        volume = 0.55,
        voices = 2
    },
    ChSlash = {
        id = "rbxassetid://115045403752179",
        volume = 0.55,
        voices = 2
    },
    Slash = {
        id = "rbxassetid://96804553994055",
        volume = 0.55,
        voices = 2
    },
    Squirt = {
        id = "rbxassetid://80353426977502",
        volume = 0.55,
        voices = 2
    },
    MissileLaunch = {
        id = "rbxassetid://110111063321672",
        volume = 0.55,
        voices = 2
    },
    DragonRoar = {
        id = "rbxassetid://79271029762421",
        volume = 0.55,
        voices = 2
    },
    Blorb = {
        id = "rbxassetid://88346728865347",
        volume = 0.55,
        voices = 2
    },
    Eat = {
        id = "rbxassetid://85188944487225",
        volume = 0.6,
        voices = 2
    },
    Freeze = {
        id = "rbxassetid://77693194272789",
        volume = 0.6,
        voices = 2
    },
    Balloon = {
        id = "rbxassetid://91437152555094",
        volume = 0.6,
        voices = 2
    },
    Choir = {
        id = "rbxassetid://127277037377446",
        volume = 0.6
    },
    AlreadyUsed = {
        id = "rbxassetid://134244417677164",
        volume = 0.6
    },
    DialogConfirm = {
        id = "rbxassetid://105173529206464",
        volume = 0.55
    },
    PunchLocked = {
        id = "rbxassetid://139069738458038",
        volume = 0.55
    },
    PunchGlass = {
        id = "rbxassetid://109756094995993",
        volume = 0.55
    },
    GhostTrap = {
        id = "rbxassetid://126621680274798",
        volume = 0.6
    },
    BossLaugh = {
        id = "rbxassetid://110650477182443",
        volume = 0.7
    },
    BossBusted = {
        id = "rbxassetid://139995681394134",
        volume = 0.7
    },
    PowerNode = {
        id = "rbxassetid://75464513375927",
        volume = 0.6
    },
    GloveZap = {
        id = "rbxassetid://72310762597378",
        volume = 0.6,
        voices = 2
    },
    JarPop = {
        id = "rbxassetid://83934449873768",
        volume = 0.7,
        voices = 3
    },
    GhostSwoosh = {
        id = "rbxassetid://112354362443108",
        volume = 0.6,
        voices = 3
    },
    NodeOff = {
        id = "rbxassetid://83209320773754",
        volume = 0.5,
        voices = 2
    },
    SpookyLow = {
        id = "rbxassetid://84260937147521",
        volume = 0.6
    },
    SpookyHigh = {
        id = "rbxassetid://123154750755594",
        volume = 0.6
    },
    Trash = {
        id = "rbxassetid://125003438260977",
        volume = 0.6
    },
    DragonBreath = {
        id = "rbxassetid://130467738166878",
        volume = 0.55,
        voices = 2
    },
    PunchOrganic = {
        id = "rbxassetid://80058373944792",
        volume = 0.55
    },
    TileHit = {
        id = "rbxassetid://122416457521309",
        volume = 0.65,
        voices = 3
    },
    TileBreak = {
        id = "rbxassetid://120325863291146",
        volume = 0.65,
        start = 0.01,
        voices = 4
    },
    MetalHit = {
        id = "rbxassetid://74211180355306",
        volume = 0.65,
        voices = 3
    },
    MetalBreak = {
        id = "rbxassetid://124610189121220",
        volume = 0.65,
        voices = 3
    },
    RockHit = {
        id = "rbxassetid://120179379189411",
        volume = 0.65,
        voices = 3
    },
    RockBreak = {
        id = "rbxassetid://125646701094088",
        volume = 0.65,
        voices = 3
    },
    GlassHit = {
        id = "rbxassetid://118583069188922",
        volume = 0.65,
        voices = 3
    },
    TilePlace = {
        id = "rbxassetid://127310145336333",
        volume = 0.6
    },
    Plant = {
        id = "rbxassetid://111016324270597",
        volume = 0.65
    },
    SpliceSuccess = {
        id = "rbxassetid://128281483933332",
        volume = 0.65
    },
    PianoNice = {
        id = "rbxassetid://71772632202515",
        volume = 0.6
    },
    Beep = {
        id = "rbxassetid://99135257106111",
        volume = 0.5
    },
    MonitorBeep = {
        id = "rbxassetid://99135257106111",
        volume = 0.12,
        voices = 2
    },
    Splash = {
        id = "rbxassetid://89514107111134",
        volume = 0.6
    },
    RaceStart = {
        id = "rbxassetid://104639755433503",
        volume = 0.6
    },
    RaceEnd = {
        id = "rbxassetid://129301299003761",
        volume = 0.6
    },
    CumbiaHorns = {
        id = "rbxassetid://117894465862435",
        volume = 0.6
    },
    HubOpen = {
        id = "rbxassetid://139630340523933",
        volume = 0.6
    },
    WeirdHit = {
        id = "rbxassetid://97751716936269",
        volume = 0.6
    },
    BigBoom = {
        id = "rbxassetid://105504831592879",
        volume = 0.6
    },
    Hiss2 = {
        id = "rbxassetid://110903041312742",
        volume = 0.6,
        voices = 3
    },
    Hiss3 = {
        id = "rbxassetid://139159147315609",
        volume = 0.6,
        voices = 3
    },
    Hiss4 = {
        id = "rbxassetid://119664251180069",
        volume = 0.6,
        voices = 3
    },
    Spell1 = {
        id = "rbxassetid://134704351546290",
        volume = 0.6
    },
    Repair = {
        id = "rbxassetid://95184058808092",
        volume = 0.6
    },
    PrivateMsg = {
        id = "rbxassetid://127949842454768",
        volume = 0.55
    },
    Harvest = {
        id = "rbxassetid://132712121269883",
        volume = 0.65
    },
    Lava = {
        id = "rbxassetid://103285174585483",
        volume = 0.65
    },
    Killed = {
        id = "rbxassetid://136721959942911",
        volume = 0.65
    },
    Ouch = {
        id = "rbxassetid://136849716278952",
        volume = 0.65
    },
    Slap = {
        id = "rbxassetid://91594272183006",
        volume = 0.65
    },
    PunchPlayer = {
        id = "rbxassetid://136849716278952",
        volume = 0.65
    },
    GemPickup = {
        id = "rbxassetid://91142147969239",
        volume = 0.55,
        voices = 2
    },
    ItemPickup = {
        id = "rbxassetid://111744735385046",
        volume = 0.55,
        voices = 3
    },
    InventorySelect = {
        id = "rbxassetid://97557396970169",
        volume = 0.45
    },
    Click = {
        id = "rbxassetid://97557396970169",
        volume = 0.4,
        voices = 3
    },
    TabSwitch = {
        id = "rbxassetid://137457531278513",
        volume = 0.4,
        voices = 2
    },
    UiSwoosh = {
        id = "rbxassetid://112354362443108",
        volume = 0.28,
        voices = 3
    },
    UiBlocked = {
        id = "rbxassetid://115153545305855",
        volume = 0.45,
        voices = 2
    },
    Hover = {
        id = "rbxassetid://89389288662394",
        volume = 0.1,
        voices = 2
    },
    BannerTheme = {
        id = "rbxassetid://125258585881315",
        volume = 0.4,
        music = true,
        screen = true
    },
    MoonspireTheme = {
        id = "rbxassetid://97139167257959",
        volume = 0.4,
        music = true,
        screen = true
    },
    PullTheme = {
        id = "rbxassetid://98410492646536",
        volume = 0.45,
        music = true,
        screen = true
    },
    PullTheme5 = {
        id = "rbxassetid://136239304901765",
        volume = 0.45,
        music = true,
        screen = true
    },
    DialogOpen = {
        id = "rbxassetid://108749631317222",
        volume = 0.55,
        start = 0.018
    },
    DialogClose = {
        id = "rbxassetid://138520956094078",
        volume = 0.55,
        start = 0.02
    },
    DialogCancel = {
        id = "rbxassetid://86444473367520",
        volume = 0.55
    },
    DoorOpen = {
        id = "rbxassetid://137359208325740",
        volume = 0.6,
        start = 0.12
    },
    TitleFirstLight = {
        id = "rbxassetid://9116394545",
        volume = 0.22
    },
    TitleLogo = {
        id = "rbxassetid://9116395089",
        volume = 0.4
    },
    TitleClick = {
        id = "rbxassetid://97557396970169",
        volume = 0.35
    },
    TitlePlay = {
        id = "rbxassetid://9125635430",
        volume = 0.4,
        voices = 3
    },
    door_open = {
        id = "rbxassetid://137359208325740",
        volume = 0.6,
        start = 0.12
    },
    door_shut = {
        id = "rbxassetid://136834092358321",
        volume = 0.6,
        start = 0.008
    },
    WorldEnter = {
        id = "rbxassetid://137359208325740",
        volume = 0.6,
        start = 0.12
    },
    WorldLeave = {
        id = "rbxassetid://136834092358321",
        volume = 0.6,
        start = 0.008
    },
    Lock = {
        id = "rbxassetid://74135450731497",
        volume = 0.65
    },
    Equip = {
        id = "rbxassetid://117358946245535",
        volume = 0.55
    },
    Respawn = {
        id = "rbxassetid://97801437279687",
        volume = 0.6
    },
    TradeComplete = {
        id = "rbxassetid://76835299852618",
        volume = 0.6
    },
    TradeError = {
        id = "rbxassetid://115153545305855",
        volume = 0.6
    },
    Achievement = {
        id = "rbxassetid://112756598624888",
        volume = 0.65
    },
    DungeonHub = {
        id = "rbxassetid://78736592991778",
        volume = 0.42,
        music = true,
        dungeon = true
    },
    DungeonBattle1 = {
        id = "rbxassetid://88636481586090",
        volume = 0.45,
        music = true,
        dungeon = true
    },
    DungeonBattle2 = {
        id = "rbxassetid://93294387219705",
        volume = 0.47,
        music = true,
        dungeon = true
    },
    DungeonSlash1 = {
        id = "rbxassetid://140497864489373",
        volume = 0.56,
        voices = 3
    },
    DungeonSlash2 = {
        id = "rbxassetid://108649949191642",
        volume = 0.58,
        voices = 3
    },
    DungeonSlash3 = {
        id = "rbxassetid://124253561965995",
        volume = 0.66,
        voices = 3
    },
    DungeonDash = {
        id = "rbxassetid://132620372420937",
        volume = 0.54,
        voices = 2
    },
    DungeonHit = {
        id = "rbxassetid://108832801357500",
        volume = 0.56,
        voices = 4
    },
    DungeonCrit = {
        id = "rbxassetid://117054854919757",
        volume = 0.68,
        voices = 3
    },
    DungeonBlock = {
        id = "rbxassetid://88921252512708",
        volume = 0.64,
        voices = 3
    },
    DungeonPlayerHurt = {
        id = "rbxassetid://98352879192275",
        volume = 0.64,
        voices = 2
    },
    DungeonMobKill = {
        id = "rbxassetid://86918373942112",
        volume = 0.58,
        voices = 3
    },
    DungeonSlimeSplit = {
        id = "rbxassetid://128045207606831",
        volume = 0.58,
        voices = 3
    },
    DungeonMimic = {
        id = "rbxassetid://101119362737012",
        volume = 0.68,
        voices = 2
    },
    DungeonBossSlam = {
        id = "rbxassetid://106970209867465",
        volume = 0.74,
        voices = 2
    },
    DungeonRoomClear = {
        id = "rbxassetid://71464924122031",
        volume = 0.7,
        voices = 2
    },
    DungeonHealBuff = {
        id = "rbxassetid://82098291974620",
        volume = 0.62,
        voices = 2
    }
};
local u3 = {};

local function isBattleEffectCue(p4: string, p5: any) -- Line: 206
    local v6;

    if p5.battleEffect == true then
        v6 = true;
    elseif string.sub(p4, 1, 6) == "Battle" then
        v6 = p4 ~= "BattleTheme";
    else
        v6 = false;
    end;

    return v6;
end;

local function getPool(p7: string) -- Line: 210
    -- upvalues: u3 (copy), u2 (copy), RunService (copy), SoundService (copy)
    local v8 = u3[p7];

    if v8 then
        return v8;
    end;

    local v9 = u2[p7];
    local v10 = {
        nextVoice = 1,
        sounds = {}
    };

    for i = 1, v9.voices or 1 do
        local Sound = Instance.new("Sound");
        Sound.Name = (p7 == "MenuTheme" or p7 == "MenuThemeWinter") and "WorldSelectorTheme" or p7;
        Sound.SoundId = v9.id;
        Sound.Volume = v9.volume;

        if p7 == "MenuTheme" or (p7 == "MenuThemeWinter" or (p7 == "BattleTheme" or v9.music)) then
            Sound.Looped = true;
            Sound:SetAttribute("Music", true);
        end;

        if p7 == "RiftLobby" or (p7 == "DinerTheme" or v9.dungeon) then
            Sound:SetAttribute("RiftMusic", true);
        end;

        if v9.screen then
            Sound:SetAttribute("ScreenMusic", true);
        end;

        if p7 == "BattleTheme" or v9.battle then
            Sound:SetAttribute("BattleMusic", true);
            Sound.Volume = 0;
        else
            local v11;

            if v9.battleEffect == true then
                v11 = true;
            elseif string.sub(p7, 1, 6) == "Battle" then
                v11 = p7 ~= "BattleTheme";
            else
                v11 = false;
            end;

            if v11 then
                Sound:SetAttribute("BattleEffect", true);
            end;
        end;

        if RunService:IsRunning() then
            Sound.Parent = SoundService;
        end;

        v10.sounds[i] = Sound;
        local _ = i;
    end;

    u3[p7] = v10;

    return v10;
end;

function u1.Preload() -- Line: 242
    -- upvalues: u2 (copy), getPool (copy), ContentProvider (copy)
    local v12 = {};

    for i, v in pairs(u2) do
        if not v.music then
            for _, v2 in ipairs(getPool(i).sounds) do
                table.insert(v12, v2);
            end;
        end;
    end;

    ContentProvider:PreloadAsync(v12);
end;

function u1.Play(p13: string, p14: vector?, p15: number?, p16: number?) -- Line: 251
    -- upvalues: u2 (copy), Players (copy), getPool (copy)
    local v17 = u2[p13];

    if not v17 or (v17.music or (p13 == "MenuTheme" or (p13 == "MenuThemeWinter" or p13 == "BattleTheme"))) then
        return;
    end;

    local v18;

    if v17.battleEffect == true then
        v18 = true;
    elseif string.sub(p13, 1, 6) == "Battle" then
        v18 = p13 ~= "BattleTheme";
    else
        v18 = false;
    end;

    if not v18 then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
        end;

        if LocalPlayer and LocalPlayer:GetAttribute("PetBattleCamera") == true then
            return;
        end;
    end;

    local v19 = v17.volume * (p15 or 1);

    if p14 then
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        if not Character then
            return;
        end;

        v19 = v19 * (1 - math.clamp(((p14 - Character.Position).Magnitude - 8) / 44, 0, 1));

        if v19 <= 0 then
            return;
        end;
    end;

    local v20 = getPool(p13);
    local v21 = v20.sounds[v20.nextVoice];
    v20.nextVoice = v20.nextVoice % #v20.sounds + 1;

    if v21.IsPlaying then
        v21:Stop();
    end;

    v21.Volume = v19;
    v21.PlaybackSpeed = p16 or 1;
    v21.TimePosition = v17.start or 0;
    v21:Play();
end;

function u1.PlayBattleElement(p22: string, p23: boolean, p24: boolean) -- Line: 278
    -- upvalues: u1 (copy)
    u1.Play("Battle" .. p22 .. (p23 and "Impact" or "Release"), nil, p24 and 1.12 or 0.82);
end;

function u1.JumpCue(p25: userdata, p26: boolean?, p27: boolean?) -- Line: 285
    if p26 then
        return "JumpWater";
    end;

    if p27 and p25:GetAttribute("BackId") == 17206 then
        return "ExscAirJump";
    end;

    if p25:GetAttribute("ShirtId") == 1780 then
        return "JumpLegendbot";
    end;

    local Attribute = p25:GetAttribute("FeetId");

    return (Attribute == 5018 or Attribute == 5022) and "JumpChicken" or "Jump";
end;

local u28 = nil;

function u1.SetMenuMusic(p29: boolean, p30: boolean?) -- Line: 298
    -- upvalues: WinterSeason (copy), u2 (copy), u3 (copy), u28 (ref), getPool (copy)
    local v31 = WinterSeason.IsOn() and "MenuThemeWinter" or "MenuTheme";

    if p30 and not u2[v31].peak then
        p29 = false;
    end;

    for _, v in ipairs({ "MenuTheme", "MenuThemeWinter" }) do
        local v32 = u3[v];

        if v32 and (not p29 or v ~= v31) then
            v32.sounds[1]:Stop();
        end;
    end;

    local v33;

    if p29 then
        v33 = v31;
    else
        v33 = nil;
    end;

    u28 = v33;

    if not p29 then
        return;
    end;

    local v34 = getPool(v31).sounds[1];

    if not v34.IsPlaying then
        v34.TimePosition = 0;
        v34:Play();
    end;
end;

function u1.MenuMusicPeak() -- Line: 315
    -- upvalues: u28 (ref), u2 (copy), u3 (copy)
    local v35 = u28;
    local v36;

    if v35 then
        v36 = u2[v35].peak;
    else
        v36 = nil;
    end;

    if not (v35 and v36) then
        return nil, nil;
    end;

    local v37 = u3[v35];

    if v37 then
        v37 = v37.sounds[1];
    end;

    if v37 and (v37.IsPlaying and v37.IsLoaded) then
        return v37.TimePosition, v36;
    end;

    return nil, v36;
end;

local u38 = false;
local u39 = "BattleTheme";
local u40 = 0;
local u41 = nil;

local function fadeBattleMusic(p42: userdata, p43: number, p44: number) -- Line: 330
    -- upvalues: TweenService (copy)
    local v45 = TweenService:Create(p42, TweenInfo.new(p44, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Volume = p43
    });
    v45:Play();

    return v45;
end;

function u1.SetBattleMusic(p46: boolean, p47: string?) -- Line: 339
    -- upvalues: u38 (ref), u2 (copy), u39 (ref), u3 (copy), u40 (ref), u41 (ref), getPool (copy), Players (copy), fadeBattleMusic (copy)
    if p46 == u38 then
        return;
    end;

    u38 = p46;

    if p46 then
        local v48 = not (p47 and (u2[p47] and (p47 == "BattleTheme" or u2[p47].battle))) and "BattleTheme" or p47;

        if v48 ~= u39 then
            local v49 = u3[u39];

            if v49 then
                v49.sounds[1]:Stop();
            end;

            u39 = v48;
        end;
    end;

    u40 = u40 + 1;

    if u41 then
        u41:Disconnect();
        u41 = nil;
    end;

    local u50 = getPool(u39).sounds[1];
    local volume = u2[u39].volume;
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if not p46 then
        if LocalPlayer then
            LocalPlayer:SetAttribute("PetBattleMusic", nil);
        end;

        fadeBattleMusic(u50, 0, 0.32).Completed:Once(function() -- Line: 374
            -- upvalues: u38 (ref), u50 (copy)
            if not u38 then
                u50:Stop();
            end;
        end);

        return;
    end;

    local function begin() -- Line: 360
        -- upvalues: u38 (ref), LocalPlayer (copy), u50 (copy), fadeBattleMusic (ref), volume (copy)
        if not u38 then
            return;
        end;

        if LocalPlayer then
            LocalPlayer:SetAttribute("PetBattleMusic", true);
        end;

        if not u50.IsPlaying then
            u50:Play();
        end;

        fadeBattleMusic(u50, volume, 0.46);
    end;

    if not u50.IsLoaded then
        u41 = u50.Loaded:Once(begin);

        return;
    end;

    if not u38 then
        return;
    end;

    if LocalPlayer then
        LocalPlayer:SetAttribute("PetBattleMusic", true);
    end;

    if not u50.IsPlaying then
        u50:Play();
    end;

    fadeBattleMusic(u50, volume, 0.46);
end;

local u51 = {};
local u52 = 0;

function u1.SetRiftMusic(p53: string, p54: boolean) -- Line: 388
    -- upvalues: u51 (copy), u52 (ref), getPool (copy), Players (copy), fadeBattleMusic (copy), u2 (copy)
    if u51[p53] == true == p54 then
        return;
    end;

    u51[p53] = p54 and true or nil;
    u52 = u52 + 1;
    local u55 = u52;
    local u56 = getPool("RiftLobby").sounds[1];
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if not next(u51) then
        task.delay(1, function() -- Line: 405
            -- upvalues: u55 (copy), u52 (ref), fadeBattleMusic (ref), u56 (copy), LocalPlayer (copy)
            if u55 ~= u52 then
                return;
            end;

            fadeBattleMusic(u56, 0, 1).Completed:Once(function() -- Line: 407
                -- upvalues: u55 (ref), u52 (ref), u56 (ref), LocalPlayer (ref)
                if u55 ~= u52 then
                    return;
                end;

                u56:Stop();

                if LocalPlayer then
                    LocalPlayer:SetAttribute("RiftMusic", nil);
                end;
            end);
        end);

        return;
    end;

    if LocalPlayer then
        LocalPlayer:SetAttribute("RiftMusic", true);
    end;

    if not u56.IsPlaying then
        u56.Volume = 0;
        u56:Play();
    end;

    fadeBattleMusic(u56, u2.RiftLobby.volume, 0.8);
end;

local u57 = false;
local u58 = 0;

function u1.SetDinerMusic(p59: boolean) -- Line: 421
    -- upvalues: u57 (ref), u58 (ref), getPool (copy), Players (copy), fadeBattleMusic (copy), u2 (copy)
    if p59 == u57 then
        return;
    end;

    u57 = p59;
    u58 = u58 + 1;
    local u60 = u58;
    local u61 = getPool("DinerTheme").sounds[1];
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if not p59 then
        fadeBattleMusic(u61, 0, 1).Completed:Once(function() -- Line: 439
            -- upvalues: u60 (copy), u58 (ref), u61 (copy), LocalPlayer (copy)
            if u60 ~= u58 then
                return;
            end;

            u61:Stop();

            if LocalPlayer then
                LocalPlayer:SetAttribute("DinerMusic", nil);
            end;
        end);

        return;
    end;

    if LocalPlayer then
        LocalPlayer:SetAttribute("DinerMusic", true);
    end;

    if not u61.IsPlaying then
        u61.Volume = 0;
        u61.TimePosition = 0;
        u61:Play();
    end;

    fadeBattleMusic(u61, u2.DinerTheme.volume, 1);
end;

local u62 = nil;
local u63 = 0;
local u64 = 0;
local u65 = 0;
local u66 = nil;

local function isPull(p67: string) -- Line: 459
    return p67 == "PullTheme" and true or p67 == "PullTheme5";
end;

function u1.SetScreenMusic(u68: string?, p69: number?) -- Line: 463
    -- upvalues: u2 (copy), u62 (ref), u63 (ref), u66 (ref), Players (copy), getPool (copy), fadeBattleMusic (copy), u64 (ref), u65 (ref)
    if u68 ~= nil and not (u2[u68] and u2[u68].screen) then
        u68 = nil;
    end;

    if u68 == u62 and p69 == nil then
        return;
    end;

    u63 = u63 + 1;
    local u70 = u63;
    local u71 = u62;
    u62 = u68;

    if u66 then
        u66:Disconnect();
        u66 = nil;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if u71 and u71 ~= u68 then
        local u72 = getPool(u71).sounds[1];
        fadeBattleMusic(u72, 0, u68 and p69 and 0.2 or 0.45).Completed:Once(function() -- Line: 478
            -- upvalues: u62 (ref), u71 (copy), u72 (copy)
            if u62 == u71 then
                return;
            end;

            local v73 = u71;

            if v73 == "PullTheme" and true or v73 == "PullTheme5" then
                u72:Stop();

                return;
            end;

            u72:Pause();
        end);
    end;

    if u68 then
        if LocalPlayer then
            LocalPlayer:SetAttribute("ScreenMusic", true);
        end;

        local u74 = getPool(u68).sounds[1];
        local volume = u2[u68].volume;

        if p69 then
            u64 = p69;
            u65 = os.clock();

            local function v75() -- Line: 490
                -- upvalues: u62 (ref), u68 (ref), u70 (copy), u63 (ref), u74 (copy), u64 (ref), u65 (ref), volume (copy)
                if u62 ~= u68 or u70 ~= u63 then
                    return;
                end;

                u74.TimePosition = u64 + (os.clock() - u65);
                u74.Volume = volume;
                u74:Play();
            end;

            u74:Stop();

            if u74.IsLoaded then
                if u62 == u68 and u70 == u63 then
                    u74.TimePosition = u64 + (os.clock() - u65);
                    u74.Volume = volume;
                    u74:Play();
                end;
            else
                u66 = u74.Loaded:Once(v75);
            end;

            return;
        end;

        u74.Volume = 0;
        local v76 = u68;

        if v76 == "PullTheme" and true or v76 == "PullTheme5" then
            u74.TimePosition = 0;
            u74:Play();
        elseif u74.IsPaused and u74.TimePosition > 0 then
            u74:Resume();
        elseif not u74.IsPlaying then
            u74:Play();
        end;

        fadeBattleMusic(u74, volume, 0.6);
    else
        task.delay(0.45, function() -- Line: 511
            -- upvalues: u70 (copy), u63 (ref), LocalPlayer (copy)
            if u70 == u63 and LocalPlayer then
                LocalPlayer:SetAttribute("ScreenMusic", nil);
            end;
        end);
    end;
end;

function u1.ScreenMusicTime() -- Line: 519
    -- upvalues: u62 (ref), u3 (copy), u64 (ref), u65 (ref)
    local v77 = u62;

    if not v77 then
        return nil;
    end;

    local v78 = u3[v77];

    if v78 then
        v78 = v78.sounds[1];
    end;

    if v78 and (v78.IsPlaying and v78.IsLoaded) then
        return v78.TimePosition;
    end;

    return u64 + (os.clock() - u65);
end;

function u1.SeekScreenMusic(p79: number) -- Line: 529
    -- upvalues: u62 (ref), u64 (ref), u65 (ref), getPool (copy)
    local v80 = u62;

    if not v80 then
        return;
    end;

    u64 = p79;
    u65 = os.clock();
    local v81 = getPool(v80).sounds[1];

    if v81.IsPlaying then
        v81.TimePosition = p79;
    end;
end;

function u1.PreloadScreenMusic(p82: table) -- Line: 539
    -- upvalues: u2 (copy), getPool (copy), ContentProvider (copy)
    local u83 = {};

    for _, v in ipairs(p82) do
        if u2[v] and u2[v].screen then
            local v84 = getPool(v).sounds[1];
            table.insert(u83, v84);
        end;
    end;

    task.spawn(function() -- Line: 544
        -- upvalues: ContentProvider (ref), u83 (copy)
        pcall(function() -- Line: 545
            -- upvalues: ContentProvider (ref), u83 (ref)
            ContentProvider:PreloadAsync(u83);
        end);
    end);
end;

function u1.DuckBattleMusic(p85: number, p86: number) -- Line: 549
    -- upvalues: u38 (ref), getPool (copy), u39 (ref), u40 (ref), u2 (copy), fadeBattleMusic (copy)
    if not u38 then
        return;
    end;

    local u87 = getPool(u39).sounds[1];

    if not u87.IsLoaded then
        return;
    end;

    u40 = u40 + 1;
    local u88 = u40;
    local volume = u2[u39].volume;
    fadeBattleMusic(u87, volume * p85, 0.12);
    task.delay(p86, function() -- Line: 557
        -- upvalues: u88 (copy), u40 (ref), u38 (ref), fadeBattleMusic (ref), u87 (copy), volume (copy)
        if u88 == u40 and u38 then
            fadeBattleMusic(u87, volume, 0.46);
        end;
    end);
end;

local u89 = {};
local u90 = nil;
local u91 = 0;
local u92 = 0;

local function pickDungeonCue() -- Line: 572
    -- upvalues: u89 (copy)
    local v93 = nil;

    for _, v in pairs(u89) do
        if v == "DungeonBattle2" then
            return v;
        end;

        if v == "DungeonBattle1" then
            v93 = v;
        elseif not v93 then
            v93 = v;
        end;
    end;

    return v93;
end;

function u1.SetDungeonMusic(p94: string, p95: string?) -- Line: 585
    -- upvalues: u2 (copy), u89 (copy), pickDungeonCue (copy), u90 (ref), u91 (ref), Players (copy), getPool (copy), fadeBattleMusic (copy)
    if p95 ~= nil and not (u2[p95] and u2[p95].dungeon) then
        p95 = nil;
    end;

    if u89[p94] == p95 then
        return;
    end;

    u89[p94] = p95;
    local v96 = pickDungeonCue();

    if v96 == u90 then
        return;
    end;

    u91 = u91 + 1;
    local u97 = u91;
    local u98 = u90;
    u90 = v96;
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if u98 and u98 ~= v96 then
        local u99 = getPool(u98).sounds[1];
        fadeBattleMusic(u99, 0, v96 and 0.55 or 0.75).Completed:Once(function() -- Line: 599
            -- upvalues: u90 (ref), u98 (copy), u99 (copy)
            if u90 == u98 then
                return;
            end;

            u99:Stop();
        end);
    end;

    if not v96 then
        task.delay(0.75, function() -- Line: 614
            -- upvalues: u97 (copy), u91 (ref), u90 (ref), LocalPlayer (copy)
            if u97 == u91 and (u90 == nil and LocalPlayer) then
                LocalPlayer:SetAttribute("DungeonMusic", nil);
            end;
        end);

        return;
    end;

    if LocalPlayer then
        LocalPlayer:SetAttribute("DungeonMusic", true);
    end;

    local v100 = getPool(v96).sounds[1];

    if not v100.IsPlaying then
        v100.Volume = 0;
        v100.TimePosition = 0;
        v100:Play();
    end;

    fadeBattleMusic(v100, u2[v96].volume, 0.75);
end;

function u1.DuckDungeonMusic(p101: number, p102: number) -- Line: 622
    -- upvalues: u90 (ref), u2 (copy), u3 (copy), u92 (ref), fadeBattleMusic (copy)
    local u103 = u90;

    if not (u103 and u2[u103]) then
        return;
    end;

    local u104 = u3[u103];

    if u104 then
        u104 = u104.sounds[1];
    end;

    if not (u104 and u104.IsPlaying) then
        return;
    end;

    u92 = u92 + 1;
    local u105 = u92;
    local volume = u2[u103].volume;
    fadeBattleMusic(u104, volume * p101, 0.14);
    task.delay(p102, function() -- Line: 632
        -- upvalues: u105 (copy), u92 (ref), u90 (ref), u103 (copy), fadeBattleMusic (ref), u104 (copy), volume (copy)
        if u105 == u92 and u90 == u103 then
            fadeBattleMusic(u104, volume, 0.55);
        end;
    end);
end;

return u1;