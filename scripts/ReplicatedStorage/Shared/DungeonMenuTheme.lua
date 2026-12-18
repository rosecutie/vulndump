-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DungeonConfig = require(script_Parent.DungeonConfig);
local ElementalReactions = require(script_Parent.ElementalReactions);
local GameAudio = require(script_Parent.GameAudio);
local PetMenuTheme = require(script_Parent.PetMenuTheme);
local PetSprites = require(script_Parent.PetSprites);
local DungeonUiScale = require(script_Parent.DungeonUiScale);
local PetUiKit = require(script_Parent.PetUiKit);
local StarlightChrome = require(script_Parent.StarlightChrome);
local u1 = {
    FONT_HEAD = InventoryChrome.FONT,
    FONT_SEMI = InventoryChrome.FONT_SEMI,
    FONT_BODY = InventoryChrome.FONT_MEDIUM,
    WHITE = Color3.fromRGB(246, 250, 254),
    MUTED = Color3.fromRGB(182, 212, 232),
    DIM = Color3.fromRGB(130, 162, 184),
    DARK_INK = Color3.fromRGB(14, 20, 34),
    VIOLET_INK = Color3.fromRGB(22, 12, 40),
    EMERALD_INK = Color3.fromRGB(10, 34, 24),
    SURFACE = Color3.fromRGB(20, 34, 60),
    SURFACE_DEEP = Color3.fromRGB(13, 23, 42),
    WELL = Color3.fromRGB(16, 30, 52),
    INSET = Color3.fromRGB(11, 21, 38),
    TRACK = Color3.fromRGB(7, 14, 26),
    LINE = Color3.fromRGB(122, 168, 212),
    KEY_IDLE = Color3.fromRGB(34, 58, 92),
    KEY_HOVER = Color3.fromRGB(48, 80, 122),
    KEY_ACTIVE = Color3.fromRGB(98, 152, 204),
    KEY_DIM = Color3.fromRGB(32, 46, 64),
    KEY_HERO = Color3.fromRGB(246, 238, 216),
    KEY_GOLD = Color3.fromRGB(126, 94, 34),
    KEY_CRIMSON = Color3.fromRGB(214, 54, 82),
    KEY_VIOLET = Color3.fromRGB(162, 114, 248),
    KEY_EMERALD = Color3.fromRGB(76, 194, 134),
    GOLD = Color3.fromRGB(255, 210, 112),
    GOLD_SOFT = Color3.fromRGB(238, 188, 92),
    VIOLET = Color3.fromRGB(178, 132, 255),
    EMERALD = Color3.fromRGB(88, 212, 148),
    CRIMSON = Color3.fromRGB(255, 86, 112),
    FROST = Color3.fromRGB(142, 218, 248),
    ERROR_TEXT = Color3.fromRGB(255, 164, 154),
    FREE_PILL = Color3.fromRGB(18, 112, 68),
    PREV_BADGE_BG = Color3.fromRGB(42, 24, 72),
    PREV_BADGE_INK = Color3.fromRGB(228, 202, 255),
    ROW_ME_BG = Color3.fromRGB(28, 66, 102)
};
local u2 = AssetImages.Get("dungeon_curio_icons.png");

function u1.Moving() -- Line: 96
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

function u1.Measure(p3: userdata) -- Line: 100
    -- upvalues: PetMenuTheme (copy), DungeonUiScale (copy)
    local v4 = PetMenuTheme.Measure(p3, DungeonUiScale.Of(p3));
    local math_max_ret = math.max(200, v4.sh - v4.band);
    local v5 = v4.tier == "phonePortrait";
    local v6 = v4.tier == "phoneLandscape";
    local v7 = math_max_ret < 420;
    local v8 = v4.compact and 6 or 14;
    local math_max_ret2 = math.max(280, v4.sw - v8 * 2);
    local math_max_ret3 = math.max(180, math_max_ret - v8 * 2);

    return {
        view = v4.view,
        sx = v4.sx,
        sy = v4.sy,
        sw = v4.sw,
        sh = v4.sh,
        band = v4.band,
        room = math_max_ret,
        tier = v4.tier,
        portrait = v5,
        landscape = v6,
        compact = v4.compact,
        compactH = v7,
        margin = v8,
        innerW = math_max_ret2,
        innerH = math_max_ret3,
        headerH = (v7 or v5) and 46 or 52
    };
end;

