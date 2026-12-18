-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local script_Parent = script.Parent;
local AdventureTitle = require(script_Parent.AdventureTitle);
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PlayerPolicy = require(script_Parent.PlayerPolicy);
local RiftConfig = require(script_Parent.RiftConfig);
local RiftRankConfig = require(script_Parent.RiftRankConfig);
local RiftTitle = require(script_Parent.RiftTitle);
local StarlightChrome = require(script_Parent.StarlightChrome);
local TopianNames = require(script_Parent.TopianNames);
local u1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local _ = InventoryChrome.FONT_BODY;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 235);
local Color3_fromRGB_ret2 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret3 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret4 = Color3.fromRGB(16, 56, 74);
local Color3_fromRGB_ret5 = Color3.fromRGB(13, 30, 44);
local Color3_fromRGB_ret6 = Color3.fromRGB(9, 24, 38);
local Color3_fromRGB_ret7 = Color3.fromRGB(26, 61, 88);
local Color3_fromRGB_ret8 = Color3.fromRGB(8, 18, 26);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 216, 112);
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 216, 102);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret11 = Color3.fromRGB(19, 38, 12);
local Color3_fromRGB_ret12 = Color3.fromRGB(45, 98, 122);
local Color3_fromRGB_ret13 = Color3.fromRGB(35, 90, 122);
local Color3_fromRGB_ret14 = Color3.fromRGB(120, 203, 232);
local Color3_fromRGB_ret15 = Color3.fromRGB(10, 28, 38);
local Color3_fromRGB_ret16 = Color3.fromRGB(40, 88, 112);
local Color3_fromRGB_ret17 = Color3.fromRGB(212, 237, 247);
local Color3_fromRGB_ret18 = Color3.fromRGB(46, 75, 89);
local Color3_fromRGB_ret19 = Color3.fromRGB(200, 221, 230);
local Color3_fromRGB_ret20 = Color3.fromRGB(20, 70, 52);
local Color3_fromRGB_ret21 = Color3.fromRGB(148, 245, 189);
local Color3_fromRGB_ret22 = Color3.fromRGB(60, 43, 104);
local Color3_fromRGB_ret23 = Color3.fromRGB(62, 45, 18);
local Color3_fromRGB_ret24 = Color3.fromRGB(72, 54, 18);
local Color3_fromRGB_ret25 = Color3.fromRGB(110, 35, 46);
local Color3_fromRGB_ret26 = Color3.fromRGB(20, 70, 52);
local Color3_fromRGB_ret27 = Color3.fromRGB(255, 180, 168);
local Color3_fromRGB_ret28 = Color3.fromRGB(26, 78, 102);
local Color3_fromRGB_ret29 = Color3.fromRGB(62, 51, 22);
local Color3_fromRGB_ret30 = Color3.fromRGB(32, 58, 79);
local Color3_fromRGB_ret31 = Color3.fromRGB(61, 40, 29);
local Color3_fromRGB_ret32 = Color3.fromRGB(220, 238, 251);
local Color3_fromRGB_ret33 = Color3.fromRGB(255, 184, 133);
local Color3_fromRGB_ret34 = Color3.fromRGB(168, 208, 224);
local u2 = {
    Color3.fromRGB(184, 220, 239),
    Color3.fromRGB(111, 234, 210),
    Color3.fromRGB(124, 206, 255),
    Color3.fromRGB(255, 154, 139),
    Color3.fromRGB(196, 158, 255),
    Color3_fromRGB_ret9
};
local u3 = {
    Color3.fromRGB(204, 234, 250),
    Color3.fromRGB(132, 246, 224),
    Color3.fromRGB(148, 218, 255),
    Color3.fromRGB(255, 176, 163),
    Color3.fromRGB(214, 184, 255),
    Color3_fromRGB_ret9
};
local u4 = { Color3.fromRGB(128, 245, 223), Color3.fromRGB(210, 180, 255), Color3_fromRGB_ret9 };
local u5 = AssetImages.Get(RiftRankConfig.RANK_BADGES_SHEET);
local u6 = AssetImages.Get(RiftRankConfig.UI_ICONS_SHEET);

function u1.TierColor(p7: number, p8: boolean?) -- Line: 125
    -- upvalues: u3 (copy), Color3_new_ret (copy), u2 (copy)
    local math_floor_ret = math.floor(p7);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 6);

    if p8 then
        return u3[math_clamp_ret] or Color3_new_ret;
    end;

    return u2[math_clamp_ret] or Color3_new_ret;
end;

