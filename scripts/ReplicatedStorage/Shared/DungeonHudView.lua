-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local DelveDomainView = require(script_Parent.DelveDomainView);
local DungeonConfig = require(script_Parent.DungeonConfig);
local DungeonPanel = require(script_Parent.DungeonPanel);
local ElementalReactions = require(script_Parent.ElementalReactions);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local DungeonUiScale = require(script_Parent.DungeonUiScale);
local ClientSettings = require(script_Parent.ClientSettings);
local Keybinds = require(script_Parent.Keybinds);
local ItemTint = require(script_Parent.ItemTint);
local PetSprites = require(script_Parent.PetSprites);
local PetUiKit = require(script_Parent.PetUiKit);
local u1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(220, 239, 248);
local Color3_fromRGB_ret3 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret4 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret5 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret6 = Color3.fromRGB(8, 20, 30);
local Color3_fromRGB_ret7 = Color3.fromRGB(8, 18, 28);
local Color3_fromRGB_ret8 = Color3.fromRGB(108, 178, 206);
local Color3_fromRGB_ret9 = Color3.fromRGB(10, 22, 36);
local Color3_fromRGB_ret10 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret11 = Color3.fromRGB(52, 100, 124);
local Color3_fromRGB_ret12 = Color3.fromRGB(35, 104, 136);
local Color3_fromRGB_ret13 = Color3.fromRGB(52, 86, 102);
local Color3_fromRGB_ret14 = Color3.fromRGB(170, 120, 255);
local Color3_fromRGB_ret15 = Color3.fromRGB(22, 12, 40);
local Color3_fromRGB_ret16 = Color3.fromRGB(9, 31, 42);
local Color3_fromRGB_ret17 = Color3.fromRGB(255, 208, 110);
local Color3_fromRGB_ret18 = Color3.fromRGB(242, 184, 48);
local Color3_fromRGB_ret19 = Color3.fromRGB(88, 200, 240);
local Color3_fromRGB_ret20 = Color3.fromRGB(74, 214, 232);
local Color3_fromRGB_ret21 = Color3.fromRGB(124, 238, 255);
local Color3_fromRGB_ret22 = Color3.fromRGB(28, 136, 84);
local Color3_fromRGB_ret23 = Color3.fromRGB(158, 110, 14);
local Color3_fromRGB_ret24 = Color3.fromRGB(194, 44, 48);
local Color3_fromRGB_ret25 = Color3.fromRGB(84, 204, 140);
local Color3_fromRGB_ret26 = Color3.fromRGB(165, 245, 195);
local Color3_fromRGB_ret27 = Color3.fromRGB(216, 184, 255);
local Color3_fromRGB_ret28 = Color3.fromRGB(246, 240, 222);
local Color3_fromRGB_ret29 = Color3.fromRGB(204, 130, 255);
local Color3_fromRGB_ret30 = Color3.fromRGB(142, 160, 184);
local Color3_fromRGB_ret31 = Color3.fromRGB(255, 242, 214);
local Color3_fromRGB_ret32 = Color3.fromRGB(165, 245, 195);
local Color3_fromRGB_ret33 = Color3.fromRGB(255, 184, 174);
local Color3_fromRGB_ret34 = Color3.fromRGB(214, 104, 245);
local Color3_fromRGB_ret35 = Color3.fromRGB(20, 12, 38);
local Color3_fromRGB_ret36 = Color3.fromRGB(242, 232, 255);
local Color3_fromRGB_ret37 = Color3.fromRGB(8, 30, 42);
local u2 = AssetImages.Get("dungeon_curio_icons.png");
local u3 = AssetImages.Get("flytopian_pets.png");
local u4 = {
    common = {
        label = "COMMON",
        fill = Color3.fromRGB(24, 66, 86),
        rim = Color3.fromRGB(154, 208, 230),
        badgeInk = Color3_fromRGB_ret16,
        pickFill = Color3_fromRGB_ret12,
        pickInk = Color3_new_ret
    },
    rare = {
        label = "RARE",
        fill = Color3.fromRGB(22, 60, 100),
        rim = Color3.fromRGB(108, 196, 255),
        badgeInk = Color3_fromRGB_ret16,
        pickFill = Color3_fromRGB_ret12,
        pickInk = Color3_new_ret
    },
    epic = {
        label = "EPIC",
        fill = Color3.fromRGB(46, 27, 76),
        rim = Color3.fromRGB(206, 156, 255),
        badgeInk = Color3_fromRGB_ret15,
        pickFill = Color3_fromRGB_ret12,
        pickInk = Color3_new_ret
    },
    mythic = {
        label = "MYTHIC",
        fill = Color3.fromRGB(68, 46, 16),
        rim = Color3_fromRGB_ret17,
        badgeInk = Color3_fromRGB_ret15,
        pickFill = Color3_fromRGB_ret17,
        pickInk = Color3_fromRGB_ret15
    }
};
local u5 = {
    amplify = Color3.fromRGB(255, 178, 122),
    bloom = Color3.fromRGB(120, 240, 160),
    storm = Color3.fromRGB(216, 168, 255),
    pet = Color3.fromRGB(134, 230, 255)
};
local u6 = {
    {
        bit = 1,
        label = "FRZ",
        darkInk = true,
        bg = Color3.fromRGB(118, 224, 255),
        ink = Color3_fromRGB_ret16
    },
    {
        bit = 2,
        label = "SC",
        darkInk = true,
        bg = Color3.fromRGB(154, 212, 255),
        ink = Color3_fromRGB_ret16
    },
    {
        bit = 4,
        label = "QKN",
        darkInk = true,
        bg = Color3.fromRGB(184, 255, 110),
        ink = Color3_fromRGB_ret16
    },
    {
        bit = 8,
        label = "BRN",
        darkInk = true,
        bg = Color3.fromRGB(255, 148, 82),
        ink = Color3_fromRGB_ret15
    },
    {
        bit = 16,
        label = "QTM",
        darkInk = false,
        bg = Color3.fromRGB(86, 76, 230),
        ink = Color3_new_ret
    }
};
local u7 = {
    frost_golem = {
        key = "frost_golem",
        name = "Frost Golem",
        title = "Glacial Colossus",
        element = "Ice",
        secondaryElement = nil,
        shieldHint = "ICE SHIELD · Break: Fire / Lightning / Earth",
        weakElements = { "Fire", "Lightning", "Earth" },
        shellColor = Color3.fromRGB(12, 32, 48),
        barColor = Color3.fromRGB(36, 124, 172),
        accentColor = Color3.fromRGB(118, 224, 255),
        fxColor = Color3.fromRGB(118, 224, 255),
        phasePillBg = Color3.fromRGB(118, 224, 255),
        phasePillInk = Color3_fromRGB_ret16,
        titleColor = Color3.fromRGB(168, 236, 255)
    },
    cinder_archon = {
        key = "cinder_archon",
        name = "Cinder Archon",
        title = "Solar Tyrant",
        element = "Fire",
        secondaryElement = nil,
        shieldHint = "FIRE SHIELD · Break: Water / Ice / Lightning",
        weakElements = { "Water", "Ice", "Lightning" },
        shellColor = Color3.fromRGB(44, 18, 14),
        barColor = Color3.fromRGB(184, 58, 38),
        accentColor = Color3.fromRGB(255, 148, 82),
        fxColor = Color3.fromRGB(255, 122, 56),
        phasePillBg = Color3.fromRGB(255, 148, 82),
        phasePillInk = Color3_fromRGB_ret15,
        titleColor = Color3.fromRGB(255, 186, 146)
    },
    volt_weaver = {
        key = "volt_weaver",
        name = "Voltweaver Sovereign",
        title = "Storm Matriarch",
        element = "Lightning",
        secondaryElement = "Quantum",
        shieldHint = "LIGHTNING SHIELD · Break: Fire / Nature / Ice",
        weakElements = { "Nature", "Fire", "Ice", "Quantum" },
        shellColor = Color3.fromRGB(28, 16, 48),
        barColor = Color3.fromRGB(118, 60, 202),
        accentColor = Color3.fromRGB(198, 140, 255),
        fxColor = Color3.fromRGB(178, 108, 255),
        phasePillBg = Color3.fromRGB(198, 140, 255),
        phasePillInk = Color3_fromRGB_ret15,
        titleColor = Color3.fromRGB(224, 186, 255)
    },
    briar_warden = {
        key = "briar_warden",
        name = "Glacial Briar Warden",
        title = "Thornbound Ancient",
        element = "Ice",
        secondaryElement = "Nature",
        shieldHint = "ICE / NATURE SHIELD · Break: Fire / Lightning",
        weakElements = { "Fire", "Lightning", "Earth" },
        shellColor = Color3.fromRGB(14, 38, 30),
        barColor = Color3.fromRGB(34, 138, 84),
        accentColor = Color3.fromRGB(108, 232, 196),
        fxColor = Color3.fromRGB(84, 212, 92),
        phasePillBg = Color3.fromRGB(108, 232, 196),
        phasePillInk = Color3_fromRGB_ret16,
        titleColor = Color3.fromRGB(156, 244, 188)
    }
};

local function isLightColor(p8) -- Line: 255
    return 0.299 * p8.R + 0.587 * p8.G + 0.114 * p8.B >= 0.45;
end;

local function resolveElementName(p9) -- Line: 259
    -- upvalues: ElementalReactions (copy)
    if typeof(p9) == "string" and p9 ~= "" then
        return p9;
    end;

    if typeof(p9) == "number" and p9 > 0 then
        return ElementalReactions.FromId(p9);
    end;

    return nil;
end;

local function comma(p10: number) -- Line: 268
    local math_max_ret = math.max(0, p10);
    local math_floor_ret = math.floor(math_max_ret);
    local v11 = tostring(math_floor_ret);
    local v12;

    repeat
        v11, v12 = string.gsub(v11, "^(-?%d+)(%d%d%d)", "%1,%2");
    until v12 == 0;

    return v11;
end;

local function compactHp(p13: number) -- Line: 277
    local math_floor_ret = math.floor(p13);
    local math_max_ret = math.max(0, math_floor_ret);

    if math_max_ret >= 1000000 then
        return string.format("%.1fm", math_max_ret / 1000000);
    end;

    if math_max_ret >= 10000 then
        return string.format("%dk", (math.floor(math_max_ret / 1000 + 0.5)));
    end;

    if math_max_ret >= 1000 then
        return string.format("%.1fk", math_max_ret / 1000);
    end;

    return tostring(math_max_ret);
end;

function u1.FormatSeasonCountdown(p14: number?, p15: number?) -- Line: 289
    if typeof(p14) ~= "number" or p14 <= 0 then
        return "";
    end;

    local v16 = p15 or os.time();
    local math_floor_ret = math.floor(p14 - v16);

    if math_floor_ret <= 0 then
        return "Season rolling over...";
    end;

    local v17 = math_floor_ret // 86400;
    local v18 = math_floor_ret % 86400 // 3600;
    local v19 = math_floor_ret % 3600 // 60;

    if v17 > 0 then
        return string.format("Resets in %dd %dh %dm", v17, v18, v19);
    end;

    return string.format("Resets in %dh %dm %02ds", v18, v19, math_floor_ret % 60);
end;

function u1.BossTheme(p20: string?) -- Line: 307
    -- upvalues: DungeonConfig (copy), u7 (copy)
    local v21 = (typeof(p20) ~= "string" or p20 == "") and "frost_golem" or p20;
    local v22 = v21 == "voltweaver_sovereign" and "volt_weaver" or v21;
    local v23 = v22 == "glacial_briar_warden" and "briar_warden" or v22;
    local BOSS_THEMES = DungeonConfig.BOSS_THEMES;

    if typeof(BOSS_THEMES) == "table" and BOSS_THEMES[v23] ~= nil then
        return BOSS_THEMES[v23];
    end;

    return u7[v23] or u7.frost_golem;
end;

local function resolveCurio(p24) -- Line: 318
    -- upvalues: DungeonConfig (copy)
    if typeof(p24) == "table" and typeof(p24.id) == "string" then
        return p24;
    end;

    if typeof(p24) ~= "string" then
        return nil;
    end;

    local CurioById = DungeonConfig.CurioById;

    return typeof(CurioById) == "function" and CurioById(p24) or {
        path = "amplify",
        pathLabel = "AMPLIFY",
        rarity = "common",
        iconIdx = 0,
        desc = "Elemental blessing active for this run.",
        id = p24,
        name = p24
    };
end;

local function curioRect(p25: number) -- Line: 341
    local math_floor_ret = math.floor(p25 or 0);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 17);

    return Vector2.new(math_clamp_ret % 6 * 32, math_clamp_ret // 6 * 32);
end;

local function drawCurioIcon(p26: userdata, p27: number, p28: number, p29: number) -- Line: 346
    -- upvalues: u2 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "CurioIcon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u2;
    local math_floor_ret = math.floor(p27 or 0);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 17);
    ImageLabel.ImageRectOffset = Vector2.new(math_clamp_ret % 6 * 32, math_clamp_ret // 6 * 32);
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p28, p28);
    ImageLabel.ZIndex = p29;
    ImageLabel.Parent = p26;

    return ImageLabel;
end;

local function blank(p30: userdata, p31: string, p32: number?) -- Line: 360
    local Frame = Instance.new("Frame");
    Frame.Name = p31;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p32 or 4;
    Frame.Parent = p30;

    return Frame;
end;

local function solid(p33: userdata, p34: string, p35, p36: number?) -- Line: 370
    local Frame = Instance.new("Frame");
    Frame.Name = p34;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p36 or 4;
    Frame.Parent = p33;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p35;

    return Frame;
end;

local function hudStrip(p37: userdata, p38: string, p39, p40: number, p41, p42: number, p43: number) -- Line: 378
    local Frame = Instance.new("Frame");
    Frame.Name = p38;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p43 or 4;
    Frame.Parent = p37;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p39;
    Frame.BackgroundTransparency = p40;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "BTop";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = p43 + 1 or 4;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = p41;
    Frame2.BackgroundTransparency = p42;
    Frame2.Position = UDim2.fromOffset(0, 0);
    Frame2.Size = UDim2.new(1, 0, 0, 1);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "BBot";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = p43 + 1 or 4;
    Frame3.Parent = Frame;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = p41;
    Frame3.BackgroundTransparency = p42;
    Frame3.AnchorPoint = Vector2.new(0, 1);
    Frame3.Position = UDim2.fromScale(0, 1);
    Frame3.Size = UDim2.new(1, 0, 0, 1);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "BLeft";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = p43 + 1 or 4;
    Frame4.Parent = Frame;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = p41;
    Frame4.BackgroundTransparency = p42;
    Frame4.Position = UDim2.fromOffset(0, 1);
    Frame4.Size = UDim2.new(0, 1, 1, -2);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "BRight";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = p43 + 1 or 4;
    Frame5.Parent = Frame;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = p41;
    Frame5.BackgroundTransparency = p42;
    Frame5.AnchorPoint = Vector2.new(1, 0);
    Frame5.Position = UDim2.new(1, 0, 0, 1);
    Frame5.Size = UDim2.new(0, 1, 1, -2);

    return Frame, {
        Frame2,
        Frame3,
        Frame4,
        Frame5
    };
end;

local function setStripBorder(p44: table, p45, p46: number?) -- Line: 415
    for _, v in ipairs(p44) do
        v.BackgroundColor3 = p45;

        if p46 ~= nil then
            v.BackgroundTransparency = p46;
        end;
    end;
end;

local function makeLabel(p47: userdata, p48: string, p49: string, p50: number, p51, p52: number?, p53: boolean?, p54: boolean?) -- Line: 424
    -- upvalues: FONT (copy), FONT_SEMI (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p48;
    TextLabel.BackgroundTransparency = 1;
    local v55;

    if p53 then
        v55 = FONT;
    else
        v55 = FONT_SEMI;
    end;

    TextLabel.FontFace = v55;
    TextLabel.Text = p49;
    TextLabel.TextSize = p50;
    TextLabel.TextColor3 = p51;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = p52 or 5;
    TextLabel.Parent = p47;

    if p54 == true and 0.299 * p51.R + 0.587 * p51.G + 0.114 * p51.B >= 0.45 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function boxShell(p56: userdata, p57: string, p58, p59: number, p60: number) -- Line: 453
    -- upvalues: GameConsole (copy)
    local v61 = GameConsole.Box("ImageLabel", p56, p57, p58, p59);
    v61:SetAttribute("WinterCap", false);
    v61.ZIndex = p60;
    local ChatFill = v61:FindFirstChild("ChatFill");
    ChatFill.Name = "Fill";
    ChatFill.ZIndex = p60;

    return v61, ChatFill;
end;

local function pixBtn(p62: userdata, p63: string, p64: string, p65, p66, p67: number, u68: function) -- Line: 463
    -- upvalues: GameConsole (copy), FONT (copy), GameAudio (copy)
    local u69, v70 = GameConsole.PixelButton(p62, p63, p65);
    u69.Selectable = true;
    u69.ZIndex = p67;
    v70.ZIndex = p67 + 1;
    v70.Text = p64;
    v70.FontFace = FONT;
    u69.Activated:Connect(function() -- Line: 478
        -- upvalues: u69 (copy), GameAudio (ref), u68 (copy)
        if not u69.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u68();
    end);

    return u69, v70;
end;

local function makeElemIcon(p71: userdata, p72: string, p73: number, p74: number) -- Line: 486
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p72;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p73, p73);
    ImageLabel.ZIndex = p74;
    ImageLabel.Parent = p71;

    return ImageLabel;
end;

local function applyElemIcon(p75: userdata, p76: string?) -- Line: 497
    -- upvalues: PetUiKit (copy)
    if typeof(p76) ~= "string" or p76 == "" then
        p75.Visible = false;

        return false;
    end;

    local v77 = PetUiKit.ApplyIcon(p75, p76);
    p75.Visible = v77;

    return v77;
end;

local function applyPetPortrait(p78: userdata, p79: number) -- Line: 507
    -- upvalues: PetSprites (copy), AssetImages (copy), u3 (copy), ItemTint (copy), Color3_new_ret (copy)
    local v80 = PetSprites[p79];

    if v80 and v80.big then
        local v81 = v80.big.cellSize or 64;
        p78.Image = AssetImages.Get(v80.big.sheet);
        p78.ImageRectOffset = Vector2.new(v80.big.idle.x + v81, v80.big.idle.y);
        p78.ImageRectSize = Vector2.new(-v81, v81);
        p78.Visible = true;
    elseif v80 and v80.sheet then
        local v82 = v80.sheet.stand or v80.sheet.move;
        local v83, v84;

        if v82 and (v82.keys and v82.keys[1]) then
            v83 = v82.keys[1][2] or 0;
            v84 = v82.keys[1][3] or 0;
        else
            v83 = 0;
            v84 = 0;
        end;

        p78.Image = AssetImages.Get(v80.sheet.sheet);
        p78.ImageRectOffset = Vector2.new(v83 * 32 + 32, v84 * 32);
        p78.ImageRectSize = Vector2.new(-32, 32);
        p78.Visible = true;
    elseif v80 then
        p78.Image = u3;
        p78.ImageRectOffset = Vector2.new(v80.x + 32, v80.y);
        p78.ImageRectSize = Vector2.new(-32, 32);
        p78.Visible = true;
    else
        p78.Image = "";
        p78.Visible = false;
    end;

    if v80 and v80.rainbow then
        ItemTint.TrackRainbow(p78, 2);

        return;
    end;

    ItemTint.ClearAnim(p78);
    local v85;

    if v80 and v80.tint then
        v85 = v80.tint;
    else
        v85 = Color3_new_ret;
    end;

    p78.ImageColor3 = v85;
end;

local function remainingServerCd(p86: any, p87: number, p88: number) -- Line: 543
    if typeof(p86) ~= "number" or p86 <= 0 then
        return 0;
    end;

    if p86 > 100000000 then
        return math.max(0, p86 - p87);
    end;

    return math.max(0, p86 - p88);
end;

local function readTouchRect(p89: userdata, p90: userdata?, p91: string, p92: string) -- Line: 553
    -- upvalues: DungeonUiScale (copy)
    if not p90 then
        return nil;
    end;

    local v93 = DungeonUiScale.Of(p89);
    local Attribute = p90:GetAttribute(p91);

    if typeof(Attribute) == "Rect" and (Attribute.Width > 4 and Attribute.Height > 4) then
        if v93 == 1 then
            return Attribute;
        end;

        return Rect.new(Attribute.Min / v93, Attribute.Max / v93);
    end;

    local v94 = p90:FindFirstChild(p92);

    if v94 and v94:IsA("GuiObject") then
        local AbsoluteSize = v94.AbsoluteSize;

        if AbsoluteSize.X > 4 and AbsoluteSize.Y > 4 then
            local v95 = v94.AbsolutePosition - p89.AbsolutePosition;

            return Rect.new(v95.X / v93, v95.Y / v93, (v95.X + AbsoluteSize.X) / v93, (v95.Y + AbsoluteSize.Y) / v93);
        end;
    end;

    return nil;
end;

local function weaponLabelFor(p96: any, p97: number) -- Line: 571
    if not p96 or p97 <= 0 then
        return "Blade";
    end;

    local v98 = p96.kind == "bow" and "Heartbow" or (p96.kind == "hat" and "Maestro Hat" or (p96.kind == "scepter" and "Eclipsebane Scepter" or (p96.kind == "scythe" and "Eclipse Scythe" or p96.name)));

    if p96.maxLevel > 1 then
        return string.format("%s Lv.%d", v98, p97);
    end;

    return v98;
end;

local function buildLeftHud(p99: userdata) -- Line: 589
    -- upvalues: hudStrip (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), DungeonPanel (copy), Color3_fromRGB_ret6 (copy), Color3_new_ret (copy), Color3_fromRGB_ret22 (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret17 (copy), makeLabel (copy), Color3_fromRGB_ret21 (copy), FONT (copy), Color3_fromRGB_ret26 (copy), Color3_fromRGB_ret27 (copy), Color3_fromRGB_ret19 (copy)
    local v100, v101 = hudStrip(p99, "LeftHud", Color3_fromRGB_ret7, 0.34, Color3_fromRGB_ret8, 0.52, 3);
    v100.Position = UDim2.fromOffset(12, 52);
    v100.Size = UDim2.fromOffset(206, 44);
    local Frame = Instance.new("Frame");
    Frame.Name = "HpRow";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = v100;
    Frame.Position = UDim2.fromOffset(4, 3);
    Frame.Size = UDim2.new(1, -8, 0, 16);
    local v102 = DungeonPanel.DrawUiIcon(Frame, "hp", 13, 6);
    v102.AnchorPoint = Vector2.new(0, 0.5);
    v102.Position = UDim2.new(0, 0, 0.5, 0);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "HpTrack";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 4;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame2.BackgroundTransparency = 0.22;
    Frame2.Position = UDim2.fromOffset(16, 0);
    Frame2.Size = UDim2.new(1, -16, 1, 0);
    Frame2.ClipsDescendants = true;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "HpLag";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 5;
    Frame3.Parent = Frame2;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = Color3_new_ret;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.BackgroundTransparency = 0.28;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "HpFill";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 6;
    Frame4.Parent = Frame2;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = Color3_fromRGB_ret22;
    Frame4.Size = UDim2.fromScale(1, 1);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "ShieldFill";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 7;
    Frame5.Parent = Frame2;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = Color3_fromRGB_ret20;
    Frame5.AnchorPoint = Vector2.new(0, 1);
    Frame5.Position = UDim2.fromScale(0, 1);
    Frame5.Size = UDim2.new(0, 0, 0, 3);
    Frame5.Visible = false;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "ShieldCap";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.ZIndex = 8;
    Frame6.Parent = Frame5;
    Frame6.BackgroundTransparency = 0;
    Frame6.BackgroundColor3 = Color3_fromRGB_ret17;
    Frame6.AnchorPoint = Vector2.new(1, 0);
    Frame6.Position = UDim2.fromScale(1, 0);
    Frame6.Size = UDim2.new(0, 2, 1, 0);
    local v103 = makeLabel(Frame2, "HpText", "500/500", 11, Color3_new_ret, 8, false, true);
    v103.TextXAlignment = Enum.TextXAlignment.Center;
    v103.Size = UDim2.fromScale(1, 1);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "ShieldChip";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = 9;
    Frame7.Parent = Frame2;
    Frame7.BackgroundTransparency = 0;
    Frame7.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame7.BackgroundTransparency = 0.15;
    Frame7.AnchorPoint = Vector2.new(1, 0.5);
    Frame7.Position = UDim2.new(1, -2, 0.5, 0);
    Frame7.Size = UDim2.fromOffset(38, 12);
    Frame7.Visible = false;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Txt";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "+0";
    TextLabel.TextSize = 9;
    TextLabel.TextColor3 = Color3_fromRGB_ret21;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = 10;
    TextLabel.Parent = Frame7;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Size = UDim2.fromScale(1, 1);
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "VitalsRow";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.ZIndex = 4;
    Frame8.Parent = v100;
    Frame8.Position = UDim2.fromOffset(5, 22);
    Frame8.Size = UDim2.new(1, -10, 0, 16);
    local v104 = DungeonPanel.DrawUiIcon(Frame8, "life", 12, 6);
    v104.AnchorPoint = Vector2.new(0, 0.5);
    v104.Position = UDim2.new(0, 0, 0.5, 0);
    local v105 = makeLabel(Frame8, "Lives", "x3", 11, Color3_fromRGB_ret26, 6, false, true);
    v105.Position = UDim2.fromOffset(14, 0);
    v105.Size = UDim2.new(0, 26, 1, 0);
    local v106 = DungeonPanel.DrawUiIcon(Frame8, "souls", 12, 6);
    v106.AnchorPoint = Vector2.new(0, 0.5);
    v106.Position = UDim2.new(0, 42, 0.5, 0);
    local v107 = makeLabel(Frame8, "Souls", "0", 11, Color3_fromRGB_ret27, 6, false, true);
    v107.Position = UDim2.fromOffset(56, 0);
    v107.Size = UDim2.new(0, 52, 1, 0);
    v107.TextTruncate = Enum.TextTruncate.AtEnd;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "PetReadout";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.ZIndex = 5;
    Frame9.Parent = Frame8;
    Frame9.AnchorPoint = Vector2.new(1, 0.5);
    Frame9.Position = UDim2.new(1, 0, 0.5, 0);
    Frame9.Size = UDim2.new(0, 68, 1, 0);
    Frame9.Visible = false;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 3);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame9;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "PetEl";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(12, 12);
    ImageLabel.ZIndex = 6;
    ImageLabel.Parent = Frame9;
    ImageLabel.LayoutOrder = 1;
    local v108 = makeLabel(Frame9, "Txt", "0%", 10, Color3_fromRGB_ret19, 6, true, true);
    v108.LayoutOrder = 2;
    v108.AutomaticSize = Enum.AutomaticSize.X;
    v108.Size = UDim2.new(0, 0, 1, 0);
    v108.TextXAlignment = Enum.TextXAlignment.Right;

    return {
        card = v100,
        borders = v101,
        hpRow = Frame,
        hpIcon = v102,
        hpTrack = Frame2,
        hpLag = Frame3,
        hpFill = Frame4,
        hpText = v103,
        shieldBar = Frame5,
        shieldChip = Frame7,
        shieldLbl = TextLabel,
        vitalsRow = Frame8,
        lifeIcon = v104,
        livesLbl = v105,
        soulIcon = v106,
        soulsLbl = v107,
        petWrap = Frame9,
        petElIcon = ImageLabel,
        petLbl = v108
    };
end;

