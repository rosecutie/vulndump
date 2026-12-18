-- Decompiled with Potassium's decompiler.

game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local DungeonConfig = require(script_Parent.DungeonConfig);
local DungeonMenuTheme = require(script_Parent.DungeonMenuTheme);
local DungeonUiScale = require(script_Parent.DungeonUiScale);
local DungeonMenuViews = require(script_Parent.DungeonMenuViews);
local DungeonProfileView = require(script_Parent.DungeonProfileView);
local DungeonSkillTreeView = require(script_Parent.DungeonSkillTreeView);
local DungeonTitle = require(script_Parent.DungeonTitle);
local ElementalReactions = require(script_Parent.ElementalReactions);
local GameAudio = require(script_Parent.GameAudio);
require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PetUiKit = require(script_Parent.PetUiKit);
local u1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local WHITE = DungeonMenuTheme.WHITE;
local MUTED = DungeonMenuTheme.MUTED;
local SURFACE = DungeonMenuTheme.SURFACE;
local WELL = DungeonMenuTheme.WELL;
local INSET = DungeonMenuTheme.INSET;
local KEY_IDLE = DungeonMenuTheme.KEY_IDLE;
local KEY_ACTIVE = DungeonMenuTheme.KEY_ACTIVE;
local DARK_INK = DungeonMenuTheme.DARK_INK;
local KEY_DIM = DungeonMenuTheme.KEY_DIM;
local VIOLET = DungeonMenuTheme.VIOLET;
local VIOLET_INK = DungeonMenuTheme.VIOLET_INK;
local GOLD = DungeonMenuTheme.GOLD;
local EMERALD = DungeonMenuTheme.EMERALD;
local EMERALD_INK = DungeonMenuTheme.EMERALD_INK;
local _ = DungeonMenuTheme.FREE_PILL;
local Color3_fromRGB_ret = Color3.fromRGB(56, 44, 16);
local Color3_fromRGB_ret2 = Color3.fromRGB(44, 28, 74);
local PREV_BADGE_BG = DungeonMenuTheme.PREV_BADGE_BG;
local PREV_BADGE_INK = DungeonMenuTheme.PREV_BADGE_INK;
local Color3_fromRGB_ret3 = Color3.fromRGB(9, 31, 42);
local ROW_ME_BG = DungeonMenuTheme.ROW_ME_BG;
local ERROR_TEXT = DungeonMenuTheme.ERROR_TEXT;
Color3.fromRGB(6, 10, 22);
local TRACK = DungeonMenuTheme.TRACK;
local u2 = {};

local function comma(p3: number) -- Line: 71
    local math_max_ret = math.max(0, p3);
    local math_floor_ret = math.floor(math_max_ret);
    local v4 = tostring(math_floor_ret);
    local v5;

    repeat
        v4, v5 = string.gsub(v4, "^(-?%d+)(%d%d%d)", "%1,%2");
    until v5 == 0;

    return v4;
end;

local function clockText(p6: number) -- Line: 80
    local math_floor_ret = math.floor(p6);
    local math_max_ret = math.max(0, math_floor_ret);

    return string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
end;

local function durationText(p7: number) -- Line: 85
    local math_floor_ret = math.floor(p7);
    local math_max_ret = math.max(0, math_floor_ret);
    local v8 = math_max_ret // 86400;
    local v9 = math_max_ret % 86400 // 3600;
    local v10 = math_max_ret % 3600 // 60;

    if v8 > 0 then
        return string.format("%dd %dh", v8, v9);
    end;

    if v9 > 0 then
        return string.format("%dh %dm", v9, v10);
    end;

    return string.format("%dm %02ds", v10, math_max_ret % 60);
end;

local function formatCountdown(p11: number) -- Line: 98
    local math_floor_ret = math.floor(p11);
    local math_max_ret = math.max(0, math_floor_ret);

    if math_max_ret <= 0 then
        return "Rolling over...";
    end;

    local v12 = math_max_ret // 86400;
    local v13 = math_max_ret % 86400 // 3600;
    local v14 = math_max_ret % 3600 // 60;

    if v12 > 0 then
        return string.format("%dd %dh %dm", v12, v13, v14);
    end;

    return string.format("%dh %dm %02ds", v13, v14, math_max_ret % 60);
end;

local function getSeasonInfo(p15: table?) -- Line: 113
    -- upvalues: DungeonConfig (copy)
    if p15 and typeof(p15.seasonInfo) == "table" then
        return p15.seasonInfo;
    end;

    local SeasonAt = DungeonConfig.SeasonAt;

    if typeof(SeasonAt) == "function" then
        local success, result = pcall(SeasonAt, os.time());

        if success and typeof(result) == "table" then
            return result;
        end;
    end;

    return {
        num = 1,
        label = "Season 1",
        endsAt = 0,
        key = DungeonConfig.SEASON
    };
end;

local function seasonCountdownText(p16: table, p17: string?) -- Line: 127
    -- upvalues: formatCountdown (copy)
    local v18 = tonumber(p16.num) or 1;

    if not p17 then
        if typeof(p16.label) == "string" and p16.label ~= "" then
            p17 = p16.label .. " Season";
        else
            p17 = string.format("Season %d", v18);
        end;
    end;

    local v19 = tonumber(p16.endsAt) or 0;

    if v19 <= 0 then
        return p17;
    end;

    local v20 = v19 - os.time();

    if v20 <= 0 then
        return p17 .. " · Season rolling over...";
    end;

    return string.format("%s · Resets in %s", p17, formatCountdown(v20));
end;

local function elementVisual(p21: string) -- Line: 141
    -- upvalues: ElementalReactions (copy), VIOLET_INK (copy), Color3_fromRGB_ret3 (copy)
    local v22 = ElementalReactions.INFO[p21];
    local v23;

    if v22 and typeof(v22.color) == "Color3" then
        v23 = v22.color;
    else
        v23 = Color3.fromRGB(88, 196, 139);
    end;

    local v24;

    if p21 == "Fire" or (p21 == "Lightning" or p21 == "Quantum") then
        v24 = VIOLET_INK;
    else
        v24 = Color3_fromRGB_ret3;
    end;

    local v25 = {
        color = v23,
        ink = v24
    };
    local v26;

    if v22 and typeof(v22.name) == "string" then
        v26 = v22.name;
    else
        v26 = p21;
    end;

    v25.name = v26;
    local v27;

    if v22 and typeof(v22.short) == "string" then
        v27 = v22.short;
    else
        v27 = string.upper((string.sub(p21, 1, 3)));
    end;

    v25.short = v27;

    return v25;
end;

local function aaInkForFill(p28) -- Line: 153
    -- upvalues: VIOLET_INK (copy), WHITE (copy)
    if p28.R * 0.299 + p28.G * 0.587 + p28.B * 0.114 > 0.36 then
        return VIOLET_INK;
    end;

    return WHITE;
end;

local function weaponElementOf(p29: string) -- Line: 158
    -- upvalues: DungeonConfig (copy)
    local v30 = DungeonConfig.WeaponByKey(p29);

    return DungeonConfig.WeaponElement(v30);
end;

local function elementalResonanceOf(p31: string, p32: string?) -- Line: 163
    -- upvalues: DungeonConfig (copy)
    if typeof(p32) ~= "string" or p32 == "" then
        return nil;
    end;

    local ElementalResonance = DungeonConfig.ElementalResonance;

    if typeof(ElementalResonance) == "function" then
        local success, result = pcall(ElementalResonance, p31, p32);

        if success and typeof(result) == "table" then
            return result;
        end;
    end;

    return nil;
end;