function u1.Comma(p9: number) -- Line: 130
    local math_max_ret = math.max(0, p9);
    local math_floor_ret = math.floor(math_max_ret);
    local v10 = tostring(math_floor_ret);
    local v11;

    repeat
        v10, v11 = string.gsub(v10, "^(-?%d+)(%d%d%d)", "%1,%2");
    until v11 == 0;

    return v10;
end;

function u1.ClockText(p12: number) -- Line: 139
    local math_floor_ret = math.floor(p12);
    local math_max_ret = math.max(0, math_floor_ret);

    return string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
end;

function u1.DurationText(p13: number) -- Line: 144
    local math_floor_ret = math.floor(p13);
    local math_max_ret = math.max(0, math_floor_ret);
    local v14 = math_max_ret // 86400;
    local v15 = math_max_ret % 86400 // 3600;
    local v16 = math_max_ret % 3600 // 60;

    if v14 > 0 then
        return string.format("%dd %dh", v14, v15);
    end;

    if v15 > 0 then
        return string.format("%dh %dm", v15, v16);
    end;

    return string.format("%dm %02ds", v16, math_max_ret % 60);
end;

function u1.FormatCountdown(p17: number) -- Line: 157
    local math_floor_ret = math.floor(p17);
    local math_max_ret = math.max(0, math_floor_ret);

    if math_max_ret <= 0 then
        return "Rolling over...";
    end;

    local v18 = math_max_ret // 86400;
    local v19 = math_max_ret % 86400 // 3600;
    local v20 = math_max_ret % 3600 // 60;

    if v18 > 0 then
        return string.format("%dd %dh %dm", v18, v19, v20);
    end;

    return string.format("%dh %dm %02ds", v19, v20, math_max_ret % 60);
end;

function u1.FormatShortPts(p21: number) -- Line: 172
    if p21 >= 1000 then
        local string_format_ret = string.format("%.1fk", p21 / 1000);

        return string.gsub(string_format_ret, "%.0k$", "k");
    end;

    local math_floor_ret = math.floor(p21);
    local math_max_ret = math.max(0, math_floor_ret);

    return tostring(math_max_ret);
end;

function u1.AaInkForFill(p22) -- Line: 180
    -- upvalues: u1 (copy)
    if p22.R * 0.299 + p22.G * 0.587 + p22.B * 0.114 > 0.36 then
        return u1.DARK_INK;
    end;

    return u1.WHITE;
end;

function u1.GradeOf(p23: boolean, p24: number, p25: number, p26: string) -- Line: 185
    -- upvalues: u1 (copy)
    local v27 = typeof(p25) ~= "number" and 0 or p25;
    local math_floor_ret = math.floor(v27);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 100);
    local v28 = typeof(p24) ~= "number" and 0 or p24;
    local math_floor_ret2 = math.floor(v28);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 3);

    if not p23 then
        if math_clamp_ret >= 20 then
            return "B", u1.FROST;
        end;

        return "D", u1.CRIMSON;
    end;

    if math_clamp_ret2 >= 3 or p26 == "chill" and math_clamp_ret >= 80 then
        return "SSS", u1.GOLD;
    end;

    if math_clamp_ret2 == 2 or p26 == "chill" and math_clamp_ret >= 50 then
        return "S", u1.VIOLET;
    end;

    return "A", u1.EMERALD;
end;

function u1.Blank(p29: userdata, p30: string, p31: number?) -- Line: 204
    local Frame = Instance.new("Frame");
    Frame.Name = p30;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p31 or 5;
    Frame.Parent = p29;

    return Frame;
end;

function u1.Solid(p32: userdata, p33: string, p34, p35: number?, p36: number?) -- Line: 214
    -- upvalues: u1 (copy)
    local v37 = u1.Blank(p32, p33, p35);
    v37.BackgroundColor3 = p34;
    v37.BackgroundTransparency = p36 or 0;

    return v37;
end;

function u1.Hairline(p38: userdata, p39: string, p40, p41: number?, p42: number?) -- Line: 221
    -- upvalues: u1 (copy)
    return u1.Solid(p38, p39, p40 or u1.LINE, p42 or 7, p41 or 0.72);
end;

