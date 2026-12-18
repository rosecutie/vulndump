-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local ElementalReactions = require(script_Parent.ElementalReactions);
local GameAudio = require(script_Parent.GameAudio);
local ItemTint = require(script_Parent.ItemTint);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local EnemyBestiary = require(script_Parent.EnemyBestiary);
local PetBattleStage = require(script_Parent.PetBattleStage);
local PetSprites = require(script_Parent.PetSprites);
local PolluxRig = require(script_Parent.PolluxRig);
local PolluxCinematic = require(script_Parent.PolluxCinematic);
local PetUiKit = require(script_Parent.PetUiKit);
local BattleHudSprites = require(script_Parent.BattleHudSprites);
local GameConsole = require(script_Parent.GameConsole);
local v1 = {};
local u2 = AssetImages.Get("flytopian_pets.png");
local Color3_fromRGB_ret = Color3.fromRGB(255, 70, 118);
local u3 = AssetImages.Get("battle_particle_spark.png");
local u4 = AssetImages.Get("battle_particle_smoke.png");
local u5 = AssetImages.Get("battle_callout_icons.png");
local UI_SHEET = PetBattleConfig.UI_SHEET;
local FONT = InventoryChrome.FONT;
local u6 = {
    FIRE_SLASH = {
        x = 0,
        y = 0,
        size = 64
    },
    WATER_SHATTER = {
        x = 64,
        y = 0,
        size = 64
    },
    EARTH_SMASH = {
        x = 128,
        y = 0,
        size = 64
    },
    AIR_CYCLONE = {
        x = 192,
        y = 0,
        size = 64
    },
    SIGIL_IGNIS = {
        x = 0,
        y = 64,
        size = 64
    },
    SIGIL_VESPERA = {
        x = 64,
        y = 64,
        size = 64
    },
    SIGIL_AURELIUS = {
        x = 128,
        y = 64,
        size = 64
    },
    SIGIL_WARDEN = {
        x = 192,
        y = 64,
        size = 64
    },
    SIGIL_NYX = {
        x = 0,
        y = 128,
        size = 64
    },
    BOSS_XSTRIKE = {
        x = 64,
        y = 128,
        size = 64
    },
    BREAK_BURST = {
        x = 128,
        y = 128,
        size = 64
    },
    CRIT_STAR = {
        x = 192,
        y = 128,
        size = 64
    },
    LOCK_RETICLE = {
        x = 0,
        y = 192,
        size = 64
    },
    SKY_LANCE = {
        x = 64,
        y = 192,
        size = 64
    },
    BELL_TOLL = {
        x = 128,
        y = 192,
        size = 64
    },
    FIREFLY_NOVA = {
        x = 192,
        y = 192,
        size = 64
    },
    CYCLONE_BURST = {
        x = 0,
        y = 256,
        size = 64
    },
    EYE_RING = {
        x = 64,
        y = 256,
        size = 64
    },
    STORM_SIGIL = {
        x = 128,
        y = 256,
        size = 64
    },
    STORM_DISPERSE = {
        x = 192,
        y = 256,
        size = 64
    },
    HIVE_SIGIL = {
        x = 0,
        y = 320,
        size = 64
    },
    SIREN_SIGIL = {
        x = 64,
        y = 320,
        size = 64
    },
    CHAMPION_CROWN = {
        x = 128,
        y = 320,
        size = 64
    },
    AMBER_CRYSTALS = {
        x = 192,
        y = 320,
        size = 64
    }
};
local _ = {
    Fire = u6.FIRE_SLASH,
    Water = u6.WATER_SHATTER,
    Earth = u6.EARTH_SMASH,
    Air = u6.AIR_CYCLONE
};
local u7 = {
    FIRE_SLASH = {
        x = 0,
        y = 0,
        frames = 6
    },
    WATER_SLASH = {
        x = 0,
        y = 64,
        frames = 6
    },
    EARTH_SMASH = {
        x = 0,
        y = 128,
        frames = 6
    },
    AIR_CYCLONE = {
        x = 0,
        y = 192,
        frames = 6
    },
    BREAK_SHATTER = {
        x = 0,
        y = 256,
        frames = 6
    },
    SUPER_BREAK = {
        x = 0,
        y = 320,
        frames = 8
    },
    FYREFLY_CROSS = {
        x = 0,
        y = 384,
        frames = 8
    },
    COMBUST_WINGS = {
        x = 0,
        y = 448,
        frames = 4
    },
    CRIT_BURST = {
        x = 256,
        y = 448,
        frames = 4
    },
    THRUSTER = {
        x = 0,
        y = 512,
        frames = 4
    },
    MAESTRO_BURST = {
        x = 256,
        y = 512,
        frames = 4
    }
};
local u8 = {
    Fire = u7.FIRE_SLASH,
    Water = u7.WATER_SLASH,
    Earth = u7.EARTH_SMASH,
    Air = u7.AIR_CYCLONE
};
local u9 = {
    SUPER_BREAK = Vector2.new(0, 0),
    BREAK = Vector2.new(32, 0),
    CRIT = Vector2.new(64, 0),
    COMBUSTION = Vector2.new(96, 0)
};
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 224, 152);
local Color3_fromRGB_ret3 = Color3.fromRGB(9, 31, 42);
local u10 = { 0, 1, 0, 2 };
local Color3_fromRGB_ret4 = Color3.fromRGB(90, 105, 115);

local function multiplyColor(p11, p12) -- Line: 114
    return Color3.new(p11.R * p12.R, p11.G * p12.G, p11.B * p12.B);
end;

local function fighterBaseTint(p13: number, p14: boolean, p15: number) -- Line: 118
    -- upvalues: PetSprites (copy), ItemTint (copy), multiplyColor (copy), Color3_fromRGB_ret4 (copy)
    local v16 = PetSprites[p13];

    if not p14 then
        local v17;

        if v16 and v16.tint then
            v17 = v16.tint;
        else
            v17 = ItemTint.WHITE;
        end;

        return multiplyColor(v17, Color3_fromRGB_ret4);
    end;

    if v16 and v16.rainbow then
        return ItemTint.RainbowColor(p15, 2);
    end;

    if v16 and v16.tint then
        return v16.tint;
    end;

    return ItemTint.WHITE;
end;

local Color3_fromRGB_ret5 = Color3.fromRGB(255, 218, 108);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 104, 90);
local Color3_fromRGB_ret7 = Color3.fromRGB(116, 240, 200);
local Color3_fromRGB_ret8 = Color3.fromRGB(112, 230, 222);
local Color3_fromRGB_ret9 = Color3.fromRGB(54, 224, 174);
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 214, 130);
local u18 = {
    Fire = Color3.fromRGB(235, 96, 58),
    Water = Color3.fromRGB(72, 178, 242),
    Earth = Color3.fromRGB(214, 162, 68),
    Air = Color3.fromRGB(88, 206, 142),
    Ice = Color3.fromRGB(118, 224, 255),
    Lightning = Color3.fromRGB(178, 108, 255),
    Nature = Color3.fromRGB(84, 212, 92),
    Quantum = Color3.fromRGB(112, 106, 255)
};
local u19 = {
    Fire = {
        label = Color3.fromRGB(255, 86, 78),
        numTop = Color3.fromRGB(255, 246, 242),
        numBot = Color3.fromRGB(255, 134, 118),
        sbHeader = Color3.fromRGB(255, 94, 78),
        sbTop = Color3.fromRGB(255, 250, 224),
        sbBot = Color3.fromRGB(255, 112, 82)
    },
    Water = {
        label = Color3.fromRGB(82, 208, 255),
        numTop = Color3.fromRGB(244, 252, 255),
        numBot = Color3.fromRGB(116, 214, 255),
        sbHeader = Color3.fromRGB(78, 212, 255),
        sbTop = Color3.fromRGB(242, 254, 255),
        sbBot = Color3.fromRGB(92, 194, 255)
    },
    Earth = {
        label = Color3.fromRGB(255, 196, 76),
        numTop = Color3.fromRGB(255, 250, 234),
        numBot = Color3.fromRGB(255, 198, 92),
        sbHeader = Color3.fromRGB(255, 198, 70),
        sbTop = Color3.fromRGB(255, 252, 224),
        sbBot = Color3.fromRGB(246, 172, 56)
    },
    Air = {
        label = Color3.fromRGB(88, 244, 174),
        numTop = Color3.fromRGB(242, 255, 248),
        numBot = Color3.fromRGB(108, 236, 174),
        sbHeader = Color3.fromRGB(80, 246, 178),
        sbTop = Color3.fromRGB(240, 255, 246),
        sbBot = Color3.fromRGB(82, 226, 162)
    },
    Ice = {
        label = Color3.fromRGB(134, 238, 255),
        numTop = Color3.fromRGB(245, 254, 255),
        numBot = Color3.fromRGB(122, 224, 255),
        sbHeader = Color3.fromRGB(142, 242, 255),
        sbTop = Color3.fromRGB(246, 254, 255),
        sbBot = Color3.fromRGB(106, 216, 255)
    },
    Lightning = {
        label = Color3.fromRGB(204, 134, 255),
        numTop = Color3.fromRGB(252, 244, 255),
        numBot = Color3.fromRGB(190, 118, 255),
        sbHeader = Color3.fromRGB(210, 140, 255),
        sbTop = Color3.fromRGB(254, 246, 255),
        sbBot = Color3.fromRGB(178, 102, 255)
    },
    Nature = {
        label = Color3.fromRGB(112, 238, 118),
        numTop = Color3.fromRGB(244, 255, 244),
        numBot = Color3.fromRGB(106, 226, 114),
        sbHeader = Color3.fromRGB(116, 244, 126),
        sbTop = Color3.fromRGB(244, 255, 244),
        sbBot = Color3.fromRGB(88, 214, 96)
    },
    Quantum = {
        label = Color3.fromRGB(148, 140, 255),
        numTop = Color3.fromRGB(246, 245, 255),
        numBot = Color3.fromRGB(134, 126, 255),
        sbHeader = Color3.fromRGB(154, 146, 255),
        sbTop = Color3.fromRGB(248, 246, 255),
        sbBot = Color3.fromRGB(118, 110, 255)
    }
};
local Fire = u19.Fire;
local u20 = {
    Fire = PetBattleConfig.UI_RECTS.EL_FIRE,
    Water = PetBattleConfig.UI_RECTS.EL_WATER,
    Earth = PetBattleConfig.UI_RECTS.EL_EARTH,
    Air = PetBattleConfig.UI_RECTS.EL_AIR
};
local u21 = {
    ally_1 = Vector3.new(-8.6, 3.6, 6.2),
    ally_2 = Vector3.new(-13.8, 3.6, 0.2),
    ally_3 = Vector3.new(-18.4, 3.6, -5.8),
    enemy_1 = Vector3.new(11.8, 3.6, -0.4),
    enemy_2 = Vector3.new(14.2, 3.6, 5.8),
    enemy_3 = Vector3.new(9.6, 3.6, -6.4),
    enemy_4 = Vector3.new(18.2, 3.6, -4.4),
    enemy_5 = Vector3.new(19.2, 3.6, 4.2)
};
local u22 = 1;

local function sDur(p23: number) -- Line: 352
    -- upvalues: u22 (ref)
    return math.max(0.02, p23 / u22);
end;

local function sWait(p24: number) -- Line: 355
    -- upvalues: u22 (ref)
    task.wait((math.max(0.015, p24 / u22)));
end;

local function reducedMotion() -- Line: 359
    -- upvalues: GuiService (copy)
    local success, result = pcall(function() -- Line: 360
        -- upvalues: GuiService (ref)
        return GuiService.ReducedMotionEnabled == true;
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function makePart(p25: table, p26: userdata) -- Line: 364
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;

    for i, v in pairs(p25) do
        Part[i] = v;
    end;

    Part.Parent = p26;

    return Part;
end;

local function vectorValue(p27: string, p28: vector, p29: userdata) -- Line: 380
    local Vector3Value = Instance.new("Vector3Value");
    Vector3Value.Name = p27;
    Vector3Value.Value = p28;
    Vector3Value.Parent = p29;

    return Vector3Value;
end;

local function animate(p30: userdata, p31: number, p32: any, p33: table, p34: any) -- Line: 388
    -- upvalues: TweenService (copy), u22 (ref)
    local v35 = TweenService:Create(p30, TweenInfo.new(math.max(0.02, p31 / u22), p32, p34 or Enum.EasingDirection.Out), p33);
    v35:Play();

    return v35;
end;

local function poseFighter(p36: table, p37: vector, p38: vector, p39: number, p40: any, p41: any) -- Line: 394
    -- upvalues: TweenService (copy), u22 (ref)
    TweenService:Create(p36.pose, TweenInfo.new(math.max(0.02, p39 / u22), p40, p41 or Enum.EasingDirection.Out), {
        Value = p38
    }):Play();
    local v42 = TweenService:Create(p36.offset, TweenInfo.new(math.max(0.02, p39 / u22), p40, p41 or Enum.EasingDirection.Out), {
        Value = p37
    });
    v42:Play();

    return v42;
end;

local function paintStatuses(p43: userdata, p44: any) -- Line: 400
    -- upvalues: ElementalReactions (copy), PetUiKit (copy), FONT (copy), BattleHudSprites (copy)
    for _, child in ipairs(p43:GetChildren()) do
        if child:IsA("ImageLabel") or child:IsA("Frame") then
            child:Destroy();
        end;
    end;

    local v45 = 0;

    if typeof(p44.aura) == "string" then
        local v46 = ElementalReactions.INFO[p44.aura];

        if v46 then
            v45 = v45 + 1;
            local Frame = Instance.new("Frame");
            Frame.Name = "Aura_" .. p44.aura;
            Frame.Size = UDim2.fromOffset(38, 16);
            Frame.BackgroundColor3 = Color3.fromRGB(11, 34, 48);
            Frame.BorderSizePixel = 0;
            Frame.LayoutOrder = v45;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 4);
            UICorner.Parent = Frame;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = v46.color;
            UIStroke.Thickness = 1.2;
            UIStroke.Parent = Frame;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "AuraIcon";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Position = UDim2.fromOffset(2, 1);
            ImageLabel.Size = UDim2.fromOffset(14, 14);
            PetUiKit.ApplyIcon(ImageLabel, p44.aura);
            ImageLabel.Parent = Frame;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.BackgroundTransparency = 1;
            TextLabel.Position = UDim2.fromOffset(17, 0);
            TextLabel.Size = UDim2.new(1, -18, 1, 0);
            TextLabel.FontFace = FONT;
            TextLabel.TextSize = 8;
            TextLabel.TextColor3 = v46.color;
            TextLabel.Text = v46.short;
            TextLabel.Parent = Frame;
            Frame.Parent = p43;
        end;
    end;

    local v47 = {};

    if p44.broken then
        table.insert(v47, {
            kind = "Broken",
            turns = 0
        });
    end;

    for _, v in ipairs(p44.statuses or {}) do
        table.insert(v47, v);
    end;

    for i, v in ipairs(v47) do
        local v48 = BattleHudSprites.STATUS[v.kind];

        if v48 and i <= 5 then
            v45 = v45 + 1;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = v.kind;
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Size = UDim2.fromOffset(16, 16);
            ImageLabel.LayoutOrder = v45;
            BattleHudSprites.Apply(ImageLabel, v48);

            if (v.turns or 0) > 0 then
                local TextLabel = Instance.new("TextLabel");
                TextLabel.BackgroundTransparency = 1;
                TextLabel.AnchorPoint = Vector2.new(1, 1);
                TextLabel.Position = UDim2.new(1, 3, 1, 3);
                TextLabel.Size = UDim2.fromOffset(10, 10);
                TextLabel.FontFace = FONT;
                TextLabel.TextSize = 10;
                TextLabel.TextColor3 = Color3.new(1, 1, 1);
                TextLabel.TextStrokeTransparency = 0;
                TextLabel.Text = tostring(v.turns);
                TextLabel.Parent = ImageLabel;
            end;

            ImageLabel.Parent = p43;
        end;
    end;
end;

local function makeCorner(p49: userdata, p50: number) -- Line: 471
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p50);
    UICorner.Parent = p49;
end;

local function makeStroke(p51: userdata, p52, p53: number) -- Line: 477
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p52;
    UIStroke.Thickness = p53;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = p51;

    return UIStroke;
end;