local function buildActionCluster(p109: userdata, u110: function, u111: function) -- Line: 695
    -- upvalues: GameAudio (copy), hudStrip (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), makeLabel (copy), Color3_fromRGB_ret2 (copy), drawCurioIcon (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret15 (copy), FONT (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "BuildToggleBtn";
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = true;
    TextButton.AnchorPoint = Vector2.new(0, 0.5);
    TextButton.Size = UDim2.fromOffset(44, 44);
    TextButton.ZIndex = 8;
    TextButton.Parent = p109;
    TextButton.Activated:Connect(function() -- Line: 707
        -- upvalues: GameAudio (ref), u110 (copy)
        GameAudio.Play("Click");
        u110();
    end);
    local v112, v113 = hudStrip(TextButton, "Visual", Color3_fromRGB_ret7, 0.36, Color3_fromRGB_ret8, 0.5, 8);
    v112.AnchorPoint = Vector2.new(0.5, 0.5);
    v112.Position = UDim2.fromScale(0.5, 0.5);
    v112.Size = UDim2.fromOffset(28, 28);
    local v114 = makeLabel(v112, "Key", "C", 12, Color3_fromRGB_ret2, 10, true, true);
    v114.TextXAlignment = Enum.TextXAlignment.Center;
    v114.Size = UDim2.fromScale(1, 1);
    local v115 = drawCurioIcon(v112, 0, 20, 10);
    v115.AnchorPoint = Vector2.new(0.5, 0.5);
    v115.Position = UDim2.fromScale(0.5, 0.5);
    v115.Visible = false;
    local Frame = Instance.new("Frame");
    Frame.Name = "Count";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 11;
    Frame.Parent = v112;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret17;
    Frame.AnchorPoint = Vector2.new(1, 1);
    Frame.Position = UDim2.new(1, 2, 1, 2);
    Frame.Size = UDim2.fromOffset(14, 12);
    Frame.Visible = false;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "N";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "0";
    TextLabel.TextSize = 9;
    TextLabel.TextColor3 = Color3_fromRGB_ret15;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = 12;
    TextLabel.Parent = Frame;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Size = UDim2.fromScale(1, 1);
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "FocusToggleBtn";
    TextButton2.BackgroundTransparency = 1;
    TextButton2.Text = "";
    TextButton2.AutoButtonColor = false;
    TextButton2.Selectable = true;
    TextButton2.AnchorPoint = Vector2.new(0, 0.5);
    TextButton2.Size = UDim2.fromOffset(44, 44);
    TextButton2.ZIndex = 8;
    TextButton2.Parent = p109;
    TextButton2.Activated:Connect(function() -- Line: 746
        -- upvalues: GameAudio (ref), u111 (copy)
        GameAudio.Play("Click");
        u111();
    end);
    local v116, v117 = hudStrip(TextButton2, "Visual", Color3_fromRGB_ret7, 0.36, Color3_fromRGB_ret8, 0.5, 8);
    v116.AnchorPoint = Vector2.new(0.5, 0.5);
    v116.Position = UDim2.fromScale(0.5, 0.5);
    v116.Size = UDim2.fromOffset(28, 28);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Glyph";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 10;
    Frame2.Parent = v116;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromOffset(14, 14);
    local u118 = {};

    local function gpx(p119: number, p120: number, p121: number, p122: number) -- Line: 763
        -- upvalues: Frame2 (copy), Color3_fromRGB_ret2 (ref), u118 (copy)
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "P";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 10;
        Frame3.Parent = Frame2;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame3.Position = UDim2.fromOffset(p119, p120);
        Frame3.Size = UDim2.fromOffset(p121, p122);
        table.insert(u118, Frame3);

        return Frame3;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "P";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 10;
    Frame3.Parent = Frame2;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame3.Position = UDim2.fromOffset(0, 0);
    Frame3.Size = UDim2.fromOffset(4, 2);
    table.insert(u118, Frame3);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "P";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 10;
    Frame4.Parent = Frame2;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame4.Position = UDim2.fromOffset(0, 2);
    Frame4.Size = UDim2.fromOffset(2, 2);
    table.insert(u118, Frame4);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "P";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 10;
    Frame5.Parent = Frame2;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame5.Position = UDim2.fromOffset(10, 0);
    Frame5.Size = UDim2.fromOffset(4, 2);
    table.insert(u118, Frame5);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "P";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.ZIndex = 10;
    Frame6.Parent = Frame2;
    Frame6.BackgroundTransparency = 0;
    Frame6.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame6.Position = UDim2.fromOffset(12, 2);
    Frame6.Size = UDim2.fromOffset(2, 2);
    table.insert(u118, Frame6);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "P";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = 10;
    Frame7.Parent = Frame2;
    Frame7.BackgroundTransparency = 0;
    Frame7.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame7.Position = UDim2.fromOffset(0, 12);
    Frame7.Size = UDim2.fromOffset(4, 2);
    table.insert(u118, Frame7);
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "P";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.ZIndex = 10;
    Frame8.Parent = Frame2;
    Frame8.BackgroundTransparency = 0;
    Frame8.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame8.Position = UDim2.fromOffset(0, 10);
    Frame8.Size = UDim2.fromOffset(2, 2);
    table.insert(u118, Frame8);
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "P";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.ZIndex = 10;
    Frame9.Parent = Frame2;
    Frame9.BackgroundTransparency = 0;
    Frame9.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame9.Position = UDim2.fromOffset(10, 12);
    Frame9.Size = UDim2.fromOffset(4, 2);
    table.insert(u118, Frame9);
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "P";
    Frame10.BackgroundTransparency = 1;
    Frame10.BorderSizePixel = 0;
    Frame10.ZIndex = 10;
    Frame10.Parent = Frame2;
    Frame10.BackgroundTransparency = 0;
    Frame10.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame10.Position = UDim2.fromOffset(12, 10);
    Frame10.Size = UDim2.fromOffset(2, 2);
    table.insert(u118, Frame10);
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "P";
    Frame11.BackgroundTransparency = 1;
    Frame11.BorderSizePixel = 0;
    Frame11.ZIndex = 10;
    Frame11.Parent = Frame2;
    Frame11.BackgroundTransparency = 0;
    Frame11.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame11.Position = UDim2.fromOffset(5, 5);
    Frame11.Size = UDim2.fromOffset(4, 4);
    table.insert(u118, Frame11);

    return {
        buildBtn = TextButton,
        buildBox = v112,
        buildBorders = v113,
        buildKeyLbl = v114,
        buildCurioIcon = v115,
        buildBadge = Frame,
        buildBadgeLbl = TextLabel,
        focusBtn = TextButton2,
        focusBox = v116,
        focusBorders = v117,
        glyphParts = u118,
        focusCore = Frame11
    };
end;

local function buildMidHud(p123: userdata, u124: userdata, u125: function) -- Line: 786
    -- upvalues: hudStrip (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), makeLabel (copy), Color3_new_ret (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret25 (copy), Color3_fromRGB_ret15 (copy), GameConsole (copy), FONT (copy), GameAudio (copy), Color3_fromRGB_ret34 (copy)
    local v126, v127 = hudStrip(p123, "MidHud", Color3_fromRGB_ret7, 0.38, Color3_fromRGB_ret8, 0.5, 3);
    v126.AnchorPoint = Vector2.new(0.5, 0);
    v126.Position = UDim2.new(0.5, 0, 0, 6);
    v126.Size = UDim2.fromOffset(256, 28);
    local Frame = Instance.new("Frame");
    Frame.Name = "Pips";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 5;
    Frame.Parent = v126;
    Frame.AnchorPoint = Vector2.new(0, 0.5);
    Frame.Position = UDim2.new(0, 8, 0.5, 0);
    Frame.Size = UDim2.fromOffset(74, 16);
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 4);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame;
    local v128 = makeLabel(v126, "Sub", "R1/4 · W1/2", 11, Color3_new_ret, 6, false, true);
    v128.TextXAlignment = Enum.TextXAlignment.Right;
    v128.TextTruncate = Enum.TextTruncate.AtEnd;
    v128.AnchorPoint = Vector2.new(1, 0.5);
    v128.Position = UDim2.new(1, -8, 0.5, 0);
    v128.Size = UDim2.new(1, -92, 1, 0);
    local v129, v130 = hudStrip(p123, "LeylineToast", Color3_fromRGB_ret9, 0.28, Color3_fromRGB_ret14, 0.38, 6);
    v129.AnchorPoint = Vector2.new(0.5, 0);
    v129.Position = UDim2.new(0.5, 0, 0, 38);
    v129.Size = UDim2.fromOffset(280, 24);
    v129.Visible = false;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "ElemBar";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 7;
    Frame2.Parent = v129;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret14;
    Frame2.Position = UDim2.fromOffset(1, 1);
    Frame2.Size = UDim2.new(0, 3, 1, -2);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "ElemIcon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(13, 13);
    ImageLabel.ZIndex = 8;
    ImageLabel.Parent = v129;
    ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel.Position = UDim2.new(0, 8, 0.5, 0);
    local v131 = makeLabel(v129, "Txt", "", 11, Color3.fromRGB(234, 218, 255), 8, false, true);
    v131.Position = UDim2.fromOffset(25, 0);
    v131.Size = UDim2.new(1, -31, 1, 0);
    v131.TextTruncate = Enum.TextTruncate.AtEnd;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "LobbyBar";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 6;
    Frame3.Parent = p123;
    Frame3.AnchorPoint = Vector2.new(0.5, 1);
    Frame3.Position = UDim2.new(0.5, 0, 1, -12);
    Frame3.Size = UDim2.fromOffset(240, 44);
    Frame3.Visible = false;
    local u132, v133 = GameConsole.PixelButton(Frame3, "Ready", Color3_fromRGB_ret25);
    u132.Selectable = true;
    u132.ZIndex = 7;
    v133.ZIndex = 8;
    v133.Text = "Ready";
    v133.FontFace = FONT;
    u132.Activated:Connect(function() -- Line: 478
        -- upvalues: u132 (copy), GameAudio (ref), u125 (copy)
        if not u132.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u125();
    end);
    u132.Size = UDim2.fromOffset(114, 44);
    v133.TextSize = 14;

    local function u134() -- Line: 843
        -- upvalues: u124 (copy)
        u124:FireServer("shopOpen");
    end;

    local u135, v136 = GameConsole.PixelButton(Frame3, "Lich", Color3_fromRGB_ret14);
    u135.Selectable = true;
    u135.ZIndex = 7;
    v136.ZIndex = 8;
    v136.Text = "The Lich";
    v136.FontFace = FONT;
    u135.Activated:Connect(function() -- Line: 478
        -- upvalues: u135 (copy), GameAudio (ref), u134 (copy)
        if not u135.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u134();
    end);
    u135.Position = UDim2.fromOffset(122, 0);
    u135.Size = UDim2.fromOffset(114, 44);
    v136.TextSize = 14;

    local function u137() -- Line: 850
        -- upvalues: u124 (copy)
        u124:FireServer("shrineOpen");
    end;

    local u138, v139 = GameConsole.PixelButton(Frame3, "Shrine", Color3_fromRGB_ret34);
    u138.Selectable = true;
    u138.ZIndex = 7;
    v139.ZIndex = 8;
    v139.Text = "Shrine";
    v139.FontFace = FONT;
    u138.Activated:Connect(function() -- Line: 478
        -- upvalues: u138 (copy), GameAudio (ref), u137 (copy)
        if not u138.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u137();
    end);
    u138.Position = UDim2.fromOffset(244, 0);
    u138.Size = UDim2.fromOffset(114, 44);
    u138.Visible = false;
    v139.TextSize = 13;

    return {
        card = v126,
        borders = v127,
        pipsRow = Frame,
        pipsLayout = UIListLayout,
        subLbl = v128,
        leyCard = v129,
        leyBorders = v130,
        leyBar = Frame2,
        leyIcon = ImageLabel,
        leyLbl = v131,
        lobbyBar = Frame3,
        readyBtn = u132,
        readyLbl = v133,
        lichBtn = u135,
        lichLbl = v136,
        shrineBtn = u138,
        shrineLbl = v139
    };
end;

local function buildBossHud(p140: userdata) -- Line: 869
    -- upvalues: hudStrip (copy), makeLabel (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret15 (copy), FONT (copy), u6 (copy), Color3_new_ret (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret28 (copy), Color3_fromRGB_ret35 (copy), Color3_fromRGB_ret36 (copy)
    local v141, v142 = hudStrip(p140, "BossHud", Color3.fromRGB(12, 32, 48), 0.3, Color3.fromRGB(118, 224, 255), 0.44, 4);
    v141.AnchorPoint = Vector2.new(0.5, 0);
    v141.Position = UDim2.new(0.5, 0, 0, 38);
    v141.Size = UDim2.fromOffset(356, 40);
    v141.Visible = false;
    local Frame = Instance.new("Frame");
    Frame.Name = "Content";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 5;
    Frame.Parent = v141;
    Frame.Position = UDim2.fromOffset(6, 3);
    Frame.Size = UDim2.new(1, -12, 1, -6);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "HeadRow";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 6;
    Frame2.Parent = Frame;
    Frame2.Position = UDim2.fromOffset(0, 0);
    Frame2.Size = UDim2.new(1, 0, 0, 16);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "LeftFlow";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 6;
    Frame3.Parent = Frame2;
    Frame3.Position = UDim2.fromOffset(0, 0);
    Frame3.Size = UDim2.new(1, -110, 1, 0);
    Frame3.ClipsDescendants = true;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 4);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame3;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "AuraIcon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(13, 13);
    ImageLabel.ZIndex = 7;
    ImageLabel.Parent = Frame3;
    ImageLabel.LayoutOrder = 0;
    ImageLabel.Visible = false;
    local v143 = makeLabel(Frame3, "Name", "Frost Golem", 12, Color3.fromRGB(168, 236, 255), 7, true, true);
    v143.LayoutOrder = 1;
    v143.AutomaticSize = Enum.AutomaticSize.X;
    v143.Size = UDim2.new(0, 0, 1, 0);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "BrokenChip";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 7;
    Frame4.Parent = Frame3;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = Color3_fromRGB_ret17;
    Frame4.LayoutOrder = 2;
    Frame4.Size = UDim2.fromOffset(36, 12);
    Frame4.Visible = false;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "T";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "BRK!";
    TextLabel.TextSize = 9;
    TextLabel.TextColor3 = Color3_fromRGB_ret15;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = 8;
    TextLabel.Parent = Frame4;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Size = UDim2.fromScale(1, 1);
    local v144 = {};

    for i, v in ipairs(u6) do
        local v145 = "St_" .. v.label;
        local bg = v.bg;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = v145;
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.ZIndex = 7;
        Frame5.Parent = Frame3;
        Frame5.BackgroundTransparency = 0;
        Frame5.BackgroundColor3 = bg;
        Frame5.LayoutOrder = i + 2;
        Frame5.Size = UDim2.fromOffset(v.label == "QTM" and 36 or 26, 12);
        Frame5.Visible = false;
        local v146 = makeLabel(Frame5, "T", v.label, 8, v.ink, 8, true, not v.darkInk);
        v146.TextXAlignment = Enum.TextXAlignment.Center;
        v146.Size = UDim2.fromScale(1, 1);
        table.insert(v144, {
            frame = Frame5,
            lbl = v146,
            def = v
        });
    end;

    local v147 = makeLabel(Frame2, "HpNum", "P1/3 · 100%", 11, Color3_new_ret, 7, true, true);
    v147.TextXAlignment = Enum.TextXAlignment.Right;
    v147.AnchorPoint = Vector2.new(1, 0);
    v147.Position = UDim2.new(1, 0, 0, 0);
    v147.Size = UDim2.fromOffset(110, 16);
    v147.TextTruncate = Enum.TextTruncate.AtEnd;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "HpTrack";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 5;
    Frame5.Parent = Frame;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame5.BackgroundTransparency = 0.2;
    Frame5.Position = UDim2.fromOffset(0, 18);
    Frame5.Size = UDim2.new(1, 0, 0, 10);
    Frame5.ClipsDescendants = true;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "HpLag";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.ZIndex = 6;
    Frame6.Parent = Frame5;
    Frame6.BackgroundTransparency = 0;
    Frame6.BackgroundColor3 = Color3_new_ret;
    Frame6.Size = UDim2.fromScale(1, 1);
    Frame6.BackgroundTransparency = 0.25;
    local Color3_fromRGB_ret38 = Color3.fromRGB(36, 124, 172);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "HpFill";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = 7;
    Frame7.Parent = Frame5;
    Frame7.BackgroundTransparency = 0;
    Frame7.BackgroundColor3 = Color3_fromRGB_ret38;
    Frame7.Size = UDim2.fromScale(1, 1);
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "ToughTrack";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.ZIndex = 5;
    Frame8.Parent = Frame;
    Frame8.BackgroundTransparency = 0;
    Frame8.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame8.BackgroundTransparency = 0.25;
    Frame8.Position = UDim2.fromOffset(0, 30);
    Frame8.Size = UDim2.new(1, 0, 0, 4);
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "Fill";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.ZIndex = 6;
    Frame9.Parent = Frame8;
    Frame9.BackgroundTransparency = 0;
    Frame9.BackgroundColor3 = Color3_fromRGB_ret28;
    Frame9.Size = UDim2.fromScale(1, 1);
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "ElemShieldTrack";
    Frame10.BackgroundTransparency = 1;
    Frame10.BorderSizePixel = 0;
    Frame10.ZIndex = 5;
    Frame10.Parent = Frame;
    Frame10.BackgroundTransparency = 0;
    Frame10.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame10.Position = UDim2.fromOffset(0, 36);
    Frame10.Size = UDim2.new(1, 0, 0, 0);
    Frame10.ClipsDescendants = true;
    Frame10.Visible = false;
    local Color3_fromRGB_ret39 = Color3.fromRGB(178, 108, 255);
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "Fill";
    Frame11.BackgroundTransparency = 1;
    Frame11.BorderSizePixel = 0;
    Frame11.ZIndex = 6;
    Frame11.Parent = Frame10;
    Frame11.BackgroundTransparency = 0;
    Frame11.BackgroundColor3 = Color3_fromRGB_ret39;
    Frame11.Size = UDim2.fromScale(1, 1);
    local Frame12 = Instance.new("Frame");
    Frame12.Name = "HintScrim";
    Frame12.BackgroundTransparency = 1;
    Frame12.BorderSizePixel = 0;
    Frame12.ZIndex = 7;
    Frame12.Parent = Frame10;
    Frame12.BackgroundTransparency = 0;
    Frame12.BackgroundColor3 = Color3_fromRGB_ret35;
    Frame12.BackgroundTransparency = 0.2;
    Frame12.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame12.Position = UDim2.fromScale(0.5, 0.5);
    Frame12.Size = UDim2.new(1, -6, 1, 0);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Hint";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = "";
    TextLabel2.TextSize = 9;
    TextLabel2.TextColor3 = Color3_fromRGB_ret36;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.ZIndex = 8;
    TextLabel2.Parent = Frame12;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.Size = UDim2.fromScale(1, 1);

    return {
        shieldVisible = false,
        shieldHeight = 0,
        shieldTargetH = 0,
        lastHp = 0,
        lagHp = 0,
        lagHoldUntil = 0,
        card = v141,
        borders = v142,
        content = Frame,
        headRow = Frame2,
        leftFlow = Frame3,
        auraIcon = ImageLabel,
        nameLbl = v143,
        brokenChip = Frame4,
        brokenLbl = TextLabel,
        statusFrames = v144,
        hpNumLbl = v147,
        hpTrack = Frame5,
        hpLag = Frame6,
        hpFill = Frame7,
        toughTrack = Frame8,
        toughFill = Frame9,
        shieldTrack = Frame10,
        shieldFill = Frame11,
        shieldHintLbl = TextLabel2
    };
end;

local function roleSkillShort(p148) -- Line: 995
    return p148 == "Mender" and "HEAL" or (p148 == "Bulwark" and "SHIELD" or (p148 == "Beacon" and "SURGE" or "SKILL"));
end;

local function buildPetPartyWidget(p149: userdata, u150: function, u151: function, u152: function) -- Line: 1003
    -- upvalues: hudStrip (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret19 (copy), makeLabel (copy), Color3_new_ret (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret (copy), FONT (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret17 (copy), GameAudio (copy), ClientSettings (copy), Color3_fromRGB_ret2 (copy), Keybinds (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "PetPartyHud";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 12;
    Frame.Parent = p149;
    Frame.Position = UDim2.fromOffset(0, 0);
    Frame.Size = UDim2.fromOffset(168, 198);
    Frame.Visible = false;
    local u153 = {};

    for i = 1, 3 do
        local v154, v155 = hudStrip(Frame, "PetSlot" .. i, Color3_fromRGB_ret7, 0.36, Color3_fromRGB_ret8, 0.52, 12);
        v154.Size = UDim2.fromOffset(168, 44);
        v154.Visible = false;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "ActiveBar";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 13;
        Frame2.Parent = v154;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = Color3_fromRGB_ret19;
        Frame2.Position = UDim2.fromOffset(1, 1);
        Frame2.Size = UDim2.new(0, 4, 1, -2);
        Frame2.Visible = false;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Portrait";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        ImageLabel.Position = UDim2.fromOffset(7, 4);
        ImageLabel.Size = UDim2.fromOffset(34, 34);
        ImageLabel.ZIndex = 13;
        ImageLabel.Visible = false;
        ImageLabel.Parent = v154;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "ElemIcon";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.Size = UDim2.fromOffset(15, 15);
        ImageLabel2.ZIndex = 14;
        ImageLabel2.Parent = v154;
        ImageLabel2.Position = UDim2.fromOffset(29, 24);
        ImageLabel2.Visible = false;
        local v156 = makeLabel(v154, "NameLbl", "", 11, Color3_new_ret, 14, true, true);
        v156.Position = UDim2.fromOffset(48, 4);
        v156.Size = UDim2.new(1, -72, 0, 14);
        v156.TextTruncate = Enum.TextTruncate.AtEnd;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "KeyChip";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 14;
        Frame3.Parent = v154;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret6;
        Frame3.BackgroundTransparency = 0.16;
        Frame3.AnchorPoint = Vector2.new(1, 0);
        Frame3.Position = UDim2.new(1, -5, 0, 4);
        Frame3.Size = UDim2.fromOffset(15, 14);
        local v157 = tostring(i);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "KeyLbl";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = v157;
        TextLabel.TextSize = 10;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.ZIndex = 15;
        TextLabel.Parent = Frame3;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Size = UDim2.fromScale(1, 1);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "OnBadge";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 15;
        Frame4.Parent = v154;
        Frame4.BackgroundTransparency = 0;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret19;
        Frame4.Position = UDim2.fromOffset(48, 19);
        Frame4.Size = UDim2.fromOffset(24, 12);
        Frame4.Visible = false;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "OnLbl";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT;
        TextLabel2.Text = "ON";
        TextLabel2.TextSize = 8;
        TextLabel2.TextColor3 = Color3_fromRGB_ret15;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.ZIndex = 15;
        TextLabel2.Parent = Frame4;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel2.Size = UDim2.fromScale(1, 1);
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "BurstPill";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.ZIndex = 15;
        Frame5.Parent = v154;
        Frame5.BackgroundTransparency = 0;
        Frame5.BackgroundColor3 = Color3_fromRGB_ret17;
        Frame5.Position = UDim2.fromOffset(48, 19);
        Frame5.Size = UDim2.fromOffset(46, 12);
        Frame5.Visible = false;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "BurstLbl";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = "T! BURST";
        TextLabel3.TextSize = 8;
        TextLabel3.TextColor3 = Color3_fromRGB_ret15;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.ZIndex = 15;
        TextLabel3.Parent = Frame5;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel3.Size = UDim2.fromScale(1, 1);
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "ReactBadge";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.ZIndex = 15;
        Frame6.Parent = v154;
        Frame6.BackgroundTransparency = 0;
        Frame6.BackgroundColor3 = Color3_fromRGB_ret17;
        Frame6.AnchorPoint = Vector2.new(1, 0);
        Frame6.Position = UDim2.new(1, -5, 0, 19);
        Frame6.Size = UDim2.fromOffset(48, 13);
        Frame6.Visible = false;
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "ReactLbl";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = "REACT!";
        TextLabel4.TextSize = 8;
        TextLabel4.TextColor3 = Color3_fromRGB_ret15;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.ZIndex = 15;
        TextLabel4.Parent = Frame6;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.Size = UDim2.fromScale(1, 1);
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "EnergyTrack";
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;
        Frame7.ZIndex = 13;
        Frame7.Parent = v154;
        Frame7.BackgroundTransparency = 0;
        Frame7.BackgroundColor3 = Color3_fromRGB_ret6;
        Frame7.BackgroundTransparency = 0.2;
        Frame7.Position = UDim2.fromOffset(48, 35);
        Frame7.Size = UDim2.new(1, -54, 0, 4);
        Frame7.ClipsDescendants = true;
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "EnergyFill";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = 14;
        Frame8.Parent = Frame7;
        Frame8.BackgroundTransparency = 0;
        Frame8.BackgroundColor3 = Color3_fromRGB_ret19;
        Frame8.Size = UDim2.fromScale(0, 1);
        local Color3_fromRGB_ret38 = Color3.fromRGB(4, 10, 16);
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "SwapSweep";
        Frame9.BackgroundTransparency = 1;
        Frame9.BorderSizePixel = 0;
        Frame9.ZIndex = 15;
        Frame9.Parent = v154;
        Frame9.BackgroundTransparency = 0;
        Frame9.BackgroundColor3 = Color3_fromRGB_ret38;
        Frame9.BackgroundTransparency = 0.34;
        Frame9.AnchorPoint = Vector2.new(0, 1);
        Frame9.Position = UDim2.new(0, 1, 1, -1);
        Frame9.Size = UDim2.new(1, -2, 0, 0);
        Frame9.Visible = false;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Hit";
        TextButton.BackgroundTransparency = 1;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.Selectable = true;
        TextButton.Size = UDim2.fromScale(1, 1);
        TextButton.ZIndex = 16;
        TextButton.Parent = v154;
        TextButton.Activated:Connect(function() -- Line: 1104
            -- upvalues: GameAudio (ref), u150 (copy), i (copy)
            GameAudio.Play("Click");
            u150(i);
        end);
        u153[i] = {
            baseX = 0,
            baseY = 0,
            lastPetId = -1,
            lastEl = "",
            lastName = "",
            card = v154,
            borders = v155,
            activeBar = Frame2,
            portrait = ImageLabel,
            elemIcon = ImageLabel2,
            nameLbl = v156,
            keyChip = Frame3,
            keyLbl = TextLabel,
            onBadge = Frame4,
            onLbl = TextLabel2,
            burstPill = Frame5,
            burstLbl = TextLabel3,
            reactBadge = Frame6,
            reactLbl = TextLabel4,
            energyTrack = Frame7,
            energyFill = Frame8,
            swapSweep = Frame9,
            hit = TextButton
        };
        local _ = i;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "PetActionDock";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 12;
    Frame2.Parent = Frame;
    Frame2.Position = UDim2.fromOffset(0, 148);
    Frame2.Size = UDim2.fromOffset(168, 34);
    Frame2.Visible = false;
    local v158, v159 = hudStrip(Frame2, "PetSkillBar", Color3_fromRGB_ret7, 0.28, Color3_fromRGB_ret8, 0.44, 12);
    v158.Position = UDim2.fromOffset(0, 0);
    v158.Size = UDim2.fromOffset(81, 34);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "KeyChip";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 13;
    Frame3.Parent = v158;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame3.BackgroundTransparency = 0.14;
    Frame3.Position = UDim2.fromOffset(4, 3);
    Frame3.Size = UDim2.fromOffset(15, 13);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Key";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "E";
    TextLabel.TextSize = 9;
    TextLabel.TextColor3 = Color3_fromRGB_ret17;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = 14;
    TextLabel.Parent = Frame3;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Size = UDim2.fromScale(1, 1);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "ElemIcon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(13, 13);
    ImageLabel.ZIndex = 14;
    ImageLabel.Parent = v158;
    ImageLabel.Position = UDim2.fromOffset(21, 3);
    ImageLabel.Visible = false;
    local v160 = makeLabel(v158, "SkillName", "SKILL", 9, Color3_new_ret, 14, true, true);
    v160.Position = UDim2.fromOffset(4, 16);
    v160.Size = UDim2.new(1, -34, 0, 12);
    v160.TextTruncate = Enum.TextTruncate.AtEnd;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "CdLbl";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = "RDY";
    TextLabel2.TextSize = 9;
    TextLabel2.TextColor3 = Color3_fromRGB_ret19;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.ZIndex = 14;
    TextLabel2.Parent = v158;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.AnchorPoint = Vector2.new(1, 0);
    TextLabel2.Position = UDim2.new(1, -4, 0, 16);
    TextLabel2.Size = UDim2.fromOffset(30, 12);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "BarTrack";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 13;
    Frame4.Parent = v158;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame4.BackgroundTransparency = 0.2;
    Frame4.AnchorPoint = Vector2.new(0, 1);
    Frame4.Position = UDim2.new(0, 4, 1, -3);
    Frame4.Size = UDim2.new(1, -8, 0, 3);
    Frame4.ClipsDescendants = true;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "BarFill";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 14;
    Frame5.Parent = Frame4;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = Color3_fromRGB_ret19;
    Frame5.Size = UDim2.fromScale(1, 1);
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "AutoTag";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT;
    TextLabel3.Text = "AUTO";
    TextLabel3.TextSize = 8;
    TextLabel3.TextColor3 = Color3_fromRGB_ret17;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.ZIndex = 15;
    TextLabel3.Parent = v158;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel3.AnchorPoint = Vector2.new(1, 0);
    TextLabel3.Position = UDim2.new(1, -4, 0, 3);
    TextLabel3.Size = UDim2.fromOffset(30, 10);

    local function syncAutoTag() -- Line: 1184
        -- upvalues: TextLabel3 (copy), ClientSettings (ref)
        TextLabel3.Visible = ClientSettings.Get("pac") == true;
    end;

    TextLabel3.Visible = ClientSettings.Get("pac") == true;
    ClientSettings.Changed:Connect(function(p161: string?) -- Line: 1188
        -- upvalues: TextLabel3 (copy), ClientSettings (ref)
        if p161 == nil or p161 == "pac" then
            TextLabel3.Visible = ClientSettings.Get("pac") == true;
        end;
    end);
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Hit";
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = true;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 16;
    TextButton.Parent = v158;
    TextButton.Activated:Connect(function() -- Line: 1201
        -- upvalues: GameAudio (ref), u151 (copy)
        GameAudio.Play("Click");
        u151();
    end);
    local v162, v163 = hudStrip(Frame2, "PetBurstBar", Color3_fromRGB_ret7, 0.28, Color3_fromRGB_ret8, 0.44, 12);
    v162.Position = UDim2.fromOffset(87, 0);
    v162.Size = UDim2.fromOffset(81, 34);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "KeyChip";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.ZIndex = 13;
    Frame6.Parent = v162;
    Frame6.BackgroundTransparency = 0;
    Frame6.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame6.BackgroundTransparency = 0.14;
    Frame6.Position = UDim2.fromOffset(4, 3);
    Frame6.Size = UDim2.fromOffset(15, 13);
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Key";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT;
    TextLabel4.Text = "T";
    TextLabel4.TextSize = 9;
    TextLabel4.TextColor3 = Color3_fromRGB_ret17;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.ZIndex = 14;
    TextLabel4.Parent = Frame6;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel4.Size = UDim2.fromScale(1, 1);
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "ElemIcon";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.Size = UDim2.fromOffset(13, 13);
    ImageLabel2.ZIndex = 14;
    ImageLabel2.Parent = v162;
    ImageLabel2.Position = UDim2.fromOffset(21, 3);
    ImageLabel2.Visible = false;
    local v164 = makeLabel(v162, "BurstName", "BURST", 9, Color3_new_ret, 14, true, true);
    v164.Position = UDim2.fromOffset(4, 16);
    v164.Size = UDim2.new(1, -36, 0, 12);
    v164.TextTruncate = Enum.TextTruncate.AtEnd;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "ValLbl";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT;
    TextLabel5.Text = "0%";
    TextLabel5.TextSize = 9;
    TextLabel5.TextColor3 = Color3_fromRGB_ret;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.ZIndex = 14;
    TextLabel5.Parent = v162;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel5.AnchorPoint = Vector2.new(1, 0);
    TextLabel5.Position = UDim2.new(1, -4, 0, 16);
    TextLabel5.Size = UDim2.fromOffset(34, 12);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "BarTrack";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = 13;
    Frame7.Parent = v162;
    Frame7.BackgroundTransparency = 0;
    Frame7.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame7.BackgroundTransparency = 0.2;
    Frame7.AnchorPoint = Vector2.new(0, 1);
    Frame7.Position = UDim2.new(0, 4, 1, -3);
    Frame7.Size = UDim2.new(1, -8, 0, 3);
    Frame7.ClipsDescendants = true;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "BarFill";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.ZIndex = 14;
    Frame8.Parent = Frame7;
    Frame8.BackgroundTransparency = 0;
    Frame8.BackgroundColor3 = Color3_fromRGB_ret19;
    Frame8.Size = UDim2.fromScale(0, 1);
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "Hit";
    TextButton2.BackgroundTransparency = 1;
    TextButton2.Text = "";
    TextButton2.AutoButtonColor = false;
    TextButton2.Selectable = true;
    TextButton2.Size = UDim2.fromScale(1, 1);
    TextButton2.ZIndex = 16;
    TextButton2.Parent = v162;
    TextButton2.Activated:Connect(function() -- Line: 1251
        -- upvalues: GameAudio (ref), u152 (copy)
        GameAudio.Play("Click");
        u152();
    end);
    local v165 = makeLabel(Frame, "SwapHint", "1-3 / X Swap · E Skill · T Burst", 9, Color3_fromRGB_ret2, 13, false, true);
    v165.TextXAlignment = Enum.TextXAlignment.Center;
    v165.Position = UDim2.fromOffset(0, 185);
    v165.Size = UDim2.fromOffset(168, 12);
    v165.Visible = false;

    local function syncPetKeys() -- Line: 1263
        -- upvalues: u153 (copy), Keybinds (ref), Frame3 (copy), TextLabel (copy), Frame6 (copy), TextLabel4 (copy)
        local function fit(p166: userdata, p167: userdata, p168: string) -- Line: 1264
            p167.Text = p168;
            p166.Size = UDim2.fromOffset(#p168 >= 2 and 24 or 15, p166.Size.Y.Offset);
        end;

        local v169 = { "DPet1", "DPet2", "DPet3" };

        for i, v in ipairs(u153) do
            local v170 = v169[i];

            if v170 then
                local keyChip = v.keyChip;
                local keyLbl = v.keyLbl;
                local v171 = Keybinds.Short(v170);
                keyLbl.Text = v171;
                keyChip.Size = UDim2.fromOffset(#v171 >= 2 and 24 or 15, keyChip.Size.Y.Offset);
            end;
        end;

        local v172 = Frame3;
        local v173 = Keybinds.Short("DPetSkill");
        TextLabel.Text = v173;
        v172.Size = UDim2.fromOffset(#v173 >= 2 and 24 or 15, v172.Size.Y.Offset);
        local v174 = Frame6;
        local v175 = Keybinds.Short("DPetBurst");
        TextLabel4.Text = v175;
        v174.Size = UDim2.fromOffset(#v175 >= 2 and 24 or 15, v174.Size.Y.Offset);
    end;

    syncPetKeys();
    Keybinds.Changed:Connect(syncPetKeys);

    return {
        activeIndent = -6,
        activeLift = 0,
        lastSkillEl = "",
        lastSkillName = "",
        horizontal = false,
        compactCard = false,
        miniDock = false,
        root = Frame,
        slots = u153,
        dock = Frame2,
        skillAutoLbl = TextLabel3,
        skillBar = v158,
        skillBorders = v159,
        skillKeyChip = Frame3,
        skillElemIcon = ImageLabel,
        skillNameLbl = v160,
        skillCdLbl = TextLabel2,
        skillBarFill = Frame5,
        burstBar = v162,
        burstBorders = v163,
        burstKeyChip = Frame6,
        burstElemIcon = ImageLabel2,
        burstNameLbl = v164,
        burstValLbl = TextLabel5,
        burstBarFill = Frame8,
        hintLbl = v165
    };
end;

local function layoutPetParty(p176: table, p177: table, p178: userdata, p179: userdata, p180: number, p181: number, p182: string, p183: boolean, p184: any, p185: any) -- Line: 1309
    -- upvalues: readTouchRect (copy)
    local v186 = tonumber(p177.petTeamCount) or 0;
    local math_clamp_ret = math.clamp(v186, 0, 3);

    if math_clamp_ret <= 0 then
        p176.root.Visible = false;

        return;
    end;

    local v187 = typeof(p185) ~= "number" and 120 or math.round(p185);
    local TopianTouchControls = p179:FindFirstChild("TopianTouchControls");
    local v188 = readTouchRect(p178, TopianTouchControls, "PunchRect", "Punch");
    local v189 = readTouchRect(p178, TopianTouchControls, "JumpRect", "Jump");
    local v190 = readTouchRect(p178, TopianTouchControls, "MoveRect", "MovePad");
    local v191 = v188 or Rect.new(p180 - 8 - 84, p181 - 8 - 84, p180 - 8, p181 - 8);
    local math_min_ret = math.min(v191.Width, v191.Height);
    local math_round_ret = math.round(math_min_ret);
    local math_clamp_ret2 = math.clamp(math_round_ret, 64, 112);
    local math_round_ret2 = math.round(math_clamp_ret2 * 0.78);
    local math_clamp_ret3 = math.clamp(math_round_ret2, 54, 76);
    local math_floor_ret = math.floor(math_clamp_ret2 * 0.12);
    local math_clamp_ret4 = math.clamp(math_floor_ret, 8, 12);
    local v192;

    if v189 then
        v192 = v189.Min.Y;
    else
        v192 = v191.Min.Y;
    end;

    local v193 = math.min(v192, v191.Min.Y) - math_clamp_ret4 - math_clamp_ret3;
    local v194 = not v190 and 132 or math.round(v190.Max.X);
    local v195;

    if v189 then
        v195 = math.round(v189.Min.X);
    else
        v195 = math.round(v191.Min.X - math_clamp_ret4 - math_clamp_ret2);
    end;

    local v196 = false;
    local v197 = false;
    local v198 = false;
    local v199 = false;
    local v200 = false;
    local v201 = false;
    local v202 = false;
    local v203 = false;
    local _ = p180 - 180;
    local v204, v205, v206, v207, v208, v209, v210, v211, v212;

    if p182 == "desktop" then
        if p183 then
            v204 = 42;
            v205 = 5;
            v206 = 28;
            local v213 = math_clamp_ret * v204 + math.max(0, math_clamp_ret - 1) * v205 + 5 + v206;
            v207 = p180 - 86;
            local math_floor_ret2 = math.floor(p181 * 0.36);
            local math_max_ret = math.max(v187 + 16, math_floor_ret2);
            local math_max_ret2 = math.max(54, p181 - v213 - 16);
            v208 = math.clamp(math_max_ret, 54, math_max_ret2);
            v209 = 4;
            v199 = false;
            v203 = true;
            v202 = false;
            v210 = 74;
            v211 = true;
            v200 = true;
            v201 = true;
            v212 = 74;
        else
            v204 = 44;
            v205 = 5;
            v206 = 34;
            local v214 = math_clamp_ret * v204 + math.max(0, math_clamp_ret - 1) * v205 + 6 + v206 + 15;
            v207 = p180 - 180;
            local math_floor_ret2 = math.floor(p181 * 0.36);
            local math_max_ret = math.max(v187 + 16, math_floor_ret2);
            local math_max_ret2 = math.max(54, p181 - v214 - 16);
            v208 = math.clamp(math_max_ret, 54, math_max_ret2);
            v209 = 6;
            v199 = true;
            v202 = true;
            v210 = 168;
            v211 = true;
            v200 = true;
            v201 = true;
            v212 = 168;
        end;
    elseif p182 == "tablet" then
        if v193 - 138 < 198 then
            v212 = 50;
            v205 = 4;
            v210 = 96;
            local v215 = math_clamp_ret * v212 + math.max(0, math_clamp_ret - 1) * v205 + 6 + v210;
            local math_max_ret = math.max(v194 + 8, v195 - 8 - v215);
            local math_max_ret2 = math.max(8, p180 - v215 - 8);
            v207 = math.clamp(math_max_ret, 8, math_max_ret2);
            v208 = p181 - 52;
            v209 = 4;
            v204 = 44;
            v196 = true;
            v211 = true;
            v206 = 44;
            v197 = true;
        else
            v210 = p183 and 92 or 138;
            v204 = 44;
            v205 = 4;
            v206 = 44;
            local v216 = math_clamp_ret * v204 + math.max(0, math_clamp_ret - 1) * v205 + 5 + v206;
            v207 = p180 - (v210 + 12);
            local math_max_ret = math.max(138, p181 - v216 - 10);
            v208 = math.clamp(v193 - v216 - 10, 138, math_max_ret);
            v212 = v210;
            v209 = 4;
            v199 = not p183;
            v211 = true;
        end;
    elseif p182 == "phonePortrait" and p181 >= 480 then
        v210 = p183 and 92 or 124;
        v204 = 44;
        v205 = 4;
        v206 = 44;
        local v217 = math_clamp_ret * v204 + math.max(0, math_clamp_ret - 1) * v205 + 5 + v206;
        v207 = p180 - (v210 + 8);
        local math_max_ret = math.max(168, p181 - v217 - 10);
        v208 = math.clamp(v193 - v217 - 12, 168, math_max_ret);
        v212 = v210;
        v209 = 4;
        v199 = not p183;
        v211 = true;
    else
        local v218 = v195 - v194;

        if v218 >= 274 then
            v212 = 50;
            v205 = 4;
            v210 = 96;
            local v219 = math_clamp_ret * v212 + math.max(0, math_clamp_ret - 1) * v205 + 6 + v210;
            local math_max_ret = math.max(v194 + 8, v195 - 8 - v219);
            local math_max_ret2 = math.max(8, p180 - v219 - 8);
            v207 = math.clamp(math_max_ret, 8, math_max_ret2);
            v208 = p181 - 52;
            v209 = 4;
            v204 = 44;
            v199 = false;
            v196 = true;
            v211 = true;
            v206 = 44;
            v197 = true;
        elseif v218 >= 166 then
            v212 = 50;
            v204 = 44;
            v205 = 4;
            v210 = 100;
            v206 = 44;
            local v220 = math_clamp_ret * v212 + math.max(0, math_clamp_ret - 1) * v205;
            local math_max_ret = math.max(v220, v210);
            local math_max_ret2 = math.max(v194 + 8, v195 - 8 - math_max_ret);
            local math_max_ret3 = math.max(8, p180 - math_max_ret - 8);
            v207 = math.clamp(math_max_ret2, 8, math_max_ret3);
            v208 = p181 - (v204 + v206 + 12);
            v198 = true;
            v209 = 4;
            v199 = false;
            v196 = true;
            v211 = true;
        else
            v196 = false;
            v212 = 92;
            v204 = 44;
            v205 = 4;
            v210 = 92;
            v206 = 44;
            v209 = 4;
            v199 = false;
            v211 = true;
            local v221;

            if typeof(p184) == "number" then
                v221 = math.round(p184);
            else
                v221 = p180 - 64;
            end;

            v207 = math.max(8, v221 - v212 - 8);
            v208 = 10;
        end;
    end;

    local v222 = v196 or not v199;
    p176.horizontal = v196;
    p176.compactCard = v222;
    p176.miniDock = v203;
    p176.activeIndent = v196 and 0 or -6;
    p176.activeLift = v196 and -3 or 0;
    local v223;

    if v196 then
        v223 = math_clamp_ret * v212 + math.max(0, math_clamp_ret - 1) * v205;
    else
        v223 = v212;
    end;

    local v224;

    if v196 then
        v224 = v204;
    else
        v224 = math_clamp_ret * v204 + math.max(0, math_clamp_ret - 1) * v205;
    end;

    local v225;

    if v197 then
        v225 = v223 + 6 + v210;
    elseif v198 then
        v225 = math.max(v223, v210);
    else
        v225 = v212;
    end;

    local v226;

    if v197 then
        v226 = math.max(v224, v206);
    elseif v198 then
        v226 = v206 + 4 + v224;
    else
        v226 = v224 + (not v211 and 0 or v206 + 5) + (v202 and 15 or 0);
    end;

    p176.root.Position = UDim2.fromOffset(v207, v208);
    p176.root.Size = UDim2.fromOffset(v225, v226);
    local v227 = not v198 and 0 or v206 + 4;

    for i = 1, 3 do
        local v228 = p176.slots[i];
        v228.card.Size = UDim2.fromOffset(v212, v204);

        if v196 then
            v228.baseX = (i - 1) * (v212 + v205);
            v228.baseY = v227;
        else
            v228.baseX = 0;
            v228.baseY = (i - 1) * (v204 + v205);
        end;

        v228.card.Position = UDim2.fromOffset(v228.baseX, v228.baseY);
        v228.nameLbl.Visible = v199;
        v228.keyChip.Visible = v200;
        local v229;

        if v222 then
            v228.portrait.Position = UDim2.fromOffset(math.floor((v212 - 28) / 2), 3);
            v228.portrait.Size = UDim2.fromOffset(28, 28);
            v228.elemIcon.Position = UDim2.fromOffset(4, 3);
            v228.elemIcon.Size = UDim2.fromOffset(14, 14);

            if v200 then
                v228.keyChip.AnchorPoint = Vector2.new(1, 0);
                v228.keyChip.Position = UDim2.new(1, -3, 0, 3);
                v228.keyChip.Size = UDim2.fromOffset(14, 13);
            end;

            v228.onBadge.AnchorPoint = Vector2.new(0, 1);
            v228.onBadge.Position = UDim2.new(0, 4, 1, -8);
            v228.onBadge.Size = UDim2.fromOffset(18, 10);
            v228.onLbl.TextSize = 7;
            v228.burstPill.AnchorPoint = Vector2.new(1, 0);
            v228.burstPill.Position = UDim2.new(1, v200 and -19 or -3, 0, 3);
            v228.burstPill.Size = UDim2.fromOffset(v200 and 18 or 28, 12);
            v228.burstLbl.Text = v200 and "T!" or "BURST";
            v228.reactBadge.AnchorPoint = Vector2.new(0.5, 0);
            v228.reactBadge.Position = UDim2.new(0.5, 0, 0, 18);
            v228.reactBadge.Size = UDim2.new(1, -6, 0, 13);
            v228.reactLbl.TextSize = 8;
            v228.energyTrack.Position = UDim2.fromOffset(4, v204 - 6);
            v228.energyTrack.Size = UDim2.new(1, -8, 0, 4);
            v229 = i;
        else
            local v230 = p182 == "desktop";
            local v231 = v230 and 34 or 32;
            local v232 = v231 + 7 + 6;
            v228.portrait.Position = UDim2.fromOffset(7, (math.floor((v204 - v231) / 2)));
            v228.portrait.Size = UDim2.fromOffset(v231, v231);
            v228.elemIcon.Position = UDim2.fromOffset(v231 + 7 - 13, v204 - 17);
            v228.elemIcon.Size = UDim2.fromOffset(15, 15);
            v228.nameLbl.Position = UDim2.fromOffset(v232, 3);
            v228.nameLbl.Size = UDim2.new(1, -(v232 + (v200 and 24 or 6)), 0, 14);
            v228.nameLbl.TextSize = v230 and 11 or 10;

            if v200 then
                v228.keyChip.AnchorPoint = Vector2.new(1, 0);
                v228.keyChip.Position = UDim2.new(1, -5, 0, 3);
                v228.keyChip.Size = UDim2.fromOffset(15, 14);
            end;

            v228.onBadge.AnchorPoint = Vector2.new(0, 0);
            v228.onBadge.Position = UDim2.fromOffset(v232, 18);
            v228.onBadge.Size = UDim2.fromOffset(24, 12);
            v228.onLbl.TextSize = 8;
            v228.burstPill.AnchorPoint = Vector2.new(0, 0);
            v228.burstPill.Position = UDim2.fromOffset(v232, 18);
            v228.burstPill.Size = UDim2.fromOffset(v230 and 46 or 36, 12);
            v228.burstLbl.Text = v230 and "T! BURST" or "BURST";
            v228.reactBadge.AnchorPoint = Vector2.new(1, 0);
            v228.reactBadge.Position = UDim2.new(1, -5, 0, 18);
            v228.reactBadge.Size = UDim2.fromOffset(v230 and 50 or 44, 12);
            v228.reactLbl.TextSize = 8;
            v228.energyTrack.Position = UDim2.fromOffset(v232, v204 - 8);
            v228.energyTrack.Size = UDim2.new(1, -(v232 + 6), 0, 4);
            v229 = i;
        end;
    end;

    p176.dock.Visible = v211;

    if v211 then
        local v233;

        if v197 then
            v233 = v223 + 6;
        else
            v233 = not v198 and 0 or math.floor((v225 - v210) / 2);
        end;

        p176.dock.Position = UDim2.fromOffset(v233, v197 and 0 or (v198 and 0 or v224 + 5));
        p176.dock.Size = UDim2.fromOffset(v210, v206);
        local math_floor_ret2 = math.floor((v210 - v209) / 2);
        p176.skillBar.Position = UDim2.fromOffset(0, 0);
        p176.skillBar.Size = UDim2.fromOffset(math_floor_ret2, v206);
        p176.burstBar.Position = UDim2.fromOffset(math_floor_ret2 + v209, 0);
        p176.burstBar.Size = UDim2.fromOffset(v210 - math_floor_ret2 - v209, v206);
        p176.skillKeyChip.Visible = v201;
        p176.burstKeyChip.Visible = v201;
        p176.skillAutoLbl.TextXAlignment = Enum.TextXAlignment.Right;
        p176.skillAutoLbl.AnchorPoint = Vector2.new(1, 0);
        p176.skillAutoLbl.Position = UDim2.new(1, -4, 0, 3);

        if v203 then
            p176.skillElemIcon.Visible = false;
            p176.burstElemIcon.Visible = false;
            p176.skillNameLbl.Visible = false;
            p176.burstNameLbl.Visible = false;
            p176.skillKeyChip.Position = UDim2.fromOffset(3, 3);
            p176.burstKeyChip.Position = UDim2.fromOffset(3, 3);
            p176.skillCdLbl.Position = UDim2.new(1, -3, 0, 13);
            p176.skillCdLbl.Size = UDim2.new(1, -6, 0, 10);
            p176.skillCdLbl.TextSize = 8;
            p176.burstValLbl.Position = UDim2.new(1, -3, 0, 13);
            p176.burstValLbl.Size = UDim2.new(1, -6, 0, 10);
            p176.burstValLbl.TextSize = 8;
        elseif v201 then
            p176.skillElemIcon.Visible = true;
            p176.burstElemIcon.Visible = true;
            p176.skillNameLbl.Visible = true;
            p176.burstNameLbl.Visible = true;
            p176.skillKeyChip.Position = UDim2.fromOffset(4, 3);
            p176.burstKeyChip.Position = UDim2.fromOffset(4, 3);
            p176.skillElemIcon.Position = UDim2.fromOffset(21, 3);
            p176.burstElemIcon.Position = UDim2.fromOffset(21, 3);
            p176.skillNameLbl.Position = UDim2.fromOffset(4, 16);
            p176.skillNameLbl.Size = UDim2.new(1, -34, 0, 12);
            p176.skillNameLbl.TextSize = 9;
            p176.skillCdLbl.Position = UDim2.new(1, -4, 0, 16);
            p176.skillCdLbl.Size = UDim2.fromOffset(30, 12);
            p176.skillCdLbl.TextSize = 9;
            p176.burstNameLbl.Position = UDim2.fromOffset(4, 16);
            p176.burstNameLbl.Size = UDim2.new(1, -36, 0, 12);
            p176.burstNameLbl.TextSize = 9;
            p176.burstValLbl.Position = UDim2.new(1, -4, 0, 16);
            p176.burstValLbl.Size = UDim2.fromOffset(34, 12);
            p176.burstValLbl.TextSize = 9;
        else
            p176.skillAutoLbl.TextXAlignment = Enum.TextXAlignment.Left;
            p176.skillAutoLbl.AnchorPoint = Vector2.new(0, 0);
            p176.skillAutoLbl.Position = UDim2.fromOffset(4, 23);
            p176.skillElemIcon.Visible = true;
            p176.burstElemIcon.Visible = true;
            p176.skillNameLbl.Visible = true;
            p176.burstNameLbl.Visible = true;
            p176.skillElemIcon.Position = UDim2.fromOffset(4, 4);
            p176.burstElemIcon.Position = UDim2.fromOffset(4, 4);
            p176.skillNameLbl.Position = UDim2.fromOffset(20, 4);
            p176.skillNameLbl.Size = UDim2.new(1, -23, 0, 13);
            p176.skillNameLbl.TextSize = 9;
            p176.skillCdLbl.Position = UDim2.new(1, -4, 0, 21);
            p176.skillCdLbl.Size = UDim2.new(1, -8, 0, 13);
            p176.skillCdLbl.TextSize = 10;
            p176.burstNameLbl.Position = UDim2.fromOffset(20, 4);
            p176.burstNameLbl.Size = UDim2.new(1, -23, 0, 13);
            p176.burstNameLbl.TextSize = 9;
            p176.burstValLbl.Position = UDim2.new(1, -4, 0, 21);
            p176.burstValLbl.Size = UDim2.new(1, -8, 0, 13);
            p176.burstValLbl.TextSize = 10;
        end;
    end;

    p176.hintLbl.Visible = v202;

    if v202 then
        p176.hintLbl.Position = UDim2.fromOffset(0, v224 + 5 + v206 + 3);
        p176.hintLbl.Size = UDim2.fromOffset(v212, 12);
    end;
end;

local function paintPetParty(p234: table, p235: table, p236: table?, p237: number, p238: number) -- Line: 1681
    -- upvalues: DungeonConfig (copy), GuiService (copy), applyPetPortrait (copy), ElementalReactions (copy), Color3_fromRGB_ret19 (copy), PetUiKit (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret18 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret13 (copy)
    local v239;

    if p236 and typeof(p236.petTeam) == "table" then
        v239 = p236.petTeam;
    else
        v239 = nil;
    end;

    local v240 = not v239 and 0 or math.min(3, #v239);
    local v241;

    if p236 == nil or p236.phase ~= "fight" then
        v241 = false;
    else
        v241 = v240 > 0;
    end;

    if p235.petPartyVisible ~= v241 or p235.petTeamCount ~= v240 then
        p235.petPartyVisible = v241;
        p235.petTeamCount = v240;
        p234.root.Visible = v241;
        p235.layoutKey = "";
    end;

    if not (v241 and (v239 and p236)) then
        p235.petTeam = nil;

        return;
    end;

    p235.petTeam = v239;
    local v242 = tonumber(p236.activePetSlot) or 1;
    local math_clamp_ret = math.clamp(v242, 1, v240);
    p235.activePetSlot = math_clamp_ret;
    p235.swapReadyAt = tonumber(p236.swapReadyAt) or 0;
    local v243 = tonumber(p236.swapCooldown) or (DungeonConfig.PET_SWAP_COOLDOWN or 0.85);
    p235.swapCooldown = math.max(0.1, v243);
    local swapReadyAt = p235.swapReadyAt;
    local v244;

    if typeof(swapReadyAt) == "number" and swapReadyAt > 0 then
        if swapReadyAt > 100000000 then
            v244 = math.max(0, swapReadyAt - p238);
        else
            v244 = math.max(0, swapReadyAt - p237);
        end;
    else
        v244 = 0;
    end;

    local math_clamp_ret2 = math.clamp(v244 / p235.swapCooldown, 0, 1);
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v245 = ReducedMotionEnabled and true or math.sin(p237 * 8) >= 0;
    local v246 = ReducedMotionEnabled and 0.08 or (math.sin(p237 * 9) * 0.5 + 0.5) * 0.34 + 0.06;
    local petReactions = p235.petReactions;

    for i = 1, 3 do
        local v247 = p234.slots[i];
        local v248;

        if i <= v240 then
            v248 = v239[i];
        else
            v248 = nil;
        end;

        local v249;

        if typeof(v248) == "table" then
            v247.card.Visible = true;
            local v250 = i == math_clamp_ret;
            local v251 = tonumber(v248.id) or 0;

            if v247.lastPetId ~= v251 then
                v247.lastPetId = v251;
                applyPetPortrait(v247.portrait, v251);
            end;

            local v252 = v248.element or v248.el;

            if typeof(v252) ~= "string" or v252 == "" then
                if typeof(v252) == "number" and v252 > 0 then
                    v252 = ElementalReactions.FromId(v252);
                else
                    v252 = nil;
                end;
            end;

            local v253 = v252 or "Fire";
            local v254 = ElementalReactions.INFO[v253];
            local v255;

            if v254 then
                v255 = v254.color;
            else
                v255 = Color3_fromRGB_ret19;
            end;

            if v247.lastEl ~= v253 then
                v247.lastEl = v253;
                local elemIcon = v247.elemIcon;
                local string_lower_ret = string.lower(v253);

                if typeof(string_lower_ret) == "string" and string_lower_ret ~= "" then
                    elemIcon.Visible = PetUiKit.ApplyIcon(elemIcon, string_lower_ret);
                else
                    elemIcon.Visible = false;
                end;
            end;

            local v256 = tostring(v248.name or "Pet");

            if v247.lastName ~= v256 then
                v247.lastName = v256;
                v247.nameLbl.Text = v256;
            end;

            local v257;

            if v250 then
                v257 = Color3_new_ret;
            else
                v257 = Color3_fromRGB_ret2;
            end;

            v247.nameLbl.TextColor3 = v257;
            local combustionUntil = v248.combustionUntil;
            local v258;

            if typeof(combustionUntil) == "number" and combustionUntil > 0 then
                if combustionUntil > 100000000 then
                    v258 = math.max(0, combustionUntil - p238);
                else
                    v258 = math.max(0, combustionUntil - p237);
                end;
            else
                v258 = 0;
            end;

            local v259 = v258 > 0.05;
            local Color3_fromRGB_ret38 = Color3.fromRGB(54, 224, 174);

            if not v259 then
                Color3_fromRGB_ret38 = v255;
            end;

            v247.card.Position = UDim2.fromOffset((v247.baseX or 0) + (v250 and (p234.activeIndent or 0) or 0), (v247.baseY or 0) + (v250 and (p234.activeLift or 0) or 0));
            v247.activeBar.Visible = v250;
            v247.activeBar.BackgroundColor3 = Color3_fromRGB_ret38;
            local card = v247.card;
            local v260;

            if v250 then
                v260 = Color3_fromRGB_ret7:Lerp(Color3_fromRGB_ret38, v259 and 0.32 or 0.24);
            else
                v260 = Color3_fromRGB_ret7;
            end;

            card.BackgroundColor3 = v260;
            v247.card.BackgroundTransparency = v250 and 0.16 or 0.42;
            local v261;

            if v250 then
                v261 = Color3_fromRGB_ret17;
            else
                v261 = Color3_fromRGB_ret;
            end;

            v247.keyLbl.TextColor3 = v261;
            local v262 = tonumber(v248.energy) or 0;
            local math_clamp_ret3 = math.clamp(v262, 0, 100);
            local v263 = math_clamp_ret3 >= 100;
            local energyFill = v247.energyFill;
            local UDim2_fromScale = UDim2.fromScale;
            local v264;

            if v259 then
                v264 = math.clamp(v258 / 14, 0, 1);
            else
                v264 = math_clamp_ret3 / 100;
            end;

            energyFill.Size = UDim2_fromScale(v264, 1);

            if v263 and not v259 then
                local v265;

                if v245 then
                    v265 = Color3_fromRGB_ret17;
                else
                    v265 = Color3_fromRGB_ret18;
                end;

                v247.energyFill.BackgroundColor3 = v265;
                v247.burstPill.Visible = true;
                v247.burstPill.BackgroundColor3 = v265;
                v247.onBadge.Visible = false;
            else
                v247.energyFill.BackgroundColor3 = Color3_fromRGB_ret38;
                v247.burstPill.Visible = false;
                v247.onBadge.Visible = v250 or v259;

                if v250 or v259 then
                    v247.onBadge.BackgroundColor3 = Color3_fromRGB_ret38;
                    v247.onLbl.Text = v259 and "COMB" or "ON";
                    local v266;

                    if 0.299 * Color3_fromRGB_ret38.R + 0.587 * Color3_fromRGB_ret38.G + 0.114 * Color3_fromRGB_ret38.B >= 0.45 then
                        v266 = Color3_fromRGB_ret15;
                    else
                        v266 = Color3_new_ret;
                    end;

                    v247.onLbl.TextColor3 = v266;
                end;
            end;

            if v250 or math_clamp_ret2 <= 0.01 then
                v247.swapSweep.Visible = false;
            else
                v247.swapSweep.Visible = true;
                v247.swapSweep.Size = UDim2.new(1, -2, math_clamp_ret2, 0);
            end;

            local v267;

            if petReactions then
                v267 = petReactions[i];
            else
                v267 = nil;
            end;

            if typeof(v267) == "table" and (typeof(v267.shortTag) == "string" and v267.shortTag ~= "") then
                local v268;

                if typeof(v267.color) == "Color3" then
                    v268 = v267.color;
                else
                    v268 = Color3_fromRGB_ret17;
                end;

                v247.reactBadge.Visible = true;
                v247.reactBadge.BackgroundColor3 = v268;
                v247.reactLbl.Text = v267.shortTag;
                local v269;

                if 0.299 * v268.R + 0.587 * v268.G + 0.114 * v268.B >= 0.45 then
                    v269 = Color3_fromRGB_ret15;
                else
                    v269 = Color3_new_ret;
                end;

                v247.reactLbl.TextColor3 = v269;
                v249 = i;

                for _, v in ipairs(v247.borders) do
                    v.BackgroundColor3 = v268;

                    if v246 ~= nil then
                        v.BackgroundTransparency = v246;
                    end;
                end;
            else
                v247.reactBadge.Visible = false;

                if v250 then
                    if v263 then
                        v255 = Color3_fromRGB_ret17;
                    end;

                    v249 = i;

                    for _, v in ipairs(v247.borders) do
                        v.BackgroundColor3 = v255;
                        v.BackgroundTransparency = 0.08;
                    end;
                elseif v263 then
                    local v270 = Color3_fromRGB_ret17;
                    v249 = i;

                    for _, v in ipairs(v247.borders) do
                        v.BackgroundColor3 = v270;
                        v.BackgroundTransparency = 0.26;
                    end;
                else
                    local v271 = Color3_fromRGB_ret8;
                    v249 = i;

                    for _, v in ipairs(v247.borders) do
                        v.BackgroundColor3 = v271;
                        v.BackgroundTransparency = 0.54;
                    end;
                end;
            end;
        else
            v247.card.Visible = false;
            v249 = i;
        end;
    end;

    local v272 = v239[math_clamp_ret];

    if typeof(v272) == "table" then
        local v273 = v272.element or v272.el;

        if typeof(v273) ~= "string" or v273 == "" then
            if typeof(v273) == "number" and v273 > 0 then
                v273 = ElementalReactions.FromId(v273);
            else
                v273 = nil;
            end;
        end;

        local v274 = v273 or "Fire";
        local v275 = ElementalReactions.INFO[v274];
        local v276;

        if v275 then
            v276 = v275.color;
        else
            v276 = Color3_fromRGB_ret19;
        end;

        if p234.lastSkillEl ~= v274 then
            p234.lastSkillEl = v274;
            local skillElemIcon = p234.skillElemIcon;
            local string_lower_ret = string.lower(v274);

            if typeof(string_lower_ret) == "string" and string_lower_ret ~= "" then
                skillElemIcon.Visible = PetUiKit.ApplyIcon(skillElemIcon, string_lower_ret);
            else
                skillElemIcon.Visible = false;
            end;

            local burstElemIcon = p234.burstElemIcon;
            local string_lower_ret2 = string.lower(v274);

            if typeof(string_lower_ret2) == "string" and string_lower_ret2 ~= "" then
                burstElemIcon.Visible = PetUiKit.ApplyIcon(burstElemIcon, string_lower_ret2);
            else
                burstElemIcon.Visible = false;
            end;
        end;

        local combustionUntil = v272.combustionUntil;
        local v277;

        if typeof(combustionUntil) == "number" and combustionUntil > 0 then
            if combustionUntil > 100000000 then
                v277 = math.max(0, combustionUntil - p238);
            else
                v277 = math.max(0, combustionUntil - p237);
            end;
        else
            v277 = 0;
        end;

        local v278 = v277 > 0.05;
        local Color3_fromRGB_ret38 = Color3.fromRGB(54, 224, 174);
        local v279;

        if v278 then
            v279 = "OVERLOAD";
        else
            local role = v272.role;
            v279 = role == "Mender" and "HEAL" or (role == "Bulwark" and "SHIELD" or (role == "Beacon" and "SURGE" or "SKILL"));
        end;

        if p234.lastSkillName ~= v279 then
            p234.lastSkillName = v279;
            p234.skillNameLbl.Text = v279;
        end;

        local v280 = tonumber(v272.skillCooldown or v272.skillCd) or (DungeonConfig.PET_SKILL_COOLDOWN or 4.5);
        local math_max_ret = math.max(0.1, v280);
        local skillReadyAt = v272.skillReadyAt;
        local v281;

        if typeof(skillReadyAt) == "number" and skillReadyAt > 0 then
            if skillReadyAt > 100000000 then
                v281 = math.max(0, skillReadyAt - p238);
            else
                v281 = math.max(0, skillReadyAt - p237);
            end;
        else
            v281 = 0;
        end;

        local math_clamp_ret3 = math.clamp(1 - v281 / math_max_ret, 0, 1);
        p234.skillBarFill.Size = UDim2.fromScale(math_clamp_ret3, 1);

        if v281 > 0.05 then
            p234.skillCdLbl.Text = string.format("%.1fs", v281);
            p234.skillCdLbl.TextColor3 = Color3_fromRGB_ret;
            p234.skillBarFill.BackgroundColor3 = Color3_fromRGB_ret13;
            p234.skillBar.BackgroundColor3 = Color3_fromRGB_ret7;
            local v282 = Color3_fromRGB_ret8;

            for _, v in ipairs(p234.skillBorders) do
                v.BackgroundColor3 = v282;
                v.BackgroundTransparency = 0.5;
            end;
        else
            local v283;

            if v278 then
                v283 = Color3_fromRGB_ret38;
            else
                v283 = v276;
            end;

            p234.skillCdLbl.Text = "RDY";
            p234.skillCdLbl.TextColor3 = v283;
            p234.skillBarFill.BackgroundColor3 = v283;
            p234.skillBar.BackgroundColor3 = Color3_fromRGB_ret7:Lerp(v283, 0.16);

            for _, v in ipairs(p234.skillBorders) do
                v.BackgroundColor3 = v283;
                v.BackgroundTransparency = 0.18;
            end;
        end;

        local v284 = tonumber(v272.energy) or 0;
        local math_clamp_ret4 = math.clamp(v284, 0, 100);
        local math_max_ret2 = math.max(0.1, DungeonConfig.PET_BURST_COOLDOWN or 8);
        local burstReadyAt = v272.burstReadyAt;
        local v285;

        if typeof(burstReadyAt) == "number" and burstReadyAt > 0 then
            if burstReadyAt > 100000000 then
                v285 = math.max(0, burstReadyAt - p238);
            else
                v285 = math.max(0, burstReadyAt - p237);
            end;
        else
            v285 = 0;
        end;

        if v278 then
            local math_max_ret3 = math.max(1, DungeonConfig.PET_COMBUSTION_DURATION or 14);
            p234.burstBarFill.Size = UDim2.fromScale(math.clamp(v277 / math_max_ret3, 0, 1), 1);
            p234.burstBarFill.BackgroundColor3 = Color3_fromRGB_ret38;
            p234.burstValLbl.Text = string.format("COMB %ds", (math.ceil(v277)));
            p234.burstValLbl.TextColor3 = Color3_fromRGB_ret38;
            p234.burstBar.BackgroundColor3 = Color3_fromRGB_ret7:Lerp(Color3_fromRGB_ret38, 0.22);

            for _, v in ipairs(p234.burstBorders) do
                v.BackgroundColor3 = Color3_fromRGB_ret38;
                v.BackgroundTransparency = 0.12;
            end;

            return;
        end;

        if v285 > 0.05 then
            p234.burstBarFill.Size = UDim2.fromScale(math.clamp(1 - v285 / math_max_ret2, 0, 1), 1);
            p234.burstBarFill.BackgroundColor3 = Color3_fromRGB_ret13;
            p234.burstValLbl.Text = string.format("%.1fs", v285);
            p234.burstValLbl.TextColor3 = Color3_fromRGB_ret;
            p234.burstBar.BackgroundColor3 = Color3_fromRGB_ret7;
            local v286 = Color3_fromRGB_ret8;

            for _, v in ipairs(p234.burstBorders) do
                v.BackgroundColor3 = v286;
                v.BackgroundTransparency = 0.5;
            end;

            return;
        end;

        if math_clamp_ret4 >= 100 then
            local v287;

            if v245 then
                v287 = Color3_fromRGB_ret17;
            else
                v287 = Color3_fromRGB_ret18;
            end;

            p234.burstBarFill.Size = UDim2.fromScale(1, 1);
            p234.burstBarFill.BackgroundColor3 = v287;
            p234.burstValLbl.Text = "READY!";
            p234.burstValLbl.TextColor3 = v287;
            p234.burstBar.BackgroundColor3 = Color3_fromRGB_ret7:Lerp(Color3_fromRGB_ret17, 0.22);

            for _, v in ipairs(p234.burstBorders) do
                v.BackgroundColor3 = v287;
                v.BackgroundTransparency = 0.08;
            end;

            return;
        end;

        p234.burstBarFill.Size = UDim2.fromScale(math_clamp_ret4 / 100, 1);
        p234.burstBarFill.BackgroundColor3 = v276;
        p234.burstValLbl.Text = string.format("%d%%", (math.floor(math_clamp_ret4)));
        p234.burstValLbl.TextColor3 = Color3_fromRGB_ret2;
        p234.burstBar.BackgroundColor3 = Color3_fromRGB_ret7;
        local v288 = Color3_fromRGB_ret8;

        for _, v in ipairs(p234.burstBorders) do
            v.BackgroundColor3 = v288;
            v.BackgroundTransparency = 0.44;
        end;
    end;
end;

local function buildPopover(p289: userdata, u290: function) -- Line: 1884
    -- upvalues: Color3_fromRGB_ret3 (copy), GameConsole (copy), makeLabel (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret10 (copy), Color3_new_ret (copy), FONT (copy), GameAudio (copy), Color3_fromRGB_ret5 (copy), FONT_SEMI (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret14 (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "PopoverCatcher";
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 11;
    TextButton.Visible = false;
    TextButton.Parent = p289;
    TextButton.Activated:Connect(u290);
    local v291 = GameConsole.Box("ImageLabel", p289, "CurioStatsPopover", Color3_fromRGB_ret3, 0.04);
    v291:SetAttribute("WinterCap", false);
    v291.ZIndex = 12;
    local ChatFill = v291:FindFirstChild("ChatFill");
    ChatFill.Name = "Fill";
    ChatFill.ZIndex = 12;
    v291.Position = UDim2.fromOffset(12, 102);
    v291.Size = UDim2.fromOffset(276, 270);
    v291.Visible = false;
    local Frame = Instance.new("Frame");
    Frame.Name = "Content";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 13;
    Frame.Parent = v291;
    Frame.Position = ChatFill.Position;
    Frame.Size = ChatFill.Size;
    local v292 = makeLabel(Frame, "Title", "BUILD & CURIOS", 13, Color3_fromRGB_ret17, 14, true, true);
    v292.Position = UDim2.fromOffset(6, 2);
    v292.Size = UDim2.new(1, -54, 0, 22);
    local u293, v294 = GameConsole.PixelButton(Frame, "Close", Color3_fromRGB_ret10);
    u293.Selectable = true;
    u293.ZIndex = 14;
    v294.ZIndex = 15;
    v294.Text = "X";
    v294.FontFace = FONT;
    u293.Activated:Connect(function() -- Line: 478
        -- upvalues: u293 (copy), GameAudio (ref), u290 (copy)
        if not u293.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u290();
    end);
    u293.AnchorPoint = Vector2.new(1, 0);
    u293.Position = UDim2.new(1, -2, 0, -2);
    u293.Size = UDim2.fromOffset(44, 44);
    v294.TextSize = 14;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "StatsWell";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 13;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame2.Position = UDim2.fromOffset(4, 28);
    Frame2.Size = UDim2.new(1, -52, 0, 56);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "L1";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI;
    TextLabel.Text = "ATK 20 · DEF 12 · CRIT 5%";
    TextLabel.TextSize = 11;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = 14;
    TextLabel.Parent = Frame2;
    TextLabel.Position = UDim2.fromOffset(6, 2);
    TextLabel.Size = UDim2.new(1, -12, 0, 17);
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "L2";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_SEMI;
    TextLabel2.Text = "CDMG 150% · BRK +0% · Shield 0";
    TextLabel2.TextSize = 11;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.ZIndex = 14;
    TextLabel2.Parent = Frame2;
    TextLabel2.Position = UDim2.fromOffset(6, 19);
    TextLabel2.Size = UDim2.new(1, -12, 0, 17);
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "L3";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_SEMI;
    TextLabel3.Text = "PEN +0% · REACT +0% · PET +0% · Tree Lv.0";
    TextLabel3.TextSize = 10;
    TextLabel3.TextColor3 = Color3_fromRGB_ret17;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.ZIndex = 14;
    TextLabel3.Parent = Frame2;
    TextLabel3.Position = UDim2.fromOffset(6, 36);
    TextLabel3.Size = UDim2.new(1, -12, 0, 17);
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "ResLine";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT_SEMI;
    TextLabel4.Text = "Blade · Solo (Leash a Battle Pet)";
    TextLabel4.TextSize = 11;
    TextLabel4.TextColor3 = Color3_fromRGB_ret2;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.ZIndex = 14;
    TextLabel4.Parent = Frame;
    TextLabel4.Position = UDim2.fromOffset(6, 88);
    TextLabel4.Size = UDim2.new(1, -12, 0, 16);
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "LeylineWell";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 13;
    Frame3.Parent = Frame;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame3.Position = UDim2.fromOffset(4, 106);
    Frame3.Size = UDim2.new(1, -8, 0, 22);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Bar";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 14;
    Frame4.Parent = Frame3;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = Color3_fromRGB_ret14;
    Frame4.Size = UDim2.new(0, 3, 1, 0);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(13, 13);
    ImageLabel.ZIndex = 14;
    ImageLabel.Parent = Frame3;
    ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel.Position = UDim2.new(0, 6, 0.5, 0);
    ImageLabel.Visible = false;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Txt";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT_SEMI;
    TextLabel5.Text = "Leyline: None (Lobby)";
    TextLabel5.TextSize = 10;
    TextLabel5.TextColor3 = Color3_fromRGB_ret;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.ZIndex = 14;
    TextLabel5.Parent = Frame3;
    TextLabel5.Position = UDim2.fromOffset(22, 0);
    TextLabel5.Size = UDim2.new(1, -26, 1, 0);
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "CurioList";
    ScrollingFrame.BackgroundColor3 = Color3_fromRGB_ret5;
    ScrollingFrame.BackgroundTransparency = 0;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Position = UDim2.fromOffset(4, 132);
    ScrollingFrame.Size = UDim2.new(1, -8, 1, -136);
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollBarThickness = 4;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret;
    ScrollingFrame.ClipsDescendants = true;
    ScrollingFrame.ZIndex = 13;
    ScrollingFrame.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0, 4);
    UIPadding.PaddingBottom = UDim.new(0, 4);
    UIPadding.PaddingLeft = UDim.new(0, 4);
    UIPadding.PaddingRight = UDim.new(0, 4);
    UIPadding.Parent = ScrollingFrame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.Padding = UDim.new(0, 4);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = ScrollingFrame;

    return {
        open = false,
        lastSig = "",
        catcher = TextButton,
        card = v291,
        fill = ChatFill,
        content = Frame,
        statsLine1 = TextLabel,
        statsLine2 = TextLabel2,
        statsLine3 = TextLabel3,
        resLine = TextLabel4,
        leyBox = Frame3,
        leyBar = Frame4,
        leyIcon = ImageLabel,
        leyLbl = TextLabel5,
        listScroll = ScrollingFrame
    };
end;

function u1.Create(u295: table) -- Line: 1995
    -- upvalues: hudStrip (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), makeLabel (copy), Color3_fromRGB_ret31 (copy), Color3_fromRGB_ret17 (copy), DungeonPanel (copy), Color3_fromRGB_ret37 (copy), Color3_fromRGB_ret3 (copy), GameConsole (copy), DungeonUiScale (copy), Color3_fromRGB_ret19 (copy), Color3_fromRGB_ret2 (copy), buildLeftHud (copy), buildActionCluster (copy), buildMidHud (copy), buildBossHud (copy), buildPopover (copy), buildPetPartyWidget (copy), DungeonConfig (copy), weaponLabelFor (copy), Color3_fromRGB_ret (copy), ElementalReactions (copy), Color3_fromRGB_ret14 (copy), PetUiKit (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret4 (copy), FONT (copy), Color3_new_ret (copy), FONT_SEMI (copy), DelveDomainView (copy), resolveCurio (copy), u4 (copy), u5 (copy), Color3_fromRGB_ret5 (copy), drawCurioIcon (copy), Color3_fromRGB_ret15 (copy), GuiService (copy), UserInputService (copy), layoutPetParty (copy), u1 (copy), compactHp (copy), Color3_fromRGB_ret29 (copy), Color3_fromRGB_ret30 (copy), Color3_fromRGB_ret28 (copy), DialogMotion (copy), Color3_fromRGB_ret33 (copy), GameAudio (copy), Color3_fromRGB_ret11 (copy), InventoryChrome (copy), Color3_fromRGB_ret22 (copy), Color3_fromRGB_ret23 (copy), Color3_fromRGB_ret24 (copy), comma (copy), Color3_fromRGB_ret18 (copy), paintPetParty (copy), Color3_fromRGB_ret26 (copy), Color3_fromRGB_ret25 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret32 (copy), ItemTint (copy)
    local playerGui = u295.playerGui;
    local player = u295.player;
    local remote = u295.remote;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "DungeonHud";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.DisplayOrder = 8;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = playerGui;
    local v296 = {
        {
            pos = UDim2.new(0, 0, 0, 0),
            size = UDim2.new(1, 0, 0, 22)
        },
        {
            pos = UDim2.new(0, 0, 1, -22),
            size = UDim2.new(1, 0, 0, 22)
        },
        {
            pos = UDim2.new(0, 0, 0, 0),
            size = UDim2.new(0, 22, 1, 0)
        },
        {
            pos = UDim2.new(1, -22, 0, 0),
            size = UDim2.new(0, 22, 1, 0)
        }
    };
    local u297 = {};

    for i, v in ipairs(v296) do
        local Color3_fromRGB_ret38 = Color3.fromRGB(220, 32, 42);
        local Frame = Instance.new("Frame");
        Frame.Name = "Vig" .. i;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 1;
        Frame.Parent = ScreenGui;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret38;
        local size = v.size;
        Frame.Position = v.pos;
        Frame.Size = size;
        Frame.BackgroundTransparency = 1;
        table.insert(u297, Frame);
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "PartyBars";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = ScreenGui;
    Frame.Position = UDim2.fromOffset(12, 102);
    Frame.Size = UDim2.fromOffset(176, 80);
    local u298, u299 = hudStrip(ScreenGui, "NoticeToast", Color3_fromRGB_ret7, 0.3, Color3_fromRGB_ret8, 0.45, 8);
    u298.AnchorPoint = Vector2.new(0.5, 0);
    u298.Position = UDim2.new(0.5, 0, 0, 90);
    u298.Size = UDim2.fromOffset(280, 22);
    u298.Visible = false;
    local u300 = makeLabel(u298, "Txt", "", 11, Color3_fromRGB_ret31, 9, false, true);
    u300.TextXAlignment = Enum.TextXAlignment.Center;
    u300.TextTruncate = Enum.TextTruncate.AtEnd;
    u300.Position = UDim2.fromOffset(8, 0);
    u300.Size = UDim2.new(1, -16, 1, 0);
    local u301, u302 = hudStrip(ScreenGui, "ClearBanner", Color3.fromRGB(12, 24, 38), 0.22, Color3_fromRGB_ret17, 0.25, 9);
    u301.AnchorPoint = Vector2.new(0.5, 0);
    u301.Position = UDim2.new(0.5, 0, 0, 120);
    u301.Size = UDim2.fromOffset(260, 38);
    u301.Visible = false;
    local u303 = DungeonPanel.DrawUiIcon(u301, "trophy", 18, 10);
    u303.AnchorPoint = Vector2.new(0, 0.5);
    u303.Position = UDim2.new(0, 10, 0.5, 0);
    local u304 = DungeonPanel.DrawUiIcon(u301, "trophy", 18, 10);
    u304.AnchorPoint = Vector2.new(1, 0.5);
    u304.Position = UDim2.new(1, -10, 0.5, 0);
    local u305 = makeLabel(u301, "Text", "Room 1 cleared!", 15, Color3_fromRGB_ret17, 10, true, true);
    u305.TextXAlignment = Enum.TextXAlignment.Center;
    u305.Size = UDim2.fromScale(1, 1);
    local ScreenGui2 = Instance.new("ScreenGui");
    ScreenGui2.Name = "DungeonCurioModal";
    ScreenGui2.ResetOnSpawn = false;
    ScreenGui2.IgnoreGuiInset = true;
    ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui2.DisplayOrder = 15;
    ScreenGui2.Enabled = false;
    ScreenGui2:SetAttribute("TransientModal", true);
    ScreenGui2.Parent = playerGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Shade";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 1;
    Frame2.Parent = ScreenGui2;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret37;
    Frame2.BackgroundTransparency = 0.48;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.Visible = false;
    local u306 = GameConsole.Box("ImageLabel", Frame2, "CurioBox", Color3_fromRGB_ret3, 0.04);
    u306:SetAttribute("WinterCap", false);
    u306.ZIndex = 2;
    local ChatFill = u306:FindFirstChild("ChatFill");
    ChatFill.Name = "Fill";
    ChatFill.ZIndex = 2;
    local u307 = ChatFill;
    u306.AnchorPoint = Vector2.new(0.5, 0.5);
    u306.Position = UDim2.fromScale(0.5, 0.5);
    u306.Size = UDim2.fromOffset(680, 380);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Content";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 3;
    Frame3.Parent = u306;
    Frame3.Position = u307.Position;
    Frame3.Size = u307.Size;
    local u308 = {
        tier = "desktop",
        focusMode = false,
        hudHidden = false,
        leftBaseX = 12,
        leftBaseY = 52,
        leftW = 206,
        leftH = 44,
        partyRowW = 176,
        partyRowH = 20,
        layoutKey = "",
        pipsSig = "",
        partySig = "",
        buildBtnSig = "",
        lastLeySig = "",
        leyToastUntil = 0,
        lastHp = 500,
        lagHp = 500,
        lagHoldUntil = 0,
        hurtFlashUntil = 0,
        hpShakeUntil = 0,
        lastClearedRoom = 0,
        clearUntil = 0,
        clearText = "",
        noticeUntil = 0,
        lastState = nil,
        bossTick = nil,
        curioOpen = false,
        curioClosing = false,
        curioSeq = 0,
        curioOfferSig = "",
        curioOffers = {},
        curioRerolls = 0,
        curioInFlight = false,
        curioSubLbl = nil,
        curioCardActions = {},
        curioRerollAction = nil,
        mainHud = nil,
        mainHudConn = nil,
        petTeam = nil,
        petTeamCount = 0,
        activePetSlot = 1,
        swapReadyAt = 0,
        swapCooldown = 0.85,
        petPartyVisible = false,
        petReactions = {},
        onPetSwap = nil,
        onPetSkill = nil,
        onPetBurst = nil,
        connections = {}
    };
    DungeonUiScale.Attach(ScreenGui, function() -- Line: 2137
        -- upvalues: u308 (copy)
        u308.layoutKey = nil;
    end);
    DungeonUiScale.Attach(ScreenGui2);
    local u309 = nil;
    local u310 = nil;

    local function isEffectiveFocus() -- Line: 2147
        -- upvalues: u308 (copy)
        if u308.focusMode then
            return true;
        end;

        local mainHud = u308.mainHud;

        if mainHud == nil or mainHud.Parent == nil then
            return u308.hudHidden;
        end;

        return mainHud:GetAttribute("HudHidden") == true;
    end;

    local function closePopover() -- Line: 2156
        -- upvalues: u309 (ref)
        if not u309.open then
            return;
        end;

        u309.open = false;
        u309.card.Visible = false;
        u309.catcher.Visible = false;
    end;

    local function togglePopover() -- Line: 2163
        -- upvalues: u308 (copy), u309 (ref)
        if u308.curioOpen then
            return;
        end;

        u309.open = not u309.open;
        u309.card.Visible = u309.open;
        u309.catcher.Visible = u309.open;
    end;

    local function syncFocusVisuals() -- Line: 2170
        -- upvalues: u308 (copy), u309 (ref), u310 (ref), Color3_fromRGB_ret19 (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret2 (ref)
        local v311;

        if u308.focusMode then
            v311 = true;
        else
            local mainHud = u308.mainHud;

            if mainHud == nil or mainHud.Parent == nil then
                v311 = u308.hudHidden;
            else
                v311 = mainHud:GetAttribute("HudHidden") == true;
            end;
        end;

        if v311 and u309.open then
            u309.open = false;
            u309.card.Visible = false;
            u309.catcher.Visible = false;
        end;

        u308.layoutKey = "";
        u310.focusBox.BackgroundTransparency = v311 and 0.62 or 0.36;
        local v312;

        if v311 then
            v312 = Color3_fromRGB_ret19;
        else
            v312 = Color3_fromRGB_ret8;
        end;

        local v313 = v311 and 0.25 or 0.5;

        for _, v in ipairs(u310.focusBorders) do
            v.BackgroundColor3 = v312;

            if v313 ~= nil then
                v.BackgroundTransparency = v313;
            end;
        end;

        local v314;

        if v311 then
            v314 = Color3_fromRGB_ret19;
        else
            v314 = Color3_fromRGB_ret2;
        end;

        for _, v in ipairs(u310.glyphParts) do
            v.BackgroundColor3 = v314;
        end;

        u310.focusCore.Visible = not v311;
    end;

    local function setFocusMode(p315: boolean) -- Line: 2185
        -- upvalues: u308 (copy), syncFocusVisuals (copy)
        if u308.focusMode == p315 then
            return;
        end;

        u308.focusMode = p315;
        syncFocusVisuals();
    end;

    local u316 = buildLeftHud(ScreenGui);
    u310 = buildActionCluster(ScreenGui, togglePopover, function() -- Line: 2191, Name: toggleFocus
        -- upvalues: u308 (copy), syncFocusVisuals (copy)
        local v317 = not u308.focusMode;

        if u308.focusMode == v317 then
            return;
        end;

        u308.focusMode = v317;
        syncFocusVisuals();
    end);
    local u318 = buildMidHud(ScreenGui, remote, function() -- Line: 2197
        -- upvalues: u308 (copy), remote (copy)
        if u308.pendingPick then
            u308.draftHidden = false;

            return;
        end;

        remote:FireServer("ready");
    end);
    local u319 = buildBossHud(ScreenGui);
    u309 = buildPopover(ScreenGui, closePopover);
    local u322 = buildPetPartyWidget(ScreenGui, function(p320: number) -- Line: 2206
        -- upvalues: u308 (copy)
        local petTeam = u308.petTeam;
        local v321;

        if typeof(petTeam) == "table" then
            v321 = petTeam[p320];
        else
            v321 = nil;
        end;

        if typeof(v321) ~= "table" then
            return;
        end;

        if p320 == (u308.activePetSlot or 1) then
            if (tonumber(v321.energy) or 0) >= 100 then
                if u308.onPetBurst then
                    u308.onPetBurst();
                end;
            elseif u308.onPetSkill then
                u308.onPetSkill();
            end;
        elseif u308.onPetSwap then
            u308.onPetSwap(p320);
        end;
    end, function() -- Line: 2223
        -- upvalues: u308 (copy)
        if u308.onPetSkill then
            u308.onPetSkill();
        end;
    end, function() -- Line: 2227
        -- upvalues: u308 (copy)
        if u308.onPetBurst then
            u308.onPetBurst();
        end;
    end);

    local function attachMainHud(u323: userdata?) -- Line: 2234
        -- upvalues: u308 (copy), syncFocusVisuals (copy)
        if u308.mainHudConn then
            u308.mainHudConn:Disconnect();
            u308.mainHudConn = nil;
        end;

        local v324;

        if u323 and u323:IsA("ScreenGui") then
            v324 = u323;
        else
            v324 = nil;
        end;

        u308.mainHud = v324;

        if u323 and u323:IsA("ScreenGui") then
            local function readHidden() -- Line: 2241
                -- upvalues: u323 (copy), u308 (ref), syncFocusVisuals (ref)
                local v325 = u323:GetAttribute("HudHidden") == true;

                if u308.hudHidden ~= v325 then
                    u308.hudHidden = v325;
                    syncFocusVisuals();
                end;
            end;

            local v326 = u323:GetAttribute("HudHidden") == true;

            if u308.hudHidden ~= v326 then
                u308.hudHidden = v326;
                syncFocusVisuals();
            end;

            u308.mainHudConn = u323:GetAttributeChangedSignal("HudHidden"):Connect(readHidden);
        end;
    end;

    attachMainHud(playerGui:FindFirstChild("FireflyTopia_HUD"));
    table.insert(u308.connections, playerGui.ChildAdded:Connect(function(p327) -- Line: 2253
        -- upvalues: attachMainHud (copy)
        if p327.Name == "FireflyTopia_HUD" then
            attachMainHud(p327);
        end;
    end));

    local function setCurioOpenFlag(p328: boolean) -- Line: 2259
        -- upvalues: u309 (ref), u308 (copy), Frame2 (copy), playerGui (copy), u295 (copy)
        if p328 and u309.open then
            u309.open = false;
            u309.card.Visible = false;
            u309.catcher.Visible = false;
        end;

        if p328 and u308.pendingPick then
            Frame2.Active = true;
            Frame2.SelectionGroup = true;
            Frame2.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
            Frame2.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
            Frame2.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
            Frame2.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;

            if playerGui:GetAttribute("DialogOpen") ~= true then
                u308.ownsDialog = true;
                playerGui:SetAttribute("DialogOpen", true);
            end;
        elseif not p328 and Frame2.Active then
            Frame2.Active = false;
            Frame2.SelectionGroup = false;

            if u308.ownsDialog and playerGui:GetAttribute("DialogVisible") ~= true then
                playerGui:SetAttribute("DialogOpen", nil);
            end;

            u308.ownsDialog = false;
        end;

        if u295.onModalVisibilityChanged then
            u295.onModalVisibilityChanged(p328);
        end;
    end;

    local function layoutBossRows() -- Line: 2288
        -- upvalues: u308 (copy), u319 (ref)
        local v329 = u308.tier ~= "desktop";
        local v330 = v329 and 14 or 16;
        local v331 = v329 and 8 or 10;
        local v332 = v329 and 3 or 4;
        local math_round_ret = math.round(u319.shieldHeight);
        u319.headRow.Position = UDim2.fromOffset(0, 0);
        u319.headRow.Size = UDim2.new(1, 0, 0, v330);
        local v333 = v329 and 86 or 132;
        u319.leftFlow.Size = UDim2.new(1, -(v333 + 4), 1, 0);
        u319.hpNumLbl.Size = UDim2.fromOffset(v333, v330);
        u319.hpNumLbl.TextSize = v329 and 10 or 11;
        u319.nameLbl.TextSize = v329 and 11 or 12;
        local v334 = v329 and 12 or 14;
        u319.auraIcon.Size = UDim2.fromOffset(v334, v334);
        local v335 = v330 + 2;
        u319.hpTrack.Position = UDim2.fromOffset(0, v335);
        u319.hpTrack.Size = UDim2.new(1, 0, 0, v331);
        local v336 = v335 + (v331 + 2);
        u319.toughTrack.Position = UDim2.fromOffset(0, v336);
        u319.toughTrack.Size = UDim2.new(1, 0, 0, v332);

        if math_round_ret <= 0 then
            u319.shieldTrack.Visible = false;

            return;
        end;

        u319.shieldTrack.Visible = true;
        u319.shieldTrack.Position = UDim2.fromOffset(0, v336 + (v332 + 2));
        u319.shieldTrack.Size = UDim2.new(1, 0, 0, math_round_ret);
        u319.shieldHintLbl.TextSize = v329 and 9 or 10;
    end;

    local function refreshPopover(p337: table) -- Line: 2326
        -- upvalues: u309 (ref), DungeonConfig (ref), player (copy), weaponLabelFor (ref), Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret (ref), ElementalReactions (ref), Color3_fromRGB_ret14 (ref), PetUiKit (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret4 (ref), FONT (ref), Color3_new_ret (ref), FONT_SEMI (ref), DelveDomainView (ref), resolveCurio (ref), u4 (ref), u5 (ref), Color3_fromRGB_ret5 (ref), drawCurioIcon (ref), Color3_fromRGB_ret2 (ref)
        local v338 = tonumber(p337.damage) or 20;
        local v339 = tonumber(p337.defense) or 12;
        local v340 = tonumber(p337.crit) or 5;
        local v341 = tonumber(p337.critDamage) or 150;
        local v342 = tonumber(p337.breakBonus) or 0;
        local v343 = tonumber(p337.shield) or 0;
        local math_floor_ret = math.floor(v343);
        local v344 = tonumber(p337.defIgnore) or 0;
        local math_floor_ret2 = math.floor(v344);
        local v345 = tonumber(p337.reactionDmgPct) or 0;
        local math_floor_ret3 = math.floor(v345);
        local v346 = tonumber(p337.petDmgPct) or 0;
        local math_floor_ret4 = math.floor(v346);
        local v347 = tonumber(p337.skillTreeRanks) or 0;
        local math_floor_ret5 = math.floor(v347);
        u309.statsLine1.Text = string.format("ATK %d · DEF %d · CRIT %d%%", v338, v339, v340);
        u309.statsLine2.Text = string.format("CDMG %d%% · BRK +%d%% · Shield %d", v341, v342, math_floor_ret);
        u309.statsLine3.Text = string.format("PEN +%d%% · REACT +%d%% · PET +%d%% · Tree Lv.%d", math_floor_ret2, math_floor_ret3, math_floor_ret4, math_floor_ret5);
        local v348, v349 = DungeonConfig.WeaponOfPlayer(player);
        local v350 = weaponLabelFor(v348, v349);
        local resonance = p337.resonance;

        if typeof(resonance) == "table" and typeof(resonance.name) == "string" then
            u309.resLine.Text = string.format("%s · %s (%s)", v350, resonance.name, (tostring(resonance.shortBonus or "")));
            u309.resLine.TextColor3 = Color3_fromRGB_ret17;
        else
            u309.resLine.Text = string.format("%s · Solo (Leash a Battle Pet)", v350);
            u309.resLine.TextColor3 = Color3_fromRGB_ret;
        end;

        local v351 = tonumber(p337.room) or 0;
        local leyline = p337.leyline;

        if v351 > 0 and (typeof(leyline) == "table" and (typeof(leyline.name) == "string" and leyline.name ~= "")) then
            local v352 = tostring(leyline.element or "Quantum");
            local v353 = ElementalReactions.INFO[v352];
            local v354;

            if v353 then
                v354 = v353.color;
            else
                v354 = Color3_fromRGB_ret14;
            end;

            u309.leyBar.BackgroundColor3 = v354;
            local leyIcon = u309.leyIcon;

            if typeof(v352) == "string" and v352 ~= "" then
                leyIcon.Visible = PetUiKit.ApplyIcon(leyIcon, v352);
            else
                leyIcon.Visible = false;
            end;

            local v355 = tostring(leyline.shortDesc or "");
            local leyLbl = u309.leyLbl;
            local v356;

            if v355 == "" then
                v356 = "Leyline: " .. leyline.name;
            else
                v356 = string.format("Leyline: %s (%s)", leyline.name, v355);
            end;

            leyLbl.Text = v356;
            u309.leyLbl.TextColor3 = Color3.fromRGB(234, 218, 255);
            u309.leyLbl.Position = UDim2.fromOffset(22, 0);
            u309.leyLbl.Size = UDim2.new(1, -26, 1, 0);
        else
            u309.leyBar.BackgroundColor3 = Color3_fromRGB_ret13;
            u309.leyIcon.Visible = false;
            u309.leyLbl.Text = "Leyline: None (Lobby)";
            u309.leyLbl.TextColor3 = Color3_fromRGB_ret;
            u309.leyLbl.Position = UDim2.fromOffset(8, 0);
            u309.leyLbl.Size = UDim2.new(1, -12, 1, 0);
        end;

        local v357 = typeof(p337.curios) ~= "table" and {} or p337.curios;
        local v358 = typeof(p337.affixes) ~= "table" and {} or p337.affixes;
        local v359 = typeof(p337.cwCode) ~= "string" and "" or p337.cwCode;
        local v360 = typeof(p337.cwDivName) ~= "string" and "" or p337.cwDivName;
        local v361 = p337.isAscension == true;
        local v362 = (typeof(p337.wardElem) ~= "string" or p337.wardElem == "") and "" or p337.wardElem;
        local v363 = {
            tostring(#v357),
            tostring(#v358),
            v359,
            tostring(v361),
            v362
        };

        for _, v in ipairs(v358) do
            if typeof(v) == "table" then
                local v364 = tostring(v.id);
                table.insert(v363, v364);
            end;
        end;

        for _, v in ipairs(v357) do
            local v365;

            if typeof(v) == "table" then
                v365 = tostring(v.id);
            else
                v365 = tostring(v);
            end;

            table.insert(v363, v365);
        end;

        if p337.domains then
            for i, v in p337.domains.owned do
                local v366 = i .. tostring(v);
                table.insert(v363, v366);
            end;
        end;

        local table_concat_ret = table.concat(v363, "|");

        if u309.lastSig == table_concat_ret then
            return;
        end;

        u309.lastSig = table_concat_ret;

        for _, child in ipairs(u309.listScroll:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        if p337.ranked == true and (v359 ~= "" or #v358 > 0) then
            local listScroll = u309.listScroll;
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "AffixHdr";
            Frame4.BackgroundTransparency = 1;
            Frame4.BorderSizePixel = 0;
            Frame4.ZIndex = 14;
            Frame4.Parent = listScroll;
            Frame4.BackgroundTransparency = 0;
            Frame4.BackgroundColor3 = Color3_fromRGB_ret4;
            Frame4.LayoutOrder = 0;
            Frame4.Size = UDim2.new(1, -2, 0, 20);
            local v367;

            if v361 then
                v367 = Color3_fromRGB_ret17;
            else
                v367 = Color3.fromRGB(255, 77, 106);
            end;

            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Rim";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.ZIndex = 15;
            Frame5.Parent = Frame4;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = v367;
            Frame5.Size = UDim2.new(0, 3, 1, 0);
            local v368;

            if v361 then
                v368 = string.format("ASCENSION TRIAL · %s (%d Affixes)", v359, #v358);
            else
                v368 = string.format("PROTOCOL %s · %s", v359, v360);
            end;

            local v369;

            if v361 then
                v369 = Color3_fromRGB_ret17;
            else
                v369 = Color3.fromRGB(255, 162, 178);
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "T";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT;
            TextLabel.Text = v368;
            TextLabel.TextSize = 10;
            TextLabel.TextColor3 = v369;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.ZIndex = 15;
            TextLabel.Parent = Frame4;
            TextLabel.Position = UDim2.fromOffset(7, 0);
            TextLabel.Size = UDim2.new(1, -12, 1, 0);
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            local v370 = { Color3.fromRGB(255, 156, 74), Color3.fromRGB(255, 94, 108), Color3.fromRGB(255, 46, 84) };

            for i, v in ipairs(v358) do
                if typeof(v) == "table" then
                    local v371 = tonumber(v.danger) or 1;
                    local math_clamp_ret = math.clamp(v371, 1, 3);
                    local v372 = v370[math_clamp_ret] or v370[1];
                    local string_rep_ret = string.rep(">", math_clamp_ret);
                    local listScroll2 = u309.listScroll;
                    local Color3_fromRGB_ret38 = Color3.fromRGB(46, 18, 28);
                    local Frame6 = Instance.new("Frame");
                    Frame6.Name = "Af_" .. i;
                    Frame6.BackgroundTransparency = 1;
                    Frame6.BorderSizePixel = 0;
                    Frame6.ZIndex = 14;
                    Frame6.Parent = listScroll2;
                    Frame6.BackgroundTransparency = 0;
                    Frame6.BackgroundColor3 = Color3_fromRGB_ret38;
                    Frame6.LayoutOrder = i;
                    Frame6.Size = UDim2.new(1, -2, 0, 34);
                    local Frame7 = Instance.new("Frame");
                    Frame7.Name = "Rim";
                    Frame7.BackgroundTransparency = 1;
                    Frame7.BorderSizePixel = 0;
                    Frame7.ZIndex = 15;
                    Frame7.Parent = Frame6;
                    Frame7.BackgroundTransparency = 0;
                    Frame7.BackgroundColor3 = v372;
                    Frame7.Size = UDim2.new(0, 3, 1, 0);
                    local Frame8 = Instance.new("Frame");
                    Frame8.Name = "Danger";
                    Frame8.BackgroundTransparency = 1;
                    Frame8.BorderSizePixel = 0;
                    Frame8.ZIndex = 15;
                    Frame8.Parent = Frame6;
                    Frame8.BackgroundTransparency = 0;
                    Frame8.BackgroundColor3 = v372;
                    Frame8.Position = UDim2.fromOffset(6, 4);
                    Frame8.Size = UDim2.fromOffset(26, 14);
                    local Color3_fromRGB_ret39 = Color3.fromRGB(20, 8, 14);
                    local TextLabel2 = Instance.new("TextLabel");
                    TextLabel2.Name = "A";
                    TextLabel2.BackgroundTransparency = 1;
                    TextLabel2.FontFace = FONT;
                    TextLabel2.Text = string_rep_ret;
                    TextLabel2.TextSize = 10;
                    TextLabel2.TextColor3 = Color3_fromRGB_ret39;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel2.TextStrokeTransparency = 1;
                    TextLabel2.ZIndex = 16;
                    TextLabel2.Parent = Frame8;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel2.Size = UDim2.fromScale(1, 1);
                    local v373 = tostring(v.shortName or (v.name or ""));
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Nm";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT;
                    TextLabel3.Text = v373;
                    TextLabel3.TextSize = 11;
                    TextLabel3.TextColor3 = Color3_new_ret;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.ZIndex = 15;
                    TextLabel3.Parent = Frame6;
                    TextLabel3.Position = UDim2.fromOffset(36, 3);
                    TextLabel3.Size = UDim2.new(1, -40, 0, 15);
                    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                    local v374 = tostring(v.shortDesc or "");

                    if v.id == "ward_adaptive" and v362 ~= "" then
                        v374 = string.format("Elites/Boss 80%% RES to %s until Broken", v362);
                    end;

                    local Color3_fromRGB_ret40 = Color3.fromRGB(246, 206, 214);
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Ds";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.FontFace = FONT_SEMI;
                    TextLabel4.Text = v374;
                    TextLabel4.TextSize = 9;
                    TextLabel4.TextColor3 = Color3_fromRGB_ret40;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.ZIndex = 15;
                    TextLabel4.Parent = Frame6;
                    TextLabel4.Position = UDim2.fromOffset(6, 19);
                    TextLabel4.Size = UDim2.new(1, -10, 0, 13);
                    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                end;
            end;
        end;

        if p337.domains then
            DelveDomainView.Build(u309.listScroll, p337.domains.owned);
        end;

        if #v357 ~= 0 then
            for i, v in ipairs(v357) do
                local v375 = resolveCurio(v);

                if v375 then
                    local v376 = u4[string.lower((tostring(v375.rarity or "common")))] or u4.common;
                    local v377 = u5[string.lower((tostring(v375.path or "amplify")))] or Color3_fromRGB_ret17;
                    local listScroll = u309.listScroll;
                    local Frame4 = Instance.new("Frame");
                    Frame4.Name = "C_" .. i;
                    Frame4.BackgroundTransparency = 1;
                    Frame4.BorderSizePixel = 0;
                    Frame4.ZIndex = 14;
                    Frame4.Parent = listScroll;
                    Frame4.BackgroundTransparency = 0;
                    Frame4.BackgroundColor3 = Color3_fromRGB_ret4;
                    Frame4.LayoutOrder = 10 + i;
                    Frame4.Size = UDim2.new(1, -2, 0, 40);
                    local rim = v376.rim;
                    local Frame5 = Instance.new("Frame");
                    Frame5.Name = "Rim";
                    Frame5.BackgroundTransparency = 1;
                    Frame5.BorderSizePixel = 0;
                    Frame5.ZIndex = 15;
                    Frame5.Parent = Frame4;
                    Frame5.BackgroundTransparency = 0;
                    Frame5.BackgroundColor3 = rim;
                    Frame5.Size = UDim2.new(0, 3, 1, 0);
                    local Frame6 = Instance.new("Frame");
                    Frame6.Name = "IcWell";
                    Frame6.BackgroundTransparency = 1;
                    Frame6.BorderSizePixel = 0;
                    Frame6.ZIndex = 15;
                    Frame6.Parent = Frame4;
                    Frame6.BackgroundTransparency = 0;
                    Frame6.BackgroundColor3 = Color3_fromRGB_ret5;
                    Frame6.AnchorPoint = Vector2.new(0, 0.5);
                    Frame6.Position = UDim2.new(0, 6, 0.5, 0);
                    Frame6.Size = UDim2.fromOffset(28, 28);
                    local v378 = drawCurioIcon(Frame6, tonumber(v375.iconIdx) or 0, 24, 16);
                    v378.AnchorPoint = Vector2.new(0.5, 0.5);
                    v378.Position = UDim2.fromScale(0.5, 0.5);
                    local v379 = tostring(v375.name or "");
                    local rim2 = v376.rim;
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "Nm";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.FontFace = FONT;
                    TextLabel.Text = v379;
                    TextLabel.TextSize = 11;
                    TextLabel.TextColor3 = rim2;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.ZIndex = 15;
                    TextLabel.Parent = Frame4;
                    TextLabel.Position = UDim2.fromOffset(38, 2);
                    TextLabel.Size = UDim2.new(1, -104, 0, 15);
                    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                    local v380 = tostring(v375.pathLabel or "CURIO");
                    local TextLabel2 = Instance.new("TextLabel");
                    TextLabel2.Name = "Path";
                    TextLabel2.BackgroundTransparency = 1;
                    TextLabel2.FontFace = FONT;
                    TextLabel2.Text = v380;
                    TextLabel2.TextSize = 9;
                    TextLabel2.TextColor3 = v377;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel2.TextStrokeTransparency = 1;
                    TextLabel2.ZIndex = 15;
                    TextLabel2.Parent = Frame4;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
                    TextLabel2.AnchorPoint = Vector2.new(1, 0);
                    TextLabel2.Position = UDim2.new(1, -4, 0, 3);
                    TextLabel2.Size = UDim2.fromOffset(60, 13);
                    local v381 = tostring(v375.desc or "");
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Desc";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT_SEMI;
                    TextLabel3.Text = v381;
                    TextLabel3.TextSize = 10;
                    TextLabel3.TextColor3 = Color3_fromRGB_ret2;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.ZIndex = 15;
                    TextLabel3.Parent = Frame4;
                    TextLabel3.Position = UDim2.fromOffset(38, 18);
                    TextLabel3.Size = UDim2.new(1, -42, 0, 20);
                    TextLabel3.TextWrapped = true;
                    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                end;
            end;

            return;
        end;

        local listScroll = u309.listScroll;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Empty";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = "Clear a room to draft your first Elemental Curio.";
        TextLabel.TextSize = 11;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.ZIndex = 14;
        TextLabel.Parent = listScroll;
        TextLabel.LayoutOrder = 20;
        TextLabel.TextWrapped = true;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Size = UDim2.new(1, 0, 0, 36);
    end;

    local function refreshBuildButton(p382: table, p383: number) -- Line: 2513
        -- upvalues: resolveCurio (ref), u308 (copy), u310 (ref), Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret15 (ref), Color3_new_ret (ref), Color3_fromRGB_ret8 (ref)
        local v384 = #p382;
        local v385 = -1;

        if v384 > 0 then
            local v386 = resolveCurio(p382[v384]);
            v385 = v386 and (tonumber(v386.iconIdx) or 0) or v385;
        end;

        local string_format_ret = string.format("%d|%d|%d", v384, v385, p383);

        if u308.buildBtnSig == string_format_ret then
            return;
        end;

        u308.buildBtnSig = string_format_ret;

        if v384 <= 0 then
            if p383 <= 0 then
                u310.buildKeyLbl.Visible = true;
                u310.buildCurioIcon.Visible = false;
                u310.buildBadge.Visible = false;
                local v387 = Color3_fromRGB_ret8;

                for _, v in ipairs(u310.buildBorders) do
                    v.BackgroundColor3 = v387;
                    v.BackgroundTransparency = 0.5;
                end;

                return;
            end;

            u310.buildKeyLbl.Visible = true;
            u310.buildCurioIcon.Visible = false;
            u310.buildBadge.Visible = true;
            u310.buildBadge.BackgroundColor3 = Color3.fromRGB(255, 77, 106);
            u310.buildBadgeLbl.Text = "!";
            u310.buildBadgeLbl.TextColor3 = Color3_new_ret;
            local buildBorders = u310.buildBorders;
            local Color3_fromRGB_ret38 = Color3.fromRGB(255, 77, 106);

            for _, v in ipairs(buildBorders) do
                v.BackgroundColor3 = Color3_fromRGB_ret38;
                v.BackgroundTransparency = 0.25;
            end;

            return;
        end;

        u310.buildKeyLbl.Visible = false;
        u310.buildCurioIcon.Visible = true;
        local buildCurioIcon = u310.buildCurioIcon;
        local math_floor_ret = math.floor(v385 or 0);
        local math_clamp_ret = math.clamp(math_floor_ret, 0, 17);
        buildCurioIcon.ImageRectOffset = Vector2.new(math_clamp_ret % 6 * 32, math_clamp_ret // 6 * 32);
        u310.buildBadge.Visible = true;
        u310.buildBadge.BackgroundColor3 = Color3_fromRGB_ret17;
        u310.buildBadgeLbl.Text = tostring(v384);
        u310.buildBadgeLbl.TextColor3 = Color3_fromRGB_ret15;
        local v388 = Color3_fromRGB_ret17;

        for _, v in ipairs(u310.buildBorders) do
            v.BackgroundColor3 = v388;
            v.BackgroundTransparency = 0.3;
        end;
    end;

    local function layoutHud(p389: boolean, p390: boolean) -- Line: 2554
        -- upvalues: DungeonUiScale (ref), ScreenGui (copy), GuiService (ref), playerGui (copy), u308 (copy), u319 (ref), u318 (ref), u316 (ref), u310 (ref), layoutBossRows (copy), u298 (copy), u300 (copy), u301 (copy), u305 (copy), u303 (copy), u304 (copy), Frame (copy), u309 (ref), UserInputService (ref), layoutPetParty (ref), u322 (ref)
        local v391 = DungeonUiScale.Of(ScreenGui);
        local v392 = DungeonUiScale.View(ScreenGui);
        local math_round_ret = math.round(v392.X);
        local math_max_ret = math.max(320, math_round_ret);
        local math_round_ret2 = math.round(v392.Y);
        local math_max_ret2 = math.max(240, math_round_ret2);
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v393 = (GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y) / v391;
        local math_round_ret3 = math.round(v393);
        local math_max_ret3 = math.max(0, math_round_ret3);
        local FireflyTopia_HUD = playerGui:FindFirstChild("FireflyTopia_HUD");
        local v394;

        if FireflyTopia_HUD then
            v394 = FireflyTopia_HUD:GetAttribute("HudEyeRight");
        else
            v394 = nil;
        end;

        local v395;

        if FireflyTopia_HUD then
            v395 = FireflyTopia_HUD:GetAttribute("HudRailLeft");
        else
            v395 = nil;
        end;

        local v396;

        if FireflyTopia_HUD then
            v396 = FireflyTopia_HUD:GetAttribute("HudColumnBottom");
        else
            v396 = nil;
        end;

        if typeof(v395) == "number" then
            v395 = v395 / v391;
        end;

        if typeof(v396) == "number" then
            v396 = v396 / v391;
        end;

        local TopianTouchControls = playerGui:FindFirstChild("TopianTouchControls");
        local v397;

        if TopianTouchControls then
            v397 = TopianTouchControls:GetAttribute("PunchRect");
        else
            v397 = nil;
        end;

        local v398;

        if TopianTouchControls then
            v398 = TopianTouchControls:GetAttribute("JumpRect");
        else
            v398 = nil;
        end;

        local v399;

        if TopianTouchControls then
            v399 = TopianTouchControls:GetAttribute("MoveRect");
        else
            v399 = nil;
        end;

        local v400;

        if math_max_ret3 > 0 then
            local math_round_ret4 = math.round((GuiService.TopbarInset.Min.X - InsetArea.Min.X) / v391);
            v400 = math.max(0, math_round_ret4);
        else
            v400 = 0;
        end;

        if typeof(v394) == "number" then
            local math_round_ret4 = math.round(v394 / v391);
            v400 = math.max(v400, math_round_ret4);
        end;

        local v401;

        if u308.focusMode then
            v401 = true;
        else
            local mainHud = u308.mainHud;

            if mainHud == nil or mainHud.Parent == nil then
                v401 = u308.hudHidden;
            else
                v401 = mainHud:GetAttribute("HudHidden") == true;
            end;
        end;

        local shieldVisible = u319.shieldVisible;
        local Visible = u318.card.Visible;
        local Visible2 = u319.card.Visible;
        local Visible3 = u318.lobbyBar.Visible;
        local string_format_ret = string.format("%d|%d|%d|%d|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%d|%s", math_max_ret, math_max_ret2, math_max_ret3, v400, tostring(v401), tostring(p390), tostring(Visible), tostring(Visible2), tostring(Visible3), tostring(shieldVisible), tostring(v395), tostring(v396), tostring(v397), tostring(v398), tostring(v399), tonumber(u308.petTeamCount) or 0, (tostring(u308.petPartyVisible)));

        if u308.layoutKey == string_format_ret then
            return;
        end;

        u308.layoutKey = string_format_ret;
        u308.viewSize = Vector2.new(math_max_ret, math_max_ret2);
        u308.topBarH = math_max_ret3;
        local v402;

        if math_max_ret >= 960 then
            v402 = math_max_ret2 >= 480;
        else
            v402 = false;
        end;

        local v403 = math_max_ret2 < 480;
        local v404 = v402 and 82 or (math_max_ret < 620 and 56 or 62);
        local v405;

        if typeof(v395) == "number" then
            v405 = math.round(v395) - 8;
        else
            v405 = math_max_ret - v404;
        end;

        local v406 = math_max_ret < 620;
        local v407 = v406 and "phonePortrait" or (v403 and "phoneLandscape" or (v402 and "desktop" or "tablet"));
        u308.tier = v407;
        local v408 = v407 ~= "desktop";
        local math_min_ret = math.min(v406 and 318 or math_max_ret - 20, v405 - 8);
        local math_max_ret4 = math.max(200, math_min_ret);
        local v409, v410;

        if v401 then
            v409 = v402 and 172 or 144;

            if v402 then
                v410 = 22;
            else
                v410 = 20;
            end;
        elseif v406 then
            v409 = math.min(200, math_max_ret4 - 92);
            v410 = 36;
        elseif v403 then
            v410 = 38;
            v409 = 168;
        elseif v407 == "tablet" then
            v410 = 40;
            v409 = 184;
        else
            v410 = 44;
            v409 = 206;
        end;

        local v411 = v402 and 28 or (v407 == "tablet" and 26 or 24);
        local v412 = (v402 and 40 or (v407 == "tablet" and 36 or 34)) + (shieldVisible and (v402 and 15 or (v407 == "tablet" and 14 or 13)) or 0);
        local v413 = v402 and 24 or 22;
        u319.shieldTargetH = shieldVisible and (v402 and 12 or 11) or 0;

        if GuiService.ReducedMotionEnabled or not Visible2 then
            u319.shieldHeight = u319.shieldTargetH;
        end;

        local v414 = v402 and 16 or 14;
        local v415;

        if v401 then
            v415 = math.floor((v410 - v414) / 2);
        else
            v415 = v402 and 4 or 3;
        end;

        u316.hpRow.Position = UDim2.fromOffset(4, v415);
        u316.hpRow.Size = UDim2.new(1, -8, 0, v414);
        local v416 = v402 and 14 or 12;
        u316.hpIcon.Size = UDim2.fromOffset(v416, v416);
        u316.hpTrack.Position = UDim2.fromOffset(v416 + 3, 0);
        u316.hpTrack.Size = UDim2.new(1, -(v416 + 3), 1, 0);
        u316.hpText.TextSize = v402 and 11 or 10;
        u316.vitalsRow.Visible = not v401;

        if not v401 then
            u316.vitalsRow.Position = UDim2.fromOffset(5, v415 + v414 + 2);
            u316.vitalsRow.Size = UDim2.new(1, -10, 0, v410 - (v415 + v414 + 4));
            local v417 = v402 and 12 or 11;
            u316.lifeIcon.Size = UDim2.fromOffset(v417, v417);
            u316.livesLbl.Position = UDim2.fromOffset(v417 + 2, 0);
            u316.livesLbl.TextSize = v402 and 11 or 10;
            local v418 = v402 and 44 or 38;
            u316.soulIcon.Size = UDim2.fromOffset(v417, v417);
            u316.soulIcon.Position = UDim2.new(0, v418, 0.5, 0);
            u316.soulsLbl.Position = UDim2.fromOffset(v418 + v417 + 2, 0);
            u316.soulsLbl.Size = UDim2.new(0, v402 and 58 or 46, 1, 0);
            u316.soulsLbl.TextSize = v402 and 11 or 10;
            u316.petElIcon.Size = UDim2.fromOffset(v417, v417);
            u316.petLbl.TextSize = v402 and 10 or 9;
        end;

        local v419 = v402 and 32 or 28;
        u310.buildBox.Size = UDim2.fromOffset(v419, v419);
        u310.focusBox.Size = UDim2.fromOffset(v419, v419);
        u310.buildCurioIcon.Size = UDim2.fromOffset(v402 and 22 or 18, v402 and 22 or 18);
        local v420, v421, v422;

        if v406 then
            v420 = math.max(math_max_ret3 + 4, 48);
            v421 = math.floor(math_max_ret4 / 2) + 8;
            u318.card.Position = UDim2.fromOffset(v421, v420);
            u318.card.Size = UDim2.fromOffset(math_max_ret4, v411);
            u308.leftBaseX = 8;
            local v423;

            if Visible then
                v423 = v420 + v411 + 4;
            else
                v423 = v420;
            end;

            u308.leftBaseY = v423;
            u308.leftW = v409;
            u308.leftH = v410;
            u316.card.Size = UDim2.fromOffset(v409, v410);
            v422 = u308.leftBaseY + v410 + 4;
            u319.card.Position = UDim2.fromOffset(v421, v422);
            u319.card.Size = UDim2.fromOffset(math_max_ret4, v412);
        else
            local v424 = v402 and 12 or 8;
            local math_max_ret5 = math.max(math_max_ret3 + 4, v402 and 54 or 48);
            u308.leftBaseX = v424;
            u308.leftBaseY = math_max_ret5;
            u308.leftW = v409;
            u308.leftH = v410;
            u316.card.Size = UDim2.fromOffset(v409, v410);
            local math_max_ret6 = math.max(v400 + 8, v424);
            local math_max_ret7 = math.max(180, v405 - math_max_ret6);
            local math_min_ret2 = math.min(math_max_ret7, v402 and 256 or (v407 == "tablet" and 220 or 200));
            local math_max_ret8 = math.max(220, v405 - (v424 + v409 + 92));
            local math_min_ret3 = math.min(math_max_ret8, v402 and 356 or (v407 == "tablet" and 304 or 268));
            local math_min_ret4 = math.min(math_min_ret3, math_max_ret - 24);
            local math_round_ret4 = math.round(math_max_ret / 2);
            local v425 = math_max_ret6 + math.ceil(math_min_ret2 / 2);
            local v426 = v405 - math.ceil(math_min_ret2 / 2);

            if v425 <= v426 then
                v421 = math.clamp(math_round_ret4, v425, v426);
            else
                v421 = math.round((math_max_ret6 + v405) / 2);
            end;

            v420 = v402 and 8 or (v407 == "tablet" and 6 or 4);
            u318.card.Position = UDim2.fromOffset(v421, v420);
            u318.card.Size = UDim2.fromOffset(math_min_ret2, v411);

            if Visible then
                v422 = v420 + v411 + 4;
            else
                v422 = v420 + 4;
            end;

            u319.card.Position = UDim2.fromOffset(v421, v422);
            u319.card.Size = UDim2.fromOffset(math_min_ret4, v412);
        end;

        local v427 = u308.leftBaseY + math.floor(v410 / 2);
        u310.buildBtn.Visible = not v401;

        if v401 then
            u310.focusBtn.Position = UDim2.fromOffset(u308.leftBaseX + v409 + 2, v427);
        else
            u310.buildBtn.Position = UDim2.fromOffset(u308.leftBaseX + v409 + 2, v427);
            u310.focusBtn.Position = UDim2.fromOffset(u308.leftBaseX + v409 + 46, v427);
        end;

        local v428 = v402 and 76 or 60;
        u318.pipsRow.Size = UDim2.fromOffset(v428, v402 and 16 or 14);
        u318.subLbl.Size = UDim2.new(1, -(v428 + 16), 1, 0);
        u318.subLbl.TextSize = v402 and 11 or 10;
        layoutBossRows();
        local v429;

        if Visible2 then
            v429 = v422 + v412 + 4;
        elseif v406 then
            v429 = u308.leftBaseY + v410 + 4;
        elseif Visible then
            v429 = v420 + v411 + 4;
        else
            v429 = v420 + 4;
        end;

        local math_min_ret2 = math.min(math_max_ret - 24, v402 and 300 or (not v406 and 244 or math_max_ret4));
        u318.leyCard.Position = UDim2.fromOffset(v421, v429);
        u318.leyCard.Size = UDim2.fromOffset(math_min_ret2, v413);
        u318.leyLbl.TextSize = v402 and 11 or 10;
        local v430 = v429 + (not u318.leyCard.Visible and 0 or v413 + 3);

        if u308.giftToast then
            local math_min_ret3 = math.min(312, math_max_ret - 16);
            local math_clamp_ret = math.clamp(v421, math_min_ret3 / 2 + 8, math_max_ret - math_min_ret3 / 2 - 8);
            local math_max_ret5 = math.max(v429, math_max_ret3 + 4);
            u308.giftToast.scale.Scale = v391;
            u308.giftToast.panel.Size = UDim2.fromOffset(math_min_ret3, 74);
            u308.giftToast.panel.Position = UDim2.fromOffset(math_clamp_ret, math_max_ret5);
            v430 = math_max_ret5 + 77;
        end;

        local math_min_ret3 = math.min(math_max_ret - 24, v402 and 300 or (not v406 and 248 or math_max_ret4));
        u298.Position = UDim2.fromOffset(v421, v430);
        u298.Size = UDim2.fromOffset(math_min_ret3, 22);
        u300.TextSize = v408 and 10 or 11;
        local math_min_ret4 = math.min(v408 and 240 or 280, math_max_ret - 32);
        local v431 = v408 and 34 or 40;
        local math_max_ret5 = math.max(70, math_max_ret2 - v431 - 110);
        local math_min_ret5 = math.min(v430 + 26, math_max_ret5);
        u301.Size = UDim2.fromOffset(math_min_ret4, v431);
        u301.Position = UDim2.fromOffset(v421, math_min_ret5);
        u305.TextSize = v408 and 13 or 15;
        local v432 = v408 and 16 or 20;
        u303.Size = UDim2.fromOffset(v432, v432);
        u304.Size = UDim2.fromOffset(v432, v432);
        local v433;

        if v406 then
            v433 = v429 + 6;
        else
            v433 = u308.leftBaseY + v410 + 6;
        end;

        if v406 then
            v409 = math.min(200, math_max_ret4);
        end;

        Frame.Position = UDim2.fromOffset(u308.leftBaseX, v433);
        Frame.Size = UDim2.fromOffset(v409, 84);
        u308.partyRowW = v409;
        u308.partyRowH = v402 and 22 or 20;
        local v434 = u308.leftBaseY + v410 + 6;
        local math_clamp_ret = math.clamp(math_max_ret2 - v434 - 12, 168, 254);
        u309.card.Position = UDim2.fromOffset(u308.leftBaseX, v434);
        u309.card.Size = UDim2.fromOffset(not v406 and (v402 and 276 or 256) or math_max_ret4, math_clamp_ret);
        local v435 = p390 and 3 or 2;
        local v436 = (math.min(math_max_ret - 24, v402 and 370 or 336) - (v435 - 1) * 8) / v435;
        local math_floor_ret = math.floor(v436);
        local math_clamp_ret2 = math.clamp(math_floor_ret, 88, 116);
        u318.lobbyBar.Position = UDim2.new(0.5, 0, 1, v406 and UserInputService.TouchEnabled and -132 or -12);
        u318.lobbyBar.Size = UDim2.fromOffset(math_clamp_ret2 * v435 + (v435 - 1) * 8, 44);
        u318.readyBtn.Position = UDim2.fromOffset(0, 0);
        u318.readyBtn.Size = UDim2.fromOffset(math_clamp_ret2, 44);
        u318.readyLbl.TextSize = v408 and 12 or 14;
        u318.lichBtn.Position = UDim2.fromOffset(math_clamp_ret2 + 8, 0);
        u318.lichBtn.Size = UDim2.fromOffset(math_clamp_ret2, 44);
        u318.lichLbl.TextSize = v408 and 12 or 14;
        u318.shrineBtn.Position = UDim2.fromOffset((math_clamp_ret2 + 8) * 2, 0);
        u318.shrineBtn.Size = UDim2.fromOffset(math_clamp_ret2, 44);
        u318.shrineLbl.TextSize = v408 and 12 or 13;
        layoutPetParty(u322, u308, ScreenGui, playerGui, math_max_ret, math_max_ret2, v407, v401, v395, v396);
    end;

    local function paintBossInternal(p437: table?, p438: number) -- Line: 2833
        -- upvalues: u308 (copy), u319 (ref), u1 (ref), compactHp (ref), ElementalReactions (ref), GuiService (ref), layoutBossRows (copy), Color3_fromRGB_ret29 (ref), Color3_fromRGB_ret30 (ref), Color3_fromRGB_ret28 (ref), PetUiKit (ref)
        local lastState = u308.lastState;
        local v439 = p437 and p437.bossMaxHp;

        if not v439 then
            if lastState then
                v439 = lastState.bossMaxHp;
            else
                v439 = lastState;
            end;
        end;

        local v440 = tonumber(v439) or 0;

        if v440 <= 0 or (not lastState and "fight" or lastState.phase) ~= "fight" then
            if u319.card.Visible then
                u319.card.Visible = false;
                u319.shieldVisible = false;
                u319.shieldHeight = 0;
                u308.layoutKey = "";
            end;

            return;
        end;

        local v441 = p437 and p437.bossHp;

        if not v441 then
            if lastState then
                v441 = lastState.bossHp;
            else
                v441 = lastState;
            end;
        end;

        local v442 = tonumber(v441) or 0;
        local math_max_ret = math.max(0, v442);
        local v443 = tostring(p437 and p437.bossKey or (lastState and (lastState.bossKey or "frost_golem") or "frost_golem"));
        local v444 = u1.BossTheme(v443);
        local v445 = tostring(p437 and p437.bossName or (lastState and lastState.bossName or v444.name));
        local v446 = p437 and p437.bossPhase;

        if not v446 then
            if lastState then
                v446 = lastState.bossPhase;
            else
                v446 = lastState;
            end;
        end;

        local v447 = tonumber(v446) or 1;
        local v448 = p437 and p437.bossMaxPhases;

        if not v448 then
            if lastState then
                v448 = lastState.bossMaxPhases;
            else
                v448 = lastState;
            end;
        end;

        local v449 = tonumber(v448) or 3;

        if not u319.card.Visible then
            u319.card.Visible = true;
            u308.layoutKey = "";
        end;

        u319.card.BackgroundColor3 = v444.shellColor;
        local accentColor = v444.accentColor;

        for _, v in ipairs(u319.borders) do
            v.BackgroundColor3 = accentColor;
            v.BackgroundTransparency = 0.44;
        end;

        u319.nameLbl.Text = v445;
        u319.nameLbl.TextColor3 = v444.titleColor;
        u319.hpFill.BackgroundColor3 = v444.barColor;

        if u319.lastHp <= 0 or u319.lastHp < math_max_ret then
            u319.lagHp = math_max_ret;
        elseif math_max_ret < u319.lastHp then
            u319.lagHoldUntil = p438 + 0.16;
        end;

        u319.lastHp = math_max_ret;

        if u319.lagHoldUntil <= p438 and math_max_ret < u319.lagHp then
            u319.lagHp = math.max(math_max_ret, u319.lagHp - v440 * 1.15 * 0.016);
        end;

        local math_clamp_ret = math.clamp(math_max_ret / v440, 0, 1);
        local math_floor_ret = math.floor(math_clamp_ret * 100 + 0.5);
        u319.hpFill.Size = UDim2.fromScale(math_clamp_ret, 1);
        u319.hpLag.Size = UDim2.fromScale(math.clamp(u319.lagHp / v440, math_clamp_ret, 1), 1);

        if u308.tier == "desktop" then
            u319.hpNumLbl.Text = string.format("P%d/%d · %s (%d%%)", v447, v449, compactHp(math_max_ret), math_floor_ret);
        else
            u319.hpNumLbl.Text = string.format("P%d/%d · %d%%", v447, v449, math_floor_ret);
        end;

        local v450 = p437 and p437.bossElemShield;

        if not v450 then
            if lastState then
                v450 = lastState.bossElemShield;
            else
                v450 = lastState;
            end;
        end;

        local v451 = tonumber(v450) or 0;
        local v452 = p437 and p437.bossElemShieldMax;

        if not v452 then
            if lastState then
                v452 = lastState.bossElemShieldMax;
            else
                v452 = lastState;
            end;
        end;

        local v453 = tonumber(v452) or 0;
        local v454;

        if p437 and p437.bossElemShieldEl ~= nil then
            v454 = p437.bossElemShieldEl;
        elseif lastState then
            v454 = lastState.bossElemShieldEl;
        else
            v454 = nil;
        end;

        local v455;

        if v451 > 0 then
            v455 = v453 > 0;
        else
            v455 = false;
        end;

        if u319.shieldVisible ~= v455 then
            u319.shieldVisible = v455;
            u308.layoutKey = "";
        end;

        if v455 then
            if typeof(v454) ~= "string" or v454 == "" then
                if typeof(v454) == "number" and v454 > 0 then
                    v454 = ElementalReactions.FromId(v454);
                else
                    v454 = nil;
                end;
            end;

            local v456 = ElementalReactions.INFO[v454 or v444.element];
            local v457;

            if v456 then
                v457 = v456.color;
            else
                v457 = v444.accentColor;
            end;

            u319.shieldFill.BackgroundColor3 = v457;
            u319.shieldFill.Size = UDim2.fromScale(math.clamp(v451 / v453, 0, 1), 1);
            local shieldHint = v444.shieldHint;

            if u308.tier ~= "desktop" then
                shieldHint = string.format("SHIELD · %s", table.concat(v444.weakElements, " / "));
            end;

            u319.shieldHintLbl.Text = shieldHint;
        end;

        local v458 = v455 and (u308.tier == "desktop" and 12 or 11) or 0;

        if GuiService.ReducedMotionEnabled then
            if u319.shieldHeight ~= v458 then
                u319.shieldHeight = v458;
                layoutBossRows();
            end;
        elseif math.abs(u319.shieldHeight - v458) > 0.25 then
            local v459 = u319;
            v459.shieldHeight = v459.shieldHeight + (v458 - u319.shieldHeight) * 0.28;

            if math.abs(u319.shieldHeight - v458) <= 0.35 then
                u319.shieldHeight = v458;
            end;

            layoutBossRows();
        end;

        local v460 = p437 and p437.bossStatusBits;

        if not v460 then
            if lastState then
                v460 = lastState.bossStatusBits;
            else
                v460 = lastState;
            end;
        end;

        local v461 = tonumber(v460) or 0;
        local v462 = p437 and p437.bossQtmStacks;

        if not v462 then
            if lastState then
                v462 = lastState.bossQtmStacks;
            else
                v462 = lastState;
            end;
        end;

        local v463 = tonumber(v462) or 0;
        local v464;

        if p437 and p437.bossBroken ~= nil then
            v464 = p437.bossBroken;
        elseif lastState then
            v464 = lastState.bossBroken;
        else
            v464 = lastState;
        end;

        local v465 = v464 == true;
        local v466 = not v465 and bit32.btest(v461, 32);
        local v467 = p437 and p437.bossToughFrac;

        if not v467 then
            if lastState then
                v467 = lastState.bossToughFrac;
            else
                v467 = lastState;
            end;
        end;

        local v468 = tonumber(v467) or 1;
        local math_clamp_ret2 = math.clamp(v468, 0, 1);
        u319.toughFill.Size = UDim2.fromScale(v465 and 1 or math_clamp_ret2, 1);

        if v465 then
            u319.toughFill.BackgroundColor3 = Color3_fromRGB_ret29;
            u319.brokenChip.BackgroundColor3 = Color3_fromRGB_ret29;
            u319.brokenLbl.Text = "BRK!";
            u319.brokenChip.Visible = true;
        elseif v466 then
            u319.toughFill.BackgroundColor3 = Color3_fromRGB_ret30;
            u319.brokenChip.BackgroundColor3 = Color3_fromRGB_ret30;
            u319.brokenLbl.Text = "LOCK";
            u319.brokenChip.Visible = true;
        else
            u319.toughFill.BackgroundColor3 = Color3_fromRGB_ret28;
            u319.brokenChip.Visible = false;
        end;

        local v469;

        if p437 and p437.bossAuraEl ~= nil then
            v469 = p437.bossAuraEl;
        elseif lastState then
            v469 = lastState.bossAuraEl;
        else
            v469 = nil;
        end;

        if typeof(v469) ~= "string" or v469 == "" then
            if typeof(v469) == "number" and v469 > 0 then
                v469 = ElementalReactions.FromId(v469);
            else
                v469 = nil;
            end;
        end;

        local auraIcon = u319.auraIcon;

        if typeof(v469) == "string" and v469 ~= "" then
            auraIcon.Visible = PetUiKit.ApplyIcon(auraIcon, v469);
        else
            auraIcon.Visible = false;
        end;

        for _, v in ipairs(u319.statusFrames) do
            local bit32_btest_ret = bit32.btest(v461, v.def.bit);
            v.frame.Visible = bit32_btest_ret;

            if bit32_btest_ret and v.def.label == "QTM" then
                v.lbl.Text = v463 <= 1 and "QTM" or "Q" .. tostring(v463);
            end;
        end;
    end;

    local function closeCurioModal(p470: boolean?) -- Line: 2961
        -- upvalues: u308 (copy), Frame2 (copy), playerGui (copy), u295 (copy), DialogMotion (ref), u306 (copy), ScreenGui2 (copy), Frame3 (copy), u307 (copy)
        if u308.curioClosing and not p470 then
            return;
        end;

        if not (u308.curioOpen or (Frame2.Visible or u308.curioClosing)) then
            return;
        end;

        local v471 = u308;
        v471.curioSeq = v471.curioSeq + 1;
        local curioSeq = u308.curioSeq;
        u308.curioOpen = false;
        u308.curioOfferSig = "";
        u308.curioInFlight = false;
        u308.draftClock = nil;
        u308.curioDefault = nil;
        table.clear(u308.curioCardActions);
        u308.curioRerollAction = nil;

        if Frame2.Active then
            Frame2.Active = false;
            Frame2.SelectionGroup = false;

            if u308.ownsDialog and playerGui:GetAttribute("DialogVisible") ~= true then
                playerGui:SetAttribute("DialogOpen", nil);
            end;

            u308.ownsDialog = false;
        end;

        if u295.onModalVisibilityChanged then
            u295.onModalVisibilityChanged(false);
        end;

        if p470 ~= true then
            u308.curioClosing = true;
            u306.Interactable = false;
            DialogMotion.Close(u306, {
                shade = Frame2,
                fill = u307
            }, function() -- Line: 2986
                -- upvalues: curioSeq (copy), u308 (ref), Frame2 (ref), ScreenGui2 (ref), Frame3 (ref)
                if curioSeq ~= u308.curioSeq then
                    return;
                end;

                u308.curioClosing = false;
                Frame2.Visible = false;
                ScreenGui2.Enabled = false;

                for _, child in ipairs(Frame3:GetChildren()) do
                    child:Destroy();
                end;
            end);

            return;
        end;

        u308.curioClosing = false;
        DialogMotion.Stop(u306);
        u306.Position = UDim2.fromScale(0.5, 0.5);
        u306.Visible = false;
        Frame2.Visible = false;
        ScreenGui2.Enabled = false;

        for _, child in ipairs(Frame3:GetChildren()) do
            child:Destroy();
        end;
    end;

    local function hideDraft() -- Line: 2995
        -- upvalues: u308 (copy), closeCurioModal (copy)
        if u308.curioOpen and (u308.pendingPick and not u308.curioInFlight) then
            u308.draftHidden = true;
            closeCurioModal();
        end;
    end;

    local function sizeDraft(p472, p473: number, p474: boolean) -- Line: 3002
        -- upvalues: u308 (copy), u306 (copy), DialogMotion (ref), Frame2 (copy), u307 (copy)
        u308.draftSize = p472;
        u308.draftOffset = p473;

        local function applyLayout() -- Line: 3006
            -- upvalues: u306 (ref), u308 (ref)
            u306.Size = u308.draftSize;
            u306.Position = UDim2.new(0.5, 0, 0.5, u308.draftOffset);
        end;

        if not DialogMotion.IsAnimating(u306) then
            u306.Size = u308.draftSize;
            u306.Position = UDim2.new(0.5, 0, 0.5, u308.draftOffset);
        end;

        if p474 then
            DialogMotion.Open(u306, {
                shadeAlpha = 0.48,
                shade = Frame2,
                fill = u307,
                onDone = applyLayout
            });
        end;
    end;

    local function openCurioModal(p475: table, p476: number) -- Line: 3016
        -- upvalues: resolveCurio (ref), closeCurioModal (copy), u308 (copy), Frame2 (copy), setCurioOpenFlag (copy), ScreenGui2 (copy), u306 (copy), Frame3 (copy), DungeonUiScale (ref), sizeDraft (copy), makeLabel (ref), Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref), Color3_fromRGB_ret33 (ref), UserInputService (ref), u4 (ref), u5 (ref), GameConsole (ref), remote (copy), Color3_fromRGB_ret5 (ref), drawCurioIcon (ref), FONT (ref), Color3_new_ret (ref), Color3_fromRGB_ret2 (ref), GameAudio (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret13 (ref), hideDraft (copy), GuiService (ref)
        local v477 = { (tostring(p476)) };
        local v478 = {};

        for _, v in ipairs(p475) do
            local v479 = resolveCurio(v);

            if v479 then
                table.insert(v478, v479);
                local v480 = tostring(v479.id);
                table.insert(v477, v480);
            end;
        end;

        if #v478 == 0 then
            closeCurioModal();

            return;
        end;

        local table_concat_ret = table.concat(v477, "|");

        if u308.curioOpen and (u308.curioOfferSig == table_concat_ret and (u308.pendingPick or not u308.curioInFlight)) then
            return;
        end;

        local v481 = not u308.curioOpen or (not Frame2.Visible or u308.curioClosing);
        local v482 = u308;
        v482.curioSeq = v482.curioSeq + 1;
        local curioSeq = u308.curioSeq;
        u308.curioClosing = false;
        u308.curioOpen = true;
        u308.curioOfferSig = table_concat_ret;
        u308.curioOffers = v478;
        local math_floor_ret = math.floor(p476);
        u308.curioRerolls = math.max(0, math_floor_ret);
        u308.curioInFlight = false;
        table.clear(u308.curioCardActions);
        u308.curioRerollAction = nil;
        setCurioOpenFlag(true);
        ScreenGui2.Enabled = true;
        Frame2.Visible = true;
        u306.Visible = true;
        u306.Interactable = true;

        for _, child in ipairs(Frame3:GetChildren()) do
            child:Destroy();
        end;

        local v483 = DungeonUiScale.View(ScreenGui2);
        local v484 = v483.X <= 0 and 1280 or v483.X;
        local v485 = v483.Y <= 0 and 720 or v483.Y;
        local v486 = v484 < 520;
        local v487 = not v486 and v485 < 440;
        local v488 = not (v486 or v487) and v484 < 960;
        local v489;

        if v486 then
            v489 = math.clamp(v484 - 24, 336, 366);
        elseif v487 then
            v489 = math.clamp(v484 - 28, 560, 740);
        elseif v488 then
            v489 = math.clamp(v484 - 32, 580, 660);
        else
            v489 = math.clamp(v484 - 40, 620, 680);
        end;

        local v490;

        if v486 then
            v490 = math.clamp(v485 - 28, 456, 532);
        elseif v487 then
            v490 = math.clamp(v485 - 16, 308, 336);
        elseif v488 then
            v490 = math.clamp(v485 - 32, 348, 368);
        else
            v490 = math.clamp(v485 - 40, 360, 380);
        end;

        sizeDraft(UDim2.fromOffset(v489, v490), 0, v481);
        local v491 = makeLabel(Frame3, "Head", "CHOOSE AN ELEMENTAL CURIO", v486 and 15 or (v487 and 16 or 18), Color3_fromRGB_ret17, 4, true, true);
        v491.TextXAlignment = Enum.TextXAlignment.Center;
        v491.Position = UDim2.fromOffset(10, v487 and 4 or 8);
        v491.Size = UDim2.new(1, -20, 0, v487 and 20 or 24);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Sub";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = "Pick 1 blessing to empower this run.";
        TextLabel.TextSize = (v486 or v487) and 11 or 12;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = Frame3;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Position = UDim2.fromOffset(10, v487 and 24 or 32);
        TextLabel.Size = UDim2.new(1, -20, 0, 16);
        u308.curioSubLbl = TextLabel;

        if u308.pendingPick then
            u308.curioDefault = v478[1].name;
        end;

        local v492 = v486 and 8 or (v487 and 10 or 12);
        local v493 = v487 and 44 or 54;
        local v494 = v487 and 54 or 60;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Cards";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 4;
        Frame4.Parent = Frame3;
        Frame4.Position = UDim2.fromOffset(v492, v493);
        Frame4.Size = UDim2.new(1, -v492 * 2, 1, -(v493 + v494));
        local u495 = {};

        local function lockInFlight(p496: userdata, p497: string, u498: string) -- Line: 3109
            -- upvalues: u308 (ref), u495 (copy), curioSeq (copy), Color3_fromRGB_ret33 (ref)
            u308.curioInFlight = true;

            for _, v in ipairs(u495) do
                v.btn.Interactable = false;
            end;

            p496.Text = p497;
            task.delay(3, function() -- Line: 3115
                -- upvalues: u308 (ref), curioSeq (ref), u495 (ref), u498 (copy), Color3_fromRGB_ret33 (ref)
                if u308.curioSeq == curioSeq and (u308.curioOpen and u308.curioInFlight) then
                    u308.curioInFlight = false;

                    for _, v in ipairs(u495) do
                        if v.btn.Parent then
                            v.btn.Interactable = v.btn:GetAttribute("WasEnabled") ~= false;
                        end;
                    end;

                    if u308.curioSubLbl and u308.curioSubLbl.Parent then
                        u308.curioSubLbl.Text = u498;
                        u308.curioSubLbl.TextColor3 = Color3_fromRGB_ret33;
                    end;
                end;
            end);
        end;

        local math_min_ret = math.min(3, #v478);
        local TouchEnabled = UserInputService.TouchEnabled;
        local u499 = nil;

        for i = 1, math_min_ret do
            local u500 = v478[i];
            local v501 = u4[string.lower((tostring(u500.rarity or "common")))] or u4.common;
            local string_lower_ret = string.lower((tostring(u500.path or "amplify")));
            local v502 = u5[string_lower_ret] or Color3_fromRGB_ret17;
            local v503 = u500.pathLabel or string.upper(string_lower_ret);
            local v504 = tostring(v503);
            local v505 = TouchEnabled and "Pick" or string.format("[%d] Pick", i);
            local v506 = GameConsole.Box("ImageLabel", Frame4, "Curio_" .. i, v501.fill, 0.06);
            v506:SetAttribute("WinterCap", false);
            v506.ZIndex = 5;
            local ChatFill2 = v506:FindFirstChild("ChatFill");
            ChatFill2.Name = "Fill";
            ChatFill2.ZIndex = 5;
            local v507 = v506;
            local rim = v501.rim;
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "RimBar";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.ZIndex = 6;
            Frame5.Parent = ChatFill2;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = rim;
            local u508 = nil;

            local function doPick() -- Line: 3149
                -- upvalues: curioSeq (copy), u308 (ref), lockInFlight (copy), u508 (ref), remote (ref), u500 (copy)
                if curioSeq ~= u308.curioSeq or u308.curioInFlight then
                    return;
                end;

                lockInFlight(u508, "Picking...", "Server busy. Tap Pick again.");
                remote:FireServer("curioPick", u500.id);
            end;

            local u509;

            if v486 then
                local math_floor_ret2 = math.floor((v490 - 18 - (v493 + v494) - (math_min_ret - 1) * 8) / math_min_ret);
                local math_clamp_ret = math.clamp(math_floor_ret2, 102, 124);
                v507.Position = UDim2.fromOffset(0, (i - 1) * (math_clamp_ret + 8));
                v507.Size = UDim2.new(1, 0, 0, math_clamp_ret);
                Frame5.Position = UDim2.fromOffset(0, 0);
                Frame5.Size = UDim2.new(0, 3, 1, 0);
                local Frame6 = Instance.new("Frame");
                Frame6.Name = "IconWell";
                Frame6.BackgroundTransparency = 1;
                Frame6.BorderSizePixel = 0;
                Frame6.ZIndex = 6;
                Frame6.Parent = ChatFill2;
                Frame6.BackgroundTransparency = 0;
                Frame6.BackgroundColor3 = Color3_fromRGB_ret5;
                Frame6.AnchorPoint = Vector2.new(0, 0.5);
                Frame6.Position = UDim2.new(0, 8, 0.5, 0);
                Frame6.Size = UDim2.fromOffset(44, 44);
                local v510 = drawCurioIcon(Frame6, tonumber(u500.iconIdx) or 0, 32, 7);
                v510.AnchorPoint = Vector2.new(0.5, 0.5);
                v510.Position = UDim2.fromScale(0.5, 0.5);
                local Frame7 = Instance.new("Frame");
                Frame7.Name = "Mid";
                Frame7.BackgroundTransparency = 1;
                Frame7.BorderSizePixel = 0;
                Frame7.ZIndex = 6;
                Frame7.Parent = ChatFill2;
                Frame7.Position = UDim2.fromOffset(58, 4);
                Frame7.Size = UDim2.new(1, -150, 1, -8);
                local rim2 = v501.rim;
                local Frame8 = Instance.new("Frame");
                Frame8.Name = "RarBadge";
                Frame8.BackgroundTransparency = 1;
                Frame8.BorderSizePixel = 0;
                Frame8.ZIndex = 7;
                Frame8.Parent = Frame7;
                Frame8.BackgroundTransparency = 0;
                Frame8.BackgroundColor3 = rim2;
                Frame8.Position = UDim2.fromOffset(0, 0);
                Frame8.Size = UDim2.fromOffset(54, 14);
                local label = v501.label;
                local badgeInk = v501.badgeInk;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "T";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT;
                TextLabel2.Text = label;
                TextLabel2.TextSize = 9;
                TextLabel2.TextColor3 = badgeInk;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.ZIndex = 8;
                TextLabel2.Parent = Frame8;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel2.Size = UDim2.fromScale(1, 1);
                local Frame9 = Instance.new("Frame");
                Frame9.Name = "PathPill";
                Frame9.BackgroundTransparency = 1;
                Frame9.BorderSizePixel = 0;
                Frame9.ZIndex = 7;
                Frame9.Parent = Frame7;
                Frame9.BackgroundTransparency = 0;
                Frame9.BackgroundColor3 = Color3_fromRGB_ret5;
                Frame9.Position = UDim2.fromOffset(58, 0);
                Frame9.Size = UDim2.fromOffset(66, 14);
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "T";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT;
                TextLabel3.Text = v504;
                TextLabel3.TextSize = 9;
                TextLabel3.TextColor3 = v502;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.ZIndex = 8;
                TextLabel3.Parent = Frame9;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel3.Size = UDim2.fromScale(1, 1);
                local v511 = makeLabel(Frame7, "Name", tostring(u500.name or ""), 13, Color3_new_ret, 7, true, true);
                v511.Position = UDim2.fromOffset(0, 17);
                v511.Size = UDim2.new(1, 0, 0, 18);
                v511.TextTruncate = Enum.TextTruncate.AtEnd;
                local v512 = tostring(u500.desc or "");
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Desc";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_SEMI;
                TextLabel4.Text = v512;
                TextLabel4.TextSize = 11;
                TextLabel4.TextColor3 = Color3_fromRGB_ret2;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.ZIndex = 7;
                TextLabel4.Parent = Frame7;
                TextLabel4.TextWrapped = true;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel4.Position = UDim2.fromOffset(0, 36);
                TextLabel4.Size = UDim2.new(1, 0, 1, -36);
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                local _ = v501.pickInk;
                local v513;
                u509, v513 = GameConsole.PixelButton(ChatFill2, "Pick", v501.pickFill);
                u509.Selectable = true;
                u509.ZIndex = 7;
                v513.ZIndex = 8;
                v513.Text = v505;
                v513.FontFace = FONT;
                u509.Activated:Connect(function() -- Line: 478
                    -- upvalues: u509 (copy), GameAudio (ref), doPick (copy)
                    if not u509.Interactable then
                        return;
                    end;

                    GameAudio.Play("Click");
                    doPick();
                end);
                u508 = v513;
                u509.AnchorPoint = Vector2.new(1, 0.5);
                u509.Position = UDim2.new(1, -6, 0.5, 0);
                u509.Size = UDim2.fromOffset(82, 44);
                u508.TextSize = 12;
            else
                local v514 = (v487 or v488) and 10 or 12;
                local v515 = 1 / math_min_ret;
                v507.Size = UDim2.new(v515, -v514, 1, 0);
                v507.Position = UDim2.new((i - 1) * v515, math.floor(v514 / 2), 0, 0);
                Frame5.Position = UDim2.fromOffset(0, 0);
                Frame5.Size = UDim2.new(1, 0, 0, 3);
                local rim2 = v501.rim;
                local Frame6 = Instance.new("Frame");
                Frame6.Name = "RarBadge";
                Frame6.BackgroundTransparency = 1;
                Frame6.BorderSizePixel = 0;
                Frame6.ZIndex = 6;
                Frame6.Parent = ChatFill2;
                Frame6.BackgroundTransparency = 0;
                Frame6.BackgroundColor3 = rim2;
                Frame6.Position = UDim2.fromOffset(6, 7);
                Frame6.Size = UDim2.fromOffset(58, 16);
                local label = v501.label;
                local badgeInk = v501.badgeInk;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "T";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT;
                TextLabel2.Text = label;
                TextLabel2.TextSize = 9;
                TextLabel2.TextColor3 = badgeInk;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.ZIndex = 7;
                TextLabel2.Parent = Frame6;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel2.Size = UDim2.fromScale(1, 1);
                local Frame7 = Instance.new("Frame");
                Frame7.Name = "PathPill";
                Frame7.BackgroundTransparency = 1;
                Frame7.BorderSizePixel = 0;
                Frame7.ZIndex = 6;
                Frame7.Parent = ChatFill2;
                Frame7.BackgroundTransparency = 0;
                Frame7.BackgroundColor3 = Color3_fromRGB_ret5;
                Frame7.AnchorPoint = Vector2.new(1, 0);
                Frame7.Position = UDim2.new(1, -6, 0, 7);
                Frame7.Size = UDim2.fromOffset(72, 16);
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "T";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT;
                TextLabel3.Text = v504;
                TextLabel3.TextSize = 9;
                TextLabel3.TextColor3 = v502;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.ZIndex = 7;
                TextLabel3.Parent = Frame7;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel3.Size = UDim2.fromScale(1, 1);
                local v516 = v487 and 38 or 44;
                local Frame8 = Instance.new("Frame");
                Frame8.Name = "IconWell";
                Frame8.BackgroundTransparency = 1;
                Frame8.BorderSizePixel = 0;
                Frame8.ZIndex = 6;
                Frame8.Parent = ChatFill2;
                Frame8.BackgroundTransparency = 0;
                Frame8.BackgroundColor3 = Color3_fromRGB_ret5;
                Frame8.AnchorPoint = Vector2.new(0.5, 0);
                Frame8.Position = UDim2.new(0.5, 0, 0, v487 and 27 or 30);
                Frame8.Size = UDim2.fromOffset(v516, v516);
                local v517 = drawCurioIcon(Frame8, tonumber(u500.iconIdx) or 0, 32, 7);
                v517.AnchorPoint = Vector2.new(0.5, 0.5);
                v517.Position = UDim2.fromScale(0.5, 0.5);
                local v518 = v487 and 68 or 80;
                local v519 = makeLabel(ChatFill2, "Name", tostring(u500.name or ""), v487 and 12 or 14, Color3_new_ret, 6, true, true);
                v519.TextXAlignment = Enum.TextXAlignment.Center;
                v519.TextTruncate = Enum.TextTruncate.AtEnd;
                v519.Position = UDim2.fromOffset(6, v518);
                v519.Size = UDim2.new(1, -12, 0, 20);
                local v520 = v518 + 21;
                local v521 = tostring(u500.desc or "");
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Desc";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_SEMI;
                TextLabel4.Text = v521;
                TextLabel4.TextSize = v487 and 11 or 12;
                TextLabel4.TextColor3 = Color3_fromRGB_ret2;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.ZIndex = 6;
                TextLabel4.Parent = ChatFill2;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel4.TextWrapped = true;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.Position = UDim2.fromOffset(8, v520);
                TextLabel4.Size = UDim2.new(1, -16, 1, -(v520 + 52));
                local _ = v501.pickInk;
                local v522;
                u509, v522 = GameConsole.PixelButton(ChatFill2, "Pick", v501.pickFill);
                u509.Selectable = true;
                u509.ZIndex = 7;
                v522.ZIndex = 8;
                v522.Text = v505;
                v522.FontFace = FONT;
                u509.Activated:Connect(function() -- Line: 478
                    -- upvalues: u509 (copy), GameAudio (ref), doPick (copy)
                    if not u509.Interactable then
                        return;
                    end;

                    GameAudio.Play("Click");
                    doPick();
                end);
                u508 = v522;
                u509.AnchorPoint = Vector2.new(0.5, 1);
                u509.Position = UDim2.new(0.5, 0, 1, -4);
                u509.Size = UDim2.new(1, -14, 0, 44);
                u508.TextSize = 13;
            end;

            u509.SelectionOrder = i;
            u509:SetAttribute("WasEnabled", true);
            u499 = u499 or u509;
            table.insert(u495, {
                btn = u509,
                lbl = u508
            });
            u308.curioCardActions[i] = doPick;
            local _ = i;
        end;

        local u523 = u308.curioRerolls > 0;
        local v524 = not u523 and "Reroll Used" or string.format(TouchEnabled and "Reroll (%d Free)" or "[R] Reroll (%d Free)", u308.curioRerolls);
        local u525 = nil;

        local function doReroll() -- Line: 3275
            -- upvalues: curioSeq (copy), u308 (ref), u523 (copy), lockInFlight (copy), u525 (ref), remote (ref)
            if curioSeq ~= u308.curioSeq or (not u523 or u308.curioInFlight) then
                return;
            end;

            lockInFlight(u525, "Rerolling...", "Reroll timed out. Try again.");
            remote:FireServer("curioReroll");
        end;

        local v526;

        if u523 then
            v526 = Color3_fromRGB_ret11;
        else
            v526 = Color3_fromRGB_ret13;
        end;

        local u527, v528 = GameConsole.PixelButton(Frame3, "Reroll", v526);
        u527.Selectable = true;
        u527.ZIndex = 6;
        v528.ZIndex = 7;
        v528.Text = v524;
        v528.FontFace = FONT;
        u527.Activated:Connect(function() -- Line: 478
            -- upvalues: u527 (copy), GameAudio (ref), doReroll (copy)
            if not u527.Interactable then
                return;
            end;

            GameAudio.Play("Click");
            doReroll();
        end);
        u525 = v528;
        u527.Interactable = u523;
        u527:SetAttribute("WasEnabled", u523);
        u527.SelectionOrder = 4;
        u527.AnchorPoint = Vector2.new(0.5, 1);
        u527.Position = UDim2.new(0.5, 0, 1, v487 and -4 or -8);
        u527.Size = UDim2.fromOffset(v486 and 180 or 172, 44);
        u525.TextSize = 13;

        if u308.pendingPick then
            local u529 = hideDraft;
            local u530, v531 = GameConsole.PixelButton(Frame3, "Minimize", Color3_fromRGB_ret11);
            u530.Selectable = true;
            u530.ZIndex = 6;
            v531.ZIndex = 7;
            v531.Text = TouchEnabled and "Hide" or "[M] Hide";
            v531.FontFace = FONT;
            u530.Activated:Connect(function() -- Line: 478
                -- upvalues: u530 (copy), GameAudio (ref), u529 (copy)
                if not u530.Interactable then
                    return;
                end;

                GameAudio.Play("Click");
                u529();
            end);
            u530.AnchorPoint = Vector2.new(0, 1);
            u530.Position = UDim2.new(0.5, 36, 1, v487 and -4 or -8);
            u530.Size = UDim2.fromOffset(102, 44);
            u530.SelectionOrder = 5;
            v531.TextSize = 13;
            u527.Position = UDim2.new(0.5, -54, 1, v487 and -4 or -8);
        end;

        table.insert(u495, {
            btn = u527,
            lbl = u525
        });

        if u523 then
            u308.curioRerollAction = doReroll;
        end;

        if UserInputService.GamepadEnabled and u499 then
            pcall(function() -- Line: 3312
                -- upvalues: GuiService (ref), u499 (ref)
                GuiService.SelectedObject = u499;
            end);
        end;
    end;

    local function openBlessing(u532) -- Line: 3316
        -- upvalues: u308 (copy), Frame3 (copy), u306 (copy), setCurioOpenFlag (copy), ScreenGui2 (copy), Frame2 (copy), DelveDomainView (ref), remote (copy), hideDraft (copy), sizeDraft (copy), UserInputService (ref), GuiService (ref)
        local v533 = "blessing|" .. tostring(u532.offer);

        if u308.curioOpen and u308.curioOfferSig == v533 then
            return;
        end;

        local v534 = not u308.curioOpen;
        Frame3:ClearAllChildren();
        u306.Interactable = true;
        u308.curioInFlight = false;
        u308.curioClosing = false;
        u308.curioDefault = nil;
        local v535 = u308;
        v535.curioSeq = v535.curioSeq + 1;
        local curioSeq = u308.curioSeq;
        u308.curioOpen = true;
        u308.curioOfferSig = v533;
        setCurioOpenFlag(true);
        ScreenGui2.Enabled = true;
        Frame2.Visible = true;
        u306.Visible = true;
        local v537 = DelveDomainView.Draft(Frame3, u308.viewSize - Vector2.new(0, u308.topBarH), u532, function(p536) -- Line: 3333
            -- upvalues: u308 (ref), curioSeq (copy), remote (ref), u532 (copy)
            if u308.curioInFlight or curioSeq ~= u308.curioSeq then
                return;
            end;

            u308.curioInFlight = true;
            u308.curioSubLbl.Text = p536 and "Choosing..." or "Redrawing...";

            if p536 then
                remote:FireServer("blessingPick", u532.offer, p536);
            else
                remote:FireServer("blessingReroll", u532.offer);
            end;

            task.delay(3, function() -- Line: 3339
                -- upvalues: curioSeq (ref), u308 (ref)
                if curioSeq == u308.curioSeq and u308.curioInFlight then
                    u308.curioInFlight = false;
                    u308.curioSubLbl.Text = "Try again.";
                end;
            end);
        end, hideDraft);
        sizeDraft(v537.size, math.floor(u308.topBarH / 2), v534);
        u308.curioCardActions = v537.actions;
        u308.curioRerollAction = v537.redraw;
        u308.curioSubLbl = v537.fallback;
        u308.draftClock = v537.clock;

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            GuiService.SelectedObject = v537.first;
        end;
    end;

    local function clearDomains() -- Line: 3356
        -- upvalues: u308 (copy), closeCurioModal (copy), u318 (ref), InventoryChrome (ref)
        if not u308.routes then
            return;
        end;

        closeCurioModal(true);
        u308.routes.root:Destroy();
        u308.routes = nil;
        u308.pendingPick = nil;
        u308.draftHidden = false;
        u308.domainState = nil;
        u318.readyBtn.ImageColor3 = InventoryChrome.ButtonColors.Primary;
    end;

    local function paintDomains(p538: table, p539: number, p540: boolean) -- Line: 3367
        -- upvalues: u308 (copy), u309 (ref), playerGui (copy), closeCurioModal (copy), DelveDomainView (ref), u318 (ref), remote (copy), openBlessing (copy), openCurioModal (copy), UserInputService (ref), GuiService (ref), InventoryChrome (ref)
        local domains = p538.domains;
        local v541 = #domains.hand > 0;
        local v542 = v541 and "Pick blessing" or (p538.curioOffers and #p538.curioOffers > 0 and "Pick Curio" or nil);

        if u308.pendingPick ~= v542 then
            u308.draftHidden = false;
        end;

        u308.pendingPick = v542;
        local v543 = p540 or u309.open;

        if not v543 then
            if playerGui:GetAttribute("WorldMenuOpen") == true or (playerGui:GetAttribute("PhoneChatOpen") == true or playerGui:GetAttribute("DialogVisible") == true) then
                v543 = true;
            else
                v543 = not u308.ownsDialog and playerGui:GetAttribute("DialogOpen") == true;
            end;
        end;

        if u308.routes and (u308.routeSize == u308.viewSize and u308.domainState.ballot == domains.ballot) then
            if u308.domainState ~= domains then
                u308.routes.update(domains);
            end;
        else
            if u308.routes then
                u308.routes.root:Destroy();
                closeCurioModal(true);
            end;

            u308.routes = DelveDomainView.Routes(u318.lobbyBar, u308.viewSize, domains, remote);
            u308.routes.root.Visible = false;
            u308.routeSize = u308.viewSize;
        end;

        local v544 = u308.domainState ~= domains;
        u308.domainState = domains;

        if v542 and not (v543 or (u308.draftHidden or domains.locked)) then
            if v544 or not u308.curioOpen then
                if v541 then
                    openBlessing(domains);
                else
                    if u308.draftClock then
                        closeCurioModal(true);
                    end;

                    openCurioModal(p538.curioOffers, tonumber(p538.curioRerolls) or 0);
                end;
            end;
        else
            closeCurioModal(v543 or domains.locked);
        end;

        local v545 = not v543 and not u308.curioOpen;
        u318.lobbyBar.Visible = v545;

        if v545 and (not u308.routes.root.Visible and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad) then
            u308.routes.root.Visible = true;
            GuiService.SelectedObject = u308.routes.first or u318.readyBtn;
        end;

        u308.routes.root.Visible = v545;
        local v546;

        if v542 then
            v546 = InventoryChrome.ButtonColors.Disabled;
        else
            v546 = InventoryChrome.ButtonColors.Primary;
        end;

        u318.readyBtn.ImageColor3 = v546;

        if v542 then
            u318.readyLbl.Text = v542;
            u318.subLbl.Text = string.format("Pick before Ready · %ds", p539);
        elseif #domains.doors > 0 then
            u318.subLbl.Text = string.format("Vote for a route · %ds", p539);
        end;

        if u308.draftClock then
            u308.draftClock.Text = string.format("%ds", p539);

            return;
        end;

        if u308.curioOpen and (u308.curioDefault and not u308.curioInFlight) then
            u308.curioSubLbl.Text = string.format("Auto-pick %s in %ds", tostring(u308.curioDefault), p539);
        end;
    end;

    local v549 = UserInputService.InputBegan:Connect(function(p547, p548) -- Line: 3422
        -- upvalues: UserInputService (ref), u308 (copy), closeCurioModal (copy), Color3_fromRGB_ret17 (ref), GameAudio (ref)
        if UserInputService:GetFocusedTextBox() ~= nil then
            return;
        end;

        local KeyCode = p547.KeyCode;

        if not u308.curioOpen then
            if not p548 and (u308.objectives and (KeyCode == Enum.KeyCode.J or KeyCode == Enum.KeyCode.ButtonR3)) then
                u308.objectives.claim();
            end;

            if not p548 and (u308.routes and u308.routes.root.Visible) then
                if KeyCode == Enum.KeyCode.One then
                    u308.routes.vote(1);

                    return;
                end;

                if KeyCode == Enum.KeyCode.Two then
                    u308.routes.vote(2);

                    return;
                end;

                if KeyCode == Enum.KeyCode.M then
                    u308.draftHidden = false;
                end;
            end;

            return;
        end;

        if u308.pendingPick and (KeyCode == Enum.KeyCode.ButtonB or KeyCode == Enum.KeyCode.M) then
            if u308.curioOpen and (u308.pendingPick and not u308.curioInFlight) then
                u308.draftHidden = true;
                closeCurioModal();
            end;

            return;
        end;

        if KeyCode == Enum.KeyCode.Escape then
            if not u308.pendingPick and (u308.curioSubLbl and u308.curioSubLbl.Parent) then
                u308.curioSubLbl.Text = "Pick 1 Curio to continue.";
                u308.curioSubLbl.TextColor3 = Color3_fromRGB_ret17;
            end;

            return;
        end;

        if p548 then
            return;
        end;

        if KeyCode == Enum.KeyCode.One and u308.curioCardActions[1] then
            GameAudio.Play("Click");
            u308.curioCardActions[1]();

            return;
        end;

        if KeyCode == Enum.KeyCode.Two and u308.curioCardActions[2] then
            GameAudio.Play("Click");
            u308.curioCardActions[2]();

            return;
        end;

        if KeyCode == Enum.KeyCode.Three and u308.curioCardActions[3] then
            GameAudio.Play("Click");
            u308.curioCardActions[3]();

            return;
        end;

        if KeyCode ~= Enum.KeyCode.Four or not u308.curioCardActions[4] then
            if KeyCode == Enum.KeyCode.R and u308.curioRerollAction then
                GameAudio.Play("Click");
                u308.curioRerollAction();
            end;

            return;
        end;

        GameAudio.Play("Click");
        u308.curioCardActions[4]();
    end);
    table.insert(u308.connections, v549);

    local function clearGift() -- Line: 3470
        -- upvalues: u308 (copy)
        if u308.giftToast then
            u308.giftToast.root:Destroy();
            u308.giftToast = nil;
            u308.layoutKey = "";
        end;
    end;

    local function paintHud(p550: table?, p551: number, p552: boolean?) -- Line: 3478
        -- upvalues: u308 (copy), closeCurioModal (copy), u318 (ref), InventoryChrome (ref), ScreenGui (copy), u322 (ref), u309 (ref), DelveDomainView (ref), player (copy), remote (copy), playerGui (copy), u316 (ref), Color3_fromRGB_ret22 (ref), Color3_fromRGB_ret23 (ref), Color3_fromRGB_ret24 (ref), comma (ref), Color3_fromRGB_ret17 (ref), PetUiKit (ref), GuiService (ref), Color3_fromRGB_ret18 (ref), Color3_fromRGB_ret19 (ref), refreshBuildButton (copy), refreshPopover (copy), ElementalReactions (ref), Color3_fromRGB_ret14 (ref), paintBossInternal (copy), paintPetParty (ref), layoutHud (copy), u297 (copy), Color3_new_ret (ref), Color3_fromRGB_ret26 (ref), Color3_fromRGB_ret25 (ref), Color3_fromRGB_ret5 (ref), DungeonPanel (ref), u319 (ref), paintDomains (copy), Frame (copy), hudStrip (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret8 (ref), makeLabel (ref), Color3_fromRGB_ret33 (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref), Color3_fromRGB_ret6 (ref), u305 (copy), u302 (copy), u301 (copy), u298 (copy)
        u308.lastState = p550;

        if not (p550 and (p550.domains and (p550.phase == "lobby" and (p550.status == "alive" and not p550.domains.locked)))) and u308.routes then
            closeCurioModal(true);
            u308.routes.root:Destroy();
            u308.routes = nil;
            u308.pendingPick = nil;
            u308.draftHidden = false;
            u308.domainState = nil;
            u318.readyBtn.ImageColor3 = InventoryChrome.ButtonColors.Primary;
        end;

        if not p550 or p550.phase == "over" then
            if u308.giftToast then
                u308.giftToast.root:Destroy();
                u308.giftToast = nil;
                u308.layoutKey = "";
            end;

            ScreenGui.Enabled = false;
            u308.petPartyVisible = false;
            u322.root.Visible = false;

            if u309.open then
                u309.open = false;
                u309.card.Visible = false;
                u309.catcher.Visible = false;
            end;

            closeCurioModal(true);

            return;
        end;

        ScreenGui.Enabled = true;
        local v553;

        if u308.focusMode then
            v553 = true;
        else
            local mainHud = u308.mainHud;

            if mainHud == nil or mainHud.Parent == nil then
                v553 = u308.hudHidden;
            else
                v553 = mainHud:GetAttribute("HudHidden") == true;
            end;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();

        if p550.domains and p550.domains.objective then
            if not u308.objectives then
                u308.objectives = DelveDomainView.Track(ScreenGui, player, remote);
            end;

            u308.objectives.paint(p550, ServerTimeNow, p552 == true and true or (u309.open or (playerGui:GetAttribute("DialogOpen") == true and true or playerGui:GetAttribute("WorldMenuOpen") == true)));
        elseif u308.objectives then
            u308.objectives.layer.Visible = false;
        end;

        local v554 = tonumber(p550.hp) or 0;
        local math_max_ret = math.max(0, v554);
        local v555 = tonumber(p550.maxHp) or 1;
        local math_max_ret2 = math.max(1, v555);

        if math_max_ret < u308.lastHp then
            u308.lagHoldUntil = p551 + 0.18;
            u308.hurtFlashUntil = p551 + 0.22;
            u308.hpShakeUntil = p551 + 0.18;
        elseif u308.lastHp < math_max_ret then
            u308.lagHp = math_max_ret;
        end;

        u308.lastHp = math_max_ret;

        if u308.lagHoldUntil <= p551 and math_max_ret < u308.lagHp then
            u308.lagHp = math.max(math_max_ret, u308.lagHp - math_max_ret2 * 1.4 * 0.016);
        end;

        local math_clamp_ret = math.clamp(math_max_ret / math_max_ret2, 0, 1);
        u316.hpFill.Size = UDim2.fromScale(math_clamp_ret, 1);
        u316.hpLag.Size = UDim2.fromScale(math.clamp(u308.lagHp / math_max_ret2, math_clamp_ret, 1), 1);
        local v556;

        if math_clamp_ret > 0.55 then
            v556 = Color3_fromRGB_ret22;
        elseif math_clamp_ret >= 0.25 then
            v556 = Color3_fromRGB_ret23;
        else
            v556 = Color3_fromRGB_ret24;
        end;

        u316.hpFill.BackgroundColor3 = v556;
        u316.hpText.Text = string.format("%d/%d", math_max_ret, math_max_ret2);
        local v557 = tonumber(p550.shield) or 0;
        local math_floor_ret = math.floor(v557);
        local math_max_ret3 = math.max(0, math_floor_ret);
        local v558 = tonumber(p550.shieldMax) or math.max(math_max_ret3, math_max_ret2);
        local math_max_ret4 = math.max(1, v558);

        if math_max_ret3 > 0 then
            u316.shieldBar.Visible = true;
            u316.shieldBar.Size = UDim2.new(math.clamp(math_max_ret3 / math_max_ret4, 0.04, 1), 0, 0, 3);
            u316.shieldChip.Visible = true;
            u316.shieldLbl.Text = "+" .. comma(math_max_ret3);
            u316.shieldChip.Size = UDim2.fromOffset(math.clamp(#u316.shieldLbl.Text * 5 + 10, 32, 52), 12);
        else
            u316.shieldBar.Visible = false;
            u316.shieldChip.Visible = false;
        end;

        u316.livesLbl.Text = string.format("x%d", tonumber(p550.lives) or 0);
        u316.soulsLbl.Text = comma(tonumber(p550.souls) or 0);
        local v559 = (typeof(p550.encoreUntil) ~= "number" or ServerTimeNow >= p550.encoreUntil) and 0 or p550.encoreUntil - ServerTimeNow;
        local v560;

        if typeof(p550.petEl) == "string" and p550.petEl ~= "" then
            v560 = p550.petEl;
        else
            v560 = nil;
        end;

        local v561 = tonumber(p550.petCharge) or 0;
        local math_clamp_ret2 = math.clamp(v561, 0, 100);

        if v559 > 0.1 then
            u316.petWrap.Visible = true;
            u316.petElIcon.Visible = false;
            u316.petLbl.Text = string.format("ENCORE %ds", (math.ceil(v559)));
            u316.petLbl.TextColor3 = Color3_fromRGB_ret17;
        elseif v560 then
            u316.petWrap.Visible = true;
            local petElIcon = u316.petElIcon;

            if typeof(v560) == "string" and v560 ~= "" then
                petElIcon.Visible = PetUiKit.ApplyIcon(petElIcon, v560);
            else
                petElIcon.Visible = false;
            end;

            local v562 = u308.tier == "desktop";

            if math_clamp_ret2 >= 100 then
                u316.petLbl.Text = v562 and "T: BURST" or "BURST!";
                local petLbl = u316.petLbl;
                local v563;

                if GuiService.ReducedMotionEnabled or math.sin(p551 * 6) <= 0 then
                    v563 = Color3_fromRGB_ret18;
                else
                    v563 = Color3_fromRGB_ret17;
                end;

                petLbl.TextColor3 = v563;
            else
                local petLbl = u316.petLbl;
                local v564;

                if v562 then
                    v564 = string.format("T: %d%%", (math.floor(math_clamp_ret2)));
                else
                    v564 = string.format("%d%%", (math.floor(math_clamp_ret2)));
                end;

                petLbl.Text = v564;
                u316.petLbl.TextColor3 = Color3_fromRGB_ret19;
            end;
        else
            u316.petWrap.Visible = false;
        end;

        refreshBuildButton(typeof(p550.curios) ~= "table" and {} or p550.curios, #(typeof(p550.affixes) ~= "table" and {} or p550.affixes));

        if u309.open then
            refreshPopover(p550);
        end;

        local v565 = tonumber(p550.room) or 0;
        local leyline = p550.leyline;
        local v566 = p550.isFrenziedRoom == true;
        local v567 = p550.isAscension == true;

        if v565 > 0 and (typeof(leyline) == "table" and (typeof(leyline.name) == "string" and leyline.name ~= "")) then
            local string_format_ret = string.format("%d|%s|%s|%s", v565, tostring(leyline.key or leyline.name), tostring(v566), (tostring(v567)));

            if u308.lastLeySig ~= string_format_ret then
                u308.lastLeySig = string_format_ret;
                local v568 = tostring(leyline.element or "Quantum");
                local v569 = ElementalReactions.INFO[v568];
                local v570;

                if v566 then
                    v570 = Color3.fromRGB(255, 77, 106);
                elseif v567 then
                    v570 = Color3.fromRGB(255, 184, 74);
                elseif v569 then
                    v570 = v569.color;
                else
                    v570 = Color3_fromRGB_ret14;
                end;

                u318.leyBar.BackgroundColor3 = v570;

                for _, v in ipairs(u318.leyBorders) do
                    v.BackgroundColor3 = v570;
                    v.BackgroundTransparency = 0.32;
                end;

                local leyIcon = u318.leyIcon;

                if typeof(v568) == "string" and v568 ~= "" then
                    leyIcon.Visible = PetUiKit.ApplyIcon(leyIcon, v568);
                else
                    leyIcon.Visible = false;
                end;

                local v571 = tostring(leyline.shortDesc or "");
                local leyLbl = u318.leyLbl;
                local v572;

                if v571 == "" then
                    v572 = leyline.name;
                else
                    v572 = string.format("%s · %s", leyline.name, v571);
                end;

                leyLbl.Text = (v566 and "FRENZIED · " or (v567 and "ASCENSION · " or "")) .. v572;
                u308.leyToastUntil = p551 + 3.2;
                u308.layoutKey = "";
            end;
        elseif v565 == 0 then
            u308.lastLeySig = "";
            u308.leyToastUntil = 0;
        end;

        local domains = p550.domains;

        if domains then
            if p550.domains.giftRoom == v565 then
                domains = p550.phase == "fight";
            else
                domains = false;
            end;
        end;

        if domains and u308.giftBallot ~= p550.domains.ballot then
            if u308.giftToast then
                u308.giftToast.root:Destroy();
                u308.giftToast = nil;
                u308.layoutKey = "";
            end;

            u308.giftBallot = p550.domains.ballot;
            u308.giftUntil = p551 + 5.5;
            u308.leyToastUntil = u308.giftUntil + 3.2;
            u308.giftToast = DelveDomainView.Gift(playerGui);
            u308.layoutKey = "";
        elseif u308.giftToast and (not domains or u308.giftUntil <= p551) and u308.giftToast then
            u308.giftToast.root:Destroy();
            u308.giftToast = nil;
            u308.layoutKey = "";
        end;

        local v573 = not (u308.giftToast or v553);

        if v573 then
            if p550.phase == "fight" then
                v573 = p551 < u308.leyToastUntil;
            else
                v573 = false;
            end;
        end;

        if u318.leyCard.Visible ~= v573 then
            u318.leyCard.Visible = v573;
            u308.layoutKey = "";
        end;

        local v574 = not v553 or p550.phase == "lobby";

        if u318.card.Visible ~= v574 then
            u318.card.Visible = v574;
            u308.layoutKey = "";
        end;

        local v575;

        if p550.phase == "lobby" then
            v575 = p550.shrineAvailable == true;
        else
            v575 = false;
        end;

        u318.shrineBtn.Visible = v575;
        local v576;

        if p550.phase == "lobby" then
            v576 = not p550.domains;

            if not v576 then
                if p550.status == "alive" then
                    v576 = not p550.domains.locked;
                else
                    v576 = false;
                end;
            end;
        else
            v576 = false;
        end;

        u318.lobbyBar.Visible = v576;
        paintBossInternal(u308.bossTick or p550, p551);
        paintPetParty(u322, u308, p550, p551, ServerTimeNow);
        layoutHud(true, v575);
        local v577 = (p551 >= u308.hpShakeUntil or GuiService.ReducedMotionEnabled) and 0 or math.sin(p551 * 80) * 3;
        u316.card.Position = UDim2.fromOffset(u308.leftBaseX + v577, u308.leftBaseY);
        local v578 = 1;

        if p551 < u308.hurtFlashUntil then
            v578 = 0.48 + 0.52 * (1 - (u308.hurtFlashUntil - p551) / 0.22);
        elseif math_clamp_ret > 0 and (math_clamp_ret < 0.25 and p550.phase == "fight") then
            v578 = GuiService.ReducedMotionEnabled and 0.72 or math.sin(p551 * 4) * 0.14 + 0.7;
        end;

        for _, v in ipairs(u297) do
            v.BackgroundTransparency = v578;
        end;

        local v579 = tonumber(p550.rooms) or 4;
        local v580 = tonumber(p550.cleared) or 0;
        local v581 = u308.tier == "desktop";
        local v582;

        if typeof(p550.frenziedRooms) == "table" then
            v582 = p550.frenziedRooms;
        else
            v582 = nil;
        end;

        local v583 = "";

        if v582 then
            for i = 1, v579 do
                local v584;

                if v582[i] == true or v582[tostring(i)] == true then
                    v583 = v583 .. tostring(i);
                    v584 = i;
                else
                    v584 = i;
                end;
            end;
        end;

        local string_format_ret = string.format("%d|%d|%d|%s|%s", v579, v565, v580, u308.tier, v583);

        if u308.pipsSig ~= string_format_ret then
            u308.pipsSig = string_format_ret;

            for _, child in ipairs(u318.pipsRow:GetChildren()) do
                if child:IsA("GuiObject") then
                    child:Destroy();
                end;
            end;

            for i = 1, v579 do
                local v585 = i == v579;
                local v586 = i <= v580;
                local v587 = i == v565;
                local v588;

                if v582 == nil then
                    v588 = false;
                else
                    v588 = v582[i] == true and true or v582[tostring(i)] == true;
                end;

                local v589;

                if v581 then
                    v589 = v585 and 14 or 10;
                else
                    v589 = v585 and 12 or 8;
                end;

                local v590;

                if v587 then
                    v590 = Color3_new_ret;
                elseif v586 then
                    v590 = Color3_fromRGB_ret26;
                elseif v588 then
                    v590 = Color3.fromRGB(255, 77, 106);
                elseif v585 then
                    v590 = Color3_fromRGB_ret17;
                else
                    v590 = Color3.fromRGB(76, 136, 164);
                end;

                local v591;

                if v586 then
                    v591 = Color3_fromRGB_ret25;
                elseif v587 then
                    if v588 then
                        v591 = Color3.fromRGB(224, 52, 82);
                    else
                        v591 = Color3_fromRGB_ret14;
                    end;
                elseif v588 then
                    v591 = Color3.fromRGB(100, 22, 40);
                else
                    v591 = Color3_fromRGB_ret5;
                end;

                local pipsRow = u318.pipsRow;
                local Frame4 = Instance.new("Frame");
                Frame4.Name = "Pip" .. i;
                Frame4.BackgroundTransparency = 1;
                Frame4.BorderSizePixel = 0;
                Frame4.ZIndex = 6;
                Frame4.Parent = pipsRow;
                Frame4.BackgroundTransparency = 0;
                Frame4.BackgroundColor3 = v590;
                Frame4.LayoutOrder = i;
                Frame4.Size = UDim2.fromOffset(v589, v589);
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "In";
                Frame5.BackgroundTransparency = 1;
                Frame5.BorderSizePixel = 0;
                Frame5.ZIndex = 7;
                Frame5.Parent = Frame4;
                Frame5.BackgroundTransparency = 0;
                Frame5.BackgroundColor3 = v591;
                Frame5.Position = UDim2.fromOffset(1, 1);
                Frame5.Size = UDim2.new(1, -2, 1, -2);
                local v592;

                if v585 then
                    local v593 = DungeonPanel.DrawUiIcon(Frame5, "boss", math.max(8, v589 - 2), 8);
                    v593.AnchorPoint = Vector2.new(0.5, 0.5);
                    v593.Position = UDim2.fromScale(0.5, 0.5);
                    v592 = i;
                else
                    v592 = i;
                end;
            end;
        end;

        local v594;

        if typeof(p550.timerEnd) == "number" and (p550.timerEnd > 0 and p550.timerEnd < 1000000000000) then
            local math_ceil_ret = math.ceil(p550.timerEnd - ServerTimeNow);
            v594 = math.max(0, math_ceil_ret);
        else
            v594 = 0;
        end;

        local v595 = tonumber(p550.surgeStacks) or 0;
        local v596;

        if p550.phase == "fight" and p550.activeEvent ~= "vault" then
            v596 = v595 > 0;
        else
            v596 = false;
        end;

        local subLbl = u318.subLbl;
        local v597;

        if v596 then
            if v595 >= 3 then
                v597 = Color3.fromRGB(255, 130, 148);
            else
                v597 = Color3.fromRGB(255, 206, 120);
            end;
        elseif p550.isFrenziedRoom == true and p550.phase == "fight" then
            v597 = Color3.fromRGB(255, 148, 164);
        else
            v597 = Color3_new_ret;
        end;

        subLbl.TextColor3 = v597;

        if p550.phase == "lobby" then
            local v598;

            if p550.isAscension == true then
                v598 = "TRIAL";
            elseif p550.ranked == true and (typeof(p550.cwCode) == "string" and p550.cwCode ~= "") then
                v598 = p550.cwCode;
            else
                v598 = tostring(p550.difficulty or "Glimmer");
            end;

            if v581 then
                u318.subLbl.Text = string.format("Lobby · R%d/%d (%ds) · %s", v580 + 1, v579, v594, v598);
            else
                u318.subLbl.Text = string.format("Lobby · R%d (%ds) · %s", v580 + 1, v594, v598);
            end;
        elseif p550.phase == "cleared" then
            u318.subLbl.Text = string.format("R%d Clear · %ds", v565, v594);
        elseif p550.phase == "fight" and (p550.domains and (p550.domains.kind == "reward" and ServerTimeNow < p550.domains.cacheEnds)) then
            local math_ceil_ret = math.ceil(p550.domains.cacheEnds - ServerTimeNow);
            u318.subLbl.Text = string.format("Caches %d/4 · %ds", p550.domains.cacheCount, math_ceil_ret);
            u318.subLbl.TextColor3 = Color3_fromRGB_ret17;
        elseif p550.phase == "fight" and (p550.domains and p550.domains.objective) then
            local objective = p550.domains.objective;
            local v599;

            if objective.kind == "bell" then
                v599 = "Strike high bell";
            elseif objective.kind == "conduit" then
                v599 = ServerTimeNow >= objective.ends and "Land on pads" or "Link " .. math.ceil(objective.ends - ServerTimeNow) .. "s";
            else
                v599 = objective.kind == "respite" and "Heal at light" or "Borrowed Light";
            end;

            u318.subLbl.Text = string.format("%s · %d left", v599, tonumber(p550.left) or 0);
            u318.subLbl.TextColor3 = Color3_fromRGB_ret17;
        elseif p550.activeEvent == "vault" then
            local v600;

            if typeof(p550.eventTimerEnd) == "number" and p550.eventTimerEnd > 0 then
                local math_ceil_ret = math.ceil(p550.eventTimerEnd - ServerTimeNow);
                v600 = math.max(0, math_ceil_ret);
            else
                v600 = 0;
            end;

            u318.subLbl.Text = string.format("VAULT %ds · %d/4", v600, tonumber(p550.vaultSmashed) or 0);
        elseif p550.activeEvent == "ambush" then
            local subLbl2 = u318.subLbl;
            local v601;

            if v596 then
                v601 = string.format("SURGE x%d · AMBUSH · %d", v595, tonumber(p550.left) or 0);
            else
                v601 = string.format("AMBUSH 2x · %d left", tonumber(p550.left) or 0);
            end;

            subLbl2.Text = v601;
        elseif u319.card.Visible then
            u318.subLbl.Text = string.format("R%d/%d · Boss", v565, v579);
        elseif v596 then
            u318.subLbl.Text = string.format("SURGE x%d · %d left", v595, tonumber(p550.left) or 0);
        else
            u318.subLbl.Text = string.format("R%d/%d · W%d/%d · %d left", v565, v579, tonumber(p550.wave) or 0, tonumber(p550.waves) or 0, tonumber(p550.left) or 0);
        end;

        u318.readyLbl.Text = p550.ready and "Ready!" or "Ready";

        if p550.domains and u318.lobbyBar.Visible then
            paintDomains(p550, v594, p552 == true);
        end;

        Frame.Visible = not v553;
        local v602 = p550.party or {};

        if not v553 then
            local v603 = {
                tostring(p550.phase),
                tostring(u308.partyRowW),
                tostring(u308.partyRowH),
                u308.tier
            };

            if #v602 > 1 then
                for _, v in ipairs(v602) do
                    if v.userId ~= player.UserId then
                        local string_format = string.format;
                        local v604 = tostring(v.userId);
                        local v605 = tostring(v.name);
                        local v606 = tostring(v.status);
                        local v607 = tonumber(v.hp) or 0;
                        local v608 = tonumber(v.maxHp) or 1;
                        local v609 = tonumber(v.downedLeft) or 0;
                        local v610 = tostring(v.ready);
                        local v611 = tonumber(v.reviveProg) or 0;
                        table.insert(v603, string_format("%s:%s:%s:%d/%d:%d:%s:%.2f", v604, v605, v606, v607, v608, v609, v610, v611));
                    end;
                end;
            end;

            local table_concat_ret = table.concat(v603, "|");

            if u308.partySig ~= table_concat_ret then
                u308.partySig = table_concat_ret;

                for _, child in ipairs(Frame:GetChildren()) do
                    child:Destroy();
                end;

                if #v602 > 1 then
                    local v612 = 0;

                    for _, v in ipairs(v602) do
                        if v.userId ~= player.UserId then
                            local v613 = hudStrip(Frame, "PM_" .. v.userId, Color3_fromRGB_ret7, 0.4, Color3_fromRGB_ret8, 0.62, 5);
                            v613.Position = UDim2.fromOffset(0, v612);
                            v613.Size = UDim2.fromOffset(u308.partyRowW, u308.partyRowH);
                            local v614 = makeLabel(v613, "N", tostring(v.name), 10, Color3_new_ret, 6, true, true);
                            v614.Position = UDim2.fromOffset(5, 1);
                            v614.Size = UDim2.new(1, -56, 0, 12);
                            v614.TextTruncate = Enum.TextTruncate.AtEnd;
                            local v615;

                            if v.status == "downed" then
                                v615 = string.format("DOWN %ds", tonumber(v.downedLeft) or 0);
                            else
                                v615 = v.status == "dead" and "DEAD" or (p550.phase == "lobby" and v.ready and "RDY" or string.format("%d", tonumber(v.hp) or 0));
                            end;

                            local v616;

                            if v.status == "downed" or v.status == "dead" then
                                v616 = Color3_fromRGB_ret33;
                            elseif v.ready then
                                v616 = Color3_fromRGB_ret26;
                            else
                                v616 = Color3_fromRGB_ret;
                            end;

                            local TextLabel = Instance.new("TextLabel");
                            TextLabel.Name = "S";
                            TextLabel.BackgroundTransparency = 1;
                            TextLabel.FontFace = FONT_SEMI;
                            TextLabel.Text = v615;
                            TextLabel.TextSize = 9;
                            TextLabel.TextColor3 = v616;
                            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                            TextLabel.TextStrokeTransparency = 1;
                            TextLabel.ZIndex = 6;
                            TextLabel.Parent = v613;
                            TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
                            TextLabel.Position = UDim2.new(1, -52, 0, 1);
                            TextLabel.Size = UDim2.fromOffset(47, 12);
                            local Frame4 = Instance.new("Frame");
                            Frame4.Name = "T";
                            Frame4.BackgroundTransparency = 1;
                            Frame4.BorderSizePixel = 0;
                            Frame4.ZIndex = 6;
                            Frame4.Parent = v613;
                            Frame4.BackgroundTransparency = 0;
                            Frame4.BackgroundColor3 = Color3_fromRGB_ret6;
                            Frame4.Position = UDim2.fromOffset(5, u308.partyRowH - 6);
                            Frame4.Size = UDim2.new(1, -10, 0, 4);
                            local v617;

                            if v.status == "downed" then
                                v617 = Color3_fromRGB_ret17;
                            else
                                v617 = Color3_fromRGB_ret25;
                            end;

                            local Frame5 = Instance.new("Frame");
                            Frame5.Name = "F";
                            Frame5.BackgroundTransparency = 1;
                            Frame5.BorderSizePixel = 0;
                            Frame5.ZIndex = 7;
                            Frame5.Parent = Frame4;
                            Frame5.BackgroundTransparency = 0;
                            Frame5.BackgroundColor3 = v617;
                            local v618;

                            if v.status == "downed" then
                                v618 = tonumber(v.reviveProg) or 0;
                            else
                                local v619 = tonumber(v.hp) or 0;
                                local v620 = tonumber(v.maxHp) or 1;
                                local v621 = v619 / math.max(1, v620);
                                v618 = math.clamp(v621, 0, 1);
                            end;

                            Frame5.Size = UDim2.fromScale(v618, 1);
                            v612 = v612 + (u308.partyRowH + 3);
                        end;
                    end;
                end;
            end;
        end;

        if u308.lastClearedRoom < v580 and p550.phase == "cleared" then
            u308.lastClearedRoom = v580;
            u308.clearText = string.format("Room %d cleared!", v580);
            u305.TextColor3 = Color3_fromRGB_ret17;
            local v622 = Color3_fromRGB_ret17;

            for _, v in ipairs(u302) do
                v.BackgroundColor3 = v622;
                v.BackgroundTransparency = 0.25;
            end;

            u308.clearUntil = p551 + 2.4;
        elseif v580 == 0 then
            u308.lastClearedRoom = 0;
        end;

        u301.Visible = p551 < u308.clearUntil;

        if u301.Visible then
            u305.Text = u308.clearText;
        end;

        u298.Visible = not v553 and p551 < u308.noticeUntil;
    end;

    return {
        Gui = ScreenGui,
        CurioGui = ScreenGui2,

        Layout = function(p623: any, p624: boolean, p625: boolean) -- Line: 3831, Name: Layout
            -- upvalues: layoutHud (copy)
            layoutHud(p624, p625);
        end,

        Paint = function(p626: any, p627: table?, p628: number, p629: boolean?) -- Line: 3834, Name: Paint
            -- upvalues: paintHud (copy)
            paintHud(p627, p628, p629);
        end,

        PaintBoss = function(p630: any, p631: table?, p632: number) -- Line: 3837, Name: PaintBoss
            -- upvalues: u308 (copy), paintBossInternal (copy)
            u308.bossTick = p631;
            paintBossInternal(p631 or u308.lastState, p632);
        end,

        ShowNotice = function(p633: any, p634: string, p635: boolean?) -- Line: 3841, Name: ShowNotice
            -- upvalues: u300 (copy), Color3_fromRGB_ret32 (ref), Color3_fromRGB_ret33 (ref), Color3_fromRGB_ret31 (ref), u299 (copy), Color3_fromRGB_ret25 (ref), Color3_fromRGB_ret24 (ref), Color3_fromRGB_ret8 (ref), u308 (copy), u298 (copy), ScreenGui (copy)
            u300.Text = p634;
            local v636;

            if p635 == true then
                v636 = Color3_fromRGB_ret32;
            elseif p635 == false then
                v636 = Color3_fromRGB_ret33;
            else
                v636 = Color3_fromRGB_ret31;
            end;

            u300.TextColor3 = v636;
            local v637;

            if p635 == true then
                v637 = Color3_fromRGB_ret25;
            elseif p635 == false then
                v637 = Color3_fromRGB_ret24;
            else
                v637 = Color3_fromRGB_ret8;
            end;

            for _, v in ipairs(u299) do
                v.BackgroundColor3 = v637;
                v.BackgroundTransparency = 0.45;
            end;

            u308.noticeUntil = os.clock() + 2.8;
            local Enabled = ScreenGui.Enabled;

            if Enabled then
                local v638;

                if u308.focusMode then
                    v638 = true;
                else
                    local mainHud = u308.mainHud;

                    if mainHud == nil or mainHud.Parent == nil then
                        v638 = u308.hudHidden;
                    else
                        v638 = mainHud:GetAttribute("HudHidden") == true;
                    end;
                end;

                Enabled = not v638;
            end;

            u298.Visible = Enabled;
        end,

        ShowClearBanner = function(p639: any, p640: string, p641, p642: number?) -- Line: 3849, Name: ShowClearBanner
            -- upvalues: Color3_fromRGB_ret17 (ref), u308 (copy), u305 (copy), u302 (copy), u301 (copy), ScreenGui (copy)
            local v643 = p641 or Color3_fromRGB_ret17;
            u308.clearText = p640;
            u305.Text = p640;
            u305.TextColor3 = v643;

            for _, v in ipairs(u302) do
                v.BackgroundColor3 = v643;
                v.BackgroundTransparency = 0.25;
            end;

            u308.clearUntil = os.clock() + (p642 or 2.6);
            u301.Visible = ScreenGui.Enabled;
        end,

        FlashHurt = function(p644: any, p645: number?) -- Line: 3858, Name: FlashHurt
            -- upvalues: u308 (copy)
            local v646 = p645 or os.clock();
            u308.hurtFlashUntil = math.max(u308.hurtFlashUntil, v646 + 0.22);
            u308.hpShakeUntil = math.max(u308.hpShakeUntil, v646 + 0.18);
        end,

        OpenCurioModal = function(p647: any, p648: table, p649: number) -- Line: 3863, Name: OpenCurioModal
            -- upvalues: openCurioModal (copy)
            openCurioModal(p648, p649);
        end,

        CloseCurioModal = function(p650: any, p651: boolean?) -- Line: 3866, Name: CloseCurioModal
            -- upvalues: closeCurioModal (copy)
            closeCurioModal(p651);
        end,

        IsCurioOpen = function(p652) -- Line: 3869, Name: IsCurioOpen
            -- upvalues: u308 (copy)
            return u308.curioOpen;
        end,

        IsPopoverOpen = function(p653) -- Line: 3872, Name: IsPopoverOpen
            -- upvalues: u309 (ref)
            return u309.open;
        end,

        TogglePopover = function(p654) -- Line: 3875, Name: TogglePopover
            -- upvalues: u308 (copy), u309 (ref), refreshPopover (copy)
            if not u308.curioOpen then
                u309.open = not u309.open;
                u309.card.Visible = u309.open;
                u309.catcher.Visible = u309.open;
            end;

            if u309.open and u308.lastState then
                refreshPopover(u308.lastState);
            end;
        end,

        ClosePopover = function(p655) -- Line: 3881, Name: ClosePopover
            -- upvalues: u309 (ref)
            if not u309.open then
                return;
            end;

            u309.open = false;
            u309.card.Visible = false;
            u309.catcher.Visible = false;
        end,

        IsFocusMode = function(p656) -- Line: 3884, Name: IsFocusMode
            -- upvalues: u308 (copy)
            if u308.focusMode then
                return true;
            end;

            local mainHud = u308.mainHud;

            if mainHud == nil or mainHud.Parent == nil then
                return u308.hudHidden;
            end;

            return mainHud:GetAttribute("HudHidden") == true;
        end,

        SetFocusMode = function(p657: any, p658: boolean) -- Line: 3887, Name: SetFocusMode
            -- upvalues: u308 (copy), syncFocusVisuals (copy)
            if u308.focusMode == p658 then
                return;
            end;

            u308.focusMode = p658;
            syncFocusVisuals();
        end,

        ToggleFocus = function(p659) -- Line: 3890, Name: ToggleFocus
            -- upvalues: u308 (copy), syncFocusVisuals (copy)
            local v660 = not u308.focusMode;

            if u308.focusMode == v660 then
                return;
            end;

            u308.focusMode = v660;
            syncFocusVisuals();
        end,

        SetPetCallbacks = function(p661: any, p662: function, p663: function, p664: function) -- Line: 3893, Name: SetPetCallbacks
            -- upvalues: u308 (copy)
            u308.onPetSwap = p662;
            u308.onPetSkill = p663;
            u308.onPetBurst = p664;
        end,

        UpdatePetReactions = function(p665: any, p666: table?) -- Line: 3898, Name: UpdatePetReactions
            -- upvalues: u308 (copy), paintPetParty (ref), u322 (ref)
            u308.petReactions = p666 or {};

            if u308.petPartyVisible and u308.lastState then
                paintPetParty(u322, u308, u308.lastState, os.clock(), workspace:GetServerTimeNow());
            end;
        end,

        SetVisible = function(p667: any, p668: boolean) -- Line: 3904, Name: SetVisible
            -- upvalues: ScreenGui (copy), u308 (copy), closeCurioModal (copy), u318 (ref), InventoryChrome (ref), u309 (ref), u319 (ref), u322 (ref), u298 (copy), u301 (copy)
            ScreenGui.Enabled = p668;

            if not p668 then
                if u308.routes then
                    closeCurioModal(true);
                    u308.routes.root:Destroy();
                    u308.routes = nil;
                    u308.pendingPick = nil;
                    u308.draftHidden = false;
                    u308.domainState = nil;
                    u318.readyBtn.ImageColor3 = InventoryChrome.ButtonColors.Primary;
                end;

                if u309.open then
                    u309.open = false;
                    u309.card.Visible = false;
                    u309.catcher.Visible = false;
                end;

                u308.bossTick = nil;
                u319.lastHp = 0;
                u319.lagHp = 0;
                u308.noticeUntil = 0;
                u308.clearUntil = 0;

                if u308.giftToast then
                    u308.giftToast.root:Destroy();
                    u308.giftToast = nil;
                    u308.layoutKey = "";
                end;

                u308.leyToastUntil = 0;
                u308.lastLeySig = "";
                u308.petPartyVisible = false;
                u308.petTeamCount = 0;
                u308.petTeam = nil;
                u308.petReactions = {};
                u322.root.Visible = false;
                u298.Visible = false;
                u301.Visible = false;
                u318.leyCard.Visible = false;
            end;
        end,

        Destroy = function(p669) -- Line: 3927, Name: Destroy
            -- upvalues: u308 (copy), closeCurioModal (copy), u318 (ref), InventoryChrome (ref), u322 (ref), ItemTint (ref), DialogMotion (ref), u306 (copy), ScreenGui (copy), ScreenGui2 (copy)
            if u308.giftToast then
                u308.giftToast.root:Destroy();
                u308.giftToast = nil;
                u308.layoutKey = "";
            end;

            if u308.routes then
                closeCurioModal(true);
                u308.routes.root:Destroy();
                u308.routes = nil;
                u308.pendingPick = nil;
                u308.draftHidden = false;
                u308.domainState = nil;
                u318.readyBtn.ImageColor3 = InventoryChrome.ButtonColors.Primary;
            end;

            if u308.mainHudConn then
                u308.mainHudConn:Disconnect();
                u308.mainHudConn = nil;
            end;

            for _, v in ipairs(u308.connections) do
                v:Disconnect();
            end;

            table.clear(u308.connections);

            for _, v in ipairs(u322.slots) do
                ItemTint.ClearAnim(v.portrait);
            end;

            DialogMotion.Stop(u306);
            ScreenGui:Destroy();
            ScreenGui2:Destroy();
        end
    };
end;

return u1;