function u1.Commas(p9: number) -- Line: 133
    local string_format = string.format;
    local math_floor_ret = math.floor(p9);

    return string_format("%d", (math.max(0, math_floor_ret))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

function u1.BadgeIcon(p10: userdata, p11: number, p12: number, p13: number?) -- Line: 138
    -- upvalues: u5 (copy), RiftRankConfig (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "RankBadge";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u5;
    local v14, v15 = RiftRankConfig.BadgeRect(p11);
    ImageLabel.ImageRectOffset = v14;
    ImageLabel.ImageRectSize = v15;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p12, p12);
    ImageLabel.ZIndex = p13 or 7;
    ImageLabel.Parent = p10;

    return ImageLabel;
end;

function u1.UiIcon(p16: userdata, p17: string, p18: number, p19: number?) -- Line: 154
    -- upvalues: u6 (copy), RiftRankConfig (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "RiftIcon_" .. p17;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u6;
    local v20, v21 = RiftRankConfig.IconRect(p17);
    ImageLabel.ImageRectOffset = v20;
    ImageLabel.ImageRectSize = v21;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p18, p18);
    ImageLabel.ZIndex = p19 or 7;
    ImageLabel.Parent = p16;

    return ImageLabel;
end;

local function solid(p22: userdata, p23: string, p24, p25: number?) -- Line: 170
    local Frame = Instance.new("Frame");
    Frame.Name = p23;
    Frame.BackgroundColor3 = p24;
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p25 or 6;
    Frame.Parent = p22;

    return Frame;
end;

local function label(p26: userdata, p27: string, p28: string, p29: number, p30, p31: boolean?, p32: boolean?, p33: number?) -- Line: 181
    -- upvalues: FONT (copy), FONT_SEMI (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p27;
    TextLabel.BackgroundTransparency = 1;
    local v34;

    if p31 then
        v34 = FONT;
    else
        v34 = FONT_SEMI;
    end;

    TextLabel.FontFace = v34;
    TextLabel.Text = p28;
    TextLabel.TextSize = p29;
    TextLabel.TextColor3 = p30;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.ZIndex = p33 or 7;
    TextLabel.Parent = p26;

    if p32 == true then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function attachFocusFrame(p35: userdata, p36: number) -- Line: 200
    -- upvalues: Color3_fromRGB_ret10 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "FocusRing";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Visible = false;
    Frame.ZIndex = p36;
    Frame.Parent = p35;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Top";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret10;
    Frame2.BackgroundTransparency = 0;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = p36 or 6;
    Frame2.Parent = Frame;
    Frame2.Size = UDim2.new(1, 0, 0, 3);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Bot";
    Frame3.BackgroundColor3 = Color3_fromRGB_ret10;
    Frame3.BackgroundTransparency = 0;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = p36 or 6;
    Frame3.Parent = Frame;
    Frame3.AnchorPoint = Vector2.new(0, 1);
    Frame3.Position = UDim2.fromScale(0, 1);
    Frame3.Size = UDim2.new(1, 0, 0, 3);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Lft";
    Frame4.BackgroundColor3 = Color3_fromRGB_ret10;
    Frame4.BackgroundTransparency = 0;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = p36 or 6;
    Frame4.Parent = Frame;
    Frame4.Size = UDim2.new(0, 3, 1, 0);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Rgt";
    Frame5.BackgroundColor3 = Color3_fromRGB_ret10;
    Frame5.BackgroundTransparency = 0;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = p36 or 6;
    Frame5.Parent = Frame;
    Frame5.AnchorPoint = Vector2.new(1, 0);
    Frame5.Position = UDim2.fromScale(1, 0);
    Frame5.Size = UDim2.new(0, 3, 1, 0);
    p35.SelectionGained:Connect(function() -- Line: 222
        -- upvalues: Frame (copy)
        Frame.Visible = true;
    end);
    p35.SelectionLost:Connect(function() -- Line: 223
        -- upvalues: Frame (copy)
        Frame.Visible = false;
    end);
end;

local function box(p37: userdata, p38: string, p39, p40: boolean?, p41: number?) -- Line: 226
    -- upvalues: StarlightChrome (copy), GameConsole (copy)
    local v42;

    if p40 then
        v42 = StarlightChrome.Box("ImageLabel", p37, p38, "starlight", p39, 0);
    else
        v42 = GameConsole.Box("ImageLabel", p37, p38, p39, 0);
    end;

    local v43 = p41 or 5;
    v42.ZIndex = v43;
    local ChatFill = v42:FindFirstChild("ChatFill");

    if ChatFill and ChatFill:IsA("GuiObject") then
        ChatFill.ZIndex = v43;
    end;

    return v42;
end;

local function pixelBtn(p44: userdata, p45: string, p46: string, p47, p48: number, p49, p50: boolean?) -- Line: 237
    -- upvalues: GameConsole (copy), FONT (copy), ACCENT (copy), Color3_fromRGB_ret14 (copy), attachFocusFrame (copy)
    local v51, v52 = GameConsole.PixelButton(p44, p45, p47);
    v51.Selectable = true;
    v51.ZIndex = 7;
    v52.ZIndex = 8;
    v52.FontFace = FONT;
    v52.Text = p46;
    v52.TextSize = p48;

    if p47 == ACCENT and true or p47 == Color3_fromRGB_ret14 or p50 then
        local CaptionShadow = v51:FindFirstChild("CaptionShadow");

        if CaptionShadow and CaptionShadow:IsA("TextLabel") then
            CaptionShadow.Visible = false;
        end;
    end;

    attachFocusFrame(v51, 12);

    return v51, v52;
end;

local function prizeItemId(p53: string) -- Line: 254
    -- upvalues: PetBattleConfig (copy)
    local MATERIALS = PetBattleConfig.MATERIALS;

    if p53 == "treats" then
        return MATERIALS.GUIDE;
    end;

    if p53 == "dust" then
        return MATERIALS.CRYSTAL;
    end;

    if p53 == "cores" then
        return MATERIALS.CORE;
    end;

    if p53 == "crests" then
        return MATERIALS.CREST;
    end;

    return nil;
end;

local function itemDisplayName(p54: number, p55: string?) -- Line: 264
    -- upvalues: ItemAtlas (copy)
    local v56 = ItemAtlas[p54];

    if v56 and v56.name then
        return v56.name;
    end;

    return p55 or "Item " .. tostring(p54);
end;

local function renderProgressBar(p57: userdata, p58: number, p59: number, p60: number, p61: number, p62: number, p63, p64: number) -- Line: 270
    -- upvalues: Color3_fromRGB_ret8 (copy), Color3_new_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "ProgressTrack";
    Frame.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p64 or 6;
    Frame.Parent = p57;
    Frame.Position = UDim2.fromOffset(p58, p59);
    Frame.Size = UDim2.fromOffset(p60, p61);
    local math_clamp_ret = math.clamp(p62, 0, 1);

    if math_clamp_ret > 0 then
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Fill";
        Frame2.BackgroundColor3 = p63;
        Frame2.BackgroundTransparency = 0;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = p64 + 1 or 6;
        Frame2.Parent = Frame;
        Frame2.Size = UDim2.new(math_clamp_ret, 0, 1, 0);
        local math_max_ret = math.max(p61 + 2, 10);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "StarNode";
        Frame3.BackgroundColor3 = Color3_new_ret;
        Frame3.BackgroundTransparency = 0;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = p64 + 2 or 6;
        Frame3.Parent = Frame;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.new(math_clamp_ret, math.round((0.5 - math_clamp_ret) * (math_max_ret + 2)), 0.5, 0);
        Frame3.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
        Frame3.Rotation = 45;
    end;
end;

local function collectMilestoneRewards(p65: table, p66: boolean) -- Line: 295
    -- upvalues: u1 (copy), PetBattleConfig (copy), RiftConfig (copy), ItemAtlas (copy)
    local v67 = {};
    local v68 = tonumber(p65.lunarium) or 0;

    if v68 > 0 then
        local v69 = {
            id = 9508,
            bound = false,
            count = v68,
            label = string.format("%s Lunarium", u1.Commas(v68))
        };
        table.insert(v67, v69);
    end;

    for _, v in ipairs(p65.prizes or {}) do
        local kind = v.kind;
        local MATERIALS = PetBattleConfig.MATERIALS;
        local v70;

        if kind == "treats" then
            v70 = MATERIALS.GUIDE;
        elseif kind == "dust" then
            v70 = MATERIALS.CRYSTAL;
        elseif kind == "cores" then
            v70 = MATERIALS.CORE;
        elseif kind == "crests" then
            v70 = MATERIALS.CREST;
        else
            v70 = nil;
        end;

        local v71 = tonumber(v.amount) or 0;

        if v70 and v71 > 0 then
            local v72 = RiftConfig.PRIZE_NAMES[v.kind];

            if not v72 then
                local v73 = ItemAtlas[v70];

                if v73 and v73.name then
                    v72 = v73.name;
                else
                    v72 = "Item " .. tostring(v70);
                end;
            end;

            local v74 = {
                bound = false,
                id = v70,
                count = v71,
                label = string.format("%dx %s", v71, v72)
            };
            table.insert(v67, v74);
        end;
    end;

    for _, v in ipairs(p65.items or {}) do
        local v75 = tonumber(v.id) or 0;
        local v76 = tonumber(v.count) or 0;

        if v75 > 0 and (v76 > 0 and (not p66 or v75 ~= 9512)) then
            local v77 = v.bound == true and true or v75 == 9512;
            local name = v.name;
            local v78 = ItemAtlas[v75];
            local v79;

            if v78 and v78.name then
                v79 = v78.name;
            else
                v79 = name or "Item " .. tostring(v75);
            end;

            local v80 = {
                id = v75,
                count = v76,
                bound = v77,
                label = string.format("%dx %s%s", v76, v79, v77 and " (Account-Bound)" or "")
            };
            table.insert(v67, v80);
        end;
    end;

    return v67;
end;

local function renderRewardTile(p81: userdata, p82: table, p83: number, p84: number, p85: number, p86: number, u87: function) -- Line: 339
    -- upvalues: Color3_fromRGB_ret6 (copy), attachFocusFrame (copy), ItemAtlas (copy), ItemIcon (copy), Color3_fromRGB_ret24 (copy), Color3_fromRGB_ret9 (copy), FONT (copy), InventoryChrome (copy), Color3_new_ret (copy), GameAudio (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Reward_" .. tostring(p82.id);
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret6;
    TextButton.BorderSizePixel = 0;
    TextButton.Position = UDim2.fromOffset(p83, p84);
    TextButton.Size = UDim2.fromOffset(p85, p86);
    TextButton.Selectable = true;
    TextButton.ZIndex = 7;
    TextButton.Parent = p81;
    attachFocusFrame(TextButton, 12);
    local math_min_ret = math.min(p85 - 14, 30);
    local Frame = Instance.new("Frame");
    Frame.Name = "Art";
    Frame.BackgroundTransparency = 1;
    Frame.Position = UDim2.fromOffset(math.floor((p85 - math_min_ret) / 2), 6);
    Frame.Size = UDim2.fromOffset(math_min_ret, math_min_ret);
    Frame.ZIndex = 8;
    Frame.Parent = TextButton;
    local v88 = ItemAtlas[p82.id];

    if v88 then
        ItemIcon.Draw(Frame, v88, UDim2.fromScale(1, 1));

        for _, descendant in ipairs(Frame:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = 8;
            end;
        end;
    end;

    if p82.bound then
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "BoundTag";
        Frame2.BackgroundColor3 = Color3_fromRGB_ret24;
        Frame2.BackgroundTransparency = 0;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 9;
        Frame2.Parent = TextButton;
        Frame2.Position = UDim2.fromOffset(2, 2);
        Frame2.Size = UDim2.fromOffset(p85 - 4, 12);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Txt";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = "BOUND";
        TextLabel.TextSize = 8;
        TextLabel.TextColor3 = Color3_fromRGB_ret9;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel.TextWrapped = true;
        TextLabel.ZIndex = 10;
        TextLabel.Parent = Frame2;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextWrapped = false;
        TextLabel.Size = UDim2.fromScale(1, 1);
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Count";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.COUNT_FONT;
    TextLabel.Text = tostring(p82.count);
    TextLabel.TextSize = 11;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel.Position = UDim2.fromOffset(2, p86 - 16);
    TextLabel.Size = UDim2.fromOffset(p85 - 6, 14);
    TextLabel.ZIndex = 9;
    TextLabel.Parent = TextButton;
    InventoryChrome.CountShadow(TextLabel);
    TextButton.Activated:Connect(function() -- Line: 404
        -- upvalues: GameAudio (ref), u87 (copy)
        GameAudio.Play("BattleSelect");
        u87();
    end);
    TextButton.MouseEnter:Connect(u87);
end;

local function formatSeasonSpan(p89: number) -- Line: 411
    if p89 <= 0 then
        return "";
    end;

    local v90 = p89 - os.time();
    local math_floor_ret = math.floor(v90);

    if math_floor_ret <= 0 then
        return "Rolling over...";
    end;

    local v91 = math_floor_ret // 86400;
    local v92 = math_floor_ret % 86400 // 3600;

    if v91 > 0 then
        return string.format("%dd %dh", v91, v92);
    end;

    return string.format("%dh %dm", v92, math_floor_ret % 3600 // 60);
end;

local function resolveSeason(p93: table?) -- Line: 428
    -- upvalues: RiftRankConfig (copy)
    local v94 = RiftRankConfig.SeasonAt(os.time());
    local v95;

    if p93 and typeof(p93.seasonInfo) == "table" then
        v95 = p93.seasonInfo;
    else
        v95 = nil;
    end;

    local v96;

    if v95 and (typeof(v95.label) == "string" and v95.label ~= "") then
        v96 = v95.label;
    else
        v96 = v94.label;
    end;

    if v95 and (typeof(v95.endsAt) == "number" and v95.endsAt > 0) then
        return v96, v95.endsAt;
    end;

    return v96, v94.endsAt;
end;

local function renderStanding(u97: table, p98: table, p99: number, p100: number) -- Line: 439
    -- upvalues: RiftRankConfig (copy), u1 (copy), resolveSeason (copy), formatSeasonSpan (copy), box (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret6 (copy), label (copy), Color3_fromRGB_ret (copy), FONT_SEMI (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret23 (copy), FONT (copy), renderProgressBar (copy), Color3_new_ret (copy), PlayerPolicy (copy), collectMilestoneRewards (copy), Color3_fromRGB_ret7 (copy), pixelBtn (copy), ACCENT (copy), Color3_fromRGB_ret18 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret19 (copy), GameAudio (copy), GameConsole (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret21 (copy), renderRewardTile (copy), u4 (copy), Color3_fromRGB_ret22 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret16 (copy)
    local parent = u97.parent;
    local v101 = p100 < 460;
    local v102 = not v101 and (u97.sizes.roomH or 500) < 340;
    local v103 = tonumber(p98.rp) or 0;
    local v104;

    if typeof(p98.pos) == "number" and p98.pos > 0 then
        v104 = math.floor(p98.pos);
    else
        v104 = nil;
    end;

    local v105;

    if typeof(p98.rank) == "table" and typeof(p98.rank.def) == "table" then
        v105 = p98.rank;
    else
        v105 = RiftRankConfig.RankOf(v103, v104);
    end;

    local def = v105.def;
    local v106 = u1.TierColor(def.tier);
    local v107 = v105.isCelestial or (def.tier >= 6 and true or RiftRankConfig.CELESTIAL_RANK.minRp <= v103);
    local v108 = tonumber(p98.best) or 0;
    local v109 = tonumber(p98.wins) or 0;
    local v110, v111 = resolveSeason(p98);
    local v112 = formatSeasonSpan(v111);
    local v113;

    if v112 == "" then
        v113 = string.format("Earn %s Season RP from every Rift clear. Higher Rift Worlds and Difficulties multiply RP.", v110);
    else
        v113 = string.format("%s Season · Resets 1st UTC (%s). Higher Worlds and Difficulties multiply RP.", v110, v112);
    end;

    local v114 = v101 and 166 or (v102 and 106 or 128);
    local v115;

    if v107 then
        v115 = Color3_fromRGB_ret5;
    else
        v115 = Color3_fromRGB_ret3;
    end;

    local v116 = box(parent, "HeroStanding", v115, v107, 5);
    v116.Position = UDim2.fromOffset(12, p99);
    v116.Size = UDim2.fromOffset(p100, v114);
    local v117 = v101 and 46 or (v102 and 44 or 56);
    local Frame = Instance.new("Frame");
    Frame.Name = "CrestWell";
    Frame.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 6;
    Frame.Parent = v116;
    Frame.Position = UDim2.fromOffset(14, 12);
    Frame.Size = UDim2.fromOffset(v117, v117);
    u1.BadgeIcon(Frame, def.emblem, v117 - 6, 7).Position = UDim2.fromOffset(3, 3);
    local v118 = v117 + 14 + 12;
    local v119;

    if v101 then
        v119 = 0;
    else
        local math_floor_ret = math.floor(p100 * 0.34);
        v119 = math.min(200, math_floor_ret);
    end;

    local math_max_ret = math.max(120, p100 - v118 - v119 - 14 - (v119 > 0 and 10 or 0));
    local v120 = label(v116, "RankName", def.name, v101 and 18 or 21, v106, true, true, 7);
    v120.TextWrapped = false;
    v120.TextTruncate = Enum.TextTruncate.AtEnd;
    v120.Position = UDim2.fromOffset(v118, 12);
    v120.Size = UDim2.fromOffset(math_max_ret, 24);
    local string_format_ret = string.format("%s  ·  Best %s pts  ·  %d %s", not v104 and "Unranked" or "#" .. tostring(v104) .. " Global", u1.Commas(v108), v109, v109 == 1 and "Win" or "Wins");
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "RankMeta";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI;
    TextLabel.Text = string_format_ret;
    TextLabel.TextSize = v101 and 11 or 12;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = v116;
    TextLabel.TextWrapped = false;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.Position = UDim2.fromOffset(v118, 37);

    if v101 then
        math_max_ret = p100 - v118 - 14;
    end;

    TextLabel.Size = UDim2.fromOffset(math_max_ret, 18);

    if v101 then
        local v121 = v117 + 12 + 8;
        local v122 = label(v116, "TotalRP", u1.Commas(v103) .. " RP", 16, Color3_fromRGB_ret9, true, true, 7);
        v122.TextWrapped = false;
        v122.Position = UDim2.fromOffset(14, v121);
        v122.Size = UDim2.fromOffset(124, 22);

        if v105.isCelestial then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "ApexPill";
            Frame2.BackgroundColor3 = Color3_fromRGB_ret23;
            Frame2.BackgroundTransparency = 0;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 6;
            Frame2.Parent = v116;
            Frame2.Position = UDim2.fromOffset(142, v121 + 1);
            Frame2.Size = UDim2.fromOffset(p100 - 28 - 128, 22);
            local v123 = "Celestial Apex · #" .. tostring(v104 or 1);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Txt";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT;
            TextLabel2.Text = v123;
            TextLabel2.TextSize = 11;
            TextLabel2.TextColor3 = Color3_fromRGB_ret9;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.TextWrapped = true;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = Frame2;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextWrapped = false;
            TextLabel2.Size = UDim2.fromScale(1, 1);
        elseif v105.needCelestialTop then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "CelestialPill";
            Frame2.BackgroundColor3 = Color3_fromRGB_ret23;
            Frame2.BackgroundTransparency = 0;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 6;
            Frame2.Parent = v116;
            Frame2.Position = UDim2.fromOffset(142, v121 + 1);
            Frame2.Size = UDim2.fromOffset(p100 - 28 - 128, 22);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Txt";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT;
            TextLabel2.Text = "Top 100 · Celestial";
            TextLabel2.TextSize = 11;
            TextLabel2.TextColor3 = Color3_fromRGB_ret9;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.TextWrapped = true;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = Frame2;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextWrapped = false;
            TextLabel2.Size = UDim2.fromScale(1, 1);
        elseif v105.next then
            local string_format_ret2 = string.format("%s RP to %s", u1.Commas(v105.toNext), v105.next.name);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "NextRank";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = string_format_ret2;
            TextLabel2.TextSize = 11;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.TextWrapped = true;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = v116;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel2.TextWrapped = false;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.Position = UDim2.fromOffset(140, v121 + 4);
            TextLabel2.Size = UDim2.fromOffset(p100 - 28 - 126, 18);
        end;

        renderProgressBar(v116, 14, v121 + 28, p100 - 28, 10, v105.progress, v106, 7);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "EarnTip";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI;
        TextLabel2.Text = v113;
        TextLabel2.TextSize = 11;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel2.TextWrapped = true;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = v116;
        TextLabel2.Position = UDim2.fromOffset(14, v121 + 46);
        TextLabel2.Size = UDim2.fromOffset(p100 - 28, 32);
    else
        local v124 = label(v116, "TotalRP", u1.Commas(v103) .. " RP", 19, Color3_fromRGB_ret9, true, true, 7);
        v124.TextXAlignment = Enum.TextXAlignment.Right;
        v124.TextWrapped = false;
        v124.Position = UDim2.fromOffset(p100 - 14 - v119, 12);
        v124.Size = UDim2.fromOffset(v119, 24);

        if v105.isCelestial then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "ApexPill";
            Frame2.BackgroundColor3 = Color3_fromRGB_ret23;
            Frame2.BackgroundTransparency = 0;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 6;
            Frame2.Parent = v116;
            Frame2.Position = UDim2.fromOffset(p100 - 14 - v119, 40);
            Frame2.Size = UDim2.fromOffset(v119, 22);
            local v125 = "Celestial Apex · #" .. tostring(v104 or 1);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Txt";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT;
            TextLabel2.Text = v125;
            TextLabel2.TextSize = 11;
            TextLabel2.TextColor3 = Color3_fromRGB_ret9;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.TextWrapped = true;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = Frame2;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextWrapped = false;
            TextLabel2.Size = UDim2.fromScale(1, 1);
        elseif v105.needCelestialTop then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "CelestialPill";
            Frame2.BackgroundColor3 = Color3_fromRGB_ret23;
            Frame2.BackgroundTransparency = 0;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 6;
            Frame2.Parent = v116;
            Frame2.Position = UDim2.fromOffset(p100 - 14 - v119, 40);
            Frame2.Size = UDim2.fromOffset(v119, 22);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Txt";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT;
            TextLabel2.Text = "Top 100 for Celestial rank";
            TextLabel2.TextSize = 11;
            TextLabel2.TextColor3 = Color3_fromRGB_ret9;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.TextWrapped = true;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = Frame2;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextWrapped = false;
            TextLabel2.Size = UDim2.fromScale(1, 1);
        elseif v105.next then
            local string_format_ret2 = string.format("%s RP to %s", u1.Commas(v105.toNext), v105.next.name);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "NextRank";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = string_format_ret2;
            TextLabel2.TextSize = 12;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.TextWrapped = true;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = v116;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel2.TextWrapped = false;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.Position = UDim2.fromOffset(p100 - 14 - v119, 40);
            TextLabel2.Size = UDim2.fromOffset(v119, 18);
        end;

        local v126 = (v102 and 50 or 64) + 12;
        renderProgressBar(v116, 14, v126, p100 - 28, 10, v105.progress, v106, 7);

        if not v102 then
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "EarnTip";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = v113;
            TextLabel2.TextSize = 12;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.TextWrapped = true;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = v116;
            TextLabel2.TextWrapped = false;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.Position = UDim2.fromOffset(14, v126 + 18);
            TextLabel2.Size = UDim2.fromOffset(p100 - 28, 18);
        end;
    end;

    local v127 = p99 + (v114 + 12);
    local v128 = label(parent, "MsHeading", v110 .. " Rank Milestones", v101 and 14 or 16, Color3_new_ret, true, true, 7);
    v128.TextWrapped = false;
    v128.Position = UDim2.fromOffset(12, v127);
    v128.Size = UDim2.fromOffset(p100, 22);
    local v129 = v127 + 26;
    local v130 = PlayerPolicy.IsPaidRandomRestricted(u97.player);
    local v131;

    if typeof(p98.milestones) == "table" and #p98.milestones > 0 then
        v131 = p98.milestones;
    else
        v131 = RiftRankConfig.MILESTONES;
    end;

    local v132 = tonumber(p98.wornTitle) or 0;
    local v133 = {};

    for _, v in ipairs(p98.titles or {}) do
        if v.unlocked == true and typeof(v.tier) == "number" then
            v133[v.tier] = true;
        end;
    end;

    local v134 = v101 and 46 or 52;
    local math_floor_ret = math.floor((p100 - 24 + 6) / (v134 + 6));
    local math_max_ret2 = math.max(1, math_floor_ret);
    local v135 = v101 and 50 or 56;

    for _, v in ipairs(v131) do
        local u136 = tonumber(v.id) or 1;
        local v137 = tonumber(v.rp) or 0;
        local v138 = tostring(v.rankName or "Rank");
        local v139 = RiftRankConfig.RankOf(v137);
        local v140 = u1.TierColor(v139.def.tier);
        local v141;

        if v.reached == nil then
            v141 = v137 <= v103;
        else
            v141 = v.reached == true;
        end;

        local v142 = v.claimed == true;

        if v.claimable == nil then
            if v141 then
                v141 = not v142;
            end;
        else
            v141 = v.claimable == true;
        end;

        local v143 = collectMilestoneRewards(v, v130);
        local u144;

        if v.titleTier then
            u144 = RiftRankConfig.RankTitle(v.titleTier);
        else
            u144 = nil;
        end;

        local math_ceil_ret = math.ceil(#v143 / math_max_ret2);
        local math_max_ret3 = math.max(1, math_ceil_ret);
        local v145 = math_max_ret3 * v135 + (math_max_ret3 - 1) * 6;
        local v146 = u144 and 52 or 0;
        local v147 = v145 + 66 + 6 + 18 + (not u144 and 0 or v146 + 6) + 12;
        local v148 = "Milestone_" .. tostring(u136);
        local v149;

        if v141 then
            v149 = Color3_fromRGB_ret7;
        else
            v149 = Color3_fromRGB_ret3;
        end;

        local v150 = box(parent, v148, v149, false, 5);
        v150.Position = UDim2.fromOffset(12, v129);
        v150.Size = UDim2.fromOffset(p100, v147);

        if v141 then
            v150.ImageColor3 = Color3_fromRGB_ret9;
        end;

        local v151 = v101 and 104 or 124;
        u1.BadgeIcon(v150, v139.def.emblem, 34, 7).Position = UDim2.fromOffset(12, 17);
        local v152 = label(v150, "Title", string.format("%s · %s RP", v138, u1.Commas(v137)), v101 and 13 or 15, v140, true, true, 7);
        v152.TextWrapped = false;
        v152.TextTruncate = Enum.TextTruncate.AtEnd;
        v152.Position = UDim2.fromOffset(54, 16);
        v152.Size = UDim2.fromOffset(p100 - 24 - 42 - v151 - 8, 20);
        local v153 = v142 and "Claimed this season" or (v141 and "Milestone ready to claim" or string.format("%s RP remaining", u1.Commas((math.max(0, v137 - v103)))));
        local v154;

        if v141 then
            v154 = Color3_fromRGB_ret9;
        else
            v154 = Color3_fromRGB_ret;
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Sub";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI;
        TextLabel2.Text = v153;
        TextLabel2.TextSize = 11;
        TextLabel2.TextColor3 = v154;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel2.TextWrapped = true;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = v150;
        TextLabel2.TextWrapped = false;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.Position = UDim2.fromOffset(54, 38);
        TextLabel2.Size = UDim2.fromOffset(p100 - 24 - 42 - v151 - 8, 16);
        local v155 = p100 - 12 - v151;

        if v141 then
            local v156 = not u97.pending;
            local v157;

            if v156 then
                v157 = ACCENT;
            else
                v157 = Color3_fromRGB_ret18;
            end;

            local v158;

            if v156 then
                v158 = Color3_fromRGB_ret11;
            else
                v158 = Color3_fromRGB_ret19;
            end;

            local u159 = pixelBtn(v150, "ClaimBtn", v156 and "Claim" or "Claiming...", v157, v101 and 13 or 14, v158);
            u159.Position = UDim2.fromOffset(v155, 12);
            u159.Size = UDim2.fromOffset(v151, 44);
            u159.Activated:Connect(function() -- Line: 659
                -- upvalues: u97 (copy), GameAudio (ref), GameConsole (ref), u159 (copy), u136 (copy)
                if u97.pending then
                    return;
                end;

                GameAudio.Play("BattleSkillConfirm");
                GameConsole.Pop(u159, 1.08);
                u97.onClaimMilestone(u136);
            end);
        elseif v142 then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "ClaimedBadge";
            Frame2.BackgroundColor3 = Color3_fromRGB_ret20;
            Frame2.BackgroundTransparency = 0;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 6;
            Frame2.Parent = v150;
            Frame2.Position = UDim2.fromOffset(v155, 18);
            Frame2.Size = UDim2.fromOffset(v151, 32);
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Txt";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT;
            TextLabel3.Text = "Claimed";
            TextLabel3.TextSize = 12;
            TextLabel3.TextColor3 = Color3_fromRGB_ret21;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel3.TextWrapped = true;
            TextLabel3.ZIndex = 7;
            TextLabel3.Parent = Frame2;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.TextWrapped = false;
            TextLabel3.Size = UDim2.fromScale(1, 1);
        else
            local string_format_ret2 = string.format("%s / %s", u1.Commas((math.min(v103, v137))), u1.Commas(v137));
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Prog";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT;
            TextLabel3.Text = string_format_ret2;
            TextLabel3.TextSize = 11;
            TextLabel3.TextColor3 = Color3_fromRGB_ret;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel3.TextWrapped = true;
            TextLabel3.ZIndex = 7;
            TextLabel3.Parent = v150;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel3.TextWrapped = false;
            TextLabel3.Position = UDim2.fromOffset(v155, 16);
            TextLabel3.Size = UDim2.fromOffset(v151, 16);
            renderProgressBar(v150, v155, 36, v151, 8, v137 <= 0 and 0 or v103 / v137, v140, 7);
        end;

        local v160 = #v143 <= 0 and "Season milestone reward" or v143[1].label;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Inspect";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_SEMI;
        TextLabel3.Text = v160;
        TextLabel3.TextSize = 11;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel3.TextWrapped = true;
        TextLabel3.ZIndex = 7;
        TextLabel3.Parent = v150;
        TextLabel3.TextWrapped = false;
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.Position = UDim2.fromOffset(12, v145 + 66 + 6);
        TextLabel3.Size = UDim2.fromOffset(p100 - 24, 18);

        for i, v2 in ipairs(v143) do
            renderRewardTile(v150, v2, (i - 1) % math_max_ret2 * (v134 + 6) + 12, (i - 1) // math_max_ret2 * (v135 + 6) + 66, v134, v135, function() -- Line: 697
                -- upvalues: TextLabel3 (copy), v2 (copy)
                TextLabel3.Text = v2.label;
            end);
        end;

        if u144 then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "TitleStrip";
            Frame2.BackgroundColor3 = Color3_fromRGB_ret6;
            Frame2.BackgroundTransparency = 0;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 6;
            Frame2.Parent = v150;
            Frame2.Position = UDim2.fromOffset(12, v145 + 66 + 6 + 18 + 6);
            Frame2.Size = UDim2.fromOffset(p100 - 24, v146);
            local v161 = u4[u144.tier] or Color3_fromRGB_ret9;
            local v162 = v101 and 96 or 118;
            local v163 = "Unlocks Title: " .. u144.name;
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Txt";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT;
            TextLabel4.Text = v163;
            TextLabel4.TextSize = v101 and 12 or 13;
            TextLabel4.TextColor3 = v161;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel4.TextWrapped = true;
            TextLabel4.ZIndex = 7;
            TextLabel4.Parent = Frame2;
            TextLabel4.TextWrapped = false;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.Position = UDim2.fromOffset(10, 0);
            TextLabel4.Size = UDim2.fromOffset(p100 - 24 - v162 - 22, v146);
            local u164 = v133[u144.tier] == true;
            local u165 = v132 == u144.tier;
            local v166;

            if u165 then
                v166 = Color3_fromRGB_ret22;
            elseif u164 then
                v166 = Color3_fromRGB_ret12;
            else
                v166 = Color3_fromRGB_ret16;
            end;

            local v167;

            if u165 then
                v167 = Color3_fromRGB_ret9;
            else
                v167 = Color3_new_ret;
            end;

            local u168 = pixelBtn(Frame2, "TitleAction", u165 and "Wearing" or (u164 and "Equip" or "Preview"), v166, 12, v167);
            u168.Position = UDim2.fromOffset(p100 - 24 - v162 - 4, 4);
            u168.Size = UDim2.fromOffset(v162, 44);
            u168.Activated:Connect(function() -- Line: 726
                -- upvalues: GameAudio (ref), u164 (copy), u97 (copy), GameConsole (ref), u168 (copy), u165 (copy), u144 (copy)
                GameAudio.Play("BattleSelect");

                if u164 then
                    if not u97.pending then
                        GameConsole.Pop(u168, 1.08);
                        local v169;

                        if u165 then
                            v169 = nil;
                        else
                            v169 = u144.tier;
                        end;

                        u97.onSetTitle(v169);
                    end;
                else
                    u97.onSubTab("titles");
                end;
            end);
        end;

        v129 = v129 + (v147 + 8);
    end;

    return v129;
end;

local function renderBoard(u170: table, p171: table, p172: number, p173: number) -- Line: 748
    -- upvalues: resolveSeason (copy), formatSeasonSpan (copy), pixelBtn (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret17 (copy), GameAudio (copy), Color3_fromRGB_ret23 (copy), Color3_fromRGB_ret9 (copy), FONT (copy), box (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), FONT_SEMI (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret28 (copy), Color3_fromRGB_ret29 (copy), Color3_fromRGB_ret30 (copy), Color3_fromRGB_ret31 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret32 (copy), Color3_fromRGB_ret33 (copy), u1 (copy), Color3_new_ret (copy), Color3_fromRGB_ret34 (copy), RiftRankConfig (copy), Color3_fromRGB_ret5 (copy)
    local parent = u170.parent;
    local v174 = p173 < 460;
    local v175 = not v174 and (u170.sizes.roomH or 500) < 340;
    local v176, v177 = resolveSeason(p171);
    local v178 = formatSeasonSpan(v177);
    local boardMode = u170.boardMode;
    local v179 = not v174 and 156 or math.floor((p173 - 6) * 0.56);
    local v180 = not v174 and 120 or p173 - 6 - v179;
    local v181;

    if boardMode == "global" then
        v181 = Color3_fromRGB_ret14;
    else
        v181 = Color3_fromRGB_ret16;
    end;

    local v182;

    if boardMode == "global" then
        v182 = Color3_fromRGB_ret15;
    else
        v182 = Color3_fromRGB_ret17;
    end;

    local v183 = pixelBtn(parent, "ModeGlobal", "Global Top 100", v181, v174 and 12 or 13, v182);
    v183.Position = UDim2.fromOffset(12, p172);
    v183.Size = UDim2.fromOffset(v179, 44);
    v183.Activated:Connect(function() -- Line: 764
        -- upvalues: boardMode (copy), GameAudio (ref), u170 (copy)
        if boardMode ~= "global" then
            GameAudio.Play("BattleSelect");
            u170.onBoardMode("global");
        end;
    end);
    local v184;

    if boardMode == "friends" then
        v184 = Color3_fromRGB_ret14;
    else
        v184 = Color3_fromRGB_ret16;
    end;

    local v185;

    if boardMode == "friends" then
        v185 = Color3_fromRGB_ret15;
    else
        v185 = Color3_fromRGB_ret17;
    end;

    local v186 = pixelBtn(parent, "ModeFriends", "Friends", v184, v174 and 12 or 13, v185);
    v186.Position = UDim2.fromOffset(v179 + 12 + 6, p172);
    v186.Size = UDim2.fromOffset(v180, 44);
    v186.Activated:Connect(function() -- Line: 774
        -- upvalues: boardMode (copy), GameAudio (ref), u170 (copy)
        if boardMode ~= "friends" then
            GameAudio.Play("BattleSelect");
            u170.onBoardMode("friends");
        end;
    end);
    local v187;

    if v174 then
        local v188 = p172 + 50;
        local Frame = Instance.new("Frame");
        Frame.Name = "LegendStrip";
        Frame.BackgroundColor3 = Color3_fromRGB_ret23;
        Frame.BackgroundTransparency = 0;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 6;
        Frame.Parent = parent;
        Frame.Position = UDim2.fromOffset(12, v188);
        Frame.Size = UDim2.fromOffset(p173, 24);
        local v189;

        if v178 == "" then
            v189 = v176 .. " · Top 100 for Celestial rank";
        else
            v189 = string.format("%s · Resets %s · Top 100 Celestial", v176, v178);
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Txt";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = v189;
        TextLabel.TextSize = 11;
        TextLabel.TextColor3 = Color3_fromRGB_ret9;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel.TextWrapped = true;
        TextLabel.ZIndex = 7;
        TextLabel.Parent = Frame;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextWrapped = false;
        TextLabel.Size = UDim2.fromScale(1, 1);
        v187 = v188 + 30;
    else
        local math_min_ret = math.min(240, p173 - v179 - v180 - 6 - 14);

        if math_min_ret >= 150 then
            local Frame = Instance.new("Frame");
            Frame.Name = "LegendStrip";
            Frame.BackgroundColor3 = Color3_fromRGB_ret23;
            Frame.BackgroundTransparency = 0;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 6;
            Frame.Parent = parent;
            Frame.Position = UDim2.fromOffset(p173 + 12 - math_min_ret, p172 + 9);
            Frame.Size = UDim2.fromOffset(math_min_ret, 26);
            local v190;

            if v178 == "" then
                v190 = v176 .. " · Top 100 for Celestial";
            else
                v190 = string.format("%s · Resets %s", v176, v178);
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Txt";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT;
            TextLabel.Text = v190;
            TextLabel.TextSize = 11;
            TextLabel.TextColor3 = Color3_fromRGB_ret9;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel.TextWrapped = true;
            TextLabel.ZIndex = 7;
            TextLabel.Parent = Frame;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextWrapped = false;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.Size = UDim2.fromScale(1, 1);
        end;

        v187 = p172 + 50;
    end;

    local v191;

    if boardMode == "friends" then
        v191 = p171.friends or {};
    else
        v191 = p171.top or {};
    end;

    local UserId = u170.player.UserId;
    local v192;

    if boardMode == "friends" then
        if #v191 == 0 then
            v192 = true;
        elseif #v191 == 1 and v191[1].userId == UserId then
            v192 = (tonumber(v191[1].rp) or 0) <= 0;
        else
            v192 = false;
        end;
    else
        v192 = false;
    end;

    local v193;

    if boardMode == "global" then
        v193 = #v191 == 0;
    else
        v193 = false;
    end;

    local v194 = v175 and 44 or 48;
    local math_max_ret = math.max(190, (u170.sizes.roomH or 440) - v187 - v194 - 18);
    local v195 = box(parent, "BoardWell", Color3_fromRGB_ret2, false, 5);
    v195.Position = UDim2.fromOffset(12, v187);
    v195.Size = UDim2.fromOffset(p173, math_max_ret);
    local v196 = p173 - 20;

    if v193 or v192 then
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Empty";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = not v193 and "None of your friends have Season RP yet. Share a run from STARLIGHT to climb together." or v176 .. " standings are open. Clear a Starlight Rift run to claim the first spot.";
        TextLabel.TextSize = v174 and 13 or 14;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel.TextWrapped = true;
        TextLabel.ZIndex = 7;
        TextLabel.Parent = v195;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Position = UDim2.fromOffset(20, 28);
        TextLabel.Size = UDim2.fromOffset(p173 - 40, 48);

        if v193 then
            local v197 = pixelBtn(v195, "GoPlay", "Go to Play", Color3_fromRGB_ret12, 14);
            v197.Position = UDim2.fromOffset(math.floor((p173 - 160) / 2), 88);
            v197.Size = UDim2.fromOffset(160, 44);
            v197.Activated:Connect(function() -- Line: 840
                -- upvalues: GameAudio (ref), u170 (copy)
                GameAudio.Play("BattleSelect");
                u170.onGoPlay();
            end);
        elseif not u170.inHub then
            local v198 = pixelBtn(v195, "GoHub", "Go to Starlight", Color3_fromRGB_ret13, 14);
            v198.Position = UDim2.fromOffset(math.floor((p173 - 176) / 2), 88);
            v198.Size = UDim2.fromOffset(176, 44);
            v198.Activated:Connect(function() -- Line: 848
                -- upvalues: GameAudio (ref), u170 (copy)
                GameAudio.Play("Click");
                u170.onGoHub();
            end);
        end;
    else
        local Frame = Instance.new("Frame");
        Frame.Name = "ColHead";
        Frame.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame.BackgroundTransparency = 0;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 6;
        Frame.Parent = v195;
        Frame.Position = UDim2.fromOffset(10, 10);
        Frame.Size = UDim2.fromOffset(v196, 24);
        local v199 = v174 and 42 or 50;
        local v200 = v174 and 84 or 98;
        local v201;

        if v174 then
            v201 = 0;
        else
            local math_floor_ret = math.floor(v196 * 0.3);
            v201 = math.min(168, math_floor_ret);
        end;

        local math_max_ret2 = math.max(96, v196 - v199 - v200 - v201 - 12);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "HPos";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = "#";
        TextLabel.TextSize = 11;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel.TextWrapped = true;
        TextLabel.ZIndex = 7;
        TextLabel.Parent = Frame;
        TextLabel.Position = UDim2.fromOffset(8, 5);
        TextLabel.Size = UDim2.fromOffset(v199, 16);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "HName";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT;
        TextLabel2.Text = "PLAYER";
        TextLabel2.TextSize = 11;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel2.TextWrapped = true;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = Frame;
        TextLabel2.Position = UDim2.fromOffset(v199 + 6, 5);
        TextLabel2.Size = UDim2.fromOffset(math_max_ret2, 16);

        if not v174 then
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "HRank";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT;
            TextLabel3.Text = "RANK";
            TextLabel3.TextSize = 11;
            TextLabel3.TextColor3 = Color3_fromRGB_ret;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel3.TextWrapped = true;
            TextLabel3.ZIndex = 7;
            TextLabel3.Parent = Frame;
            TextLabel3.Position = UDim2.fromOffset(v199 + math_max_ret2 + 6, 5);
            TextLabel3.Size = UDim2.fromOffset(v201, 16);
        end;

        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "HRp";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = "RP";
        TextLabel3.TextSize = 11;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel3.TextWrapped = true;
        TextLabel3.ZIndex = 7;
        TextLabel3.Parent = Frame;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel3.Position = UDim2.fromOffset(v196 - v200 - 8, 5);
        TextLabel3.Size = UDim2.fromOffset(v200, 16);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "Rows";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ScrollBarThickness = 5;
        ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret14;
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.Position = UDim2.fromOffset(10, 38);
        ScrollingFrame.Size = UDim2.fromOffset(v196, (math.max(60, math_max_ret - 20 - 28)));
        ScrollingFrame.ZIndex = 6;
        ScrollingFrame.Parent = v195;
        local v202 = v196 - 8;
        local v203 = 0;
        local v204 = v174 and 48 or (v175 and 40 or 44);

        for i, v in ipairs(v191) do
            local v205 = tonumber(v.pos) or i;
            local v206 = v.userId == UserId;
            local v207 = tonumber(v.tier) or 1;
            local v208 = tonumber(v.emblem) or v207;
            local v209 = tonumber(v.rp) or 0;
            local v210 = tostring(v.name or "Player");
            local v211 = tostring(v.rankName or "Stardust III");
            local v212;

            if v206 then
                v212 = Color3_fromRGB_ret28;
            elseif v205 == 1 then
                v212 = Color3_fromRGB_ret29;
            elseif v205 == 2 then
                v212 = Color3_fromRGB_ret30;
            elseif v205 == 3 then
                v212 = Color3_fromRGB_ret31;
            elseif i % 2 == 0 then
                v212 = Color3_fromRGB_ret4;
            else
                v212 = Color3_fromRGB_ret3;
            end;

            local v213 = "Row_" .. tostring(i);
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v213;
            Frame2.BackgroundColor3 = v212;
            Frame2.BackgroundTransparency = 0;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 6;
            Frame2.Parent = ScrollingFrame;
            Frame2.Position = UDim2.fromOffset(0, v203);
            Frame2.Size = UDim2.fromOffset(v202, v204);

            if v206 then
                local Frame3 = Instance.new("Frame");
                Frame3.Name = "SelfAccent";
                Frame3.BackgroundColor3 = Color3_fromRGB_ret9;
                Frame3.BackgroundTransparency = 0;
                Frame3.BorderSizePixel = 0;
                Frame3.ZIndex = 7;
                Frame3.Parent = Frame2;
                Frame3.Size = UDim2.fromOffset(3, v204);
            end;

            local v214;

            if v205 == 1 then
                v214 = Color3_fromRGB_ret9;
            elseif v205 == 2 then
                v214 = Color3_fromRGB_ret32;
            elseif v205 == 3 then
                v214 = Color3_fromRGB_ret33;
            else
                v214 = Color3_fromRGB_ret;
            end;

            local v215 = "#" .. tostring(v205);
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Pos";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT;
            TextLabel4.Text = v215;
            TextLabel4.TextSize = v174 and 12 or 13;
            TextLabel4.TextColor3 = v214;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel4.TextWrapped = true;
            TextLabel4.ZIndex = 7;
            TextLabel4.Parent = Frame2;
            TextLabel4.TextWrapped = false;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.Position = UDim2.fromOffset(8, 0);
            TextLabel4.Size = UDim2.fromOffset(v199 - 8, v204);
            local v216 = u1.BadgeIcon(Frame2, v208, 22, 7);
            local v217 = u1.TierColor(v207, v206);

            if v174 then
                v216.Position = UDim2.fromOffset(v199 + 4, (math.floor((v204 - 22) / 2)));
                local v218 = v199 + 22 + 10;
                local math_max_ret3 = math.max(70, v202 - v218 - v200 - 8);
                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "Name";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT;
                TextLabel5.Text = v210;
                TextLabel5.TextSize = 13;
                TextLabel5.TextColor3 = Color3_new_ret;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel5.TextWrapped = true;
                TextLabel5.ZIndex = 7;
                TextLabel5.Parent = Frame2;
                TextLabel5.TextWrapped = false;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.Position = UDim2.fromOffset(v218, 6);
                TextLabel5.Size = UDim2.fromOffset(math_max_ret3, 18);
                local TextLabel6 = Instance.new("TextLabel");
                TextLabel6.Name = "Rank";
                TextLabel6.BackgroundTransparency = 1;
                TextLabel6.FontFace = FONT_SEMI;
                TextLabel6.Text = v211;
                TextLabel6.TextSize = 11;
                TextLabel6.TextColor3 = v217;
                TextLabel6.TextStrokeTransparency = 1;
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel6.TextWrapped = true;
                TextLabel6.ZIndex = 7;
                TextLabel6.Parent = Frame2;
                TextLabel6.TextWrapped = false;
                TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel6.Position = UDim2.fromOffset(v218, 25);
                TextLabel6.Size = UDim2.fromOffset(math_max_ret3, 16);
            else
                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "Name";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT;
                TextLabel5.Text = v210;
                TextLabel5.TextSize = 13;
                TextLabel5.TextColor3 = Color3_new_ret;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel5.TextWrapped = true;
                TextLabel5.ZIndex = 7;
                TextLabel5.Parent = Frame2;
                TextLabel5.TextWrapped = false;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel5.Position = UDim2.fromOffset(v199 + 6, 0);
                TextLabel5.Size = UDim2.fromOffset(math_max_ret2 - 8, v204);
                local v219 = v199 + math_max_ret2 + 6;
                v216.Position = UDim2.fromOffset(v219, (math.floor((v204 - 22) / 2)));
                local TextLabel6 = Instance.new("TextLabel");
                TextLabel6.Name = "Rank";
                TextLabel6.BackgroundTransparency = 1;
                TextLabel6.FontFace = FONT_SEMI;
                TextLabel6.Text = v211;
                TextLabel6.TextSize = 12;
                TextLabel6.TextColor3 = v217;
                TextLabel6.TextStrokeTransparency = 1;
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel6.TextWrapped = true;
                TextLabel6.ZIndex = 7;
                TextLabel6.Parent = Frame2;
                TextLabel6.TextWrapped = false;
                TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel6.Position = UDim2.fromOffset(v219 + 22 + 6, 0);
                TextLabel6.Size = UDim2.fromOffset(math.max(60, v201 - 22 - 8), v204);
            end;

            local v220;

            if v205 == 1 then
                v220 = Color3_fromRGB_ret9;
            elseif v205 == 2 then
                v220 = Color3_fromRGB_ret32;
            elseif v205 == 3 then
                v220 = Color3_fromRGB_ret33;
            else
                v220 = Color3_fromRGB_ret9;
            end;

            local v221 = u1.Commas(v209);
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "RP";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT;
            TextLabel5.Text = v221;
            TextLabel5.TextSize = v174 and 12 or 13;
            TextLabel5.TextColor3 = v220;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel5.TextWrapped = true;
            TextLabel5.ZIndex = 7;
            TextLabel5.Parent = Frame2;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel5.TextWrapped = false;
            TextLabel5.Position = UDim2.fromOffset(v202 - v200 - 8, 0);
            TextLabel5.Size = UDim2.fromOffset(v200, v204);
            v203 = v203 + (v204 + 4);
        end;

        if boardMode == "friends" and #v191 == 1 then
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "FriendsHint";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = "Friends who earn Season RP will appear here.";
            TextLabel4.TextSize = 11;
            TextLabel4.TextColor3 = Color3_fromRGB_ret34;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel4.TextWrapped = true;
            TextLabel4.ZIndex = 7;
            TextLabel4.Parent = ScrollingFrame;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel4.Position = UDim2.fromOffset(8, v203 + 8);
            TextLabel4.Size = UDim2.fromOffset(v202 - 16, 20);
            v203 = v203 + 32;
        end;

        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v203 + 4);
    end;

    local v222 = v187 + (math_max_ret + 6);
    local v223 = tonumber(p171.rp) or 0;
    local v224;

    if typeof(p171.pos) == "number" and p171.pos > 0 then
        v224 = math.floor(p171.pos);
    else
        v224 = nil;
    end;

    local v225;

    if typeof(p171.rank) == "table" and typeof(p171.rank.def) == "table" then
        v225 = p171.rank;
    else
        v225 = RiftRankConfig.RankOf(v223, v224);
    end;

    local def = v225.def;
    local v226 = u1.TierColor(def.tier);
    local v227 = box(parent, "SelfFooter", Color3_fromRGB_ret5, v225.isCelestial, 5);
    v227.Position = UDim2.fromOffset(12, v222);
    v227.Size = UDim2.fromOffset(p173, v194);
    local v228 = not v224 and "Unranked" or "#" .. tostring(v224);
    local v229 = v224 and 52 or 74;
    local v230;

    if v224 then
        v230 = Color3_fromRGB_ret9;
    else
        v230 = Color3_fromRGB_ret;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "MyPos";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = v228;
    TextLabel.TextSize = 12;
    TextLabel.TextColor3 = v230;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = v227;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextWrapped = false;
    TextLabel.Position = UDim2.fromOffset(12, 0);
    TextLabel.Size = UDim2.fromOffset(v229, v194);
    u1.BadgeIcon(v227, def.emblem, 24, 7).Position = UDim2.fromOffset(v229 + 12 + 2, (math.floor((v194 - 24) / 2)));
    local v231 = v229 + 12 + 32;
    local v232 = "You · " .. def.name;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "You";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = v232;
    TextLabel2.TextSize = v174 and 12 or 13;
    TextLabel2.TextColor3 = v226;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel2.TextWrapped = true;
    TextLabel2.ZIndex = 7;
    TextLabel2.Parent = v227;
    TextLabel2.TextWrapped = false;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.Position = UDim2.fromOffset(v231, 0);
    TextLabel2.Size = UDim2.fromOffset(math.max(60, p173 - v231 - 94 - 14), v194);
    local v233 = u1.Commas(v223) .. " RP";
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "MyRP";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT;
    TextLabel3.Text = v233;
    TextLabel3.TextSize = v174 and 12 or 13;
    TextLabel3.TextColor3 = Color3_fromRGB_ret9;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel3.TextWrapped = true;
    TextLabel3.ZIndex = 7;
    TextLabel3.Parent = v227;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel3.TextWrapped = false;
    TextLabel3.Position = UDim2.fromOffset(p173 - 94 - 12, 0);
    TextLabel3.Size = UDim2.fromOffset(94, v194);

    return v222 + v194 + 8;
end;

local function renderTitles(u234: table, p235: table, p236: number, p237: number) -- Line: 1034
    -- upvalues: Color3_fromRGB_ret (copy), FONT_SEMI (copy), TopianNames (copy), RiftRankConfig (copy), u4 (copy), Color3_fromRGB_ret9 (copy), box (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret6 (copy), AdventureTitle (copy), RiftTitle (copy), label (copy), u1 (copy), pixelBtn (copy), Color3_fromRGB_ret22 (copy), GameAudio (copy), GameConsole (copy), FONT (copy), Color3_fromRGB_ret16 (copy), Color3_new_ret (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret18 (copy), Color3_fromRGB_ret19 (copy), ACCENT (copy), Color3_fromRGB_ret11 (copy)
    local parent = u234.parent;
    local v238 = p237 < 460;
    local v239 = not v238 and (u234.sizes.roomH or 500) < 340;
    local v240 = tonumber(p235.rp) or 0;
    local v241 = tonumber(p235.wornTitle) or 0;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "TitlesIntro";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI;
    TextLabel.Text = "Equip an unlocked Starlight Title to transform your overhead nameplate in every world. Claim the matching Season Milestone to unlock permanently.";
    TextLabel.TextSize = v238 and 11 or 12;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = parent;
    TextLabel.Position = UDim2.fromOffset(12, p236);
    TextLabel.Size = UDim2.fromOffset(p237, v238 and 42 or 28);
    local v242 = p236 + (v238 and 46 or 32);
    local v243 = TopianNames.Get(u234.player);

    if typeof(v243) ~= "string" or v243 == "" then
        v243 = u234.player.Name;
    end;

    local v244;

    if typeof(p235.titles) == "table" and #p235.titles > 0 then
        v244 = p235.titles;
    else
        v244 = RiftRankConfig.RANK_TITLES;
    end;

    for _, v in ipairs(v244) do
        local u245 = tonumber(v.tier) or 1;
        local v246 = RiftRankConfig.RankTitle(u245);
        local v247 = tostring(v.name or (not v246 and "Starlight Title" or v246.name));
        local v248 = tonumber(v.unlockRp) or (not v246 and 0 or v246.unlockRp);
        local v249 = tostring(v.blurb or (not v246 and "" or v246.blurb));
        local v250 = v.unlocked == true;
        local v251;

        if v.equipped == nil then
            v251 = v241 == u245;
        else
            v251 = v.equipped == true;
        end;

        local v252 = u245 == 3;
        local v253 = u4[u245] or Color3_fromRGB_ret9;
        local v254;

        if v252 then
            v254 = v239 and 58 or 68;
        else
            v254 = v239 and 50 or 56;
        end;

        local v255 = v254 + 12 + 8 + (v238 and 92 or 48) + 12;
        local v256 = "TitleCard_" .. tostring(u245);
        local v257;

        if v252 then
            v257 = Color3_fromRGB_ret5;
        else
            v257 = Color3_fromRGB_ret3;
        end;

        local v258 = box(parent, v256, v257, v252, 5);
        v258.Position = UDim2.fromOffset(12, v242);
        v258.Size = UDim2.fromOffset(p237, v255);
        local Frame = Instance.new("Frame");
        Frame.Name = "PreviewStage";
        Frame.BackgroundColor3 = Color3_fromRGB_ret6;
        Frame.BackgroundTransparency = 0;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 6;
        Frame.Parent = v258;
        Frame.Position = UDim2.fromOffset(12, 12);
        Frame.Size = UDim2.fromOffset(p237 - 24, v254);
        Frame.ClipsDescendants = true;

        if not AdventureTitle.Preview(Frame, "rift" .. u245, v243) then
            local v259;

            if v238 then
                v259 = v252 and 15 or 14;
            else
                v259 = v252 and 18 or 16;
            end;

            RiftTitle.AttachPreview(Frame, u245, v243, v259, 7);
        end;

        local v260 = v254 + 12 + 8;
        local v261;

        if v238 then
            v261 = p237 - 24;
        else
            v261 = v251 and 212 or 156;
        end;

        local v262;

        if v238 then
            v262 = p237 - 24;
        else
            v262 = p237 - 24 - v261 - 10;
        end;

        local v263 = label(v258, "TitleName", v247, v238 and 14 or 16, v253, true, true, 7);
        v263.TextWrapped = false;
        v263.TextTruncate = Enum.TextTruncate.AtEnd;
        v263.Position = UDim2.fromOffset(12, v260 + 2);
        v263.Size = UDim2.fromOffset(v262, 20);

        if v251 then
            v249 = "Equipped on your nameplate";
        elseif v250 then
            v249 = "Unlocked permanently";
        elseif v248 <= v240 then
            v249 = "Reached " .. u1.Commas(v248) .. " RP - claim milestone to unlock";
        end;

        local v264;

        if v251 then
            v264 = Color3_fromRGB_ret9;
        else
            v264 = Color3_fromRGB_ret;
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "UnlockInfo";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI;
        TextLabel2.Text = v249;
        TextLabel2.TextSize = 11;
        TextLabel2.TextColor3 = v264;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel2.TextWrapped = true;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = v258;
        TextLabel2.TextWrapped = false;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.Position = UDim2.fromOffset(12, v260 + 24);
        TextLabel2.Size = UDim2.fromOffset(v262, 18);
        local v265 = v238 and 12 or p237 - 12 - v261;
        local v266;

        if v238 then
            v266 = v260 + 46;
        else
            v266 = v260 + 2;
        end;

        if v251 then
            if v238 then
                local u267 = pixelBtn(v258, "WearingBtn", u234.pending and "Saving..." or "Wearing · Unequip", Color3_fromRGB_ret22, 13, Color3_fromRGB_ret9);
                u267.Position = UDim2.fromOffset(v265, v266);
                u267.Size = UDim2.fromOffset(v261, 44);
                u267.Activated:Connect(function() -- Line: 1121
                    -- upvalues: u234 (copy), GameAudio (ref), GameConsole (ref), u267 (copy)
                    if u234.pending then
                        return;
                    end;

                    GameAudio.Play("BattleSelect");
                    GameConsole.Pop(u267, 1.06);
                    u234.onSetTitle(nil);
                end);
            else
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "WearingTag";
                Frame2.BackgroundColor3 = Color3_fromRGB_ret22;
                Frame2.BackgroundTransparency = 0;
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 6;
                Frame2.Parent = v258;
                Frame2.Position = UDim2.fromOffset(v265, v266 + 5);
                Frame2.Size = UDim2.fromOffset(96, 34);
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Txt";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT;
                TextLabel3.Text = "Wearing";
                TextLabel3.TextSize = 12;
                TextLabel3.TextColor3 = Color3_fromRGB_ret9;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel3.TextWrapped = true;
                TextLabel3.ZIndex = 7;
                TextLabel3.Parent = Frame2;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.TextWrapped = false;
                TextLabel3.Size = UDim2.fromScale(1, 1);
                local u268 = pixelBtn(v258, "UnequipBtn", u234.pending and "Saving..." or "Unequip", Color3_fromRGB_ret16, 12, Color3_new_ret);
                u268.Position = UDim2.fromOffset(v265 + 104, v266);
                u268.Size = UDim2.fromOffset(108, 44);
                u268.Activated:Connect(function() -- Line: 1140
                    -- upvalues: u234 (copy), GameAudio (ref), GameConsole (ref), u268 (copy)
                    if u234.pending then
                        return;
                    end;

                    GameAudio.Play("BattleSelect");
                    GameConsole.Pop(u268, 1.06);
                    u234.onSetTitle(nil);
                end);
            end;
        elseif v250 then
            local v269 = not u234.pending;
            local v270;

            if v269 then
                v270 = Color3_fromRGB_ret12;
            else
                v270 = Color3_fromRGB_ret18;
            end;

            local v271;

            if v269 then
                v271 = Color3_new_ret;
            else
                v271 = Color3_fromRGB_ret19;
            end;

            local u272 = pixelBtn(v258, "EquipBtn", v269 and "Equip Title" or "Saving...", v270, 13, v271);
            u272.Position = UDim2.fromOffset(v265, v266);
            u272.Size = UDim2.fromOffset(v261, 44);
            u272.Activated:Connect(function() -- Line: 1152
                -- upvalues: u234 (copy), GameAudio (ref), GameConsole (ref), u272 (copy), u245 (copy)
                if u234.pending then
                    return;
                end;

                GameAudio.Play("BattleSkillConfirm");
                GameConsole.Pop(u272, 1.08);
                u234.onSetTitle(u245);
            end);
        elseif v248 <= v240 then
            local v273 = pixelBtn(v258, "GoClaimBtn", "Claim at " .. u1.Commas(v248) .. " RP", ACCENT, 12, Color3_fromRGB_ret11);
            v273.Position = UDim2.fromOffset(v265, v266);
            v273.Size = UDim2.fromOffset(v261, 44);
            v273.Activated:Connect(function() -- Line: 1162
                -- upvalues: GameAudio (ref), u234 (copy)
                GameAudio.Play("BattleSelect");
                u234.onSubTab("standing");
            end);
        else
            local v274 = pixelBtn(v258, "LockedBtn", "Reach " .. u1.Commas(v248) .. " RP", Color3_fromRGB_ret18, 12, Color3_fromRGB_ret19, true);
            v274.Position = UDim2.fromOffset(v265, v266);
            v274.Size = UDim2.fromOffset(v261, 44);
            v274.Activated:Connect(function() -- Line: 1170
                -- upvalues: GameAudio (ref)
                GameAudio.Play("BattleSelect");
            end);
        end;

        v242 = v242 + (v255 + 10);
    end;

    return v242;
end;

function u1.Render(u275: table) -- Line: 1184
    -- upvalues: pixelBtn (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret9 (copy), GameAudio (copy), box (copy), Color3_fromRGB_ret26 (copy), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy), FONT_SEMI (copy), Color3_fromRGB_ret3 (copy), RiftRankConfig (copy), Color3_fromRGB_ret27 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret12 (copy), renderBoard (copy), renderTitles (copy), renderStanding (copy)
    local parent = u275.parent;
    local startY = u275.startY;
    local math_max_ret = math.max(240, (u275.sizes.roomW or 600) - 24);
    local v276 = math_max_ret < 460;
    local subTab = u275.subTab;
    local v277 = v276 and 6 or 8;
    local v278 = u275.sizes.wide and 156 or 140;
    local math_floor_ret = math.floor((math_max_ret - v277 * 2) / 3);
    local math_min_ret = math.min(v278, math_floor_ret);
    local v279 = 0;

    if u275.rankState and typeof(u275.rankState.unclaimed) == "number" then
        v279 = u275.rankState.unclaimed;
    elseif u275.state and (typeof(u275.state.rank) == "table" and typeof(u275.state.rank.unclaimed) == "number") then
        v279 = u275.state.rank.unclaimed;
    end;

    for i, v in ipairs({ {
            id = "standing",
            name = "Standing"
        }, {
            id = "board",
            name = "Top 100"
        }, {
            id = "titles",
            name = "Titles"
        } }) do
        local v280 = subTab == v.id;
        local v281;

        if v280 then
            v281 = Color3_fromRGB_ret14;
        else
            v281 = Color3_fromRGB_ret16;
        end;

        local v282;

        if v280 then
            v282 = Color3_fromRGB_ret15;
        else
            v282 = Color3_fromRGB_ret17;
        end;

        local v283 = pixelBtn(parent, "RankSub_" .. v.id, v.name, v281, v276 and 12 or 13, v282);
        v283.Position = UDim2.fromOffset((i - 1) * (math_min_ret + v277) + 12, startY);
        v283.Size = UDim2.fromOffset(math_min_ret, 44);

        if v.id == "standing" and v279 > 0 then
            local Frame = Instance.new("Frame");
            Frame.Name = "ClaimDot";
            Frame.BackgroundColor3 = Color3_fromRGB_ret9;
            Frame.BackgroundTransparency = 0;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 10;
            Frame.Parent = v283;
            Frame.AnchorPoint = Vector2.new(1, 0);
            Frame.Position = UDim2.new(1, -7, 0, 7);
            Frame.Size = UDim2.fromOffset(8, 8);
        end;

        local function v284() -- Line: 1225
            -- upvalues: subTab (copy), v (copy), GameAudio (ref), u275 (copy)
            if subTab ~= v.id then
                GameAudio.Play("BattleSelect");
                u275.onSubTab(v.id);
            end;
        end;

        v283.Activated:Connect(v284);
        u275.onRegisterNumbered(i, v284);
    end;

    local v285 = startY + 52;

    if u275.notice and u275.notice.text ~= "" then
        local v286;

        if u275.notice.ok then
            v286 = Color3_fromRGB_ret26;
        else
            v286 = Color3_fromRGB_ret25;
        end;

        local v287 = box(parent, "RankNotice", v286, false, 6);
        v287.Position = UDim2.fromOffset(12, v285);
        v287.Size = UDim2.fromOffset(math_max_ret, 40);
        local text = u275.notice.text;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Msg";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = text;
        TextLabel.TextSize = 12;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel.TextWrapped = true;
        TextLabel.ZIndex = 7;
        TextLabel.Parent = v287;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.Position = UDim2.fromOffset(12, 2);
        TextLabel.Size = UDim2.new(1, -24, 1, -6);
        v285 = v285 + 46;
    end;

    local rankState = u275.rankState;

    if rankState then
        if subTab == "board" then
            return renderBoard(u275, rankState, v285, math_max_ret);
        end;

        if subTab == "titles" then
            return renderTitles(u275, rankState, v285, math_max_ret);
        end;

        return renderStanding(u275, rankState, v285, math_max_ret);
    end;

    local v288 = box(parent, "RankStatus", Color3_fromRGB_ret3, false, 5);
    v288.Position = UDim2.fromOffset(12, v285);
    v288.Size = UDim2.fromOffset(math_max_ret, u275.rankFailed and 120 or 72);
    local v289 = u275.rankFailed and "Could not load Season standings right now." or "Loading Season " .. RiftRankConfig.SEASON .. " standings...";
    local v290;

    if u275.rankFailed then
        v290 = Color3_fromRGB_ret27;
    else
        v290 = Color3_fromRGB_ret;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "StatusText";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI;
    TextLabel.Text = v289;
    TextLabel.TextSize = 13;
    TextLabel.TextColor3 = v290;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = v288;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Position = UDim2.fromOffset(14, 18);
    TextLabel.Size = UDim2.fromOffset(math_max_ret - 28, 34);

    if u275.rankFailed then
        local v291 = pixelBtn(v288, "RetryRank", "Try again", Color3_fromRGB_ret12, 13);
        v291.Position = UDim2.fromOffset(math.floor((math_max_ret - 150) / 2), 62);
        v291.Size = UDim2.fromOffset(150, 44);
        v291.Activated:Connect(function() -- Line: 1266
            -- upvalues: GameAudio (ref), u275 (copy)
            GameAudio.Play("Click");
            u275.onRetry();
        end);
        u275.onRegisterPrimary(u275.onRetry);
    end;

    return v285 + v288.Size.Y.Offset + 10;
end;

local _ = GuiService.ReducedMotionEnabled;

return u1;