function v1.new() -- Line: 486
    -- upvalues: GuiService (copy), u21 (copy), makePart (copy), u2 (copy), AssetImages (copy), u6 (copy), u3 (copy), BattleHudSprites (copy), FONT (copy), GameConsole (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret2 (copy), u9 (copy), u5 (copy), TweenService (copy), u19 (copy), Fire (copy), Debris (copy), u22 (ref), u18 (copy), u4 (copy), RunService (copy), GameAudio (copy), poseFighter (copy), PetSprites (copy), ItemTint (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret9 (copy), PetUiKit (copy), u20 (copy), UI_SHEET (copy), Color3_fromRGB_ret3 (copy), PolluxRig (copy), fighterBaseTint (copy), Color3_fromRGB_ret5 (copy), paintStatuses (copy), EnemyBestiary (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret8 (copy), PolluxCinematic (copy), u10 (copy), PetBattleConfig (copy), PetBattleStage (copy), Color3_fromRGB_ret (copy), u7 (copy), u8 (copy)
    local u54 = nil;
    local u55 = nil;
    local u56 = nil;
    local u57 = {};
    local u58 = nil;
    local u59 = nil;
    local u60 = {};
    local u61 = nil;
    local u62 = false;
    local u63 = nil;
    local u64 = nil;
    local u65 = false;
    local u66 = false;
    local u67 = nil;
    local u68 = nil;
    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(-22, 6012, -5980), Vector3.new(4, 6004, -6000));
    local u69 = CFrame_lookAt_ret;
    local u70 = CFrame_lookAt_ret;
    local u71 = 0;
    local u72 = 0;
    local u73 = 54;
    local u74 = 0;
    local u75 = 0;
    local u76 = false;
    local u77 = 0;
    local u78 = 0;
    local u79 = nil;
    local u80 = nil;
    local u81 = nil;
    local u82 = nil;
    local u83 = {};
    local u84 = {};

    local function triggerShake(p85: number, p86: number) -- Line: 526
        -- upvalues: GuiService (ref), u77 (ref), u78 (ref)
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success then
            success = result == true;
        end;

        if success then
            return;
        end;

        u77 = math.max(u77, p85);
        local v87 = os.clock() + p86;
        u78 = math.max(u78, v87);
    end;

    local function computeDefaultCamera() -- Line: 535
        -- upvalues: u64 (ref), u57 (ref), u67 (ref)
        local v88 = not (u64 and (u57[u64] and u57[u64].alive)) and Vector3.new(13.5, 6004.2, -5999.6) or u57[u64].home + Vector3.new(0, 0.6, 0);
        local v89 = u67;
        local v90;

        if v89 then
            v90 = u57[v89];
        else
            v90 = nil;
        end;

        if not (v90 and (v90.present and (v90.side == "ally" and v90.alive))) then
            if not (v90 and (v90.present and (v90.side == "enemy" and v90.alive))) then
                return CFrame.lookAt(Vector3.new(-2.5, 6014, -5968), Vector3.new(0.5, 6004.8, -6000)), 53;
            end;

            local v91 = v90.home:Lerp(Vector3.new(-12.5, 6004, -6000), 0.42) + Vector3.new(0, 0.8, 0);

            return CFrame.lookAt(Vector3.new(5, 6013.5, -5969), v91), 53;
        end;

        if v90.key == "ally_1" then
            local v92 = (Vector3.new(1.5, 6004.9, -5999.8)):Lerp(v88, 0.08);

            return CFrame.lookAt(Vector3.new(-8, 6012.5, -5968.5), v92), 50;
        end;

        if v90.key == "ally_2" then
            local v93 = (Vector3.new(0.5, 6004.7, -6000.8)):Lerp(v88, 0.09);

            return CFrame.lookAt(Vector3.new(-15, 6012.2, -5973.5), v93), 51;
        end;

        local v94 = (Vector3.new(-1, 6004.6, -6002.2)):Lerp(v88, 0.1);

        return CFrame.lookAt(Vector3.new(-22, 6012, -5979.5), v94), 52;
    end;

    local u95 = nil;

    local function buildFighterRig(p96: userdata, u97: string, p98: string) -- Line: 567
        -- upvalues: u21 (ref), makePart (ref), u61 (ref), u2 (ref), AssetImages (ref), u6 (ref), u3 (ref), u60 (ref), u68 (ref), BattleHudSprites (ref), u56 (ref), FONT (ref), GameConsole (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret2 (ref)
        local v99 = Vector3.new(0, 6000, -6000) + u21[u97];
        local Vector3_new_ret = Vector3.new(v99.X, 6000.16, v99.Z);
        local v100 = {
            Size = Vector3.new(0.22, 6.4, 6.4),
            Transparency = 1,
            Name = "Pedestal_" .. u97,
            Shape = Enum.PartType.Cylinder,
            CFrame = CFrame.new(Vector3_new_ret) * CFrame.Angles(0, 0, 1.5707963267948966)
        };
        local v101;

        if p98 == "ally" then
            v101 = Color3.fromRGB(78, 172, 206);
        else
            v101 = Color3.fromRGB(218, 86, 72);
        end;

        v100.Color = v101;
        v100.Material = Enum.Material.Neon;
        local v102 = makePart(v100, p96);
        local v103 = makePart({
            Size = Vector3.new(0.28, 5.4, 5.4),
            Transparency = 1,
            Name = "PedestalCap_" .. u97,
            Shape = Enum.PartType.Cylinder,
            CFrame = CFrame.new(Vector3_new_ret + Vector3.new(0, 0.02, 0)) * CFrame.Angles(0, 0, 1.5707963267948966),
            Color = Color3.fromRGB(43, 62, 70),
            Material = Enum.Material.Basalt
        }, p96);
        local v104 = makePart({
            Size = Vector3.new(6.2, 6.2, 2.2),
            Transparency = 1,
            CanQuery = true,
            Name = "Fighter_" .. u97,
            Position = v99
        }, p96);
        local v105 = makePart({
            Size = Vector3.new(8.2, 8.2, 8.2),
            Transparency = 1,
            Name = "Shield_" .. u97,
            Shape = Enum.PartType.Ball,
            Position = v99,
            Color = Color3.fromRGB(110, 214, 255),
            Material = Enum.Material.ForceField
        }, p96);
        local v106 = makePart({
            Size = Vector3.new(6.8, 7.4, 6.8),
            Transparency = 1,
            Name = "IcePrison_" .. u97,
            CFrame = CFrame.new(v99) * CFrame.Angles(0, 0.3839724354387525, 0),
            Color = Color3.fromRGB(140, 232, 255),
            Material = Enum.Material.Ice
        }, p96);
        local v107 = makePart({
            Size = Vector3.new(9.6, 9.6, 9.6),
            Transparency = 1,
            Name = "GuardShell_" .. u97,
            Shape = Enum.PartType.Ball,
            Position = v99,
            Color = Color3.fromRGB(255, 184, 64),
            Material = Enum.Material.ForceField
        }, p96);
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "PetSprite3D";
        BillboardGui.Adornee = v104;
        BillboardGui.Size = UDim2.fromScale(7.2, 7.2);
        BillboardGui.LightInfluence = 0;
        BillboardGui.AlwaysOnTop = false;
        BillboardGui.Active = true;
        BillboardGui.Parent = u61;
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = "SpriteButton";
        ImageButton.Size = UDim2.fromScale(1, 1);
        ImageButton.BackgroundTransparency = 1;
        ImageButton.AutoButtonColor = false;
        ImageButton.Image = u2;
        ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageButton.Parent = BillboardGui;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "ChampionCrown";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 1);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.2);
        ImageLabel.Size = UDim2.fromScale(0.4, 0.4);
        ImageLabel.Image = AssetImages.Get("enemy_vfx.png");
        ImageLabel.ImageRectOffset = Vector2.new(u6.CHAMPION_CROWN.x, u6.CHAMPION_CROWN.y);
        ImageLabel.ImageRectSize = Vector2.new(u6.CHAMPION_CROWN.size, u6.CHAMPION_CROWN.size);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = 3;
        ImageLabel.Visible = false;
        ImageLabel.Parent = BillboardGui;
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Texture = u3;
        ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
        ParticleEmitter.FlipbookStartRandom = true;
        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 214, 110), Color3.fromRGB(255, 246, 200));
        ParticleEmitter.LightEmission = 1;
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.36), NumberSequenceKeypoint.new(1, 0) });
        ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) });
        ParticleEmitter.Lifetime = NumberRange.new(1, 1.6);
        ParticleEmitter.Speed = NumberRange.new(1.4, 2.4);
        ParticleEmitter.SpreadAngle = Vector2.new(25, 25);
        ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
        ParticleEmitter.Rate = 0;
        ParticleEmitter.Parent = v104;
        table.insert(u60, ImageButton.Activated:Connect(function() -- Line: 681
            -- upvalues: u68 (ref), u97 (copy)
            if u68 then
                u68(u97);
            end;
        end));
        local BillboardGui2 = Instance.new("BillboardGui");
        BillboardGui2.Name = "PetBattleReticle_" .. u97;
        BillboardGui2.Adornee = v104;
        BillboardGui2.AlwaysOnTop = true;
        BillboardGui2.LightInfluence = 0;
        BillboardGui2.Enabled = false;
        BillboardGui2.Parent = u61;
        local v108 = {};

        for i, v in ipairs({
            Vector2.new(0, 0),
            Vector2.new(1, 0),
            Vector2.new(1, 1),
            Vector2.new(0, 1)
        }) do
            local ImageLabel2 = Instance.new("ImageLabel");
            ImageLabel2.Name = "Corner" .. i;
            ImageLabel2.BackgroundTransparency = 1;
            ImageLabel2.AnchorPoint = v;
            ImageLabel2.Position = UDim2.fromScale(v.X, v.Y);
            ImageLabel2.Size = UDim2.fromOffset(18, 18);
            ImageLabel2.Rotation = (i - 1) * 90;
            BattleHudSprites.Apply(ImageLabel2, BattleHudSprites.HUD.RETICLE);
            ImageLabel2.Parent = BillboardGui2;
            v108[i] = ImageLabel2;
        end;

        local TextButton = Instance.new("TextButton");
        TextButton.Name = "PetBattleOverhead_" .. u97;
        TextButton.AnchorPoint = Vector2.new(0.5, 1);
        TextButton.Size = UDim2.fromOffset(176, p98 == "enemy" and 86 or 36);
        TextButton.BackgroundTransparency = 1;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.Visible = p98 == "enemy";
        TextButton.Parent = u56;
        table.insert(u60, TextButton.Activated:Connect(function() -- Line: 719
            -- upvalues: u68 (ref), u97 (copy)
            if u68 then
                u68(u97);
            end;
        end));
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Intent";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.AnchorPoint = Vector2.new(0.5, 0);
        TextLabel.Position = UDim2.new(0.5, 0, 0, 0);
        TextLabel.Size = UDim2.new(1, 12, 0, 14);
        TextLabel.FontFace = FONT;
        TextLabel.TextSize = 11;
        TextLabel.TextColor3 = Color3.fromRGB(255, 224, 128);
        TextLabel.TextStrokeColor3 = Color3.fromRGB(8, 18, 26);
        TextLabel.TextStrokeTransparency = 0.1;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.Text = "";
        TextLabel.Visible = false;
        TextLabel.Parent = TextButton;
        local v109 = TextLabel:Clone();
        v109.Name = "Trait";
        v109.Position = UDim2.new(0.5, 0, 0, -14);
        v109.TextColor3 = Color3.fromRGB(255, 206, 98);
        v109.Parent = TextButton;
        local v110 = GameConsole.Box("ImageLabel", TextButton, "Plate", Color3.fromRGB(92, 38, 48), 0.08);
        v110.Position = UDim2.fromOffset(0, 15);
        v110.Size = UDim2.new(1, 0, 0, 54);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "PetName";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.Position = UDim2.fromOffset(9, 8);
        TextLabel2.Size = UDim2.new(1, -78, 0, 13);
        TextLabel2.FontFace = FONT;
        TextLabel2.TextScaled = true;
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint.MaxTextSize = 12;
        UITextSizeConstraint.MinTextSize = 8;
        UITextSizeConstraint.Parent = TextLabel2;
        TextLabel2.TextColor3 = Color3.fromRGB(255, 240, 206);
        TextLabel2.TextStrokeColor3 = Color3.fromRGB(8, 18, 26);
        TextLabel2.TextStrokeTransparency = 0.2;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.Text = "";
        TextLabel2.ZIndex = 2;
        TextLabel2.Parent = v110;
        local Frame = Instance.new("Frame");
        Frame.Name = "Weaknesses";
        Frame.BackgroundTransparency = 1;
        Frame.AnchorPoint = Vector2.new(1, 0);
        Frame.Position = UDim2.new(1, -8, 0, 6);
        Frame.Size = UDim2.fromOffset(66, 16);
        Frame.ZIndex = 2;
        Frame.Parent = v110;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right;
        UIListLayout.Padding = UDim.new(0, 2);
        UIListLayout.Parent = Frame;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Toughness";
        Frame2.Position = UDim2.fromOffset(9, 23);
        Frame2.Size = UDim2.new(1, -19, 0, 4);
        Frame2.BackgroundColor3 = Color3.fromRGB(10, 22, 30);
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 2;
        Frame2.Parent = v110;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Chip";
        Frame3.Size = UDim2.fromScale(1, 1);
        Frame3.BackgroundColor3 = Color3_fromRGB_ret10;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 2;
        Frame3.Parent = Frame2;
        local Frame4 = Instance.new("Frame");
        Frame4.Size = UDim2.fromScale(1, 1);
        Frame4.BackgroundColor3 = Color3.fromRGB(238, 244, 248);
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 3;
        Frame4.Parent = Frame2;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Hp";
        Frame5.Position = UDim2.fromOffset(9, 29);
        Frame5.Size = UDim2.new(1, -19, 0, 12);
        Frame5.BackgroundColor3 = Color3.fromRGB(10, 22, 30);
        Frame5.BorderSizePixel = 0;
        Frame5.ZIndex = 2;
        Frame5.Parent = v110;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Chip";
        Frame6.Size = UDim2.fromScale(1, 1);
        Frame6.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame6.BorderSizePixel = 0;
        Frame6.ZIndex = 2;
        Frame6.Parent = Frame5;
        local Frame7 = Instance.new("Frame");
        Frame7.Size = UDim2.fromScale(1, 1);
        local v111;

        if p98 == "ally" then
            v111 = Color3.fromRGB(84, 204, 140);
        else
            v111 = Color3.fromRGB(228, 86, 72);
        end;

        Frame7.BackgroundColor3 = v111;
        Frame7.BorderSizePixel = 0;
        Frame7.ZIndex = 3;
        Frame7.Parent = Frame5;
        local Frame8 = Instance.new("Frame");
        Frame8.Size = UDim2.fromScale(0, 1);
        Frame8.BackgroundColor3 = Color3.fromRGB(116, 212, 255);
        Frame8.BackgroundTransparency = 0.2;
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = 4;
        Frame8.Parent = Frame5;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.Size = UDim2.fromScale(1, 1);
        TextLabel3.FontFace = FONT;
        TextLabel3.TextSize = 10;
        TextLabel3.TextColor3 = Color3.new(1, 1, 1);
        TextLabel3.TextStrokeTransparency = 0.25;
        TextLabel3.ZIndex = 5;
        TextLabel3.Text = "";
        TextLabel3.Parent = Frame5;
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Statuses";
        Frame9.BackgroundTransparency = 1;
        Frame9.AnchorPoint = Vector2.new(0.5, 0);
        Frame9.Position = UDim2.new(0.5, 0, 0, 70);
        Frame9.Size = UDim2.new(1, 0, 0, 16);
        Frame9.Parent = TextButton;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center;
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Padding = UDim.new(0, 4);
        UIListLayout2.Parent = Frame9;
        BillboardGui.Enabled = false;
        local v112 = {
            key = u97,
            side = p98,
            present = false,
            petId = 900,
            element = "Fire",
            alive = false,
            home = v99,
            root = v104,
            pedestalRing = v102,
            pedestalCap = v103,
            spriteGui = BillboardGui,
            spriteImg = ImageButton,
            bigScale = 1,
            overheadGui = TextButton,
            intentLabel = TextLabel,
            weakRow = Frame,
            toughChip = Frame3,
            toughFill = Frame4,
            hpChip = Frame6,
            hpFill = Frame7,
            shieldFill = Frame8,
            hpText = TextLabel3,
            maxHp = 1,
            maxToughness = 1,
            hpChipToken = 0,
            toughChipToken = 0,
            statusRow = Frame9,
            nameText = TextLabel2,
            shieldBubble = v105,
            iceBlock = v106,
            guardShell = v107,
            crown = ImageLabel,
            aura = ParticleEmitter,
            traitLabel = v109,
            reticleGui = BillboardGui2,
            reticleCorners = v108,
            fade = 0,
            attackUntil = 0,
            bigMove = "attack",
            moveAt = 0,
            phase = math.random() * 3.141592653589793 * 2
        };
        local Vector3Value = Instance.new("Vector3Value");
        Vector3Value.Name = "AttackOffset";
        Vector3Value.Value = Vector3.new(0, 0, 0);
        Vector3Value.Parent = v104;
        v112.offset = Vector3Value;
        local Vector3Value2 = Instance.new("Vector3Value");
        Vector3Value2.Name = "AttackPose";
        Vector3Value2.Value = Vector3.new(1, 1, 0);
        Vector3Value2.Parent = v104;
        v112.pose = Vector3Value2;
        local Vector3Value3 = Instance.new("Vector3Value");
        Vector3Value3.Name = "HitRecoil";
        Vector3Value3.Value = Vector3.new(0, 0, 0);
        Vector3Value3.Parent = v104;
        v112.recoil = Vector3Value3;
        v112.hitAt = (-1 / 0);
        v112.holdUntil = 0;

        return v112;
    end;

    local function formatDamage(p113: number) -- Line: 919
        local math_floor_ret = math.floor(p113 + 0.5);
        local math_max_ret = math.max(0, math_floor_ret);
        local v114 = tostring(math_max_ret);
        local string_gsub_ret = string.gsub(string.reverse(v114), "(%d%d%d)", "%1,");

        return string.gsub(string.reverse(string_gsub_ret), "^,", "");
    end;

    local function clampPopupPos(p115: number, p116: number, p117: number, p118: number) -- Line: 925
        -- upvalues: GuiService (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not workspace_CurrentCamera then
            return p115, p116;
        end;

        local ViewportSize = workspace_CurrentCamera.ViewportSize;
        local GuiInset = GuiService:GetGuiInset();
        local math_max_ret = math.max(p117 + 10, ViewportSize.X - p117 - 10);
        local math_clamp_ret = math.clamp(p115, p117 + 10, math_max_ret);
        local v119 = GuiInset.Y + p118 + 10;
        local math_max_ret2 = math.max(GuiInset.Y + p118 + 10, ViewportSize.Y - p118 - 20);
        local math_clamp_ret2 = math.clamp(p116, v119, math_max_ret2);

        return math.round(math_clamp_ret), math.round(math_clamp_ret2);
    end;

    local function placeCallout(p120: number, p121: number, p122: number, p123: number, p124: number) -- Line: 936
        -- upvalues: u84 (copy), clampPopupPos (copy)
        local os_clock_ret = os.clock();

        for i = #u84, 1, -1 do
            local v125;

            if u84[i].untilAt <= os_clock_ret then
                table.remove(u84, i);
                v125 = i;
            else
                v125 = i;
            end;
        end;

        local v126, v127 = clampPopupPos(p120, p121, p122 * 0.5, p123 * 0.5);

        for i = 1, 4 do
            local _ = i;
            local v128 = false;

            for _, v in ipairs(u84) do
                local v129 = (p122 + v.w) * 0.5 + 8 - math.abs(v126 - v.x);
                local v130 = (p123 + v.h) * 0.5 + 8 - math.abs(v127 - v.y);

                if v129 > 0 and v130 > 0 then
                    if v129 <= v130 + 24 then
                        v126 = v126 + (v.x <= v126 and 1 or -1) * v129;
                    else
                        v127 = v127 + (v127 <= v.y and -1 or 1) * v130;
                    end;

                    v126, v127 = clampPopupPos(v126, v127, p122 * 0.5, p123 * 0.5);
                    v128 = true;
                end;
            end;

            if not v128 then
                break;
            end;
        end;

        table.insert(u84, {
            x = v126,
            y = v127,
            w = p122,
            h = p123,
            untilAt = os_clock_ret + p124
        });

        return v126, v127;
    end;

    local function makeCalloutIcon(p131: userdata, p132: string, p133: number, p134: number) -- Line: 968
        -- upvalues: u9 (ref), u5 (ref)
        local v135 = u9[p132];

        if not v135 then
            return nil;
        end;

        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Emblem";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromOffset(p133, p133);
        ImageLabel.Image = u5;
        ImageLabel.ImageRectOffset = v135;
        ImageLabel.ImageRectSize = Vector2.new(32, 32);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = p134;
        ImageLabel.Parent = p131;

        return ImageLabel;
    end;

    local function makeTextStroke(p136: userdata, p137: number, p138) -- Line: 984
        p136.TextStrokeTransparency = 1;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Color = p138 or Color3.fromRGB(8, 22, 32);
        UIStroke.Thickness = p137;
        UIStroke.Parent = p136;
    end;

    local function makeTextGradient(p139: userdata, p140, p141) -- Line: 994
        p139.TextColor3 = Color3.new(1, 1, 1);
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 90;
        UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p140), ColorSequenceKeypoint.new(0.45, p140:Lerp(p141, 0.35)), ColorSequenceKeypoint.new(1, p141) });
        UIGradient.Parent = p139;
    end;

    local function spawn3DFloat(p142: vector, p143: string, p144, p145: boolean, p146: number?, p147: string?) -- Line: 1007
        -- upvalues: u56 (ref), GuiService (ref), u9 (ref), clampPopupPos (copy), makeCalloutIcon (copy), FONT (ref), TweenService (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not (u56 and workspace_CurrentCamera) then
            return;
        end;

        local v148, v149 = workspace_CurrentCamera:WorldToViewportPoint(p142 + Vector3.new(0, 0.6, 0));

        if not v149 then
            return;
        end;

        local v150 = workspace_CurrentCamera.ViewportSize.X < 640;
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success then
            success = result == true;
        end;

        local v151;

        if p147 == nil then
            v151 = false;
        else
            v151 = u9[p147] ~= nil;
        end;

        local v152;

        if p145 then
            v152 = v150 and 17 or 21;
        else
            v152 = v150 and 14 or 17;
        end;

        local v153 = v150 and 18 or 22;
        local math_clamp_ret = math.clamp(#p143 * v152 * 0.62 + (not v151 and 16 or v153 + 14), 96, v150 and 250 or 330);
        local v154;

        if p145 then
            v154 = v150 and 28 or 34;
        else
            v154 = v150 and 24 or 28;
        end;

        local v155, v156 = clampPopupPos(v148.X + ((p146 or success) and 0 or math.random(-16, 16)), v148.Y + (p146 or 0), math_clamp_ret * 0.5, v154 * 0.5);
        local CanvasGroup = Instance.new("CanvasGroup");
        CanvasGroup.Name = "StatusFloat";
        CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
        CanvasGroup.Position = UDim2.fromOffset(v155, v156);
        CanvasGroup.Size = UDim2.fromOffset(math_clamp_ret, v154);
        CanvasGroup.BackgroundTransparency = 1;
        CanvasGroup.BorderSizePixel = 0;
        CanvasGroup.GroupTransparency = 0;
        CanvasGroup.ZIndex = v151 and 20 or (p146 and 16 or 13);
        CanvasGroup.Parent = u56;
        local Frame = Instance.new("Frame");
        Frame.BackgroundTransparency = 1;
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.Parent = CanvasGroup;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
        UIListLayout.Padding = UDim.new(0, 5);
        UIListLayout.Parent = Frame;
        local v157 = v151 and makeCalloutIcon(Frame, p147, v153, 21);

        if v157 then
            v157.LayoutOrder = 1;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.LayoutOrder = 2;
        TextLabel.BackgroundTransparency = 1;
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.Size = UDim2.fromOffset(0, v154);
        TextLabel.FontFace = FONT;
        TextLabel.TextSize = v152;
        TextLabel.TextColor3 = p144;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Text = p143;
        TextLabel.ZIndex = 2;
        TextLabel.Parent = Frame;
        TextLabel.TextStrokeTransparency = 1;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Color = Color3.fromRGB(8, 22, 32);
        UIStroke.Thickness = p145 and 2.4 or 2;
        UIStroke.Parent = TextLabel;
        local UIScale = Instance.new("UIScale");
        UIScale.Scale = success and 1 or 0.72;
        UIScale.Parent = CanvasGroup;

        if not success then
            TweenService:Create(UIScale, TweenInfo.new(0.11, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end;

        task.delay(0.45, function() -- Line: 1068
            -- upvalues: CanvasGroup (copy), TweenService (ref)
            if not CanvasGroup.Parent then
                return;
            end;

            TweenService:Create(CanvasGroup, TweenInfo.new(0.36, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                GroupTransparency = 1,
                Position = CanvasGroup.Position + UDim2.fromOffset(0, -30)
            }):Play();
        end);
        task.delay(0.86, function() -- Line: 1075
            -- upvalues: CanvasGroup (copy)
            if CanvasGroup.Parent then
                CanvasGroup:Destroy();
            end;
        end);
    end;

    local function spawnDamagePopup(p158: vector, p159: number, p160: string, p161: boolean, p162: boolean, p163: string?) -- Line: 1082
        -- upvalues: u56 (ref), GuiService (ref), formatDamage (copy), u19 (ref), Fire (ref), placeCallout (copy), FONT (ref), makeTextGradient (copy), TweenService (ref), clampPopupPos (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not (u56 and workspace_CurrentCamera) then
            return;
        end;

        local v164, v165 = workspace_CurrentCamera:WorldToViewportPoint(p158 + Vector3.new(0, 0.7, 0));

        if not v165 then
            return;
        end;

        local v166 = workspace_CurrentCamera.ViewportSize.X < 640;
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success then
            success = result == true;
        end;

        local v167 = formatDamage(p159);
        local v168 = u19[p160] or Fire;

        if not p162 then
            local v169;

            if p161 then
                v169 = v166 and 22 or 29;
            else
                v169 = v166 and 17 or 22;
            end;

            local v170 = p161 and (v166 and 13 or 16) or 0;
            local v171;

            if p161 then
                v171 = v166 and 25 or 33;
            else
                v171 = v166 and 22 or 28;
            end;

            local math_clamp_ret = math.clamp(#v167 * v169 * 0.64 + 18, v166 and 76 or 96, v166 and 176 or 220);
            local v172 = v170 + v171;
            local v173 = success and 0 or math.random(-22, 22);
            local v174 = success and 0 or math.random(-12, 10);
            local v175, v176 = clampPopupPos(v164.X + v173, v164.Y + v174, math_clamp_ret * 0.5, v172 * 0.5);
            local CanvasGroup = Instance.new("CanvasGroup");
            CanvasGroup.Name = p161 and "CritDamage" or "HitDamage";
            CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
            CanvasGroup.Position = UDim2.fromOffset(v175, v176);
            CanvasGroup.Size = UDim2.fromOffset(math_clamp_ret, v172);
            CanvasGroup.BackgroundTransparency = 1;
            CanvasGroup.BorderSizePixel = 0;
            CanvasGroup.ZIndex = p161 and 18 or 15;
            CanvasGroup.Parent = u56;

            if p161 then
                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = "CritTag";
                TextLabel.BackgroundTransparency = 1;
                TextLabel.Position = UDim2.fromOffset(0, 0);
                TextLabel.Size = UDim2.new(1, 0, 0, v170);
                TextLabel.FontFace = FONT;
                TextLabel.TextSize = v166 and 10 or 13;
                TextLabel.TextColor3 = Color3.fromRGB(255, 240, 178);
                TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel.Text = "CRIT";
                TextLabel.ZIndex = 19;
                TextLabel.Parent = CanvasGroup;
                TextLabel.TextStrokeTransparency = 1;
                local UIStroke = Instance.new("UIStroke");
                UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
                UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
                UIStroke.Color = Color3.fromRGB(8, 22, 32);
                UIStroke.Thickness = v166 and 1.6 or 2;
                UIStroke.Parent = TextLabel;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Amount";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Position = UDim2.fromOffset(0, v170 - 2);
                TextLabel2.Size = UDim2.new(1, 0, 0, v171);
                TextLabel2.FontFace = FONT;
                TextLabel2.TextSize = v169;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel2.Text = v167;
                TextLabel2.ZIndex = 19;
                TextLabel2.Parent = CanvasGroup;
                makeTextGradient(TextLabel2, v168.numTop, v168.numBot);
                TextLabel2.TextStrokeTransparency = 1;
                local UIStroke2 = Instance.new("UIStroke");
                UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
                UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
                UIStroke2.Color = Color3.fromRGB(8, 22, 32);
                UIStroke2.Thickness = v166 and 2.1 or 2.6;
                UIStroke2.Parent = TextLabel2;
            else
                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = "Amount";
                TextLabel.BackgroundTransparency = 1;
                TextLabel.Size = UDim2.fromScale(1, 1);
                TextLabel.FontFace = FONT;
                TextLabel.TextSize = v169;
                TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel.Text = v167;
                TextLabel.ZIndex = 16;
                TextLabel.Parent = CanvasGroup;
                makeTextGradient(TextLabel, v168.numTop, v168.numBot);
                TextLabel.TextStrokeTransparency = 1;
                local UIStroke = Instance.new("UIStroke");
                UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
                UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
                UIStroke.Color = Color3.fromRGB(8, 22, 32);
                UIStroke.Thickness = v166 and 1.8 or 2.2;
                UIStroke.Parent = TextLabel;
            end;

            local UIScale = Instance.new("UIScale");
            UIScale.Scale = success and 1 or (p161 and 0.55 or 0.7);
            UIScale.Parent = CanvasGroup;

            if not success then
                TweenService:Create(UIScale, TweenInfo.new(p161 and 0.12 or 0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play();
            end;

            local v177 = p161 and 0.52 or 0.42;
            local u178 = p161 and 0.36 or 0.34;
            task.delay(v177, function() -- Line: 1229
                -- upvalues: CanvasGroup (copy), TweenService (ref), u178 (copy)
                if not CanvasGroup.Parent then
                    return;
                end;

                TweenService:Create(CanvasGroup, TweenInfo.new(u178, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    GroupTransparency = 1,
                    Position = CanvasGroup.Position + UDim2.fromOffset(0, -30)
                }):Play();
            end);
            task.delay(v177 + u178 + 0.05, function() -- Line: 1236
                -- upvalues: CanvasGroup (copy)
                if CanvasGroup.Parent then
                    CanvasGroup:Destroy();
                end;
            end);

            return;
        end;

        local v179 = v166 and 27 or 36;
        local v180 = v166 and 18 or 22;
        local v181 = v166 and 30 or 40;
        local math_max_ret = math.max(96, #v167 * v179 * 0.64 + 14);
        local math_clamp_ret = math.clamp(math_max_ret, v166 and 96 or 120, v166 and 196 or 248);
        local v182 = v180 + v181 - 2;
        local v183, v184 = placeCallout(v164.X, v164.Y - (v166 and 36 or 48), math_clamp_ret, v182, 0.9);
        local CanvasGroup = Instance.new("CanvasGroup");
        CanvasGroup.Name = "WeaknessBreakCallout";
        CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
        CanvasGroup.Position = UDim2.fromOffset(v183, v184);
        CanvasGroup.Size = UDim2.fromOffset(math_clamp_ret, v182);
        CanvasGroup.BackgroundTransparency = 1;
        CanvasGroup.BorderSizePixel = 0;
        CanvasGroup.ZIndex = 22;
        CanvasGroup.Parent = u56;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Header";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Position = UDim2.fromOffset(0, 0);
        TextLabel.Size = UDim2.new(1, 0, 0, v180);
        TextLabel.FontFace = FONT;
        TextLabel.TextSize = v166 and 15 or 19;
        TextLabel.TextColor3 = v168.label;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Text = "Break";
        TextLabel.ZIndex = 23;
        TextLabel.Parent = CanvasGroup;
        TextLabel.TextStrokeTransparency = 1;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Color = Color3.fromRGB(8, 22, 32);
        UIStroke.Thickness = v166 and 2 or 2.5;
        UIStroke.Parent = TextLabel;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Amount";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.Position = UDim2.fromOffset(0, v180 - 3);
        TextLabel2.Size = UDim2.new(1, 0, 0, v181);
        TextLabel2.FontFace = FONT;
        TextLabel2.TextSize = v179;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel2.Text = v167;
        TextLabel2.ZIndex = 23;
        TextLabel2.Parent = CanvasGroup;
        makeTextGradient(TextLabel2, v168.numTop, v168.numBot);
        TextLabel2.TextStrokeTransparency = 1;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
        UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke2.Color = Color3.fromRGB(8, 22, 32);
        UIStroke2.Thickness = v166 and 2.4 or 3;
        UIStroke2.Parent = TextLabel2;
        local UIScale = Instance.new("UIScale");
        UIScale.Scale = success and 1 or 0.48;
        UIScale.Parent = CanvasGroup;

        if not success then
            TweenService:Create(UIScale, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end;

        task.delay(0.62, function() -- Line: 1146
            -- upvalues: CanvasGroup (copy), TweenService (ref)
            if not CanvasGroup.Parent then
                return;
            end;

            TweenService:Create(CanvasGroup, TweenInfo.new(0.36, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                GroupTransparency = 1,
                Position = CanvasGroup.Position + UDim2.fromOffset(0, -26)
            }):Play();
        end);
        task.delay(1.04, function() -- Line: 1153
            -- upvalues: CanvasGroup (copy)
            if CanvasGroup.Parent then
                CanvasGroup:Destroy();
            end;
        end);
    end;

    local function spawnSuperBreakCallout(p185: vector, p186: number, p187: string, p188: number) -- Line: 1243
        -- upvalues: u56 (ref), GuiService (ref), formatDamage (copy), u19 (ref), Fire (ref), placeCallout (copy), FONT (ref), makeTextGradient (copy), TweenService (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not (u56 and workspace_CurrentCamera) then
            return;
        end;

        local v189, v190 = workspace_CurrentCamera:WorldToViewportPoint(p185 + Vector3.new(0, 0.9, 0));

        if not v190 then
            return;
        end;

        local v191 = workspace_CurrentCamera.ViewportSize.X < 640;
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success then
            success = result == true;
        end;

        local v192 = formatDamage(p186);
        local v193 = u19[p187] or Fire;
        local v194 = v191 and 30 or 42;
        local v195 = v191 and 16 or 19;
        local v196 = v191 and 34 or 46;
        local math_max_ret = math.max(v191 and 118 or 148, #v192 * v194 * 0.64 + 16);
        local math_clamp_ret = math.clamp(math_max_ret, v191 and 118 or 148, v191 and 212 or 268);
        local v197 = v195 + v196 + 2;
        local v198, v199 = placeCallout(v189.X, v189.Y - 10 - p188 * (v191 and 50 or 64), math_clamp_ret, v197, 0.96);
        local CanvasGroup = Instance.new("CanvasGroup");
        CanvasGroup.Name = "SuperBreakCallout";
        CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
        CanvasGroup.Position = UDim2.fromOffset(v198, v199);
        CanvasGroup.Size = UDim2.fromOffset(math_clamp_ret, v197);
        CanvasGroup.BackgroundTransparency = 1;
        CanvasGroup.BorderSizePixel = 0;
        CanvasGroup.ZIndex = 24;
        CanvasGroup.Parent = u56;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Header";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Position = UDim2.fromOffset(0, 0);
        TextLabel.Size = UDim2.new(1, 0, 0, v195);
        TextLabel.FontFace = FONT;
        TextLabel.TextSize = v191 and 12 or 15;
        TextLabel.TextColor3 = v193.sbHeader;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Text = "SUPER BREAK";
        TextLabel.ZIndex = 25;
        TextLabel.Parent = CanvasGroup;
        TextLabel.TextStrokeTransparency = 1;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Color = Color3.fromRGB(8, 22, 32);
        UIStroke.Thickness = v191 and 2 or 2.5;
        UIStroke.Parent = TextLabel;
        local Frame = Instance.new("Frame");
        Frame.Name = "AccentLine";
        Frame.AnchorPoint = Vector2.new(0.5, 0);
        Frame.Position = UDim2.new(0.5, 0, 0, v195);
        Frame.Size = UDim2.new(0.76, 0, 0, 2);
        Frame.BackgroundColor3 = v193.sbHeader:Lerp(Color3.new(1, 1, 1), 0.35);
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 25;
        Frame.Parent = CanvasGroup;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.25, 0.15),
            NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(0.75, 0.15),
            NumberSequenceKeypoint.new(1, 1)
        });
        UIGradient.Parent = Frame;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Amount";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.Position = UDim2.fromOffset(0, v195 + 1);
        TextLabel2.Size = UDim2.new(1, 0, 0, v196);
        TextLabel2.FontFace = FONT;
        TextLabel2.TextSize = v194;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel2.Text = v192;
        TextLabel2.ZIndex = 25;
        TextLabel2.Parent = CanvasGroup;
        makeTextGradient(TextLabel2, v193.sbTop, v193.sbBot);
        TextLabel2.TextStrokeTransparency = 1;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
        UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke2.Color = Color3.fromRGB(8, 22, 32);
        UIStroke2.Thickness = v191 and 2.6 or 3.2;
        UIStroke2.Parent = TextLabel2;
        local UIScale = Instance.new("UIScale");
        UIScale.Scale = success and 1 or 0.42;
        UIScale.Parent = CanvasGroup;

        if not success then
            TweenService:Create(UIScale, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end;

        task.delay(0.68, function() -- Line: 1326
            -- upvalues: CanvasGroup (copy), TweenService (ref)
            if not CanvasGroup.Parent then
                return;
            end;

            TweenService:Create(CanvasGroup, TweenInfo.new(0.36, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                GroupTransparency = 1,
                Position = CanvasGroup.Position + UDim2.fromOffset(0, -28)
            }):Play();
        end);
        task.delay(1.1, function() -- Line: 1333
            -- upvalues: CanvasGroup (copy)
            if CanvasGroup.Parent then
                CanvasGroup:Destroy();
            end;
        end);
    end;

    local function effectAnchor(p200: string, p201, p202: number) -- Line: 1338
        -- upvalues: u55 (ref), makePart (ref), Debris (ref)
        local v203 = u55;

        if not v203 then
            return nil;
        end;

        local v204 = makePart({
            Size = Vector3.new(0.2, 0.2, 0.2),
            Transparency = 1,
            Name = p200,
            CFrame = p201
        }, v203);
        Debris:AddItem(v204, p202);

        return v204;
    end;

    local function spawnSpriteFlash(p205: vector, p206: string, p207: any, p208: number, p209: number, p210: number) -- Line: 1353
        -- upvalues: u55 (ref), makePart (ref), Debris (ref), AssetImages (ref), TweenService (ref), u22 (ref)
        local CFrame_new_ret = CFrame.new(p205);
        local v211 = p210 + 0.05;
        local v212 = u55;
        local v213;

        if v212 then
            v213 = makePart({
                Name = "SpriteFlash",
                Size = Vector3.new(0.2, 0.2, 0.2),
                Transparency = 1,
                CFrame = CFrame_new_ret
            }, v212);
            Debris:AddItem(v213, v211);
        else
            v213 = nil;
        end;

        if not v213 then
            return nil;
        end;

        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Size = UDim2.fromScale(p208, p208);
        BillboardGui.LightInfluence = 0;
        local v214;

        if p206 == "zzz_lunara.png" then
            v214 = false;
        else
            v214 = p206 ~= "zzz_vesper.png";
        end;

        BillboardGui.AlwaysOnTop = v214;
        BillboardGui.Parent = v213;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = AssetImages.Get(p206);
        ImageLabel.ImageRectOffset = Vector2.new(p207.x, p207.y);
        ImageLabel.ImageRectSize = Vector2.new(p207.size, p207.size);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Parent = BillboardGui;
        local Quad = Enum.EasingStyle.Quad;
        local v215 = {
            Size = UDim2.fromScale(p209, p209)
        };
        TweenService:Create(BillboardGui, TweenInfo.new(math.max(0.02, p210 / u22), Quad, Enum.EasingDirection.Out), v215):Play();
        local Quad2 = Enum.EasingStyle.Quad;
        local In = Enum.EasingDirection.In;
        TweenService:Create(ImageLabel, TweenInfo.new(math.max(0.02, p210 / u22), Quad2, In or Enum.EasingDirection.Out), {
            ImageTransparency = 1
        }):Play();

        return v213;
    end;

    local function spawnStripAnim(p216: vector, p217: string, u218: table, u219: number, p220: number, p221: number, u222: number, u223: boolean?, p224, p225: number?) -- Line: 1377
        -- upvalues: u22 (ref), u55 (ref), makePart (ref), Debris (ref), AssetImages (ref), TweenService (ref)
        local CFrame_new_ret = CFrame.new(p216);
        local v226 = math.max(0.02, u222 / u22) + 0.14;
        local v227 = u55;
        local v228;

        if v227 then
            v228 = makePart({
                Name = "StripAnim",
                Size = Vector3.new(0.2, 0.2, 0.2),
                Transparency = 1,
                CFrame = CFrame_new_ret
            }, v227);
            Debris:AddItem(v228, v226);
        else
            v228 = nil;
        end;

        if not v228 then
            return nil;
        end;

        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Size = UDim2.fromScale(p220, p220);
        BillboardGui.LightInfluence = 0;
        BillboardGui.Brightness = 2.4;
        local v229;

        if p217 == "zzz_lunara.png" then
            v229 = false;
        else
            v229 = p217 ~= "zzz_vesper.png";
        end;

        BillboardGui.AlwaysOnTop = v229;
        BillboardGui.Parent = v228;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = AssetImages.Get(p217);
        local v230;

        if u223 then
            v230 = u218.x + u219;
        else
            v230 = u218.x;
        end;

        ImageLabel.ImageRectOffset = Vector2.new(v230, u218.y);
        local v231;

        if u223 then
            v231 = -u219;
        else
            v231 = u219;
        end;

        ImageLabel.ImageRectSize = Vector2.new(v231, u219);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;

        if p224 then
            ImageLabel.ImageColor3 = p224;
        end;

        if p225 and p225 ~= 0 then
            ImageLabel.Rotation = p225;
        end;

        ImageLabel.Parent = BillboardGui;
        local Quart = Enum.EasingStyle.Quart;
        local v232 = {
            Size = UDim2.fromScale(p221, p221)
        };
        TweenService:Create(BillboardGui, TweenInfo.new(math.max(0.02, u222 / u22), Quart, Enum.EasingDirection.Out), v232):Play();
        task.spawn(function() -- Line: 1410
            -- upvalues: u218 (copy), u222 (copy), u22 (ref), ImageLabel (copy), u219 (copy), u223 (copy), TweenService (ref)
            local math_max_ret = math.max(1, u218.frames);
            local v233 = math.max(0.02, u222 / u22) / math_max_ret;

            for i = 0, math_max_ret - 1 do
                if not ImageLabel.Parent then
                    return;
                end;

                local v234 = u218.x + i * u219;

                if u223 then
                    v234 = v234 + u219;
                end;

                ImageLabel.ImageRectOffset = Vector2.new(v234, u218.y);

                if i == math_max_ret - 1 then
                    local Quad = Enum.EasingStyle.Quad;
                    local In = Enum.EasingDirection.In;
                    TweenService:Create(ImageLabel, TweenInfo.new(math.max(0.02, v233 / u22), Quad, In or Enum.EasingDirection.Out), {
                        ImageTransparency = 1
                    }):Play();
                end;

                task.wait(v233);
                local _ = i;
            end;
        end);

        return v228;
    end;

    local function spawnAfterimage(p235: table, p236, p237: number?) -- Line: 1427
        -- upvalues: GuiService (ref), u22 (ref), u55 (ref), makePart (ref), Debris (ref), TweenService (ref)
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success then
            success = result == true;
        end;

        if success or not p235.root.Parent then
            return;
        end;

        local v238 = p237 or 0.24;
        local CFrame_new_ret = CFrame.new(p235.root.Position);
        local v239 = math.max(0.02, v238 / u22) + 0.06;
        local v240 = u55;
        local v241;

        if v240 then
            v241 = makePart({
                Name = "Afterimage",
                Size = Vector3.new(0.2, 0.2, 0.2),
                Transparency = 1,
                CFrame = CFrame_new_ret
            }, v240);
            Debris:AddItem(v241, v239);
        else
            v241 = nil;
        end;

        if not v241 then
            return;
        end;

        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Size = p235.spriteGui.Size;
        BillboardGui.StudsOffset = p235.spriteGui.StudsOffset;
        BillboardGui.LightInfluence = 0;
        BillboardGui.Brightness = 1.8;
        BillboardGui.AlwaysOnTop = false;
        BillboardGui.Parent = v241;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = p235.spriteImg.Image;
        ImageLabel.ImageRectOffset = p235.spriteImg.ImageRectOffset;
        ImageLabel.ImageRectSize = p235.spriteImg.ImageRectSize;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Rotation = p235.spriteImg.Rotation;
        ImageLabel.ImageColor3 = p236;
        ImageLabel.ImageTransparency = 0.42;
        ImageLabel.Parent = BillboardGui;
        local Quad = Enum.EasingStyle.Quad;
        TweenService:Create(ImageLabel, TweenInfo.new(math.max(0.02, v238 / u22), Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 1
        }):Play();
    end;

    local function setPoseStrip(p242: table, p243: table?, p244: number?, p245: number?) -- Line: 1453
        p242.overrideStrip = p243;
        p242.overrideFrame = p244;
        p242.overrideFps = p245 or 12;
        p242.overrideAt = os.clock();
    end;

    local function clearPoseStrip(p246: table) -- Line: 1460
        p246.overrideStrip = nil;
        p246.overrideFrame = nil;
        p246.overrideFps = nil;
        p246.overrideAt = nil;
    end;

    local function spawnVfx(p247: vector, p248: table, p249: number, p250: number, u251: number, p252: number?, p253) -- Line: 1468
        -- upvalues: u55 (ref), makePart (ref), Debris (ref), AssetImages (ref), TweenService (ref), u22 (ref)
        local CFrame_new_ret = CFrame.new(p247);
        local v254 = u251 + 0.08;
        local v255 = u55;
        local v256;

        if v255 then
            v256 = makePart({
                Name = "CodixelVfx",
                Size = Vector3.new(0.2, 0.2, 0.2),
                Transparency = 1,
                CFrame = CFrame_new_ret
            }, v255);
            Debris:AddItem(v256, v254);
        else
            v256 = nil;
        end;

        if not v256 then
            return nil;
        end;

        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Size = UDim2.fromScale(p249, p249);
        BillboardGui.LightInfluence = 0;
        BillboardGui.Brightness = 2.4;
        BillboardGui.AlwaysOnTop = true;
        BillboardGui.Parent = v256;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = AssetImages.Get("enemy_vfx.png");
        ImageLabel.ImageRectOffset = Vector2.new(p248.x, p248.y);
        ImageLabel.ImageRectSize = Vector2.new(p248.size, p248.size);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;

        if p253 then
            ImageLabel.ImageColor3 = p253;
        end;

        ImageLabel.Parent = BillboardGui;
        local Quart = Enum.EasingStyle.Quart;
        local v257 = {
            Size = UDim2.fromScale(p250, p250)
        };
        TweenService:Create(BillboardGui, TweenInfo.new(math.max(0.02, u251 / u22), Quart, Enum.EasingDirection.Out), v257):Play();

        if p252 and p252 ~= 0 then
            local Quad = Enum.EasingStyle.Quad;
            TweenService:Create(ImageLabel, TweenInfo.new(math.max(0.02, u251 / u22), Quad, Enum.EasingDirection.Out), {
                Rotation = p252
            }):Play();
        end;

        task.delay(u251 * 0.42, function() -- Line: 1500
            -- upvalues: ImageLabel (copy), u251 (copy), TweenService (ref), u22 (ref)
            if ImageLabel.Parent then
                local Quad = Enum.EasingStyle.Quad;
                local In = Enum.EasingDirection.In;
                TweenService:Create(ImageLabel, TweenInfo.new(math.max(0.02, u251 * 0.58 / u22), Quad, In or Enum.EasingDirection.Out), {
                    ImageTransparency = 1
                }):Play();
            end;
        end);

        return v256;
    end;

    local function spawnGroundSigil(p258: vector, p259: table, p260: number, u261: number, p262: number) -- Line: 1509
        -- upvalues: u55 (ref), makePart (ref), Debris (ref), AssetImages (ref), TweenService (ref), u22 (ref)
        local CFrame_new_ret = CFrame.new(p258.X, 6000.34, p258.Z);
        local v263 = u261 + 0.1;
        local v264 = u55;
        local v265;

        if v264 then
            v265 = makePart({
                Name = "GroundSigil",
                Size = Vector3.new(0.2, 0.2, 0.2),
                Transparency = 1,
                CFrame = CFrame_new_ret
            }, v264);
            Debris:AddItem(v265, v263);
        else
            v265 = nil;
        end;

        if not v265 then
            return;
        end;

        v265.Size = Vector3.new(2, 0.06, 2);
        local SurfaceGui = Instance.new("SurfaceGui");
        SurfaceGui.Face = Enum.NormalId.Top;
        SurfaceGui.CanvasSize = Vector2.new(256, 256);
        SurfaceGui.LightInfluence = 0;
        SurfaceGui.Brightness = 2.6;
        SurfaceGui.Parent = v265;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = AssetImages.Get("enemy_vfx.png");
        ImageLabel.ImageRectOffset = Vector2.new(p259.x, p259.y);
        ImageLabel.ImageRectSize = Vector2.new(p259.size, p259.size);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Parent = SurfaceGui;
        local math_min_ret = math.min(0.28, u261 * 0.35);
        local Back = Enum.EasingStyle.Back;
        local v266 = {
            Size = Vector3.new(p260, 0.06, p260)
        };
        TweenService:Create(v265, TweenInfo.new(math.max(0.02, math_min_ret / u22), Back, Enum.EasingDirection.Out), v266):Play();
        local Linear = Enum.EasingStyle.Linear;
        TweenService:Create(ImageLabel, TweenInfo.new(math.max(0.02, u261 / u22), Linear, Enum.EasingDirection.Out), {
            Rotation = p262
        }):Play();
        task.delay(u261 * 0.65, function() -- Line: 1531
            -- upvalues: ImageLabel (copy), u261 (copy), TweenService (ref), u22 (ref)
            if ImageLabel.Parent then
                local Quad = Enum.EasingStyle.Quad;
                TweenService:Create(ImageLabel, TweenInfo.new(math.max(0.02, u261 * 0.35 / u22), Quad, Enum.EasingDirection.Out), {
                    ImageTransparency = 1
                }):Play();
            end;
        end);
    end;

    local function spawnSkyBeam(p267: vector, p268, p269: number, u270: number) -- Line: 1539
        -- upvalues: u55 (ref), makePart (ref), Debris (ref), TweenService (ref), u22 (ref)
        local v271 = u55;

        if not v271 then
            return;
        end;

        local v272 = CFrame.new(p267.X, 6022, p267.Z) * CFrame.Angles(0, 0, 1.5707963267948966);
        local u273 = makePart({
            Name = "SkyBeamOuter",
            Transparency = 0.25,
            Shape = Enum.PartType.Cylinder,
            Size = Vector3.new(44, p269 * 0.2, p269 * 0.2),
            CFrame = v272,
            Color = p268,
            Material = Enum.Material.Neon
        }, v271);
        local u274 = makePart({
            Name = "SkyBeamCore",
            Transparency = 0.05,
            Shape = Enum.PartType.Cylinder,
            Size = Vector3.new(44, p269 * 0.1, p269 * 0.1),
            CFrame = v272,
            Color = Color3.new(1, 1, 1),
            Material = Enum.Material.Neon
        }, v271);
        Debris:AddItem(u273, u270 + 0.08);
        Debris:AddItem(u274, u270 + 0.08);
        local Quart = Enum.EasingStyle.Quart;
        local v275 = {
            Size = Vector3.new(44, p269, p269)
        };
        TweenService:Create(u273, TweenInfo.new(math.max(0.02, 0.14 / u22), Quart, Enum.EasingDirection.Out), v275):Play();
        local Quart2 = Enum.EasingStyle.Quart;
        local v276 = {
            Size = Vector3.new(44, p269 * 0.45, p269 * 0.45)
        };
        TweenService:Create(u274, TweenInfo.new(math.max(0.02, 0.14 / u22), Quart2, Enum.EasingDirection.Out), v276):Play();
        task.delay(u270 * 0.48, function() -- Line: 1566
            -- upvalues: u273 (copy), u270 (copy), TweenService (ref), u22 (ref), u274 (copy)
            if u273.Parent then
                local Quad = Enum.EasingStyle.Quad;
                TweenService:Create(u273, TweenInfo.new(math.max(0.02, u270 * 0.52 / u22), Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new(44, 0.1, 0.1),
                    Transparency = 1
                }):Play();
            end;

            if u274.Parent then
                local Quad = Enum.EasingStyle.Quad;
                TweenService:Create(u274, TweenInfo.new(math.max(0.02, u270 * 0.52 / u22), Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new(44, 0.05, 0.05),
                    Transparency = 1
                }):Play();
            end;
        end);
    end;

    local function spawnScreenFlash(p277, p278: number, p279: number) -- Line: 1577
        -- upvalues: GuiService (ref), u56 (ref), TweenService (ref), u22 (ref), Debris (ref)
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success then
            success = result == true;
        end;

        if success or not u56 then
            return;
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "ImpactFlash";
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.BackgroundColor3 = p277;
        Frame.BackgroundTransparency = p278;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 20;
        Frame.Parent = u56;
        local Quad = Enum.EasingStyle.Quad;
        TweenService:Create(Frame, TweenInfo.new(math.max(0.02, p279 / u22), Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
        Debris:AddItem(Frame, p279 + 0.05);
    end;

    local function spawn3DShockwave(p280: vector, p281, p282: number, p283: number) -- Line: 1591
        -- upvalues: u55 (ref), makePart (ref), Debris (ref), TweenService (ref), u22 (ref)
        local CFrame_new_ret = CFrame.new(p280.X, 6000.35, p280.Z);
        local v284 = p283 + 0.05;
        local v285 = u55;
        local v286;

        if v285 then
            v286 = makePart({
                Name = "Shockwave",
                Size = Vector3.new(0.2, 0.2, 0.2),
                Transparency = 1,
                CFrame = CFrame_new_ret
            }, v285);
            Debris:AddItem(v286, v284);
        else
            v286 = nil;
        end;

        if not v286 then
            return;
        end;

        v286.Size = Vector3.new(2, 0.05, 2);
        local SurfaceGui = Instance.new("SurfaceGui");
        SurfaceGui.Face = Enum.NormalId.Top;
        SurfaceGui.CanvasSize = Vector2.new(256, 256);
        SurfaceGui.LightInfluence = 0;
        SurfaceGui.Parent = v286;
        local Frame = Instance.new("Frame");
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromScale(0.5, 0.5);
        Frame.Size = UDim2.fromScale(0.92, 0.92);
        Frame.BackgroundTransparency = 1;
        Frame.Parent = SurfaceGui;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 128);
        UICorner.Parent = Frame;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = p281;
        UIStroke.Thickness = 4;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = Frame;
        local Quad = Enum.EasingStyle.Quad;
        TweenService:Create(UIStroke, TweenInfo.new(math.max(0.02, p283 / u22), Quad, Enum.EasingDirection.Out), {
            Transparency = 1
        }):Play();
        local Quint = Enum.EasingStyle.Quint;
        local v287 = {
            Size = Vector3.new(p282, 0.05, p282)
        };
        TweenService:Create(v286, TweenInfo.new(math.max(0.02, p283 / u22), Quint, Enum.EasingDirection.Out), v287):Play();
    end;

    local function spawnElementalBurst(p288: vector, p289: string, p290: number, p291: vector?) -- Line: 1614
        -- upvalues: u55 (ref), makePart (ref), Debris (ref), u18 (ref), u3 (ref), u4 (ref), TweenService (ref), u22 (ref)
        local v292 = "Burst_" .. p289;
        local CFrame_lookAt_ret2 = CFrame.lookAt(p288, p288 + (p291 or Vector3.new(0, 0, 1)));
        local v293 = u55;
        local v294;

        if v293 then
            v294 = makePart({
                Size = Vector3.new(0.2, 0.2, 0.2),
                Transparency = 1,
                Name = v292,
                CFrame = CFrame_lookAt_ret2
            }, v293);
            Debris:AddItem(v294, 1.6);
        else
            v294 = nil;
        end;

        if not v294 then
            return;
        end;

        local v295 = u18[p289] or Color3.fromRGB(255, 218, 130);
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Texture = u3;
        ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
        ParticleEmitter.FlipbookStartRandom = true;
        ParticleEmitter.Rate = 0;
        ParticleEmitter.EmissionDirection = Enum.NormalId.Front;
        ParticleEmitter.Color = ColorSequence.new(v295:Lerp(Color3.new(1, 1, 1), 0.7), v295);
        ParticleEmitter.LightEmission = p289 == "Earth" and 0.4 or 1;
        ParticleEmitter.Lifetime = NumberRange.new(0.18, 0.5);
        ParticleEmitter.Speed = NumberRange.new(7, p290 * 7 + 11);
        local v296;

        if p291 then
            v296 = Vector2.new(27, 27);
        else
            v296 = Vector2.new(180, 180);
        end;

        ParticleEmitter.SpreadAngle = v296;
        ParticleEmitter.Acceleration = Vector3.new(0, p289 == "Fire" and 12 or ((p289 == "Air" or p289 == "Nature") and 4 or (p289 == "Quantum" and 0 or (p289 == "Ice" and -8 or (p289 == "Lightning" and -4 or -25)))), 0);
        ParticleEmitter.Drag = (p289 == "Air" or p289 == "Lightning") and 1 or (p289 == "Quantum" and 2 or 4);
        local v297;

        if p289 == "Air" or (p289 == "Water" or p289 == "Lightning") then
            v297 = Enum.ParticleOrientation.VelocityParallel;
        else
            v297 = Enum.ParticleOrientation.FacingCamera;
        end;

        ParticleEmitter.Orientation = v297;
        ParticleEmitter.Squash = NumberSequence.new((p289 == "Air" or p289 == "Lightning") and 1.1 or (p289 == "Water" and 0.45 or 0));
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p290 * 0.14 + 0.44, 0.16), NumberSequenceKeypoint.new(0.35, 0.28), NumberSequenceKeypoint.new(1, 0) });
        ParticleEmitter.Transparency = NumberSequence.new(0.06, 1);
        ParticleEmitter.Parent = v294;
        ParticleEmitter:Emit((math.floor(p290 * 9 + 7)));
        local ParticleEmitter2 = Instance.new("ParticleEmitter");
        ParticleEmitter2.Texture = u4;
        ParticleEmitter2.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
        ParticleEmitter2.FlipbookMode = Enum.ParticleFlipbookMode.OneShot;
        ParticleEmitter2.Rate = 0;
        ParticleEmitter2.Color = ColorSequence.new(v295, v295:Lerp(Color3.fromRGB(31, 43, 62), 0.55));
        ParticleEmitter2.LightEmission = p289 == "Fire" and 0.75 or 0.2;
        ParticleEmitter2.Lifetime = NumberRange.new(0.36, 0.78);
        ParticleEmitter2.Speed = NumberRange.new(2, 6);
        ParticleEmitter2.SpreadAngle = Vector2.new(180, 180);
        ParticleEmitter2.Drag = 3;
        ParticleEmitter2.Rotation = NumberRange.new(0, 360);
        ParticleEmitter2.RotSpeed = NumberRange.new(-75, 75);
        ParticleEmitter2.Size = NumberSequence.new(0.75, p290 * 0.55 + 2.2);
        ParticleEmitter2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.28), NumberSequenceKeypoint.new(0.35, 0.54), NumberSequenceKeypoint.new(1, 1) });
        ParticleEmitter2.Parent = v294;
        ParticleEmitter2:Emit((math.floor(p290 * 4 + 3)));
        local PointLight = Instance.new("PointLight");
        PointLight.Color = v295;
        PointLight.Range = p290 * 4 + 8;
        PointLight.Brightness = p290 + 1;
        PointLight.Parent = v294;
        local Quad = Enum.EasingStyle.Quad;
        TweenService:Create(PointLight, TweenInfo.new(math.max(0.02, 0.32 / u22), Quad, Enum.EasingDirection.Out), {
            Brightness = 0
        }):Play();
    end;

    local function attachment(p298: userdata, p299: vector) -- Line: 1683
        local Attachment = Instance.new("Attachment");
        Attachment.Position = p299;
        Attachment.Parent = p298;

        return Attachment;
    end;

    local function spawn3DProjectile(p300: vector, p301: vector, p302: string, p303: boolean) -- Line: 1690
        -- upvalues: u55 (ref), makePart (ref), Debris (ref), u18 (ref), TweenService (ref), u22 (ref), spawnElementalBurst (copy)
        local v304 = p301 - p300;

        if v304.Magnitude < 0.01 then
            return;
        end;

        local Unit = v304.Unit;
        local v305 = p303 and 0.27 or 0.19;
        local v306 = "Ribbon_" .. p302;
        local CFrame_lookAt_ret2 = CFrame.lookAt(p300, p301);
        local v307 = v305 + 0.5;
        local v308 = u55;
        local v309;

        if v308 then
            v309 = makePart({
                Size = Vector3.new(0.2, 0.2, 0.2),
                Transparency = 1,
                Name = v306,
                CFrame = CFrame_lookAt_ret2
            }, v308);
            Debris:AddItem(v309, v307);
        else
            v309 = nil;
        end;

        if not v309 then
            return;
        end;

        local v310 = u18[p302] or Color3.fromRGB(255, 218, 130);
        local v311 = p303 and 1.3 or 0.65;
        local Vector3_new_ret = Vector3.new(0, v311, 0);
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3_new_ret;
        Attachment.Parent = v309;
        local Vector3_new_ret2 = Vector3.new(0, -v311, 0);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Position = Vector3_new_ret2;
        Attachment2.Parent = v309;

        for i = 1, 2 do
            local Trail = Instance.new("Trail");
            Trail.Attachment0 = Attachment;
            Trail.Attachment1 = Attachment2;
            Trail.FaceCamera = true;
            Trail.LightEmission = 1;
            Trail.Lifetime = i == 1 and 0.23 or 0.12;
            local ColorSequence_new = ColorSequence.new;
            local v312;

            if i == 1 then
                v312 = v310;
            else
                v312 = v310:Lerp(Color3.new(1, 1, 1), 0.88);
            end;

            Trail.Color = ColorSequence_new(v312, v310);
            Trail.Transparency = NumberSequence.new(i == 1 and 0.28 or 0.06, 1);
            Trail.WidthScale = NumberSequence.new(i == 1 and 1 or 0.38, 0);
            Trail.Parent = v309;
            local _ = i;
        end;

        if p303 then
            local CFrame_new_ret = CFrame.new(p300);
            local v313 = v305 + 0.18;
            local v314 = u55;
            local v315;

            if v314 then
                v315 = makePart({
                    Name = "BreathSource",
                    Size = Vector3.new(0.2, 0.2, 0.2),
                    Transparency = 1,
                    CFrame = CFrame_new_ret
                }, v314);
                Debris:AddItem(v315, v313);
            else
                v315 = nil;
            end;

            if v315 then
                local Beam = Instance.new("Beam");
                local Attachment3 = Instance.new("Attachment");
                Attachment3.Position = Vector3.new(0, 0, 0);
                Attachment3.Parent = v315;
                Beam.Attachment0 = Attachment3;
                local Attachment4 = Instance.new("Attachment");
                Attachment4.Position = Vector3.new(0, 0, 0);
                Attachment4.Parent = v309;
                Beam.Attachment1 = Attachment4;
                Beam.FaceCamera = true;
                Beam.Width0 = 1.8;
                Beam.Width1 = 0.45;
                Beam.CurveSize0 = 2.6;
                Beam.CurveSize1 = -1.4;
                Beam.Color = ColorSequence.new(Color3.new(1, 1, 1), v310);
                Beam.Transparency = NumberSequence.new(0.13, 0.48);
                Beam.LightEmission = 1;
                Beam.Parent = v315;
                local Quad = Enum.EasingStyle.Quad;
                TweenService:Create(Beam, TweenInfo.new(math.max(0.02, (v305 + 0.09) / u22), Quad, Enum.EasingDirection.Out), {
                    Width0 = 0,
                    Width1 = 0
                }):Play();
            end;
        end;

        spawnElementalBurst(p300, p302, p303 and 1.6 or 0.65, Unit);
        local Cubic = Enum.EasingStyle.Cubic;
        local v316 = {
            CFrame = CFrame.lookAt(p301, p301 + Unit)
        };
        local In = Enum.EasingDirection.In;
        local v317 = TweenService:Create(v309, TweenInfo.new(math.max(0.02, v305 / u22), Cubic, In or Enum.EasingDirection.Out), v316);
        v317:Play();
        v317.Completed:Wait();

        if not v309.Parent then
            return;
        end;

        for _, child in ipairs(v309:GetChildren()) do
            if child:IsA("Trail") then
                child.Enabled = false;
            end;
        end;
    end;

    local function spawnUltimateImpact(p318: vector, p319: string, p320: string) -- Line: 1743
        -- upvalues: u18 (ref), spawn3DShockwave (copy), spawnElementalBurst (copy), u55 (ref), makePart (ref), TweenService (ref), u22 (ref), Debris (ref)
        local v321 = u18[p320] or Color3.fromRGB(255, 218, 130);
        spawn3DShockwave(p318, v321, 23, 0.52);
        spawn3DShockwave(p318 + Vector3.new(0, 0.02, 0), v321:Lerp(Color3.new(1, 1, 1), 0.55), 14, 0.32);
        spawnElementalBurst(p318, p320, 2.8);
        local v322 = u55;

        if not (v322 and (p320 == "Earth" or p319 == "absolute_zero")) then
            return;
        end;

        local v323 = p319 == "absolute_zero";

        for i = 1, 7 do
            local v324 = i * 3.141592653589793 * 2 / 7;
            local v325 = {
                Size = Vector3.new(0.35, 0.65, 0.45),
                Name = v323 and "FrostShard" or "SlateShard",
                Shape = Enum.PartType.Wedge,
                CFrame = CFrame.new(p318.X + math.cos(v324) * 3.8, 6000.4, p318.Z + math.sin(v324) * 3.8) * CFrame.Angles(0.2, v324, -0.38)
            };
            local v326;

            if v323 then
                v326 = Color3.new(1, 1, 1);
            else
                v326 = Color3.fromRGB(47, 36, 29);
            end;

            v325.Color = v321:Lerp(v326, 0.42);
            local v327;

            if v323 then
                v327 = Enum.Material.Glass;
            else
                v327 = Enum.Material.Slate;
            end;

            v325.Material = v327;
            v325.Transparency = v323 and 0.13 or 0;
            local u328 = makePart(v325, v322);
            local Quart = Enum.EasingStyle.Quart;
            local v329 = {
                Size = Vector3.new(0.72, i % 3 * 0.7 + 2.5, 1.05)
            };
            local Position = u328.Position;
            local math_cos_ret = math.cos(v324);
            local math_sin_ret = math.sin(v324);
            v329.Position = Position + Vector3.new(math_cos_ret, 1.8, math_sin_ret);
            TweenService:Create(u328, TweenInfo.new(math.max(0.02, 0.23 / u22), Quart, Enum.EasingDirection.Out), v329):Play();
            task.delay(0.32, function() -- Line: 1768
                -- upvalues: u328 (copy), TweenService (ref), u22 (ref)
                if u328.Parent then
                    local Quad = Enum.EasingStyle.Quad;
                    local v330 = {
                        Transparency = 1,
                        Position = u328.Position - Vector3.new(0, 1.4, 0)
                    };
                    TweenService:Create(u328, TweenInfo.new(math.max(0.02, 0.32 / u22), Quad, Enum.EasingDirection.Out), v330):Play();
                end;
            end);
            Debris:AddItem(u328, 0.7);
            local _ = i;
        end;
    end;

    local function spawnWaterGeysers(p331: vector, p332: number, p333: number, p334: number) -- Line: 1778
        -- upvalues: u55 (ref), makePart (ref), TweenService (ref), u22 (ref), Debris (ref)
        local v335 = u55;

        if not v335 then
            return;
        end;

        local Color3_fromRGB_ret11 = Color3.fromRGB(82, 224, 248);
        local Color3_fromRGB_ret12 = Color3.fromRGB(224, 250, 255);

        for i = 1, p332 do
            local v336 = (i - 1) * 3.141592653589793 * 2 / math.max(1, p332);
            local v337 = p331.X + math.cos(v336) * p333;
            local v338 = p331.Z + math.sin(v336) * p333;
            local v339 = {
                Name = "WaterGeyser",
                Size = Vector3.new(0.4, 0.9, 0.9),
                Transparency = 0.22,
                Shape = Enum.PartType.Cylinder,
                CFrame = CFrame.new(v337, 6000.3, v338) * CFrame.Angles(0, 0, 1.5707963267948966)
            };
            local v340;

            if i % 2 == 0 then
                v340 = Color3_fromRGB_ret12;
            else
                v340 = Color3_fromRGB_ret11;
            end;

            v339.Color = v340;
            v339.Material = Enum.Material.Neon;
            local u341 = makePart(v339, v335);
            local u342 = p334 * (i % 3 * 0.14 + 0.82);
            local Quart = Enum.EasingStyle.Quart;
            local v343 = {
                Size = Vector3.new(u342, 1.45, 1.45),
                Position = Vector3.new(v337, u342 * 0.5 + 6000, v338)
            };
            TweenService:Create(u341, TweenInfo.new(math.max(0.02, 0.18 / u22), Quart, Enum.EasingDirection.Out), v343):Play();
            task.delay(0.22, function() -- Line: 1801
                -- upvalues: u341 (copy), u342 (copy), TweenService (ref), u22 (ref)
                if u341.Parent then
                    local Quad = Enum.EasingStyle.Quad;
                    local v344 = {
                        Transparency = 1,
                        Size = Vector3.new(u342 * 0.4, 0.25, 0.25)
                    };
                    TweenService:Create(u341, TweenInfo.new(math.max(0.02, 0.28 / u22), Quad, Enum.EasingDirection.Out), v344):Play();
                end;
            end);
            Debris:AddItem(u341, 0.56);
            local _ = i;
        end;
    end;

    local function spawnPearlOrb(p345: vector, p346: number, p347: number) -- Line: 1813
        -- upvalues: u55 (ref), makePart (ref), Debris (ref)
        local v348 = u55;

        if not v348 then
            return nil;
        end;

        local v349 = makePart({
            Name = "SeaPearlOrb",
            Transparency = 0.05,
            Shape = Enum.PartType.Ball,
            Size = Vector3.new(p346, p346, p346),
            CFrame = CFrame.new(p345),
            Color = Color3.fromRGB(186, 246, 255),
            Material = Enum.Material.Neon
        }, v348);
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3.fromRGB(92, 224, 248);
        PointLight.Brightness = 3.2;
        PointLight.Range = 16;
        PointLight.Parent = v349;
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3.new(0, p346 * 0.4, 0);
        Attachment.Parent = v349;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Position = Vector3.new(0, -p346 * 0.4, 0);
        Attachment2.Parent = v349;
        local Trail = Instance.new("Trail");
        Trail.Attachment0 = Attachment;
        Trail.Attachment1 = Attachment2;
        Trail.Lifetime = 0.28;
        Trail.LightEmission = 1;
        Trail.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(244, 254, 255)), ColorSequenceKeypoint.new(0.45, Color3.fromRGB(82, 220, 248)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 208, 238)) });
        Trail.Transparency = NumberSequence.new(0.08, 1);
        Trail.Parent = v349;
        Debris:AddItem(v349, p347);

        return v349;
    end;

    local Color3_fromRGB_ret11 = Color3.fromRGB(255, 78, 90);
    local Color3_fromRGB_ret12 = Color3.fromRGB(255, 206, 98);
    local Color3_fromRGB_ret13 = Color3.fromRGB(150, 242, 222);
    local Color3_fromRGB_ret14 = Color3.fromRGB(110, 234, 255);
    local Color3_fromRGB_ret15 = Color3.fromRGB(74, 150, 176);
    local Color3_fromRGB_ret16 = Color3.fromRGB(64, 58, 168);
    local Color3_fromRGB_ret17 = Color3.fromRGB(220, 240, 255);
    local u350 = {
        ownerKey = nil,
        markKey = nil,
        ring = nil,
        ringImg = nil,
        ringInner = nil,
        motes = nil,
        motesAnchor = nil,
        phase2 = false,
        flareUntil = 0
    };

    local function stormFloor(p351: string?) -- Line: 1872
        -- upvalues: u57 (ref)
        local v352;

        if p351 then
            v352 = u57[p351];
        else
            v352 = nil;
        end;

        if v352 and v352.present then
            return Vector3.new(v352.home.X, 6000.38, v352.home.Z);
        end;

        return nil;
    end;

    local function ensureStormRing() -- Line: 1878
        -- upvalues: u350 (copy), u55 (ref), makePart (ref), AssetImages (ref), u6 (ref), Color3_fromRGB_ret14 (copy)
        if u350.ring and u350.ring.Parent then
            return u350.ring;
        end;

        local v353 = u55;

        if not v353 then
            return nil;
        end;

        local v354 = makePart({
            Name = "EyeOfTheStorm",
            Size = Vector3.new(0.2, 0.06, 0.2),
            Transparency = 1,
            CFrame = CFrame.new(Vector3.new(0, 6000, -6000))
        }, v353);
        local SurfaceGui = Instance.new("SurfaceGui");
        SurfaceGui.Face = Enum.NormalId.Top;
        SurfaceGui.CanvasSize = Vector2.new(256, 256);
        SurfaceGui.LightInfluence = 0;
        SurfaceGui.Brightness = 2.8;
        SurfaceGui.Parent = v354;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = AssetImages.Get("enemy_vfx.png");
        ImageLabel.ImageRectOffset = Vector2.new(u6.EYE_RING.x, u6.EYE_RING.y);
        ImageLabel.ImageRectSize = Vector2.new(u6.EYE_RING.size, u6.EYE_RING.size);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Parent = SurfaceGui;
        local v355 = ImageLabel:Clone();
        v355.Size = UDim2.fromScale(0.62, 0.62);
        v355.ImageRectOffset = Vector2.new(u6.LOCK_RETICLE.x, u6.LOCK_RETICLE.y);
        v355.ImageColor3 = Color3_fromRGB_ret14;
        v355.Parent = SurfaceGui;
        u350.ring = v354;
        u350.ringImg = ImageLabel;
        u350.ringInner = v355;

        return v354;
    end;

    local function dropStormRing(p356: boolean) -- Line: 1913
        -- upvalues: u350 (copy), TweenService (ref), u22 (ref), Debris (ref)
        local ring = u350.ring;
        u350.ring = nil;
        u350.ringImg = nil;
        u350.ringInner = nil;

        if not ring then
            return;
        end;

        if p356 then
            local Quad = Enum.EasingStyle.Quad;
            TweenService:Create(ring, TweenInfo.new(math.max(0.02, 0.2 / u22), Quad, Enum.EasingDirection.Out), {
                Size = Vector3.new(11.56, 0.06, 11.56)
            }):Play();
        else
            local Quad = Enum.EasingStyle.Quad;
            TweenService:Create(ring, TweenInfo.new(math.max(0.02, 0.22 / u22), Quad, Enum.EasingDirection.Out), {
                Size = Vector3.new(0.2, 0.06, 0.2)
            }):Play();
        end;

        for _, descendant in ipairs(ring:GetDescendants()) do
            if descendant:IsA("ImageLabel") then
                local Quad = Enum.EasingStyle.Quad;
                TweenService:Create(descendant, TweenInfo.new(math.max(0.02, 0.2 / u22), Quad, Enum.EasingDirection.Out), {
                    ImageTransparency = 1
                }):Play();
            end;
        end;

        Debris:AddItem(ring, 0.3);
    end;

    local function setStormMark(p357: string?, p358: boolean) -- Line: 1930
        -- upvalues: u350 (copy), u57 (ref), dropStormRing (copy), ensureStormRing (copy), TweenService (ref), u22 (ref), spawnVfx (copy), u6 (ref), Color3_fromRGB_ret11 (copy), spawn3DShockwave (copy), spawnScreenFlash (copy)
        if p357 == u350.markKey and (p357 == nil or u350.ring and u350.ring.Parent) then
            return;
        end;

        local markKey = u350.markKey;
        u350.markKey = p357;
        local v359;

        if p357 then
            v359 = u57[p357];
        else
            v359 = nil;
        end;

        local v360;

        if v359 and v359.present then
            v360 = Vector3.new(v359.home.X, 6000.38, v359.home.Z);
        else
            v360 = nil;
        end;

        if not (p357 and v360) then
            dropStormRing(false);

            return;
        end;

        local v361;

        if markKey then
            v361 = u57[markKey];
        else
            v361 = nil;
        end;

        local v362;

        if v361 and v361.present then
            v362 = Vector3.new(v361.home.X, 6000.38, v361.home.Z);
        else
            v362 = nil;
        end;

        local v363;

        if u350.ring == nil then
            v363 = false;
        else
            v363 = u350.ring.Parent ~= nil;
        end;

        local v364 = ensureStormRing();

        if not v364 then
            return;
        end;

        if not (v363 and v362) then
            v364.CFrame = CFrame.new(v360);
            v364.Size = Vector3.new(0.2, 0.06, 0.2);
            local Back = Enum.EasingStyle.Back;
            TweenService:Create(v364, TweenInfo.new(math.max(0.02, 0.32 / u22), Back, Enum.EasingDirection.Out), {
                Size = Vector3.new(6.8, 0.06, 6.8)
            }):Play();

            if p358 then
                spawn3DShockwave(v360, Color3_fromRGB_ret11, 9, 0.42);
            end;

            return;
        end;

        v364.CFrame = CFrame.new(v362);
        v364.Size = Vector3.new(6.8, 0.06, 6.8);
        local Quart = Enum.EasingStyle.Quart;
        local v365 = {
            CFrame = CFrame.new(v360)
        };
        TweenService:Create(v364, TweenInfo.new(math.max(0.02, 0.22 / u22), Quart, Enum.EasingDirection.Out), v365):Play();
        spawnVfx(v360 + Vector3.new(0, 1.6, 0), u6.LOCK_RETICLE, 9, 3.5, 0.38, 140, Color3_fromRGB_ret11);
        spawn3DShockwave(v360, Color3_fromRGB_ret11, 10, 0.36);
        spawnScreenFlash(Color3.fromRGB(255, 150, 150), 0.8, 0.18);
    end;

    local function clearStorm() -- Line: 1958
        -- upvalues: dropStormRing (copy), u350 (copy)
        dropStormRing(false);

        if u350.motesAnchor then
            u350.motesAnchor:Destroy();
        end;

        u350.ownerKey = nil;
        u350.markKey = nil;
        u350.motes = nil;
        u350.motesAnchor = nil;
        u350.phase2 = false;
        u350.flareUntil = 0;
    end;

    local function attachStormMotes(p366: string) -- Line: 1966
        -- upvalues: u350 (copy), u57 (ref), u55 (ref), makePart (ref), u3 (ref), Color3_fromRGB_ret13 (copy), GuiService (ref)
        if u350.motesAnchor then
            u350.motesAnchor:Destroy();
        end;

        u350.motes = nil;
        u350.motesAnchor = nil;
        local v367 = u57[p366];
        local v368 = u55;

        if not (v367 and v368) then
            return;
        end;

        local v369 = makePart({
            Name = "StormMotes",
            Size = Vector3.new(7, 7, 4),
            Transparency = 1,
            CFrame = CFrame.new(v367.home + Vector3.new(0, 3.4, 0))
        }, v368);
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Texture = u3;
        ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
        ParticleEmitter.FlipbookStartRandom = true;
        ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret13, Color3.new(1, 1, 1));
        ParticleEmitter.LightEmission = 1;
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.22), NumberSequenceKeypoint.new(1, 0) });
        ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) });
        ParticleEmitter.Lifetime = NumberRange.new(1.2, 2);
        ParticleEmitter.Speed = NumberRange.new(1.2, 2.6);
        ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
        ParticleEmitter.RotSpeed = NumberRange.new(-180, 180);
        ParticleEmitter.Acceleration = Vector3.new(0, 0.8, 0);
        ParticleEmitter.Drag = 0.6;
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success then
            success = result == true;
        end;

        ParticleEmitter.Rate = success and 2 or 7;
        ParticleEmitter.Parent = v369;
        u350.motes = ParticleEmitter;
        u350.motesAnchor = v369;
    end;

    local function stormRest() -- Line: 1998
        -- upvalues: u350 (copy), GuiService (ref), u80 (ref), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret17 (copy), TweenService (ref), u22 (ref)
        if u350.motes then
            local motes = u350.motes;
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            motes.Rate = success and 3 or (u350.phase2 and 22 or 7);
        end;

        if u80 then
            local Sine = Enum.EasingStyle.Sine;
            local v370;

            if u350.phase2 then
                v370 = {
                    Brightness = 2.2,
                    Color = Color3_fromRGB_ret15
                };
            else
                v370 = {
                    Brightness = 2.4,
                    Color = Color3_fromRGB_ret17
                };
            end;

            TweenService:Create(u80, TweenInfo.new(math.max(0.02, 0.55 / u22), Sine, Enum.EasingDirection.Out), v370):Play();
        end;
    end;

    local function syncStorm(p371) -- Line: 2008
        -- upvalues: u350 (copy), dropStormRing (copy), attachStormMotes (copy), u57 (ref), setStormMark (copy), stormRest (copy)
        if p371 then
            p371 = p371.hazard;
        end;

        if not p371 then
            if u350.ownerKey then
                dropStormRing(false);

                if u350.motesAnchor then
                    u350.motesAnchor:Destroy();
                end;

                u350.ownerKey = nil;
                u350.markKey = nil;
                u350.motes = nil;
                u350.motesAnchor = nil;
                u350.phase2 = false;
                u350.flareUntil = 0;
            end;

            return;
        end;

        if u350.ownerKey ~= p371.ownerKey then
            u350.ownerKey = p371.ownerKey;
            attachStormMotes(p371.ownerKey);
        end;

        local v372;

        if p371.markKey then
            v372 = u57[p371.markKey];
        else
            v372 = nil;
        end;

        local v373;

        if v372 and v372.alive then
            v373 = p371.markKey;
        else
            v373 = nil;
        end;

        setStormMark(v373, false);

        if p371.phase2 and not u350.phase2 then
            u350.phase2 = true;
            stormRest();
        end;
    end;

    local function stepStorm(p374: number) -- Line: 2027
        -- upvalues: u350 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret11 (copy)
        local ringImg = u350.ringImg;
        local ringInner = u350.ringInner;

        if not (ringImg and ringInner) then
            return;
        end;

        local v375 = os.clock() < u350.flareUntil;
        ringImg.Rotation = (ringImg.Rotation + p374 * (v375 and 260 or 70)) % 360;
        ringInner.Rotation = (ringInner.Rotation - p374 * (v375 and 360 or 120)) % 360;
        local os_clock_ret = os.clock();
        local v376 = math.sin(os_clock_ret * (v375 and 18 or 5)) * 0.5 + 0.5;
        local v377;

        if v375 then
            v377 = Color3_fromRGB_ret12:Lerp(Color3.new(1, 1, 1), v376 * 0.5);
        else
            v377 = Color3.new(1, 1, 1):Lerp(Color3_fromRGB_ret11, v376 * 0.25);
        end;

        ringImg.ImageColor3 = v377;
    end;

    local function spawnStormLightning(u378: vector, p379: number) -- Line: 2038
        -- upvalues: u55 (ref), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret14 (copy), makePart (ref), TweenService (ref), u22 (ref), Debris (ref)
        local u380 = u55;

        if not u380 then
            return;
        end;

        for i = 1, p379 do
            task.delay((i - 1) * 0.045, function() -- Line: 2042
                -- upvalues: u380 (copy), u378 (copy), i (copy), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret14 (ref), makePart (ref), TweenService (ref), u22 (ref), Debris (ref)
                if not u380.Parent then
                    return;
                end;

                local v381 = math.random() * 3.141592653589793 * 2;
                local v382 = math.cos(v381) * 7;
                local v383 = 9 + math.random() * 4;
                local v384 = math.sin(v381) * 4;
                local v385 = u378 + Vector3.new(v382, v383, v384);
                local v386 = math.cos(v381) * 2.2;
                local v387 = math.sin(v381) * 1.4;
                local v388 = u378 + Vector3.new(v386, -2.2, v387);
                local v389;

                if i % 2 == 0 then
                    v389 = Color3_fromRGB_ret12;
                else
                    v389 = Color3_fromRGB_ret14;
                end;

                local v390 = v385;

                for i2 = 1, 4 do
                    local v391 = v385:Lerp(v388, i2 / 4);
                    local v392;

                    if i2 < 4 then
                        local v393 = math.random() * 2 - 1;
                        local v394 = math.random() * 2 - 1;
                        v392 = Vector3.new(v393, 0, v394) * 1.3;
                    else
                        v392 = Vector3.new(0, 0, 0);
                    end;

                    local v395 = v391 + v392;
                    local v396 = makePart({
                        Name = "StormBolt",
                        Transparency = 0.05,
                        Size = Vector3.new(0.14, 0.14, (v395 - v390).Magnitude),
                        CFrame = CFrame.lookAt((v390 + v395) / 2, v395),
                        Color = v389,
                        Material = Enum.Material.Neon
                    }, u380);
                    local Quad = Enum.EasingStyle.Quad;
                    TweenService:Create(v396, TweenInfo.new(math.max(0.02, 0.22 / u22), Quad, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                    Debris:AddItem(v396, 0.25);
                    v390 = v395;
                    local _ = i2;
                end;
            end);
            local _ = i;
        end;
    end;

    local function spawnTornado(u397: vector, u398: number) -- Line: 2071
        -- upvalues: u55 (ref), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret14 (copy), makePart (ref), Debris (ref), u22 (ref), RunService (ref)
        local u399 = u55;

        if not u399 then
            return;
        end;

        local u400 = {
            {
                d = 9.5,
                tr = 0.74,
                col = Color3_fromRGB_ret13
            },
            {
                d = 6.2,
                tr = 0.55,
                col = Color3_fromRGB_ret14
            },
            {
                d = 2.8,
                tr = 0.22,
                col = Color3.new(1, 1, 1)
            }
        };
        local u401 = {};

        for _, v in ipairs(u400) do
            local v402 = makePart({
                Name = "TornadoPillar",
                Shape = Enum.PartType.Cylinder,
                Size = Vector3.new(42, v.d * 0.55, v.d * 0.55),
                CFrame = CFrame.new(u397.X, 6053, u397.Z) * CFrame.Angles(0, 0, 1.5707963267948966),
                Color = v.col,
                Material = Enum.Material.Neon,
                Transparency = v.tr
            }, u399);
            table.insert(u401, {
                part = v402,
                d = v.d
            });
            Debris:AddItem(v402, u398 + 0.5);
        end;

        local u403 = {};

        for i = 1, 7 do
            local v404 = {
                Name = "WindRing",
                Transparency = 0.62,
                Shape = Enum.PartType.Cylinder,
                Size = Vector3.new(0.18, i % 3 * 1.6 + 10, i % 3 * 1.6 + 10),
                CFrame = CFrame.new(u397.X, 6001, u397.Z)
            };
            local v405;

            if i % 2 == 0 then
                v405 = Color3_fromRGB_ret14;
            else
                v405 = Color3_fromRGB_ret13;
            end;

            v404.Color = v405;
            v404.Material = Enum.Material.Neon;
            local v406 = makePart(v404, u399);
            table.insert(u403, {
                part = v406,
                phase = i / 7
            });
            Debris:AddItem(v406, u398 + 0.5);
            local _ = i;
        end;

        local u407 = {};

        for i = 1, 12 do
            local v408 = {
                Name = "StormDebris",
                Size = Vector3.new(0.45, 0.32, 0.4),
                CFrame = CFrame.new(u397)
            };
            local v409;

            if i % 3 == 0 then
                v409 = Color3.fromRGB(200, 214, 230);
            else
                v409 = Color3.fromRGB(78, 86, 120);
            end;

            v408.Color = v409;
            v408.Material = Enum.Material.Slate;
            local v410 = makePart(v408, u399);
            table.insert(u407, {
                part = v410,
                r = i % 4 * 1.1 + 3,
                a = i * 0.9,
                y = i % 6 * 0.6
            });
            Debris:AddItem(v410, u398 + 0.5);
            local _ = i;
        end;

        task.spawn(function() -- Line: 2121
            -- upvalues: u398 (copy), u22 (ref), u399 (copy), u401 (copy), u397 (copy), u400 (copy), u403 (copy), u407 (copy), RunService (ref)
            local os_clock_ret = os.clock();
            local math_max_ret = math.max(0.02, u398 / u22);

            while u399.Parent do
                local v411 = (os.clock() - os_clock_ret) / math_max_ret;

                if v411 >= 1 then
                    break;
                end;

                local math_clamp_ret = math.clamp(v411 / 0.16, 0, 1);
                local v412 = (1 - (1 - (1 - math_clamp_ret) ^ 3)) * 32 + 6021;
                local math_clamp_ret2 = math.clamp((v411 - 0.6) / 0.4, 0, 1);

                for i, v in ipairs(u401) do
                    local v413 = os.clock() * 30 + i;
                    local v414 = math.sin(v413) * 0.08 + 1;
                    local v415 = v.d * (math_clamp_ret * 0.45 + 0.55) * v414 * (1 - math_clamp_ret2 * 0.6);
                    v.part.Size = Vector3.new(42, v415, v415);
                    v.part.CFrame = CFrame.new(u397.X, v412, u397.Z) * CFrame.Angles(0, os.clock() * (i * 3 + 6) * (i % 2 == 0 and -1 or 1), 1.5707963267948966);
                    v.part.Transparency = u400[i].tr + (1 - u400[i].tr) * math_clamp_ret2;
                end;

                for _, v in ipairs(u403) do
                    local v416 = (v411 * 1.8 + v.phase) % 1;
                    local v417 = os.clock() * 7 + v.phase * 6;
                    local v418 = math.sin(v417) * 0.18;
                    v.part.CFrame = CFrame.new(u397.X, 6000.6 + v416 * 24, u397.Z) * CFrame.Angles(v418, 0, 1.5707963267948966);
                    v.part.Transparency = math.max(v416, math_clamp_ret2) * 0.45 + 0.55;
                end;

                for _, v in ipairs(u407) do
                    v.a = v.a + 0.16;
                    local v419 = v.y + 6000.6 + v411 * 16;
                    v.part.CFrame = CFrame.new(u397.X + math.cos(v.a) * v.r, v419, u397.Z + math.sin(v.a) * v.r * 0.7) * CFrame.Angles(v.a, v.a * 0.7, 0);
                    v.part.Transparency = math_clamp_ret2;
                end;

                RunService.Heartbeat:Wait();
            end;

            for _, v in ipairs(u401) do
                v.part:Destroy();
            end;

            for _, v in ipairs(u403) do
                v.part:Destroy();
            end;

            for _, v in ipairs(u407) do
                v.part:Destroy();
            end;
        end);
    end;

    local function playCycloneCrash(u420: table, p421: table?, p422: string) -- Line: 2162
        -- upvalues: u22 (ref), u80 (ref), Color3_fromRGB_ret16 (copy), TweenService (ref), spawnScreenFlash (copy), GuiService (ref), CFrame_lookAt_ret (ref), u73 (ref), u74 (ref), u75 (ref), u350 (copy), spawnGroundSigil (copy), u6 (ref), spawnVfx (copy), spawn3DProjectile (copy), GameAudio (ref), poseFighter (ref), Color3_fromRGB_ret12 (copy), spawnTornado (copy), spawn3DShockwave (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret13 (copy), spawnStormLightning (copy), spawnElementalBurst (copy), u77 (ref), u78 (ref), stormRest (copy)
        local v423 = not p421 and Vector3.new(-12.5, 6004, -5999.5) or p421.root.Position;
        local Vector3_new_ret = Vector3.new(v423.X, 6000.4, v423.Z);
        u420.attackUntil = os.clock() + math.max(0.02, 2.7 / u22);
        u420.bigMove = "ultimate";
        u420.moveAt = os.clock();

        if u80 then
            local Sine = Enum.EasingStyle.Sine;
            local v424 = {
                Brightness = 1.35,
                Color = Color3_fromRGB_ret16
            };
            TweenService:Create(u80, TweenInfo.new(math.max(0.02, 0.35 / u22), Sine, Enum.EasingDirection.Out), v424):Play();
        end;

        spawnScreenFlash(Color3.fromRGB(16, 14, 54), 0.6, 0.7);
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success then
            success = result == true;
        end;

        if not success then
            local Position = u420.root.Position;
            CFrame_lookAt_ret = CFrame.lookAt(Position + Vector3.new(-5.5, -1.4, 13.5), Position + Vector3.new(0, 3.2, 0));
            u73 = 40;
            u74 = os.clock() + math.max(0.02, 2.5 / u22);
            u75 = os.clock() + math.max(0.02, 1 / u22);
        end;

        if u350.motes then
            local motes = u350.motes;
            local success2, result2 = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success2 then
                success2 = result2 == true;
            end;

            motes.Rate = success2 and 4 or 45;
        end;

        spawnGroundSigil(u420.home, u6.STORM_SIGIL, 18, 1.7, -320);
        spawnVfx(u420.root.Position, u6.CYCLONE_BURST, 24, 3, 0.75, -480, Color3.fromRGB(196, 255, 242));
        task.delay(math.max(0.02, 0.18 / u22), function() -- Line: 2183
            -- upvalues: u420 (copy), spawnVfx (ref), u6 (ref)
            if u420.root.Parent then
                spawnVfx(u420.root.Position + Vector3.new(0, 1.2, 0), u6.CYCLONE_BURST, 18, 2.5, 0.55, 420);
            end;
        end);

        for i = 1, 6 do
            local u425 = i * 3.141592653589793 / 3;
            task.delay(math.max(0.02, i * 0.05 / u22), function() -- Line: 2188
                -- upvalues: u420 (copy), spawn3DProjectile (ref), u425 (copy)
                if u420.root.Parent then
                    local Position = u420.root.Position;
                    local v426 = math.cos(u425) * 11;
                    local v427 = math.sin(u425) * 5 + 2;
                    local v428 = math.sin(u425) * 6;
                    spawn3DProjectile(Position + Vector3.new(v426, v427, v428), u420.root.Position, "Air", false);
                end;
            end);
            local _ = i;
        end;

        GameAudio.PlayBattleElement(p422, false, true);
        poseFighter(u420, Vector3.new(0.5, 4.6, 0), Vector3.new(1.14, 1.14, 0), 0.6, Enum.EasingStyle.Sine).Completed:Wait();

        if not u420.root.Parent then
            return;
        end;

        local success2, result2 = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success2 then
            success2 = result2 == true;
        end;

        if not success2 then
            CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(-2, 6014.5, -5971.5), Vector3.new(-12.5, 6005, -5999.5));
            u73 = 52;
        end;

        u350.flareUntil = os.clock() + math.max(0.02, 1.1 / u22);

        if u350.ring then
            local Back = Enum.EasingStyle.Back;
            TweenService:Create(u350.ring, TweenInfo.new(math.max(0.02, 0.22 / u22), Back, Enum.EasingDirection.Out), {
                Size = Vector3.new(9.18, 0.06, 9.18)
            }):Play();
        end;

        if p421 then
            spawnVfx(p421.root.Position + Vector3.new(0, 1, 0), u6.LOCK_RETICLE, 13, 6, 0.5, 200, Color3_fromRGB_ret12);
        end;

        task.wait((math.max(0.015, 0.45 / u22)));

        if not u420.root.Parent then
            return;
        end;

        spawnTornado(Vector3_new_ret, 1.05);
        task.wait((math.max(0.015, 0.16 / u22)));

        for i, v in ipairs({ 12, 22, 34 }) do
            task.delay(math.max(0.02, (i - 1) * 0.08 / u22), function() -- Line: 2217
                -- upvalues: spawn3DShockwave (ref), i (copy), Vector3_new_ret (copy), Color3_fromRGB_ret14 (ref), Color3_fromRGB_ret13 (ref), v (copy)
                local v429;

                if i == 2 then
                    v429 = Color3_fromRGB_ret14;
                else
                    v429 = Color3_fromRGB_ret13;
                end;

                spawn3DShockwave(i ~= 1 and Vector3.new(-12.5, 6004, -5999.5) or Vector3_new_ret, v429, v, 0.6);
            end);
        end;

        spawnStormLightning(v423, 7);
        spawnVfx(v423 + Vector3.new(0, 2, 0), u6.CYCLONE_BURST, 6, 23, 0.62, 560);
        spawnVfx(v423 + Vector3.new(0, 2.6, 0), u6.BOSS_XSTRIKE, 7, 20, 0.52, 20, Color3.fromRGB(178, 255, 240));
        spawnElementalBurst(v423, "Air", 3);
        spawnScreenFlash(Color3.fromRGB(206, 255, 246), 0.32, 0.36);
        local success3, result3 = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success3 then
            success3 = result3 == true;
        end;

        if not success3 then
            u77 = math.max(u77, 1.7);
            local v430 = os.clock() + 0.52;
            u78 = math.max(u78, v430);
        end;

        u350.flareUntil = 0;
        task.wait((math.max(0.015, 0.42 / u22)));

        if u420.root.Parent then
            poseFighter(u420, Vector3.new(0, 0, 0), Vector3.new(1, 1, 0), 0.4, Enum.EasingStyle.Cubic);
        end;

        stormRest();
        task.wait((math.max(0.015, 0.2 / u22)));
    end;

    local function setBarWithChip(u431: table, u432: boolean, u433: number, p434: boolean) -- Line: 2237
        -- upvalues: GuiService (ref), u22 (ref), TweenService (ref)
        local v435;

        if u432 then
            v435 = u431.hpFill;
        else
            v435 = u431.toughFill;
        end;

        local u436;

        if u432 then
            u436 = u431.hpChip;
        else
            u436 = u431.toughChip;
        end;

        local Scale = v435.Size.X.Scale;
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if p434 or success and result == true then
            v435.Size = UDim2.fromScale(u433, 1);
            u436.Size = UDim2.fromScale(u433, 1);

            return;
        end;

        if u433 >= Scale - 0.002 then
            if Scale + 0.002 >= u433 then
                v435.Size = UDim2.fromScale(u433, 1);

                return;
            end;

            TweenService:Create(v435, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(u433, 1)
            }):Play();
            TweenService:Create(u436, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(u433, 1)
            }):Play();

            return;
        end;

        v435.Size = UDim2.fromScale(u433, 1);

        if u436.Size.X.Scale < Scale then
            u436.Size = UDim2.fromScale(Scale, 1);
        end;

        local u437;

        if u432 then
            u431.hpChipToken = u431.hpChipToken + 1;
            u437 = u431.hpChipToken;
        else
            u431.toughChipToken = u431.toughChipToken + 1;
            u437 = u431.toughChipToken;
        end;

        task.delay(math.max(0.02, 0.14 / u22), function() -- Line: 2260
            -- upvalues: u436 (copy), u432 (copy), u431 (copy), u437 (ref), TweenService (ref), u22 (ref), u433 (copy)
            if not u436.Parent then
                return;
            end;

            local v438;

            if u432 then
                v438 = u431.hpChipToken;
            else
                v438 = u431.toughChipToken;
            end;

            if v438 ~= u437 then
                return;
            end;

            TweenService:Create(u436, TweenInfo.new(math.max(0.02, 0.38 / u22), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(u433, 1)
            }):Play();
        end);
    end;

    local function updateFighterVisuals(p439) -- Line: 2364
        -- upvalues: u57 (ref), PolluxRig (ref), PetSprites (ref), AssetImages (ref), u2 (ref), fighterBaseTint (ref), u67 (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret5 (ref), setBarWithChip (copy), TweenService (ref), paintStatuses (ref), EnemyBestiary (ref), Color3_fromRGB_ret10 (ref), GuiService (ref), PetUiKit (ref), u20 (ref), UI_SHEET (ref), FONT (ref)
        if not p439 then
            return;
        end;

        local v440 = {};
        local v441 = {};

        for _, v in ipairs(p439.allies or {}) do
            table.insert(v440, v);
        end;

        for _, v in ipairs(p439.enemies or {}) do
            table.insert(v440, v);
        end;

        for _, v in ipairs(v440) do
            local v442 = u57[v.key];

            if v442 then
                local v443 = v442.present and v442.petId == v.petId;
                v441[v.key] = true;
                v442.present = true;
                v442.spriteGui.Enabled = true;
                v442.pedestalCap.Transparency = 0;
                v442.petId = v.petId;

                if v442.petId == 17112 and not v442.dragon then
                    v442.dragon = PolluxRig.new(v442.spriteImg, 1);
                elseif v442.petId ~= 17112 and v442.dragon then
                    v442.dragon:Destroy();
                    v442.dragon = nil;
                    v442.channelLift = nil;
                end;

                v442.element = v.element;
                local v444 = tonumber(v.maxHp) or 1;
                v442.maxHp = math.max(1, v444);
                local v445 = tonumber(v.maxToughness) or 1;
                v442.maxToughness = math.max(1, v445);
                local v446 = PetSprites[v.petId] and PetSprites[v.petId].big;
                local spriteImg = v442.spriteImg;
                local v447;

                if v446 then
                    v447 = AssetImages.Get(v446.sheet);
                else
                    v447 = u2;
                end;

                spriteImg.Image = v447;
                v442.bigScale = v446 and (v446.scale or 1.35) or 1;
                v442.spriteGui.StudsOffset = v442.dragon and Vector3.new(0, 0, 0) or Vector3.new(0, (v442.bigScale - 1) * 7.2 / 2, 0);
                v442.alive = v.alive;
                v442.nameText.Text = v.name;
                v442.spriteImg.ImageColor3 = fighterBaseTint(v.petId, v.alive, os.clock());
                local v448;

                if u67 == v.key then
                    v448 = v.alive;
                else
                    v448 = false;
                end;

                local v449 = v.alive and v.enhancedState == "complete_combustion";
                local pedestalRing = v442.pedestalRing;
                local v450;

                if v449 then
                    v450 = Color3_fromRGB_ret9;
                elseif v448 then
                    v450 = Color3_fromRGB_ret5;
                elseif v.side == "ally" then
                    v450 = Color3.fromRGB(72, 168, 206);
                else
                    v450 = Color3.fromRGB(218, 86, 72);
                end;

                pedestalRing.Color = v450;
                v442.pedestalRing.Transparency = v.alive and (v448 and 0.05 or (v449 and 0.16 or 0.45)) or 0.88;
                local v451 = v.hp / math.max(1, v.maxHp);
                setBarWithChip(v442, true, math.clamp(v451, 0, 1), not v443);
                local v452 = v.shield / math.max(1, v.maxHp);
                local math_clamp_ret = math.clamp(v452, 0, 1);
                TweenService:Create(v442.shieldFill, TweenInfo.new(0.18), {
                    Size = UDim2.fromScale(math_clamp_ret, 1)
                }):Play();
                v442.hpText.Text = not v.alive and "KO" or tostring(v.hp) .. (v.shield <= 0 and "" or " +" .. tostring(v.shield));
                v442.shieldBubble.Transparency = v.alive and v.shield > 0 and 0.62 or 1;
                local v453 = v;
                local v454 = false;

                for _, v2 in ipairs(v.statuses or {}) do
                    if v2.kind == "Freeze" then
                        v454 = true;
                    end;
                end;

                v442.iceBlock.Transparency = v453.alive and v454 and 0.42 or 1;

                if v453.side == "enemy" then
                    paintStatuses(v442.statusRow, v453);
                end;

                local v455;

                if v453.champion then
                    v455 = EnemyBestiary.TRAIT_INFO[v453.champion];
                else
                    v455 = nil;
                end;

                v442.crown.Visible = v453.alive and v455 ~= nil;

                if v449 then
                    v442.aura.Color = ColorSequence.new(Color3_fromRGB_ret9, Color3_fromRGB_ret10);
                    local aura = v442.aura;
                    local success, result = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success then
                        success = result == true;
                    end;

                    aura.Rate = success and 0 or 8;
                elseif v453.alive and v455 then
                    v442.aura.Color = ColorSequence.new(Color3.fromRGB(255, 214, 110), Color3.fromRGB(255, 246, 200));
                    local aura = v442.aura;
                    local success, result = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success then
                        success = result == true;
                    end;

                    aura.Rate = success and 0 or 5;
                else
                    v442.aura.Rate = 0;
                end;

                local v456 = v453.alive and v453.guarded == true;
                v442.guardShell.Size = Vector3.new(9.6, 9.6, 9.6) * v442.bigScale;
                v442.guardShell.Position = v442.home + Vector3.new(0, (v442.bigScale - 1) * 7.2 / 2, 0);
                v442.guardShell.Transparency = v456 and 0.55 or 1;

                if v453.alive then
                    if v455 then
                        v442.traitLabel.Visible = true;
                        v442.traitLabel.Text = "Champion: " .. v455.name;
                        v442.traitLabel.TextColor3 = Color3.fromRGB(255, 206, 98);
                    elseif v456 then
                        v442.traitLabel.Visible = true;
                        v442.traitLabel.Text = "Royal Guard: half damage";
                        v442.traitLabel.TextColor3 = Color3.fromRGB(255, 196, 92);
                    elseif v453.exposed then
                        v442.traitLabel.Visible = true;
                        v442.traitLabel.Text = "Exposed: takes 25% more";
                        v442.traitLabel.TextColor3 = Color3.fromRGB(255, 132, 120);
                    else
                        v442.traitLabel.Visible = false;
                    end;
                else
                    v442.traitLabel.Visible = false;
                end;

                if v453.side == "enemy" then
                    local v457 = v453.toughness / math.max(1, v453.maxToughness);
                    setBarWithChip(v442, false, math.clamp(v457, 0, 1), not v443);
                    local toughFill = v442.toughFill;
                    local v458;

                    if v453.broken then
                        v458 = Color3_fromRGB_ret10;
                    else
                        v458 = Color3.fromRGB(238, 244, 248);
                    end;

                    toughFill.BackgroundColor3 = v458;
                    v442.intentLabel.Visible = v453.alive and v453.intentLabel ~= "";
                    v442.intentLabel.Text = "Next: " .. v453.intentLabel;

                    for _, child in ipairs(v442.weakRow:GetChildren()) do
                        if child:IsA("ImageLabel") or child:IsA("Frame") then
                            child:Destroy();
                        end;
                    end;

                    for _, v2 in ipairs(v453.weaknesses or {}) do
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Size = UDim2.fromOffset(15, 15);
                        ImageLabel.BackgroundTransparency = 1;

                        if PetUiKit.ApplyIcon(ImageLabel, v2) then
                            ImageLabel.Parent = v442.weakRow;
                        else
                            ImageLabel:Destroy();
                            local v459 = u20[v2];

                            if v459 then
                                local ImageLabel2 = Instance.new("ImageLabel");
                                ImageLabel2.Size = UDim2.fromOffset(14, 14);
                                ImageLabel2.BackgroundTransparency = 1;
                                ImageLabel2.Image = UI_SHEET;
                                ImageLabel2.ImageRectOffset = Vector2.new(v459.x, v459.y);
                                ImageLabel2.ImageRectSize = Vector2.new(v459.w, v459.h);
                                ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
                                ImageLabel2.Parent = v442.weakRow;
                            end;
                        end;
                    end;

                    for _, v2 in ipairs(v453.implantedWeaknesses or {}) do
                        if typeof(v2.element) == "string" and (v2.turns or 0) > 0 then
                            local Frame = Instance.new("Frame");
                            Frame.Name = "Implant_" .. tostring(v2.element);
                            Frame.Size = UDim2.fromOffset(16, 16);
                            Frame.BackgroundColor3 = Color3.fromRGB(10, 36, 34);
                            Frame.BorderSizePixel = 0;
                            local UIStroke = Instance.new("UIStroke");
                            UIStroke.Color = Color3_fromRGB_ret9;
                            UIStroke.Thickness = 1;
                            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                            UIStroke.Parent = Frame;
                            local ImageLabel = Instance.new("ImageLabel");
                            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                            ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
                            ImageLabel.Size = UDim2.fromOffset(14, 14);
                            ImageLabel.BackgroundTransparency = 1;
                            local v460 = not PetUiKit.ApplyIcon(ImageLabel, v2.element) and u20[v2.element];

                            if v460 then
                                ImageLabel.Image = UI_SHEET;
                                ImageLabel.ImageRectOffset = Vector2.new(v460.x, v460.y);
                                ImageLabel.ImageRectSize = Vector2.new(v460.w, v460.h);
                                ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
                            end;

                            ImageLabel.Parent = Frame;
                            local TextLabel = Instance.new("TextLabel");
                            TextLabel.Name = "Turns";
                            TextLabel.BackgroundTransparency = 1;
                            TextLabel.AnchorPoint = Vector2.new(1, 1);
                            TextLabel.Position = UDim2.new(1, 2, 1, 2);
                            TextLabel.Size = UDim2.fromOffset(9, 9);
                            TextLabel.FontFace = FONT;
                            TextLabel.TextSize = 9;
                            TextLabel.TextColor3 = Color3.new(1, 1, 1);
                            TextLabel.TextStrokeColor3 = Color3.fromRGB(9, 31, 42);
                            TextLabel.TextStrokeTransparency = 0;
                            TextLabel.Text = tostring(v2.turns);
                            TextLabel.ZIndex = 3;
                            TextLabel.Parent = Frame;
                            Frame.Parent = v442.weakRow;
                        end;
                    end;
                end;
            end;
        end;

        for i, v in pairs(u57) do
            if not v441[i] then
                v.present = false;
                v.alive = false;
                v.spriteGui.Enabled = false;
                v.overheadGui.Visible = false;
                v.reticleGui.Enabled = false;
                v.pedestalRing.Transparency = 1;
                v.pedestalCap.Transparency = 1;
                v.shieldBubble.Transparency = 1;
                v.iceBlock.Transparency = 1;
                v.guardShell.Transparency = 1;
                v.crown.Visible = false;
                v.aura.Rate = 0;
            end;
        end;
    end;

    local function slotOfKey(p461: string?) -- Line: 2549
        if p461 then
            return tonumber(string.match(p461, "_(%d+)$"));
        end;

        return nil;
    end;

    local function updateTargetRings() -- Line: 2554
        -- upvalues: u64 (ref), u57 (ref), u63 (ref), u65 (ref), u66 (ref), u58 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret8 (ref)
        local v462 = u64;
        local v463;

        if v462 then
            v463 = tonumber(string.match(v462, "_(%d+)$"));
        else
            v463 = nil;
        end;

        local v464;

        if u64 then
            v464 = u57[u64];
        else
            v464 = nil;
        end;

        for i, v in pairs(u57) do
            local v465 = false;
            local v466 = false;

            if v.present and (v.alive and (u63 and u63.status == "active")) then
                if u65 then
                    if v464 == nil then
                        v465 = false;
                    else
                        v465 = v464.side == v.side;
                    end;
                elseif u64 == i then
                    v465 = true;
                elseif u66 and (v464 and (v464.side == "enemy" and (v.side == "enemy" and v463))) then
                    local v467;

                    if i then
                        v467 = tonumber(string.match(i, "_(%d+)$"));
                    else
                        v467 = nil;
                    end;

                    if v467 and math.abs(v467 - v463) == 1 then
                        v465 = true;
                        v466 = true;
                    end;
                end;
            end;

            local v468 = v465 and not u58;

            if v468 then
                v468 = not (u63 and u63.polluxBreath);
            end;

            v.reticleGui.Enabled = v468;
            local v469 = v;

            for _, v2 in ipairs(v.reticleCorners) do
                local v470;

                if v466 then
                    v470 = Color3_fromRGB_ret7;
                elseif v469.side == "enemy" then
                    v470 = Color3_fromRGB_ret6;
                else
                    v470 = Color3_fromRGB_ret8;
                end;

                v2.ImageColor3 = v470;
                v2.ImageTransparency = v466 and 0.25 or 0;
            end;
        end;
    end;

    local function playDragon(p471: table, p472: string, p473: table?) -- Line: 2594
        -- upvalues: u55 (ref), u57 (ref), PolluxCinematic (ref), u22 (ref), GuiService (ref), u58 (ref), u74 (ref), u75 (ref), updateTargetRings (copy)
        local dragon = p471.dragon;
        local v474 = u55;

        if not (dragon and v474) then
            return;
        end;

        local v475 = {};

        for _, v in u57 do
            if v.present and (v.alive and (v.side ~= p471.side and (p472 ~= "basic" or p473 == v))) then
                table.insert(v475, v.root.Position);
            end;
        end;

        if #v475 == 0 then
            return;
        end;

        local start = PolluxCinematic.start;
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success then
            success = result == true;
        end;

        local v476 = start(dragon, v474, p472, v475, u22, success);
        u58 = v476;
        u74 = 0;
        u75 = v476.started + v476.duration;
        updateTargetRings();
        PolluxCinematic.waitUntil(v476, v476.impact);
    end;

    local function stepRender(p477: number) -- Line: 2612
        -- upvalues: u62 (ref), GuiService (ref), stepStorm (copy), u57 (ref), PetSprites (ref), u10 (ref), u22 (ref), u63 (ref), u58 (ref), fighterBaseTint (ref), ItemTint (ref), u76 (ref), u74 (ref), CFrame_lookAt_ret (ref), u73 (ref), computeDefaultCamera (copy), u72 (ref), u71 (ref), u69 (ref), u70 (ref), u78 (ref), u77 (ref), PolluxCinematic (ref), u79 (ref), PetBattleConfig (ref), u75 (ref), u67 (ref), u64 (ref), u95 (ref)
        if not u62 then
            return;
        end;

        local os_clock_ret = os.clock();
        local success, result = pcall(function() -- Line: 360
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled == true;
        end);

        if success then
            success = result == true;
        end;

        stepStorm(p477);

        for _, v in pairs(u57) do
            if v.present then
                local v478 = PetSprites[v.petId];
                local v479;

                if v478 == nil then
                    v479 = false;
                else
                    v479 = v478.flying;
                end;

                local v480;

                if v478 == nil then
                    v480 = false;
                else
                    v480 = v478.chew;
                end;

                local v481 = os_clock_ret < v.attackUntil;
                local math_floor_ret = math.floor(os_clock_ret * (v481 and 17 or 9) + v.phase);
                local v482 = 0;

                if v479 then
                    v482 = u10[math_floor_ret % #u10 + 1];
                elseif v480 then
                    if v481 then
                        v482 = math_floor_ret % 2 + 4;
                    else
                        v482 = math.floor(os_clock_ret * 2.5 + v.phase) % 3 == 0 and 4 or 0;
                    end;
                end;

                local v483;

                if v478 then
                    v483 = v478.big;
                else
                    v483 = v478;
                end;

                if v483 then
                    local v484 = v483.cellSize or 64;
                    local idle = v483.idle;
                    local math_floor_ret2 = math.floor(os_clock_ret * (v483.idleFps or 9) + v.phase);
                    local v485 = (os_clock_ret - v.moveAt) * u22;

                    if v.overrideStrip then
                        idle = v.overrideStrip;

                        if v.overrideFrame == nil then
                            math_floor_ret2 = math.floor((os_clock_ret - (v.overrideAt or os_clock_ret)) * (v.overrideFps or 12) * u22);
                        else
                            math_floor_ret2 = v.overrideFrame;
                        end;
                    elseif v481 and v.bigMove == "skill" then
                        idle = v483.skill;

                        if v485 < 0.22 then
                            math_floor_ret2 = 0;
                        elseif v485 < 0.5 then
                            math_floor_ret2 = 1;
                        else
                            math_floor_ret2 = 2;
                        end;
                    elseif v481 and (v.bigMove == "ultimate" and v483.ultimate) then
                        if v.petId == 17000 and v483.jump then
                            if v485 < 0.44 then
                                idle = v483.attack;
                                math_floor_ret2 = 0;
                            elseif v485 < 0.8 then
                                idle = v483.jump;
                                math_floor_ret2 = 1;
                            elseif v485 < 1.3 or not v483.bow then
                                idle = v483.ultimate;
                                math_floor_ret2 = math.floor(v485 * 6);
                            else
                                idle = v483.bow;
                                math_floor_ret2 = math.floor(v485 * 9);
                            end;
                        elseif v483.ultimate.frames <= 2 then
                            idle = v483.ultimate;
                            math_floor_ret2 = math.floor(v485 * 6);
                        else
                            idle = v483.ultimate;

                            if v485 < 0.36 then
                                math_floor_ret2 = 0;
                            elseif v485 < 1.15 then
                                math_floor_ret2 = 1;
                            else
                                math_floor_ret2 = 2;
                            end;
                        end;
                    elseif v481 then
                        idle = v483.attack;

                        if v485 < 0.14 then
                            math_floor_ret2 = 0;
                        elseif v485 < 0.44 then
                            math_floor_ret2 = 1;
                        else
                            math_floor_ret2 = 2;
                        end;
                    end;

                    local v486 = idle.x + math_floor_ret2 % idle.frames * v484;

                    if v.side == "enemy" then
                        v.spriteImg.ImageRectOffset = Vector2.new(v486 + v484, idle.y);
                        v.spriteImg.ImageRectSize = Vector2.new(-v484, v484);
                    else
                        v.spriteImg.ImageRectOffset = Vector2.new(v486, idle.y);
                        v.spriteImg.ImageRectSize = Vector2.new(v484, v484);
                    end;
                elseif v478 then
                    local v487 = v478.x + v482 * 32;

                    if v.side == "enemy" then
                        v.spriteImg.ImageRectOffset = Vector2.new(v487 + 32, v478.y);
                        v.spriteImg.ImageRectSize = Vector2.new(-32, 32);
                    else
                        v.spriteImg.ImageRectOffset = Vector2.new(v487, v478.y);
                        v.spriteImg.ImageRectSize = Vector2.new(32, 32);
                    end;
                end;

                local v488;

                if v.alive then
                    if v479 then
                        if v.dragon then
                            v488 = (success and 0 or math.sin(os_clock_ret * 2.46 + v.phase) * 0.33) + 2;
                        else
                            v488 = math.sin(os_clock_ret * 4.2 + v.phase) * 0.65 + 1.6;
                        end;
                    else
                        local math_sin_ret = math.sin(os_clock_ret * 3 + v.phase);
                        v488 = math.abs(math_sin_ret) * 0.25;
                    end;
                else
                    v488 = -1.2;
                end;

                if v.holdUntil <= os_clock_ret or v.dragon then
                    local Value = v.recoil.Value;
                    local Value2 = v.pose.Value;
                    local v489 = v.home + Vector3.new(Value.X, v488 + Value.Y, 0) + v.offset.Value;

                    if v.dragon and not success then
                        local v490 = u63 and u63.polluxBreath;

                        if v490 then
                            v490 = v490.actor == v.key;
                        end;

                        if u58 and u58.body == v.dragon then
                            v490 = u58.kind == "skill" and true or u58.kind == "surge";
                        end;

                        local v491 = v.channelLift or 0;
                        local v492 = v491 + ((v490 and 1 or 0) - v491) * (1 - math.exp(p477 * -6));
                        v.channelLift = v492;
                        v489 = v489 + Vector3.new(-0.63, 1.31, -0.74) * v492;
                    end;

                    v.root.Position = v489;
                    v.shieldBubble.Position = v489;
                    v.iceBlock.Position = v489;
                    v.spriteGui.Size = UDim2.fromScale(7.2 * Value2.X * v.bigScale, 7.2 * Value2.Y * v.bigScale);
                    v.spriteImg.Rotation = Value2.Z + Value.Z;
                end;

                local v493 = os_clock_ret - v.hitAt;
                local v494 = 1 - math.clamp(v493 / 0.14, 0, 1);
                local v495 = fighterBaseTint(v.petId, v.alive, os_clock_ret);
                v.spriteImg.ImageColor3 = v495:Lerp(ItemTint.WHITE, v494);
                v.spriteGui.Brightness = v494 * v494 * 3.4 + 1;
                local v496 = v.bigScale * 7.2 * 0.72 * ((success and 0 or math.sin(os_clock_ret * 6) * 0.04) + 1);
                v.reticleGui.Size = UDim2.fromScale(v496, v496);
                v.reticleGui.StudsOffset = v.spriteGui.StudsOffset;
                v.spriteImg.ImageTransparency = math.max(v.alive and 0 or 0.8, v.fade * 0.55);
                local dragon = v.dragon;

                if dragon then
                    dragon.opacity = u58 and u58.body == dragon and 1 or 1 - v.spriteImg.ImageTransparency;
                    v.spriteImg.ImageTransparency = 1;
                    local Scale = v.spriteGui.Size.Y.Scale;
                    v.spriteGui.Size = UDim2.fromScale(Scale * 1.5, Scale);

                    if not (u58 and (not u58.finished and u58.body == dragon)) then
                        local v497 = u63 and u63.polluxBreath;
                        local v498 = v.alive and (v493 < 0.42 and "hurt" or (u76 and "victory" or (v497 and v497.actor == v.key and "channel" or "idle"))) or "ko";
                        local v499;

                        if u76 then
                            v499 = os_clock_ret * 0.62 % 1;
                        elseif v498 == "channel" then
                            v499 = os_clock_ret * 0.78 % 1;
                        else
                            v499 = math.clamp(v493 / 0.42, 0, 1);
                        end;

                        dragon:Step(os_clock_ret, v.side == "ally" and 1 or -1, v498, v499, success);
                    end;
                end;
            end;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            if u74 <= os_clock_ret then
                local v500, v501 = computeDefaultCamera();
                CFrame_lookAt_ret = v500;
                u73 = v501;
                local ally_3 = u57.ally_3;

                if ally_3 and (ally_3.present and ally_3.alive) then
                    local v502 = (0.77 - workspace_CurrentCamera.ViewportSize.X / math.max(1, workspace_CurrentCamera.ViewportSize.Y)) / 0.26;
                    local math_clamp_ret = math.clamp(v502, 0, 1);

                    if math_clamp_ret > 0 then
                        CFrame_lookAt_ret = CFrame_lookAt_ret * CFrame.new(math_clamp_ret * -3.3, 0, math_clamp_ret * 9);
                    end;
                end;
            end;

            local v503 = u72 > 0;
            local v504 = not v503 and 1 or math.clamp((os_clock_ret - u71) / u72, 0, 1);
            local v505 = 1 - (1 - v504) ^ 3;
            local v506;

            if success then
                v506 = 1;
            else
                local v507 = -(os_clock_ret < u74 and 8.2 or 5.1) * math.min(p477, 0.1);
                v506 = 1 - math.exp(v507);
            end;

            local v508;

            if v503 then
                v508 = u70:Lerp(CFrame_lookAt_ret, v505);
            else
                v508 = u69:Lerp(CFrame_lookAt_ret, v506);
            end;

            u69 = v508;

            if v504 >= 1 then
                u72 = 0;
            end;

            local v509;

            if success then
                v509 = Vector3.new(0, 0, 0);
            else
                local v510 = math.sin(os_clock_ret * 0.8) * 0.25;
                local v511 = math.cos(os_clock_ret * 0.6) * 0.15;
                v509 = Vector3.new(v510, v511, 0);
            end;

            local v512 = Vector3.new(0, 0, 0);

            if os_clock_ret < u78 and not success then
                local math_clamp_ret = math.clamp((u78 - os_clock_ret) / 0.35, 0, 1);
                local v513 = math.noise(os_clock_ret * 39, 11) * u77 * math_clamp_ret;
                local v514 = math.noise(os_clock_ret * 47, 24) * u77 * math_clamp_ret;
                v512 = Vector3.new(v513, v514, 0);
            else
                u77 = 0;
            end;

            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            local ViewportSize = workspace_CurrentCamera.ViewportSize;
            local v515 = ViewportSize.X / math.max(ViewportSize.Y, 1);
            local math_clamp_ret = math.clamp((1.56 - v515) / 1.08, 0, 1);
            local v516 = math.clamp((0.95 - v515) / 0.43, 0, 1) * 28;
            local v517 = u73 + math_clamp_ret * 14;

            if v503 then
                workspace_CurrentCamera.FieldOfView = v517 + (1 - v505) * 7;
            else
                workspace_CurrentCamera.FieldOfView = workspace_CurrentCamera.FieldOfView + (v517 - workspace_CurrentCamera.FieldOfView) * v506;
            end;

            workspace_CurrentCamera.CFrame = u69 * CFrame.new(v509 + v512 + Vector3.new(0, 0, math_clamp_ret * 24 + v516));
            local v518 = u58;

            if v518 and not v518.finished then
                for _, v in u57 do
                    if v.present and v.dragon == v518.body then
                        PolluxCinematic.render(v518, os_clock_ret, workspace_CurrentCamera, v.root, v.spriteGui, v.side == "ally" and 1 or -1);
                        v.shieldBubble.Position = v.root.Position;
                        v.iceBlock.Position = v.root.Position;
                        break;
                    end;
                end;
            end;

            if u79 then
                u79.Update(workspace_CurrentCamera, os_clock_ret, success);
            end;

            local v519 = ViewportSize.X < 640;
            local v520 = GuiService:GetGuiInset().Y + (v519 and 168 or 162);
            local v521 = {};

            for i = 1, PetBattleConfig.MAX_ENEMY_SLOTS do
                local v522 = u57["enemy_" .. tostring(i)];
                local v523;

                if v522 then
                    if v522.present and (v522.alive and os_clock_ret >= u75) then
                        local v524, v525 = workspace_CurrentCamera:WorldToViewportPoint(v522.root.Position + Vector3.new(0, 2.9, 0) + Vector3.new(0, (v522.bigScale - 1) * 1.4, 0));

                        if v525 then
                            local v526 = {
                                rig = v522,
                                x = v524.X,
                                y = math.max(v524.Y, v520)
                            };
                            table.insert(v521, v526);
                            v523 = i;
                        else
                            v522.overheadGui.Visible = false;
                            v523 = i;
                        end;
                    else
                        v522.overheadGui.Visible = false;
                        v523 = i;
                    end;
                else
                    v523 = i;
                end;
            end;

            local v527 = #v521;
            local v528;

            if v527 >= 4 then
                local v529 = math.floor((ViewportSize.X - 24) / v527) - 8;
                v528 = math.clamp(v529, 72, 118);
            elseif v527 == 3 then
                v528 = not v519 and 128 or math.clamp(ViewportSize.X * 0.23, 74, 112);
            else
                v528 = not v519 and 142 or math.clamp(ViewportSize.X * 0.25, 76, 128);
            end;

            local v530 = v528 * 0.5 + 6;
            table.sort(v521, function(p531, p532) -- Line: 2844
                return p531.x < p532.x;
            end);

            for _, v in ipairs(v521) do
                local x = v.x;
                local math_max_ret = math.max(v530, ViewportSize.X - v530);
                v.x = math.clamp(x, v530, math_max_ret);
            end;

            local v533 = v528 + 6;

            for i = 1, 2 do
                local _ = i;

                for i2 = 2, #v521 do
                    local v534 = v521[i2 - 1];
                    local v535 = v521[i2];
                    local v536;

                    if v535.x - v534.x < v533 then
                        local v537 = (v533 - (v535.x - v534.x)) * 0.5;
                        v534.x = math.max(v530, v534.x - v537);
                        local math_max_ret = math.max(v530, ViewportSize.X - v530);
                        v535.x = math.min(math_max_ret, v535.x + v537);
                        v536 = i2;
                    else
                        v536 = i2;
                    end;
                end;
            end;

            for _, v in ipairs(v521) do
                local overheadGui = v.rig.overheadGui;
                overheadGui.Visible = true;
                overheadGui.Size = UDim2.fromOffset(v528, 86);
                overheadGui.Position = UDim2.fromOffset(math.round(v.x), (math.round(v.y)));
            end;

            local u538;

            if u67 then
                u538 = u57[u67];
            else
                u538 = nil;
            end;

            local u539;

            if u64 then
                u539 = u57[u64];
            else
                u539 = nil;
            end;

            local v540 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
            local math_tan_ret = math.tan(v540);

            local function covers(p541: table) -- Line: 2872
                -- upvalues: u538 (copy), workspace_CurrentCamera (copy), math_tan_ret (copy), ViewportSize (copy), u539 (copy)
                if not (u538 and (p541 ~= u538 and u538.alive)) then
                    return false;
                end;

                if p541.petId == 17116 and p541.overrideStrip then
                    return false;
                end;

                local v542, v543 = workspace_CurrentCamera:WorldToViewportPoint(p541.root.Position);

                if not v543 then
                    return false;
                end;

                local v544 = p541.bigScale * 7.2 * 0.42 / (v542.Z * math_tan_ret) * ViewportSize.Y * 0.5;
                local v545;

                if u539 and (u539 ~= p541 and u539.alive) then
                    v545 = u539.root.Position;
                else
                    v545 = u538.root.Position;
                end;

                for i = 0, 3 do
                    local v546, v547 = workspace_CurrentCamera:WorldToViewportPoint(u538.root.Position:Lerp(v545, i / 3));

                    if v547 and (v542.Z < v546.Z and (math.abs(v542.X - v546.X) < v544 and math.abs(v542.Y - v546.Y) < v544 * 1.3)) then
                        return true;
                    end;

                    local _ = i;
                end;

                return false;
            end;

            for _, v in pairs(u57) do
                local v548 = v.alive and (u63 and (u63.status == "active" and covers(v))) and 1 or 0;
                v.fade = v.fade + (v548 - v.fade) * (success and 1 or math.min(1, p477 * 8));
            end;

            local v549 = u95;

            if v549 then
                local v550;

                if u538 == nil then
                    v550 = false;
                else
                    v550 = u538.alive;

                    if v550 then
                        if u63.status == "active" then
                            v550 = u75 <= os_clock_ret;
                        else
                            v550 = false;
                        end;
                    end;
                end;

                v549.Visible = v550;

                if v550 and u538 then
                    local v551;

                    if success then
                        v551 = 0;
                    else
                        local math_sin_ret = math.sin(os_clock_ret * 4.4);
                        v551 = math.abs(math_sin_ret) * 6;
                    end;

                    if u538.side == "enemy" and u538.overheadGui.Visible then
                        local overheadGui = u538.overheadGui;
                        v549.Position = UDim2.fromOffset(overheadGui.Position.X.Offset, overheadGui.Position.Y.Offset - overheadGui.Size.Y.Offset - 4 - v551);

                        return;
                    end;

                    local v552, v553 = workspace_CurrentCamera:WorldToViewportPoint(u538.root.Position + Vector3.new(0, u538.spriteGui.StudsOffset.Y + 7.2 * u538.bigScale * 0.42, 0));
                    v549.Visible = v553;
                    v549.Position = UDim2.fromOffset(math.round(v552.X), (math.round(v552.Y - v551)));
                end;
            end;
        end;
    end;

    return {
        Open = function(p554: userdata, p555: function, p556: number?) -- Line: 2915, Name: openArena
            -- upvalues: u62 (ref), u61 (ref), u68 (ref), u83 (ref), u81 (ref), u82 (ref), u54 (ref), u55 (ref), u56 (ref), BattleHudSprites (ref), u95 (ref), PetBattleStage (ref), makePart (ref), u79 (ref), u80 (ref), u57 (ref), PetBattleConfig (ref), buildFighterRig (copy), CFrame_lookAt_ret (ref), u73 (ref), computeDefaultCamera (copy), u70 (ref), u71 (ref), u72 (ref), u69 (ref), u74 (ref), u75 (ref), u78 (ref), spawn3DShockwave (copy), u59 (ref), RunService (ref), stepRender (copy)
            if u62 then
                return;
            end;

            u62 = true;
            u61 = p554;
            u68 = p555;
            p554:SetAttribute("PetBattleCamera", true);
            u83 = {};

            for _, child in ipairs(p554:GetChildren()) do
                if child:IsA("ScreenGui") and (child.Enabled and (child.Name ~= "PetBattleHud" and (child.Name ~= "PetBattleTransition" and (child.Name ~= "Freecam" and child.Name ~= "FireflyTopia_HUD")))) then
                    child.Enabled = false;

                    if child.Name ~= "WorldPauseMenu" and child:GetAttribute("TransientModal") ~= true then
                        table.insert(u83, child);
                    end;
                end;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                u81 = workspace_CurrentCamera.CameraType;
                u82 = workspace_CurrentCamera.FieldOfView;
                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            end;

            local Folder = Instance.new("Folder");
            Folder.Name = "PetBattlePlace";
            Folder.Parent = workspace;
            u54 = Folder;
            local Folder2 = Instance.new("Folder");
            Folder2.Name = "BattleFX";
            Folder2.Parent = Folder;
            u55 = Folder2;
            local ScreenGui = Instance.new("ScreenGui");
            ScreenGui.Name = "PetBattle3DOverlay";
            ScreenGui.ResetOnSpawn = false;
            ScreenGui.IgnoreGuiInset = true;
            ScreenGui.DisplayOrder = 17;
            ScreenGui.Parent = p554;
            u56 = ScreenGui;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "ActorChevron";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.AnchorPoint = Vector2.new(0.5, 1);
            ImageLabel.Size = UDim2.fromOffset(32, 24);
            ImageLabel.Visible = false;
            ImageLabel.ZIndex = 5;
            BattleHudSprites.Apply(ImageLabel, BattleHudSprites.HUD.CHEVRON);
            ImageLabel.Parent = ScreenGui;
            u95 = ImageLabel;
            local v557 = PetBattleStage.Open(Folder, Vector3.new(0, 6000, -6000), makePart);
            u79 = v557;
            u80 = v557.Light;
            u57 = {};

            for i = 1, PetBattleConfig.MAX_LEASH_SLOTS do
                local v558 = "ally_" .. tostring(i);
                u57[v558] = buildFighterRig(Folder, v558, "ally");
                local _ = i;
            end;

            for i = 1, PetBattleConfig.MAX_ENEMY_SLOTS do
                local v559 = "enemy_" .. tostring(i);
                u57[v559] = buildFighterRig(Folder, v559, "enemy");
                local _ = i;
            end;

            local v560, v561 = computeDefaultCamera();
            CFrame_lookAt_ret = v560;
            u73 = v561;
            u70 = CFrame.lookAt(Vector3.new(-3, 6021, -5968), Vector3.new(0, 6002.5, -6001));
            u71 = os.clock();
            u72 = p556 or 0;
            local v562;

            if u72 > 0 then
                v562 = u70;
            else
                v562 = CFrame_lookAt_ret;
            end;

            u69 = v562;
            u74 = 0;
            u75 = u71 + u72;
            u78 = 0;

            if u72 > 0 then
                spawn3DShockwave(Vector3.new(0, 6000, -6000), Color3.fromRGB(246, 196, 104), 27, 0.62);
                spawn3DShockwave(Vector3.new(0, 6000, -6000), Color3.fromRGB(108, 213, 201), 17, 0.42);
            end;

            u59 = RunService.PreRender:Connect(stepRender);
        end,

        Close = function() -- Line: 3001, Name: closeArena
            -- upvalues: u62 (ref), u59 (ref), u60 (ref), u58 (ref), PolluxCinematic (ref), u57 (ref), u95 (ref), u56 (ref), u79 (ref), u54 (ref), u55 (ref), u84 (copy), u80 (ref), u350 (copy), u63 (ref), u67 (ref), u76 (ref), u64 (ref), u65 (ref), u66 (ref), u68 (ref), u61 (ref), u83 (ref), u82 (ref), u81 (ref)
            if not u62 then
                return;
            end;

            u62 = false;

            if u59 then
                u59:Disconnect();
                u59 = nil;
            end;

            for _, v in ipairs(u60) do
                v:Disconnect();
            end;

            u60 = {};

            if u58 then
                PolluxCinematic.finish(u58);
            end;

            u58 = nil;

            for _, v in pairs(u57) do
                if v.dragon then
                    v.dragon:Destroy();
                end;

                v.spriteGui:Destroy();
                v.reticleGui:Destroy();
            end;

            u95 = nil;

            if u56 then
                u56:Destroy();
                u56 = nil;
            end;

            if u79 then
                u79.Close();
                u79 = nil;
            end;

            if u54 then
                u54:Destroy();
                u54 = nil;
                u55 = nil;
            end;

            u57 = {};
            table.clear(u84);
            u80 = nil;
            u350.ownerKey = nil;
            u350.markKey = nil;
            u350.ring = nil;
            u350.ringImg = nil;
            u350.ringInner = nil;
            u350.motes = nil;
            u350.motesAnchor = nil;
            u350.phase2 = false;
            u350.flareUntil = 0;
            u63 = nil;
            u67 = nil;
            u76 = false;
            u64 = nil;
            u65 = false;
            u66 = false;
            u68 = nil;

            if u61 then
                u61:SetAttribute("PetBattleCamera", nil);
                u61 = nil;
            end;

            for _, v in ipairs(u83) do
                if v.Parent and (v.Name ~= "WorldPauseMenu" and v:GetAttribute("TransientModal") ~= true) then
                    v.Enabled = true;
                end;
            end;

            u83 = {};
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera and u82 then
                workspace_CurrentCamera.FieldOfView = u82;
            end;

            if workspace_CurrentCamera and u81 then
                workspace_CurrentCamera.CameraType = u81;
            end;
        end,

        WaitForRecovery = function() -- Line: 2583, Name: recover
            -- upvalues: u58 (ref), PolluxCinematic (ref), updateTargetRings (copy)
            local v563 = u58;

            if not v563 then
                return;
            end;

            PolluxCinematic.waitUntil(v563, 1);

            if u58 == v563 then
                PolluxCinematic.finish(v563);
                u58 = nil;
                updateTargetRings();
            end;
        end,

        ArrivalPoint = function() -- Line: 3069, Name: ArrivalPoint
            return Vector3.new(0, 6001, -6000);
        end,

        SetSpeed = function(p564: number) -- Line: 3070, Name: SetSpeed
            -- upvalues: u22 (ref)
            u22 = math.clamp(p564, 1, 2);
        end,

        IsOpen = function() -- Line: 3071, Name: IsOpen
            -- upvalues: u62 (ref)
            return u62;
        end,

        SyncState = function(p565: any, p566: string?, p567: boolean, p568: boolean?) -- Line: 3072, Name: SyncState
            -- upvalues: u63 (ref), u67 (ref), u76 (ref), u74 (ref), u75 (ref), u64 (ref), u65 (ref), u66 (ref), updateFighterVisuals (copy), updateTargetRings (copy), syncStorm (copy)
            u63 = p565;
            u67 = p565.activeKey;

            if u76 and p565.status == "active" then
                u76 = false;
                u74 = 0;
                u75 = 0;
            end;

            u64 = p566;
            u65 = p567;
            u66 = p568 == true;
            updateFighterVisuals(p565);
            updateTargetRings();
            syncStorm(p565);
        end,

        SetActor = function(p569: string?) -- Line: 3087, Name: SetActor
            -- upvalues: u67 (ref), u63 (ref), updateFighterVisuals (copy)
            if p569 == u67 then
                return;
            end;

            u67 = p569;

            if u63 then
                updateFighterVisuals(u63);
            end;
        end,

        SetTarget = function(p570: string?, p571: boolean, p572: boolean?) -- Line: 3092, Name: SetTarget
            -- upvalues: u64 (ref), u65 (ref), u66 (ref), updateTargetRings (copy)
            u64 = p570;
            u65 = p571;
            u66 = p572 == true;
            updateTargetRings();
        end,

        PlayVictory = function(p573: string) -- Line: 3100, Name: PlayVictory
            -- upvalues: u76 (ref), u75 (ref), PetBattleConfig (ref), u57 (ref), GuiService (ref), CFrame_lookAt_ret (ref), u73 (ref), u74 (ref), poseFighter (ref)
            u76 = true;
            u75 = (1 / 0);
            local v574 = {};
            local v575;

            if p573 == "ally" then
                v575 = PetBattleConfig.MAX_LEASH_SLOTS;
            else
                v575 = PetBattleConfig.MAX_ENEMY_SLOTS;
            end;

            for i = 1, v575 do
                local v576 = u57[(p573 == "ally" and "ally_" or "enemy_") .. tostring(i)];
                local v577;

                if v576 and (v576.present and v576.alive) then
                    table.insert(v574, v576);
                    v577 = i;
                else
                    v577 = i;
                end;
            end;

            if #v574 ~= 0 then
                local success, result = pcall(function() -- Line: 360
                    -- upvalues: GuiService (ref)
                    return GuiService.ReducedMotionEnabled == true;
                end);

                if success then
                    success = result == true;
                end;

                if not success then
                    local v578 = Vector3.new(0, 0, 0);

                    for _, v in ipairs(v574) do
                        v578 = v578 + v.home;
                    end;

                    local v579 = v578 / #v574;
                    CFrame_lookAt_ret = CFrame.lookAt(v579 + Vector3.new((p573 == "ally" and 1 or -1) * 5, 7.5, 22), v579 + Vector3.new(0, 2.4, 0));
                    u73 = 46;
                    u74 = (1 / 0);

                    for i, v in ipairs(v574) do
                        task.delay((i - 1) * 0.14 + 0.35, function() -- Line: 3119
                            -- upvalues: v (copy), poseFighter (ref)
                            for i2 = 1, 2 do
                                if not v.root.Parent then
                                    return;
                                end;

                                poseFighter(v, Vector3.new(0, 1.7, 0), Vector3.new(0.9, 1.14, 0), 0.17, Enum.EasingStyle.Quad).Completed:Wait();

                                if not v.root.Parent then
                                    return;
                                end;

                                poseFighter(v, Vector3.new(0, 0, 0), Vector3.new(1.12, 0.88, 0), 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Wait();
                                local _ = i2;
                            end;

                            if v.root.Parent then
                                poseFighter(v, Vector3.new(0, 0, 0), Vector3.new(1, 1, 0), 0.2, Enum.EasingStyle.Back);
                            end;
                        end);
                    end;
                end;
            end;
        end,

        PlayScarletEcho = function(p580: string?, p581: string?, p582: number) -- Line: 3131, Name: PlayScarletEcho
            -- upvalues: u57 (ref), PetSprites (ref), GuiService (ref), poseFighter (ref), spawnSpriteFlash (copy), TweenService (ref), u22 (ref), GameAudio (ref), spawnStripAnim (copy), spawn3DShockwave (copy), Color3_fromRGB_ret (ref)
            local v583;

            if p580 then
                v583 = u57[p580];
            else
                v583 = nil;
            end;

            local v584;

            if p581 then
                v584 = u57[p581];
            else
                v584 = nil;
            end;

            if not (v583 and (v584 and v583.petId == 17116)) then
                return;
            end;

            local big = PetSprites[v583.petId].big;

            if not (big and (big.bullet and big.explosion)) then
                return;
            end;

            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            local math_floor_ret = math.floor(p582);
            local math_clamp_ret = math.clamp(math_floor_ret, 1, 3);
            local v585 = v583.root.Position + Vector3.new(1, 2.7, 0);
            local u586 = v584.root.Position + Vector3.new(0, 1, 0);

            if not success then
                v583.fade = 0;
                v583.overrideStrip = big.attack;
                v583.overrideFrame = nil;
                v583.overrideFps = 7;
                v583.overrideAt = os.clock();
                poseFighter(v583, Vector3.new(-0.45, 0.9, 0), Vector3.new(1, 1.04, -6), 0.14, Enum.EasingStyle.Quad);

                for i = 1, math_clamp_ret do
                    local v587 = i - (math_clamp_ret + 1) / 2;
                    local v588 = -math.abs(v587);
                    local v589 = v585 + Vector3.new(v588, v587 * 2.1, 0);
                    local u590 = spawnSpriteFlash(v589, big.sheet, big.bullet, 3.6, 4.4, 0.7);
                    local v591;

                    if u590 then
                        local v592 = v589:Lerp(u586, 0.43) + Vector3.new(0, v587 * 3 + 1.9, v587 * 1.4);
                        local Sine = Enum.EasingStyle.Sine;
                        local In = Enum.EasingDirection.In;
                        TweenService:Create(u590, TweenInfo.new(math.max(0.02, 0.2 / u22), Sine, In or Enum.EasingDirection.Out), {
                            Position = v592
                        }):Play();
                        task.delay(math.max(0.02, 0.2 / u22), function() -- Line: 3154
                            -- upvalues: u590 (copy), u586 (copy), TweenService (ref), u22 (ref)
                            if u590.Parent then
                                local Quad = Enum.EasingStyle.Quad;
                                local v593 = {
                                    Position = u586
                                };
                                local In2 = Enum.EasingDirection.In;
                                TweenService:Create(u590, TweenInfo.new(math.max(0.02, 0.17 / u22), Quad, In2 or Enum.EasingDirection.Out), v593):Play();
                            end;
                        end);
                        v591 = i;
                    else
                        v591 = i;
                    end;
                end;

                task.wait((math.max(0.015, 0.38 / u22)));

                if not v583.root.Parent then
                    return;
                end;

                v583.overrideStrip = nil;
                v583.overrideFrame = nil;
                v583.overrideFps = nil;
                v583.overrideAt = nil;
                poseFighter(v583, Vector3.new(0, 0, 0), Vector3.new(1, 1, 0), 0.22, Enum.EasingStyle.Sine);
            end;

            if not v584.root.Parent then
                return;
            end;

            GameAudio.PlayBattleElement("Quantum", false, false);
            spawnStripAnim(u586, big.sheet, big.explosion, 64, 3, math_clamp_ret + 5, 0.45);

            if not success then
                spawn3DShockwave(v584.home, Color3_fromRGB_ret, math_clamp_ret + 5, 0.36);
            end;

            task.wait((math.max(0.015, 0.1 / u22)));
        end,

        PlayAttack = function(p594: string?, p595: string?, p596: string?, p597: boolean, p598: boolean, p599: string?, p600: number?) -- Line: 3172, Name: PlayAttack
            -- upvalues: u57 (ref), playDragon (copy), PetSprites (ref), u18 (ref), u22 (ref), GuiService (ref), CFrame_lookAt_ret (ref), u73 (ref), u74 (ref), poseFighter (ref), spawnElementalBurst (copy), spawn3DShockwave (copy), spawnVfx (copy), u6 (ref), spawnSpriteFlash (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret10 (ref), TweenService (ref), GameAudio (ref), spawnPearlOrb (copy), spawnWaterGeysers (copy), spawn3DProjectile (copy), spawnStripAnim (copy), u7 (ref), spawnAfterimage (copy), Color3_fromRGB_ret9 (ref), spawnScreenFlash (copy), u77 (ref), u78 (ref), u55 (ref), makePart (ref), Debris (ref), AssetImages (ref)
            local u601;

            if p594 then
                u601 = u57[p594];
            else
                u601 = nil;
            end;

            if not u601 then
                return;
            end;

            local v602;

            if p595 then
                v602 = u57[p595];
            else
                v602 = nil;
            end;

            if u601.dragon then
                playDragon(u601, p600 == 3 and "torrent" or (p600 == 2 and "surge" or (p598 and "skill" or "basic")), v602);

                return;
            end;

            local v603;

            if v602 then
                v603 = v602.root.Position;
            else
                v603 = u601.home + Vector3.new(u601.side == "ally" and 23 or -23, 0, 0);
            end;

            local v604 = p596 or u601.element;
            local v605 = PetSprites[u601.petId];
            local u606;

            if v605 then
                u606 = v605.big;
            else
                u606 = v605;
            end;

            local v607;

            if u606 and u606.ranged ~= nil then
                v607 = u606.ranged;
            else
                v607 = v605 and v605.flying;

                if not v607 then
                    if u601.petId == 6800 or u601.petId == 6036 then
                        v607 = true;
                    elseif u601.petId == 17102 then
                        v607 = p598;
                    else
                        v607 = false;
                    end;
                end;
            end;

            local v608 = u601.side == "ally" and 1 or -1;
            local Vector3_new_ret = Vector3.new(v603.X - u601.home.X, 0, v603.Z - u601.home.Z);
            local v609;

            if Vector3_new_ret.Magnitude > 0.01 then
                v609 = Vector3_new_ret.Unit;
            else
                v609 = Vector3.new(1, 0, 0) * v608;
            end;

            local v610 = u18[v604] or Color3.new(1, 1, 1);
            u601.attackUntil = os.clock() + math.max(0.02, (u606 and p598 and 0.92 or 0.72) / u22);
            u601.bigMove = p598 and "skill" or "attack";
            u601.moveAt = os.clock();
            u601.holdUntil = 0;
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                local v611 = u601.root.Position:Lerp(v603, p597 and 0.22 or 0.46);
                CFrame_lookAt_ret = CFrame.lookAt(v611 + Vector3.new(v608 * -6, 8.5, 24), v611 + Vector3.new(0, 0.9, 0));
                u73 = p598 and 46 or 50;
                u74 = os.clock() + math.max(0.02, 0.63 / u22);
            end;

            poseFighter(u601, -v609 * (p598 and 1.35 or 0.75), Vector3.new(1.12, 0.83, v608 * -9), p598 and 0.17 or 0.11, Enum.EasingStyle.Cubic).Completed:Wait();

            if not u601.root.Parent then
                return;
            end;

            if p597 then
                poseFighter(u601, Vector3.new(0, 0.85, 0), Vector3.new(0.96, 1.12, 0), 0.14, Enum.EasingStyle.Back).Completed:Wait();

                if not u601.root.Parent then
                    return;
                end;

                spawnElementalBurst(u601.root.Position, v604, 0.9);
                spawn3DShockwave(u601.home, v610, 8, 0.32);
                spawnVfx(u601.root.Position + Vector3.new(0, 1.2, 0), u6.FIREFLY_NOVA, 3.5, 9.5, 0.48, 70, v610);
                local v612;

                if u606 then
                    v612 = u606.stick or u606.sparkle;
                else
                    v612 = u606;
                end;

                if u601.petId == 17116 and (u606 and (u606.burst and v602)) then
                    local v613 = u601.root.Position + Vector3.new(0, 1, 0);
                    local v614 = v602.root.Position + Vector3.new(0, 2.8, 0);

                    if v602 ~= u601 then
                        local success2, result2 = pcall(function() -- Line: 360
                            -- upvalues: GuiService (ref)
                            return GuiService.ReducedMotionEnabled == true;
                        end);

                        if success2 then
                            success2 = result2 == true;
                        end;

                        if not success2 and u606.sparkle then
                            for i = 1, 8 do
                                local v615 = i / 9;
                                spawnSpriteFlash(v613:Lerp(v614, v615) + Vector3.new(0, 1, 0) * math.sin(v615 * 3.141592653589793) * 2.5, u606.sheet, u606.sparkle, 0.95, 0.3, 0.48);
                                task.wait((math.max(0.015, 0.024 / u22)));
                                local _ = i;
                            end;
                        end;
                    end;

                    if not v602.root.Parent then
                        return;
                    end;

                    spawnSpriteFlash(v614, u606.sheet, u606.burst, 4.2, 7, 0.74);
                    spawn3DShockwave(v602.home, Color3_fromRGB_ret, 7, 0.42);
                    task.wait((math.max(0.015, 0.26 / u22)));
                elseif u601.petId == 17114 and v602 then
                    local v616 = v602.root.Position + Vector3.new(0, 2.1, 0);

                    if u606 and u606.burst then
                        spawnSpriteFlash(v616, u606.sheet, u606.burst, 2.4, 7.5, 0.58);
                    end;

                    spawn3DShockwave(v602.home, Color3_fromRGB_ret10, 6, 0.38);
                    task.wait((math.max(0.015, 0.24 / u22)));
                elseif u601.petId == 17110 and (u606 and u606.burst) then
                    for _, v in pairs(u57) do
                        if v.side == u601.side and v.alive then
                            spawnSpriteFlash(v.root.Position + Vector3.new(0, 2.2, 0), u606.sheet, u606.burst, 2.5, 6, 0.62);
                        end;
                    end;

                    task.wait((math.max(0.015, 0.24 / u22)));
                elseif u606 and (v612 and (v602 and v602 ~= u601)) then
                    local v617 = u601.root.Position + Vector3.new(v608 * 2.2, 3.4, 0);
                    local v618 = v602.root.Position + Vector3.new(0, 2.4, 0);
                    local u619 = spawnSpriteFlash(v617, u606.sheet, {
                        x = v612.x,
                        y = v612.y,
                        size = v612.size
                    }, 2.6, 2.6, 0.7);

                    if u619 then
                        local v620 = u619:FindFirstChildOfClass("BillboardGui");

                        if v620 then
                            v620 = v620:FindFirstChildOfClass("ImageLabel");
                        end;

                        if v620 then
                            v620.ImageTransparency = 0;
                            local Linear = Enum.EasingStyle.Linear;
                            local v621 = {
                                Rotation = v608 * 720
                            };
                            TweenService:Create(v620, TweenInfo.new(math.max(0.02, 0.62 / u22), Linear, Enum.EasingDirection.Out), v621):Play();
                        end;

                        local v622 = v617:Lerp(v618, 0.5) + Vector3.new(0, 6, 0);

                        if u606.sparkle then
                            task.spawn(function() -- Line: 3261
                                -- upvalues: u619 (copy), spawnSpriteFlash (ref), u606 (copy)
                                for i = 1, 5 do
                                    task.wait(0.11);

                                    if not u619.Parent then
                                        return;
                                    end;

                                    spawnSpriteFlash(u619.Position, u606.sheet, u606.sparkle, 1.4, 0.6, 0.35);
                                    local _ = i;
                                end;
                            end);
                        end;

                        local Quad = Enum.EasingStyle.Quad;
                        local Out = Enum.EasingDirection.Out;
                        local v623 = TweenService:Create(u619, TweenInfo.new(math.max(0.02, 0.3 / u22), Quad, Out or Enum.EasingDirection.Out), {
                            Position = v622
                        });
                        v623:Play();
                        v623.Completed:Wait();
                        local Quad2 = Enum.EasingStyle.Quad;
                        local In = Enum.EasingDirection.In;
                        local v624 = TweenService:Create(u619, TweenInfo.new(math.max(0.02, 0.3 / u22), Quad2, In or Enum.EasingDirection.Out), {
                            Position = v618
                        });
                        v624:Play();
                        v624.Completed:Wait();
                        u619:Destroy();

                        if u606.sparkle then
                            spawnSpriteFlash(v618, u606.sheet, u606.sparkle, 2, 6, 0.4);
                        end;
                    end;
                end;
            else
                GameAudio.PlayBattleElement(v604, false, p598);

                if p598 then
                    spawn3DShockwave(u601.home, v610, 10, 0.34);

                    if v602 then
                        spawnVfx(v602.root.Position + Vector3.new(0, 0.4, 0), u6.LOCK_RETICLE, 7.5, 4.2, 0.32, 45);
                    end;
                end;

                if u601.petId == 17102 and p599 == "Pearl Ricochet" then
                    poseFighter(u601, v609 * 1.8 + Vector3.new(0, 1.1, 0), Vector3.new(1.15, 0.92, v608 * 12), 0.12, Enum.EasingStyle.Quart);
                    local v625 = {};

                    for _, v in pairs(u57) do
                        if v.side ~= u601.side and v.alive then
                            table.insert(v625, v);
                        end;
                    end;

                    table.sort(v625, function(p626, p627) -- Line: 3290
                        return p626.home.Z < p627.home.Z;
                    end);
                    local v628 = spawnPearlOrb(u601.root.Position + Vector3.new(v608 * 2, 2.2, 0), 2.2, 1.1);

                    if v628 and #v625 > 0 then
                        for _, v in ipairs(v625) do
                            local v629 = v.root.Position + Vector3.new(0, 1.4, 0);
                            local Quad = Enum.EasingStyle.Quad;
                            local v630 = TweenService:Create(v628, TweenInfo.new(math.max(0.02, 0.13 / u22), Quad, Enum.EasingDirection.Out), {
                                Position = v629
                            });
                            v630:Play();
                            v630.Completed:Wait();

                            if not v628.Parent then
                                break;
                            end;

                            spawn3DShockwave(v.home, Color3.fromRGB(92, 224, 248), 9.5, 0.3);
                            spawnWaterGeysers(v.home, 3, 2.2, 5.2);

                            if u606 and u606.sparkle then
                                spawnSpriteFlash(v629, u606.sheet, u606.sparkle, 2, 5.5, 0.35);
                            end;
                        end;

                        if v628.Parent then
                            local Quad = Enum.EasingStyle.Quad;
                            TweenService:Create(v628, TweenInfo.new(math.max(0.02, 0.14 / u22), Quad, Enum.EasingDirection.Out), {
                                Size = Vector3.new(0.2, 0.2, 0.2),
                                Transparency = 1
                            }):Play();
                        end;
                    end;
                elseif u601.petId == 17102 and p598 then
                    poseFighter(u601, v609 * 1.9 + Vector3.new(0, 0.7, 0), Vector3.new(1.16, 0.9, v608 * 14), 0.12, Enum.EasingStyle.Quart);
                    local v631 = u601.root.Position + v609 * 2 + Vector3.new(0, 1.8, 0);
                    local v632 = spawnPearlOrb(v631, 2.4, 0.65);

                    if v632 then
                        local Cubic = Enum.EasingStyle.Cubic;
                        local v633 = {
                            Position = v603 + Vector3.new(0, 1.2, 0)
                        };
                        local In = Enum.EasingDirection.In;
                        local v634 = TweenService:Create(v632, TweenInfo.new(math.max(0.02, 0.2 / u22), Cubic, In or Enum.EasingDirection.Out), v633);
                        v634:Play();
                        v634.Completed:Wait();

                        if v632.Parent then
                            v632:Destroy();
                        end;
                    else
                        spawn3DProjectile(v631, v603, v604, false);
                    end;

                    spawn3DShockwave(v603, Color3.fromRGB(82, 224, 248), 14, 0.36);
                    spawnVfx(v603 + Vector3.new(0, 1, 0), u6.WATER_SHATTER, 4, 12.5, 0.38, 25);
                    spawnWaterGeysers(v603, 4, 3, 5.8);

                    if u606 and u606.sparkle then
                        spawnSpriteFlash(v603 + Vector3.new(0, 2.2, 0), u606.sheet, u606.sparkle, 2.2, 6.5, 0.42);
                    end;
                elseif u601.petId == 17106 and (p599 == "Deathstar Overload" and u606) then
                    local v635 = v603 - u601.home - v609 * 5;
                    u601.overrideStrip = u606.run;
                    u601.overrideFrame = nil;
                    u601.overrideFps = 15;
                    u601.overrideAt = os.clock();
                    local v636 = spawnStripAnim(u601.root.Position - v609 * 2.6 + Vector3.new(0, 0.4, 0), "battle_vfx_anim.png", u7.THRUSTER, 64, 4.6, 7.6, 0.28, v608 < 0);

                    if v636 then
                        local Quart = Enum.EasingStyle.Quart;
                        local v637 = {
                            Position = u601.home + Vector3.new(v635.X, 1.4, v635.Z) - v609 * 2.4
                        };
                        local In = Enum.EasingDirection.In;
                        TweenService:Create(v636, TweenInfo.new(math.max(0.02, 0.16 / u22), Quart, In or Enum.EasingDirection.Out), v637):Play();
                    end;

                    for i = 1, 3 do
                        task.delay(math.max(0.02, (i - 1) * 0.045 / u22), function() -- Line: 3336
                            -- upvalues: spawnAfterimage (ref), u601 (copy), Color3_fromRGB_ret9 (ref)
                            spawnAfterimage(u601, Color3_fromRGB_ret9, 0.24);
                        end);
                        local _ = i;
                    end;

                    poseFighter(u601, Vector3.new(v635.X, 1.4, v635.Z), Vector3.new(1.24, 0.9, v608 * 16), 0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.In).Completed:Wait();

                    if not u601.root.Parent then
                        return;
                    end;

                    u601.overrideStrip = u606.skill;
                    u601.overrideFrame = nil;
                    u601.overrideFps = 11;
                    u601.overrideAt = os.clock();
                    local v638 = u606.wave and spawnSpriteFlash(u601.root.Position + v609 * 2 + Vector3.new(0, 0.8, 0), u606.sheet, u606.wave, 5.5, 13.8, 0.36);

                    if v638 then
                        local Cubic = Enum.EasingStyle.Cubic;
                        local v639 = {
                            Position = v603 + Vector3.new(0, 1, 0)
                        };
                        TweenService:Create(v638, TweenInfo.new(math.max(0.02, 0.2 / u22), Cubic, Enum.EasingDirection.Out), v639):Play();
                    end;

                    spawnStripAnim(v603 + Vector3.new(0, 1.2, 0), "battle_vfx_anim.png", u7.FYREFLY_CROSS, 64, 5.2, 13.5, 0.38, v608 < 0);

                    if u606.explosion then
                        spawnStripAnim(v603 + Vector3.new(0, 1.5, 0), u606.sheet, u606.explosion, 64, 6.2, 16, 0.42);
                    end;

                    spawn3DShockwave(v603, Color3_fromRGB_ret9, 17, 0.44);
                    spawn3DShockwave(v603 + Vector3.new(0, 0.1, 0), Color3_fromRGB_ret10, 11.5, 0.34);
                    spawnScreenFlash(Color3_fromRGB_ret9:Lerp(Color3.new(1, 1, 1), 0.55), 0.66, 0.18);
                    local success2, result2 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success2 then
                        success2 = result2 == true;
                    end;

                    if not success2 then
                        u77 = math.max(u77, 0.68);
                        local v640 = os.clock() + 0.24;
                        u78 = math.max(u78, v640);
                    end;

                    local success3, result3 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    if not success3 then
                        u601.holdUntil = os.clock() + math.max(0.02, 0.05 / u22);
                    end;

                    local v641;

                    if p595 then
                        v641 = tonumber(string.match(p595, "_(%d+)$"));
                    else
                        v641 = nil;
                    end;

                    if v641 then
                        local v642 = 0;

                        for _, v in pairs(u57) do
                            local key = v.key;
                            local v643;

                            if key then
                                v643 = tonumber(string.match(key, "_(%d+)$"));
                            else
                                v643 = nil;
                            end;

                            if v.side ~= u601.side and (v.alive and (v643 and math.abs(v643 - v641) == 1)) then
                                v642 = v642 + 1;
                                local u644 = v.root.Position + Vector3.new(0, 1.3, 0);
                                local home = v.home;
                                task.delay(math.max(0.02, v642 * 0.06 / u22), function() -- Line: 3368
                                    -- upvalues: v (copy), spawn3DShockwave (ref), home (copy), Color3_fromRGB_ret9 (ref), u606 (copy), spawnStripAnim (ref), u644 (copy), u7 (ref)
                                    if not v.root.Parent then
                                        return;
                                    end;

                                    spawn3DShockwave(home, Color3_fromRGB_ret9, 11, 0.34);

                                    if u606.explosion then
                                        spawnStripAnim(u644, u606.sheet, u606.explosion, 64, 4.4, 11.5, 0.36);

                                        return;
                                    end;

                                    spawnStripAnim(u644, "battle_vfx_anim.png", u7.FIRE_SLASH, 64, 4.2, 10.5, 0.34);
                                end);
                            end;
                        end;
                    end;

                    task.wait((math.max(0.015, 0.16 / u22)));
                    u601.overrideStrip = nil;
                    u601.overrideFrame = nil;
                    u601.overrideFps = nil;
                    u601.overrideAt = nil;
                elseif u601.petId == 17106 and (p599 == "Pyrogenic Decimation" and u606) then
                    local v645 = v603 - u601.home - v609 * 4.4;
                    u601.overrideStrip = u606.run;
                    u601.overrideFrame = nil;
                    u601.overrideFps = 15;
                    u601.overrideAt = os.clock();
                    local v646 = spawnStripAnim(u601.root.Position - v609 * 2.4 + Vector3.new(0, 0.4, 0), "battle_vfx_anim.png", u7.THRUSTER, 64, 4.2, 6.8, 0.25, v608 < 0);

                    if v646 then
                        local Quart = Enum.EasingStyle.Quart;
                        local v647 = {
                            Position = u601.home + Vector3.new(v645.X, 0.9, v645.Z) - v609 * 2.2
                        };
                        local In = Enum.EasingDirection.In;
                        TweenService:Create(v646, TweenInfo.new(math.max(0.02, 0.15 / u22), Quart, In or Enum.EasingDirection.Out), v647):Play();
                    end;

                    for i = 1, 2 do
                        task.delay(math.max(0.02, (i - 1) * 0.055 / u22), function() -- Line: 3392
                            -- upvalues: spawnAfterimage (ref), u601 (copy), Color3_fromRGB_ret9 (ref)
                            spawnAfterimage(u601, Color3_fromRGB_ret9, 0.22);
                        end);
                        local _ = i;
                    end;

                    poseFighter(u601, Vector3.new(v645.X, 0.9, v645.Z), Vector3.new(1.22, 0.9, v608 * 16), 0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.In).Completed:Wait();

                    if not u601.root.Parent then
                        return;
                    end;

                    u601.overrideStrip = u606.attack;
                    u601.overrideFrame = nil;
                    u601.overrideFps = 12;
                    u601.overrideAt = os.clock();
                    spawnStripAnim(v603 + Vector3.new(0, 1.1, 0), "battle_vfx_anim.png", u7.FYREFLY_CROSS, 64, 5.6, 14.5, 0.4, v608 < 0);
                    spawn3DShockwave(v603, Color3_fromRGB_ret9, 13.5, 0.36);
                    spawnElementalBurst(v603, "Fire", 1.35);
                    local success2, result2 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success2 then
                        success2 = result2 == true;
                    end;

                    if not success2 then
                        u77 = math.max(u77, 0.48);
                        local v648 = os.clock() + 0.18;
                        u78 = math.max(u78, v648);
                    end;

                    local success3, result3 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    if not success3 then
                        u601.holdUntil = os.clock() + math.max(0.02, 0.05 / u22);
                    end;

                    task.wait((math.max(0.015, 0.14 / u22)));
                    u601.overrideStrip = nil;
                    u601.overrideFrame = nil;
                    u601.overrideFps = nil;
                    u601.overrideAt = nil;
                elseif u601.petId == 17106 and (p598 and u606) then
                    u601.overrideStrip = u606.jump;
                    u601.overrideFrame = 0;
                    u601.overrideFps = 12;
                    u601.overrideAt = os.clock();
                    spawnStripAnim(u601.root.Position - Vector3.new(0, 1.6, 0), "battle_vfx_anim.png", u7.THRUSTER, 64, 4.2, 6.8, 0.26, v608 < 0, nil, 90);
                    poseFighter(u601, v609 * 2.2 + Vector3.new(0, 5.8, 0), Vector3.new(1.1, 1.12, -10 * v608), 0.16, Enum.EasingStyle.Quad).Completed:Wait();

                    if not u601.root.Parent then
                        return;
                    end;

                    u601.overrideStrip = u606.jump;
                    u601.overrideFrame = 1;
                    u601.overrideFps = 12;
                    u601.overrideAt = os.clock();

                    for i = 1, 2 do
                        task.delay(math.max(0.02, (i - 1) * 0.055 / u22), function() -- Line: 3416
                            -- upvalues: spawnAfterimage (ref), u601 (copy), Color3_fromRGB_ret9 (ref)
                            spawnAfterimage(u601, Color3_fromRGB_ret9, 0.24);
                        end);
                        local _ = i;
                    end;

                    local v649 = v603 - u601.home - v609 * 3.8;
                    poseFighter(u601, Vector3.new(v649.X, 0.8, v649.Z), Vector3.new(1.28, 0.86, 20 * v608), 0.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.In).Completed:Wait();

                    if not u601.root.Parent then
                        return;
                    end;

                    if u606.explosion then
                        spawnStripAnim(v603 + Vector3.new(0, 1.3, 0), u606.sheet, u606.explosion, 64, 5.4, 13.8, 0.4);
                    else
                        spawnStripAnim(v603 + Vector3.new(0, 1.2, 0), "battle_vfx_anim.png", u7.FIRE_SLASH, 64, 5, 12.5, 0.38);
                    end;

                    spawn3DShockwave(v603, Color3_fromRGB_ret9, 14, 0.38);
                    spawnElementalBurst(v603, "Fire", 1.4);
                    local success2, result2 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success2 then
                        success2 = result2 == true;
                    end;

                    if not success2 then
                        u77 = math.max(u77, 0.5);
                        local v650 = os.clock() + 0.18;
                        u78 = math.max(u78, v650);
                    end;

                    task.wait((math.max(0.015, 0.12 / u22)));
                    u601.overrideStrip = nil;
                    u601.overrideFrame = nil;
                    u601.overrideFps = nil;
                    u601.overrideAt = nil;
                elseif u601.petId == 17106 and u606 then
                    u601.overrideStrip = u606.attack;
                    u601.overrideFrame = nil;
                    u601.overrideFps = 12;
                    u601.overrideAt = os.clock();
                    poseFighter(u601, v609 * 1.6 + Vector3.new(0, 1, 0), Vector3.new(1.16, 0.94, v608 * 12), 0.12, Enum.EasingStyle.Quart).Completed:Wait();

                    if not u601.root.Parent then
                        return;
                    end;

                    local v651 = u601.root.Position + v609 * 2 + Vector3.new(0, 0.8, 0);
                    spawnStripAnim(u601.root.Position - v609 * 1.8 + Vector3.new(0, 0.6, 0), "battle_vfx_anim.png", u7.THRUSTER, 64, 3.2, 5.2, 0.22, v608 < 0);

                    if u606.bullet then
                        local v652 = spawnSpriteFlash(v651, u606.sheet, u606.bullet, 3.8, 4.6, 0.34);

                        if v652 then
                            local Cubic = Enum.EasingStyle.Cubic;
                            local v653 = {
                                Position = v603 + Vector3.new(0, 1, 0)
                            };
                            local In = Enum.EasingDirection.In;
                            local v654 = TweenService:Create(v652, TweenInfo.new(math.max(0.02, 0.18 / u22), Cubic, In or Enum.EasingDirection.Out), v653);
                            v654:Play();
                            v654.Completed:Wait();
                        end;
                    else
                        spawn3DProjectile(v651, v603, v604, false);
                    end;

                    if not u601.root.Parent then
                        return;
                    end;

                    spawnStripAnim(v603 + Vector3.new(0, 1, 0), "battle_vfx_anim.png", u7.FIRE_SLASH, 64, 4, 9.8, 0.32, v608 < 0);
                    spawn3DShockwave(v603, Color3_fromRGB_ret9, 9.5, 0.3);
                    spawnElementalBurst(v603, "Fire", 1.1);
                    u601.overrideStrip = nil;
                    u601.overrideFrame = nil;
                    u601.overrideFps = nil;
                    u601.overrideAt = nil;
                elseif u601.petId == 17108 and (p598 and (u606 and u606.stick)) then
                    poseFighter(u601, v609 * 1.4 + Vector3.new(0, 0.8, 0), Vector3.new(1.14, 0.92, v608 * 12), 0.12, Enum.EasingStyle.Quart);
                    local v655 = {};

                    for _, v in pairs(u57) do
                        if v.side ~= u601.side and (v.present and v.alive) then
                            table.insert(v655, v);
                        end;
                    end;

                    local v656 = { v603 + Vector3.new(0, 1.4, 0) };

                    for i = 1, 3 do
                        local v657;

                        if #v655 > 0 then
                            table.insert(v656, v655[(i - 1) % #v655 + 1].root.Position + Vector3.new(0, 1.4, 0));
                            v657 = i;
                        else
                            v657 = i;
                        end;
                    end;

                    local v658 = u601.root.Position + Vector3.new(1.6 * v608, 2.4, 0);
                    local CFrame_new_ret = CFrame.new(v658);
                    local v659 = u55;
                    local v660;

                    if v659 then
                        v660 = makePart({
                            Name = "RaccoonHat",
                            Size = Vector3.new(0.2, 0.2, 0.2),
                            Transparency = 1,
                            CFrame = CFrame_new_ret
                        }, v659);
                        Debris:AddItem(v660, 1.3);
                    else
                        v660 = nil;
                    end;

                    if v660 then
                        local BillboardGui = Instance.new("BillboardGui");
                        BillboardGui.Size = UDim2.fromScale(3.6, 3.6);
                        BillboardGui.LightInfluence = 0;
                        BillboardGui.Brightness = 1.8;
                        BillboardGui.AlwaysOnTop = true;
                        BillboardGui.Parent = v660;
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.Size = UDim2.fromScale(1, 1);
                        ImageLabel.Image = AssetImages.Get(u606.sheet);
                        ImageLabel.ImageRectOffset = Vector2.new(u606.stick.x, u606.stick.y);
                        ImageLabel.ImageRectSize = Vector2.new(u606.stick.size, u606.stick.size);
                        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
                        ImageLabel.Parent = BillboardGui;
                        task.spawn(function() -- Line: 3487
                            -- upvalues: ImageLabel (copy), u606 (copy)
                            local v661 = 0;

                            while ImageLabel.Parent do
                                ImageLabel.ImageRectOffset = Vector2.new(u606.stick.x + v661 % 4 * u606.stick.size, u606.stick.y);
                                v661 = v661 + 1;
                                task.wait(0.05);
                            end;
                        end);

                        for _, v in ipairs(v656) do
                            local Quad = Enum.EasingStyle.Quad;
                            local v662 = TweenService:Create(v660, TweenInfo.new(math.max(0.02, 0.13 / u22), Quad, Enum.EasingDirection.Out), {
                                Position = v
                            });
                            v662:Play();
                            v662.Completed:Wait();

                            if not v660.Parent then
                                break;
                            end;

                            spawn3DShockwave(Vector3.new(v.X, 6000.35, v.Z), Color3_fromRGB_ret10, 7.5, 0.28);
                            spawnStripAnim(v, "battle_vfx_anim.png", u7.MAESTRO_BURST, 64, 3.4, 8.2, 0.32);
                        end;

                        if v660.Parent then
                            v660:Destroy();
                        end;
                    end;
                elseif (u601.petId == 17110 or (u601.petId == 17114 or u601.petId == 17116)) and (u606 and u606.bullet) then
                    poseFighter(u601, v609 + Vector3.new(0, 1.1, 0), Vector3.new(0.94, 1.1, 6 * v608), 0.12, Enum.EasingStyle.Quad).Completed:Wait();

                    if not u601.root.Parent then
                        return;
                    end;

                    local v663 = u601.root.Position + v609 * 2 + Vector3.new(0, 1.5, 0);
                    local v664 = v603 + Vector3.new(0, 1.3, 0);
                    local v665 = spawnSpriteFlash(v663, u606.sheet, u606.bullet, 4.2, 5.5, 0.48);

                    if v665 then
                        local v666 = v663:Lerp(v664, 0.5) + Vector3.new(0, 2.4, 0);
                        local Quad = Enum.EasingStyle.Quad;
                        local v667 = TweenService:Create(v665, TweenInfo.new(math.max(0.02, 0.13 / u22), Quad, Enum.EasingDirection.Out), {
                            Position = v666
                        });
                        v667:Play();
                        v667.Completed:Wait();

                        if not v665.Parent then
                            return;
                        end;

                        local Quad2 = Enum.EasingStyle.Quad;
                        local In = Enum.EasingDirection.In;
                        local v668 = TweenService:Create(v665, TweenInfo.new(math.max(0.02, 0.13 / u22), Quad2, In or Enum.EasingDirection.Out), {
                            Position = v664
                        });
                        v668:Play();
                        v668.Completed:Wait();
                        v665:Destroy();
                    end;

                    if u606.explosion and u601.root.Parent then
                        spawnStripAnim(v664, u606.sheet, u606.explosion, 64, 3.4, 7.5, 0.32);
                    end;
                elseif v607 then
                    poseFighter(u601, v609 * 1.5, Vector3.new(1.12, 0.91, v608 * 12), 0.12, Enum.EasingStyle.Quart);
                    spawn3DProjectile(u601.root.Position + v609 * 1.8 + Vector3.new(0, 0.6, 0), v603, v604, false);
                else
                    local v669 = v603 - u601.home - v609 * 4;
                    local Vector3_new_ret2 = Vector3.new(v669.X, p598 and 0.65 or 0.28, v669.Z);
                    spawnElementalBurst(u601.root.Position - v609 * 1.3, v604, 0.6, -v609);
                    poseFighter(u601, Vector3_new_ret2, Vector3.new(1.26, 0.86, v608 * 14), 0.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.In).Completed:Wait();
                end;

                if not u601.root.Parent then
                    return;
                end;
            end;

            task.delay(p598 and 0.095 or 0.055, function() -- Line: 3534
                -- upvalues: u601 (copy), poseFighter (ref)
                if u601.root.Parent then
                    poseFighter(u601, Vector3.new(0, 0, 0), Vector3.new(1, 1, 0), 0.29, Enum.EasingStyle.Cubic);
                end;
            end);
        end,

        PlayUltimate = function(p670: any, p671: string?) -- Line: 3540, Name: PlayUltimate
            -- upvalues: u57 (ref), playDragon (copy), u18 (ref), playCycloneCrash (copy), u6 (ref), u22 (ref), u80 (ref), TweenService (ref), GuiService (ref), CFrame_lookAt_ret (ref), u73 (ref), u74 (ref), u75 (ref), spawnGroundSigil (copy), spawnVfx (copy), spawn3DShockwave (copy), spawnElementalBurst (copy), poseFighter (ref), GameAudio (ref), spawnSkyBeam (copy), u77 (ref), u78 (ref), PetBattleConfig (ref), spawnWaterGeysers (copy), spawn3DProjectile (copy), spawnScreenFlash (copy), spawnUltimateImpact (copy), PetSprites (ref), Color3_fromRGB_ret (ref), spawnSpriteFlash (copy), spawnStripAnim (copy), spawnPearlOrb (copy), u55 (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret10 (ref), u7 (ref), u8 (ref)
            local v672;

            if p670.actor then
                v672 = u57[p670.actor];
            else
                v672 = nil;
            end;

            if not v672 then
                return;
            end;

            if v672.dragon then
                playDragon(v672, "ultimate", nil);

                return;
            end;

            local v673 = p670.element or v672.element;
            local v674 = u18[v673] or Color3.fromRGB(255, 214, 130);
            local v675 = p670.ultStyle or "inferno_breath";
            local v676 = v672.side == "ally" and 1 or -1;
            local v677 = (v675 == "ashes_reborn" or (v675 == "spring_surge" or (v675 == "gale_chorus" or (v675 == "good_boy" or (v675 == "riptide_bastion" or (v675 == "grove_awakening" or (v675 == "midnight_beacon" or (v675 == "complete_combustion" or (v675 == "grand_encore" or v675 == "frosting_flurry"))))))))) and true or v675 == "moonwish";
            local v678;

            if p671 then
                v678 = u57[p671];
            else
                v678 = nil;
            end;

            if v675 == "cyclone_crash" then
                playCycloneCrash(v672, v678, v673);

                return;
            end;

            local v679;

            if v678 then
                v679 = v678.root.Position;
            else
                local v680;

                if v677 then
                    v680 = -v676;
                else
                    v680 = v676;
                end;

                v679 = Vector3.new(0, 6000, -6000) + Vector3.new(v680 * 13.5, 4.1, 0);
            end;

            if not ((v675 == "starforged_nova" or (v675 == "drowning_eclipse" or (v675 == "verdict_spire" or (v675 == "hollow_bell" or (v675 == "supernova_eclipse" or v675 == "amber_entomb"))))) and true or v675 == "abyssal_aria") then
                v672.attackUntil = os.clock() + math.max(0.02, 1.5 / u22);
                v672.bigMove = "ultimate";
                v672.moveAt = os.clock();

                if u80 then
                    local Sine = Enum.EasingStyle.Sine;
                    TweenService:Create(u80, TweenInfo.new(math.max(0.02, 0.24 / u22), Sine, Enum.EasingDirection.Out), {
                        Brightness = 3.1,
                        Color = v674
                    }):Play();
                end;

                local success, result = pcall(function() -- Line: 360
                    -- upvalues: GuiService (ref)
                    return GuiService.ReducedMotionEnabled == true;
                end);

                if success then
                    success = result == true;
                end;

                if not success then
                    local Position = v672.root.Position;
                    CFrame_lookAt_ret = CFrame.lookAt(Position + Vector3.new(v676 * 3.8, 2.4, 13), Position + Vector3.new(0, 0.35, 0));
                    u73 = 42;
                    u74 = os.clock() + math.max(0.02, 1.55 / u22);
                    u75 = os.clock() + math.max(0.02, 0.55 / u22);
                end;

                spawn3DShockwave(v672.home, v674, 12, 0.56);
                spawnElementalBurst(v672.root.Position, v673, 1.45);
                poseFighter(v672, Vector3.new(v676 * -1.35, -0.28, 0), Vector3.new(1.16, 0.83, v676 * -12), 0.44, Enum.EasingStyle.Sine).Completed:Wait();

                if not v672.root.Parent then
                    return;
                end;

                local success2, result2 = pcall(function() -- Line: 360
                    -- upvalues: GuiService (ref)
                    return GuiService.ReducedMotionEnabled == true;
                end);

                if success2 then
                    success2 = result2 == true;
                end;

                if not success2 then
                    local v681 = v672.root.Position:Lerp(v679, v677 and 0.6 or 0.78);
                    CFrame_lookAt_ret = CFrame.lookAt(v681 + Vector3.new(v676 * -8, 10, 24), v681 + Vector3.new(0, 1.3, 0));
                    u73 = 48;
                end;

                if not v677 then
                    GameAudio.PlayBattleElement(v673, false, true);
                end;

                if v675 == "midnight_choir" then
                    local big = PetSprites[v672.petId].big;
                    local success3, result3 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    if big and (big.wave and big.explosion) then
                        v672.overrideStrip = big.ultimate;
                        v672.overrideFrame = 1;
                        v672.overrideFps = 12;
                        v672.overrideAt = os.clock();
                        local v682 = v672.home + Vector3.new(1, 4, 0);

                        if not success3 then
                            poseFighter(v672, Vector3.new(0.7, 2.6, 0), Vector3.new(1.06, 1.06, 0), 0.23, Enum.EasingStyle.Quad).Completed:Wait();

                            if not v672.root.Parent then
                                return;
                            end;

                            CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(-3, 6014, -5970), Vector3.new(0, 6005, -6000));
                            u73 = 52;
                            u74 = os.clock() + math.max(0.02, 1.05 / u22);
                            u75 = os.clock() + math.max(0.02, 0.62 / u22);

                            if u80 then
                                local Sine = Enum.EasingStyle.Sine;
                                local v683 = {
                                    Brightness = 3.2,
                                    Color = Color3_fromRGB_ret
                                };
                                TweenService:Create(u80, TweenInfo.new(math.max(0.02, 0.25 / u22), Sine, Enum.EasingDirection.Out), v683):Play();
                            end;

                            spawnSpriteFlash(v682 + Vector3.new(0, 2, 0), big.sheet, big.wave, 4, 11, 0.73);

                            for i = -2, 2 do
                                local v684 = -math.abs(i);
                                local Vector3_new_ret = Vector3.new(v684, i % 2 * 1.7 + 1.5, i * 3.1);
                                local v685 = spawnStripAnim(v682 + Vector3_new_ret * 0.18, big.sheet, big.walk, 64, 2.3, 3.4, 0.68, false, Color3.fromRGB(255, 151, 181), i * 8);

                                if v685 then
                                    local Sine = Enum.EasingStyle.Sine;
                                    local v686 = {
                                        Position = v679 + Vector3_new_ret
                                    };
                                    local InOut = Enum.EasingDirection.InOut;
                                    TweenService:Create(v685, TweenInfo.new(math.max(0.02, 0.63 / u22), Sine, InOut or Enum.EasingDirection.Out), v686):Play();
                                end;

                                task.wait((math.max(0.015, 0.032 / u22)));
                                local _ = i;
                            end;

                            task.wait((math.max(0.015, 0.42 / u22)));
                        end;

                        if not v672.root.Parent then
                            return;
                        end;

                        v672.overrideStrip = nil;
                        v672.overrideFrame = nil;
                        v672.overrideFps = nil;
                        v672.overrideAt = nil;

                        for _, v in pairs(u57) do
                            if v.present and (v.alive and v.side ~= v672.side) then
                                spawnStripAnim(v.root.Position + Vector3.new(0, 1.4, 0), big.sheet, big.explosion, 64, 3.6, 8, 0.57);

                                if not success3 then
                                    spawn3DShockwave(v.home, Color3_fromRGB_ret, 8, 0.4);
                                end;
                            end;
                        end;

                        task.wait((math.max(0.015, 0.23 / u22)));
                    end;
                elseif v675 == "good_boy" then
                    poseFighter(v672, Vector3.new(v676 * 0.6, 2.2, 0), Vector3.new(1.08, 1.06, v676 * -8), 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out).Completed:Wait();

                    if not v672.root.Parent then
                        return;
                    end;

                    poseFighter(v672, Vector3.new(0.3 * v676, 0, 0), Vector3.new(0.94, 1.1, 0), 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                else
                    poseFighter(v672, Vector3.new(2.5 * v676, 0.45, 0), Vector3.new(1.23, 0.91, 16 * v676), 0.17, Enum.EasingStyle.Quart);
                end;

                if v675 == "pearl_cascade" then
                    local v687 = v672.root.Position + Vector3.new(0.8 * v676, 5.8, 0);
                    local v688 = spawnPearlOrb(v672.root.Position + Vector3.new(v676 * 0.6, 2.5, 0), 1.4, 1.35);

                    if v688 then
                        local Back = Enum.EasingStyle.Back;
                        TweenService:Create(v688, TweenInfo.new(math.max(0.02, 0.34 / u22), Back, Enum.EasingDirection.Out), {
                            Size = Vector3.new(4.6, 4.6, 4.6),
                            Position = v687
                        }):Play();
                    end;

                    spawn3DShockwave(v672.home, Color3.fromRGB(92, 224, 248), 16, 0.48);
                    spawn3DShockwave(v672.home + Vector3.new(0, 1.8, 0), Color3.fromRGB(255, 214, 240), 11, 0.38);
                    spawnWaterGeysers(v672.home, 6, 4.2, 7.5);
                    poseFighter(v672, Vector3.new(v676 * 0.6, 2.4, 0), Vector3.new(1.06, 1.12, -10 * v676), 0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out).Completed:Wait();

                    if not v672.root.Parent then
                        return;
                    end;

                    poseFighter(v672, Vector3.new(2.8 * v676, 0.4, 0), Vector3.new(1.25, 0.88, 18 * v676), 0.16, Enum.EasingStyle.Quart);
                    task.spawn(spawn3DProjectile, v687 + Vector3.new(0, 1.6, -2.5), v679, "Water", true);
                    task.spawn(spawn3DProjectile, v687 + Vector3.new(0, 1.6, 2.5), v679, "Water", true);

                    if v688 and v688.Parent then
                        local Cubic = Enum.EasingStyle.Cubic;
                        local v689 = {
                            Size = Vector3.new(6.2, 6.2, 6.2),
                            Position = v679 + Vector3.new(0, 1.6, 0)
                        };
                        local In = Enum.EasingDirection.In;
                        local v690 = TweenService:Create(v688, TweenInfo.new(math.max(0.02, 0.22 / u22), Cubic, In or Enum.EasingDirection.Out), v689);
                        v690:Play();
                        v690.Completed:Wait();

                        if v688.Parent then
                            v688:Destroy();
                        end;
                    else
                        task.wait((math.max(0.015, 0.22 / u22)));
                    end;

                    if not v672.root.Parent then
                        return;
                    end;

                    spawnSkyBeam(v679, Color3.fromRGB(92, 224, 248), 8.2, 0.62);
                    spawnWaterGeysers(v679, 8, 5.2, 11.5);
                    spawn3DShockwave(v679, Color3.fromRGB(184, 246, 255), 28, 0.56);
                    spawn3DShockwave(v679 + Vector3.new(0, 0.2, 0), Color3.fromRGB(255, 212, 240), 20, 0.42);
                elseif v675 == "inferno_breath" or (v675 == "absolute_zero" or (v675 == "foxfire_blaze" or v675 == "thunderhead")) then
                    spawn3DProjectile(v672.root.Position + Vector3.new(v676 * 2, 0.7, 0), v679, v673, true);
                elseif v675 == "nine_lives" then
                    local v691 = Vector3.new(5, 3, 1);
                    task.spawn(spawn3DProjectile, v679 - v691, v679 + v691, v673, true);
                    task.wait((math.max(0.015, 0.055 / u22)));

                    if u55 ~= u55 or not v672.root.Parent then
                        return;
                    end;

                    local v692 = Vector3.new(5, -3, 1);
                    spawn3DProjectile(v679 - v692, v679 + v692, v673, true);
                elseif v675 == "stampede" then
                    local v693 = v679 - v672.home;
                    poseFighter(v672, Vector3.new(v693.X * 0.82, 0.58, v693.Z * 0.82), Vector3.new(1.27, 0.89, 18 * v676), 0.23, Enum.EasingStyle.Cubic, Enum.EasingDirection.In).Completed:Wait();
                elseif v675 == "complete_combustion" then
                    local v694 = PetSprites[v672.petId] and PetSprites[v672.petId].big;

                    if u80 then
                        local Sine = Enum.EasingStyle.Sine;
                        local v695 = {
                            Brightness = 3.5,
                            Color = Color3_fromRGB_ret9
                        };
                        TweenService:Create(u80, TweenInfo.new(math.max(0.02, 0.22 / u22), Sine, Enum.EasingDirection.Out), v695):Play();
                    end;

                    if v694 and v694.bow then
                        v672.overrideStrip = v694.bow;
                        v672.overrideFrame = 0;
                        v672.overrideFps = 12;
                        v672.overrideAt = os.clock();
                    end;

                    poseFighter(v672, Vector3.new(-0.6 * v676, -0.4, 0), Vector3.new(1.16, 0.86, -10 * v676), 0.18, Enum.EasingStyle.Sine).Completed:Wait();

                    if not v672.root.Parent then
                        return;
                    end;

                    if v694 and v694.ultimate then
                        v672.overrideStrip = v694.ultimate;
                        v672.overrideFrame = nil;
                        v672.overrideFps = 8;
                        v672.overrideAt = os.clock();
                    end;

                    spawnSkyBeam(v672.home, Color3_fromRGB_ret9, 6.6, 0.6);
                    spawn3DShockwave(v672.home, Color3_fromRGB_ret9, 26, 0.56);
                    spawn3DShockwave(v672.home + Vector3.new(0, 0.1, 0), Color3_fromRGB_ret10, 16, 0.42);
                    spawnStripAnim(v672.root.Position + Vector3.new(0, 2.2, -0.4), "battle_vfx_anim.png", u7.COMBUST_WINGS, 64, 7.5, 17.5, 0.58);
                    poseFighter(v672, Vector3.new(v676 * 0.4, 3.8, 0), Vector3.new(1.22, 1.18, -6 * v676), 0.26, Enum.EasingStyle.Back).Completed:Wait();

                    if not v672.root.Parent then
                        return;
                    end;

                    spawnStripAnim(v672.root.Position + Vector3.new(0, 0.8, 0), "battle_vfx_anim.png", u7.SUPER_BREAK, 64, 5.5, 16.5, 0.56);
                    spawnScreenFlash(Color3_fromRGB_ret9:Lerp(Color3.new(1, 1, 1), 0.5), 0.5, 0.28);
                    local success3, result3 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    if not success3 then
                        u77 = math.max(u77, 0.9);
                        local v696 = os.clock() + 0.3;
                        u78 = math.max(u78, v696);
                    end;

                    task.wait((math.max(0.015, 0.2 / u22)));
                    v672.overrideStrip = nil;
                    v672.overrideFrame = nil;
                    v672.overrideFps = nil;
                    v672.overrideAt = nil;
                elseif v675 == "moonwish" then
                    local big = PetSprites[v672.petId].big;
                    local success3, result3 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    poseFighter(v672, Vector3.new(0, 1, 0) * (success3 and 0.4 or 2.1), Vector3.new(0.94, 1.08, 0), 0.21, Enum.EasingStyle.Quad).Completed:Wait();

                    if not v672.root.Parent then
                        return;
                    end;

                    local v697 = v672.root.Position + Vector3.new(v676 * 2.3, 2.5, 0);

                    if big and big.wave then
                        local v698 = spawnSpriteFlash(v697, big.sheet, big.wave, 3.8, 6.8, 1.05);

                        if v698 and not success3 then
                            local Sine = Enum.EasingStyle.Sine;
                            local v699 = {
                                Position = v697 + Vector3.new(0, 2.3, 0)
                            };
                            TweenService:Create(v698, TweenInfo.new(math.max(0.02, 0.76 / u22), Sine, Enum.EasingDirection.Out), v699):Play();
                        end;
                    end;

                    GameAudio.PlayBattleElement(v673, false, true);
                    poseFighter(v672, Vector3.new(0, 0, 0), Vector3.new(1.08, 0.92, 0), 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Wait();

                    if not v672.root.Parent then
                        return;
                    end;

                    for _, v in pairs(u57) do
                        if v.side == v672.side and v.alive then
                            local v700 = v.root.Position + Vector3.new(0, 2.9, 0);
                            spawn3DShockwave(v.home, Color3.fromRGB(157, 227, 255), 8, 0.56);

                            if big and big.explosion then
                                local v701 = spawnStripAnim(v700, big.sheet, big.explosion, 64, 2.2, 5.4, 0.68);

                                if v701 and not success3 then
                                    local Sine = Enum.EasingStyle.Sine;
                                    local v702 = {
                                        Position = v700 + Vector3.new(0, 1.8, 0)
                                    };
                                    TweenService:Create(v701, TweenInfo.new(math.max(0.02, 0.6 / u22), Sine, Enum.EasingDirection.Out), v702):Play();
                                end;
                            end;

                            if big and (big.sparkle and not success3) then
                                for i = -1, 1, 2 do
                                    local v703 = spawnSpriteFlash(v700 + Vector3.new(1.8 * i, -3, 0.2), big.sheet, big.sparkle, 1.2, 0.4, 0.72);
                                    local v704;

                                    if v703 then
                                        local Sine = Enum.EasingStyle.Sine;
                                        local v705 = {
                                            Position = v700 + Vector3.new(3 * i, 0.6, 0.2)
                                        };
                                        TweenService:Create(v703, TweenInfo.new(math.max(0.02, 0.62 / u22), Sine, Enum.EasingDirection.Out), v705):Play();
                                        v704 = i;
                                    else
                                        v704 = i;
                                    end;
                                end;
                            end;
                        end;
                    end;

                    task.wait((math.max(0.015, 0.48 / u22)));
                elseif v675 == "frosting_flurry" then
                    local big = PetSprites[v672.petId].big;
                    local success3, result3 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    poseFighter(v672, Vector3.new(0, success3 and 0.6 or 3.4, 0), Vector3.new(0.92, 1.12, 0), 0.24, Enum.EasingStyle.Quad).Completed:Wait();

                    if not v672.root.Parent then
                        return;
                    end;

                    if big and big.aura then
                        spawnSpriteFlash(v672.root.Position + Vector3.new(0, 2, 0), big.sheet, big.aura, 5, 10, 0.52);
                    end;

                    poseFighter(v672, Vector3.new(0, 0, 0), Vector3.new(1.15, 0.84, 0), 0.19, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Wait();

                    if not v672.root.Parent then
                        return;
                    end;

                    GameAudio.PlayBattleElement(v673, false, true);

                    if big and big.explosion then
                        for _, v in pairs(u57) do
                            if v.side == v672.side and v.alive then
                                local v706 = v.root.Position + Vector3.new(0, 2.4, 0);
                                spawnStripAnim(v706, big.sheet, big.explosion, 64, 4.8, 10, 0.58);

                                if not success3 and big.sparkle then
                                    for i = -1, 1 do
                                        local v707 = 5 - math.abs(i);
                                        local Vector3_new_ret = Vector3.new(i * 2.6, v707, 0);
                                        local v708 = spawnSpriteFlash(v706 + Vector3_new_ret, big.sheet, big.sparkle, 1.4, 0.6, 0.64);
                                        local v709;

                                        if v708 then
                                            local Sine = Enum.EasingStyle.Sine;
                                            local v710 = {
                                                Position = v706 + Vector3_new_ret - Vector3.new(0, 5, 0)
                                            };
                                            TweenService:Create(v708, TweenInfo.new(math.max(0.02, 0.55 / u22), Sine, Enum.EasingDirection.Out), v710):Play();
                                            v709 = i;
                                        else
                                            v709 = i;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;

                    task.wait((math.max(0.015, 0.16 / u22)));
                elseif v675 == "grand_encore" then
                    if u80 then
                        local Sine = Enum.EasingStyle.Sine;
                        local v711 = {
                            Brightness = 3.2,
                            Color = Color3_fromRGB_ret10
                        };
                        TweenService:Create(u80, TweenInfo.new(math.max(0.02, 0.22 / u22), Sine, Enum.EasingDirection.Out), v711):Play();
                    end;

                    spawnSkyBeam(Vector3.new(-12.5, 6004, -5999.5), Color3_fromRGB_ret10, 7.2, 0.6);
                    spawn3DShockwave(Vector3.new(-12.5, 6004, -5999.5), Color3_fromRGB_ret10, 24, 0.52);
                    poseFighter(v672, Vector3.new(v676 * 0.4, 2.4, 0), Vector3.new(1.12, 1.14, 0), 0.22, Enum.EasingStyle.Back).Completed:Wait();

                    if not v672.root.Parent then
                        return;
                    end;

                    for _, v in pairs(u57) do
                        if v.side == v672.side and v.alive then
                            spawnStripAnim(v.root.Position + Vector3.new(0, 2.8, 0), "battle_vfx_anim.png", u7.MAESTRO_BURST, 64, 4.2, 12, 0.54);
                        end;
                    end;

                    spawnScreenFlash(Color3_fromRGB_ret10:Lerp(Color3.new(1, 1, 1), 0.6), 0.58, 0.24);
                    local success3, result3 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    if not success3 then
                        u77 = math.max(u77, 0.45);
                        local v712 = os.clock() + 0.2;
                        u78 = math.max(u78, v712);
                    end;
                else
                    task.wait((math.max(0.015, 0.17 / u22)));
                end;

                if not v672.root.Parent then
                    return;
                end;

                if v675 ~= "midnight_choir" then
                    spawnUltimateImpact(v679, v675, v673);
                end;

                if not v677 and v675 ~= "midnight_choir" then
                    spawnStripAnim(v679 + Vector3.new(0, 1.2, 0), "battle_vfx_anim.png", u8[v673] or u7.FIRE_SLASH, 64, 5.8, 15, 0.44, v676 < 0);
                    spawnScreenFlash(v674:Lerp(Color3.new(1, 1, 1), 0.5), 0.62, 0.22);
                    local success3, result3 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    if not success3 then
                        u77 = math.max(u77, 0.95);
                        local v713 = os.clock() + 0.3;
                        u78 = math.max(u78, v713);
                    end;
                end;

                local v714 = PetSprites[v672.petId] and PetSprites[v672.petId].big;

                if (v675 == "good_boy" or (v675 == "riptide_bastion" or (v675 == "grove_awakening" or v675 == "midnight_beacon"))) and (v714 and v714.burst) then
                    for _, v in pairs(u57) do
                        if v.side == v672.side and v.alive then
                            spawnSpriteFlash(v.root.Position + Vector3.new(0, 4.5, 0), v714.sheet, v714.burst, 3, 11, 0.85);
                        end;
                    end;

                    local success3, result3 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    if not success3 then
                        local success4, result4 = pcall(function() -- Line: 360
                            -- upvalues: GuiService (ref)
                            return GuiService.ReducedMotionEnabled == true;
                        end);

                        if success4 then
                            success4 = result4 == true;
                        end;

                        if not success4 then
                            u77 = math.max(u77, 0.45);
                            local v715 = os.clock() + 0.2;
                            u78 = math.max(u78, v715);
                        end;
                    end;

                    task.wait((math.max(0.015, 0.35 / u22)));
                elseif v675 == "thunderhead" and (v714 and (v714.burst and v678)) then
                    spawnSpriteFlash(v678.root.Position + Vector3.new(0, 4.5, 0), v714.sheet, v714.burst, 3.4, 12, 0.6);
                    local success3, result3 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    if not success3 then
                        local success4, result4 = pcall(function() -- Line: 360
                            -- upvalues: GuiService (ref)
                            return GuiService.ReducedMotionEnabled == true;
                        end);

                        if success4 then
                            success4 = result4 == true;
                        end;

                        if not success4 then
                            u77 = math.max(u77, 0.5);
                            local v716 = os.clock() + 0.18;
                            u78 = math.max(u78, v716);
                        end;
                    end;

                    task.wait((math.max(0.015, 0.2 / u22)));
                elseif (v675 == "foxfire_blaze" or v675 == "pearl_cascade") and (v714 and v714.burst) then
                    for _, v in pairs(u57) do
                        if v.side ~= v672.side and v.alive then
                            spawnSpriteFlash(v.root.Position + Vector3.new(0, 3.6, 0), v714.sheet, v714.burst, 3.2, 12.5, 0.78);
                        end;
                    end;

                    task.wait((math.max(0.015, 0.22 / u22)));
                end;

                poseFighter(v672, Vector3.new(0, 0, 0), Vector3.new(1, 1, 0), 0.34, Enum.EasingStyle.Cubic);

                if u80 then
                    local Sine = Enum.EasingStyle.Sine;
                    local v717 = {
                        Brightness = 2.4,
                        Color = Color3.fromRGB(220, 240, 255)
                    };
                    TweenService:Create(u80, TweenInfo.new(math.max(0.02, 0.45 / u22), Sine, Enum.EasingDirection.Out), v717):Play();
                end;

                task.wait((math.max(0.015, 0.16 / u22)));

                return;
            end;

            local v718 = {
                starforged_nova = u6.SIGIL_IGNIS,
                drowning_eclipse = u6.SIGIL_VESPERA,
                verdict_spire = u6.SIGIL_AURELIUS,
                hollow_bell = u6.SIGIL_WARDEN,
                supernova_eclipse = u6.SIGIL_NYX,
                amber_entomb = u6.HIVE_SIGIL,
                abyssal_aria = u6.SIREN_SIGIL
            };
            local v719 = ({
                starforged_nova = Color3.fromRGB(255, 92, 46),
                drowning_eclipse = Color3.fromRGB(82, 198, 255),
                verdict_spire = Color3.fromRGB(255, 206, 84),
                hollow_bell = Color3.fromRGB(142, 92, 246),
                supernova_eclipse = Color3.fromRGB(238, 102, 208),
                amber_entomb = Color3.fromRGB(255, 176, 56),
                abyssal_aria = Color3.fromRGB(96, 214, 236)
            })[v675] or v674;
            local v720 = v718[v675] or u6.SIGIL_IGNIS;
            v672.attackUntil = os.clock() + math.max(0.02, 1.95 / u22);
            v672.bigMove = "ultimate";
            v672.moveAt = os.clock();

            if u80 then
                local Sine = Enum.EasingStyle.Sine;
                TweenService:Create(u80, TweenInfo.new(math.max(0.02, 0.25 / u22), Sine, Enum.EasingDirection.Out), {
                    Brightness = 3.8,
                    Color = v719
                }):Play();
            end;

            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                local Position = v672.root.Position;
                CFrame_lookAt_ret = CFrame.lookAt(Position + Vector3.new(-6.5, 2.2, 14.5), Position + Vector3.new(0, 1, 0));
                u73 = 39;
                u74 = os.clock() + math.max(0.02, 2 / u22);
                u75 = os.clock() + math.max(0.02, 0.9 / u22);
            end;

            spawnGroundSigil(v672.home, v720, 17, 1.45, 210);
            spawnVfx(v672.root.Position + Vector3.new(0, 1.5, -1.2), v720, 4, 15, 0.72, 120);
            spawn3DShockwave(v672.home, v719, 18, 0.55);
            spawnElementalBurst(v672.root.Position, v673, 2);
            poseFighter(v672, Vector3.new(1.2, 1.2, 0), Vector3.new(1.18, 0.88, 10), 0.42, Enum.EasingStyle.Sine).Completed:Wait();

            if not v672.root.Parent then
                return;
            end;

            local success2, result2 = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success2 then
                success2 = result2 == true;
            end;

            if not success2 then
                CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(-1.5, 6013.5, -5973), Vector3.new(-12.5, 6005.2, -5999.5));
                u73 = 50;
            end;

            spawnGroundSigil(Vector3.new(-12.5, 6004, -5999.5), v720, 19, 1.1, -240);
            spawnVfx(Vector3.new(-12.5, 6005.2, -5999.5), u6.LOCK_RETICLE, 12, 5.5, 0.34, 90);
            GameAudio.PlayBattleElement(v673, false, true);

            if v675 == "starforged_nova" then
                poseFighter(v672, Vector3.new(-4, 11.5, 0), Vector3.new(1.1, 1.15, -14), 0.24, Enum.EasingStyle.Quad).Completed:Wait();

                if not v672.root.Parent then
                    return;
                end;

                poseFighter(v672, Vector3.new(-12.5, 6004, -5999.5) - v672.home + Vector3.new(4.5, 0.8, 0), Vector3.new(1.38, 0.78, -22), 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In).Completed:Wait();

                if not v672.root.Parent then
                    return;
                end;

                spawnSkyBeam(Vector3.new(-12.5, 6004, -5999.5), v719, 7.5, 0.58);
                spawnVfx(Vector3.new(-12.5, 6007, -5999.5), u6.BOSS_XSTRIKE, 6, 22, 0.55, 25);
                spawn3DShockwave(Vector3.new(-12.5, 6004, -5999.5), Color3.fromRGB(255, 208, 96), 28, 0.56);
            elseif v675 == "drowning_eclipse" then
                spawnVfx(Vector3.new(-12.5, 6015, -6001.5), u6.SIGIL_VESPERA, 5, 16, 0.85, 60);
                poseFighter(v672, Vector3.new(-2, 3.2, 0), Vector3.new(1.12, 1.14, -8), 0.24, Enum.EasingStyle.Sine).Completed:Wait();

                if not v672.root.Parent then
                    return;
                end;

                for i, v in ipairs({ -3.5, 0.5, 4 }) do
                    local u721 = Vector3.new(-12.5, 6004, -5999.5) + Vector3.new(v, 0, (i - 2) * 3.5);
                    task.spawn(function() -- Line: 3647
                        -- upvalues: spawnVfx (ref), u721 (copy), u6 (ref), TweenService (ref), u22 (ref)
                        local v722 = spawnVfx(u721 + Vector3.new(0, 15, 0), u6.SKY_LANCE, 5.5, 7.5, 0.34, 0, Color3.fromRGB(132, 232, 255));

                        if v722 then
                            local Cubic = Enum.EasingStyle.Cubic;
                            local v723 = {
                                Position = u721
                            };
                            local In = Enum.EasingDirection.In;
                            TweenService:Create(v722, TweenInfo.new(math.max(0.02, 0.18 / u22), Cubic, In or Enum.EasingDirection.Out), v723):Play();
                        end;
                    end);
                    task.wait(0.08);

                    if not v672.root.Parent then
                        return;
                    end;

                    spawnVfx(u721 + Vector3.new(0, 1.5, 0), u6.WATER_SHATTER, 5, 13, 0.48, 35);
                end;

                spawnSkyBeam(Vector3.new(-12.5, 6004, -5999.5), v719, 6.2, 0.52);
                spawnVfx(Vector3.new(-12.5, 6006.5, -5999.5), u6.BOSS_XSTRIKE, 6, 20, 0.5, -20, Color3.fromRGB(168, 240, 255));
            elseif v675 == "verdict_spire" then
                spawnVfx(Vector3.new(-12.5, 6016, -5999.5), u6.SIGIL_AURELIUS, 6, 17, 0.85, 160);
                poseFighter(v672, Vector3.new(-2.5, 2.4, 0), Vector3.new(1.18, 1.05, -12), 0.28, Enum.EasingStyle.Quart).Completed:Wait();

                if not v672.root.Parent then
                    return;
                end;

                local v724 = spawnVfx(Vector3.new(-12.5, 6022, -5999.5), u6.SKY_LANCE, 8, 12, 0.42, 0);

                if v724 then
                    local Cubic = Enum.EasingStyle.Cubic;
                    local In = Enum.EasingDirection.In;
                    TweenService:Create(v724, TweenInfo.new(math.max(0.02, 0.16 / u22), Cubic, In or Enum.EasingDirection.Out), {
                        Position = Vector3.new(-12.5, 6005, -5999.5)
                    }):Play();
                end;

                task.wait(0.14);

                if not v672.root.Parent then
                    return;
                end;

                spawnSkyBeam(Vector3.new(-12.5, 6004, -5999.5), Color3.fromRGB(255, 214, 96), 8.5, 0.65);
                spawnVfx(Vector3.new(-12.5, 6006.2, -5999.5), u6.EARTH_SMASH, 6, 18, 0.55, 40);
                spawnVfx(Vector3.new(-12.5, 6007, -5999.5), u6.BOSS_XSTRIKE, 7, 21, 0.52, 15, Color3.fromRGB(255, 234, 148));
            elseif v675 == "hollow_bell" then
                poseFighter(v672, Vector3.new(-3, 2, 0), Vector3.new(1.22, 0.92, -14), 0.24, Enum.EasingStyle.Back).Completed:Wait();

                if not v672.root.Parent then
                    return;
                end;

                spawnVfx(Vector3.new(-12.5, 6011.5, -5999.5), u6.BELL_TOLL, 5, 19, 0.78, 0);
                spawn3DShockwave(Vector3.new(-12.5, 6004, -5999.5), Color3.fromRGB(68, 224, 214), 22, 0.44);
                local success3, result3 = pcall(function() -- Line: 360
                    -- upvalues: GuiService (ref)
                    return GuiService.ReducedMotionEnabled == true;
                end);

                if success3 then
                    success3 = result3 == true;
                end;

                if not success3 then
                    u77 = math.max(u77, 0.75);
                    local v725 = os.clock() + 0.2;
                    u78 = math.max(u78, v725);
                end;

                task.wait(0.22);

                if not v672.root.Parent then
                    return;
                end;

                spawnSkyBeam(Vector3.new(-12.5, 6004, -5999.5), Color3.fromRGB(152, 88, 246), 7.8, 0.6);
                spawnVfx(Vector3.new(-12.5, 6006.8, -5999.5), u6.BOSS_XSTRIKE, 7, 22, 0.54, -25, Color3.fromRGB(122, 246, 238));
                spawn3DShockwave(Vector3.new(-12.5, 6004, -5999.5), Color3.fromRGB(168, 102, 255), 30, 0.58);
            elseif v675 == "amber_entomb" then
                poseFighter(v672, Vector3.new(-2, 2.6, 0), Vector3.new(1.2, 1.08, -10), 0.26, Enum.EasingStyle.Back).Completed:Wait();

                if not v672.root.Parent then
                    return;
                end;

                for i = 1, PetBattleConfig.MAX_LEASH_SLOTS do
                    local v726 = u57["ally_" .. tostring(i)];
                    local v727;

                    if v726 and v726.present then
                        spawnVfx(Vector3.new(v726.home.X, 6002.2, v726.home.Z), u6.AMBER_CRYSTALS, 3, 10, 0.62, 0);
                        spawn3DShockwave(v726.home, Color3.fromRGB(255, 196, 84), 9, 0.4);
                        task.wait((math.max(0.02, 0.07 / u22)));
                        v727 = i;
                    else
                        v727 = i;
                    end;
                end;

                spawnSkyBeam(Vector3.new(-12.5, 6004, -5999.5), Color3.fromRGB(255, 186, 64), 7.6, 0.6);
                spawnVfx(Vector3.new(-12.5, 6006.8, -5999.5), u6.BOSS_XSTRIKE, 7, 21, 0.52, 18, Color3.fromRGB(255, 226, 150));
                spawn3DShockwave(Vector3.new(-12.5, 6004, -5999.5), Color3.fromRGB(255, 214, 120), 30, 0.58);
            elseif v675 == "abyssal_aria" then
                poseFighter(v672, Vector3.new(-1.5, 3.6, 0), Vector3.new(1.12, 1.14, -8), 0.28, Enum.EasingStyle.Sine).Completed:Wait();

                if not v672.root.Parent then
                    return;
                end;

                spawnVfx(Vector3.new(-12.5, 6014, -6000.5), u6.SIREN_SIGIL, 6, 18, 0.9, -140);

                for i, v in ipairs({ Color3.fromRGB(110, 226, 240), Color3.fromRGB(168, 120, 236), Color3.fromRGB(110, 226, 240) }) do
                    spawn3DShockwave(v672.home, v, 26 + i * 8, 0.5);
                    task.wait((math.max(0.02, 0.1 / u22)));
                end;

                spawnWaterGeysers(Vector3.new(-12.5, 6004, -5999.5), 5, 6.5, 9);
                spawnSkyBeam(Vector3.new(-12.5, 6004, -5999.5), Color3.fromRGB(96, 214, 236), 6.8, 0.55);
                spawnVfx(Vector3.new(-12.5, 6006.6, -5999.5), u6.BOSS_XSTRIKE, 6, 20, 0.5, -24, Color3.fromRGB(176, 240, 255));
            else
                poseFighter(v672, Vector3.new(-2, 4.5, 0), Vector3.new(1.22, 1.1, -10), 0.22, Enum.EasingStyle.Sine).Completed:Wait();

                if not v672.root.Parent then
                    return;
                end;

                task.spawn(spawn3DProjectile, v672.root.Position + Vector3.new(-3, 5, -6), Vector3.new(-12.5, 6004, -5999.5), "Water", true);
                spawn3DProjectile(v672.root.Position + Vector3.new(-3, 5, 6), Vector3.new(-12.5, 6004, -5999.5), "Fire", true);

                if not v672.root.Parent then
                    return;
                end;

                spawnSkyBeam(Vector3.new(-12.5, 6004, -5999.5), Color3.fromRGB(244, 108, 212), 8.2, 0.62);
                spawnVfx(Vector3.new(-12.5, 6007, -5999.5), u6.SIGIL_NYX, 5, 22, 0.65, 180);
                spawnVfx(Vector3.new(-12.5, 6006.8, -5999.5), u6.BOSS_XSTRIKE, 7, 23, 0.54, 30, Color3.fromRGB(255, 222, 148));
                spawnVfx(Vector3.new(-12.5, 6006.5, -5999.5), u6.FIREFLY_NOVA, 6, 18, 0.58, -90);
            end;

            spawnScreenFlash(v719:Lerp(Color3.new(1, 1, 1), 0.55), 0.42, 0.32);
            spawnUltimateImpact(Vector3.new(-12.5, 6004, -5999.5), v675, v673);
            local success3, result3 = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success3 then
                success3 = result3 == true;
            end;

            if not success3 then
                u77 = math.max(u77, 1.35);
                local v728 = os.clock() + 0.42;
                u78 = math.max(u78, v728);
            end;

            task.wait((math.max(0.015, 0.28 / u22)));

            if v672.root.Parent then
                poseFighter(v672, Vector3.new(0, 0, 0), Vector3.new(1, 1, 0), 0.38, Enum.EasingStyle.Cubic);
            end;

            if u80 then
                local Sine = Enum.EasingStyle.Sine;
                local v729 = {
                    Brightness = 2.4,
                    Color = Color3.fromRGB(220, 240, 255)
                };
                TweenService:Create(u80, TweenInfo.new(math.max(0.02, 0.52 / u22), Sine, Enum.EasingDirection.Out), v729):Play();
            end;

            task.wait((math.max(0.015, 0.18 / u22)));
        end,

        PlayHit = function(p730: string?, p731: number, p732: string?, p733: boolean, p734: boolean, p735: string?, p736: string?) -- Line: 4020, Name: PlayHit
            -- upvalues: u57 (ref), Color3_fromRGB_ret10 (ref), u18 (ref), GuiService (ref), u22 (ref), TweenService (ref), spawnDamagePopup (copy), spawnElementalBurst (copy), u8 (ref), spawnStripAnim (copy), GameAudio (ref), u7 (ref), spawnScreenFlash (copy), spawn3DShockwave (copy), u77 (ref), u78 (ref)
            local u737;

            if p730 then
                u737 = u57[p730];
            else
                u737 = nil;
            end;

            if not u737 then
                return;
            end;

            local v738;

            if p736 then
                v738 = u57[p736];
            else
                v738 = nil;
            end;

            local v739 = p732 or u737.element;
            local v740;

            if p734 or p733 then
                v740 = Color3_fromRGB_ret10;
            else
                v740 = u18[v739] or Color3.new(1, 1, 1);
            end;

            local v741 = u737.side == "ally";
            u737.hitAt = os.clock();
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                local u742 = u737.side == "enemy" and 1 or -1;
                local u743 = p734 or p733;
                local v744;

                if p734 then
                    v744 = math.max(0.02, 0.094 / u22);
                else
                    v744 = not p733 and 0 or math.max(0.02, 0.066 / u22);
                end;

                u737.holdUntil = u737.hitAt + v744;

                if v738 and u743 then
                    v738.holdUntil = u737.holdUntil;
                end;

                task.delay(v744, function() -- Line: 4035
                    -- upvalues: u737 (copy), u742 (copy), u743 (copy), TweenService (ref), u22 (ref)
                    if not u737.root.Parent then
                        return;
                    end;

                    local recoil = u737.recoil;
                    local Quart = Enum.EasingStyle.Quart;
                    local v745 = {
                        Value = Vector3.new(u742 * (u743 and 1.2 or 0.64), 0.22, u742 * 12)
                    };
                    local v746 = TweenService:Create(recoil, TweenInfo.new(math.max(0.02, 0.085 / u22), Quart, Enum.EasingDirection.Out), v745);
                    v746:Play();
                    v746.Completed:Wait();

                    if u737.root.Parent then
                        local Back = Enum.EasingStyle.Back;
                        TweenService:Create(u737.recoil, TweenInfo.new(math.max(0.02, 0.24 / u22), Back, Enum.EasingDirection.Out), {
                            Value = Vector3.new(0, 0, 0)
                        }):Play();
                    end;
                end);
            end;

            spawnDamagePopup(u737.root.Position, p731, v739, p733, p734, p735);
            spawnElementalBurst(u737.root.Position, v739, p734 and 2.35 or (p733 and 1.4 or 0.85));
            local v747 = u8[v739];

            if v747 then
                spawnStripAnim(u737.root.Position + Vector3.new(0, 0.5, 0), "battle_vfx_anim.png", v747, 64, 3.6, p734 and 12.2 or (p733 and 9.8 or 7.6), 0.34, v741);
            end;

            if not p734 then
                if not (v738 and v738.dragon) then
                    GameAudio.PlayBattleElement(v739, true, p733);
                end;

                if p733 then
                    spawnStripAnim(u737.root.Position + Vector3.new(0, 0.6, 0), "battle_vfx_anim.png", u7.CRIT_BURST, 64, 3.4, 10.2, 0.3);
                    spawn3DShockwave(u737.home, v740, 10, 0.29);
                    local success2, result2 = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success2 then
                        success2 = result2 == true;
                    end;

                    if success2 then
                        return;
                    end;

                    u77 = math.max(u77, 0.48);
                    local v748 = os.clock() + 0.16;
                    u78 = math.max(u78, v748);
                end;

                return;
            end;

            GameAudio.Play("BattleBreak");
            spawnStripAnim(u737.root.Position + Vector3.new(0, 0.7, 0), "battle_vfx_anim.png", u7.BREAK_SHATTER, 64, 5, 14.5, 0.44);
            spawnScreenFlash(Color3.fromRGB(255, 224, 132), 0.64, 0.22);
            spawn3DShockwave(u737.home, v740, 17, 0.46);
            local success2, result2 = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success2 then
                success2 = result2 == true;
            end;

            if success2 then
                return;
            end;

            u77 = math.max(u77, 1.05);
            local v749 = os.clock() + 0.3;
            u78 = math.max(u78, v749);
        end,

        PlaySuperBreak = function(p750: string?, p751: number, p752: string?, p753: number?) -- Line: 4066, Name: PlaySuperBreak
            -- upvalues: u57 (ref), GameAudio (ref), spawnSuperBreakCallout (copy), spawnStripAnim (copy), u7 (ref), spawn3DShockwave (copy), u18 (ref), Color3_fromRGB_ret10 (ref), spawnElementalBurst (copy), spawnScreenFlash (copy), Color3_fromRGB_ret9 (ref), GuiService (ref), u77 (ref), u78 (ref)
            local v754;

            if p750 then
                v754 = u57[p750];
            else
                v754 = nil;
            end;

            if not v754 then
                return;
            end;

            local v755 = p753 or 0;
            local v756 = p752 or "Fire";
            v754.hitAt = os.clock();
            GameAudio.Play("BattleBreak");
            spawnSuperBreakCallout(v754.root.Position, p751, v756, v755);
            spawnStripAnim(v754.root.Position + Vector3.new(0, 0.8, 0), "battle_vfx_anim.png", u7.SUPER_BREAK, 64, 5.4, 15 + v755 * 2, 0.48);
            spawn3DShockwave(v754.home, u18[v756] or Color3_fromRGB_ret10, 13 + v755 * 3, 0.38);
            spawnElementalBurst(v754.root.Position, v756, 1.65);

            if v755 == 0 then
                spawnScreenFlash(Color3_fromRGB_ret9:Lerp(Color3_fromRGB_ret10, 0.5), 0.72, 0.18);
            end;

            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if success then
                return;
            end;

            u77 = math.max(u77, 0.48);
            local v757 = os.clock() + 0.18;
            u78 = math.max(u78, v757);
        end,

        PlayWaveEntry = function(p758: string?, p759: string?, p760: string?) -- Line: 4083, Name: PlayWaveEntry
            -- upvalues: u57 (ref), PetSprites (ref), GameAudio (ref), GuiService (ref), spawnStripAnim (copy), u7 (ref), poseFighter (ref), u22 (ref), spawnAfterimage (copy), Color3_fromRGB_ret9 (ref), spawn3DShockwave (copy), Color3_fromRGB_ret10 (ref), spawnScreenFlash (copy), spawn3DFloat (copy), u77 (ref), u78 (ref)
            local u761;

            if p758 then
                u761 = u57[p758];
            else
                u761 = nil;
            end;

            local v762;

            if u761 and PetSprites[u761.petId] then
                v762 = PetSprites[u761.petId].big;
            else
                v762 = nil;
            end;

            GameAudio.PlayBattleElement(p759 or "Fire", false, true);

            if u761 and u761.root.Parent then
                local success, result = pcall(function() -- Line: 360
                    -- upvalues: GuiService (ref)
                    return GuiService.ReducedMotionEnabled == true;
                end);

                if success then
                    success = result == true;
                end;

                if not success then
                    if v762 and v762.jump then
                        u761.overrideStrip = v762.jump;
                        u761.overrideFrame = 0;
                        u761.overrideFps = 12;
                        u761.overrideAt = os.clock();
                    end;

                    spawnStripAnim(u761.root.Position - Vector3.new(0, 1.4, 0), "battle_vfx_anim.png", u7.THRUSTER, 64, 4.4, 7.6, 0.26, false, nil, 90);
                    poseFighter(u761, Vector3.new(4, 9.5, 0), Vector3.new(1.12, 1.15, 12), 0.18, Enum.EasingStyle.Quad).Completed:Wait();

                    if u761.root.Parent then
                        if v762 and v762.jump then
                            u761.overrideStrip = v762.jump;
                            u761.overrideFrame = 1;
                            u761.overrideFps = 12;
                            u761.overrideAt = os.clock();
                        end;

                        for i = 1, 3 do
                            task.delay(math.max(0.02, (i - 1) * 0.045 / u22), function() -- Line: 4095
                                -- upvalues: spawnAfterimage (ref), u761 (copy), Color3_fromRGB_ret9 (ref)
                                spawnAfterimage(u761, Color3_fromRGB_ret9, 0.26);
                            end);
                            local _ = i;
                        end;

                        poseFighter(u761, Vector3.new(12.2, 6003.6, -6000) - u761.home - Vector3.new(3.5, 0, 0), Vector3.new(1.3, 0.85, 22), 0.16, Enum.EasingStyle.Cubic, Enum.EasingDirection.In).Completed:Wait();
                    end;
                end;
            end;

            if v762 and v762.explosion then
                spawnStripAnim(Vector3.new(12.2, 6005.1, -6000), v762.sheet, v762.explosion, 64, 7, 18, 0.48);
            else
                spawnStripAnim(Vector3.new(12.2, 6005.1, -6000), "battle_vfx_anim.png", u7.FIRE_SLASH, 64, 6, 16, 0.45);
            end;

            spawnStripAnim(Vector3.new(12.2, 6005.4, -6000), "battle_vfx_anim.png", u7.SUPER_BREAK, 64, 6, 17, 0.52);
            spawn3DShockwave(Vector3.new(12.2, 6000.35, -6000), Color3_fromRGB_ret9, 26, 0.52);
            spawn3DShockwave(Vector3.new(12.2, 6000.37, -6000), Color3_fromRGB_ret10, 17, 0.38);
            spawnScreenFlash(Color3_fromRGB_ret9:Lerp(Color3.new(1, 1, 1), 0.5), 0.55, 0.24);
            spawn3DFloat(Vector3.new(12.2, 6008.8003, -6000), p760 or "METEORIC ENTRY!", Color3_fromRGB_ret9, true, nil, "COMBUSTION");
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                u77 = math.max(u77, 0.85);
                local v763 = os.clock() + 0.28;
                u78 = math.max(u78, v763);
            end;

            if u761 and u761.root.Parent then
                task.delay(0.14, function() -- Line: 4115
                    -- upvalues: u761 (copy), poseFighter (ref)
                    if u761.root.Parent then
                        local v764 = u761;
                        v764.overrideStrip = nil;
                        v764.overrideFrame = nil;
                        v764.overrideFps = nil;
                        v764.overrideAt = nil;
                        poseFighter(u761, Vector3.new(0, 0, 0), Vector3.new(1, 1, 0), 0.28, Enum.EasingStyle.Cubic);
                    end;
                end);
            end;
        end,

        PlayHeal = function(p765: string?, p766: number, p767: string?) -- Line: 4123, Name: PlayHeal
            -- upvalues: u57 (ref), PetSprites (ref), spawnSpriteFlash (copy), GameAudio (ref), spawnElementalBurst (copy), spawn3DShockwave (copy), spawn3DFloat (copy)
            local v768;

            if p765 then
                v768 = u57[p765];
            else
                v768 = nil;
            end;

            if not v768 then
                return;
            end;

            if p767 == "BETWEEN LIFE AND DEATH" then
                local v769 = PetSprites[17114] and PetSprites[17114].big;

                if v769 and v769.burst then
                    spawnSpriteFlash(v768.root.Position + Vector3.new(0, 2, 0), v769.sheet, v769.burst, 2, 5.6, 0.7);
                end;
            end;

            GameAudio.Play("BattleHeal");
            spawnElementalBurst(v768.root.Position, "Air", 1, Vector3.new(0, 1, 0.05));
            spawn3DShockwave(v768.home, Color3.fromRGB(88, 212, 146), 10, 0.4);
            spawn3DFloat(v768.root.Position, "+" .. tostring(p766) .. (not p767 and "" or " " .. p767), Color3.fromRGB(108, 242, 162), false);
        end,

        PlayShield = function(p770: string?, p771: number) -- Line: 4137, Name: PlayShield
            -- upvalues: u57 (ref), GameAudio (ref), spawnElementalBurst (copy), spawn3DShockwave (copy), spawn3DFloat (copy)
            local v772;

            if p770 then
                v772 = u57[p770];
            else
                v772 = nil;
            end;

            if not v772 then
                return;
            end;

            GameAudio.Play("BattleShield");
            spawnElementalBurst(v772.root.Position, "Water", 0.9, Vector3.new(0, 1, 0.05));
            spawn3DShockwave(v772.home, Color3.fromRGB(116, 212, 255), 11, 0.4);
            spawn3DFloat(v772.root.Position, "+" .. tostring(p771) .. " SHIELD", Color3.fromRGB(142, 224, 255), false);
        end,

        PlaySummon = function(p773: string?, p774: string?, p775: string?) -- Line: 4145, Name: PlaySummon
            -- upvalues: u57 (ref), u18 (ref), GameAudio (ref), spawnGroundSigil (copy), u6 (ref), spawnVfx (copy), spawnElementalBurst (copy), spawn3DShockwave (copy), spawn3DFloat (copy), TweenService (ref), u22 (ref)
            local v776;

            if p773 then
                v776 = u57[p773];
            else
                v776 = nil;
            end;

            if not v776 then
                return;
            end;

            local v777 = p774 or "Fire";
            local v778 = u18[v777] or Color3.fromRGB(255, 214, 108);
            GameAudio.PlayBattleElement(v777, false, true);
            spawnGroundSigil(v776.home, u6.FIREFLY_NOVA, 12, 0.72, 180);
            spawnVfx(v776.home + Vector3.new(0, 1, 0), u6.FIREFLY_NOVA, 3, 11.5, 0.5, 90, v778);
            spawnElementalBurst(v776.home, v777, 1.4);
            spawn3DShockwave(v776.home, v778, 13, 0.42);
            spawn3DFloat(v776.home + Vector3.new(0, 1.5, 0), p775 or "REINFORCEMENT!", Color3.fromRGB(255, 214, 108), true);
            v776.pose.Value = Vector3.new(0.25, 0.25, 0);
            local Back = Enum.EasingStyle.Back;
            TweenService:Create(v776.pose, TweenInfo.new(math.max(0.02, 0.34 / u22), Back, Enum.EasingDirection.Out), {
                Value = Vector3.new(1, 1, 0)
            }):Play();
        end,

        PlayWaveTransition = function(p779: number, p780: number) -- Line: 4160, Name: PlayWaveTransition
            -- upvalues: GameAudio (ref), spawn3DShockwave (copy), spawnGroundSigil (copy), u6 (ref), spawn3DFloat (copy), GuiService (ref), u77 (ref), u78 (ref), PetBattleConfig (ref), u57 (ref), TweenService (ref), u22 (ref)
            GameAudio.Play("BattleSkillConfirm");
            spawn3DShockwave(Vector3.new(12, 6000.2, -6000), Color3.fromRGB(246, 196, 104), 26, 0.58);
            spawn3DShockwave(Vector3.new(12, 6000.2, -6000), Color3.fromRGB(108, 213, 201), 18, 0.42);
            spawnGroundSigil(Vector3.new(12, 6000.2, -6000), u6.FIREFLY_NOVA, 22, 0.78, 120);
            spawn3DFloat(Vector3.new(4, 6009.2, -6000), string.format("WAVE %d / %d · AV RESET!", p779, p780), Color3.fromRGB(255, 224, 122), true);
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                u77 = math.max(u77, 0.45);
                local v781 = os.clock() + 0.24;
                u78 = math.max(u78, v781);
            end;

            for i = 1, PetBattleConfig.MAX_ENEMY_SLOTS do
                local u782 = u57["enemy_" .. tostring(i)];
                local v783;

                if u782 and (u782.present and u782.alive) then
                    u782.pose.Value = Vector3.new(0.25, 0.25, 0);
                    task.delay((i - 1) * 0.06, function() -- Line: 4172
                        -- upvalues: u782 (copy), TweenService (ref), u22 (ref)
                        if u782.root.Parent then
                            local Back = Enum.EasingStyle.Back;
                            TweenService:Create(u782.pose, TweenInfo.new(math.max(0.02, 0.34 / u22), Back, Enum.EasingDirection.Out), {
                                Value = Vector3.new(1, 1, 0)
                            }):Play();
                        end;
                    end);
                    v783 = i;
                else
                    v783 = i;
                end;
            end;
        end,

        PlayTeamSwapOut = function(p784: string) -- Line: 4182, Name: PlayTeamSwapOut
            -- upvalues: GameAudio (ref), spawn3DFloat (copy), GuiService (ref), u22 (ref), CFrame_lookAt_ret (ref), u73 (ref), u74 (ref), u75 (ref), spawn3DShockwave (copy), PetBattleConfig (ref), u57 (ref), poseFighter (ref)
            GameAudio.Play("BattleSkillConfirm");
            spawn3DFloat(Vector3.new(-12.5, 6010.4, -5999.5), p784, Color3.fromRGB(214, 240, 250), true);
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if success then
                task.wait((math.max(0.015, 0.5 / u22)));

                return;
            end;

            CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(-6.5, 6010.5, -5975.5), Vector3.new(-12.5, 6005.2, -5999.5));
            u73 = 48;
            u74 = os.clock() + math.max(0.02, 2.4 / u22);
            u75 = os.clock() + math.max(0.02, 2.4 / u22);
            spawn3DShockwave(Vector3.new(-12.5, 6000.3, -5999.5), Color3.fromRGB(108, 213, 201), 20, 0.5);

            for i = 1, PetBattleConfig.MAX_LEASH_SLOTS do
                local u785 = u57["ally_" .. tostring(i)];
                local v786;

                if u785 and u785.present then
                    task.delay(math.max(0.02, (i - 1) * 0.08 / u22), function() -- Line: 4198
                        -- upvalues: u785 (copy), poseFighter (ref)
                        if not u785.root.Parent then
                            return;
                        end;

                        poseFighter(u785, Vector3.new(0.6, 2.2, 0), Vector3.new(0.9, 1.15, 0), 0.16, Enum.EasingStyle.Quad).Completed:Wait();

                        if not u785.root.Parent then
                            return;
                        end;

                        poseFighter(u785, Vector3.new(-18, 6, 0), Vector3.new(0.12, 0.12, -30), 0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                    end);
                    v786 = i;
                else
                    v786 = i;
                end;
            end;

            task.wait((math.max(0.015, 0.72 / u22)));
        end,

        PlayTeamSwapIn = function(p787: string) -- Line: 4210, Name: PlayTeamSwapIn
            -- upvalues: PetBattleConfig (ref), u57 (ref), GuiService (ref), GameAudio (ref), spawn3DFloat (copy), u22 (ref), CFrame_lookAt_ret (ref), u73 (ref), u74 (ref), u75 (ref), spawnGroundSigil (copy), u6 (ref), poseFighter (ref), spawn3DShockwave (copy), spawnElementalBurst (copy), u77 (ref), u78 (ref), TweenService (ref), spawnScreenFlash (copy)
            local v788 = {};

            for i = 1, PetBattleConfig.MAX_LEASH_SLOTS do
                local v789 = u57["ally_" .. tostring(i)];
                local v790;

                if v789 then
                    if v789.present then
                        local success, result = pcall(function() -- Line: 360
                            -- upvalues: GuiService (ref)
                            return GuiService.ReducedMotionEnabled == true;
                        end);

                        if success then
                            success = result == true;
                        end;

                        if success then
                            v789.offset.Value = Vector3.new(0, 0, 0);
                            v789.pose.Value = Vector3.new(1, 1, 0);
                            v790 = i;
                        else
                            v789.offset.Value = Vector3.new(0, 16, 0);
                            v789.pose.Value = Vector3.new(0.7, 1.35, 0);
                            table.insert(v788, v789);
                            v790 = i;
                        end;
                    else
                        v789.offset.Value = Vector3.new(0, 0, 0);
                        v789.pose.Value = Vector3.new(1, 1, 0);
                        v790 = i;
                    end;
                else
                    v790 = i;
                end;
            end;

            GameAudio.Play("BattleUltimate");
            spawn3DFloat(Vector3.new(-12.5, 6011.2, -5999.5), p787, Color3.fromRGB(255, 224, 122), true);

            if #v788 == 0 then
                task.wait((math.max(0.015, 0.5 / u22)));

                return;
            end;

            CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(-6.5, 6010.5, -5975.5), Vector3.new(-12.5, 6005.2, -5999.5));
            u73 = 46;
            u74 = os.clock() + math.max(0.02, 1.9 / u22);
            u75 = os.clock() + math.max(0.02, 1.5 / u22);
            spawnGroundSigil(Vector3.new(-12.5, 6000.25, -5999.5), u6.FIREFLY_NOVA, 22, 1.1, 160);

            for i, v in ipairs(v788) do
                task.delay(math.max(0.02, ((i - 1) * 0.16 + 0.1) / u22), function() -- Line: 4239
                    -- upvalues: v (copy), poseFighter (ref), spawn3DShockwave (ref), spawnElementalBurst (ref), GuiService (ref), u77 (ref), u78 (ref), TweenService (ref), u22 (ref)
                    if not v.root.Parent then
                        return;
                    end;

                    poseFighter(v, Vector3.new(0, 0, 0), Vector3.new(0.85, 1.2, 0), 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Wait();

                    if not v.root.Parent then
                        return;
                    end;

                    spawn3DShockwave(Vector3.new(v.home.X, 6000.3, v.home.Z), Color3.fromRGB(255, 214, 108), 9, 0.36);
                    spawnElementalBurst(v.home + Vector3.new(0, 0.6, 0), v.element, 1);
                    local success, result = pcall(function() -- Line: 360
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled == true;
                    end);

                    if success then
                        success = result == true;
                    end;

                    if not success then
                        u77 = math.max(u77, 0.35);
                        local v791 = os.clock() + 0.14;
                        u78 = math.max(u78, v791);
                    end;

                    local Quad = Enum.EasingStyle.Quad;
                    local v792 = TweenService:Create(v.pose, TweenInfo.new(math.max(0.02, 0.1 / u22), Quad, Enum.EasingDirection.Out), {
                        Value = Vector3.new(1.28, 0.78, 0)
                    });
                    v792:Play();
                    v792.Completed:Wait();

                    if v.root.Parent then
                        local Back = Enum.EasingStyle.Back;
                        TweenService:Create(v.pose, TweenInfo.new(math.max(0.02, 0.26 / u22), Back, Enum.EasingDirection.Out), {
                            Value = Vector3.new(1, 1, 0)
                        }):Play();
                    end;
                end);
            end;

            task.wait((math.max(0.015, ((#v788 - 1) * 0.16 + 0.1 + 0.42) / u22)));
            spawnScreenFlash(Color3.fromRGB(255, 236, 176), 0.5, 0.3);
            spawn3DShockwave(Vector3.new(-12.5, 6000.3, -5999.5), Color3.fromRGB(246, 196, 104), 24, 0.5);
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                u77 = math.max(u77, 0.5);
                local v793 = os.clock() + 0.22;
                u78 = math.max(u78, v793);
            end;

            task.wait((math.max(0.015, 0.45 / u22)));
        end,

        PlayTurbulence = function(p794: string, p795: string?, p796: string?) -- Line: 4256, Name: PlayTurbulence
            -- upvalues: u18 (ref), GameAudio (ref), spawnGroundSigil (copy), u6 (ref), spawnVfx (copy), spawn3DShockwave (copy), spawn3DFloat (copy), GuiService (ref), u77 (ref), u78 (ref)
            local v797 = p795 or "Fire";
            local v798 = u18[v797] or Color3.fromRGB(255, 214, 108);
            GameAudio.PlayBattleElement(v797, false, true);
            spawnGroundSigil(Vector3.new(2, 6000.2, -6000), u6.FIREFLY_NOVA, 28, 0.9, 220);
            spawnVfx(Vector3.new(2, 6003.2, -6000), u6.FIREFLY_NOVA, 4.5, 18, 0.56, 120, v798);
            spawn3DShockwave(Vector3.new(2, 6000.2, -6000), v798, 28, 0.52);
            spawn3DShockwave(Vector3.new(2, 6000.2, -6000), Color3.fromRGB(255, 228, 138), 20, 0.4);
            spawn3DFloat(Vector3.new(2, 6009.6, -6000), (p796 or "MEMORY TURBULENCE: ") .. p794, Color3.fromRGB(255, 224, 122), true);
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if success then
                return;
            end;

            u77 = math.max(u77, 0.55);
            local v799 = os.clock() + 0.26;
            u78 = math.max(u78, v799);
        end,

        PlayHazardMark = function(p800: string?, p801: string?, p802: string) -- Line: 4268, Name: PlayHazardMark
            -- upvalues: setStormMark (copy), u57 (ref), spawn3DFloat (copy), Color3_fromRGB_ret11 (copy)
            setStormMark(p800, true);
            local v803;

            if p800 then
                v803 = u57[p800];
            else
                v803 = nil;
            end;

            if v803 and v803.present then
                spawn3DFloat(v803.root.Position + Vector3.new(0, 4.2, 0), p802, Color3_fromRGB_ret11, p801 ~= nil);
            end;
        end,

        PlayHazardDispersed = function(p804: string?, p805: string?, p806: string) -- Line: 4275, Name: PlayHazardDispersed
            -- upvalues: u57 (ref), u350 (copy), dropStormRing (copy), spawnVfx (copy), u6 (ref), spawn3DShockwave (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret14 (copy), spawnScreenFlash (copy), spawn3DFloat (copy), GuiService (ref), u77 (ref), u78 (ref), u22 (ref)
            local v807;

            if p805 then
                v807 = u57[p805];
            else
                v807 = nil;
            end;

            local v808;

            if v807 and v807.present then
                v808 = Vector3.new(v807.home.X, 6000.38, v807.home.Z);
            else
                v808 = nil;
            end;

            if not v808 then
                if u350.ring then
                    v808 = u350.ring.Position;
                else
                    v808 = nil;
                end;

                if not v808 then
                    local v809;

                    if p804 then
                        v809 = u57[p804];
                    else
                        v809 = nil;
                    end;

                    local v810;

                    if v809 and v809.present then
                        v810 = Vector3.new(v809.home.X, 6000.38, v809.home.Z);
                    else
                        v810 = nil;
                    end;

                    v808 = v810 or Vector3.new(0, 6000, -6000);
                end;
            end;

            u350.markKey = nil;
            dropStormRing(true);
            spawnVfx(v808 + Vector3.new(0, 1.4, 0), u6.STORM_DISPERSE, 4, 18, 0.62, 90);
            spawn3DShockwave(v808, Color3_fromRGB_ret12, 19, 0.52);
            spawn3DShockwave(v808, Color3_fromRGB_ret14, 12, 0.4);
            spawnScreenFlash(Color3.fromRGB(255, 238, 176), 0.62, 0.26);
            spawn3DFloat(v808 + Vector3.new(0, 6.2, 0), p806, Color3_fromRGB_ret12, true);
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                u77 = math.max(u77, 0.45);
                local v811 = os.clock() + 0.2;
                u78 = math.max(u78, v811);
            end;

            task.wait((math.max(0.015, 0.55 / u22)));
        end,

        PlayStormPhase = function(p812: string?, p813: string) -- Line: 4287, Name: PlayStormPhase
            -- upvalues: u57 (ref), u350 (copy), stormRest (copy), spawnGroundSigil (copy), u6 (ref), spawn3DShockwave (copy), Color3_fromRGB_ret13 (copy), spawnScreenFlash (copy), GuiService (ref), u77 (ref), u78 (ref), spawn3DFloat (copy), u22 (ref)
            local v814;

            if p812 then
                v814 = u57[p812];
            else
                v814 = nil;
            end;

            local v815 = not v814 and Vector3.new(0, 6000, -6000) or v814.home;
            u350.phase2 = true;
            stormRest();
            spawnGroundSigil(v815, u6.STORM_SIGIL, 15, 1.3, 220);
            spawn3DShockwave(v815, Color3_fromRGB_ret13, 36, 0.72);
            spawn3DShockwave(v815, Color3.fromRGB(96, 98, 226), 24, 0.52);
            spawnScreenFlash(Color3.fromRGB(78, 196, 204), 0.7, 0.36);
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                u77 = math.max(u77, 0.6);
                local v816 = os.clock() + 0.3;
                u78 = math.max(u78, v816);
            end;

            spawn3DFloat(v815 + Vector3.new(0, 7.5, 0), p813, Color3_fromRGB_ret13, true);
            task.wait((math.max(0.015, 0.65 / u22)));
        end,

        PlayGuardUp = function(p817: string?) -- Line: 4300, Name: PlayGuardUp
            -- upvalues: u57 (ref), TweenService (ref), u22 (ref), spawnGroundSigil (copy), u6 (ref), spawn3DFloat (copy)
            local v818;

            if p817 then
                v818 = u57[p817];
            else
                v818 = nil;
            end;

            if not (v818 and v818.present) then
                return;
            end;

            v818.guardShell.Size = Vector3.new(2, 2, 2);
            v818.guardShell.Transparency = 0.35;
            local Back = Enum.EasingStyle.Back;
            local v819 = {
                Transparency = 0.55,
                Size = Vector3.new(9.6, 9.6, 9.6) * v818.bigScale
            };
            TweenService:Create(v818.guardShell, TweenInfo.new(math.max(0.02, 0.35 / u22), Back, Enum.EasingDirection.Out), v819):Play();
            spawnGroundSigil(v818.home, u6.HIVE_SIGIL, 12, 0.9, 90);
            spawn3DFloat(v818.root.Position + Vector3.new(0, 5.5, 0), "ROYAL GUARD", Color3.fromRGB(255, 204, 96), true);
            task.wait((math.max(0.015, 0.4 / u22)));
        end,

        PlayGuardExposed = function(p820: string?, p821: string) -- Line: 4310, Name: PlayGuardExposed
            -- upvalues: u57 (ref), TweenService (ref), u22 (ref), spawnVfx (copy), u6 (ref), spawn3DShockwave (copy), spawnScreenFlash (copy), GuiService (ref), u77 (ref), u78 (ref), spawn3DFloat (copy)
            local v822;

            if p820 then
                v822 = u57[p820];
            else
                v822 = nil;
            end;

            if not (v822 and v822.present) then
                return;
            end;

            local Quad = Enum.EasingStyle.Quad;
            local v823 = {
                Transparency = 1,
                Size = Vector3.new(13, 13, 13) * v822.bigScale
            };
            TweenService:Create(v822.guardShell, TweenInfo.new(math.max(0.02, 0.22 / u22), Quad, Enum.EasingDirection.Out), v823):Play();
            spawnVfx(v822.root.Position + Vector3.new(0, 1.2, 0), u6.AMBER_CRYSTALS, 5, 16, 0.55, 40);
            spawnVfx(v822.root.Position + Vector3.new(0, 1.6, 0), u6.BREAK_BURST, 4, 14, 0.45, 0, Color3.fromRGB(255, 210, 120));
            spawn3DShockwave(v822.home, Color3.fromRGB(255, 186, 72), 18, 0.5);
            spawnScreenFlash(Color3.fromRGB(255, 226, 160), 0.7, 0.22);
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                u77 = math.max(u77, 0.5);
                local v824 = os.clock() + 0.22;
                u78 = math.max(u78, v824);
            end;

            spawn3DFloat(v822.root.Position + Vector3.new(0, 5.5, 0), p821, Color3.fromRGB(255, 132, 120), true);
            task.wait((math.max(0.015, 0.5 / u22)));
        end,

        PlayChoirSong = function(p825: string?, p826: string?) -- Line: 4322, Name: PlayChoirSong
            -- upvalues: u57 (ref), spawnVfx (copy), u6 (ref), spawn3DProjectile (copy), spawn3DShockwave (copy)
            local v827;

            if p825 then
                v827 = u57[p825];
            else
                v827 = nil;
            end;

            local v828;

            if p826 then
                v828 = u57[p826];
            else
                v828 = nil;
            end;

            if not (v827 and (v828 and (v827.present and v828.present))) then
                return;
            end;

            spawnVfx(v827.root.Position + Vector3.new(0, 1, 0), u6.SIREN_SIGIL, 3, 8, 0.45, 120);
            spawn3DProjectile(v827.root.Position + Vector3.new(0, 1.5, 0), v828.root.Position + Vector3.new(0, 1.5, 0), "Water", false);
            spawn3DShockwave(v828.home, Color3.fromRGB(120, 230, 220), 10, 0.4);
        end,

        PlayVengeance = function(p829: string?, p830: string?, p831: string) -- Line: 4330, Name: PlayVengeance
            -- upvalues: u57 (ref), spawnVfx (copy), u6 (ref), spawnElementalBurst (copy), spawn3DShockwave (copy), spawnScreenFlash (copy), GuiService (ref), u77 (ref), u78 (ref), spawn3DFloat (copy), u22 (ref)
            local v832;

            if p829 then
                v832 = u57[p829];
            else
                v832 = nil;
            end;

            local v833 = not v832 and Vector3.new(0, 6000, -6000) or v832.root.Position;
            spawnVfx(v833 + Vector3.new(0, 1, 0), u6.BOSS_XSTRIKE, 5, 18, 0.5, 30, Color3.fromRGB(255, 120, 96));
            spawnElementalBurst(v833, p830 or "Fire", 2.2);
            spawn3DShockwave(not v832 and Vector3.new(0, 6000, -6000) or v832.home, Color3.fromRGB(255, 108, 92), 26, 0.55);
            spawnScreenFlash(Color3.fromRGB(255, 150, 130), 0.72, 0.22);
            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                u77 = math.max(u77, 0.7);
                local v834 = os.clock() + 0.26;
                u78 = math.max(u78, v834);
            end;

            spawn3DFloat(v833 + Vector3.new(0, 4.5, 0), p831, Color3.fromRGB(255, 132, 120), true);
            task.wait((math.max(0.015, 0.45 / u22)));
        end,

        PlayStatusFloat = function(p835: string?, p836: string, p837, p838: string?) -- Line: 4341, Name: PlayStatusFloat
            -- upvalues: u57 (ref), spawn3DFloat (copy)
            local v839;

            if p835 then
                v839 = u57[p835];
            else
                v839 = nil;
            end;

            if not v839 then
                return;
            end;

            spawn3DFloat(v839.root.Position, p836, p837, true, nil, p838);
        end,

        ApplyLiveVital = function(p840) -- Line: 2281, Name: applyLiveVital
            -- upvalues: u57 (ref), setBarWithChip (copy), TweenService (ref), PetSprites (ref), ItemTint (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret10 (ref)
            if typeof(p840) ~= "table" or typeof(p840.target) ~= "string" then
                return;
            end;

            local v841 = u57[p840.target];

            if not (v841 and v841.present) then
                return;
            end;

            local v842 = tonumber(p840.maxHp) or (v841.maxHp or 1);
            local math_max_ret = math.max(1, v842);
            v841.maxHp = math_max_ret;

            if tonumber(p840.hpAfter) then
                local v843 = tonumber(p840.hpAfter);
                local math_floor_ret = math.floor(v843);
                local math_max_ret2 = math.max(0, math_floor_ret);
                local v844 = tonumber(p840.shieldAfter) or 0;
                local math_floor_ret2 = math.floor(v844);
                local math_max_ret3 = math.max(0, math_floor_ret2);
                local v845;

                if p840.aliveAfter == nil then
                    v845 = math_max_ret2 > 0;
                else
                    v845 = p840.aliveAfter == true;
                end;

                setBarWithChip(v841, true, math.clamp(math_max_ret2 / math_max_ret, 0, 1), false);
                local math_clamp_ret = math.clamp(math_max_ret3 / math_max_ret, 0, 1);
                TweenService:Create(v841.shieldFill, TweenInfo.new(0.12), {
                    Size = UDim2.fromScale(math_clamp_ret, 1)
                }):Play();
                v841.hpText.Text = not v845 and "KO" or tostring(math_max_ret2) .. (math_max_ret3 <= 0 and "" or " +" .. tostring(math_max_ret3));
                v841.shieldBubble.Transparency = v845 and math_max_ret3 > 0 and 0.62 or 1;

                if not v845 and v841.alive then
                    v841.alive = false;
                    local spriteImg = v841.spriteImg;
                    local petId = v841.petId;
                    os.clock();
                    local v846 = PetSprites[petId];
                    local v847;

                    if v846 and v846.tint then
                        v847 = v846.tint;
                    else
                        v847 = ItemTint.WHITE;
                    end;

                    local v848 = Color3_fromRGB_ret4;
                    spriteImg.ImageColor3 = Color3.new(v847.R * v848.R, v847.G * v848.G, v847.B * v848.B);
                    v841.overheadGui.Visible = false;
                end;
            end;

            if v841.side == "enemy" and tonumber(p840.toughnessAfter) then
                local v849 = tonumber(p840.maxToughness) or (v841.maxToughness or 1);
                local math_max_ret2 = math.max(1, v849);
                v841.maxToughness = math_max_ret2;
                local v850 = tonumber(p840.toughnessAfter) / math_max_ret2;
                setBarWithChip(v841, false, math.clamp(v850, 0, 1), false);

                if p840.brokenAfter == true then
                    v841.toughFill.BackgroundColor3 = Color3_fromRGB_ret10;
                end;
            end;
        end,

        ApplyImplant = function(p851: string?, p852: string?, p853: number?) -- Line: 2315, Name: applyImplant
            -- upvalues: u57 (ref), Color3_fromRGB_ret9 (ref), PetUiKit (ref), u20 (ref), UI_SHEET (ref), FONT (ref), Color3_fromRGB_ret3 (ref)
            if not (p851 and p852) then
                return;
            end;

            local v854 = u57[p851];

            if not (v854 and (v854.present and v854.side == "enemy")) then
                return;
            end;

            local v855 = "Implant_" .. p852;
            local v856 = v854.weakRow:FindFirstChild(v855);

            if v856 then
                local Turns = v856:FindFirstChild("Turns");

                if Turns then
                    Turns.Text = tostring(p853 or 2);
                end;

                return;
            end;

            local Frame = Instance.new("Frame");
            Frame.Name = v855;
            Frame.Size = UDim2.fromOffset(16, 16);
            Frame.BackgroundColor3 = Color3.fromRGB(10, 36, 34);
            Frame.BorderSizePixel = 0;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_fromRGB_ret9;
            UIStroke.Thickness = 1;
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke.Parent = Frame;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
            ImageLabel.Size = UDim2.fromOffset(14, 14);
            ImageLabel.BackgroundTransparency = 1;
            local v857 = not PetUiKit.ApplyIcon(ImageLabel, p852) and u20[p852];

            if v857 then
                ImageLabel.Image = UI_SHEET;
                ImageLabel.ImageRectOffset = Vector2.new(v857.x, v857.y);
                ImageLabel.ImageRectSize = Vector2.new(v857.w, v857.h);
                ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            end;

            ImageLabel.Parent = Frame;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Turns";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.AnchorPoint = Vector2.new(1, 1);
            TextLabel.Position = UDim2.new(1, 2, 1, 2);
            TextLabel.Size = UDim2.fromOffset(9, 9);
            TextLabel.FontFace = FONT;
            TextLabel.TextSize = 9;
            TextLabel.TextColor3 = Color3.new(1, 1, 1);
            TextLabel.TextStrokeColor3 = Color3_fromRGB_ret3;
            TextLabel.TextStrokeTransparency = 0;
            TextLabel.Text = tostring(p853 or 2);
            TextLabel.ZIndex = 3;
            TextLabel.Parent = Frame;
            Frame.Parent = v854.weakRow;
        end,

        PlayHatEncore = function(p858: string?, p859: string?) -- Line: 4356, Name: PlayHatEncore
            -- upvalues: u57 (ref), spawn3DFloat (copy), u55 (ref), makePart (ref), Debris (ref), AssetImages (ref), u22 (ref), RunService (ref), spawnScreenFlash (copy), spawnSpriteFlash (copy), spawn3DShockwave (copy), TweenService (ref), GuiService (ref), u77 (ref), u78 (ref)
            local v860;

            if p858 then
                v860 = u57[p858];
            else
                v860 = nil;
            end;

            if not v860 then
                return;
            end;

            local u861 = {};

            for _, v in pairs(u57) do
                if v.side ~= v860.side and (v.present and (v.alive and v.root.Parent)) then
                    table.insert(u861, v);
                end;
            end;

            if #u861 == 0 then
                local v862;

                if p859 then
                    v862 = u57[p859];
                else
                    v862 = nil;
                end;

                if not v862 then
                    return;
                end;

                table.insert(u861, v862);
            end;

            local v863 = (1 / 0);
            local v864 = (-1 / 0);
            local v865 = (1 / 0);
            local v866 = (-1 / 0);
            local v867 = 0;
            local v868 = (1 / 0);

            for _, v in ipairs(u861) do
                local Position = v.root.Position;
                v863 = math.min(v863, Position.X);
                v864 = math.max(v864, Position.X);
                v865 = math.min(v865, Position.Z);
                v866 = math.max(v866, Position.Z);
                v867 = v867 + Position.Y;
                local pedestalCap = v.pedestalCap;
                local v869;

                if pedestalCap then
                    v869 = pedestalCap.Position.Y + 0.15;
                else
                    v869 = Position.Y - 3.6;
                end;

                v868 = math.min(v868, v869);
            end;

            local Vector3_new_ret = Vector3.new((v863 + v864) / 2, v867 / #u861, (v865 + v866) / 2);
            local math_max_ret = math.max(7, v864 - v863 + 8);
            local math_max_ret2 = math.max(6, v866 - v865 + 6);
            local v870 = v860.side == "ally" and 1 or -1;
            spawn3DFloat(v860.root.Position + Vector3.new(0, 3.2, 0), "Maestro\'s Encore!", Color3.fromRGB(255, 220, 120), true);

            local function billboard(p871: string, p872: vector, p873: number, p874: string, p875, p876: number, p877: number) -- Line: 4384
                -- upvalues: u55 (ref), makePart (ref), Debris (ref), AssetImages (ref)
                local CFrame_new_ret = CFrame.new(p872);
                local v878 = u55;
                local v879;

                if v878 then
                    v879 = makePart({
                        Size = Vector3.new(0.2, 0.2, 0.2),
                        Transparency = 1,
                        Name = p871,
                        CFrame = CFrame_new_ret
                    }, v878);
                    Debris:AddItem(v879, p877);
                else
                    v879 = nil;
                end;

                if not v879 then
                    return nil, nil, nil;
                end;

                local BillboardGui = Instance.new("BillboardGui");
                BillboardGui.Size = UDim2.fromScale(p873, p873);
                BillboardGui.LightInfluence = 0;
                BillboardGui.Brightness = 1.6;
                BillboardGui.AlwaysOnTop = true;
                BillboardGui.Parent = v879;
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.Size = UDim2.fromScale(1, 1);
                ImageLabel.Image = AssetImages.Get(p874);
                ImageLabel.ImageRectOffset = p875;
                ImageLabel.ImageRectSize = Vector2.new(p876, p876);
                ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
                ImageLabel.Parent = BillboardGui;

                return v879, BillboardGui, ImageLabel;
            end;

            local v880 = v860.root.Position + Vector3.new(v870 * -5, 6.5, 5);
            local v881 = Vector3_new_ret + Vector3.new(0, 9, 0);
            local v882, v883, v884 = billboard("MaestroHat", v880, 7, "maestro_throw.png", Vector2.zero, 92, 4);

            if not (v882 and (v883 and v884)) then
                return;
            end;

            local v885 = v880:Lerp(v881, 0.5) + Vector3.new(0, 6, 0);
            local os_clock_ret = os.clock();
            local math_max_ret3 = math.max(0.02, 0.55 / u22);
            local math_max_ret4 = math.max(0.02, 0.4 / u22);

            while v882.Parent do
                local v886 = os.clock() - os_clock_ret;
                local v887 = math.floor(v886 * 16) % 8;
                v884.ImageRectOffset = Vector2.new(v887 % 4 * 92, v887 // 4 * 92);
                local v888, v889;

                if v886 < math_max_ret3 then
                    local v890 = v886 / math_max_ret3;
                    local v891 = 1 - (1 - v890) * (1 - v890);
                    v888 = v880:Lerp(v885, v891):Lerp(v885:Lerp(v881, v891), v891);
                    v889 = 7.5 - 1 * v891;
                else
                    local math_min_ret = math.min(1, (v886 - math_max_ret3) / math_max_ret4);
                    local v892 = math.sin(v886 * 9) * 0.25;
                    v888 = v881 + Vector3.new(0, v892, 0);
                    v889 = (math_min_ret * 0.15 + 1) * 6.5;
                    local v893 = math.floor(v886 * (math_min_ret * 30 + 16)) % 8;
                    v884.ImageRectOffset = Vector2.new(v893 % 4 * 92, v893 // 4 * 92);
                end;

                v882.Position = v888;
                v883.Size = UDim2.fromScale(v889, v889);

                if math_max_ret3 + math_max_ret4 <= v886 then
                    break;
                end;

                RunService.RenderStepped:Wait();
            end;

            if v882.Parent then
                v882:Destroy();
            end;

            if not v860.root.Parent then
                return;
            end;

            spawnScreenFlash(Color3.fromRGB(255, 236, 170), 0.25, 0.25);
            spawnSpriteFlash(v881, "maestro_bits.png", {
                x = 0,
                y = 0,
                size = 24
            }, 6, 16, 0.35);
            spawn3DShockwave(v881, Color3.fromRGB(255, 214, 110), 10, 0.35);
            local Random_new_ret = Random.new();
            local v894 = {};

            for i = 1, 22 do
                local v895 = (i - 1) / 22 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(0, 0.3);
                local v896 = math.cos(v895) * 3.2;
                local v897 = math.sin(v895) * 1.4;
                local v898 = math.sin(v895) * 1.2;
                local v899 = v881 + Vector3.new(v896, v897, v898);
                local v900 = Vector3_new_ret.X + Random_new_ret:NextNumber(-math_max_ret / 2, math_max_ret / 2);
                local v901 = Vector3_new_ret.Z + Random_new_ret:NextNumber(-math_max_ret2 / 2, math_max_ret2 / 2);
                local Vector3_new_ret2 = Vector3.new(v900, v868, v901);
                local v902, _, v903 = billboard("MaestroStar", v899, Random_new_ret:NextNumber() < 0.35 and 2.2 or 1.6, "maestro_bits.png", Vector2.new(Random_new_ret:NextInteger(0, 3) * 24, 0), 24, 4);
                local v904;

                if v902 then
                    local v905 = {
                        landed = false,
                        anchor = v902,
                        img = v903,
                        ring = v899,
                        land = Vector3_new_ret2,
                        a = v895,
                        delay = (i - 1) * 0.03 + Random_new_ret:NextNumber(0, 0.1),
                        dur = Random_new_ret:NextNumber(0.42, 0.62)
                    };
                    table.insert(v894, v905);
                    v904 = i;
                else
                    v904 = i;
                end;
            end;

            local os_clock_ret2 = os.clock();

            local function landing(p906: vector) -- Line: 4465
                -- upvalues: billboard (copy), u22 (ref), spawn3DShockwave (ref), spawnSpriteFlash (ref), TweenService (ref), u861 (copy)
                local v907, _, u908 = billboard("MaestroMiniBurst", p906 + Vector3.new(0, 1.1, 0), 3.2, "maestro_burst.png", Vector2.zero, 112, 0.6);

                if v907 and u908 then
                    task.spawn(function() -- Line: 4469
                        -- upvalues: u908 (copy), u22 (ref)
                        for i = 0, 11 do
                            if not u908.Parent then
                                return;
                            end;

                            u908.ImageRectOffset = Vector2.new(i % 6 * 112, i // 6 * 112);
                            task.wait((math.max(0.02, 0.04 / u22)));
                            local _ = i;
                        end;
                    end);
                end;

                spawn3DShockwave(p906 + Vector3.new(0, 0.05, 0), Color3.fromRGB(255, 214, 110), 3.4, 0.4);

                for i = -1, 1 do
                    local v909 = spawnSpriteFlash(p906 + Vector3.new(i * 0.4, 0.4, 0), "maestro_bits.png", {
                        x = 24,
                        y = 48,
                        size = 24
                    }, 0.9, 0.3, 0.35);
                    local v910;

                    if v909 then
                        local Quad = Enum.EasingStyle.Quad;
                        local v911 = {
                            Position = p906 + Vector3.new(i * 1.1, 2.2, 0)
                        };
                        TweenService:Create(v909, TweenInfo.new(math.max(0.02, 0.35 / u22), Quad, Enum.EasingDirection.Out), v911):Play();
                        v910 = i;
                    else
                        v910 = i;
                    end;
                end;

                for _, v in ipairs(u861) do
                    local Position = v.root.Position;

                    if math.abs(Position.X - p906.X) < 2.6 and math.abs(Position.Z - p906.Z) < 2.6 then
                        v.hitAt = os.clock();
                    end;
                end;
            end;

            local v912 = #v894;

            while v912 > 0 do
                local v913 = os.clock() - os_clock_ret2;
                v912 = 0;

                for _, v in ipairs(v894) do
                    if not v.landed then
                        v912 = v912 + 1;
                        local v914 = v913 - v.delay;

                        if v914 < 0 then
                            if v.img then
                                v.img.ImageRectOffset = Vector2.new(math.floor(v913 * 14) % 4 * 24, 0);
                            end;
                        else
                            local v915 = v914 / math.max(0.02, v.dur / u22);
                            local math_min_ret = math.min(1, v915);
                            local v916 = math_min_ret * math_min_ret;
                            local ring = v.ring;
                            local v917 = math.cos(v.a) * 3;
                            local v918 = ring + Vector3.new(v917, 3, 0);
                            v.anchor.Position = v.ring:Lerp(v918, v916):Lerp(v918:Lerp(v.land, v916), v916);

                            if v.img then
                                v.img.ImageRectOffset = Vector2.new(math.floor(v914 * 14) % 4 * 24, 0);
                            end;

                            if math_min_ret >= 1 then
                                v.landed = true;
                                v.anchor:Destroy();
                                landing(v.land);
                            end;
                        end;
                    end;
                end;

                if v912 == 0 then
                    break;
                end;

                RunService.RenderStepped:Wait();
            end;

            local success, result = pcall(function() -- Line: 360
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled == true;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                u77 = math.max(u77, 0.45);
                local v919 = os.clock() + 0.24;
                u78 = math.max(u78, v919);
            end;

            for _, v in ipairs(u861) do
                v.hitAt = os.clock();
                local v920, _, u921 = billboard("MaestroBurst", v.root.Position + Vector3.new(0, 2, 0), 7, "maestro_burst.png", Vector2.zero, 112, 0.8);

                if v920 and u921 then
                    task.spawn(function() -- Line: 4521
                        -- upvalues: u921 (copy), u22 (ref)
                        for i = 0, 11 do
                            if not u921.Parent then
                                return;
                            end;

                            u921.ImageRectOffset = Vector2.new(i % 6 * 112, i // 6 * 112);
                            task.wait((math.max(0.02, 0.046 / u22)));
                            local _ = i;
                        end;
                    end);
                end;
            end;

            task.wait((math.max(0.02, 0.3 / u22)));
        end
    };
end;

return v1;