function u1.Label(p43: userdata, p44: string, p45: string, p46: number, p47, p48: number?, p49: string?) -- Line: 225
    -- upvalues: u1 (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p44;
    TextLabel.BackgroundTransparency = 1;
    local v50;

    if p49 == "body" then
        v50 = u1.FONT_BODY;
    elseif p49 == "card" or p49 == "num" then
        v50 = u1.FONT_SEMI;
    else
        v50 = u1.FONT_HEAD;
    end;

    TextLabel.FontFace = v50;
    TextLabel.Text = p45;
    TextLabel.TextSize = p46;
    TextLabel.TextColor3 = p47;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = p48 or 8;
    TextLabel.Parent = p43;

    if p49 == "title" then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

function u1.Panel(p51: userdata, p52: string, p53, p54: number?, p55: number?) -- Line: 255
    -- upvalues: u1 (copy), PetMenuTheme (copy)
    local v56 = u1.Blank(p51, p52, p54 or 5);
    PetMenuTheme.Sliced(v56, "Chrome", PetMenuTheme.CHROME.panel, PetMenuTheme.PANEL_SLICE, p54 or 5, p53 or u1.SURFACE).ImageTransparency = p55 or 0.04;

    return v56;
end;

function u1.Tile(p57: userdata, p58: string, p59, p60: number?, p61: number?) -- Line: 263
    -- upvalues: u1 (copy), PetMenuTheme (copy)
    local v62 = u1.Blank(p57, p58, p60 or 6);
    PetMenuTheme.Sliced(v62, "TileChrome", PetMenuTheme.CHROME.tile, PetMenuTheme.TILE_SLICE, p60 or 6, p59 or u1.INSET).ImageTransparency = p61 or 0.06;

    return v62;
end;

function u1.StarBox(p63: userdata, p64: string, p65: any, p66, p67: number?, p68: number?) -- Line: 271
    -- upvalues: StarlightChrome (copy)
    local v69 = StarlightChrome.Box("ImageLabel", p63, p64, p65, p66, p68 or 0.05);
    v69:SetAttribute("WinterCap", false);
    v69.ZIndex = p67 or 6;
    local ChatFill = v69:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = p67 or 6;
    end;

    return v69, ChatFill;
end;

function u1.Key(p70: userdata, p71: string, p72: string, p73, p74, p75: number, u76: function) -- Line: 283
    -- upvalues: AssetImages (copy), PetMenuTheme (copy), u1 (copy), InventoryChrome (copy), GameAudio (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p71;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.AutoButtonColor = false;
    ImageButton.Selectable = true;
    ImageButton.Image = AssetImages.Get(PetMenuTheme.CHROME.btn);
    local v77;

    if p73 == u1.KEY_ACTIVE then
        v77 = InventoryChrome.ButtonColors.Primary;
    elseif p73 == u1.KEY_DIM then
        v77 = InventoryChrome.ButtonColors.Disabled;
    else
        v77 = InventoryChrome.ButtonTint(p73);
    end;

    ImageButton.ImageColor3 = v77;
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.ScaleType = Enum.ScaleType.Slice;
    ImageButton.SliceCenter = PetMenuTheme.BTN_SLICE;
    ImageButton.SliceScale = PetMenuTheme.SLICE_SCALE;
    ImageButton.ZIndex = p75;
    ImageButton.Parent = p70;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Caption";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = u1.FONT_HEAD;
    TextLabel.Text = p72;
    TextLabel.TextSize = 13;
    TextLabel.TextColor3 = InventoryChrome.ButtonColors.Text;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.Position = UDim2.fromOffset(6, 0);
    TextLabel.Size = UDim2.new(1, -(12 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
    TextLabel.ZIndex = p75 + 1;
    TextLabel.Parent = ImageButton;
    InventoryChrome.Shadow(TextLabel);
    local u78 = AssetImages.Get(PetMenuTheme.CHROME.btn);
    local u79 = AssetImages.Get(PetMenuTheme.CHROME.btnDown);
    ImageButton.MouseButton1Down:Connect(function() -- Line: 326
        -- upvalues: ImageButton (copy), u79 (copy)
        if not ImageButton.Interactable then
            return;
        end;

        ImageButton.Image = u79;
    end);
    ImageButton.MouseButton1Up:Connect(function() -- Line: 330
        -- upvalues: ImageButton (copy), u78 (copy)
        ImageButton.Image = u78;
    end);
    ImageButton.MouseLeave:Connect(function() -- Line: 333
        -- upvalues: ImageButton (copy), u78 (copy)
        ImageButton.Image = u78;
    end);
    ImageButton.Activated:Connect(function() -- Line: 336
        -- upvalues: ImageButton (copy), GameAudio (ref), u76 (copy)
        if not ImageButton.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u76();
    end);

    return ImageButton, TextLabel;
end;

function u1.ElementVisual(p80: string) -- Line: 344
    -- upvalues: ElementalReactions (copy), u1 (copy)
    local v81 = ElementalReactions.INFO[p80];
    local v82;

    if v81 and typeof(v81.color) == "Color3" then
        v82 = v81.color;
    else
        v82 = Color3.fromRGB(88, 196, 139);
    end;

    local v83 = {
        color = v82,
        ink = u1.AaInkForFill(v82)
    };
    local v84;

    if v81 and typeof(v81.name) == "string" then
        v84 = v81.name;
    else
        v84 = p80;
    end;

    v83.name = v84;
    local v85;

    if v81 and typeof(v81.short) == "string" then
        v85 = v81.short;
    else
        v85 = string.upper((string.sub(p80, 1, 3)));
    end;

    v83.short = v85;

    return v83;
end;

function u1.DrawElemIcon(p86: userdata, p87: string, p88: number, p89: number) -- Line: 355
    -- upvalues: PetUiKit (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "ElemIcon_" .. p87;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromOffset(p88, p88);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p89;
    ImageLabel.Parent = p86;
    PetUiKit.ApplyIcon(ImageLabel, string.lower(p87));

    return ImageLabel;
end;

function u1.DrawCurioIcon(p90: userdata, p91: string, p92: number, p93: number) -- Line: 367
    -- upvalues: DungeonConfig (copy), u2 (copy)
    local v94 = DungeonConfig.CurioById(p91);
    local v95 = (not v94 or typeof(v94.iconIdx) ~= "number") and 0 or v94.iconIdx;
    local math_floor_ret = math.floor(v95 / 6);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Curio_" .. p91;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u2;
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ImageRectOffset = Vector2.new(v95 % 6 * 32, math_floor_ret * 32);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p92, p92);
    ImageLabel.ZIndex = p93;
    ImageLabel.Parent = p90;

    return ImageLabel;
end;

function u1.DrawBossSprite(p96: userdata, p97: string, p98: number, p99: number) -- Line: 385
    -- upvalues: DungeonConfig (copy), PetSprites (copy), AssetImages (copy)
    local v100 = DungeonConfig.MOBS[p97];
    local v101 = v100 and v100.sprite and PetSprites[v100.sprite];
    local u102 = v101 and v101.big or assert(PetSprites[18411].big);
    local idle = u102.idle;
    local u103 = u102.cellSize or 64;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "BossSprite_" .. p97;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(u102.sheet);
    ImageLabel.ImageRectSize = Vector2.new(u103, u103);
    ImageLabel.ImageRectOffset = Vector2.new(idle.x, idle.y);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p98, p98);
    ImageLabel.ZIndex = p99;
    ImageLabel.Parent = p96;

    return ImageLabel, function(p104: number) -- Line: 403
        -- upvalues: u102 (copy), idle (copy), ImageLabel (copy), u103 (copy)
        local v105 = math.floor(p104 * (u102.idleFps or 5)) % idle.frames;
        ImageLabel.ImageRectOffset = Vector2.new(idle.x + v105 * u103, idle.y);
    end;
end;

function u1.DrawGradeBadge(p106: userdata, p107: string, p108, p109: number, p110: number) -- Line: 409
    -- upvalues: u1 (copy)
    local v111 = u1.Tile(p106, "Grade_" .. p107, Color3.fromRGB(16, 22, 38), p110);
    v111.Size = UDim2.fromOffset(p109, p109);
    local v112 = u1.Solid(v111, "Bar", p108, p110 + 1);
    v112.Size = UDim2.new(1, -6, 0, 3);
    v112.Position = UDim2.fromOffset(3, 3);
    local Label = u1.Label;
    local v113;

    if #p107 >= 3 then
        v113 = math.floor(p109 * 0.36);
    else
        v113 = math.floor(p109 * 0.46);
    end;

    local v114 = Label(v111, "G", p107, v113, p108, p110 + 2, "title");
    v114.TextXAlignment = Enum.TextXAlignment.Center;
    v114.Size = UDim2.fromScale(1, 1);

    return v111;
end;

function u1.MountBackdrop(p115: userdata) -- Line: 422
    -- upvalues: u1 (copy), AssetImages (copy), RunService (copy)
    local u116 = u1.Solid(p115, "AbyssalBackdrop", Color3.fromRGB(8, 12, 26), 1, 0);
    u116.Size = UDim2.fromScale(1, 1);
    u116.ClipsDescendants = true;
    u116.Active = true;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 12, 34)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(20, 22, 54)), ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 20, 34)) });
    UIGradient.Parent = u116;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "EclipseMoon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("dungeon_weather_moon.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.47, 0.28);
    ImageLabel.Size = UDim2.fromOffset(220, 220);
    ImageLabel.ImageTransparency = 0.22;
    ImageLabel.ZIndex = 1;
    ImageLabel.Parent = u116;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "OrbitRing";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = AssetImages.Get("pet_orbit_ring.png");
    ImageLabel2.ImageColor3 = Color3.fromRGB(186, 150, 255);
    ImageLabel2.ImageTransparency = 0.62;
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ScaleType = Enum.ScaleType.Fit;
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Position = UDim2.fromScale(0.47, 0.34);
    ImageLabel2.Size = UDim2.fromOffset(380, 380);
    ImageLabel2.ZIndex = 1;
    ImageLabel2.Parent = u116;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "CitadelFar";
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Image = AssetImages.Get("dungeon_weather_far.png");
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel3.ScaleType = Enum.ScaleType.Tile;
    ImageLabel3.TileSize = UDim2.fromOffset(512, 256);
    ImageLabel3.AnchorPoint = Vector2.new(0, 1);
    ImageLabel3.Position = UDim2.new(0, 0, 1, -24);
    ImageLabel3.Size = UDim2.new(1, 0, 0, 260);
    ImageLabel3.ImageTransparency = 0.34;
    ImageLabel3.ZIndex = 1;
    ImageLabel3.Parent = u116;
    local ImageLabel4 = Instance.new("ImageLabel");
    ImageLabel4.Name = "CitadelMid";
    ImageLabel4.BackgroundTransparency = 1;
    ImageLabel4.Image = AssetImages.Get("dungeon_weather_mid.png");
    ImageLabel4.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel4.ScaleType = Enum.ScaleType.Tile;
    ImageLabel4.TileSize = UDim2.fromOffset(512, 256);
    ImageLabel4.AnchorPoint = Vector2.new(0, 1);
    ImageLabel4.Position = UDim2.new(0, 0, 1, 10);
    ImageLabel4.Size = UDim2.new(1, 0, 0, 220);
    ImageLabel4.ImageTransparency = 0.28;
    ImageLabel4.ZIndex = 2;
    ImageLabel4.Parent = u116;
    local ImageLabel5 = Instance.new("ImageLabel");
    ImageLabel5.Name = "CryptMist";
    ImageLabel5.BackgroundTransparency = 1;
    ImageLabel5.Image = AssetImages.Get("dungeon_weather_mist.png");
    ImageLabel5.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel5.ScaleType = Enum.ScaleType.Tile;
    ImageLabel5.TileSize = UDim2.fromOffset(512, 96);
    ImageLabel5.AnchorPoint = Vector2.new(0, 1);
    ImageLabel5.Position = UDim2.new(0, 0, 1, 0);
    ImageLabel5.Size = UDim2.new(1, 512, 0, 110);
    ImageLabel5.ImageTransparency = 0.42;
    ImageLabel5.ZIndex = 2;
    ImageLabel5.Parent = u116;
    local u117 = u1.Solid(u116, "ReadabilityScrim", Color3.fromRGB(6, 10, 22), 2, 0.38);
    u117.Size = UDim2.fromScale(1, 1);
    local Random_new_ret = Random.new(2309);
    local u118 = {};

    for i = 1, 18 do
        local v119 = i % 5 == 0 and 4 or (i % 2 == 0 and 3 or 2);
        local v120;

        if i % 3 == 0 then
            v120 = u1.GOLD;
        else
            v120 = u1.VIOLET;
        end;

        local v121 = u1.Solid(u116, "Ember_" .. i, v120, 2, Random_new_ret:NextNumber(0.25, 0.65));
        v121.Size = UDim2.fromOffset(v119, v119);
        local v122 = Random_new_ret:NextNumber(0.04, 0.96);
        local v123 = Random_new_ret:NextNumber(0.08, 0.96);
        v121.Position = UDim2.fromScale(v122, v123);
        local v124 = {
            f = v121,
            x = v122,
            y = v123,
            spd = Random_new_ret:NextNumber(0.015, 0.042),
            phase = Random_new_ret:NextNumber(0, 6.28)
        };
        table.insert(u118, v124);
        local _ = i;
    end;

    local u125 = nil;
    local u126 = false;
    local u127 = 0;

    return {
        root = u116,

        setMood = function(p128: string, p129) -- Line: 539, Name: setMood
            -- upvalues: UIGradient (copy), ImageLabel2 (copy), u1 (ref), ImageLabel (copy), u117 (copy)
            if p128 == "chill" then
                UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 28, 38)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(12, 46, 58)), ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 22, 30)) });
                ImageLabel2.ImageColor3 = u1.EMERALD;
                ImageLabel.ImageColor3 = Color3.fromRGB(170, 244, 224);
                u117.BackgroundTransparency = 0.42;

                return;
            end;

            if p128 ~= "ladder" then
                if p128 == "standard" then
                    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 14, 48)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(26, 24, 68)), ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 18, 38)) });
                    ImageLabel2.ImageColor3 = u1.VIOLET;
                    ImageLabel.ImageColor3 = Color3.fromRGB(218, 198, 255);
                    u117.BackgroundTransparency = 0.42;

                    return;
                end;

                if p128 == "sub" then
                    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 15, 38)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(16, 26, 56)), ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 16, 30)) });
                    ImageLabel2.ImageColor3 = u1.FROST;
                    ImageLabel.ImageColor3 = Color3.fromRGB(190, 220, 255);
                    u117.BackgroundTransparency = 0.48;

                    return;
                end;

                UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 12, 34)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(22, 20, 58)), ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 20, 34)) });
                ImageLabel2.ImageColor3 = Color3.fromRGB(186, 150, 255);
                ImageLabel.ImageColor3 = Color3.fromRGB(235, 220, 255);
                u117.BackgroundTransparency = 0.34;

                return;
            end;

            local v130 = p129 or u1.GOLD;
            local v131 = Color3.fromRGB(28, 22, 10):Lerp(v130, 0.24);
            local v132 = Color3.fromRGB(20, 16, 10):Lerp(v130, 0.14);
            UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v131), ColorSequenceKeypoint.new(0.5, v132), ColorSequenceKeypoint.new(1, Color3.fromRGB(9, 10, 16)) });
            ImageLabel2.ImageColor3 = v130;
            ImageLabel.ImageColor3 = v130;
            u117.BackgroundTransparency = 0.48;
        end,

        setRunning = function(p133: boolean) -- Line: 591, Name: setRunning
            -- upvalues: u126 (ref), u125 (ref), RunService (ref), u116 (copy), u1 (ref), u127 (ref), ImageLabel2 (copy), ImageLabel5 (copy), u118 (copy)
            u126 = p133;

            if p133 and not u125 then
                u125 = RunService.Heartbeat:Connect(function(p134) -- Line: 594
                    -- upvalues: u126 (ref), u116 (ref), u1 (ref), u127 (ref), ImageLabel2 (ref), ImageLabel5 (ref), u118 (ref)
                    if not (u126 and u116.Parent) then
                        return;
                    end;

                    if not u1.Moving() then
                        return;
                    end;

                    u127 = u127 + p134;
                    ImageLabel2.Rotation = u127 * 4.5 % 360;
                    local v135 = -math.floor(u127 * 14 % 512);
                    ImageLabel5.Position = UDim2.new(0, v135, 1, 0);

                    for _, v in ipairs(u118) do
                        v.y = v.y - v.spd * p134;

                        if v.y < -0.02 then
                            v.y = 1.02;
                        end;

                        local v136 = v.x + math.sin(u127 * 1.1 + v.phase) * 0.012;
                        v.f.Position = UDim2.fromScale(math.clamp(v136, 0.01, 0.99), v.y);
                    end;
                end);

                return;
            end;

            if not p133 and u125 then
                u125:Disconnect();
                u125 = nil;
            end;
        end,

        destroy = function() -- Line: 616, Name: destroy
            -- upvalues: u126 (ref), u125 (ref), u116 (copy)
            u126 = false;

            if u125 then
                u125:Disconnect();
                u125 = nil;
            end;

            u116:Destroy();
        end
    };
end;

return u1;