local function drawElemIcon(p33: userdata, p34: string, p35: number, p36: number) -- Line: 173
    -- upvalues: PetUiKit (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "ElemIcon_" .. p34;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromOffset(p35, p35);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p36;
    ImageLabel.Parent = p33;
    PetUiKit.ApplyIcon(ImageLabel, string.lower(p34));

    return ImageLabel;
end;

local function blank(p37: userdata, p38: string, p39: number?) -- Line: 185
    local Frame = Instance.new("Frame");
    Frame.Name = p38;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p39 or 4;
    Frame.Parent = p37;

    return Frame;
end;

local function solid(p40: userdata, p41: string, p42, p43: number?, p44: number?) -- Line: 195
    local Frame = Instance.new("Frame");
    Frame.Name = p41;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p43 or 4;
    Frame.Parent = p40;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p42;

    return Frame;
end;

local function text(p45: userdata, p46: string, p47: string, p48: number, p49, p50: number?, p51: string?) -- Line: 202
    -- upvalues: FONT_MEDIUM (copy), FONT_SEMI (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p46;
    TextLabel.BackgroundTransparency = 1;
    local v52;

    if p51 == "body" then
        v52 = FONT_MEDIUM;
    elseif p51 == "card" or p51 == "num" then
        v52 = FONT_SEMI;
    else
        v52 = FONT;
    end;

    TextLabel.FontFace = v52;
    TextLabel.Text = p47;
    TextLabel.TextSize = p48;
    TextLabel.TextColor3 = p49;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = p50 or 5;
    TextLabel.Parent = p45;

    if p51 == "title" then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local u53 = AssetImages.Get("dungeon_rank_badges.png");
local u54 = {
    spark = 0,
    coal = 1,
    burst = 2,
    tower = 3,
    star = 4,
    eclipse = 5
};

function u1.DrawEmblem(p55: userdata, p56: string, p57, p58: number, p59: number?) -- Line: 232
    -- upvalues: u54 (copy), u53 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "RankEmblem";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p59 or 6 or 4;
    Frame.Parent = p55;
    Frame.Size = UDim2.fromOffset(p58, p58);
    local v60 = u54[p56] or 0;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Badge";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = u53;
    ImageLabel.ImageRectOffset = Vector2.new(v60 * 32, 0);
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = (p59 or 6) + 1;
    ImageLabel.Parent = Frame;

    return Frame;
end;

local u61 = AssetImages.Get("dungeon_ui_icons.png");
local u62 = AssetImages.Get("dungeon_fx.png");
local u63 = {
    hp = 0,
    dmg = 1,
    def = 2,
    crit = 3,
    critdmg = 4,
    souls = 5,
    heal = 6,
    life = 7,
    scroll = 8,
    boss = 9,
    dummy = 10,
    party = 11,
    gate = 12,
    crown = 13,
    trophy = 14
};

function u1.DrawUiIcon(p64: userdata, p65: string, p66: number, p67: number?, p68) -- Line: 259
    -- upvalues: u62 (copy), WHITE (copy), u63 (copy), u61 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "UiIcon_" .. p65;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromOffset(p66, p66);

    if p65 == "break" then
        ImageLabel.Image = u62;
        ImageLabel.ImageRectOffset = Vector2.new(96, 128);
        ImageLabel.ImageRectSize = Vector2.new(32, 32);
        ImageLabel.ImageColor3 = p68 or WHITE;
    else
        local v69 = u63[p65] or 0;
        local math_floor_ret = math.floor(v69 / 5);
        ImageLabel.Image = u61;
        ImageLabel.ImageRectOffset = Vector2.new(v69 % 5 * 32, math_floor_ret * 32);
        ImageLabel.ImageRectSize = Vector2.new(32, 32);

        if p68 then
            ImageLabel.ImageColor3 = p68;
        end;
    end;

    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p67 or 6;
    ImageLabel.Parent = p64;

    return ImageLabel;
end;

local function tierColor(p70: string?) -- Line: 284
    -- upvalues: DungeonConfig (copy)
    if p70 == "Eclipse" then
        return DungeonConfig.ECLIPSE_RANK.color;
    end;

    for _, v in ipairs(DungeonConfig.RANKS) do
        if v.tier == p70 then
            return v.color;
        end;
    end;

    return DungeonConfig.RANKS[1].color;
end;

local function boxShell(p71: userdata, p72: string, p73, p74: number, p75: number) -- Line: 292
    -- upvalues: DungeonMenuTheme (copy)
    local v76, v77 = DungeonMenuTheme.StarBox(p71, p72, "starlight", p73, p75, p74);
    v76:SetAttribute("WinterCap", false);
    local Frame = Instance.new("Frame");
    Frame.Name = "Inset";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p75 + 1 or 4;
    Frame.Parent = v77;
    Frame.Size = UDim2.fromScale(1, 1);

    return v76, Frame;
end;

local function actionBtn(p78: userdata, p79: string, p80: string, p81, p82, p83: number, p84: function) -- Line: 300
    -- upvalues: DungeonMenuTheme (copy)
    return DungeonMenuTheme.Key(p78, p79, p80, p81, p82, p83, p84);
end;

function u1.Get(u85: userdata, u86: userdata) -- Line: 304
    -- upvalues: u2 (copy), ReplicatedStorage (copy), DungeonMenuTheme (copy), KEY_IDLE (copy), WHITE (copy), DungeonUiScale (copy), boxShell (copy), SURFACE (copy), DialogMotion (copy), DungeonProfileView (copy), GameAudio (copy), DungeonConfig (copy), RunService (copy), durationText (copy), getSeasonInfo (copy), seasonCountdownText (copy), GOLD (copy), FONT (copy), InventoryChrome (copy), INSET (copy), FONT_MEDIUM (copy), u1 (copy), VIOLET (copy), FONT_SEMI (copy), EMERALD (copy), ERROR_TEXT (copy), EMERALD_INK (copy), KEY_DIM (copy), MUTED (copy), VIOLET_INK (copy), comma (copy), TRACK (copy), ROW_ME_BG (copy), elementVisual (copy), drawElemIcon (copy), WELL (copy), PREV_BADGE_BG (copy), PREV_BADGE_INK (copy), KEY_ACTIVE (copy), DARK_INK (copy), ItemAtlas (copy), ItemIcon (copy), DungeonMenuViews (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), DungeonTitle (copy), tierColor (copy), clockText (copy), weaponElementOf (copy), elementalResonanceOf (copy), DungeonSkillTreeView (copy), UserInputService (copy)
    if u2[u85] then
        return u2[u85];
    end;

    local Dungeon = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Dungeon");
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "DungeonPanelGui";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.DisplayOrder = 16;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui:SetAttribute("TransientModal", true);
    ScreenGui:SetAttribute("WinterCap", false);
    ScreenGui.Parent = u85;
    local u87 = DungeonMenuTheme.MountBackdrop(ScreenGui);
    local root = u87.root;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shell";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 3;
    Frame.Parent = ScreenGui;
    Frame.AnchorPoint = Vector2.new(0, 0);
    Frame.Active = true;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Content";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 4;
    Frame2.Parent = Frame;
    Frame2.Size = UDim2.fromScale(1, 1);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Header";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 6;
    Frame3.Parent = Frame2;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Left";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 6;
    Frame4.Parent = Frame3;
    local u88, v89 = DungeonMenuTheme.Key(Frame3, "Rules", "?", KEY_IDLE, WHITE, 8, function() -- Line: 335
    end);
    v89.TextSize = 16;
    local u90, v91 = DungeonMenuTheme.Key(Frame3, "Close", "X", KEY_IDLE, WHITE, 8, function() -- Line: 337
    end);
    v91.TextSize = 16;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Body";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 5;
    Frame5.Parent = Frame2;

    local function bodySize() -- Line: 343
        -- upvalues: Frame5 (copy), DungeonUiScale (ref), ScreenGui (copy)
        return Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui);
    end;

    local Color3_fromRGB_ret4 = Color3.fromRGB(4, 8, 18);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "ModalShade";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.ZIndex = 20;
    Frame6.Parent = ScreenGui;
    Frame6.BackgroundTransparency = 0;
    Frame6.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame6.BackgroundTransparency = 0.28;
    Frame6.Size = UDim2.fromScale(1, 1);
    Frame6.Visible = false;
    local TextButton = Instance.new("TextButton");
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 20;
    TextButton.Parent = Frame6;
    local u92, v93 = boxShell(Frame6, "Modal", SURFACE, 0.04, 21);
    u92.AnchorPoint = Vector2.new(0.5, 0.5);
    u92.Position = UDim2.fromScale(0.5, 0.5);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Inner";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = 22;
    Frame7.Parent = v93;
    Frame7.Size = UDim2.fromScale(1, 1);
    local u94 = false;
    local u95 = false;
    local u96 = 0;
    local u97 = 0;
    local u98 = "Hub";
    local u99 = {};
    local u100 = "Season";
    local u101 = "Weekly";
    local u102 = "All";
    local u103 = "all";
    local u104 = 0;
    local u105 = 1;
    local u106 = false;
    local u107 = nil;
    local u108 = {
        slot = "hand",
        filter = "owned",
        rigState = nil
    };
    local u109 = {
        selectedId = "core_awakening",
        respecArmedUntil = 0
    };
    local u110 = "standard";
    local u111 = "glimmer";
    local u112 = 0;
    local u113 = nil;
    local u114 = nil;
    local u115 = "glimmer";
    local u116 = nil;
    local u117 = nil;
    local u118 = false;
    local u119 = nil;
    local u120 = false;
    local u121 = nil;
    local u122 = nil;
    local u123 = {};
    local u124 = DungeonMenuTheme.Measure(ScreenGui);

    local function registerSeasonLabel(p125: userdata, p126: string?) -- Line: 396
        -- upvalues: u123 (copy)
        table.insert(u123, {
            label = p125,
            prefix = p126
        });
    end;

    local u127 = nil;
    local u128 = nil;
    local u129 = nil;

    local function closeModalNow() -- Line: 404
        -- upvalues: u97 (ref), u119 (ref), DialogMotion (ref), u92 (copy), Frame6 (copy), Frame7 (copy)
        u97 = u97 + 1;
        u119 = nil;
        DialogMotion.Stop(u92);
        u92.Visible = false;
        Frame6.Visible = false;

        for _, child in ipairs(Frame7:GetChildren()) do
            child:Destroy();
        end;
    end;

    local function closeModal() -- Line: 413
        -- upvalues: u119 (ref), u97 (ref), Frame6 (copy), DialogMotion (ref), u92 (copy), Frame7 (copy)
        if u119 == nil then
            return;
        end;

        u97 = u97 + 1;
        local u130 = u97;
        u119 = nil;

        if Frame6.Visible then
            DialogMotion.Close(u92, {
                shade = Frame6
            }, function() -- Line: 424
                -- upvalues: u97 (ref), u130 (copy), Frame6 (ref), Frame7 (ref)
                if u97 ~= u130 then
                    return;
                end;

                Frame6.Visible = false;

                for _, child in ipairs(Frame7:GetChildren()) do
                    child:Destroy();
                end;
            end);

            return;
        end;

        DialogMotion.Stop(u92);
        u92.Visible = false;

        for _, child in ipairs(Frame7:GetChildren()) do
            child:Destroy();
        end;
    end;

    local function close() -- Line: 431
        -- upvalues: u94 (ref), u96 (ref), closeModalNow (copy), u87 (copy), u121 (ref), DungeonProfileView (ref), u108 (copy), u85 (copy), GameAudio (ref), u95 (ref), DialogMotion (ref), Frame (copy), ScreenGui (copy)
        if not u94 then
            return;
        end;

        u94 = false;
        u96 = u96 + 1;
        closeModalNow();
        u87.setRunning(false);

        if u121 then
            u121:Disconnect();
            u121 = nil;
        end;

        DungeonProfileView.ReleaseRig(u108);
        u85:SetAttribute("DungeonPanelOpen", nil);
        GameAudio.SetDungeonMusic("menu", nil);
        local u131 = u96;
        u95 = true;
        DialogMotion.Close(Frame, nil, function() -- Line: 443
            -- upvalues: u94 (ref), u131 (copy), u96 (ref), u95 (ref), ScreenGui (ref)
            if u94 or u131 ~= u96 then
                return;
            end;

            u95 = false;
            ScreenGui.Enabled = false;
        end);
    end;

    local function goView(p132: string, p133: string?) -- Line: 450
        -- upvalues: u98 (ref), u101 (ref), u127 (ref), u99 (copy), u106 (ref), u116 (ref), u104 (ref), DungeonConfig (ref), u105 (ref), u117 (ref), GameAudio (ref)
        if p132 == u98 and (p133 == nil or p132 == "Rewards" and u101 == p133) then
            u127();

            return;
        end;

        if p132 ~= u98 then
            if p132 == "Hub" then
                table.clear(u99);
            else
                table.insert(u99, u98);

                if #u99 > 8 then
                    table.remove(u99, 1);
                end;
            end;

            u98 = p132;
        end;

        if p132 == "Rewards" and p133 then
            u101 = p133;
        end;

        if p132 == "ProtocolLadder" and not (u106 or (not u116 or typeof(u116.cw) ~= "table")) then
            local v134 = tonumber(u116.cw.div) or 0;
            u104 = math.clamp(v134, 0, DungeonConfig.CW_MAX_DIV);
            local v135 = tonumber(u116.cw.step) or 1;
            u105 = math.max(1, v135);
            u106 = true;
        end;

        u117 = nil;
        GameAudio.Play("TabSwitch");
        u127();
    end;

    local function goBack() -- Line: 477
        -- upvalues: u99 (copy), u98 (ref), u117 (ref), GameAudio (ref), u127 (ref)
        u98 = table.remove(u99) or "Hub";
        u117 = nil;
        GameAudio.Play("TabSwitch");
        u127();
    end;

    local function formatShortPts(p136: number) -- Line: 485
        if p136 >= 1000 then
            local string_format_ret = string.format("%.1fk", p136 / 1000);

            return string.gsub(string_format_ret, "%.0k$", "k");
        end;

        local math_floor_ret = math.floor(p136);
        local math_max_ret = math.max(0, math_floor_ret);

        return tostring(math_max_ret);
    end;

    local function computeDivergentStats(p137: table?) -- Line: 493
        -- upvalues: DungeonConfig (ref)
        if not p137 then
            return 0, DungeonConfig.WEEKLY_POINTS_CAP, 0, 1, DungeonConfig.DELVE_LEVEL_MAX, 0, DungeonConfig.DELVE_XP_PER_LEVEL, 0, 0, 0;
        end;

        local v138 = tonumber(p137.weeklyPts) or 0;
        local v139 = tonumber(p137.weeklyCap) or DungeonConfig.WEEKLY_POINTS_CAP;
        local v140 = typeof(p137.claimedWeekly) ~= "table" and {} or p137.claimedWeekly;
        local v141 = tonumber(p137.unclaimedWeekly);

        if v141 == nil then
            v141 = 0;

            for _, v in ipairs(DungeonConfig.WEEKLY_TRACK) do
                if v.points <= v138 and not v140[v.key] then
                    v141 = v141 + 1;
                end;
            end;
        end;

        local v142 = tonumber(p137.delveLevelMax) or (tonumber(p137.delveMaxLevel) or DungeonConfig.DELVE_LEVEL_MAX);
        local v143 = tonumber(p137.delveXp) or 0;
        local v144, v145, v146 = DungeonConfig.DelveLevelOf(v143);
        local v147 = tonumber(p137.delveLevel) or v144;
        local v148 = tonumber(p137.delveXpInLevel) or v145;
        local v149 = tonumber(p137.delveXpNeeded) or (tonumber(p137.delveXpForNext) or v146);
        local v150 = typeof(p137.claimedLevels) ~= "table" and {} or p137.claimedLevels;
        local v151 = tonumber(p137.unclaimedLevels);

        if v151 == nil then
            v151 = 0;

            for i = 1, math.min(v147, v142) do
                local v152;

                if v150[tostring(i)] then
                    v152 = i;
                else
                    v151 = v151 + 1;
                    v152 = i;
                end;
            end;
        end;

        return v138, v139, v141, v147, v142, v148, v149, v151, tonumber(p137.unclaimedBounties) or 0, tonumber(p137.unclaimedMilestones) or 0;
    end;

    local function open(p153: string?) -- Line: 533
        -- upvalues: u99 (copy), u106 (ref), u98 (ref), u101 (ref), u117 (ref), closeModalNow (copy), u96 (ref), u94 (ref), u95 (ref), u120 (ref), u116 (ref), ScreenGui (copy), root (copy), Frame (copy), u87 (copy), u85 (copy), GameAudio (ref), u128 (ref), u127 (ref), DialogMotion (ref), Dungeon (copy), u115 (ref), u121 (ref), RunService (ref), u122 (ref), durationText (ref), u123 (copy), getSeasonInfo (ref), seasonCountdownText (ref)
        table.clear(u99);
        u106 = false;

        if p153 == "Bounties" or (p153 == "Weekly" or p153 == "Levels") then
            u98 = "Rewards";
            u101 = p153;
        elseif p153 == "Milestones" then
            u98 = "Rewards";
            u101 = "Ranks";
        elseif p153 == "PlayMode" then
            u98 = "PlayMode";
        elseif p153 == "Ladder" or p153 == "ProtocolLadder" then
            u98 = "ProtocolLadder";
        elseif p153 == "History" then
            u98 = "History";
        elseif p153 == "SkillTree" or p153 == "Skills" then
            u98 = "SkillTree";
        elseif p153 == "Profile" or (p153 == "Ranks" or (p153 == "Party" or p153 == "Rewards")) then
            u98 = p153;
        else
            u98 = "Hub";
        end;

        u117 = nil;
        closeModalNow();
        u96 = u96 + 1;
        local v154 = not u94;
        u95 = false;
        u94 = true;
        u120 = u116 == nil;
        ScreenGui.Enabled = true;
        root.Visible = true;
        Frame.Visible = true;
        u87.setRunning(true);
        u85:SetAttribute("DungeonPanelOpen", true);
        GameAudio.SetDungeonMusic("menu", "DungeonHub");
        u128();
        u127();

        if v154 then
            DialogMotion.Open(Frame);
        end;

        Dungeon:FireServer("getScreen", u115);

        if not u121 then
            local u155 = 0;
            u121 = RunService.Heartbeat:Connect(function(p156) -- Line: 574
                -- upvalues: u155 (ref), u94 (ref), u116 (ref), u122 (ref), durationText (ref), u123 (ref), getSeasonInfo (ref), seasonCountdownText (ref)
                u155 = u155 + p156;

                if u155 < 1 then
                    return;
                end;

                u155 = 0;

                if not (u94 and u116) then
                    return;
                end;

                if u122 and u122.Parent then
                    local v157 = tonumber(u116.weeklyResetAt);

                    if not v157 then
                        local v158;

                        if typeof(u116.bounties) == "table" then
                            v158 = tonumber(u116.bounties.resetWeeklyAt);
                        else
                            v158 = nil;
                        end;

                        v157 = v158 or 0;
                    end;

                    if v157 > 0 then
                        u122.Text = "Period Ends: " .. durationText(v157 - os.time());
                    end;
                end;

                if #u123 > 0 then
                    local v159 = getSeasonInfo(u116);

                    for _, v in ipairs(u123) do
                        if v.label and v.label.Parent then
                            v.label.Text = seasonCountdownText(v159, v.prefix);
                        end;
                    end;
                end;
            end);
        end;
    end;

    ScreenGui:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 600
        -- upvalues: ScreenGui (copy), u95 (ref), u96 (ref), u87 (copy), DialogMotion (ref), Frame (copy), u92 (copy), u94 (ref)
        if ScreenGui.Enabled then
            if not (u94 or u95) then
                ScreenGui.Enabled = false;
            end;

            return;
        end;

        if u95 then
            u96 = u96 + 1;
            u95 = false;
        end;

        u87.setRunning(false);
        DialogMotion.Stop(Frame);
        DialogMotion.Stop(u92);
    end);
    u90.Activated:Connect(close);
    TextButton.Activated:Connect(closeModal);

    local function openLoreModal() -- Line: 619
        -- upvalues: u97 (ref), DialogMotion (ref), u92 (copy), u119 (ref), Frame6 (copy), Frame7 (copy), u124 (ref), GOLD (ref), FONT (ref), InventoryChrome (ref), INSET (ref), DungeonConfig (ref), WHITE (ref), FONT_MEDIUM (ref), KEY_IDLE (ref), closeModal (copy), DungeonMenuTheme (ref)
        u97 = u97 + 1;
        DialogMotion.Stop(u92);
        u119 = "lore";
        Frame6.Visible = true;
        u92.Visible = true;

        for _, child in ipairs(Frame7:GetChildren()) do
            child:Destroy();
        end;

        local math_min_ret = math.min(540, u124.innerW - 24);
        local math_min_ret2 = math.min(310, u124.innerH - 24);
        u92.Size = UDim2.fromOffset(math_min_ret, math_min_ret2);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Head";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = "Abyssal Delve Rules & Council Notice";
        TextLabel.TextSize = 17;
        TextLabel.TextColor3 = GOLD;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.ZIndex = 23;
        TextLabel.Parent = Frame7;
        InventoryChrome.Shadow(TextLabel);
        TextLabel.Position = UDim2.fromOffset(14, 10);
        TextLabel.Size = UDim2.new(1, -28, 0, 26);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.BackgroundColor3 = INSET;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.Position = UDim2.fromOffset(14, 42);
        ScrollingFrame.Size = UDim2.new(1, -28, 1, -104);
        ScrollingFrame.ScrollBarThickness = 5;
        ScrollingFrame.ZIndex = 23;
        ScrollingFrame.Parent = Frame7;
        local v160 = 10;

        for i, v in ipairs(DungeonConfig.TEXT.info) do
            local v161;

            if i == 1 then
                v161 = GOLD;
            else
                v161 = WHITE;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "P" .. i;
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = v;
            TextLabel2.TextSize = 13;
            TextLabel2.TextColor3 = v161;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.ZIndex = 24;
            TextLabel2.Parent = ScrollingFrame;
            TextLabel2.TextWrapped = true;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.Position = UDim2.fromOffset(12, v160);
            TextLabel2.Size = UDim2.new(1, -24, 0, 56);
            TextLabel2.AutomaticSize = Enum.AutomaticSize.Y;
            v160 = v160 + 58;
        end;

        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v160 + 20);
        local v162 = DungeonMenuTheme.Key(Frame7, "Ok", "Close", KEY_IDLE, WHITE, 23, closeModal);
        v162.AnchorPoint = Vector2.new(0.5, 1);
        v162.Position = UDim2.new(0.5, 0, 1, -10);
        v162.Size = UDim2.fromOffset(128, 44);
        DialogMotion.Open(u92, {
            shadeAlpha = 0.28,
            shade = Frame6
        });
    end;

    u88.Activated:Connect(openLoreModal);

    local function clearChildren(p163: userdata) -- Line: 667
        for _, child in ipairs(p163:GetChildren()) do
            child:Destroy();
        end;
    end;

    local u164 = {
        Hub = "ABYSSAL DELVE",
        PlayMode = "SELECT PROTOCOL",
        ProtocolLadder = "ASCENSION PROTOCOL",
        History = "MATCH RECORD",
        SkillTree = "ABYSSAL SKILL TREE",
        Profile = "LOADOUT & PROFILE",
        Rewards = "REWARDS & PROGRESSION",
        Ranks = "SEASON LEADERBOARD",
        Party = "DELVE PARTY"
    };

    local function paintHeader() -- Line: 683
        -- upvalues: Frame4 (copy), u124 (ref), getSeasonInfo (ref), u116 (ref), u98 (ref), KEY_IDLE (ref), WHITE (ref), goBack (copy), DungeonMenuTheme (ref), u1 (ref), VIOLET (ref), u164 (copy), FONT (ref), InventoryChrome (ref), seasonCountdownText (ref), GOLD (ref), FONT_SEMI (ref), u123 (copy)
        for _, child in ipairs(Frame4:GetChildren()) do
            child:Destroy();
        end;

        local portrait = u124.portrait;
        local v165 = getSeasonInfo(u116);
        local v166;

        if u98 == "Hub" then
            local v167 = u1.DrawUiIcon(Frame4, "gate", portrait and 26 or 32, 8, VIOLET);
            v167.AnchorPoint = Vector2.new(0, 0.5);
            v167.Position = UDim2.new(0, 2, 0.5, 0);
            v166 = (portrait and 26 or 32) + 10;
        else
            local v168, v169 = DungeonMenuTheme.Key(Frame4, "BackBtn", portrait and "<" or "< Back", KEY_IDLE, WHITE, 8, goBack);
            v168.Position = UDim2.fromOffset(0, 0);
            v168.Size = UDim2.fromOffset(portrait and 44 or 88, 44);
            v169.TextSize = portrait and 16 or 13;
            v166 = (portrait and 44 or 88) + 10;
        end;

        local v170 = u164[u98] or "ABYSSAL DELVE";
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "ViewTitle";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = v170;
        TextLabel.TextSize = portrait and 15 or 20;
        TextLabel.TextColor3 = WHITE;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.ZIndex = 8;
        TextLabel.Parent = Frame4;
        InventoryChrome.Shadow(TextLabel);
        TextLabel.Position = UDim2.fromOffset(v166, 2);
        TextLabel.Size = UDim2.new(1, -(v166 + 6), 0, portrait and 20 or 24);
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        local v171 = seasonCountdownText(v165);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "SeasonSub";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI;
        TextLabel2.Text = v171;
        TextLabel2.TextSize = portrait and 10 or 12;
        TextLabel2.TextColor3 = GOLD;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel2.ZIndex = 8;
        TextLabel2.Parent = Frame4;
        TextLabel2.Position = UDim2.fromOffset(v166, portrait and 22 or 26);
        TextLabel2.Size = UDim2.new(1, -(v166 + 6), 0, 16);
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        table.insert(u123, {
            prefix = nil,
            label = TextLabel2
        });
    end;

    local function canLaunchSelectedRun() -- Line: 716
        -- upvalues: u116 (ref), u120 (ref), u110 (ref), DungeonConfig (ref), u111 (ref)
        local v172 = u116;

        if u120 or (not v172 or v172.backpackReady == false) then
            return false, "Loading...";
        end;

        if v172.inRun then
            return false, "Already in a Dungeon run";
        end;

        local party = v172.party;

        if party and (party.inParty and not party.isLeader) then
            return false, "Only Party Leader can launch";
        end;

        local v173;

        if u110 == "chill" then
            v173 = DungeonConfig.CHILL_DIFFICULTIES;
        else
            v173 = DungeonConfig.STANDARD_TIERS;
        end;

        local v174 = DungeonConfig.Difficulty(u111);

        if v174.mode ~= u110 then
            v174 = v173[1];
        end;

        local v175 = tonumber(v172.rankTierIndex) or 1;
        local v176 = tonumber(v172.rp) or 0;
        local v177 = tonumber(v172.level) or 1;
        local v178;

        if typeof(v172.bestTimes) == "table" then
            v178 = v172.bestTimes;
        else
            v178 = nil;
        end;

        local v179 = v172.isStudio == true;
        local v180, v181 = DungeonConfig.CanEnterDifficulty(v174, v177, v175, v178, v176);

        if not (v179 or v180) then
            return false, "Locked: " .. (v181 or "Requirements not met");
        end;

        if party and party.inParty then
            local v182 = 0;

            for _, v in ipairs(party.members or {}) do
                if not (v.leader or v.ready) then
                    v182 = v182 + 1;
                end;

                local v183 = tonumber(v.tierIndex) or 1;
                local v184 = tonumber(v.chillTier) or math.max(0, v183 - 1);

                if not v179 then
                    local v185;

                    if u110 == "standard" then
                        v185 = false;
                    else
                        v185 = v184 < v174.minTierIndex;
                    end;

                    if v185 then
                        return false, "Locked: " .. tostring(v.name) .. " below gate";
                    end;
                end;
            end;

            if v182 > 0 then
                return false, string.format("Waiting for %d %s to Ready", v182, v182 == 1 and "player" or "players");
            end;
        end;

        return true, nil;
    end;

    local function renderPlayMode(p186: boolean) -- Line: 760
        -- upvalues: u116 (ref), Frame5 (copy), DungeonUiScale (ref), ScreenGui (copy), u124 (ref), u110 (ref), u111 (ref), u112 (ref), DungeonConfig (ref), computeDivergentStats (copy), u114 (ref), u113 (ref), Dungeon (copy), GameAudio (ref), u117 (ref), u127 (ref), u118 (ref), EMERALD (ref), ERROR_TEXT (ref), FONT_SEMI (ref), u86 (copy), DungeonMenuTheme (ref), EMERALD_INK (ref), WHITE (ref), u120 (ref), KEY_DIM (ref), MUTED (ref), VIOLET_INK (ref), KEY_IDLE (ref), u98 (ref), u99 (copy), u104 (ref), u105 (ref), u106 (ref), goView (copy), u101 (ref), VIOLET (ref), comma (ref), FONT (ref), INSET (ref), InventoryChrome (ref), GOLD (ref), FONT_MEDIUM (ref), TRACK (ref), ROW_ME_BG (ref), elementVisual (ref), drawElemIcon (ref), WELL (ref), u108 (copy)
        local v187 = u116;
        local X = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).X;
        local math_max_ret = math.max(300, X);
        local Y = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).Y;
        local math_max_ret2 = math.max(200, Y);
        local portrait = u124.portrait;
        local compactH = u124.compactH;
        local v188 = portrait or math_max_ret < 560;
        local u189;

        if v187 then
            u189 = v187.party;
        else
            u189 = v187;
        end;

        if u189 and u189.inParty then
            if typeof(u189.mode) == "string" then
                u110 = u189.mode;
            end;

            if typeof(u189.difficulty) == "string" then
                u111 = u189.difficulty;
            end;

            if typeof(u189.corruption) == "number" then
                u112 = u189.corruption;
            end;
        end;

        local u190 = not (u189 and u189.inParty and not u189.isLeader);
        local v191 = DungeonConfig.Mode(u110);
        local v192;

        if u110 == "chill" then
            v192 = DungeonConfig.CHILL_DIFFICULTIES;
        else
            v192 = DungeonConfig.STANDARD_TIERS;
        end;

        local v193 = DungeonConfig.Difficulty(u111);

        if v193.mode ~= u110 then
            v193 = v192[1];
            u111 = v193.key;
        end;

        local v194;

        if u110 == "chill" then
            v194 = DungeonConfig.Corruption(u112);
        else
            v194 = DungeonConfig.CORRUPTION_LEVELS[0];
        end;

        local u195 = v187 and (tonumber(v187.rankTierIndex) or 1) or 1;
        local u196 = v187 and (tonumber(v187.rp) or 0) or 0;
        local v197 = v187 and (tonumber(v187.level) or 1) or 1;
        local v198;

        if v187 and typeof(v187.bestTimes) == "table" then
            v198 = v187.bestTimes;
        else
            v198 = nil;
        end;

        local v199;

        if v187 == nil then
            v199 = false;
        else
            v199 = v187.isStudio == true;
        end;

        local v200, v201 = computeDivergentStats(v187);
        local v202 = v187 and (tonumber(v187.winStreak) or 0) or 0;
        local v203;

        if v187 and typeof(v187.cw) == "table" then
            v203 = v187.cw;
        else
            v203 = nil;
        end;

        local u204;

        if v203 then
            local v205 = tonumber(v203.div) or 0;
            u204 = math.clamp(v205, 0, DungeonConfig.CW_MAX_DIV);
        else
            u204 = 0;
        end;

        local v206 = DungeonConfig.AscensionDiv(u204);
        local u207;

        if v203 then
            local v208 = tonumber(v203.step) or 1;
            u207 = math.clamp(v208, 1, v206.steps);
        else
            u207 = 1;
        end;

        local v209;

        if v203 and typeof(v203.code) == "string" then
            v209 = v203.code;
        else
            v209 = DungeonConfig.AscensionCode(u204, u207);
        end;

        local v210;

        if v203 and typeof(v203.name) == "string" then
            v210 = v203.name;
        else
            v210 = v206.name;
        end;

        local v211;

        if v203 == nil or v203.ascPending ~= true then
            v211 = false;
        else
            v211 = u204 < DungeonConfig.CW_MAX_DIV;
        end;

        local u212;

        if v203 and typeof(v203.index) == "number" then
            u212 = v203.index;
        else
            u212 = DungeonConfig.ProtocolIndex(u204, u207);
        end;

        local v213;

        if v187 == nil then
            v213 = false;
        else
            v213 = v187.isStudio == true;
        end;

        local u214;

        if v213 then
            u214 = DungeonConfig.PROTOCOL_MAX_INDEX;
        else
            u214 = u212;
        end;

        local math_clamp_ret = math.clamp(u114 or u212, 1, u214);
        local v215, v216 = DungeonConfig.ProtocolFromIndex(math_clamp_ret);
        local v217 = DungeonConfig.AscensionDiv(v215);
        local v218 = DungeonConfig.AscensionCode(v215, v216);
        local v219 = math_clamp_ret == u212;

        if u110 == "standard" then
            v193 = DungeonConfig.TierForDiv(v215);
            u111 = v193.key;
        end;

        if v211 and v219 then
            if u113 == nil then
                u113 = true;
            end;
        else
            u113 = nil;
        end;

        local u220;

        if u110 == "standard" then
            if v211 then
                if v219 then
                    u220 = u113 == true;
                else
                    u220 = v219;
                end;
            else
                u220 = v211;
            end;
        else
            u220 = false;
        end;

        local v221 = not v187 and "Loading..." or tostring(v187.rankName or "Glimmer III");

        local function syncPartyChoice() -- Line: 821
            -- upvalues: u190 (copy), u189 (copy), Dungeon (ref), u111 (ref), u110 (ref), u112 (ref)
            if u190 and (u189 and u189.inParty) then
                Dungeon:FireServer("partyConfig", u111, u110, u112);
            end;
        end;

        local function pickMode(p222: string, p223: string) -- Line: 827
            -- upvalues: u190 (copy), GameAudio (ref), u110 (ref), u111 (ref), u112 (ref), u117 (ref), u189 (copy), Dungeon (ref), u127 (ref)
            if not u190 then
                return;
            end;

            GameAudio.Play("TabSwitch");
            u110 = p222;
            u111 = p223;

            if u110 == "standard" then
                u112 = 0;
            end;

            u117 = nil;

            if u190 and (u189 and u189.inParty) then
                Dungeon:FireServer("partyConfig", u111, u110, u112);
            end;

            u127();
        end;

        local v224 = u117 and 26 or 0;
        local v225 = (portrait and 98 or 52) + v224;
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "PlayFooter";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = 10;
        Frame8.Parent = Frame5;
        Frame8.Position = UDim2.new(0, 0, 1, -v225);
        Frame8.Size = UDim2.new(1, 0, 0, v225);

        if u117 then
            local v226;

            if u118 then
                v226 = Color3.fromRGB(20, 74, 58);
            else
                v226 = Color3.fromRGB(92, 28, 42);
            end;

            local Frame9 = Instance.new("Frame");
            Frame9.Name = "NoticeWell";
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = 10;
            Frame9.Parent = Frame8;
            Frame9.BackgroundTransparency = 0;
            Frame9.BackgroundColor3 = v226;
            Frame9.Position = UDim2.fromOffset(0, 0);
            Frame9.Size = UDim2.new(1, 0, 0, 22);
            local v227;

            if u118 then
                v227 = EMERALD;
            else
                v227 = ERROR_TEXT;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Notice";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI;
            TextLabel.Text = u117;
            TextLabel.TextSize = 12;
            TextLabel.TextColor3 = v227;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.ZIndex = 11;
            TextLabel.Parent = Frame9;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.Position = UDim2.fromOffset(8, 0);
            TextLabel.Size = UDim2.new(1, -16, 1, 0);
        end;

        local v228, v229 = DungeonConfig.CanEnterDifficulty(v193, v197, u195, v198, u196);
        local v230 = not v199 and not v228;
        local v231 = {};
        local v232 = 0;
        local v233 = false;

        if u189 and u189.inParty then
            for _, v in ipairs(u189.members or {}) do
                if v.userId == u86.UserId then
                    v233 = v.ready == true;
                end;

                if not (v.leader or v.ready) then
                    v232 = v232 + 1;
                end;

                local v234 = tonumber(v.tierIndex) or 1;
                local v235 = tonumber(v.chillTier) or math.max(0, v234 - 1);

                if not v199 then
                    local v236;

                    if u110 == "standard" then
                        v236 = false;
                    else
                        v236 = v235 < v193.minTierIndex;
                    end;

                    if v236 then
                        local v237 = tostring(v.name);
                        table.insert(v231, v237);
                    end;
                end;
            end;
        end;

        local v238;

        if u110 == "chill" then
            v238 = string.format("Enter Chill (%s · C%d) - FREE", v193.shortName, u112);
        elseif u220 then
            v238 = string.format("Start Ascension Match (A%d -> A%d) - FREE", u204, u204 + 1);
        else
            v238 = string.format("Enter %s (%s · %s) - FREE", v191.shortName, v193.shortName, v218);
        end;

        local u239 = true;
        local v240;

        if u110 == "chill" then
            v240 = DungeonMenuTheme.KEY_EMERALD;
        elseif u220 then
            v240 = DungeonMenuTheme.KEY_CRIMSON;
        else
            v240 = DungeonMenuTheme.KEY_HERO;
        end;

        local v241;

        if u110 == "chill" then
            v241 = EMERALD_INK;
        elseif u220 then
            v241 = WHITE;
        else
            v241 = DungeonMenuTheme.DARK_INK;
        end;

        local u242 = false;

        if u120 or (not v187 or v187.backpackReady == false) then
            v240 = KEY_DIM;
            v241 = MUTED;
            v238 = "Loading...";
            u239 = false;
        elseif v187.inRun then
            v240 = KEY_DIM;
            v241 = MUTED;
            v238 = "Already in a Dungeon run";
            u239 = false;
        elseif u189 and (u189.inParty and not u189.isLeader) then
            u242 = true;
            v238 = v233 and "Ready (Tap to Cancel)" or "Ready Up";

            if v233 then
                v240 = DungeonMenuTheme.KEY_EMERALD;
            else
                v240 = DungeonMenuTheme.KEY_VIOLET;
            end;

            if v233 then
                v241 = EMERALD_INK;
            else
                v241 = VIOLET_INK;
            end;
        elseif v230 then
            v238 = "Locked: " .. (v229 or "Requirements not met");
            v240 = KEY_DIM;
            v241 = MUTED;
            u239 = false;
        elseif #v231 > 0 then
            v238 = "Locked: " .. v231[1] .. " below gate";
            v240 = KEY_DIM;
            v241 = MUTED;
            u239 = false;
        elseif v232 > 0 then
            v238 = string.format("Waiting for %d %s to Ready", v232, v232 == 1 and "player" or "players");
            v240 = KEY_DIM;
            v241 = MUTED;
            u239 = false;
        end;

        local v243 = v224 + 4;

        if portrait then
            local math_floor_ret = math.floor((math_max_ret - 12) / 3);
            local v244, v245 = DungeonMenuTheme.Key(Frame8, "HistBtn", "Records", KEY_IDLE, WHITE, 11, function() -- Line: 924
                -- upvalues: u98 (ref), u127 (ref), u99 (ref), u117 (ref), GameAudio (ref)
                if u98 == "History" then
                    u127();

                    return;
                end;

                if u98 ~= "History" then
                    table.insert(u99, u98);

                    if #u99 > 8 then
                        table.remove(u99, 1);
                    end;

                    u98 = "History";
                end;

                u117 = nil;
                GameAudio.Play("TabSwitch");
                u127();
            end);
            v244.Position = UDim2.fromOffset(0, v243);
            v244.Size = UDim2.fromOffset(math_floor_ret, 44);
            v245.TextSize = 11;
            local v246, v247 = DungeonMenuTheme.Key(Frame8, "RanksBtn", "Ranks", KEY_IDLE, WHITE, 11, function() -- Line: 929
                -- upvalues: u98 (ref), u127 (ref), u99 (ref), u117 (ref), GameAudio (ref)
                if u98 == "Ranks" then
                    u127();

                    return;
                end;

                if u98 ~= "Ranks" then
                    table.insert(u99, u98);

                    if #u99 > 8 then
                        table.remove(u99, 1);
                    end;

                    u98 = "Ranks";
                end;

                u117 = nil;
                GameAudio.Play("TabSwitch");
                u127();
            end);
            local v248 = v246;
            v248.Position = UDim2.fromOffset(math_floor_ret + 6, v243);
            v248.Size = UDim2.fromOffset(math_floor_ret, 44);
            v247.TextSize = 11;
            local v249, v250 = DungeonMenuTheme.Key(Frame8, "LadderBtn", "Ladder", DungeonMenuTheme.KEY_GOLD, WHITE, 11, function() -- Line: 934
                -- upvalues: u104 (ref), u105 (ref), u106 (ref), u204 (copy), u207 (copy), goView (ref)
                u104 = u204;
                u105 = u207;
                u106 = true;
                goView("ProtocolLadder");
            end);
            v249.Position = UDim2.fromOffset((math_floor_ret + 6) * 2, v243);
            v249.Size = UDim2.fromOffset(math_max_ret - (math_floor_ret + 6) * 2, 44);
            v250.TextSize = 11;
            local v252, v253 = DungeonMenuTheme.Key(Frame8, "EnterCTA", v238, v240, v241, 11, function() -- Line: 942
                -- upvalues: u239 (ref), u117 (ref), u242 (ref), Dungeon (ref), u111 (ref), u110 (ref), u112 (ref), u220 (copy), math_clamp_ret (copy)
                if not u239 then
                    return;
                end;

                u117 = nil;

                if u242 then
                    Dungeon:FireServer("partyReady");

                    return;
                end;

                local v251;

                if u110 == "standard" then
                    v251 = math_clamp_ret;
                else
                    v251 = nil;
                end;

                Dungeon:FireServer("start", u111, u110, u112, u220, v251);
            end);
            v252.Interactable = u239;
            v252.Position = UDim2.fromOffset(0, v243 + 48);
            v252.Size = UDim2.new(1, 0, 0, 46);
            v253.TextSize = 13;
        else
            local v254 = p186 and 96 or 124;
            local v255 = v202 <= 0 and "Match Record" or string.format("Records (%dW)", v202);
            local v256, v257 = DungeonMenuTheme.Key(Frame8, "HistBtn", v255, KEY_IDLE, WHITE, 11, function() -- Line: 957
                -- upvalues: u98 (ref), u127 (ref), u99 (ref), u117 (ref), GameAudio (ref)
                if u98 == "History" then
                    u127();

                    return;
                end;

                if u98 ~= "History" then
                    table.insert(u99, u98);

                    if #u99 > 8 then
                        table.remove(u99, 1);
                    end;

                    u98 = "History";
                end;

                u117 = nil;
                GameAudio.Play("TabSwitch");
                u127();
            end);
            v256.Position = UDim2.fromOffset(0, v243);
            v256.Size = UDim2.fromOffset(v254, 44);
            v257.TextSize = p186 and 11 or 12;
            local v258, v259 = DungeonMenuTheme.Key(Frame8, "RanksBtn", "Rank Rewards", KEY_IDLE, WHITE, 11, function() -- Line: 962
                -- upvalues: u98 (ref), u101 (ref), u127 (ref), u99 (ref), u117 (ref), GameAudio (ref)
                if u98 == "Rewards" and u101 == "Ranks" then
                    u127();

                    return;
                end;

                if u98 ~= "Rewards" then
                    table.insert(u99, u98);

                    if #u99 > 8 then
                        table.remove(u99, 1);
                    end;

                    u98 = "Rewards";
                end;

                u101 = "Ranks";
                u117 = nil;
                GameAudio.Play("TabSwitch");
                u127();
            end);
            local v260 = v258;
            v260.Position = UDim2.fromOffset(v254 + 6, v243);
            v260.Size = UDim2.fromOffset(v254, 44);
            v259.TextSize = p186 and 11 or 12;
            local v261, v262 = DungeonMenuTheme.Key(Frame8, "LadderBtn", "Protocol Ladder", DungeonMenuTheme.KEY_GOLD, WHITE, 11, function() -- Line: 967
                -- upvalues: u104 (ref), u105 (ref), u106 (ref), u204 (copy), u207 (copy), goView (ref)
                u104 = u204;
                u105 = u207;
                u106 = true;
                goView("ProtocolLadder");
            end);
            v261.Position = UDim2.fromOffset((v254 + 6) * 2, v243);
            v261.Size = UDim2.fromOffset(v254 + 10, 44);
            v262.TextSize = p186 and 11 or 12;
            local math_clamp_ret2 = math.clamp(math_max_ret - ((v254 + 6) * 3 + 18), 210, 360);
            local v264, v265 = DungeonMenuTheme.Key(Frame8, "EnterCTA", v238, v240, v241, 11, function() -- Line: 977
                -- upvalues: u239 (ref), u117 (ref), u242 (ref), Dungeon (ref), u111 (ref), u110 (ref), u112 (ref), u220 (copy), math_clamp_ret (copy)
                if not u239 then
                    return;
                end;

                u117 = nil;

                if u242 then
                    Dungeon:FireServer("partyReady");

                    return;
                end;

                local v263;

                if u110 == "standard" then
                    v263 = math_clamp_ret;
                else
                    v263 = nil;
                end;

                Dungeon:FireServer("start", u111, u110, u112, u220, v263);
            end);
            v264.Interactable = u239;
            v264.AnchorPoint = Vector2.new(1, 0);
            v264.Position = UDim2.new(1, 0, 0, v243);
            v264.Size = UDim2.fromOffset(math_clamp_ret2, 46);
            v265.TextSize = p186 and 12 or 14;
        end;

        local math_max_ret3 = math.max(120, math_max_ret2 - v225 - 8);
        local v266, v267;

        if v188 then
            local Frame9 = Instance.new("Frame");
            Frame9.Name = "ModeRow";
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = 6;
            Frame9.Parent = Frame5;
            Frame9.Position = UDim2.fromOffset(0, 0);
            Frame9.Size = UDim2.new(1, 0, 0, 46);
            local v268;

            if u110 == "standard" then
                v268 = VIOLET;
            else
                v268 = KEY_IDLE;
            end;

            local v269;

            if u110 == "standard" then
                v269 = VIOLET_INK;
            else
                v269 = WHITE;
            end;

            local v270, v271 = DungeonMenuTheme.Key(Frame9, "Mode_standard", "Standard (4 Rooms)", v268, v269, 7, function() -- Line: 1003
                -- upvalues: DungeonConfig (ref), u195 (copy), u196 (copy), u190 (copy), GameAudio (ref), u110 (ref), u111 (ref), u112 (ref), u117 (ref), u189 (copy), Dungeon (ref), u127 (ref)
                local key = DungeonConfig.HighestStandardTier(u195, u196).key;

                if not u190 then
                    return;
                end;

                GameAudio.Play("TabSwitch");
                u110 = "standard";
                u111 = key;

                if u110 == "standard" then
                    u112 = 0;
                end;

                u117 = nil;

                if u190 and (u189 and u189.inParty) then
                    Dungeon:FireServer("partyConfig", u111, u110, u112);
                end;

                u127();
            end);
            v270.Size = UDim2.new(0.5, -3, 0, 44);
            v271.TextSize = 12;
            local v272;

            if u110 == "chill" then
                v272 = EMERALD;
            else
                v272 = KEY_IDLE;
            end;

            local v273;

            if u110 == "chill" then
                v273 = EMERALD_INK;
            else
                v273 = WHITE;
            end;

            local v274, v275 = DungeonMenuTheme.Key(Frame9, "Mode_chill", "Chill (3 Rooms)", v272, v273, 7, function() -- Line: 1008
                -- upvalues: u190 (copy), GameAudio (ref), u110 (ref), u111 (ref), u112 (ref), u117 (ref), u189 (copy), Dungeon (ref), u127 (ref)
                if not u190 then
                    return;
                end;

                GameAudio.Play("TabSwitch");
                u110 = "chill";
                u111 = "chill1";

                if u110 == "standard" then
                    u112 = 0;
                end;

                u117 = nil;

                if u190 and (u189 and u189.inParty) then
                    Dungeon:FireServer("partyConfig", u111, u110, u112);
                end;

                u127();
            end);
            v274.Position = UDim2.new(0.5, 3, 0, 0);
            v274.Size = UDim2.new(0.5, -3, 0, 44);
            v275.TextSize = 12;
            v266 = Instance.new("ScrollingFrame");
            v266.Name = "PlayScroll";
            v266.BackgroundTransparency = 1;
            v266.BorderSizePixel = 0;
            v266.Position = UDim2.fromOffset(0, 52);
            v266.Size = UDim2.new(1, 0, 0, (math.max(90, math_max_ret3 - 52)));
            v266.ScrollBarThickness = 4;
            v266.AutomaticCanvasSize = Enum.AutomaticSize.Y;
            v266.CanvasSize = UDim2.fromOffset(0, 0);
            v266.ZIndex = 5;
            v266.Parent = Frame5;
            v267 = math_max_ret - 6;
        else
            local math_floor_ret = math.floor(math_max_ret * 0.3);
            local math_clamp_ret2 = math.clamp(math_floor_ret, 210, 290);
            local Frame9 = Instance.new("Frame");
            Frame9.Name = "ModeCol";
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = 6;
            Frame9.Parent = Frame5;
            Frame9.Position = UDim2.fromOffset(0, 0);
            Frame9.Size = UDim2.fromOffset(math_clamp_ret2, math_max_ret3);
            local Color3_fromRGB_ret5 = Color3.fromRGB(162, 128, 34);
            local Frame10 = Instance.new("Frame");
            Frame10.Name = "WeeklyTag";
            Frame10.BackgroundTransparency = 1;
            Frame10.BorderSizePixel = 0;
            Frame10.ZIndex = 7;
            Frame10.Parent = Frame9;
            Frame10.BackgroundTransparency = 0;
            Frame10.BackgroundColor3 = Color3_fromRGB_ret5;
            Frame10.Size = UDim2.new(1, 0, 0, 24);
            local string_format_ret = string.format("Weekly Points: %s / %s", comma(v200), comma(v201));
            local DARK_INK2 = DungeonMenuTheme.DARK_INK;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "L";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT;
            TextLabel.Text = string_format_ret;
            TextLabel.TextSize = 11;
            TextLabel.TextColor3 = DARK_INK2;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.ZIndex = 8;
            TextLabel.Parent = Frame10;
            TextLabel.Position = UDim2.fromOffset(8, 0);
            TextLabel.Size = UDim2.new(1, -16, 1, 0);
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            local v276 = {
                {
                    key = "standard",
                    title = "Standard Play",
                    sub = "4 Rooms · Ranked Push",
                    extra = string.format("Rank %s · %s", v209, v210),
                    accent = VIOLET,
                    bg = Color3.fromRGB(48, 34, 96),
                    defaultDiff = DungeonConfig.HighestStandardTier(u195, u196).key
                },
                {
                    key = "chill",
                    title = "Chill Play",
                    sub = "3 Rooms · Divergent Casual",
                    extra = "Unranked · Weekly Pts & XP",
                    defaultDiff = "chill1",
                    accent = EMERALD,
                    bg = Color3.fromRGB(16, 62, 68)
                }
            };
            local v277 = compactH and 88 or 108;

            for i, v in ipairs(v276) do
                local v278 = u110 == v.key;
                local v279;

                if v278 then
                    v279 = v.bg;
                else
                    v279 = INSET;
                end;

                local v280 = DungeonMenuTheme.Panel(Frame9, "Mode_" .. v.key, v279, 7, v278 and 0.02 or 0.14);
                v280.Position = UDim2.fromOffset(0, 30 + (i - 1) * (v277 + 10));
                v280.Size = UDim2.new(1, 0, 0, v277);
                local v281;

                if v278 then
                    v281 = v.accent;
                else
                    v281 = KEY_DIM;
                end;

                local Frame11 = Instance.new("Frame");
                Frame11.Name = "Accent";
                Frame11.BackgroundTransparency = 1;
                Frame11.BorderSizePixel = 0;
                Frame11.ZIndex = 8;
                Frame11.Parent = v280;
                Frame11.BackgroundTransparency = 0;
                Frame11.BackgroundColor3 = v281;
                Frame11.Position = UDim2.fromOffset(6, 6);
                Frame11.Size = UDim2.new(0, 4, 1, -14);
                local title = v.title;
                local v282;

                if v278 then
                    v282 = WHITE;
                else
                    v282 = MUTED;
                end;

                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "T";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT;
                TextLabel2.Text = title;
                TextLabel2.TextSize = compactH and 14 or 17;
                TextLabel2.TextColor3 = v282;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.ZIndex = 8;
                TextLabel2.Parent = v280;
                InventoryChrome.Shadow(TextLabel2);
                TextLabel2.Position = UDim2.fromOffset(18, 10);
                TextLabel2.Size = UDim2.new(1, -28, 0, 22);
                local sub = v.sub;
                local v283;

                if v278 then
                    v283 = v.accent;
                else
                    v283 = MUTED;
                end;

                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "S";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT_SEMI;
                TextLabel3.Text = sub;
                TextLabel3.TextSize = 11;
                TextLabel3.TextColor3 = v283;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.ZIndex = 8;
                TextLabel3.Parent = v280;
                TextLabel3.Position = UDim2.fromOffset(18, 34);
                TextLabel3.Size = UDim2.new(1, -28, 0, 16);
                local extra = v.extra;
                local v284;

                if v278 then
                    v284 = GOLD;
                else
                    v284 = MUTED;
                end;

                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "E";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_SEMI;
                TextLabel4.Text = extra;
                TextLabel4.TextSize = 11;
                TextLabel4.TextColor3 = v284;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel4.ZIndex = 8;
                TextLabel4.Parent = v280;
                TextLabel4.Position = UDim2.fromOffset(18, v277 - 30);
                TextLabel4.Size = UDim2.new(1, -28, 0, 18);
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                local TextButton2 = Instance.new("TextButton");
                TextButton2.BackgroundTransparency = 1;
                TextButton2.Text = "";
                TextButton2.Size = UDim2.fromScale(1, 1);
                TextButton2.ZIndex = 10;
                TextButton2.Selectable = true;
                TextButton2.Parent = v280;
                TextButton2.Activated:Connect(function() -- Line: 1088
                    -- upvalues: v (copy), u190 (copy), GameAudio (ref), u110 (ref), u111 (ref), u112 (ref), u117 (ref), u189 (copy), Dungeon (ref), u127 (ref)
                    local key = v.key;
                    local defaultDiff = v.defaultDiff;

                    if not u190 then
                        return;
                    end;

                    GameAudio.Play("TabSwitch");
                    u110 = key;
                    u111 = defaultDiff;

                    if u110 == "standard" then
                        u112 = 0;
                    end;

                    u117 = nil;

                    if u190 and (u189 and u189.inParty) then
                        Dungeon:FireServer("partyConfig", u111, u110, u112);
                    end;

                    u127();
                end);
            end;

            v266 = Instance.new("ScrollingFrame");
            v266.Name = "PlayScroll";
            v266.BackgroundTransparency = 1;
            v266.BorderSizePixel = 0;
            v266.Position = UDim2.fromOffset(math_clamp_ret2 + 14, 0);
            v266.Size = UDim2.new(1, -(math_clamp_ret2 + 14), 0, math_max_ret3);
            v266.ScrollBarThickness = 4;
            v266.AutomaticCanvasSize = Enum.AutomaticSize.Y;
            v266.CanvasSize = UDim2.fromOffset(0, 0);
            v266.ZIndex = 5;
            v266.Parent = Frame5;
            v267 = math_max_ret - math_clamp_ret2 - 22;
        end;

        local v285 = 0;
        local v286;

        if u110 == "standard" then
            v286 = v188 and 104 or 112;
        else
            v286 = v188 and 86 or 92;
        end;

        local Panel = DungeonMenuTheme.Panel;
        local v287;

        if u110 == "chill" then
            v287 = Color3.fromRGB(14, 48, 56);
        else
            v287 = Color3.fromRGB(24, 28, 64);
        end;

        local v288 = Panel(v266, "AscensionWell", v287, 6, 0.04);
        v288.Position = UDim2.fromOffset(0, v285);
        v288.Size = UDim2.new(1, -6, 0, v286);
        local v289;

        if u110 == "chill" then
            v289 = EMERALD;
        elseif u220 then
            v289 = DungeonMenuTheme.CRIMSON;
        else
            v289 = VIOLET;
        end;

        local Frame9 = Instance.new("Frame");
        Frame9.Name = "ModeStripe";
        Frame9.BackgroundTransparency = 1;
        Frame9.BorderSizePixel = 0;
        Frame9.ZIndex = 7;
        Frame9.Parent = v288;
        Frame9.BackgroundTransparency = 0;
        Frame9.BackgroundColor3 = v289;
        Frame9.Position = UDim2.fromOffset(8, 7);
        Frame9.Size = UDim2.fromOffset(146, 20);
        local v290;

        if v289.R * 0.299 + v289.G * 0.587 + v289.B * 0.114 > 0.36 then
            v290 = VIOLET_INK;
        else
            v290 = WHITE;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "L";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = u110 == "chill" and "CHILL · DIVERGENT" or "STANDARD · RANKED";
        TextLabel.TextSize = 10;
        TextLabel.TextColor3 = v290;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.ZIndex = 8;
        TextLabel.Parent = Frame9;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Size = UDim2.fromScale(1, 1);

        if u110 == "standard" then
            local v291;

            if u220 then
                v291 = DungeonMenuTheme.CRIMSON;
            else
                v291 = v217.accent;
            end;

            local Frame10 = Instance.new("Frame");
            Frame10.Name = "CodePill";
            Frame10.BackgroundTransparency = 1;
            Frame10.BorderSizePixel = 0;
            Frame10.ZIndex = 8;
            Frame10.Parent = v288;
            Frame10.BackgroundTransparency = 0;
            Frame10.BackgroundColor3 = v291;
            Frame10.Position = UDim2.fromOffset(10, 32);
            Frame10.Size = UDim2.fromOffset(62, 24);

            if u220 then
                v218 = "A" .. tostring(u204 + 1);
            end;

            local v292;

            if v291.R * 0.299 + v291.G * 0.587 + v291.B * 0.114 > 0.36 then
                v292 = VIOLET_INK;
            else
                v292 = WHITE;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "L";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT;
            TextLabel2.Text = v218;
            TextLabel2.TextSize = 12;
            TextLabel2.TextColor3 = v292;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.ZIndex = 9;
            TextLabel2.Parent = Frame10;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.Size = UDim2.fromScale(1, 1);
            local v293 = v211 and v219;
            local v294 = v188 and 112 or 132;
            local v295 = (not v293 and 0 or v294 + 8) + 104;
            local v296;

            if u220 then
                v296 = string.format("Ascension Match · %s", DungeonConfig.AscensionDiv(u204 + 1).name);
            else
                v296 = string.format("%s · Step %d/%d", v217.name, v216, v217.steps);
            end;

            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Title";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT;
            TextLabel3.Text = v296;
            TextLabel3.TextSize = v188 and 13 or 18;
            TextLabel3.TextColor3 = WHITE;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.ZIndex = 8;
            TextLabel3.Parent = v288;
            InventoryChrome.Shadow(TextLabel3);
            TextLabel3.Position = UDim2.fromOffset(80, 30);
            TextLabel3.Size = UDim2.new(1, -(v295 + 84), 0, 26);
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            local v297;

            if v219 then
                v297 = string.format("Your top step %s · %s · %s", v209, v193.name, v221);
            else
                v297 = string.format("Replaying below your top step %s (no progress) · %s", v209, v193.name);
            end;

            local v298;

            if v219 then
                v298 = MUTED;
            else
                v298 = GOLD;
            end;

            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "RankLine";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_MEDIUM;
            TextLabel4.Text = v297;
            TextLabel4.TextSize = v188 and 10 or 12;
            TextLabel4.TextColor3 = v298;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.ZIndex = 8;
            TextLabel4.Parent = v288;
            TextLabel4.Position = UDim2.fromOffset(10, 62);
            TextLabel4.Size = UDim2.new(1, -(v295 + 16), 0, 18);
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            local Frame11 = Instance.new("Frame");
            Frame11.Name = "StepTrack";
            Frame11.BackgroundTransparency = 1;
            Frame11.BorderSizePixel = 0;
            Frame11.ZIndex = 8;
            Frame11.Parent = v288;
            Frame11.BackgroundTransparency = 0;
            Frame11.BackgroundColor3 = TRACK;
            Frame11.Position = UDim2.fromOffset(10, v286 - 22);
            Frame11.Size = UDim2.new(1, -(v295 + 20), 0, 8);
            local Frame12 = Instance.new("Frame");
            Frame12.Name = "Fill";
            Frame12.BackgroundTransparency = 1;
            Frame12.BorderSizePixel = 0;
            Frame12.ZIndex = 9;
            Frame12.Parent = Frame11;
            Frame12.BackgroundTransparency = 0;
            Frame12.BackgroundColor3 = v291;
            Frame12.Size = UDim2.fromScale(math.clamp(math_clamp_ret / DungeonConfig.PROTOCOL_MAX_INDEX, 0.03, 1), 1);

            local function stepTo(p299: number) -- Line: 1159
                -- upvalues: u190 (copy), u214 (copy), math_clamp_ret (copy), GameAudio (ref), u114 (ref), u212 (copy), u111 (ref), DungeonConfig (ref), u117 (ref), u189 (copy), Dungeon (ref), u110 (ref), u112 (ref), u127 (ref)
                if not u190 then
                    return;
                end;

                local math_clamp_ret2 = math.clamp(p299, 1, u214);

                if math_clamp_ret2 == math_clamp_ret then
                    return;
                end;

                GameAudio.Play("TabSwitch");
                local v300;

                if math_clamp_ret2 == u212 then
                    v300 = nil;
                else
                    v300 = math_clamp_ret2;
                end;

                u114 = v300;
                u111 = DungeonConfig.TierForDiv((DungeonConfig.ProtocolFromIndex(math_clamp_ret2))).key;
                u117 = nil;

                if u190 and (u189 and u189.inParty) then
                    Dungeon:FireServer("partyConfig", u111, u110, u112);
                end;

                u127();
            end;

            local v301;

            if u190 then
                v301 = math_clamp_ret > 1;
            else
                v301 = u190;
            end;

            local v302;

            if u190 then
                v302 = math_clamp_ret < u214;
            else
                v302 = u190;
            end;

            local v303;

            if v301 then
                v303 = KEY_IDLE;
            else
                v303 = KEY_DIM;
            end;

            local v304, v305 = DungeonMenuTheme.Key(v288, "StepMinus", "-", v303, WHITE, 9, function() -- Line: 1172
                -- upvalues: stepTo (copy), math_clamp_ret (copy)
                stepTo(math_clamp_ret - 1);
            end);
            v304.Interactable = v301;
            v304.AnchorPoint = Vector2.new(1, 0.5);
            v304.Position = UDim2.new(1, -60, 0.5, 0);
            v304.Size = UDim2.fromOffset(44, 44);
            v305.TextSize = 18;
            local v306;

            if v302 then
                v306 = KEY_IDLE;
            else
                v306 = KEY_DIM;
            end;

            local v307, v308 = DungeonMenuTheme.Key(v288, "StepPlus", "+", v306, WHITE, 9, function() -- Line: 1180
                -- upvalues: stepTo (copy), math_clamp_ret (copy)
                stepTo(math_clamp_ret + 1);
            end);
            local v309 = v307;
            v309.Interactable = v302;
            v309.AnchorPoint = Vector2.new(1, 0.5);
            v309.Position = UDim2.new(1, -10, 0.5, 0);
            v309.Size = UDim2.fromOffset(44, 44);
            v308.TextSize = 18;

            if v293 then
                local v310 = "A" .. tostring(u204 + 1);
                local v311;

                if u220 then
                    v311 = DungeonMenuTheme.KEY_CRIMSON;
                else
                    v311 = KEY_IDLE;
                end;

                local v312;

                if u220 then
                    v312 = string.format("Trial %s: ON", v310);
                else
                    v312 = string.format("Trial %s: OFF", v310);
                end;

                local v313, v314 = DungeonMenuTheme.Key(v288, "AscTrialBtn", v312, v311, WHITE, 9, function() -- Line: 1193
                    -- upvalues: u190 (copy), u113 (ref), u127 (ref)
                    if not u190 then
                        return;
                    end;

                    u113 = u113 ~= true;
                    u127();
                end);
                v313.Interactable = u190;
                v313.AnchorPoint = Vector2.new(1, 0.5);
                v313.Position = UDim2.new(1, -112, 0.5, 0);
                v313.Size = UDim2.fromOffset(v294, 44);
                v314.TextSize = 12;
            end;
        else
            local string_format_ret = string.format("%s · %s (%d/%d)", v193.name, v194.name, v194.level, DungeonConfig.CORRUPTION_MAX);
            local accent = v194.accent;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "CHead";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT;
            TextLabel2.Text = string_format_ret;
            TextLabel2.TextSize = v188 and 13 or 16;
            TextLabel2.TextColor3 = accent;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.ZIndex = 8;
            TextLabel2.Parent = v288;
            InventoryChrome.Shadow(TextLabel2);
            TextLabel2.Position = UDim2.fromOffset(10, 32);
            TextLabel2.Size = UDim2.new(1, -120, 0, 22);
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            local summary = v194.summary;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "CDesc";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_MEDIUM;
            TextLabel3.Text = summary;
            TextLabel3.TextSize = 11;
            TextLabel3.TextColor3 = MUTED;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.ZIndex = 8;
            TextLabel3.Parent = v288;
            TextLabel3.Position = UDim2.fromOffset(10, 56);
            TextLabel3.Size = UDim2.new(1, -120, 0, 18);
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            local v315;

            if u112 > 0 and u190 then
                v315 = KEY_IDLE;
            else
                v315 = KEY_DIM;
            end;

            local v316, v317 = DungeonMenuTheme.Key(v288, "CMinus", "-", v315, WHITE, 9, function() -- Line: 1216
                -- upvalues: u190 (copy), u112 (ref), u189 (copy), Dungeon (ref), u111 (ref), u110 (ref), u127 (ref)
                if not u190 or u112 <= 0 then
                    return;
                end;

                u112 = u112 - 1;

                if u190 and (u189 and u189.inParty) then
                    Dungeon:FireServer("partyConfig", u111, u110, u112);
                end;

                u127();
            end);
            local v318 = v316;
            local v319;

            if u190 then
                v319 = u112 > 0;
            else
                v319 = u190;
            end;

            v318.Interactable = v319;
            v318.AnchorPoint = Vector2.new(1, 0.5);
            v318.Position = UDim2.new(1, -60, 0.5, 0);
            v318.Size = UDim2.fromOffset(44, 44);
            v317.TextSize = 18;
            local v320;

            if u112 < DungeonConfig.CORRUPTION_MAX and u190 then
                v320 = KEY_IDLE;
            else
                v320 = KEY_DIM;
            end;

            local v321, v322 = DungeonMenuTheme.Key(v288, "CPlus", "+", v320, WHITE, 9, function() -- Line: 1228
                -- upvalues: u190 (copy), u112 (ref), DungeonConfig (ref), u189 (copy), Dungeon (ref), u111 (ref), u110 (ref), u127 (ref)
                if not u190 or u112 >= DungeonConfig.CORRUPTION_MAX then
                    return;
                end;

                u112 = u112 + 1;

                if u190 and (u189 and u189.inParty) then
                    Dungeon:FireServer("partyConfig", u111, u110, u112);
                end;

                u127();
            end);
            local v323;

            if u190 then
                v323 = u112 < DungeonConfig.CORRUPTION_MAX;
            end;

            v321.Interactable = v323;
            v321.AnchorPoint = Vector2.new(1, 0.5);
            v321.Position = UDim2.new(1, -10, 0.5, 0);
            v321.Size = UDim2.fromOffset(44, 44);
            v322.TextSize = 18;
        end;

        local v324 = v285 + (v286 + 8);
        local v325 = #v192;
        local v326 = (v188 or v267 < 420) and 3 or v325;
        local math_ceil_ret = math.ceil(v325 / v326);
        local v327 = math_ceil_ret * 48 + (math_ceil_ret - 1) * 6;
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "DiffRow";
        Frame10.BackgroundTransparency = 1;
        Frame10.BorderSizePixel = 0;
        Frame10.ZIndex = 6;
        Frame10.Parent = v266;
        Frame10.Position = UDim2.fromOffset(0, v324);
        Frame10.Size = UDim2.new(1, -6, 0, v327);

        for i, v in ipairs(v192) do
            local v328 = DungeonConfig.CanEnterDifficulty(v, v197, u195, v198, u196);
            local u329, u330;

            if u110 == "standard" then
                local v331, v332 = DungeonConfig.TierProtocolSpan(v.key);
                u329 = v331;
                u330 = v332;

                if u329 <= u214 then
                    v328 = true;
                else
                    v328 = false;
                end;
            else
                u330 = 1;
                u329 = 1;
            end;

            local u333 = not v199 and not v328;
            local v334 = u111 == v.key;
            local v335;

            if v334 then
                v335 = ROW_ME_BG;
            elseif u333 then
                v335 = KEY_DIM;
            else
                v335 = INSET;
            end;

            local v336 = DungeonMenuTheme.Tile(Frame10, "Diff_" .. v.key, v335, 7, v334 and 0.02 or 0.1);
            local v337 = (i - 1) % v326;
            local math_floor_ret = math.floor((i - 1) / v326);
            local math_floor_ret2 = math.floor(v337 * 6 / v326 + 0.5);
            local math_floor_ret3 = math.floor((v326 - 1 - v337) * 6 / v326 + 0.5);
            v336.Size = UDim2.new(1 / v326, -(math_floor_ret2 + math_floor_ret3), 0, 48);
            v336.Position = UDim2.new(v337 / v326, math_floor_ret2, 0, math_floor_ret * 54);

            if v334 then
                local accent = v.accent;
                local Frame11 = Instance.new("Frame");
                Frame11.Name = "SelBar";
                Frame11.BackgroundTransparency = 1;
                Frame11.BorderSizePixel = 0;
                Frame11.ZIndex = 8;
                Frame11.Parent = v336;
                Frame11.BackgroundTransparency = 0;
                Frame11.BackgroundColor3 = accent;
                Frame11.Position = UDim2.fromOffset(4, 3);
                Frame11.Size = UDim2.new(1, -8, 0, 3);
            end;

            local shortName = v.shortName;
            local v338;

            if u333 then
                v338 = MUTED;
            else
                v338 = WHITE;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Name";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = shortName;
            TextLabel2.TextSize = p186 and 12 or 13;
            TextLabel2.TextColor3 = v338;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.ZIndex = 8;
            TextLabel2.Parent = v336;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.Position = UDim2.fromOffset(4, 6);
            TextLabel2.Size = UDim2.new(1, -8, 0, 18);
            local v339;

            if u333 then
                if u110 == "standard" then
                    local v340, v341 = DungeonConfig.ProtocolFromIndex(u329);
                    v339 = "Reach " .. DungeonConfig.AscensionCode(v340, v341);
                else
                    local v342 = DungeonConfig.CHILL_DIFFICULTIES[math.max(1, v.minTierIndex)];
                    v339 = not v342 and "Locked" or "Clear " .. v342.shortName;
                end;
            elseif u110 == "standard" then
                v339 = string.format("%s · RP x%g", DungeonConfig.TierProtocolLabel(v.key), v.rpMult);
            else
                v339 = string.format("HP x%g", v.hpMult);
            end;

            local v343;

            if u333 then
                v343 = ERROR_TEXT;
            else
                v343 = v.accent;
            end;

            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Sub";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_SEMI;
            TextLabel3.Text = v339;
            TextLabel3.TextSize = 10;
            TextLabel3.TextColor3 = v343;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.ZIndex = 8;
            TextLabel3.Parent = v336;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.Position = UDim2.fromOffset(4, 25);
            TextLabel3.Size = UDim2.new(1, -8, 0, 16);
            local TextButton2 = Instance.new("TextButton");
            TextButton2.BackgroundTransparency = 1;
            TextButton2.Text = "";
            TextButton2.Size = UDim2.fromScale(1, 1);
            TextButton2.ZIndex = 9;
            TextButton2.Selectable = true;
            TextButton2.Parent = v336;
            TextButton2.Activated:Connect(function() -- Line: 1311
                -- upvalues: u190 (copy), u110 (ref), u333 (copy), u214 (copy), u329 (ref), u330 (ref), u114 (ref), u212 (copy), GameAudio (ref), u111 (ref), v (copy), u117 (ref), u189 (copy), Dungeon (ref), u112 (ref), u127 (ref)
                if not u190 then
                    return;
                end;

                if u110 == "standard" then
                    if u333 then
                        return;
                    end;

                    local math_clamp_ret2 = math.clamp(u214, u329, u330);

                    if math_clamp_ret2 == u212 then
                        math_clamp_ret2 = nil;
                    end;

                    u114 = math_clamp_ret2;
                end;

                GameAudio.Play("TabSwitch");
                u111 = v.key;
                u117 = nil;

                if u190 and (u189 and u189.inParty) then
                    Dungeon:FireServer("partyConfig", u111, u110, u112);
                end;

                u127();
            end);
        end;

        local v344 = v324 + (v327 + 8);
        local v345 = DungeonConfig.CurrencyWarsScale(v215, v216, 1, false, u220, false);
        local v346;

        if u110 == "standard" then
            v346 = v345.hpMult;
        else
            v346 = math.floor(v193.hpMult * v194.hpMult * 100 + 0.5) / 100;
        end;

        local v347 = DungeonConfig.WeeklyPointsForRun(v191.rooms, true, u111, u110, u112);
        local v348 = DungeonConfig.DelveXpForRun(v191.rooms, true, u111, u110, u112);
        local v349 = DungeonConfig.StarfallPrismsForClear(u111, u110);
        local v350 = DungeonConfig.PoolTier(u110, u111, u112);
        local v351 = DungeonConfig.WinBonusRolls(u111, u110, u112);
        local v352 = DungeonConfig.WinBonusChestRange(v350);
        local v353 = DungeonConfig.ChillMobPrismChance(u111, u112) * 100 + 0.5;
        local math_floor_ret = math.floor(v353);
        local v354 = DungeonConfig.ChillPrismCap(u111, u112);
        local v355 = DungeonConfig.SwarmLevelOf(u111, u110, u112);
        local v356 = v355 < 1 and "" or string.format(" · Swarm %d", v355);
        local v357 = DungeonConfig.TIER_DEF_BONUS[u111] or 0;
        local v358;

        if u110 == "standard" then
            v358 = v357 + v345.defBonus;
        else
            v358 = v357 + u112 * 20;
        end;

        local v359;

        if u110 == "standard" then
            if u220 then
                v359 = math.clamp(v206.affixCount + 1, 3, 4);
            else
                v359 = v217.affixCount;
            end;
        else
            v359 = 0;
        end;

        local v360 = v359 <= 0 and "" or string.format(" · %d Affix%s", v359, v359 == 1 and "" or "es");
        local v361 = {};
        local v362 = {
            k = "Weekly Points on Clearance",
            v = "+" .. comma(v347),
            col = GOLD
        };
        local v363 = {
            k = "Delve XP on Clearance",
            v = "+" .. comma(v348),
            col = EMERALD
        };
        local v364 = {
            k = "Starfall Prisms & Boss Drops"
        };
        local v365;

        if u110 == "standard" then
            v365 = string.format("+%d Prisms · %dx (%s)", v349, v351, v352);
        else
            v365 = string.format("%d%% Mob (max %d) · %dx (%s)", math_floor_ret, v354, v351, v352);
        end;

        v364.v = v365;
        v364.col = WHITE;
        v361[1], v361[2], v361[3], v361[4] = v362, v363, v364, {
    k = "Combat Scaling",
    v = string.format("%d Rooms · HP x%g · DEF +%d%s%s", v191.rooms, v346, v358, v360, v356),
    col = DungeonMenuTheme.FROST
};
        local v366 = #v361 * 30 + 16;
        local v367 = DungeonMenuTheme.Panel(v266, "ClearanceTable", INSET, 6, 0.08);
        v367.Position = UDim2.fromOffset(0, v344);
        v367.Size = UDim2.new(1, -6, 0, v366);

        for i, v in ipairs(v361) do
            local v368 = 6 + (i - 1) * 30;
            local k = v.k;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "K_" .. i;
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = k;
            TextLabel2.TextSize = v188 and 11 or 12;
            TextLabel2.TextColor3 = MUTED;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.ZIndex = 8;
            TextLabel2.Parent = v367;
            TextLabel2.Position = UDim2.fromOffset(14, v368);
            TextLabel2.Size = UDim2.new(0.48, -14, 0, 26);
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            local v2 = v.v;
            local col = v.col;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "V_" .. i;
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_SEMI;
            TextLabel3.Text = v2;
            TextLabel3.TextSize = v188 and 11 or 13;
            TextLabel3.TextColor3 = col;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.ZIndex = 8;
            TextLabel3.Parent = v367;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel3.Position = UDim2.new(0.48, 4, 0, v368);
            TextLabel3.Size = UDim2.new(0.52, -18, 0, 26);
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;

            if i < #v361 then
                local v369 = DungeonMenuTheme.Hairline(v367, "HL_" .. i, nil, 0.82, 7);
                v369.Position = UDim2.fromOffset(14, v368 + 28);
                v369.Size = UDim2.new(1, -28, 0, 1);
            end;
        end;

        local v370 = v344 + (v366 + 8);
        local v371 = (not v187 or typeof(v187.activeWeapon) ~= "string") and "blade" or v187.activeWeapon;
        local v372 = DungeonConfig.WeaponByKey(v371);
        local v373;

        if v372 then
            v373 = v372.name;
        else
            v373 = DungeonConfig.BLADE_PROFILE.name;
        end;

        local v374 = DungeonConfig.WeaponByKey(v371);
        local v375 = DungeonConfig.WeaponElement(v374);
        local v376;

        if v187 and typeof(v187.activePet) == "table" then
            v376 = v187.activePet;
        else
            v376 = nil;
        end;

        local v377;

        if v187 and (typeof(v187.petTeam) == "table" and #v187.petTeam > 0) then
            v377 = v187.petTeam;
        else
            v377 = nil;
        end;

        local v378;

        if v376 and (typeof(v376.element) == "string" and v376.element ~= "") then
            v378 = v376.element;
        elseif v377 and (typeof(v377[1]) == "table" and (typeof(v377[1].element) == "string" and v377[1].element ~= "")) then
            v378 = v377[1].element;
        else
            v378 = nil;
        end;

        local v379;

        if v378 and (typeof(v378) == "string" and v378 ~= "") then
            local ElementalResonance = DungeonConfig.ElementalResonance;

            if typeof(ElementalResonance) == "function" then
                local v380;
                v380, v379 = pcall(ElementalResonance, v375, v378);

                if not v380 or typeof(v379) ~= "table" then
                    v379 = nil;
                end;
            else
                v379 = nil;
            end;
        else
            v379 = nil;
        end;

        local v381;

        if v379 and typeof(v379.color) == "Color3" then
            v381 = v379.color;
        else
            v381 = elementVisual(v375).color;
        end;

        local v382 = DungeonMenuTheme.Tile(v266, "LoadoutResonanceBar", INSET, 6, 0.06);
        v382.Position = UDim2.fromOffset(0, v370);
        v382.Size = UDim2.new(1, -6, 0, 44);
        local Frame11 = Instance.new("Frame");
        Frame11.Name = "Accent";
        Frame11.BackgroundTransparency = 1;
        Frame11.BorderSizePixel = 0;
        Frame11.ZIndex = 7;
        Frame11.Parent = v382;
        Frame11.BackgroundTransparency = 0;
        Frame11.BackgroundColor3 = v381;
        Frame11.Position = UDim2.fromOffset(3, 3);
        Frame11.Size = UDim2.new(0, 3, 1, -6);
        local v383 = drawElemIcon(v382, v375, 18, 8);
        v383.AnchorPoint = Vector2.new(0, 0.5);
        v383.Position = UDim2.new(0, 12, 0.5, 0);
        local v384 = v188 and 104 or 166;
        local v385 = 36;
        local v386;

        if v377 then
            local v387 = 0;
            local v388 = v188 and 17 or 18;

            for i = 1, math.min(3, #v377) do
                local v389 = v377[i];
                local v390;

                if typeof(v389) == "table" and (typeof(v389.element) == "string" and v389.element ~= "") then
                    v390 = v389.element;
                else
                    v390 = nil;
                end;

                local v391;

                if v390 then
                    local v392 = drawElemIcon(v382, v390, 16, 8);
                    v392.AnchorPoint = Vector2.new(0, 0.5);
                    v392.Position = UDim2.new(0, 34 + v387 * v388, 0.5, 0);
                    v387 = v387 + 1;
                    v391 = i;
                else
                    v391 = i;
                end;
            end;

            if v387 > 0 then
                v385 = 34 + v387 * v388 + 4;
            end;

            local math_min_ret = math.min(3, #v377);

            if math_min_ret > 1 then
                v386 = string.format("%s + %d-Pet Squad", v373, math_min_ret);
            else
                local v393;

                if typeof(v377[1]) == "table" and typeof(v377[1].name) == "string" then
                    v393 = v377[1].name;
                else
                    v393 = (not v376 or typeof(v376.name) ~= "string") and "Pet" or v376.name;
                end;

                v386 = string.format("%s + %s", v373, v393);
            end;
        elseif v376 and v378 then
            local v394 = drawElemIcon(v382, v378, 18, 8);
            v394.AnchorPoint = Vector2.new(0, 0.5);
            v394.Position = UDim2.new(0, 34, 0.5, 0);
            v386 = string.format("%s + %s", v373, (tostring(v376.name or "Pet")));
            v385 = 58;
        else
            v386 = v373 .. " · Tap to Edit Loadout";
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "LoadoutTxt";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI;
        TextLabel2.Text = v386;
        TextLabel2.TextSize = v188 and 11 or 12;
        TextLabel2.TextColor3 = WHITE;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel2.ZIndex = 8;
        TextLabel2.Parent = v382;
        TextLabel2.Position = UDim2.fromOffset(v385, 0);
        TextLabel2.Size = UDim2.new(1, -(v385 + v384 + 14), 1, 0);
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        local v395;

        if v379 and typeof(v379.color) == "Color3" then
            v395 = v379.color;
        else
            v395 = WELL;
        end;

        local v396;

        if v379 then
            if v395.R * 0.299 + v395.G * 0.587 + v395.B * 0.114 > 0.36 then
                v396 = VIOLET_INK;
            else
                v396 = WHITE;
            end;
        else
            v396 = MUTED;
        end;

        local v397;

        if v379 and (typeof(v379.shortBonus) == "string" and v379.shortBonus ~= "") then
            v397 = v379.shortBonus;
        else
            v397 = (not v379 or typeof(v379.name) ~= "string") and "Edit Loadout >" or v379.name;
        end;

        local Frame12 = Instance.new("Frame");
        Frame12.Name = "ResPill";
        Frame12.BackgroundTransparency = 1;
        Frame12.BorderSizePixel = 0;
        Frame12.ZIndex = 8;
        Frame12.Parent = v382;
        Frame12.BackgroundTransparency = 0;
        Frame12.BackgroundColor3 = v395;
        Frame12.AnchorPoint = Vector2.new(1, 0.5);
        Frame12.Position = UDim2.new(1, -8, 0.5, 0);
        Frame12.Size = UDim2.fromOffset(v384, 26);
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "L";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = v397;
        TextLabel3.TextSize = v188 and 10 or 11;
        TextLabel3.TextColor3 = v396;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel3.ZIndex = 9;
        TextLabel3.Parent = Frame12;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel3.Position = UDim2.fromOffset(4, 0);
        TextLabel3.Size = UDim2.new(1, -8, 1, 0);
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        local TextButton2 = Instance.new("TextButton");
        TextButton2.Name = "OpenProfileHit";
        TextButton2.BackgroundTransparency = 1;
        TextButton2.Text = "";
        TextButton2.Size = UDim2.fromScale(1, 1);
        TextButton2.ZIndex = 10;
        TextButton2.Selectable = true;
        TextButton2.Parent = v382;
        TextButton2.Activated:Connect(function() -- Line: 1482
            -- upvalues: u108 (ref), u98 (ref), u127 (ref), u99 (ref), u117 (ref), GameAudio (ref)
            u108.slot = "hand";

            if u98 == "Profile" then
                u127();

                return;
            end;

            if u98 ~= "Profile" then
                table.insert(u99, u98);

                if #u99 > 8 then
                    table.remove(u99, 1);
                end;

                u98 = "Profile";
            end;

            u117 = nil;
            GameAudio.Play("TabSwitch");
            u127();
        end);
        local v398 = v370 + 50;
        local v399;

        if v230 then
            v399 = string.format("%s %s locked: %s", v191.shortName, v193.name, v229 or "Requirements not met.");
        elseif #v231 > 0 then
            v399 = string.format("Blocked: %s below tier gate.", table.concat(v231, ", "));
        else
            v399 = v193.summary;
        end;

        local v400;

        if v230 or #v231 > 0 then
            v400 = ERROR_TEXT;
        else
            v400 = MUTED;
        end;

        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Note";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_MEDIUM;
        TextLabel4.Text = v399;
        TextLabel4.TextSize = 11;
        TextLabel4.TextColor3 = v400;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel4.ZIndex = 7;
        TextLabel4.Parent = v266;
        TextLabel4.Position = UDim2.fromOffset(4, v398);
        TextLabel4.Size = UDim2.new(1, -12, 0, 26);
        TextLabel4.TextWrapped = true;
        v266.CanvasSize = UDim2.fromOffset(0, v398 + 30 + 6);
    end;

    local function renderRanks(p401: boolean) -- Line: 1502
        -- upvalues: u116 (ref), Frame5 (copy), DungeonUiScale (ref), ScreenGui (copy), getSeasonInfo (ref), INSET (ref), GOLD (ref), seasonCountdownText (ref), FONT_SEMI (ref), u123 (copy), comma (ref), PREV_BADGE_BG (ref), PREV_BADGE_INK (ref), u100 (ref), KEY_ACTIVE (ref), KEY_IDLE (ref), DARK_INK (ref), WHITE (ref), u127 (ref), DungeonMenuTheme (ref), DungeonConfig (ref), u115 (ref), WELL (ref), Dungeon (copy), MUTED (ref), FONT_MEDIUM (ref), u86 (copy), ROW_ME_BG (ref), u1 (ref)
        local v402 = u116;
        local v403 = p401 and 8 or 14;
        local X = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).X;
        local v404 = math.max(300, X) < 420;
        local v405 = 6;
        local v406 = getSeasonInfo(v402);
        local v407;

        if typeof(v406.prevRank) == "string" then
            v407 = v406.prevRank ~= "";
        else
            v407 = false;
        end;

        local v408;

        if typeof(v406.peakRank) == "string" then
            v408 = v406.peakRank ~= "";
        else
            v408 = false;
        end;

        local v409 = v407 or v408;
        local v410 = v404 and v409 and 54 or 32;
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "SeasonBanner";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = 5;
        Frame8.Parent = Frame5;
        Frame8.BackgroundTransparency = 0;
        Frame8.BackgroundColor3 = INSET;
        Frame8.Position = UDim2.fromOffset(v403, v405);
        Frame8.Size = UDim2.new(1, -v403 * 2, 0, v410);
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Accent";
        Frame9.BackgroundTransparency = 1;
        Frame9.BorderSizePixel = 0;
        Frame9.ZIndex = 6;
        Frame9.Parent = Frame8;
        Frame9.BackgroundTransparency = 0;
        Frame9.BackgroundColor3 = GOLD;
        Frame9.Size = UDim2.new(0, 3, 1, 0);
        local v411 = seasonCountdownText(v406);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "SeasonCd";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = v411;
        TextLabel.TextSize = v404 and 11 or 12;
        TextLabel.TextColor3 = GOLD;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.ZIndex = 6;
        TextLabel.Parent = Frame8;
        TextLabel.Position = UDim2.fromOffset(10, v404 and v409 and 4 or 0);
        local v412;

        if v404 and v409 then
            v412 = UDim2.new(1, -20, 0, 20);
        elseif v409 then
            v412 = UDim2.new(0.48, -12, 1, 0);
        else
            v412 = UDim2.new(1, -20, 1, 0);
        end;

        TextLabel.Size = v412;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        table.insert(u123, {
            prefix = nil,
            label = TextLabel
        });

        if v409 then
            local v413 = {};

            if v407 then
                local v414 = tonumber(v406.prevRp) or 0;
                local v415;

                if v414 > 0 then
                    v415 = string.format("Last Season: %s (%s RP)", v406.prevRank, comma(v414));
                else
                    v415 = "Last Season: " .. v406.prevRank;
                end;

                table.insert(v413, v415);
            end;

            if v408 then
                local v416 = tonumber(v406.peakRp) or 0;
                local v417;

                if v416 > 0 then
                    v417 = string.format("Peak: %s (%s RP)", v406.peakRank, comma(v416));
                else
                    v417 = "Peak: " .. v406.peakRank;
                end;

                table.insert(v413, v417);
            end;

            local Frame10 = Instance.new("Frame");
            Frame10.Name = "SeasonHistoryChip";
            Frame10.BackgroundTransparency = 1;
            Frame10.BorderSizePixel = 0;
            Frame10.ZIndex = 6;
            Frame10.Parent = Frame8;
            Frame10.BackgroundTransparency = 0;
            Frame10.BackgroundColor3 = PREV_BADGE_BG;

            if v404 then
                Frame10.Position = UDim2.fromOffset(10, 27);
                Frame10.Size = UDim2.new(1, -20, 0, 22);
            else
                Frame10.AnchorPoint = Vector2.new(1, 0.5);
                Frame10.Position = UDim2.new(1, -8, 0.5, 0);
                Frame10.Size = UDim2.new(0.5, -8, 0, 22);
            end;

            local table_concat_ret = table.concat(v413, " · ");
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "L";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = table_concat_ret;
            TextLabel2.TextSize = v404 and 10 or 11;
            TextLabel2.TextColor3 = PREV_BADGE_INK;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = Frame10;
            local v418;

            if v404 then
                v418 = Enum.TextXAlignment.Left;
            else
                v418 = Enum.TextXAlignment.Center;
            end;

            TextLabel2.TextXAlignment = v418;
            TextLabel2.Position = UDim2.fromOffset(6, 0);
            TextLabel2.Size = UDim2.new(1, -12, 1, 0);
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        end;

        local v419 = v405 + (v410 + 6);
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "SubRow";
        Frame10.BackgroundTransparency = 1;
        Frame10.BorderSizePixel = 0;
        Frame10.ZIndex = 5;
        Frame10.Parent = Frame5;
        Frame10.Position = UDim2.fromOffset(v403, v419);
        Frame10.Size = UDim2.new(1, -v403 * 2, 0, 44);
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.Padding = UDim.new(0, 6);
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = Frame10;

        for i, v in ipairs({
            {
                key = "Season",
                label = v404 and "Top 100" or "Season Top 100"
            },
            {
                key = "Friends",
                label = "Friends"
            },
            {
                key = "Fastest",
                label = v404 and "Fastest" or "Fastest This Week"
            }
        }) do
            local v420 = u100 == v.key;
            local v421;

            if v420 then
                v421 = KEY_ACTIVE;
            else
                v421 = KEY_IDLE;
            end;

            local v422;

            if v420 then
                v422 = DARK_INK;
            else
                v422 = WHITE;
            end;

            local v423, v424 = DungeonMenuTheme.Key(Frame10, "Sub_" .. v.key, v.label, v421, v422, 6, function() -- Line: 1578
                -- upvalues: u100 (ref), v (copy), u127 (ref)
                u100 = v.key;
                u127();
            end);
            v423.LayoutOrder = i;
            v423.Size = UDim2.new(0, 0, 1, 0);
            local UIFlexItem = Instance.new("UIFlexItem");
            UIFlexItem.FlexMode = Enum.UIFlexMode.Fill;
            UIFlexItem.Parent = v423;
            v424.TextSize = v404 and 11 or (p401 and 12 or 13);
        end;

        local v425 = v419 + 50;

        if u100 == "Fastest" then
            local ScrollingFrame = Instance.new("ScrollingFrame");
            ScrollingFrame.Name = "FastDiffRow";
            ScrollingFrame.BackgroundTransparency = 1;
            ScrollingFrame.BorderSizePixel = 0;
            ScrollingFrame.Position = UDim2.fromOffset(v403, v425);
            ScrollingFrame.Size = UDim2.new(1, -v403 * 2, 0, 48);
            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X;
            ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.X;
            ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
            ScrollingFrame.ScrollBarThickness = 3;
            ScrollingFrame.ZIndex = 5;
            ScrollingFrame.Parent = Frame5;
            local UIListLayout2 = Instance.new("UIListLayout");
            UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
            UIListLayout2.Padding = UDim.new(0, 6);
            UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
            UIListLayout2.Parent = ScrollingFrame;

            for i, v in ipairs(DungeonConfig.DIFFICULTIES) do
                local v426 = u115 == v.key;
                local v427;

                if v426 then
                    v427 = KEY_ACTIVE;
                else
                    v427 = WELL;
                end;

                local v428;

                if v426 then
                    v428 = DARK_INK;
                else
                    v428 = WHITE;
                end;

                local v429, v430 = DungeonMenuTheme.Key(ScrollingFrame, "FD_" .. v.key, v.name, v427, v428, 6, function() -- Line: 1614
                    -- upvalues: u115 (ref), v (copy), Dungeon (ref), u127 (ref)
                    u115 = v.key;
                    Dungeon:FireServer("getScreen", u115);
                    u127();
                end);
                v429.LayoutOrder = i;
                v429.Size = UDim2.fromOffset(p401 and 84 or 96, 44);
                v430.TextSize = 12;
            end;

            v425 = v425 + 52;
        end;

        local v431;

        if u100 == "Season" then
            v431 = v402 ~= nil;
        else
            v431 = false;
        end;

        local Frame11 = Instance.new("Frame");
        Frame11.Name = "ListWell";
        Frame11.BackgroundTransparency = 1;
        Frame11.BorderSizePixel = 0;
        Frame11.ZIndex = 5;
        Frame11.Parent = Frame5;
        Frame11.BackgroundTransparency = 0;
        Frame11.BackgroundColor3 = WELL;
        Frame11.Position = UDim2.fromOffset(v403, v425);
        Frame11.Size = UDim2.new(1, -v403 * 2, 1, -v425 - (v431 and 44 or 0) - 8);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.Size = UDim2.fromScale(1, 1);
        ScrollingFrame.ScrollBarThickness = 5;
        ScrollingFrame.ZIndex = 6;
        ScrollingFrame.Parent = Frame11;

        if not v402 then
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Loading";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = "Loading season standings...";
            TextLabel2.TextSize = 14;
            TextLabel2.TextColor3 = MUTED;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = ScrollingFrame;
            TextLabel2.Position = UDim2.fromOffset(14, 14);
            TextLabel2.Size = UDim2.new(1, -28, 0, 24);

            return;
        end;

        local v432 = 8;

        if u100 == "Fastest" then
            local v433 = v402.weeklyFast or {};

            if #v433 == 0 then
                local string_format_ret = string.format("No %s clears recorded yet this week. Be the first to set a time.", DungeonConfig.Difficulty(u115).name);
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Empty";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_MEDIUM;
                TextLabel2.Text = string_format_ret;
                TextLabel2.TextSize = 13;
                TextLabel2.TextColor3 = MUTED;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.ZIndex = 7;
                TextLabel2.Parent = ScrollingFrame;
                TextLabel2.TextWrapped = true;
                TextLabel2.Position = UDim2.fromOffset(14, 14);
                TextLabel2.Size = UDim2.new(1, -28, 0, 40);
            else
                for _, v in ipairs(v433) do
                    local v434 = "Fast_" .. v.pos;
                    local Frame12 = Instance.new("Frame");
                    Frame12.Name = v434;
                    Frame12.BackgroundTransparency = 1;
                    Frame12.BorderSizePixel = 0;
                    Frame12.ZIndex = 7;
                    Frame12.Parent = ScrollingFrame;
                    Frame12.BackgroundTransparency = 0;
                    Frame12.BackgroundColor3 = INSET;
                    Frame12.Position = UDim2.fromOffset(8, v432);
                    Frame12.Size = UDim2.new(1, -20, 0, 38);
                    local v435 = "#" .. tostring(v.pos);
                    local v436;

                    if v.pos <= 3 then
                        v436 = GOLD;
                    else
                        v436 = MUTED;
                    end;

                    local TextLabel2 = Instance.new("TextLabel");
                    TextLabel2.Name = "Pos";
                    TextLabel2.BackgroundTransparency = 1;
                    TextLabel2.FontFace = FONT_SEMI;
                    TextLabel2.Text = v435;
                    TextLabel2.TextSize = 14;
                    TextLabel2.TextColor3 = v436;
                    TextLabel2.TextStrokeTransparency = 1;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel2.ZIndex = 8;
                    TextLabel2.Parent = Frame12;
                    TextLabel2.Position = UDim2.fromOffset(10, 0);
                    TextLabel2.Size = UDim2.fromOffset(42, 38);
                    local v437 = v.mode == "party" and "Party" or "Solo";
                    local table_concat_ret = table.concat(v.members or {}, ", ");
                    local string_format_ret = string.format("%s  (%s)", table_concat_ret, v437);
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Who";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT_MEDIUM;
                    TextLabel3.Text = string_format_ret;
                    TextLabel3.TextSize = 13;
                    TextLabel3.TextColor3 = WHITE;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.ZIndex = 8;
                    TextLabel3.Parent = Frame12;
                    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel3.Position = UDim2.fromOffset(56, 0);
                    TextLabel3.Size = UDim2.new(1, -150, 1, 0);
                    local v438 = tonumber(v.seconds) or 0;
                    local math_floor_ret = math.floor(v438);
                    local math_max_ret = math.max(0, math_floor_ret);
                    local string_format_ret2 = string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Sec";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.FontFace = FONT_SEMI;
                    TextLabel4.Text = string_format_ret2;
                    TextLabel4.TextSize = 14;
                    TextLabel4.TextColor3 = GOLD;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel4.ZIndex = 8;
                    TextLabel4.Parent = Frame12;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                    TextLabel4.Position = UDim2.new(1, -86, 0, 0);
                    TextLabel4.Size = UDim2.fromOffset(76, 38);
                    v432 = v432 + 44;
                end;
            end;
        else
            local v439;

            if u100 == "Friends" then
                v439 = v402.friendsBoard or {};
            else
                v439 = v402.seasonBoard or {};
            end;

            if #v439 == 0 then
                local v440;

                if typeof(v406.label) == "string" and v406.label ~= "" then
                    v440 = v406.label;
                else
                    v440 = "Season " .. DungeonConfig.SEASON;
                end;

                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Empty";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_MEDIUM;
                TextLabel2.Text = u100 == "Friends" and "None of your friends have Rank Points this season yet. Invite them from the Party tab." or v440 .. " standings are open. Clear a room to claim the first spot.";
                TextLabel2.TextSize = 13;
                TextLabel2.TextColor3 = MUTED;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.ZIndex = 7;
                TextLabel2.Parent = ScrollingFrame;
                TextLabel2.TextWrapped = true;
                TextLabel2.Position = UDim2.fromOffset(14, 14);
                TextLabel2.Size = UDim2.new(1, -28, 0, 44);
            else
                for _, v in ipairs(v439) do
                    local v441 = "Row_" .. v.pos;
                    local v442;

                    if v.userId == u86.UserId then
                        v442 = ROW_ME_BG;
                    else
                        v442 = INSET;
                    end;

                    local Frame12 = Instance.new("Frame");
                    Frame12.Name = v441;
                    Frame12.BackgroundTransparency = 1;
                    Frame12.BorderSizePixel = 0;
                    Frame12.ZIndex = 7;
                    Frame12.Parent = ScrollingFrame;
                    Frame12.BackgroundTransparency = 0;
                    Frame12.BackgroundColor3 = v442;
                    Frame12.Position = UDim2.fromOffset(8, v432);
                    Frame12.Size = UDim2.new(1, -20, 0, 38);
                    local v443 = "#" .. tostring(v.pos);
                    local v444;

                    if v.pos <= 3 then
                        v444 = GOLD;
                    else
                        v444 = MUTED;
                    end;

                    local TextLabel2 = Instance.new("TextLabel");
                    TextLabel2.Name = "Pos";
                    TextLabel2.BackgroundTransparency = 1;
                    TextLabel2.FontFace = FONT_SEMI;
                    TextLabel2.Text = v443;
                    TextLabel2.TextSize = 14;
                    TextLabel2.TextColor3 = v444;
                    TextLabel2.TextStrokeTransparency = 1;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel2.ZIndex = 8;
                    TextLabel2.Parent = Frame12;
                    TextLabel2.Position = UDim2.fromOffset(10, 0);
                    TextLabel2.Size = UDim2.fromOffset(44, 38);
                    local DrawEmblem = u1.DrawEmblem;
                    local v445 = tostring(v.emblem or "spark");
                    local tier = v.tier;
                    local v446, v447, v448;

                    if tier == "Eclipse" then
                        v446 = DungeonConfig.ECLIPSE_RANK.color;
                        v447 = Frame12;
                        v448 = v;
                    else
                        v447 = Frame12;
                        v448 = v;

                        for _, v2 in ipairs(DungeonConfig.RANKS) do
                            if v2.tier == tier then
                                v446 = v2.color;
                                break;
                            end;
                        end;

                        v446 = DungeonConfig.RANKS[1].color;
                    end;

                    DrawEmblem(Frame12, v445, v446, 22, 8).Position = UDim2.fromOffset(56, 8);
                    local v449 = tostring(v448.name or "Delver");
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Name";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT_SEMI;
                    TextLabel3.Text = v449;
                    TextLabel3.TextSize = 14;
                    TextLabel3.TextColor3 = WHITE;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.ZIndex = 8;
                    TextLabel3.Parent = v447;
                    TextLabel3.Position = UDim2.fromOffset(86, 0);
                    TextLabel3.Size = UDim2.new(1, -230, 1, 0);
                    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                    local v450 = tostring(v448.rankName or "");
                    local tier2 = v448.tier;
                    local v451;

                    if tier2 == "Eclipse" then
                        v451 = DungeonConfig.ECLIPSE_RANK.color;
                    else
                        for _, v2 in ipairs(DungeonConfig.RANKS) do
                            if v2.tier == tier2 then
                                v451 = v2.color;
                                break;
                            end;
                        end;

                        v451 = DungeonConfig.RANKS[1].color;
                    end;

                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Rank";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.FontFace = FONT_MEDIUM;
                    TextLabel4.Text = v450;
                    TextLabel4.TextSize = 12;
                    TextLabel4.TextColor3 = v451;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel4.ZIndex = 8;
                    TextLabel4.Parent = v447;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                    TextLabel4.Position = UDim2.new(1, -180, 0, 0);
                    TextLabel4.Size = UDim2.fromOffset(92, 38);
                    local v452 = comma(tonumber(v448.rp) or 0) .. " RP";
                    local TextLabel5 = Instance.new("TextLabel");
                    TextLabel5.Name = "RP";
                    TextLabel5.BackgroundTransparency = 1;
                    TextLabel5.FontFace = FONT_SEMI;
                    TextLabel5.Text = v452;
                    TextLabel5.TextSize = 13;
                    TextLabel5.TextColor3 = GOLD;
                    TextLabel5.TextStrokeTransparency = 1;
                    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel5.ZIndex = 8;
                    TextLabel5.Parent = v447;
                    TextLabel5.TextXAlignment = Enum.TextXAlignment.Right;
                    TextLabel5.Position = UDim2.new(1, -86, 0, 0);
                    TextLabel5.Size = UDim2.fromOffset(76, 38);
                    v432 = v432 + 44;
                end;
            end;
        end;

        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v432 + 8);

        if v431 and v402 then
            local Frame12 = Instance.new("Frame");
            Frame12.Name = "SelfPos";
            Frame12.BackgroundTransparency = 1;
            Frame12.BorderSizePixel = 0;
            Frame12.ZIndex = 6;
            Frame12.Parent = Frame5;
            Frame12.BackgroundTransparency = 0;
            Frame12.BackgroundColor3 = INSET;
            Frame12.Position = UDim2.new(0, v403, 1, -44);
            Frame12.Size = UDim2.new(1, -v403 * 2, 0, 38);
            local v453 = typeof(v402.seasonPos) ~= "number" and "Unranked" or "#" .. comma(v402.seasonPos);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Pos";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = v453;
            TextLabel2.TextSize = 14;
            TextLabel2.TextColor3 = GOLD;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = Frame12;
            TextLabel2.Position = UDim2.fromOffset(12, 0);
            TextLabel2.Size = UDim2.fromOffset(80, 38);
            local DrawEmblem = u1.DrawEmblem;
            local v454 = tostring(v402.rankEmblem or "spark");
            local rankTier = v402.rankTier;
            local v455, v456;

            if rankTier == "Eclipse" then
                v455 = DungeonConfig.ECLIPSE_RANK.color;
                v456 = Frame12;
            else
                v456 = Frame12;

                for _, v in ipairs(DungeonConfig.RANKS) do
                    if v.tier == rankTier then
                        v455 = v.color;
                        break;
                    end;
                end;

                v455 = DungeonConfig.RANKS[1].color;
            end;

            DrawEmblem(Frame12, v454, v455, 22, 7).Position = UDim2.fromOffset(92, 8);
            local v457 = "You · " .. tostring(v402.rankName or "Glimmer III");
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Me";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_SEMI;
            TextLabel3.Text = v457;
            TextLabel3.TextSize = 14;
            TextLabel3.TextColor3 = WHITE;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.ZIndex = 7;
            TextLabel3.Parent = v456;
            TextLabel3.Position = UDim2.fromOffset(122, 0);
            TextLabel3.Size = UDim2.new(1, -220, 1, 0);
            local v458 = comma(tonumber(v402.rp) or 0) .. " RP";
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "RP";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = v458;
            TextLabel4.TextSize = 14;
            TextLabel4.TextColor3 = GOLD;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.ZIndex = 7;
            TextLabel4.Parent = v456;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel4.Position = UDim2.new(1, -100, 0, 0);
            TextLabel4.Size = UDim2.fromOffset(88, 38);
        end;
    end;

    local function renderParty(p459: boolean) -- Line: 1738
        -- upvalues: u116 (ref), Frame5 (copy), MUTED (ref), FONT_MEDIUM (ref), u110 (ref), u111 (ref), u112 (ref), u117 (ref), u118 (ref), EMERALD (ref), ERROR_TEXT (ref), FONT_SEMI (ref), DungeonUiScale (ref), ScreenGui (copy), DungeonConfig (ref), WELL (ref), WHITE (ref), FONT (ref), INSET (ref), u86 (copy), u1 (ref), GOLD (ref), Dungeon (copy), DungeonMenuTheme (ref), VIOLET (ref), EMERALD_INK (ref), VIOLET_INK (ref), KEY_DIM (ref), KEY_IDLE (ref)
        local v460 = u116;
        local v461 = p459 and 8 or 14;

        if not v460 then
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Loading";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_MEDIUM;
            TextLabel.Text = "Loading party...";
            TextLabel.TextSize = 14;
            TextLabel.TextColor3 = MUTED;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.ZIndex = 6;
            TextLabel.Parent = Frame5;
            TextLabel.Position = UDim2.fromOffset(v461, 14);
            TextLabel.Size = UDim2.new(1, -v461 * 2, 0, 24);

            return;
        end;

        local v462 = v460.party or {
            inParty = false,
            isLeader = true,
            members = {},
            invites = {}
        };

        if v462.inParty then
            if typeof(v462.mode) == "string" then
                u110 = v462.mode;
            end;

            if typeof(v462.difficulty) == "string" then
                u111 = v462.difficulty;
            end;

            if typeof(v462.corruption) == "number" then
                u112 = v462.corruption;
            end;
        end;

        local v463 = 4;

        if u117 then
            local v464;

            if u118 then
                v464 = Color3.fromRGB(20, 74, 58);
            else
                v464 = Color3.fromRGB(84, 30, 42);
            end;

            local Frame8 = Instance.new("Frame");
            Frame8.Name = "PartyNotice";
            Frame8.BackgroundTransparency = 1;
            Frame8.BorderSizePixel = 0;
            Frame8.ZIndex = 9;
            Frame8.Parent = Frame5;
            Frame8.BackgroundTransparency = 0;
            Frame8.BackgroundColor3 = v464;
            Frame8.Position = UDim2.fromOffset(v461, v463);
            Frame8.Size = UDim2.new(1, -v461 * 2, 0, 22);
            local v465;

            if u118 then
                v465 = EMERALD;
            else
                v465 = ERROR_TEXT;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Txt";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI;
            TextLabel.Text = u117;
            TextLabel.TextSize = 12;
            TextLabel.TextColor3 = v465;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.ZIndex = 10;
            TextLabel.Parent = Frame8;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.Position = UDim2.fromOffset(6, 0);
            TextLabel.Size = UDim2.new(1, -12, 1, 0);
            v463 = v463 + 26;
        end;

        local X = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).X;
        local math_max_ret = math.max(1, X);
        local v466, v467;

        if math_max_ret < 520 then
            local ScrollingFrame = Instance.new("ScrollingFrame");
            ScrollingFrame.Name = "PartyStack";
            ScrollingFrame.BackgroundTransparency = 1;
            ScrollingFrame.BorderSizePixel = 0;
            ScrollingFrame.Position = UDim2.fromOffset(0, v463);
            ScrollingFrame.Size = UDim2.new(1, 0, 1, -(v463 + 4));
            ScrollingFrame.ScrollBarThickness = 4;
            ScrollingFrame.ZIndex = 5;
            ScrollingFrame.Parent = Frame5;
            local v468 = 36 + DungeonConfig.PARTY_MAX * 43 + 56;
            v466 = Instance.new("Frame");
            v466.Name = "RosterWell";
            v466.BackgroundTransparency = 1;
            v466.BorderSizePixel = 0;
            v466.ZIndex = 5;
            v466.Parent = ScrollingFrame;
            v466.BackgroundTransparency = 0;
            v466.BackgroundColor3 = WELL;
            v466.Position = UDim2.fromOffset(v461, 2);
            v466.Size = UDim2.new(1, -v461 * 2, 0, v468);
            local v469 = #(v462.invites or {}) * 54 + 44 + math.max(1, #(v460.serverPlayers or {})) * 54 + 14;
            local math_max_ret2 = math.max(136, v469);
            v467 = Instance.new("Frame");
            v467.Name = "InviteWell";
            v467.BackgroundTransparency = 1;
            v467.BorderSizePixel = 0;
            v467.ZIndex = 5;
            v467.Parent = ScrollingFrame;
            v467.BackgroundTransparency = 0;
            v467.BackgroundColor3 = WELL;
            v467.Position = UDim2.fromOffset(v461, v468 + 10);
            v467.Size = UDim2.new(1, -v461 * 2, 0, math_max_ret2);
            ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v468 + math_max_ret2 + 22);
        else
            local math_floor_ret = math.floor((math_max_ret - v461 * 3) * 0.54);
            v466 = Instance.new("Frame");
            v466.Name = "RosterWell";
            v466.BackgroundTransparency = 1;
            v466.BorderSizePixel = 0;
            v466.ZIndex = 5;
            v466.Parent = Frame5;
            v466.BackgroundTransparency = 0;
            v466.BackgroundColor3 = WELL;
            v466.Position = UDim2.fromOffset(v461, v463);
            v466.Size = UDim2.new(0, math_floor_ret, 1, -(v463 + 8));
            v467 = Instance.new("Frame");
            v467.Name = "InviteWell";
            v467.BackgroundTransparency = 1;
            v467.BorderSizePixel = 0;
            v467.ZIndex = 5;
            v467.Parent = Frame5;
            v467.BackgroundTransparency = 0;
            v467.BackgroundColor3 = WELL;
            v467.Position = UDim2.fromOffset(v461 * 2 + math_floor_ret, v463);
            v467.Size = UDim2.new(0, math_max_ret - v461 * 3 - math_floor_ret, 1, -(v463 + 8));
        end;

        local string_format_ret = string.format("Your Party (%d/%d)", #(v462.members or {}), DungeonConfig.PARTY_MAX);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Head";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = string_format_ret;
        TextLabel.TextSize = 14;
        TextLabel.TextColor3 = WHITE;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.ZIndex = 6;
        TextLabel.Parent = v466;
        TextLabel.Position = UDim2.fromOffset(12, 6);
        TextLabel.Size = UDim2.new(1, -24, 0, 22);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "RosterScroll";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.Position = UDim2.fromOffset(0, 30);
        ScrollingFrame.Size = UDim2.new(1, 0, 1, -82);
        ScrollingFrame.ScrollBarThickness = 4;
        ScrollingFrame.ZIndex = 6;
        ScrollingFrame.Parent = v466;
        local v470 = {};
        local v471 = 0;
        local v472 = 2;
        local v473 = nil;
        local v474 = false;

        for _, v in ipairs(v462.members or {}) do
            local v475 = tonumber(v.tierIndex) or 1;
            table.insert(v470, v475);
        end;

        for i = 1, DungeonConfig.PARTY_MAX do
            local u476 = (v462.members or {})[i];
            local Frame8 = Instance.new("Frame");
            Frame8.Name = "Slot_" .. i;
            Frame8.BackgroundTransparency = 1;
            Frame8.BorderSizePixel = 0;
            Frame8.ZIndex = 6;
            Frame8.Parent = ScrollingFrame;
            Frame8.BackgroundTransparency = 0;
            Frame8.BackgroundColor3 = INSET;
            Frame8.Position = UDim2.fromOffset(10, v472);
            Frame8.Size = UDim2.new(1, -20, 0, 44);
            local v477;

            if u476 then
                if u476.userId == u86.UserId then
                    v474 = u476.ready == true;
                end;

                if not (u476.leader or u476.ready) then
                    v471 = v471 + 1;
                end;

                if u476.underTier and not v473 then
                    v473 = tostring(u476.name);
                end;

                local DrawEmblem = u1.DrawEmblem;
                local v478 = tostring(u476.emblem or "spark");
                local tier = u476.tier;
                local v479, v480;

                if tier == "Eclipse" then
                    v479 = DungeonConfig.ECLIPSE_RANK.color;
                    v477 = i;
                    v480 = Frame8;
                else
                    v477 = i;
                    v480 = Frame8;

                    for _, v in ipairs(DungeonConfig.RANKS) do
                        if v.tier == tier then
                            v479 = v.color;
                            break;
                        end;
                    end;

                    v479 = DungeonConfig.RANKS[1].color;
                end;

                DrawEmblem(Frame8, v478, v479, 22, 7).Position = UDim2.fromOffset(8, 11);
                local v481 = u476.leader and " (Leader)" or "";
                local v482 = tostring(u476.name) .. v481;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Name";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_SEMI;
                TextLabel2.Text = v482;
                TextLabel2.TextSize = 13;
                TextLabel2.TextColor3 = WHITE;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.ZIndex = 7;
                TextLabel2.Parent = v480;
                TextLabel2.Position = UDim2.fromOffset(36, 3);
                TextLabel2.Size = UDim2.new(1, -138, 0, 18);
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                local v483 = tonumber(u476.level) or 1;
                local v484 = DungeonConfig.RankGap(tonumber(u476.tierIndex) or 1, v470);
                local math_floor_ret = math.floor(v484.rpMult * 100 + 0.5);
                local v485;

                if u476.underTier then
                    v485 = " · Under-tier!";
                elseif v484.carried then
                    v485 = string.format(" · Carried: RP %d%%", math_floor_ret);
                else
                    v485 = not v484.carrier and "" or string.format(" · Rank gap: RP %d%%", math_floor_ret);
                end;

                local v486;

                if u476.underTier then
                    v486 = ERROR_TEXT;
                elseif v484.carried or v484.carrier then
                    v486 = GOLD;
                else
                    v486 = MUTED;
                end;

                local string_format_ret2 = string.format("Lv.%d · %s%s", v483, tostring(u476.rankName or "Glimmer III"), v485);
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Sub";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT_MEDIUM;
                TextLabel3.Text = string_format_ret2;
                TextLabel3.TextSize = 11;
                TextLabel3.TextColor3 = v486;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.ZIndex = 7;
                TextLabel3.Parent = v480;
                TextLabel3.Position = UDim2.fromOffset(36, 22);
                TextLabel3.Size = UDim2.new(1, -138, 0, 16);
                TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                local v487 = u476.leader and "Leader" or (u476.ready and "Ready" or "Not Ready");
                local v488;

                if u476.ready or u476.leader then
                    v488 = EMERALD;
                else
                    v488 = GOLD;
                end;

                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "St";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_SEMI;
                TextLabel4.Text = v487;
                TextLabel4.TextSize = 11;
                TextLabel4.TextColor3 = v488;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel4.ZIndex = 7;
                TextLabel4.Parent = v480;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel4.Position = UDim2.new(1, v462.isLeader and not u476.leader and -124 or -82, 0, 0);
                TextLabel4.Size = UDim2.fromOffset(72, 44);

                if v462.isLeader and not u476.leader then
                    local Color3_fromRGB_ret5 = Color3.fromRGB(140, 56, 64);
                    local v489, v490 = DungeonMenuTheme.Key(v480, "Kick", "X", Color3_fromRGB_ret5, WHITE, 8, function() -- Line: 1869
                        -- upvalues: Dungeon (ref), u476 (copy)
                        Dungeon:FireServer("partyKick", u476.userId);
                    end);
                    v489.AnchorPoint = Vector2.new(1, 0.5);
                    v489.Position = UDim2.new(1, -2, 0.5, 0);
                    v489.Size = UDim2.fromOffset(44, 44);
                    v490.TextSize = 12;
                end;
            else
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Open";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_MEDIUM;
                TextLabel2.Text = "Open slot - invite a friend";
                TextLabel2.TextSize = 12;
                TextLabel2.TextColor3 = MUTED;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.ZIndex = 7;
                TextLabel2.Parent = Frame8;
                TextLabel2.Position = UDim2.fromOffset(12, 0);
                TextLabel2.Size = UDim2.new(1, -24, 1, 0);
                v477 = i;
            end;

            v472 = v472 + 49;
        end;

        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v472 + 4);
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "FootBar";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = 7;
        Frame8.Parent = v466;
        Frame8.Position = UDim2.new(0, 10, 1, -48);
        Frame8.Size = UDim2.new(1, -20, 0, 44);

        if v462.inParty then
            local Color3_fromRGB_ret5 = Color3.fromRGB(130, 58, 66);
            local v491, v492 = DungeonMenuTheme.Key(Frame8, "Leave", "Leave", Color3_fromRGB_ret5, WHITE, 8, function() -- Line: 1891
                -- upvalues: Dungeon (ref)
                Dungeon:FireServer("partyLeave");
            end);
            v491.Position = UDim2.fromOffset(0, 0);
            v491.Size = UDim2.new(0.36, -4, 1, 0);
            v492.TextSize = 12;

            if v462.isLeader then
                local v493 = DungeonConfig.Difficulty(u111);
                local u494 = not v460.inRun;

                if u494 then
                    if v460.backpackReady == false or v471 ~= 0 then
                        u494 = false;
                    else
                        u494 = v460.isStudio == true and true or v473 == nil;
                    end;
                end;

                local v495;

                if v473 and v460.isStudio ~= true then
                    v495 = "Gate: " .. v473;
                elseif v471 > 0 then
                    v495 = string.format("Wait (%d Ready)", v471);
                else
                    v495 = "Start " .. v493.shortName .. " - FREE";
                end;

                local v496;

                if u494 then
                    v496 = VIOLET;
                else
                    v496 = KEY_DIM;
                end;

                local v497;

                if u494 then
                    v497 = VIOLET_INK;
                else
                    v497 = MUTED;
                end;

                local v498, v499 = DungeonMenuTheme.Key(Frame8, "StartParty", v495, v496, v497, 8, function() -- Line: 1911
                    -- upvalues: u494 (copy), u117 (ref), Dungeon (ref), u111 (ref), u110 (ref), u112 (ref)
                    if not u494 then
                        return;
                    end;

                    u117 = nil;
                    Dungeon:FireServer("start", u111, u110, u112);
                end);
                v498.Interactable = u494;
                v498.Position = UDim2.new(0.36, 4, 0, 0);
                v498.Size = UDim2.new(0.64, -4, 1, 0);
                v499.TextSize = 12;
            else
                local v500;

                if v474 then
                    v500 = EMERALD;
                else
                    v500 = VIOLET;
                end;

                local v501;

                if v474 then
                    v501 = EMERALD_INK;
                else
                    v501 = VIOLET_INK;
                end;

                local v502, v503 = DungeonMenuTheme.Key(Frame8, "Ready", v474 and "Ready ✓" or "Ready Up", v500, v501, 8, function() -- Line: 1899
                    -- upvalues: Dungeon (ref)
                    Dungeon:FireServer("partyReady");
                end);
                v502.Position = UDim2.new(0.36, 4, 0, 0);
                v502.Size = UDim2.new(0.64, -4, 1, 0);
                v503.TextSize = 13;
            end;
        else
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "SoloNote";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = "Invite up to 3 players, then Start from here or Play.";
            TextLabel2.TextSize = 11;
            TextLabel2.TextColor3 = MUTED;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.ZIndex = 8;
            TextLabel2.Parent = Frame8;
            TextLabel2.TextWrapped = true;
            TextLabel2.Size = UDim2.fromScale(1, 1);
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Head";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT;
        TextLabel2.Text = "Invite Players";
        TextLabel2.TextSize = 14;
        TextLabel2.TextColor3 = WHITE;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel2.ZIndex = 6;
        TextLabel2.Parent = v467;
        TextLabel2.Position = UDim2.fromOffset(12, 6);
        TextLabel2.Size = UDim2.new(1, -24, 0, 22);
        local ScrollingFrame2 = Instance.new("ScrollingFrame");
        ScrollingFrame2.BackgroundTransparency = 1;
        ScrollingFrame2.BorderSizePixel = 0;
        ScrollingFrame2.Position = UDim2.fromOffset(0, 30);
        ScrollingFrame2.Size = UDim2.new(1, 0, 1, -34);
        ScrollingFrame2.ScrollBarThickness = 5;
        ScrollingFrame2.ZIndex = 6;
        ScrollingFrame2.Parent = v467;
        local v504 = 4;

        for _, v in ipairs(v462.invites or {}) do
            local v505 = "Inv_" .. v.leaderId;
            local Color3_fromRGB_ret5 = Color3.fromRGB(48, 36, 86);
            local Frame9 = Instance.new("Frame");
            Frame9.Name = v505;
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = 7;
            Frame9.Parent = ScrollingFrame2;
            Frame9.BackgroundTransparency = 0;
            Frame9.BackgroundColor3 = Color3_fromRGB_ret5;
            Frame9.Position = UDim2.fromOffset(10, v504);
            Frame9.Size = UDim2.new(1, -20, 0, 48);
            local v506 = tostring(v.leaderName) .. " invited you";
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Txt";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_SEMI;
            TextLabel3.Text = v506;
            TextLabel3.TextSize = 12;
            TextLabel3.TextColor3 = WHITE;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.ZIndex = 8;
            TextLabel3.Parent = Frame9;
            TextLabel3.Position = UDim2.fromOffset(8, 4);
            TextLabel3.Size = UDim2.new(1, -126, 0, 18);
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            local v507 = tonumber(v.leaderLevel) or 0;
            local v508 = {};

            if v507 > 0 then
                table.insert(v508, "Lv." .. v507);
            end;

            if typeof(v.leaderRank) == "string" and v.leaderRank ~= "" then
                table.insert(v508, v.leaderRank);
            end;

            if typeof(v.secondsLeft) == "number" then
                local v509 = math.max(0, v.secondsLeft) .. "s left";
                table.insert(v508, v509);
            end;

            local v510 = tonumber(v.gapRpPct) or 100;
            local v511 = v.carried == true and true or v.carrier == true;

            if v511 then
                table.insert(v508, string.format("rank gap: %d%%", v510));
            end;

            local table_concat_ret = table.concat(v508, " · ");
            local v512;

            if v511 then
                v512 = GOLD;
            else
                v512 = MUTED;
            end;

            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Sub";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_MEDIUM;
            TextLabel4.Text = table_concat_ret;
            TextLabel4.TextSize = 11;
            TextLabel4.TextColor3 = v512;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.ZIndex = 8;
            TextLabel4.Parent = Frame9;
            TextLabel4.Position = UDim2.fromOffset(8, 24);
            TextLabel4.Size = UDim2.new(1, -126, 0, 16);
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            local v513, v514 = DungeonMenuTheme.Key(Frame9, "Join", "Join", EMERALD, VIOLET_INK, 8, function() -- Line: 1961
                -- upvalues: Dungeon (ref), v (copy)
                Dungeon:FireServer("partyAccept", v.leaderId);
            end);
            v513.AnchorPoint = Vector2.new(1, 0.5);
            v513.Position = UDim2.new(1, -54, 0.5, 0);
            v513.Size = UDim2.fromOffset(62, 44);
            v514.TextSize = 12;
            local v515, v516 = DungeonMenuTheme.Key(Frame9, "No", "X", KEY_IDLE, WHITE, 8, function() -- Line: 1968
                -- upvalues: Dungeon (ref), v (copy)
                Dungeon:FireServer("partyDecline", v.leaderId);
            end);
            v515.AnchorPoint = Vector2.new(1, 0.5);
            v515.Position = UDim2.new(1, -4, 0.5, 0);
            v515.Size = UDim2.fromOffset(44, 44);
            v516.TextSize = 12;
            v504 = v504 + 54;
        end;

        local v517 = v460.serverPlayers or {};

        if #v517 == 0 and v504 == 4 then
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Empty";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_MEDIUM;
            TextLabel3.Text = "No other free players in this server right now. Invite friends to join you in Delve.";
            TextLabel3.TextSize = 12;
            TextLabel3.TextColor3 = MUTED;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.ZIndex = 7;
            TextLabel3.Parent = ScrollingFrame2;
            TextLabel3.TextWrapped = true;
            TextLabel3.Position = UDim2.fromOffset(12, 8);
            TextLabel3.Size = UDim2.new(1, -24, 0, 50);
        else
            for _, v in ipairs(v517) do
                local v518 = "P_" .. v.userId;
                local Frame9 = Instance.new("Frame");
                Frame9.Name = v518;
                Frame9.BackgroundTransparency = 1;
                Frame9.BorderSizePixel = 0;
                Frame9.ZIndex = 7;
                Frame9.Parent = ScrollingFrame2;
                Frame9.BackgroundTransparency = 0;
                Frame9.BackgroundColor3 = INSET;
                Frame9.Position = UDim2.fromOffset(10, v504);
                Frame9.Size = UDim2.new(1, -20, 0, 48);
                local v519 = v.friend and " · Friend" or "";
                local name = v.name;
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Name";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT_SEMI;
                TextLabel3.Text = name;
                TextLabel3.TextSize = 13;
                TextLabel3.TextColor3 = WHITE;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.ZIndex = 8;
                TextLabel3.Parent = Frame9;
                TextLabel3.Position = UDim2.fromOffset(10, 4);
                TextLabel3.Size = UDim2.new(1, -96, 0, 18);
                TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                local v520 = tonumber(v.level) or 0;
                local string_format_ret2 = string.format("%s%s%s", v520 <= 0 and "" or "Lv." .. v520 .. " · ", tostring(v.rankName or "Glimmer III"), v519);
                local v521;

                if v.friend then
                    v521 = GOLD;
                else
                    v521 = MUTED;
                end;

                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Sub";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = string_format_ret2;
                TextLabel4.TextSize = 11;
                TextLabel4.TextColor3 = v521;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel4.ZIndex = 8;
                TextLabel4.Parent = Frame9;
                TextLabel4.Position = UDim2.fromOffset(10, 24);
                TextLabel4.Size = UDim2.new(1, -96, 0, 16);
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                local isLeader = v462.isLeader;

                if isLeader then
                    if #(v462.members or {}) < DungeonConfig.PARTY_MAX then
                        isLeader = v.invited ~= true;
                    else
                        isLeader = false;
                    end;
                end;

                local v522;

                if v.invited then
                    v522 = KEY_DIM;
                else
                    v522 = KEY_IDLE;
                end;

                local v523;

                if v.invited then
                    v523 = MUTED;
                else
                    v523 = WHITE;
                end;

                local v524, v525 = DungeonMenuTheme.Key(Frame9, "Inv", v.invited and "Invited" or "Invite", v522, v523, 8, function() -- Line: 2000
                    -- upvalues: isLeader (copy), Dungeon (ref), v (copy)
                    if not isLeader then
                        return;
                    end;

                    Dungeon:FireServer("partyInvite", v.userId);
                end);
                v524.Interactable = isLeader;
                v524.AnchorPoint = Vector2.new(1, 0.5);
                v524.Position = UDim2.new(1, -4, 0.5, 0);
                v524.Size = UDim2.fromOffset(76, 44);
                v525.TextSize = 12;
                v504 = v504 + 54;
            end;
        end;

        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, v504 + 10);
    end;

    local function drawAtlasIcon(p526: userdata, p527: number, p528: number, p529: number) -- Line: 2017
        -- upvalues: u1 (ref), ItemAtlas (ref), ItemIcon (ref)
        if p527 >= 0 then
            local v530 = ItemAtlas[p527];

            if v530 then
                ItemIcon.Draw(p526, v530, UDim2.fromOffset(p528, p528), true);

                for _, child in ipairs(p526:GetChildren()) do
                    if child:IsA("GuiObject") then
                        child.ZIndex = p529 + child.ZIndex;
                    end;
                end;
            end;

            return;
        end;

        local v531 = u1.DrawUiIcon(p526, p527 == -2 and "trophy" or (p527 == -3 and "crown" or "scroll"), p528, p529);
        v531.AnchorPoint = Vector2.new(0.5, 0.5);
        v531.Position = UDim2.fromScale(0.5, 0.5);
    end;

    local function drawCurrencyBadge(p532: userdata, p533: string, p534: number, p535: string, p536, p537: number) -- Line: 2036
        -- upvalues: WELL (ref), drawAtlasIcon (copy), WHITE (ref), FONT_SEMI (ref)
        local Frame8 = Instance.new("Frame");
        Frame8.Name = p533;
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = p537 or 4;
        Frame8.Parent = p532;
        Frame8.BackgroundTransparency = 0;
        Frame8.BackgroundColor3 = WELL;
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Accent";
        Frame9.BackgroundTransparency = 1;
        Frame9.BorderSizePixel = 0;
        Frame9.ZIndex = p537 + 1 or 4;
        Frame9.Parent = Frame8;
        Frame9.BackgroundTransparency = 0;
        Frame9.BackgroundColor3 = p536;
        Frame9.Size = UDim2.new(0, 2, 1, 0);
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "Ic";
        Frame10.BackgroundTransparency = 1;
        Frame10.BorderSizePixel = 0;
        Frame10.ZIndex = p537 + 1 or 4;
        Frame10.Parent = Frame8;
        Frame10.Position = UDim2.fromOffset(6, 3);
        Frame10.Size = UDim2.fromOffset(18, 18);
        drawAtlasIcon(Frame10, p534, 18, p537 + 2);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "L";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = p535;
        TextLabel.TextSize = 11;
        TextLabel.TextColor3 = WHITE;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.ZIndex = p537 + 2 or 5;
        TextLabel.Parent = Frame8;
        TextLabel.Position = UDim2.fromOffset(28, 0);
        TextLabel.Size = UDim2.new(1, -32, 1, 0);
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;

        return Frame8;
    end;

    local function layoutRewardChips(p538: userdata, p539: string, p540: number, p541: number, p542: number, p543: number, p544: table) -- Line: 2052
        -- upvalues: drawCurrencyBadge (copy)
        local math_max_ret = math.max(120, p542 - p540);
        local v545 = p540;

        for i, v in ipairs(p544) do
            local math_clamp_ret = math.clamp(#v.label * 6 + 34, 76, math_max_ret);

            if p542 < p540 + math_clamp_ret and v545 < p540 then
                p541 = p541 + 27;
                p540 = v545;
            end;

            local v546 = drawCurrencyBadge(p538, p539 .. "_" .. i, v.id, v.label, v.accent, p543);
            v546.Position = UDim2.fromOffset(p540, p541);
            v546.Size = UDim2.fromOffset(math_clamp_ret, 23);
            p540 = p540 + (math_clamp_ret + 6);
        end;

        return p541 + 23;
    end;

    local function drawRewardTile(p547: userdata, p548: string, p549: number, p550: string, u551: string, u552, p553, p554: number, p555: number, p556: number, u557: function) -- Line: 2070
        -- upvalues: WELL (ref), drawAtlasIcon (copy), FONT_SEMI (ref), GameAudio (ref)
        local TextButton2 = Instance.new("TextButton");
        TextButton2.Name = p548;
        TextButton2.Text = "";
        TextButton2.AutoButtonColor = false;
        TextButton2.BackgroundColor3 = WELL;
        TextButton2.BorderSizePixel = 0;
        TextButton2.Size = UDim2.fromOffset(p554, p555);
        TextButton2.ZIndex = p556;
        TextButton2.Parent = p547;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 6);
        UICorner.Parent = TextButton2;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = u552 or Color3.fromRGB(58, 108, 130);
        UIStroke.Thickness = u552 and 1.4 or 1;
        UIStroke.Transparency = u552 and 0.18 or 0.42;
        UIStroke.Parent = TextButton2;
        local v558 = p554 <= 50 and 26 or 30;
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Ic";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = p556 + 1 or 4;
        Frame8.Parent = TextButton2;
        Frame8.AnchorPoint = Vector2.new(0.5, 0);
        Frame8.Position = UDim2.new(0.5, 0, 0, 5);
        Frame8.Size = UDim2.fromOffset(v558, v558);
        drawAtlasIcon(Frame8, p549, v558, p556 + 2);
        local Color3_fromRGB_ret5 = Color3.fromRGB(10, 32, 46);
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "QtyBg";
        Frame9.BackgroundTransparency = 1;
        Frame9.BorderSizePixel = 0;
        Frame9.ZIndex = p556 + 1 or 4;
        Frame9.Parent = TextButton2;
        Frame9.BackgroundTransparency = 0;
        Frame9.BackgroundColor3 = Color3_fromRGB_ret5;
        Frame9.Position = UDim2.new(0, 2, 1, -18);
        Frame9.Size = UDim2.new(1, -4, 0, 16);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Qty";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = p550;
        TextLabel.TextSize = 11;
        TextLabel.TextColor3 = p553;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.ZIndex = p556 + 2 or 5;
        TextLabel.Parent = Frame9;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextButton2.MouseEnter:Connect(function() -- Line: 2116
            -- upvalues: UIStroke (copy), u557 (copy), u551 (copy)
            UIStroke.Transparency = 0;
            u557(u551);
        end);
        TextButton2.MouseLeave:Connect(function() -- Line: 2120
            -- upvalues: UIStroke (copy), u552 (copy)
            UIStroke.Transparency = u552 and 0.18 or 0.42;
        end);
        TextButton2.Activated:Connect(function() -- Line: 2123
            -- upvalues: GameAudio (ref), u557 (copy), u551 (copy)
            GameAudio.Play("Click");
            u557(u551);
        end);

        return TextButton2;
    end;

    local function renderRewards(u559: boolean) -- Line: 2130
        -- upvalues: u116 (ref), Frame5 (copy), DungeonUiScale (ref), ScreenGui (copy), computeDivergentStats (copy), u101 (ref), KEY_ACTIVE (ref), KEY_IDLE (ref), DARK_INK (ref), GOLD (ref), WHITE (ref), u117 (ref), u127 (ref), DungeonMenuTheme (ref), u118 (ref), EMERALD (ref), ERROR_TEXT (ref), FONT_SEMI (ref), comma (ref), DungeonMenuViews (ref), u129 (ref), WELL (ref), MUTED (ref), FONT_MEDIUM (ref), INSET (ref), getSeasonInfo (ref), DungeonConfig (ref), FONT (ref), TRACK (ref), KEY_DIM (ref), EMERALD_INK (ref), InventoryChrome (ref), Dungeon (copy), u102 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), VIOLET (ref), VIOLET_INK (ref), layoutRewardChips (copy), u1 (ref), durationText (ref), seasonCountdownText (ref), u123 (copy), u86 (copy), DungeonTitle (ref), drawRewardTile (copy)
        local u560 = u116;
        local u561 = u559 and 8 or 14;
        local X = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).X;
        local math_max_ret = math.max(300, X);
        local Y = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).Y;
        local math_max_ret2 = math.max(200, Y);
        local u562 = math_max_ret < 460;
        local v563 = 6;
        local _, _, v564, u565, u566, u567, u568, u569, v570, v571 = computeDivergentStats(u560);
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "RewSubRow";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = 5;
        Frame8.Parent = Frame5;
        local v572 = {
            {
                key = "Weekly",
                label = v564 <= 0 and "Weekly" or string.format("Weekly (%d)", v564),
                alert = v564 > 0
            },
            {
                key = "Levels",
                label = u569 <= 0 and "Levels" or string.format("Levels (%d)", u569),
                alert = u569 > 0
            },
            {
                key = "Bounties",
                label = v570 <= 0 and "Bounties" or string.format("Bounties (%d)", v570),
                alert = v570 > 0
            },
            {
                key = "Ranks",
                label = v571 <= 0 and "Ranks" or string.format("Ranks (%d)", v571),
                alert = v571 > 0
            }
        };
        local math_max_ret3 = math.max(240, math_max_ret - u561 * 2);
        local v573 = u562 and 92 or 44;
        Frame8.Position = UDim2.fromOffset(u561, v563);
        Frame8.Size = UDim2.new(1, -u561 * 2, 0, v573);

        if u562 then
            local math_floor_ret = math.floor((math_max_ret3 - 6) / 2);

            for i, v in ipairs(v572) do
                local math_floor_ret2 = math.floor((i - 1) / 2);
                local v574;

                if u101 == v.key then
                    v574 = true;
                elseif v.key == "Ranks" then
                    v574 = u101 == "Milestones";
                else
                    v574 = false;
                end;

                local v575;

                if v574 then
                    v575 = KEY_ACTIVE;
                elseif v.alert then
                    v575 = Color3.fromRGB(118, 92, 34);
                else
                    v575 = KEY_IDLE;
                end;

                local v576;

                if v574 then
                    v576 = DARK_INK;
                elseif v.alert then
                    v576 = GOLD;
                else
                    v576 = WHITE;
                end;

                local v577, v578 = DungeonMenuTheme.Key(Frame8, "RSub_" .. v.key, v.label, v575, v576, 6, function() -- Line: 2176
                    -- upvalues: u101 (ref), v (copy), u117 (ref), u127 (ref)
                    u101 = v.key;
                    u117 = nil;
                    u127();
                end);
                v577.Position = UDim2.fromOffset((i - 1) % 2 * (math_floor_ret + 6), math_floor_ret2 * 48);
                v577.Size = UDim2.fromOffset(math_floor_ret, 44);
                v578.TextSize = 12;
            end;
        else
            local v579 = u559 and 4 or 8;
            local math_floor_ret = math.floor((math_max_ret3 - v579 * 3) / 4);
            local math_min_ret = math.min(156, math_floor_ret);

            for i, v in ipairs(v572) do
                local v580;

                if u101 == v.key then
                    v580 = true;
                elseif v.key == "Ranks" then
                    v580 = u101 == "Milestones";
                else
                    v580 = false;
                end;

                local v581;

                if v580 then
                    v581 = KEY_ACTIVE;
                elseif v.alert then
                    v581 = Color3.fromRGB(118, 92, 34);
                else
                    v581 = KEY_IDLE;
                end;

                local v582;

                if v580 then
                    v582 = DARK_INK;
                elseif v.alert then
                    v582 = GOLD;
                else
                    v582 = WHITE;
                end;

                local v583, v584 = DungeonMenuTheme.Key(Frame8, "RSub_" .. v.key, v.label, v581, v582, 6, function() -- Line: 2192
                    -- upvalues: u101 (ref), v (copy), u117 (ref), u127 (ref)
                    u101 = v.key;
                    u117 = nil;
                    u127();
                end);
                v583.Position = UDim2.fromOffset((i - 1) * (math_min_ret + v579), 0);
                v583.Size = UDim2.fromOffset(math_min_ret, 44);
                v584.TextSize = u559 and 11 or 13;
            end;
        end;

        local v585 = v563 + (v573 + 6);

        if u117 then
            local v586;

            if u118 then
                v586 = Color3.fromRGB(20, 74, 58);
            else
                v586 = Color3.fromRGB(84, 30, 42);
            end;

            local Frame9 = Instance.new("Frame");
            Frame9.Name = "RewNotice";
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = 7;
            Frame9.Parent = Frame5;
            Frame9.BackgroundTransparency = 0;
            Frame9.BackgroundColor3 = v586;
            Frame9.Position = UDim2.fromOffset(u561, v585);
            Frame9.Size = UDim2.new(1, -u561 * 2, 0, 24);
            local v587;

            if u118 then
                v587 = EMERALD;
            else
                v587 = ERROR_TEXT;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "InlineNotice";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI;
            TextLabel.Text = u117;
            TextLabel.TextSize = 12;
            TextLabel.TextColor3 = v587;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.ZIndex = 8;
            TextLabel.Parent = Frame9;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.Position = UDim2.fromOffset(8, 0);
            TextLabel.Size = UDim2.new(1, -16, 1, 0);
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            v585 = v585 + 28;
        end;

        local function buildTrackChips(p588: number, p589: number, p590: table, p591: number) -- Line: 2216
            -- upvalues: comma (ref), GOLD (ref)
            local v592 = {};

            if p588 > 0 then
                local v593 = {
                    id = 112,
                    label = comma(p588) .. " Gems",
                    accent = Color3.fromRGB(255, 130, 165)
                };
                table.insert(v592, v593);
            end;

            if p589 > 0 then
                local v594 = {
                    id = 9508,
                    label = comma(p589) .. " Lunarium",
                    accent = Color3.fromRGB(130, 218, 255)
                };
                table.insert(v592, v594);
            end;

            for _, v in ipairs(p590) do
                local v595;

                if v.minLevel == nil or p591 >= v.minLevel then
                    v595 = false;
                else
                    v595 = v.fallbackId ~= nil;
                end;

                local v596;

                if v595 then
                    v596 = v.fallbackId;
                else
                    v596 = v.id;
                end;

                local v597;

                if v595 then
                    v597 = v.fallbackCount or v.count;
                else
                    v597 = v.count;
                end;

                local v598;

                if v595 then
                    v598 = v.fallbackName or v.name;
                else
                    v598 = v.name;
                end;

                local string_gsub_ret = string.gsub(v598, "^Dungeons %- ", "");
                local v599 = {
                    id = v596,
                    label = string.format("%dx %s", v597, string_gsub_ret)
                };
                local v600;

                if v.bound then
                    v600 = GOLD;
                else
                    v600 = Color3.fromRGB(168, 198, 214);
                end;

                v599.accent = v600;
                table.insert(v592, v599);
            end;

            return v592;
        end;

        local v601 = u560 and (tonumber(u560.level) or 1) or 1;
        local u602 = math_max_ret2 - v585 < 280;

        if u101 == "Weekly" then
            local Frame9 = Instance.new("Frame");
            Frame9.Name = "WeeklyRibbonWrap";
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = 5;
            Frame9.Parent = Frame5;
            Frame9.Position = UDim2.fromOffset(u561, v585);
            Frame9.Size = UDim2.new(1, -u561 * 2, 1, -v585 - 6);
            DungeonMenuViews.RenderWeeklyRibbon(u129(), Frame9, math.max(280, math_max_ret - u561 * 2), (math.max(180, math_max_ret2 - v585 - 6)));

            return;
        end;

        if u101 ~= "Levels" then
            if u101 == "Bounties" then
                local Frame9 = Instance.new("Frame");
                Frame9.Name = "BountyWell";
                Frame9.BackgroundTransparency = 1;
                Frame9.BorderSizePixel = 0;
                Frame9.ZIndex = 5;
                Frame9.Parent = Frame5;
                Frame9.BackgroundTransparency = 0;
                Frame9.BackgroundColor3 = WELL;
                Frame9.Position = UDim2.fromOffset(u561, v585);
                Frame9.Size = UDim2.new(1, -u561 * 2, 1, -v585 - 8);
                local v603;

                if u560 and typeof(u560.bounties) == "table" then
                    v603 = u560.bounties;
                else
                    v603 = nil;
                end;

                local u604 = (not v603 or typeof(v603.rows) ~= "table") and {} or v603.rows;

                if not (u560 and v603) then
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "State";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.FontFace = FONT_MEDIUM;
                    TextLabel.Text = "Loading daily and weekly bounties...";
                    TextLabel.TextSize = 13;
                    TextLabel.TextColor3 = MUTED;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel.ZIndex = 7;
                    TextLabel.Parent = Frame9;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel.Size = UDim2.fromScale(1, 1);

                    return;
                end;

                if #u604 == 0 then
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "State";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.FontFace = FONT_MEDIUM;
                    TextLabel.Text = "No active bounties found. Complete a Dungeon run to refresh.";
                    TextLabel.TextSize = 13;
                    TextLabel.TextColor3 = MUTED;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel.ZIndex = 7;
                    TextLabel.Parent = Frame9;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel.Size = UDim2.fromScale(1, 1);

                    return;
                end;

                local v605 = tonumber(v603.resetDailyAt) or 0;
                local v606 = tonumber(v603.resetWeeklyAt) or 0;
                local ScrollingFrame = Instance.new("ScrollingFrame");
                ScrollingFrame.BackgroundTransparency = 1;
                ScrollingFrame.BorderSizePixel = 0;
                ScrollingFrame.Size = UDim2.fromScale(1, 1);
                ScrollingFrame.ScrollBarThickness = 5;
                ScrollingFrame.ClipsDescendants = true;
                ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
                ScrollingFrame.ZIndex = 6;
                ScrollingFrame.Parent = Frame9;
                local u607 = 8;
                local math_max_ret4 = math.max(260, math_max_ret - u561 * 2 - 20);

                local function drawSection(p608: string, p609: string, p610: number, p611, p612: string) -- Line: 2539
                    -- upvalues: ScrollingFrame (copy), INSET (ref), u607 (ref), u1 (ref), FONT (ref), durationText (ref), FONT_MEDIUM (ref), u604 (copy), GOLD (ref), EMERALD (ref), u559 (copy), WHITE (ref), FONT_SEMI (ref), WELL (ref), comma (ref), VIOLET (ref), layoutRewardChips (ref), math_max_ret4 (copy), VIOLET_INK (ref), Dungeon (ref), DungeonMenuTheme (ref)
                    local Frame10 = Instance.new("Frame");
                    Frame10.Name = "Hdr_" .. p608;
                    Frame10.BackgroundTransparency = 1;
                    Frame10.BorderSizePixel = 0;
                    Frame10.ZIndex = 7;
                    Frame10.Parent = ScrollingFrame;
                    Frame10.BackgroundTransparency = 0;
                    Frame10.BackgroundColor3 = INSET;
                    Frame10.Position = UDim2.fromOffset(8, u607);
                    Frame10.Size = UDim2.new(1, -20, 0, 28);
                    u1.DrawUiIcon(Frame10, p612, 18, 8, p611).Position = UDim2.fromOffset(8, 5);
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "T";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.FontFace = FONT;
                    TextLabel.Text = p609;
                    TextLabel.TextSize = 13;
                    TextLabel.TextColor3 = p611;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel.ZIndex = 8;
                    TextLabel.Parent = Frame10;
                    TextLabel.Position = UDim2.fromOffset(32, 0);
                    TextLabel.Size = UDim2.new(0.55, 0, 1, 0);

                    if p610 > 0 then
                        local v613 = "Resets in " .. durationText(p610 - os.time()) .. " UTC";
                        local Color3_fromRGB_ret5 = Color3.fromRGB(184, 214, 230);
                        local TextLabel2 = Instance.new("TextLabel");
                        TextLabel2.Name = "R";
                        TextLabel2.BackgroundTransparency = 1;
                        TextLabel2.FontFace = FONT_MEDIUM;
                        TextLabel2.Text = v613;
                        TextLabel2.TextSize = 11;
                        TextLabel2.TextColor3 = Color3_fromRGB_ret5;
                        TextLabel2.TextStrokeTransparency = 1;
                        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel2.ZIndex = 8;
                        TextLabel2.Parent = Frame10;
                        TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
                        TextLabel2.Position = UDim2.new(0.45, 0, 0, 0);
                        TextLabel2.Size = UDim2.new(0.55, -10, 1, 0);
                    end;

                    u607 = u607 + 34;

                    for _, v in ipairs(u604) do
                        if v.cadence == p608 then
                            local v614 = tonumber(v.progress) or 0;
                            local v615 = tonumber(v.goal) or 1;
                            local math_max_ret5 = math.max(1, v615);
                            local v616 = v.completed == true;
                            local v617 = v.claimed == true;

                            if v616 then
                                v616 = not v617;
                            end;

                            local v618 = "BT_" .. tostring(v.key);
                            local v619;

                            if v616 then
                                v619 = Color3.fromRGB(34, 58, 86);
                            else
                                v619 = INSET;
                            end;

                            local Frame11 = Instance.new("Frame");
                            Frame11.Name = v618;
                            Frame11.BackgroundTransparency = 1;
                            Frame11.BorderSizePixel = 0;
                            Frame11.ZIndex = 7;
                            Frame11.Parent = ScrollingFrame;
                            Frame11.BackgroundTransparency = 0;
                            Frame11.BackgroundColor3 = v619;
                            Frame11.Position = UDim2.fromOffset(8, u607);
                            local UIStroke = Instance.new("UIStroke");
                            local v620;

                            if v616 then
                                v620 = GOLD;
                            elseif v617 then
                                v620 = EMERALD;
                            else
                                v620 = Color3.fromRGB(52, 92, 114);
                            end;

                            UIStroke.Color = v620;
                            UIStroke.Thickness = v616 and 2 or 1;
                            UIStroke.Transparency = v616 and 0 or 0.4;
                            UIStroke.Parent = Frame11;
                            local v621 = u559 and 86 or 102;
                            local v622 = tostring(v.title);
                            local TextLabel2 = Instance.new("TextLabel");
                            TextLabel2.Name = "Title";
                            TextLabel2.BackgroundTransparency = 1;
                            TextLabel2.FontFace = FONT_SEMI;
                            TextLabel2.Text = v622;
                            TextLabel2.TextSize = u559 and 13 or 14;
                            TextLabel2.TextColor3 = WHITE;
                            TextLabel2.TextStrokeTransparency = 1;
                            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                            TextLabel2.ZIndex = 8;
                            TextLabel2.Parent = Frame11;
                            TextLabel2.Position = UDim2.fromOffset(12, 6);
                            TextLabel2.Size = UDim2.new(1, -(v621 + 28), 0, 18);
                            local v623 = tostring(v.desc);
                            local Color3_fromRGB_ret5 = Color3.fromRGB(184, 214, 230);
                            local TextLabel3 = Instance.new("TextLabel");
                            TextLabel3.Name = "Desc";
                            TextLabel3.BackgroundTransparency = 1;
                            TextLabel3.FontFace = FONT_MEDIUM;
                            TextLabel3.Text = v623;
                            TextLabel3.TextSize = 11;
                            TextLabel3.TextColor3 = Color3_fromRGB_ret5;
                            TextLabel3.TextStrokeTransparency = 1;
                            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                            TextLabel3.ZIndex = 8;
                            TextLabel3.Parent = Frame11;
                            TextLabel3.Position = UDim2.fromOffset(12, 24);
                            TextLabel3.Size = UDim2.new(1, -(v621 + 28), 0, 15);
                            local Frame12 = Instance.new("Frame");
                            Frame12.Name = "Track";
                            Frame12.BackgroundTransparency = 1;
                            Frame12.BorderSizePixel = 0;
                            Frame12.ZIndex = 8;
                            Frame12.Parent = Frame11;
                            Frame12.BackgroundTransparency = 0;
                            Frame12.BackgroundColor3 = WELL;
                            Frame12.Position = UDim2.fromOffset(12, 43);
                            Frame12.Size = UDim2.new(1, -(v621 + 104), 0, 9);
                            local v624;

                            if v617 or v616 then
                                v624 = EMERALD;
                            else
                                v624 = p611;
                            end;

                            local Frame13 = Instance.new("Frame");
                            Frame13.Name = "Fill";
                            Frame13.BackgroundTransparency = 1;
                            Frame13.BorderSizePixel = 0;
                            Frame13.ZIndex = 9;
                            Frame13.Parent = Frame12;
                            Frame13.BackgroundTransparency = 0;
                            Frame13.BackgroundColor3 = v624;
                            Frame13.Size = UDim2.fromScale(math.clamp(v614 / math_max_ret5, 0, 1), 1);
                            local string_format_ret = string.format("%s / %s", comma(v614), comma(math_max_ret5));
                            local v625;

                            if v616 then
                                v625 = EMERALD;
                            else
                                v625 = WHITE;
                            end;

                            local TextLabel4 = Instance.new("TextLabel");
                            TextLabel4.Name = "Frac";
                            TextLabel4.BackgroundTransparency = 1;
                            TextLabel4.FontFace = FONT_SEMI;
                            TextLabel4.Text = string_format_ret;
                            TextLabel4.TextSize = 11;
                            TextLabel4.TextColor3 = v625;
                            TextLabel4.TextStrokeTransparency = 1;
                            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                            TextLabel4.ZIndex = 8;
                            TextLabel4.Parent = Frame11;
                            TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                            TextLabel4.Position = UDim2.new(1, -(v621 + 88), 0, 39);
                            TextLabel4.Size = UDim2.fromOffset(72, 16);
                            local v626 = {};
                            local v627 = tonumber(v.weeklyPts) or 0;

                            if v627 > 0 then
                                local v628 = {
                                    id = -2,
                                    label = "+" .. comma(v627) .. " Wk Pts",
                                    accent = VIOLET
                                };
                                table.insert(v626, v628);
                            end;

                            local v629 = tonumber(v.delveXp) or 0;

                            if v629 > 0 then
                                local v630 = {
                                    id = -3,
                                    label = "+" .. comma(v629) .. " Delve XP",
                                    accent = EMERALD
                                };
                                table.insert(v626, v630);
                            end;

                            local v631 = tonumber(v.lunarium) or 0;

                            if v631 > 0 then
                                local v632 = {
                                    id = 9508,
                                    label = comma(v631) .. " Lunarium",
                                    accent = Color3.fromRGB(130, 218, 255)
                                };
                                table.insert(v626, v632);
                            end;

                            local v633 = tonumber(v.gems) or 0;

                            if v633 > 0 then
                                local v634 = {
                                    id = 112,
                                    label = comma(v633) .. " Gems",
                                    accent = Color3.fromRGB(255, 130, 165)
                                };
                                table.insert(v626, v634);
                            end;

                            local v635 = layoutRewardChips(Frame11, "B", 12, u559 and 60 or 58, math_max_ret4 - (v621 + 18), 8, v626);
                            local math_max_ret6 = math.max(u559 and 98 or 90, v635 + 8);
                            Frame11.Size = UDim2.new(1, -20, 0, math_max_ret6);

                            if v616 then
                                local v636, v637 = DungeonMenuTheme.Key(Frame11, "Claim", "Claim", VIOLET, VIOLET_INK, 9, function() -- Line: 2618
                                    -- upvalues: Dungeon (ref), v (copy)
                                    Dungeon:FireServer("claimBounty", v.key);
                                end);
                                v636.AnchorPoint = Vector2.new(1, 0.5);
                                v636.Position = UDim2.new(1, -10, 0.5, 0);
                                v636.Size = UDim2.fromOffset(v621, 44);
                                v637.TextSize = u559 and 12 or 13;
                            elseif v617 then
                                local Color3_fromRGB_ret6 = Color3.fromRGB(24, 72, 54);
                                local Frame14 = Instance.new("Frame");
                                Frame14.Name = "ClaimedBadge";
                                Frame14.BackgroundTransparency = 1;
                                Frame14.BorderSizePixel = 0;
                                Frame14.ZIndex = 8;
                                Frame14.Parent = Frame11;
                                Frame14.BackgroundTransparency = 0;
                                Frame14.BackgroundColor3 = Color3_fromRGB_ret6;
                                Frame14.AnchorPoint = Vector2.new(1, 0.5);
                                Frame14.Position = UDim2.new(1, -10, 0.5, 0);
                                Frame14.Size = UDim2.fromOffset(v621, 30);
                                local UIStroke2 = Instance.new("UIStroke");
                                UIStroke2.Color = EMERALD;
                                UIStroke2.Thickness = 1;
                                UIStroke2.Transparency = 0.35;
                                UIStroke2.Parent = Frame14;
                                local TextLabel5 = Instance.new("TextLabel");
                                TextLabel5.Name = "T";
                                TextLabel5.BackgroundTransparency = 1;
                                TextLabel5.FontFace = FONT_SEMI;
                                TextLabel5.Text = "Claimed ✓";
                                TextLabel5.TextSize = 12;
                                TextLabel5.TextColor3 = EMERALD;
                                TextLabel5.TextStrokeTransparency = 1;
                                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                                TextLabel5.ZIndex = 9;
                                TextLabel5.Parent = Frame14;
                                TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
                                TextLabel5.Size = UDim2.fromScale(1, 1);
                            else
                                local v638 = math.clamp(v614 / math_max_ret5, 0, 1) * 100;
                                local math_floor_ret = math.floor(v638);
                                local Frame14 = Instance.new("Frame");
                                Frame14.Name = "Status";
                                Frame14.BackgroundTransparency = 1;
                                Frame14.BorderSizePixel = 0;
                                Frame14.ZIndex = 8;
                                Frame14.Parent = Frame11;
                                Frame14.AnchorPoint = Vector2.new(1, 0.5);
                                Frame14.Position = UDim2.new(1, -12, 0.5, 0);
                                Frame14.Size = UDim2.fromOffset(u559 and 76 or 92, 34);
                                local string_format_ret2 = string.format("%d%%", math_floor_ret);
                                local TextLabel5 = Instance.new("TextLabel");
                                TextLabel5.Name = "T1";
                                TextLabel5.BackgroundTransparency = 1;
                                TextLabel5.FontFace = FONT_SEMI;
                                TextLabel5.Text = string_format_ret2;
                                TextLabel5.TextSize = 14;
                                TextLabel5.TextColor3 = WHITE;
                                TextLabel5.TextStrokeTransparency = 1;
                                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                                TextLabel5.ZIndex = 9;
                                TextLabel5.Parent = Frame14;
                                TextLabel5.TextXAlignment = Enum.TextXAlignment.Right;
                                TextLabel5.Size = UDim2.new(1, 0, 0, 18);
                                local Color3_fromRGB_ret6 = Color3.fromRGB(168, 198, 214);
                                local TextLabel6 = Instance.new("TextLabel");
                                TextLabel6.Name = "T2";
                                TextLabel6.BackgroundTransparency = 1;
                                TextLabel6.FontFace = FONT_MEDIUM;
                                TextLabel6.Text = "In Progress";
                                TextLabel6.TextSize = 10;
                                TextLabel6.TextColor3 = Color3_fromRGB_ret6;
                                TextLabel6.TextStrokeTransparency = 1;
                                TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                                TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
                                TextLabel6.ZIndex = 9;
                                TextLabel6.Parent = Frame14;
                                TextLabel6.TextXAlignment = Enum.TextXAlignment.Right;
                                TextLabel6.Position = UDim2.fromOffset(0, 18);
                                TextLabel6.Size = UDim2.new(1, 0, 0, 14);
                            end;

                            u607 = u607 + (math_max_ret6 + 8);
                        end;
                    end;

                    u607 = u607 + 4;
                end;

                drawSection("daily", "DAILY BOUNTIES", v605, GOLD, "scroll");
                drawSection("weekly", "WEEKLY BOUNTIES", v606, VIOLET, "trophy");
                ScrollingFrame.CanvasSize = UDim2.fromOffset(0, u607 + 6);

                return;
            end;

            local Frame9 = Instance.new("Frame");
            Frame9.Name = "MsWell";
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = 5;
            Frame9.Parent = Frame5;
            Frame9.BackgroundTransparency = 0;
            Frame9.BackgroundColor3 = WELL;
            Frame9.Position = UDim2.fromOffset(u561, v585);
            Frame9.Size = UDim2.new(1, -u561 * 2, 1, -v585 - 8);

            if not u560 then
                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = "State";
                TextLabel.BackgroundTransparency = 1;
                TextLabel.FontFace = FONT_MEDIUM;
                TextLabel.Text = "Loading Season Milestones...";
                TextLabel.TextSize = 13;
                TextLabel.TextColor3 = MUTED;
                TextLabel.TextStrokeTransparency = 1;
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel.ZIndex = 7;
                TextLabel.Parent = Frame9;
                TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel.Size = UDim2.fromScale(1, 1);

                return;
            end;

            local v639 = tonumber(u560.rp) or 0;
            local v640 = typeof(u560.claimedMilestones) ~= "table" and {} or u560.claimedMilestones;
            local v641 = tonumber(u560.wornTitle) or 0;
            local v642 = u560.established ~= false;
            local v643 = typeof(u560.establishedMissing) ~= "string" and "Level 50 and 7 days" or u560.establishedMissing;
            local v644 = {};

            if typeof(u560.unlockedTitles) == "table" then
                for _, v in ipairs(u560.unlockedTitles) do
                    v644[v] = true;
                end;
            end;

            local v645 = getSeasonInfo(u560);
            local string_format = string.format;
            local v646;

            if typeof(v645.label) == "string" and v645.label ~= "" then
                v646 = v645.label;
            else
                v646 = string.format("Season %d", tonumber(v645.num) or 1);
            end;

            local v647 = string_format("%s Rank Milestones", v646);
            local Frame10 = Instance.new("Frame");
            Frame10.Name = "SeasonMsHeader";
            Frame10.BackgroundTransparency = 1;
            Frame10.BorderSizePixel = 0;
            Frame10.ZIndex = 7;
            Frame10.Parent = Frame9;
            Frame10.BackgroundTransparency = 0;
            Frame10.BackgroundColor3 = INSET;
            Frame10.Position = UDim2.fromOffset(8, 6);
            Frame10.Size = UDim2.new(1, -16, 0, 30);
            local Frame11 = Instance.new("Frame");
            Frame11.Name = "Accent";
            Frame11.BackgroundTransparency = 1;
            Frame11.BorderSizePixel = 0;
            Frame11.ZIndex = 8;
            Frame11.Parent = Frame10;
            Frame11.BackgroundTransparency = 0;
            Frame11.BackgroundColor3 = GOLD;
            Frame11.Size = UDim2.new(0, 3, 1, 0);
            local v648 = seasonCountdownText(v645, v647);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "SeasonCd";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI;
            TextLabel.Text = v648;
            TextLabel.TextSize = u562 and 11 or 12;
            TextLabel.TextColor3 = GOLD;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.ZIndex = 8;
            TextLabel.Parent = Frame10;
            TextLabel.Position = UDim2.fromOffset(10, 0);
            TextLabel.Size = UDim2.new(1, -20, 1, 0);
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            table.insert(u123, {
                label = TextLabel,
                prefix = v647
            });
            local ScrollingFrame = Instance.new("ScrollingFrame");
            ScrollingFrame.BackgroundTransparency = 1;
            ScrollingFrame.BorderSizePixel = 0;
            ScrollingFrame.Position = UDim2.fromOffset(0, 40);
            ScrollingFrame.Size = UDim2.new(1, 0, 1, -40);
            ScrollingFrame.ScrollBarThickness = 5;
            ScrollingFrame.ClipsDescendants = true;
            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
            ScrollingFrame.ZIndex = 6;
            ScrollingFrame.Parent = Frame9;
            local v649 = u560 and typeof(u560.cw) == "table" and (tonumber(u560.cw.index) or 1) or 1;
            local v650 = 8;

            for _, v in ipairs(DungeonConfig.RANK_MILESTONES) do
                local v651 = v640[v.key] == true;
                local v652;

                if v.requiresEstablished == true then
                    v652 = not v642;
                else
                    v652 = false;
                end;

                local v653 = DungeonConfig.MilestoneReached(v, v639, v649);
                local v654 = v.protoDiv ~= nil;
                local v655 = not v654 and "" or DungeonConfig.AscensionCode(v.protoDiv, v.protoStep or 1);
                local v656;

                if v653 then
                    v656 = not v651 and not v652;
                else
                    v656 = v653;
                end;

                local u657;

                if v.titleKey then
                    u657 = DungeonConfig.RankTitle(v.titleKey);
                else
                    u657 = nil;
                end;

                local v658;

                if u657 == nil then
                    v658 = false;
                else
                    v658 = v651 or v644[u657.key] == true;
                end;

                local u659;

                if u657 == nil then
                    u659 = false;
                else
                    u659 = v641 == u657.tier;
                end;

                local v660 = "MS_" .. v.key;
                local v661;

                if v656 then
                    v661 = Color3.fromRGB(34, 58, 86);
                else
                    v661 = INSET;
                end;

                local Frame12 = Instance.new("Frame");
                Frame12.Name = v660;
                Frame12.BackgroundTransparency = 1;
                Frame12.BorderSizePixel = 0;
                Frame12.ZIndex = 7;
                Frame12.Parent = ScrollingFrame;
                Frame12.BackgroundTransparency = 0;
                Frame12.BackgroundColor3 = v661;
                Frame12.Position = UDim2.fromOffset(8, v650);
                Frame12.Size = UDim2.new(1, -20, 0, 100);
                local UIStroke = Instance.new("UIStroke");
                local v662;

                if v656 then
                    v662 = GOLD;
                elseif v651 then
                    v662 = EMERALD;
                elseif u657 then
                    v662 = u657.accent;
                else
                    v662 = Color3.fromRGB(52, 92, 114);
                end;

                UIStroke.Color = v662;
                UIStroke.Thickness = v656 and 2 or 1;
                UIStroke.Transparency = v656 and 0 or 0.42;
                UIStroke.Parent = Frame12;
                u1.DrawEmblem(Frame12, v.emblem, v.accent, 34, 8).Position = UDim2.fromOffset(10, 10);
                local v663 = u559 and 96 or 112;
                local v664;

                if v654 then
                    v664 = string.format("%s  ·  Reach %s", v.title, v655);
                else
                    v664 = string.format("%s  ·  %s RP", v.title, comma(v.minRp));
                end;

                local accent = v.accent;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Head";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_SEMI;
                TextLabel2.Text = v664;
                TextLabel2.TextSize = u559 and 13 or 14;
                TextLabel2.TextColor3 = accent;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.ZIndex = 8;
                TextLabel2.Parent = Frame12;
                TextLabel2.Position = UDim2.fromOffset(50, 7);
                TextLabel2.Size = UDim2.new(1, -(v663 + 64), 0, 20);

                if v656 then
                    local v665, v666 = DungeonMenuTheme.Key(Frame12, "Claim", "Claim", VIOLET, VIOLET_INK, 9, function() -- Line: 2742
                        -- upvalues: Dungeon (ref), v (copy)
                        Dungeon:FireServer("claimMilestone", v.key);
                    end);
                    local v667 = v665;
                    v667.AnchorPoint = Vector2.new(1, 0);
                    v667.Position = UDim2.new(1, -10, 0, 6);
                    v667.Size = UDim2.fromOffset(v663, 44);
                    v666.TextSize = u559 and 12 or 13;
                elseif v651 then
                    local Color3_fromRGB_ret5 = Color3.fromRGB(24, 72, 54);
                    local Frame13 = Instance.new("Frame");
                    Frame13.Name = "ClaimedBadge";
                    Frame13.BackgroundTransparency = 1;
                    Frame13.BorderSizePixel = 0;
                    Frame13.ZIndex = 8;
                    Frame13.Parent = Frame12;
                    Frame13.BackgroundTransparency = 0;
                    Frame13.BackgroundColor3 = Color3_fromRGB_ret5;
                    Frame13.AnchorPoint = Vector2.new(1, 0);
                    Frame13.Position = UDim2.new(1, -10, 0, 8);
                    Frame13.Size = UDim2.fromOffset(v663, 28);
                    local UIStroke2 = Instance.new("UIStroke");
                    UIStroke2.Color = EMERALD;
                    UIStroke2.Thickness = 1;
                    UIStroke2.Transparency = 0.35;
                    UIStroke2.Parent = Frame13;
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "T";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT_SEMI;
                    TextLabel3.Text = "Claimed ✓";
                    TextLabel3.TextSize = 11;
                    TextLabel3.TextColor3 = EMERALD;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.ZIndex = 9;
                    TextLabel3.Parent = Frame13;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel3.Size = UDim2.fromScale(1, 1);
                elseif v652 and v653 then
                    local Frame13 = Instance.new("Frame");
                    Frame13.Name = "EstReq";
                    Frame13.BackgroundTransparency = 1;
                    Frame13.BorderSizePixel = 0;
                    Frame13.ZIndex = 8;
                    Frame13.Parent = Frame12;
                    Frame13.AnchorPoint = Vector2.new(1, 0);
                    Frame13.Position = UDim2.new(1, -10, 0, 8);
                    Frame13.Size = UDim2.fromOffset(v663, 34);
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Top";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT_SEMI;
                    TextLabel3.Text = "Account Gate";
                    TextLabel3.TextSize = 11;
                    TextLabel3.TextColor3 = GOLD;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.ZIndex = 9;
                    TextLabel3.Parent = Frame13;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
                    TextLabel3.Size = UDim2.new(1, 0, 0, 15);
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Sub";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.FontFace = FONT_MEDIUM;
                    TextLabel4.Text = v643;
                    TextLabel4.TextSize = 9;
                    TextLabel4.TextColor3 = ERROR_TEXT;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel4.ZIndex = 9;
                    TextLabel4.Parent = Frame13;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                    TextLabel4.Position = UDim2.fromOffset(0, 16);
                    TextLabel4.Size = UDim2.new(1, 0, 0, 16);
                    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                else
                    local Frame13 = Instance.new("Frame");
                    Frame13.Name = "RpProg";
                    Frame13.BackgroundTransparency = 1;
                    Frame13.BorderSizePixel = 0;
                    Frame13.ZIndex = 8;
                    Frame13.Parent = Frame12;
                    Frame13.AnchorPoint = Vector2.new(1, 0);
                    Frame13.Position = UDim2.new(1, -10, 0, 8);
                    Frame13.Size = UDim2.fromOffset(v663, 34);
                    local v668 = not v654 and 0 or DungeonConfig.ProtocolIndex(v.protoDiv, v.protoStep or 1);
                    local v669, v670 = DungeonConfig.ProtocolFromIndex(v649);
                    local v671;

                    if v654 then
                        v671 = string.format("%s / %s", DungeonConfig.AscensionCode(v669, v670), v655);
                    else
                        v671 = string.format("%s / %s", comma(v639), comma(v.minRp));
                    end;

                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Val";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT_SEMI;
                    TextLabel3.Text = v671;
                    TextLabel3.TextSize = 11;
                    TextLabel3.TextColor3 = WHITE;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.ZIndex = 9;
                    TextLabel3.Parent = Frame13;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
                    TextLabel3.Size = UDim2.new(1, 0, 0, 14);
                    local Frame14 = Instance.new("Frame");
                    Frame14.Name = "Track";
                    Frame14.BackgroundTransparency = 1;
                    Frame14.BorderSizePixel = 0;
                    Frame14.ZIndex = 9;
                    Frame14.Parent = Frame13;
                    Frame14.BackgroundTransparency = 0;
                    Frame14.BackgroundColor3 = WELL;
                    Frame14.Position = UDim2.fromOffset(0, 16);
                    Frame14.Size = UDim2.new(1, 0, 0, 4);
                    local accent2 = v.accent;
                    local Frame15 = Instance.new("Frame");
                    Frame15.Name = "Fill";
                    Frame15.BackgroundTransparency = 1;
                    Frame15.BorderSizePixel = 0;
                    Frame15.ZIndex = 10;
                    Frame15.Parent = Frame14;
                    Frame15.BackgroundTransparency = 0;
                    Frame15.BackgroundColor3 = accent2;
                    local UDim2_fromScale = UDim2.fromScale;
                    local v672;

                    if v654 then
                        local v673 = v649 / math.max(1, v668);
                        v672 = math.clamp(v673, 0, 1);
                    else
                        local v674 = v639 / math.max(1, v.minRp);
                        v672 = math.clamp(v674, 0, 1);
                    end;

                    Frame15.Size = UDim2_fromScale(v672, 1);
                    local v675;

                    if v654 then
                        v675 = string.format("%d steps left", (math.max(0, v668 - v649)));
                    else
                        v675 = comma((math.max(0, v.minRp - v639))) .. " RP left";
                    end;

                    local Color3_fromRGB_ret5 = Color3.fromRGB(184, 214, 230);
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Left";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.FontFace = FONT_MEDIUM;
                    TextLabel4.Text = v675;
                    TextLabel4.TextSize = 10;
                    TextLabel4.TextColor3 = Color3_fromRGB_ret5;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel4.ZIndex = 9;
                    TextLabel4.Parent = Frame13;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                    TextLabel4.Position = UDim2.fromOffset(0, 22);
                    TextLabel4.Size = UDim2.new(1, 0, 0, 12);
                end;

                local v676 = v656 and 52 or 30;

                if u657 then
                    local Color3_fromRGB_ret5 = Color3.fromRGB(9, 22, 32);
                    local Frame13 = Instance.new("Frame");
                    Frame13.Name = "TitleShowcase";
                    Frame13.BackgroundTransparency = 1;
                    Frame13.BorderSizePixel = 0;
                    Frame13.ZIndex = 8;
                    Frame13.Parent = Frame12;
                    Frame13.BackgroundTransparency = 0;
                    Frame13.BackgroundColor3 = Color3_fromRGB_ret5;
                    Frame13.Position = UDim2.fromOffset(50, v676);
                    Frame13.Size = UDim2.new(1, -60, 0, 50);
                    local UIStroke2 = Instance.new("UIStroke");
                    UIStroke2.Color = u657.accent;
                    UIStroke2.Thickness = 1.2;
                    UIStroke2.Transparency = 0.25;
                    UIStroke2.Parent = Frame13;
                    local Attribute = u86:GetAttribute("TopianName");

                    if typeof(Attribute) ~= "string" or Attribute == "" then
                        Attribute = u86.Name;
                    end;

                    local v677 = u559 and 96 or 112;
                    local v678;

                    if v658 then
                        v678 = v677 + (u559 and 8 or 120);
                    else
                        v678 = u559 and 116 or 168;
                    end;

                    local Frame14 = Instance.new("Frame");
                    Frame14.Name = "Preview";
                    Frame14.BackgroundTransparency = 1;
                    Frame14.BorderSizePixel = 0;
                    Frame14.ZIndex = 9;
                    Frame14.Parent = Frame13;
                    Frame14.Position = UDim2.fromOffset(8, 2);
                    Frame14.Size = UDim2.new(1, -(v678 + 16), 1, -4);
                    DungeonTitle.AttachPreview(Frame14, u657.tier, Attribute, u559 and 15 or 17, 12);

                    if v658 then
                        if not u559 then
                            local name = u657.name;
                            local accent2 = u657.accent;
                            local TextLabel3 = Instance.new("TextLabel");
                            TextLabel3.Name = "TitleName";
                            TextLabel3.BackgroundTransparency = 1;
                            TextLabel3.FontFace = FONT_SEMI;
                            TextLabel3.Text = name;
                            TextLabel3.TextSize = 11;
                            TextLabel3.TextColor3 = accent2;
                            TextLabel3.TextStrokeTransparency = 1;
                            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                            TextLabel3.ZIndex = 10;
                            TextLabel3.Parent = Frame13;
                            TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
                            TextLabel3.Position = UDim2.new(1, -(v677 + 116), 0, 0);
                            TextLabel3.Size = UDim2.fromOffset(106, 50);
                            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                        end;

                        local v679;

                        if u659 then
                            v679 = Color3.fromRGB(88, 62, 138);
                        else
                            v679 = KEY_IDLE;
                        end;

                        local v680;

                        if u659 then
                            v680 = GOLD;
                        else
                            v680 = WHITE;
                        end;

                        local v681, v682 = DungeonMenuTheme.Key(Frame13, "EquipTitle", u659 and "Wearing ✓" or "Equip Title", v679, v680, 10, function() -- Line: 2829
                            -- upvalues: Dungeon (ref), u659 (copy), u657 (copy)
                            Dungeon:FireServer("equipTitle", u659 and 0 or u657.tier);
                        end);
                        v681.AnchorPoint = Vector2.new(1, 0.5);
                        v681.Position = UDim2.new(1, -6, 0.5, 0);
                        v681.Size = UDim2.fromOffset(v677, 44);
                        v682.TextSize = u559 and 11 or 12;
                    else
                        local v683 = u657.name .. "\nNameplate";
                        local accent2 = u657.accent;
                        local TextLabel3 = Instance.new("TextLabel");
                        TextLabel3.Name = "UnlockNote";
                        TextLabel3.BackgroundTransparency = 1;
                        TextLabel3.FontFace = FONT_SEMI;
                        TextLabel3.Text = v683;
                        TextLabel3.TextSize = 11;
                        TextLabel3.TextColor3 = accent2;
                        TextLabel3.TextStrokeTransparency = 1;
                        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel3.ZIndex = 10;
                        TextLabel3.Parent = Frame13;
                        TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
                        TextLabel3.Position = UDim2.new(1, -(v678 + 6), 0, 0);
                        TextLabel3.Size = UDim2.fromOffset(v678, 50);
                    end;

                    v676 = v676 + 56;
                end;

                local string_format_ret = string.format("%s Lunarium · %s Gems  ·  Hover or tap any icon", comma(v.lunarium), comma(v.gems));
                local u684 = nil;
                local v685 = {};

                if v.lunarium > 0 then
                    local v686 = {
                        id = 9508,
                        qty = comma(v.lunarium),
                        full = comma(v.lunarium) .. " Lunarium (Banner Currency)",
                        col = Color3.fromRGB(116, 206, 255),
                        qCol = Color3.fromRGB(184, 230, 255)
                    };
                    table.insert(v685, v686);
                end;

                if v.gems > 0 then
                    local v687 = {
                        id = 112,
                        col = nil,
                        qty = comma(v.gems),
                        full = comma(v.gems) .. " Gems",
                        qCol = Color3.fromRGB(255, 194, 210)
                    };
                    table.insert(v685, v687);
                end;

                local v688 = v;

                for _, v2 in ipairs(v.items) do
                    local v689;

                    if v2.count == 1 then
                        v689 = (v688.minRp >= 3200 or (v2.id == 10936 or v2.id == 1460)) and true or v2.id == 1614;
                    else
                        v689 = false;
                    end;

                    local v690 = v2.bound and " (Account-Bound)" or "";
                    local v691 = {
                        id = v2.id,
                        qty = string.format("%dx", v2.count),
                        full = string.format("%dx %s%s", v2.count, v2.name, v690)
                    };
                    local v692;

                    if v689 then
                        v692 = v688.accent;
                    else
                        v692 = nil;
                    end;

                    v691.col = v692;
                    v691.qCol = WHITE;
                    table.insert(v685, v691);
                end;

                local v693 = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).X - u561 * 2 - 22;
                local math_max_ret4 = math.max(260, v693);
                local v694 = 50;
                local v695 = u559 and 50 or 54;
                local v696 = u559 and 54 or 58;

                for i, v2 in ipairs(v685) do
                    if math_max_ret4 < v694 + v695 and v694 > 50 then
                        v676 = v676 + (v696 + 6);
                        v694 = 50;
                    end;

                    drawRewardTile(Frame12, "Tile_" .. i, v2.id, v2.qty, v2.full, v2.col, v2.qCol, v695, v696, 8, function(p697) -- Line: 2891
                        -- upvalues: u684 (ref), WHITE (ref)
                        if u684 then
                            u684.Text = p697;
                            u684.TextColor3 = WHITE;
                        end;
                    end).Position = UDim2.fromOffset(v694, v676);
                    v694 = v694 + (v695 + 6);
                end;

                local v698 = v676 + (v696 + 6);
                local Color3_fromRGB_ret5 = Color3.fromRGB(184, 214, 230);
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Inspect";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT_MEDIUM;
                TextLabel3.Text = string_format_ret;
                TextLabel3.TextSize = 11;
                TextLabel3.TextColor3 = Color3_fromRGB_ret5;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.ZIndex = 8;
                TextLabel3.Parent = Frame12;
                local v699 = TextLabel3;
                v699.Position = UDim2.fromOffset(50, v698);
                v699.Size = UDim2.new(1, -60, 0, 16);
                v699.TextTruncate = Enum.TextTruncate.AtEnd;
                local math_max_ret5 = math.max(96, v698 + 24);
                Frame12.Size = UDim2.new(1, -20, 0, math_max_ret5);
                v650 = v650 + (math_max_ret5 + 8);
            end;

            ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v650 + 6);

            return;
        end;

        if not u560 then
            local Frame9 = Instance.new("Frame");
            Frame9.Name = "LevelsWell";
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = 5;
            Frame9.Parent = Frame5;
            Frame9.BackgroundTransparency = 0;
            Frame9.BackgroundColor3 = WELL;
            Frame9.Position = UDim2.fromOffset(u561, v585);
            Frame9.Size = UDim2.new(1, -u561 * 2, 1, -v585 - 8);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "State";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_MEDIUM;
            TextLabel.Text = "Loading Delve Level track...";
            TextLabel.TextSize = 13;
            TextLabel.TextColor3 = MUTED;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.ZIndex = 7;
            TextLabel.Parent = Frame9;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.Size = UDim2.fromScale(1, 1);

            return;
        end;

        local v700 = typeof(u560.claimedLevels) ~= "table" and {} or u560.claimedLevels;
        local v701 = u560.established ~= false;

        local function drawLevelSummary(p702: userdata, p703: number, p704: number) -- Line: 2261
            -- upvalues: u562 (copy), math_max_ret (copy), u561 (copy), INSET (ref), u602 (copy), GOLD (ref), u559 (copy), getSeasonInfo (ref), u560 (copy), DungeonConfig (ref), u565 (copy), u566 (copy), FONT (ref), comma (ref), u567 (copy), u568 (copy), MUTED (ref), FONT_SEMI (ref), TRACK (ref), u569 (copy), EMERALD (ref), KEY_DIM (ref), EMERALD_INK (ref), DungeonMenuTheme (ref), InventoryChrome (ref), Dungeon (ref)
            local v705 = u562 or math_max_ret - u561 * 2 < 420;
            local v706 = v705 and 112 or 74;
            local Frame9 = Instance.new("Frame");
            Frame9.Name = "LevelSummary";
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = 7;
            Frame9.Parent = p702;
            Frame9.BackgroundTransparency = 0;
            Frame9.BackgroundColor3 = INSET;
            Frame9.Position = UDim2.fromOffset(u602 and 8 or u561, p704);
            Frame9.Size = UDim2.new(1, p703, 0, v706);
            local Frame10 = Instance.new("Frame");
            Frame10.Name = "Accent";
            Frame10.BackgroundTransparency = 1;
            Frame10.BorderSizePixel = 0;
            Frame10.ZIndex = 8;
            Frame10.Parent = Frame9;
            Frame10.BackgroundTransparency = 0;
            Frame10.BackgroundColor3 = GOLD;
            Frame10.Size = UDim2.new(0, 3, 1, 0);
            local v707 = v705 and 0 or (u559 and 134 or 152);
            local v708 = v705 and 12 or v707 + 24;
            local v709 = getSeasonInfo(u560);
            local v710;

            if typeof(v709.label) == "string" and v709.label ~= "" then
                v710 = v709.label;
            else
                v710 = "Season " .. DungeonConfig.SEASON;
            end;

            local string_format_ret = string.format("%s Delve Level  ·  Lv.%d / %d", v710, u565, u566);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Title";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT;
            TextLabel.Text = string_format_ret;
            TextLabel.TextSize = u559 and 13 or 15;
            TextLabel.TextColor3 = GOLD;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.ZIndex = 8;
            TextLabel.Parent = Frame9;
            TextLabel.Position = UDim2.fromOffset(12, 6);
            TextLabel.Size = UDim2.new(1, -(v708 + 12), 0, 20);
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            local v711 = tonumber(u560.delveWeeklyXp) or 0;
            local v712 = tonumber(u560.delveWeeklyCap) or DungeonConfig.DELVE_WEEKLY_XP_CAP;
            local v713;

            if u566 <= u565 then
                v713 = "MAX LEVEL REACHED";
            elseif v712 > 0 and v712 <= v711 then
                v713 = string.format("%s / %s XP  ·  Weekly XP cap (%s/%s)", comma(u567), comma(u568), comma(v711), comma(v712));
            else
                v713 = string.format("%s / %s XP to Lv.%d  ·  Weekly %s/%s", comma(u567), comma(u568), u565 + 1, comma(v711), comma(v712));
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Xp";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = v713;
            TextLabel2.TextSize = 11;
            TextLabel2.TextColor3 = MUTED;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.ZIndex = 8;
            TextLabel2.Parent = Frame9;
            TextLabel2.Position = UDim2.fromOffset(12, 26);
            TextLabel2.Size = UDim2.new(1, -(v708 + 12), 0, 16);
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            local Frame11 = Instance.new("Frame");
            Frame11.Name = "Track";
            Frame11.BackgroundTransparency = 1;
            Frame11.BorderSizePixel = 0;
            Frame11.ZIndex = 8;
            Frame11.Parent = Frame9;
            Frame11.BackgroundTransparency = 0;
            Frame11.BackgroundColor3 = TRACK;
            Frame11.Position = UDim2.fromOffset(12, 46);
            Frame11.Size = UDim2.new(1, -(v708 + 12), 0, 14);
            local Frame12 = Instance.new("Frame");
            Frame12.Name = "Fill";
            Frame12.BackgroundTransparency = 1;
            Frame12.BorderSizePixel = 0;
            Frame12.ZIndex = 9;
            Frame12.Parent = Frame11;
            Frame12.BackgroundTransparency = 0;
            Frame12.BackgroundColor3 = GOLD;
            local v714;

            if u566 <= u565 then
                v714 = 1;
            else
                local v715 = u567 / math.max(1, u568);
                v714 = math.clamp(v715, 0, 1);
            end;

            Frame12.Size = UDim2.fromScale(v714, 1);
            local u716 = u569 > 0;
            local v717 = not u716 and "Nothing to Claim" or string.format("Claim All (%d)", u569);
            local v718;

            if u716 then
                v718 = EMERALD;
            else
                v718 = KEY_DIM;
            end;

            local v719;

            if u716 then
                v719 = EMERALD_INK;
            else
                v719 = MUTED;
            end;

            local u720, u721 = DungeonMenuTheme.Key(Frame9, "ClaimAll", v717, v718, v719, 9, function() -- Line: 2301
            end);
            u720.Interactable = u716;

            if v705 then
                u720.Position = UDim2.fromOffset(12, 64);
                u720.Size = UDim2.new(1, -24, 0, 44);
            else
                u720.AnchorPoint = Vector2.new(1, 0.5);
                u720.Position = UDim2.new(1, -10, 0.5, 0);
                u720.Size = UDim2.fromOffset(v707, 44);
            end;

            u721.TextSize = u559 and 12 or 13;
            u720.Activated:Connect(function() -- Line: 2312
                -- upvalues: u716 (copy), u720 (copy), InventoryChrome (ref), u721 (copy), Dungeon (ref)
                if not (u716 and u720.Interactable) then
                    return;
                end;

                u720.Interactable = false;
                u720.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                u721.Text = "Claiming...";
                Dungeon:FireServer("claimLevel", "all");
            end);

            return v706;
        end;

        local function drawFilterRow(p722: userdata, p723: number, p724: number) -- Line: 2322
            -- upvalues: u602 (copy), u561 (copy), u569 (copy), u102 (ref), KEY_ACTIVE (ref), KEY_IDLE (ref), DARK_INK (ref), WHITE (ref), u127 (ref), DungeonMenuTheme (ref), u562 (copy)
            local Frame9 = Instance.new("Frame");
            Frame9.Name = "LevelFilterRow";
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = 7;
            Frame9.Parent = p722;
            Frame9.Position = UDim2.fromOffset(u602 and 8 or u561, p724);
            Frame9.Size = UDim2.new(1, p723, 0, 44);
            local v725 = {
                {
                    key = "All",
                    label = "All 1-50"
                },
                {
                    key = "Claimable",
                    label = u569 <= 0 and "Claimable" or string.format("Claimable (%d)", u569)
                },
                {
                    key = "Milestones",
                    label = "Milestones"
                }
            };

            for i, v in ipairs(v725) do
                local v726 = u102 == v.key;
                local v727;

                if v726 then
                    v727 = KEY_ACTIVE;
                else
                    v727 = KEY_IDLE;
                end;

                local v728;

                if v726 then
                    v728 = DARK_INK;
                else
                    v728 = WHITE;
                end;

                local v729, v730 = DungeonMenuTheme.Key(Frame9, "LF_" .. v.key, v.label, v727, v728, 8, function() -- Line: 2333
                    -- upvalues: u102 (ref), v (copy), u127 (ref)
                    u102 = v.key;
                    u127();
                end);
                v729.Position = UDim2.new((i - 1) / 3, i == 1 and 0 or 3, 0, 0);
                v729.Size = UDim2.new(0.3333333333333333, i == 2 and -6 or -3, 0, 44);
                v730.TextSize = u562 and 11 or 12;
            end;

            return 44;
        end;

        if not u602 then
            local v731 = v585 + (drawLevelSummary(Frame5, -u561 * 2, v585) + 6);
            v585 = v731 + (drawFilterRow(Frame5, -u561 * 2, v731) + 8);
        end;

        local Frame9 = Instance.new("Frame");
        Frame9.Name = "LevelsWell";
        Frame9.BackgroundTransparency = 1;
        Frame9.BorderSizePixel = 0;
        Frame9.ZIndex = 5;
        Frame9.Parent = Frame5;
        Frame9.BackgroundTransparency = 0;
        Frame9.BackgroundColor3 = WELL;
        Frame9.Position = UDim2.fromOffset(u561, v585);
        Frame9.Size = UDim2.new(1, -u561 * 2, 1, -v585 - 8);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "LevelsScroll";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.Size = UDim2.fromScale(1, 1);
        ScrollingFrame.ScrollBarThickness = 5;
        ScrollingFrame.ClipsDescendants = true;
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.ZIndex = 6;
        ScrollingFrame.Parent = Frame9;
        local v732 = 8;

        if u602 then
            local v733 = v732 + (drawLevelSummary(ScrollingFrame, -20, v732) + 6);
            v732 = v733 + (drawFilterRow(ScrollingFrame, -20, v733) + 8);
        end;

        local math_max_ret4 = math.max(260, math_max_ret - u561 * 2 - 20);
        local v734 = 0;
        local v735 = u562 and 94 or 112;

        for _, v in ipairs(DungeonConfig.DELVE_LEVELS) do
            local v736 = v700[tostring(v.level)] == true;
            local v737 = v.level <= u565;
            local v738, v739, v740, v741, v742, v743, v744, v745, v746, v747, v748, v749, v750, v751, v752, v753, v754, v755, v756, v757, v758, v759, v760, v761, v762, v763, v764, u765, v766, u767, v768, v769, v770, v771, v772, v773, v774, v775, v776, v777, v778;

            if u102 == "Claimable" then
                if v737 then
                    if not v736 then
                        if u102 ~= "Milestones" or v.major then
                            v734 = v734 + 1;

                            if v.requiresEstablished == true then
                                v738 = not v701;
                            else
                                v738 = false;
                            end;

                            if v737 then
                                v739 = not v736 and not v738;
                            else
                                v739 = v737;
                            end;

                            v740 = v.major == true;
                            v741 = v.level == 25 and true or v.level == 50;

                            if v740 and v741 then
                                v742 = Color3_fromRGB_ret2;
                            elseif v740 then
                                v742 = Color3_fromRGB_ret;
                            elseif v739 then
                                v742 = Color3.fromRGB(22, 68, 72);
                            else
                                v742 = INSET;
                            end;

                            if v740 and v741 then
                                v743 = VIOLET;
                            elseif v740 then
                                v743 = GOLD;
                            elseif v739 then
                                v743 = EMERALD;
                            elseif v736 then
                                v743 = EMERALD;
                            else
                                v743 = KEY_DIM;
                            end;

                            v744 = "LV_" .. v.level;
                            v745 = Instance.new("Frame");
                            v745.Name = v744;
                            v745.BackgroundTransparency = 1;
                            v745.BorderSizePixel = 0;
                            v745.ZIndex = 7;
                            v745.Parent = ScrollingFrame;
                            v745.BackgroundTransparency = 0;
                            v745.BackgroundColor3 = v742;
                            v745.Position = UDim2.fromOffset(8, v732);
                            v746 = Instance.new("Frame");
                            v746.Name = "Accent";
                            v746.BackgroundTransparency = 1;
                            v746.BorderSizePixel = 0;
                            v746.ZIndex = 8;
                            v746.Parent = v745;
                            v746.BackgroundTransparency = 0;
                            v746.BackgroundColor3 = v743;
                            v746.Size = UDim2.new(0, 3, 1, 0);

                            if v740 then
                                v747 = Color3.fromRGB(28, 22, 42);
                            else
                                v747 = WELL;
                            end;

                            v748 = Instance.new("Frame");
                            v748.Name = "LvTag";
                            v748.BackgroundTransparency = 1;
                            v748.BorderSizePixel = 0;
                            v748.ZIndex = 8;
                            v748.Parent = v745;
                            v748.BackgroundTransparency = 0;
                            v748.BackgroundColor3 = v747;
                            v748.Position = UDim2.fromOffset(12, 8);
                            v748.Size = UDim2.fromOffset(54, 22);
                            v749 = "Lv." .. v.level;

                            if v740 then
                                v750 = GOLD;
                            elseif v737 then
                                v750 = WHITE;
                            else
                                v750 = MUTED;
                            end;

                            v751 = Instance.new("TextLabel");
                            v751.Name = "L";
                            v751.BackgroundTransparency = 1;
                            v751.FontFace = FONT;
                            v751.Text = v749;
                            v751.TextSize = 12;
                            v751.TextColor3 = v750;
                            v751.TextStrokeTransparency = 1;
                            v751.TextXAlignment = Enum.TextXAlignment.Left;
                            v751.TextYAlignment = Enum.TextYAlignment.Center;
                            v751.ZIndex = 9;
                            v751.Parent = v748;
                            v751.TextXAlignment = Enum.TextXAlignment.Center;
                            v751.Size = UDim2.fromScale(1, 1);

                            if v740 then
                                if v741 then
                                    v752 = VIOLET;
                                else
                                    v752 = GOLD;
                                end;

                                v753 = Instance.new("Frame");
                                v753.Name = "MajorTag";
                                v753.BackgroundTransparency = 1;
                                v753.BorderSizePixel = 0;
                                v753.ZIndex = 8;
                                v753.Parent = v745;
                                v753.BackgroundTransparency = 0;
                                v753.BackgroundColor3 = v752;
                                v753.Position = UDim2.fromOffset(72, 10);
                                v753.Size = UDim2.fromOffset(70, 18);

                                if v741 then
                                    v754 = VIOLET_INK;
                                else
                                    v754 = EMERALD_INK;
                                end;

                                v755 = Instance.new("TextLabel");
                                v755.Name = "L";
                                v755.BackgroundTransparency = 1;
                                v755.FontFace = FONT;
                                v755.Text = "MILESTONE";
                                v755.TextSize = 9;
                                v755.TextColor3 = v754;
                                v755.TextStrokeTransparency = 1;
                                v755.TextXAlignment = Enum.TextXAlignment.Left;
                                v755.TextYAlignment = Enum.TextYAlignment.Center;
                                v755.ZIndex = 9;
                                v755.Parent = v753;
                                v755.TextXAlignment = Enum.TextXAlignment.Center;
                                v755.Size = UDim2.fromScale(1, 1);
                                v756 = 76;
                            else
                                v756 = 0;
                            end;

                            v757 = v.title;
                            v758 = WHITE;
                            v759 = Instance.new("TextLabel");
                            v759.Name = "Title";
                            v759.BackgroundTransparency = 1;
                            v759.FontFace = FONT_SEMI;
                            v759.Text = v757;
                            v759.TextSize = u559 and 13 or 14;
                            v759.TextColor3 = v758;
                            v759.TextStrokeTransparency = 1;
                            v759.TextXAlignment = Enum.TextXAlignment.Left;
                            v759.TextYAlignment = Enum.TextYAlignment.Center;
                            v759.ZIndex = 8;
                            v759.Parent = v745;
                            v759.Position = UDim2.fromOffset(v756 + 72, 8);
                            v759.Size = UDim2.new(1, -(v735 + 72 + v756 + 14), 0, 22);
                            v759.TextTruncate = Enum.TextTruncate.AtEnd;
                            v760 = buildTrackChips(v.gems, v.lunarium, v.items, v601);

                            if v.requiresEstablished then
                                v761 = {
                                    id = -3,
                                    label = "Established"
                                };

                                if v738 and v737 then
                                    v762 = ERROR_TEXT;
                                else
                                    v762 = GOLD;
                                end;

                                v761.accent = v762;
                                table.insert(v760, v761);
                            end;

                            v763 = layoutRewardChips(v745, "C", 12, 36, math_max_ret4 - (v735 + 18), 8, v760) + 10;
                            v764 = math.max(76, v763);
                            v745.Size = UDim2.new(1, -20, 0, v764);

                            if v739 then
                                u765, v766 = DungeonMenuTheme.Key(v745, "Claim", "Claim", VIOLET, VIOLET_INK, 9, function() -- Line: 2444
                                end);
                                u767 = v766;
                                u765.AnchorPoint = Vector2.new(1, 0.5);
                                u765.Position = UDim2.new(1, -10, 0.5, 0);
                                u765.Size = UDim2.fromOffset(v735, 44);
                                u767.TextSize = u559 and 12 or 13;
                                u765.Activated:Connect(function() -- Line: 2449
                                    -- upvalues: u765 (copy), InventoryChrome (ref), u767 (copy), Dungeon (ref), v (copy)
                                    if not u765.Interactable then
                                        return;
                                    end;

                                    u765.Interactable = false;
                                    u765.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                                    u767.Text = "Claiming...";
                                    Dungeon:FireServer("claimLevel", v.level);
                                end);
                            elseif v736 then
                                v768 = Color3.fromRGB(24, 72, 54);
                                v769 = Instance.new("Frame");
                                v769.Name = "ClaimedBadge";
                                v769.BackgroundTransparency = 1;
                                v769.BorderSizePixel = 0;
                                v769.ZIndex = 8;
                                v769.Parent = v745;
                                v769.BackgroundTransparency = 0;
                                v769.BackgroundColor3 = v768;
                                v769.AnchorPoint = Vector2.new(1, 0.5);
                                v769.Position = UDim2.new(1, -10, 0.5, 0);
                                v769.Size = UDim2.fromOffset(v735, 32);
                                v770 = EMERALD;
                                v771 = Instance.new("TextLabel");
                                v771.Name = "T";
                                v771.BackgroundTransparency = 1;
                                v771.FontFace = FONT_SEMI;
                                v771.Text = "Claimed";
                                v771.TextSize = 12;
                                v771.TextColor3 = v770;
                                v771.TextStrokeTransparency = 1;
                                v771.TextXAlignment = Enum.TextXAlignment.Left;
                                v771.TextYAlignment = Enum.TextYAlignment.Center;
                                v771.ZIndex = 9;
                                v771.Parent = v769;
                                v771.TextXAlignment = Enum.TextXAlignment.Center;
                                v771.Size = UDim2.fromScale(1, 1);
                            elseif v738 and v737 then
                                v772 = Instance.new("Frame");
                                v772.Name = "EstReq";
                                v772.BackgroundTransparency = 1;
                                v772.BorderSizePixel = 0;
                                v772.ZIndex = 8;
                                v772.Parent = v745;
                                v772.AnchorPoint = Vector2.new(1, 0.5);
                                v772.Position = UDim2.new(1, -10, 0.5, 0);
                                v772.Size = UDim2.fromOffset(v735, 34);
                                v773 = GOLD;
                                v774 = Instance.new("TextLabel");
                                v774.Name = "Top";
                                v774.BackgroundTransparency = 1;
                                v774.FontFace = FONT_SEMI;
                                v774.Text = "Account Gate";
                                v774.TextSize = 11;
                                v774.TextColor3 = v773;
                                v774.TextStrokeTransparency = 1;
                                v774.TextXAlignment = Enum.TextXAlignment.Left;
                                v774.TextYAlignment = Enum.TextYAlignment.Center;
                                v774.ZIndex = 9;
                                v774.Parent = v772;
                                v774.TextXAlignment = Enum.TextXAlignment.Right;
                                v774.Size = UDim2.new(1, 0, 0, 15);
                                v775 = ERROR_TEXT;
                                v776 = Instance.new("TextLabel");
                                v776.Name = "Sub";
                                v776.BackgroundTransparency = 1;
                                v776.FontFace = FONT_MEDIUM;
                                v776.Text = "Established";
                                v776.TextSize = 10;
                                v776.TextColor3 = v775;
                                v776.TextStrokeTransparency = 1;
                                v776.TextXAlignment = Enum.TextXAlignment.Left;
                                v776.TextYAlignment = Enum.TextYAlignment.Center;
                                v776.ZIndex = 9;
                                v776.Parent = v772;
                                v776.TextXAlignment = Enum.TextXAlignment.Right;
                                v776.Position = UDim2.fromOffset(0, 16);
                                v776.Size = UDim2.new(1, 0, 0, 16);
                            else
                                v777 = MUTED;
                                v778 = Instance.new("TextLabel");
                                v778.Name = "Locked";
                                v778.BackgroundTransparency = 1;
                                v778.FontFace = FONT_MEDIUM;
                                v778.Text = "Locked";
                                v778.TextSize = 12;
                                v778.TextColor3 = v777;
                                v778.TextStrokeTransparency = 1;
                                v778.TextXAlignment = Enum.TextXAlignment.Left;
                                v778.TextYAlignment = Enum.TextYAlignment.Center;
                                v778.ZIndex = 8;
                                v778.Parent = v745;
                                v778.TextXAlignment = Enum.TextXAlignment.Right;
                                v778.AnchorPoint = Vector2.new(1, 0.5);
                                v778.Position = UDim2.new(1, -12, 0.5, 0);
                                v778.Size = UDim2.fromOffset(v735, 24);
                            end;

                            v732 = v732 + (v764 + 8);
                        end;
                    end;
                end;
            elseif u102 ~= "Milestones" or v.major then
                v734 = v734 + 1;

                if v.requiresEstablished == true then
                    v738 = not v701;
                else
                    v738 = false;
                end;

                if v737 then
                    v739 = not v736 and not v738;
                else
                    v739 = v737;
                end;

                v740 = v.major == true;
                v741 = v.level == 25 and true or v.level == 50;

                if v740 and v741 then
                    v742 = Color3_fromRGB_ret2;
                elseif v740 then
                    v742 = Color3_fromRGB_ret;
                elseif v739 then
                    v742 = Color3.fromRGB(22, 68, 72);
                else
                    v742 = INSET;
                end;

                if v740 and v741 then
                    v743 = VIOLET;
                elseif v740 then
                    v743 = GOLD;
                elseif v739 then
                    v743 = EMERALD;
                elseif v736 then
                    v743 = EMERALD;
                else
                    v743 = KEY_DIM;
                end;

                v744 = "LV_" .. v.level;
                v745 = Instance.new("Frame");
                v745.Name = v744;
                v745.BackgroundTransparency = 1;
                v745.BorderSizePixel = 0;
                v745.ZIndex = 7;
                v745.Parent = ScrollingFrame;
                v745.BackgroundTransparency = 0;
                v745.BackgroundColor3 = v742;
                v745.Position = UDim2.fromOffset(8, v732);
                v746 = Instance.new("Frame");
                v746.Name = "Accent";
                v746.BackgroundTransparency = 1;
                v746.BorderSizePixel = 0;
                v746.ZIndex = 8;
                v746.Parent = v745;
                v746.BackgroundTransparency = 0;
                v746.BackgroundColor3 = v743;
                v746.Size = UDim2.new(0, 3, 1, 0);

                if v740 then
                    v747 = Color3.fromRGB(28, 22, 42);
                else
                    v747 = WELL;
                end;

                v748 = Instance.new("Frame");
                v748.Name = "LvTag";
                v748.BackgroundTransparency = 1;
                v748.BorderSizePixel = 0;
                v748.ZIndex = 8;
                v748.Parent = v745;
                v748.BackgroundTransparency = 0;
                v748.BackgroundColor3 = v747;
                v748.Position = UDim2.fromOffset(12, 8);
                v748.Size = UDim2.fromOffset(54, 22);
                v749 = "Lv." .. v.level;

                if v740 then
                    v750 = GOLD;
                elseif v737 then
                    v750 = WHITE;
                else
                    v750 = MUTED;
                end;

                v751 = Instance.new("TextLabel");
                v751.Name = "L";
                v751.BackgroundTransparency = 1;
                v751.FontFace = FONT;
                v751.Text = v749;
                v751.TextSize = 12;
                v751.TextColor3 = v750;
                v751.TextStrokeTransparency = 1;
                v751.TextXAlignment = Enum.TextXAlignment.Left;
                v751.TextYAlignment = Enum.TextYAlignment.Center;
                v751.ZIndex = 9;
                v751.Parent = v748;
                v751.TextXAlignment = Enum.TextXAlignment.Center;
                v751.Size = UDim2.fromScale(1, 1);

                if v740 then
                    if v741 then
                        v752 = VIOLET;
                    else
                        v752 = GOLD;
                    end;

                    v753 = Instance.new("Frame");
                    v753.Name = "MajorTag";
                    v753.BackgroundTransparency = 1;
                    v753.BorderSizePixel = 0;
                    v753.ZIndex = 8;
                    v753.Parent = v745;
                    v753.BackgroundTransparency = 0;
                    v753.BackgroundColor3 = v752;
                    v753.Position = UDim2.fromOffset(72, 10);
                    v753.Size = UDim2.fromOffset(70, 18);

                    if v741 then
                        v754 = VIOLET_INK;
                    else
                        v754 = EMERALD_INK;
                    end;

                    v755 = Instance.new("TextLabel");
                    v755.Name = "L";
                    v755.BackgroundTransparency = 1;
                    v755.FontFace = FONT;
                    v755.Text = "MILESTONE";
                    v755.TextSize = 9;
                    v755.TextColor3 = v754;
                    v755.TextStrokeTransparency = 1;
                    v755.TextXAlignment = Enum.TextXAlignment.Left;
                    v755.TextYAlignment = Enum.TextYAlignment.Center;
                    v755.ZIndex = 9;
                    v755.Parent = v753;
                    v755.TextXAlignment = Enum.TextXAlignment.Center;
                    v755.Size = UDim2.fromScale(1, 1);
                    v756 = 76;
                else
                    v756 = 0;
                end;

                v757 = v.title;
                v758 = WHITE;
                v759 = Instance.new("TextLabel");
                v759.Name = "Title";
                v759.BackgroundTransparency = 1;
                v759.FontFace = FONT_SEMI;
                v759.Text = v757;
                v759.TextSize = u559 and 13 or 14;
                v759.TextColor3 = v758;
                v759.TextStrokeTransparency = 1;
                v759.TextXAlignment = Enum.TextXAlignment.Left;
                v759.TextYAlignment = Enum.TextYAlignment.Center;
                v759.ZIndex = 8;
                v759.Parent = v745;
                v759.Position = UDim2.fromOffset(v756 + 72, 8);
                v759.Size = UDim2.new(1, -(v735 + 72 + v756 + 14), 0, 22);
                v759.TextTruncate = Enum.TextTruncate.AtEnd;
                v760 = buildTrackChips(v.gems, v.lunarium, v.items, v601);

                if v.requiresEstablished then
                    v761 = {
                        id = -3,
                        label = "Established"
                    };

                    if v738 and v737 then
                        v762 = ERROR_TEXT;
                    else
                        v762 = GOLD;
                    end;

                    v761.accent = v762;
                    table.insert(v760, v761);
                end;

                v763 = layoutRewardChips(v745, "C", 12, 36, math_max_ret4 - (v735 + 18), 8, v760) + 10;
                v764 = math.max(76, v763);
                v745.Size = UDim2.new(1, -20, 0, v764);

                if v739 then
                    u765, v766 = DungeonMenuTheme.Key(v745, "Claim", "Claim", VIOLET, VIOLET_INK, 9, function() -- Line: 2444
                    end);
                    u767 = v766;
                    u765.AnchorPoint = Vector2.new(1, 0.5);
                    u765.Position = UDim2.new(1, -10, 0.5, 0);
                    u765.Size = UDim2.fromOffset(v735, 44);
                    u767.TextSize = u559 and 12 or 13;
                    u765.Activated:Connect(function() -- Line: 2449
                        -- upvalues: u765 (copy), InventoryChrome (ref), u767 (copy), Dungeon (ref), v (copy)
                        if not u765.Interactable then
                            return;
                        end;

                        u765.Interactable = false;
                        u765.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                        u767.Text = "Claiming...";
                        Dungeon:FireServer("claimLevel", v.level);
                    end);
                elseif v736 then
                    v768 = Color3.fromRGB(24, 72, 54);
                    v769 = Instance.new("Frame");
                    v769.Name = "ClaimedBadge";
                    v769.BackgroundTransparency = 1;
                    v769.BorderSizePixel = 0;
                    v769.ZIndex = 8;
                    v769.Parent = v745;
                    v769.BackgroundTransparency = 0;
                    v769.BackgroundColor3 = v768;
                    v769.AnchorPoint = Vector2.new(1, 0.5);
                    v769.Position = UDim2.new(1, -10, 0.5, 0);
                    v769.Size = UDim2.fromOffset(v735, 32);
                    v770 = EMERALD;
                    v771 = Instance.new("TextLabel");
                    v771.Name = "T";
                    v771.BackgroundTransparency = 1;
                    v771.FontFace = FONT_SEMI;
                    v771.Text = "Claimed";
                    v771.TextSize = 12;
                    v771.TextColor3 = v770;
                    v771.TextStrokeTransparency = 1;
                    v771.TextXAlignment = Enum.TextXAlignment.Left;
                    v771.TextYAlignment = Enum.TextYAlignment.Center;
                    v771.ZIndex = 9;
                    v771.Parent = v769;
                    v771.TextXAlignment = Enum.TextXAlignment.Center;
                    v771.Size = UDim2.fromScale(1, 1);
                elseif v738 and v737 then
                    v772 = Instance.new("Frame");
                    v772.Name = "EstReq";
                    v772.BackgroundTransparency = 1;
                    v772.BorderSizePixel = 0;
                    v772.ZIndex = 8;
                    v772.Parent = v745;
                    v772.AnchorPoint = Vector2.new(1, 0.5);
                    v772.Position = UDim2.new(1, -10, 0.5, 0);
                    v772.Size = UDim2.fromOffset(v735, 34);
                    v773 = GOLD;
                    v774 = Instance.new("TextLabel");
                    v774.Name = "Top";
                    v774.BackgroundTransparency = 1;
                    v774.FontFace = FONT_SEMI;
                    v774.Text = "Account Gate";
                    v774.TextSize = 11;
                    v774.TextColor3 = v773;
                    v774.TextStrokeTransparency = 1;
                    v774.TextXAlignment = Enum.TextXAlignment.Left;
                    v774.TextYAlignment = Enum.TextYAlignment.Center;
                    v774.ZIndex = 9;
                    v774.Parent = v772;
                    v774.TextXAlignment = Enum.TextXAlignment.Right;
                    v774.Size = UDim2.new(1, 0, 0, 15);
                    v775 = ERROR_TEXT;
                    v776 = Instance.new("TextLabel");
                    v776.Name = "Sub";
                    v776.BackgroundTransparency = 1;
                    v776.FontFace = FONT_MEDIUM;
                    v776.Text = "Established";
                    v776.TextSize = 10;
                    v776.TextColor3 = v775;
                    v776.TextStrokeTransparency = 1;
                    v776.TextXAlignment = Enum.TextXAlignment.Left;
                    v776.TextYAlignment = Enum.TextYAlignment.Center;
                    v776.ZIndex = 9;
                    v776.Parent = v772;
                    v776.TextXAlignment = Enum.TextXAlignment.Right;
                    v776.Position = UDim2.fromOffset(0, 16);
                    v776.Size = UDim2.new(1, 0, 0, 16);
                else
                    v777 = MUTED;
                    v778 = Instance.new("TextLabel");
                    v778.Name = "Locked";
                    v778.BackgroundTransparency = 1;
                    v778.FontFace = FONT_MEDIUM;
                    v778.Text = "Locked";
                    v778.TextSize = 12;
                    v778.TextColor3 = v777;
                    v778.TextStrokeTransparency = 1;
                    v778.TextXAlignment = Enum.TextXAlignment.Left;
                    v778.TextYAlignment = Enum.TextYAlignment.Center;
                    v778.ZIndex = 8;
                    v778.Parent = v745;
                    v778.TextXAlignment = Enum.TextXAlignment.Right;
                    v778.AnchorPoint = Vector2.new(1, 0.5);
                    v778.Position = UDim2.new(1, -12, 0.5, 0);
                    v778.Size = UDim2.fromOffset(v735, 24);
                end;

                v732 = v732 + (v764 + 8);
            end;
        end;

        if v734 == 0 then
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Empty";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_MEDIUM;
            TextLabel.Text = "No unclaimed level rewards yet. Complete Dungeon runs or Bounties to earn Delve XP.";
            TextLabel.TextSize = 13;
            TextLabel.TextColor3 = MUTED;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.ZIndex = 7;
            TextLabel.Parent = ScrollingFrame;
            TextLabel.TextWrapped = true;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.Position = UDim2.fromOffset(18, v732 + 16);
            TextLabel.Size = UDim2.new(1, -36, 0, 44);
            local v779, v780 = DungeonMenuTheme.Key(ScrollingFrame, "ShowAll", "Show All Levels", KEY_IDLE, WHITE, 8, function() -- Line: 2493
                -- upvalues: u102 (ref), u127 (ref)
                u102 = "All";
                u127();
            end);
            v779.AnchorPoint = Vector2.new(0.5, 0);
            v779.Position = UDim2.new(0.5, 0, 0, v732 + 70);
            v779.Size = UDim2.fromOffset(160, 44);
            v780.TextSize = 13;
            v732 = v732 + 126;
        end;

        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v732 + 8);
    end;

    local function renderProfile(p781: boolean) -- Line: 2915
        -- upvalues: Frame5 (copy), DungeonUiScale (ref), ScreenGui (copy), DungeonProfileView (ref), u86 (copy), u116 (ref), Dungeon (copy), u117 (ref), u118 (ref), u107 (ref), u108 (copy), u1 (ref), drawAtlasIcon (copy), tierColor (ref), comma (ref), clockText (ref), u98 (ref), u127 (ref), u99 (copy), GameAudio (ref)
        local X = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).X;
        local math_max_ret = math.max(280, X);
        local Y = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).Y;
        local math_max_ret2 = math.max(200, Y);
        local Render = DungeonProfileView.Render;
        local v782 = {
            body = Frame5,
            bodyW = math_max_ret,
            bodyH = math_max_ret2,
            player = u86,
            data = u116
        };
        local v783;

        if u116 and typeof(u116.activePet) == "table" then
            v783 = u116.activePet;
        else
            v783 = nil;
        end;

        v782.activePet = v783;
        local v784;

        if u116 and typeof(u116.seasonInfo) == "table" then
            v784 = u116.seasonInfo;
        else
            v784 = nil;
        end;

        v782.seasonInfo = v784;
        v782.remote = Dungeon;
        v782.compact = p781;
        v782.inlineNotice = u117;
        v782.inlineOk = u118;
        v782.inspectedWeapon = u107;
        v782.state = u108;
        v782.drawEmblem = u1.DrawEmblem;
        v782.drawAtlasIcon = drawAtlasIcon;
        v782.tierColor = tierColor;
        v782.comma = comma;
        v782.clockText = clockText;

        function v782.onSelectWeapon(p785: string) -- Line: 2937
            -- upvalues: u107 (ref)
            u107 = p785;
        end;

        function v782.onOpenSkillTree() -- Line: 2940
            -- upvalues: u98 (ref), u127 (ref), u99 (ref), u117 (ref), GameAudio (ref)
            if u98 == "SkillTree" then
                u127();

                return;
            end;

            if u98 ~= "SkillTree" then
                table.insert(u99, u98);

                if #u99 > 8 then
                    table.remove(u99, 1);
                end;

                u98 = "SkillTree";
            end;

            u117 = nil;
            GameAudio.Play("TabSwitch");
            u127();
        end;

        function v782.onRerender() -- Line: 2943
            -- upvalues: u127 (ref)
            u127();
        end;

        Render(v782);
    end;

    u129 = function() -- Line: 2949
        -- upvalues: Frame5 (copy), DungeonUiScale (ref), ScreenGui (copy), u124 (ref), u86 (copy), u116 (ref), u120 (ref), u110 (ref), u111 (ref), u112 (ref), u113 (ref), u104 (ref), u105 (ref), u103 (ref), u117 (ref), u118 (ref), Dungeon (copy), u1 (ref), drawAtlasIcon (copy), tierColor (ref), computeDivergentStats (copy), u122 (ref), registerSeasonLabel (copy), getSeasonInfo (ref), seasonCountdownText (ref), weaponElementOf (ref), elementalResonanceOf (ref), goView (copy), close (copy), openLoreModal (copy), DungeonConfig (ref), u106 (ref), u127 (ref), u114 (ref), canLaunchSelectedRun (copy)
        local v786 = {
            body = Frame5
        };
        local X = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).X;
        v786.bodyW = math.max(280, X);
        local Y = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).Y;
        v786.bodyH = math.max(180, Y);
        v786.size = u124;
        v786.player = u86;
        v786.data = u116;
        v786.loading = u120;
        v786.selectedMode = u110;
        v786.selectedDiff = u111;
        v786.selectedCorruption = u112;
        v786.wantAscension = u113;
        v786.ladderDiv = u104;
        v786.ladderStep = u105;
        v786.historyFilter = u103;
        v786.inlineNotice = u117;
        v786.inlineOk = u118;
        v786.remote = Dungeon;
        v786.drawEmblem = u1.DrawEmblem;
        v786.drawUiIcon = u1.DrawUiIcon;
        v786.drawAtlasIcon = drawAtlasIcon;
        v786.tierColor = tierColor;
        v786.computeStats = computeDivergentStats;

        function v786.registerWeeklyReset(p787: userdata) -- Line: 2973
            -- upvalues: u122 (ref)
            u122 = p787;
        end;

        v786.registerSeasonLabel = registerSeasonLabel;
        v786.getSeasonInfo = getSeasonInfo;
        v786.seasonCountdownText = seasonCountdownText;
        v786.weaponElementOf = weaponElementOf;
        v786.elementalResonanceOf = elementalResonanceOf;
        v786.goView = goView;
        v786.closePanel = close;
        v786.openLore = openLoreModal;

        function v786.setLadderTarget(p788: number, p789: number) -- Line: 2984
            -- upvalues: u104 (ref), DungeonConfig (ref), u105 (ref), u106 (ref), u127 (ref)
            u104 = math.clamp(p788, 0, DungeonConfig.CW_MAX_DIV);
            local steps = DungeonConfig.AscensionDiv(u104).steps;
            u105 = math.clamp(p789, 1, steps);
            u106 = true;
            u127();
        end;

        function v786.setHistoryFilter(p790: string) -- Line: 2991
            -- upvalues: u103 (ref), u127 (ref)
            u103 = p790;
            u127();
        end;

        function v786.startRun(p791: boolean, p792: number?) -- Line: 2995
            -- upvalues: u117 (ref), u116 (ref), u110 (ref), u114 (ref), u111 (ref), DungeonConfig (ref), Dungeon (ref), u112 (ref)
            u117 = nil;

            if not p792 then
                Dungeon:FireServer("start", u111, u110, u112, p791);

                return;
            end;

            local v793;

            if u116 and (typeof(u116.cw) == "table" and typeof(u116.cw.index) == "number") then
                v793 = u116.cw.index;
            else
                v793 = p792;
            end;

            u110 = "standard";
            local v794;

            if p792 == v793 then
                v794 = nil;
            else
                v794 = p792;
            end;

            u114 = v794;
            u111 = DungeonConfig.TierForDiv((DungeonConfig.ProtocolFromIndex(p792))).key;
            Dungeon:FireServer("start", u111, "standard", 0, p791, p792);
        end;

        function v786.togglePartyReady() -- Line: 3008
            -- upvalues: Dungeon (ref)
            Dungeon:FireServer("partyReady");
        end;

        v786.canLaunchRun = canLaunchSelectedRun;

        return v786;
    end;

    u127 = function() -- Line: 3015
        -- upvalues: u94 (ref), u122 (ref), u123 (copy), u98 (ref), u87 (copy), u110 (ref), DungeonConfig (ref), u104 (ref), paintHeader (copy), DungeonProfileView (ref), u108 (copy), Frame5 (copy), u124 (ref), DungeonMenuViews (ref), u129 (ref), renderPlayMode (copy), DungeonSkillTreeView (ref), DungeonUiScale (ref), ScreenGui (copy), u116 (ref), Dungeon (copy), u117 (ref), u118 (ref), u109 (copy), u1 (ref), comma (ref), u127 (ref), renderProfile (copy), renderRewards (copy), renderRanks (copy), renderParty (copy)
        if not u94 then
            return;
        end;

        u122 = nil;
        table.clear(u123);

        if u98 == "Hub" then
            u87.setMood("hub");
        elseif u98 == "PlayMode" then
            u87.setMood(u110 == "chill" and "chill" or "standard");
        elseif u98 == "ProtocolLadder" then
            u87.setMood("ladder", DungeonConfig.AscensionDiv(u104).accent);
        else
            u87.setMood("sub");
        end;

        paintHeader();
        DungeonProfileView.ReleaseRig(u108);

        for _, child in ipairs(Frame5:GetChildren()) do
            child:Destroy();
        end;

        local v795 = u124.compact or u124.compactH;

        if u98 == "Hub" then
            DungeonMenuViews.RenderHub(u129());

            return;
        end;

        if u98 == "PlayMode" then
            renderPlayMode(v795);

            return;
        end;

        if u98 == "ProtocolLadder" then
            DungeonMenuViews.RenderProtocolLadder(u129());

            return;
        end;

        if u98 == "History" then
            DungeonMenuViews.RenderMatchRecord(u129());

            return;
        end;

        if u98 ~= "SkillTree" then
            if u98 == "Profile" then
                renderProfile(v795);

                return;
            end;

            if u98 == "Rewards" then
                renderRewards(v795);

                return;
            end;

            if u98 == "Ranks" then
                renderRanks(v795);

                return;
            end;

            renderParty(v795);

            return;
        end;

        local Render = DungeonSkillTreeView.Render;
        local v796 = {
            body = Frame5
        };
        local X = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).X;
        v796.bodyW = math.max(280, X);
        local Y = (Frame5.AbsoluteSize / DungeonUiScale.Of(ScreenGui)).Y;
        v796.bodyH = math.max(200, Y);
        v796.size = u124;
        v796.data = u116;
        v796.remote = Dungeon;
        v796.inlineNotice = u117;
        v796.inlineOk = u118;
        v796.state = u109;
        v796.drawUiIcon = u1.DrawUiIcon;
        v796.comma = comma;

        function v796.onRerender() -- Line: 3053
            -- upvalues: u127 (ref)
            u127();
        end;

        Render(v796);
    end;

    u128 = function() -- Line: 3068
        -- upvalues: DialogMotion (ref), Frame (copy), u94 (ref), u128 (ref), u127 (ref), ScreenGui (copy), u124 (ref), DungeonMenuTheme (ref), Frame3 (copy), u90 (copy), u88 (copy), Frame4 (copy), Frame5 (copy)
        if DialogMotion.DeferLayout(Frame, function() -- Line: 3069
            -- upvalues: u94 (ref), u128 (ref), u127 (ref)
            if u94 then
                u128();
                u127();
            end;
        end) then
            return;
        end;

        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        u124 = DungeonMenuTheme.Measure(ScreenGui);
        Frame.Position = UDim2.fromOffset(u124.sx + u124.margin, u124.sy + u124.band + u124.margin);
        Frame.Size = UDim2.fromOffset(u124.innerW, u124.innerH);
        local headerH = u124.headerH;
        Frame3.Position = UDim2.fromOffset(0, 0);
        Frame3.Size = UDim2.new(1, 0, 0, headerH);
        u90.AnchorPoint = Vector2.new(1, 0);
        u90.Position = UDim2.new(1, 0, 0, 0);
        u90.Size = UDim2.fromOffset(44, 44);
        u88.AnchorPoint = Vector2.new(1, 0);
        u88.Position = UDim2.new(1, -50, 0, 0);
        u88.Size = UDim2.fromOffset(44, 44);
        Frame4.Position = UDim2.fromOffset(0, 0);
        Frame4.Size = UDim2.new(1, -104, 1, 0);
        local v797 = headerH + (u124.compactH and 4 or 8);
        Frame5.Position = UDim2.fromOffset(0, v797);
        Frame5.Size = UDim2.new(1, 0, 1, -v797);
    end;

    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 3098
        -- upvalues: u94 (ref), u128 (ref), u127 (ref)
        if u94 then
            u128();
            u127();
        end;
    end);
    DungeonUiScale.Attach(ScreenGui, function() -- Line: 3105
        -- upvalues: u94 (ref), u128 (ref), u127 (ref)
        if u94 then
            u128();
            u127();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p798, p799) -- Line: 3112
        -- upvalues: u94 (ref), u119 (ref), closeModal (copy), u98 (ref), u99 (copy), u117 (ref), GameAudio (ref), u127 (ref), close (copy)
        if p799 or not u94 then
            return;
        end;

        if p798.KeyCode == Enum.KeyCode.Escape then
            if u119 then
                closeModal();

                return;
            end;

            if u98 ~= "Hub" then
                u98 = table.remove(u99) or "Hub";
                u117 = nil;
                GameAudio.Play("TabSwitch");
                u127();

                return;
            end;

            close();
        end;
    end);
    Dungeon.OnClientEvent:Connect(function(p800, p801, p802) -- Line: 3125
        -- upvalues: open (copy), u116 (ref), u120 (ref), u106 (ref), u104 (ref), DungeonConfig (ref), u105 (ref), u94 (ref), u127 (ref), u117 (ref), u118 (ref), close (copy)
        if p800 == "open" then
            open(typeof(p801) ~= "string" and "Play" or p801);

            return;
        end;

        if p800 == "screen" and typeof(p801) == "table" then
            u116 = p801;
            u120 = false;

            if not u106 and typeof(p801.cw) == "table" then
                local v803 = tonumber(p801.cw.div) or 0;
                u104 = math.clamp(v803, 0, DungeonConfig.CW_MAX_DIV);
                local v804 = tonumber(p801.cw.step) or 1;
                u105 = math.max(1, v804);
                u106 = true;
            end;

            if u94 then
                u127();
            end;
        elseif p800 == "notice" and typeof(p801) == "string" then
            u117 = p801;
            u118 = p802 == true;

            if u94 then
                u127();
            end;
        elseif p800 == "state" and (typeof(p802) == "table" and (p802.phase and (p802.phase ~= "over" and u94))) then
            close();
        end;
    end);
    local v805 = {
        Open = open,
        Close = close,

        IsOpen = function() -- Line: 3150, Name: IsOpen
            -- upvalues: u94 (ref)
            return u94;
        end
    };
    u2[u85] = v805;

    return v805;
end;

return u1;