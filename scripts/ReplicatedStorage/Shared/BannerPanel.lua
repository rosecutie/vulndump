-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local AssetImages = require(script.Parent.AssetImages);
local BannerConfig = require(script.Parent.BannerConfig);
local BannerFX = require(script.Parent.BannerFX);
local BattleHudSprites = require(script.Parent.BattleHudSprites);
local InventoryChrome = require(script.Parent.InventoryChrome);
local InventoryConfig = require(script.Parent.InventoryConfig);
local DialogMotion = require(script.Parent.DialogMotion);
local GameConsole = require(script.Parent.GameConsole);
local GameAudio = require(script.Parent.GameAudio);
local GrowtopiaText = require(script.Parent.GrowtopiaText);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local PetBattleConfig = require(script.Parent.PetBattleConfig);
local PetSprites = require(script.Parent.PetSprites);
local PlayerPolicy = require(script.Parent.PlayerPolicy);
local StarlightCharmsConfig = require(script.Parent.StarlightCharmsConfig);
local WinterSeason = require(script.Parent.WinterSeason);
local u1 = {};
local FONT = InventoryChrome.FONT;
local FONT2 = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local FONT_BODY = InventoryChrome.FONT_BODY;
local FONT_EXTRA = InventoryChrome.FONT_EXTRA;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 234, 188);
local Color3_fromRGB_ret3 = Color3.fromRGB(184, 218, 235);
local Color3_fromRGB_ret4 = Color3.fromRGB(134, 165, 184);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 206, 56);
local Color3_fromRGB_ret6 = Color3.fromRGB(202, 132, 255);
local Color3_fromRGB_ret7 = Color3.fromRGB(88, 214, 255);
local Color3_fromRGB_ret8 = Color3.fromRGB(108, 238, 132);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 102, 102);
local Color3_fromRGB_ret10 = Color3.fromRGB(12, 30, 42);
local Color3_fromRGB_ret11 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret12 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret13 = Color3.fromRGB(56, 146, 188);
local Color3_fromRGB_ret14 = Color3.fromRGB(228, 172, 42);
local Color3_fromRGB_ret15 = Color3.fromRGB(48, 88, 112);
local Color3_fromRGB_ret16 = Color3.fromRGB(6, 12, 26);
local Color3_fromRGB_ret17 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret18 = Color3.fromRGB(44, 74, 110);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret19 = Color3.fromRGB(110, 226, 214);
local Color3_fromRGB_ret20 = Color3.fromRGB(40, 132, 170);
local Color3_fromRGB_ret21 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret22 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret23 = Color3.fromRGB(38, 96, 122);
local Color3_fromRGB_ret24 = Color3.fromRGB(92, 166, 196);
local Color3_fromRGB_ret25 = Color3.fromRGB(71, 121, 146);
local LocalPlayer = Players.LocalPlayer;
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = false;
local u6 = nil;
local u7 = nil;

local function isOpen() -- Line: 110
    -- upvalues: u4 (ref)
    local v8 = u4;

    if not v8 then
        return false;
    end;

    if v8:IsA("LayerCollector") then
        return v8.Enabled;
    end;

    return v8.Visible == true;
end;

local function isBannerRestricted() -- Line: 117
    -- upvalues: u5 (ref), Players (copy), PlayerPolicy (copy)
    if u5 then
        return false;
    end;

    local LocalPlayer2 = Players.LocalPlayer;

    if LocalPlayer2 then
        return PlayerPolicy.IsPaidRandomRestricted(LocalPlayer2);
    end;

    return false;
end;

local function bindNoticeText(p9: boolean) -- Line: 124
    -- upvalues: u5 (ref), Players (copy), PlayerPolicy (copy)
    if u5 then
        return nil;
    end;

    local LocalPlayer2 = Players.LocalPlayer;

    if LocalPlayer2 then
        return PlayerPolicy.IsPaidTradeRestricted(LocalPlayer2) and "5-star pulls are account-bound in your region." or nil;
    end;

    return nil;
end;

local function setOpen(p10: boolean) -- Line: 134
    -- upvalues: u4 (ref)
    local v11 = u4;

    if not v11 then
        return;
    end;

    if v11:IsA("LayerCollector") then
        v11.Enabled = p10;

        return;
    end;

    v11.Visible = p10;
end;

local function frameSignal() -- Line: 145
    -- upvalues: RunService (copy)
    if RunService:IsRunning() and RunService:IsClient() then
        return RunService.RenderStepped;
    end;

    return RunService.Heartbeat;
end;

local u12 = false;
local u13 = "pet";
local u14 = nil;
local u15 = 1;
local u16 = {};
local u17 = false;
local u18 = false;
local u19 = {
    limitedEnabled = true,
    standardEnabled = true,
    limitedId = BannerConfig.LIMITED_ROTATION[1].id,
    limitedEnd = os.time() + BannerConfig.ROTATION_SECONDS,
    characterId = BannerConfig.CHARACTER_ROTATION[1].id,
    characterEnd = os.time() + BannerConfig.ROTATION_SECONDS,
    characterEnabled = BannerConfig.CHARACTER_BANNER_LIVE,
    petId = BannerConfig.PET_ROTATION[1].id,
    petEnd = os.time() + BannerConfig.ROTATION_SECONDS,
    petEnabled = BannerConfig.PET_BANNER_LIVE,
    standardPetEnabled = BannerConfig.STANDARD_PET_BANNER_LIVE,
    charmId = BannerConfig.FindCharmDef(BannerConfig.PET_ROTATION[1].id).id,
    charmEnd = os.time() + BannerConfig.ROTATION_SECONDS,
    charmEnabled = BannerConfig.CHARM_BANNER_LIVE
};
local u20 = nil;
local u21 = nil;
local u22 = nil;
local u23 = nil;
local u24 = nil;
local u25 = nil;

local function formatNumber(p26: number) -- Line: 180
    local string_format = string.format;
    local math_floor_ret = math.floor(p26);

    return string_format("%.0f", (math.max(0, math_floor_ret))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function formatTimestamp(u27: number) -- Line: 186
    local success, result = pcall(function() -- Line: 187
        -- upvalues: u27 (copy)
        return os.date("%m/%d %H:%M", u27);
    end);

    return (not success or typeof(result) ~= "string") and "" or result;
end;

local function currentState() -- Line: 193
    -- upvalues: u6 (ref), LocalPlayer (copy), BannerConfig (copy)
    local v28 = u6;

    if v28 then
        return v28();
    end;

    local Attribute = LocalPlayer:GetAttribute(BannerConfig.ATTRIBUTE);
    local Decode = BannerConfig.Decode;

    if typeof(Attribute) ~= "string" then
        Attribute = nil;
    end;

    return Decode(Attribute);
end;

local function currentGems() -- Line: 200
    -- upvalues: u7 (ref), LocalPlayer (copy)
    local v29 = u7;

    if v29 then
        return v29();
    end;

    local Attribute = LocalPlayer:GetAttribute("Gems");

    return (typeof(Attribute) ~= "number" or Attribute <= 0) and 0 or math.floor(Attribute);
end;

local function charmDef(p30: number) -- Line: 208
    -- upvalues: BannerConfig (copy), StarlightCharmsConfig (copy)
    local v31 = BannerConfig.CharmOf(p30);

    if v31 then
        return StarlightCharmsConfig.Get(v31);
    end;

    return nil;
end;

local function itemDisplayName(p32: number) -- Line: 213
    -- upvalues: BannerConfig (copy), StarlightCharmsConfig (copy), GrowtopiaText (copy), PetBattleConfig (copy), ItemAtlas (copy)
    if p32 == BannerConfig.ITEM_GEMS then
        return "Gems";
    end;

    local v33 = BannerConfig.PetMaterial(p32);

    if v33 then
        return v33.name;
    end;

    local v34 = BannerConfig.CharmOf(p32);
    local v35;

    if v34 then
        v35 = StarlightCharmsConfig.Get(v34);
    else
        v35 = nil;
    end;

    if v35 then
        return GrowtopiaText.Escape(v35.name);
    end;

    local Pet = PetBattleConfig.GetPet(p32);

    if Pet and not ItemAtlas[p32] then
        return GrowtopiaText.Escape(Pet.name);
    end;

    local v36 = ItemAtlas[p32];

    if v36 then
        return GrowtopiaText.Escape(GrowtopiaText.Strip(v36.name));
    end;

    return "Item #" .. p32;
end;

local function itemPlainName(p37: number) -- Line: 225
    -- upvalues: BannerConfig (copy), StarlightCharmsConfig (copy), PetBattleConfig (copy), ItemAtlas (copy), GrowtopiaText (copy)
    if p37 == BannerConfig.ITEM_GEMS then
        return "Gems";
    end;

    local v38 = BannerConfig.PetMaterial(p37);

    if v38 then
        return v38.name;
    end;

    local v39 = BannerConfig.CharmOf(p37);
    local v40;

    if v39 then
        v40 = StarlightCharmsConfig.Get(v39);
    else
        v40 = nil;
    end;

    if v40 then
        return v40.name;
    end;

    local Pet = PetBattleConfig.GetPet(p37);

    if Pet and not ItemAtlas[p37] then
        return Pet.name;
    end;

    local v41 = ItemAtlas[p37];

    if v41 then
        return GrowtopiaText.Strip(v41.name);
    end;

    return "Item #" .. p37;
end;

local function petHero(p42: number) -- Line: 240
    -- upvalues: PetBattleConfig (copy), BannerConfig (copy), PetSprites (copy)
    if not PetBattleConfig.IsBattlePet(p42) then
        return nil;
    end;

    local v43 = BannerConfig.FindPetDef(p42);

    if v43 and v43.hero then
        return v43.hero;
    end;

    local v44 = PetSprites[p42];

    if not v44 then
        return nil;
    end;

    local big = v44.big;

    if not big then
        return {
            sheet = "flytopian_pets.png",
            w = 32,
            h = 32,
            x = v44.x,
            y = v44.y
        };
    end;

    local v45 = {
        loops = 3,
        x = big.idle.x,
        y = big.idle.y,
        frames = big.idle.frames or 1
    };
    local v46 = { v45 };

    if big.sniff then
        table.insert(v46, {
            loops = 2,
            x = big.sniff.x,
            y = big.sniff.y,
            frames = big.sniff.frames or 1
        });
        table.insert(v46, v45);
    end;

    if big.bow then
        table.insert(v46, {
            loops = 1,
            x = big.bow.x,
            y = big.bow.y,
            frames = big.bow.frames or 1
        });
    end;

    return {
        w = 64,
        h = 64,
        flip = true,
        fps = 7,
        sheet = big.sheet,
        x = big.idle.x,
        y = big.idle.y,
        clips = v46
    };
end;

local function heroRect(p47: any, p48: number) -- Line: 262
    local x = p47.x;
    local y = p47.y;
    local clips = p47.clips;

    if clips and #clips > 0 then
        local v49 = 0;

        for _, v in ipairs(clips) do
            v49 = v49 + v.frames * v.loops;
        end;

        local v50 = math.floor(p48 * (p47.fps or 8)) % math.max(1, v49);

        for _, v in ipairs(clips) do
            local v51 = v.frames * v.loops;

            if v50 < v51 then
                x = v.x + v50 % v.frames * p47.w;
                y = v.y;
                break;
            end;

            v50 = v50 - v51;
        end;
    end;

    if p47.flip then
        return Vector2.new(x + p47.w, y), Vector2.new(-p47.w, p47.h);
    end;

    return Vector2.new(x, y), Vector2.new(p47.w, p47.h);
end;

local function make(p52: string, p53: table, p54: userdata?) -- Line: 282
    local Instance_new_ret = Instance.new(p52);

    for i, v in pairs(p53) do
        Instance_new_ret[i] = v;
    end;

    if p54 then
        Instance_new_ret.Parent = p54;
    end;

    return Instance_new_ret;
end;

local function corner(p55: userdata, p56: number) -- Line: 289
    local v57 = {
        CornerRadius = UDim.new(0, p56)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v57) do
        UICorner[i] = v;
    end;

    if p55 then
        UICorner.Parent = p55;
    end;
end;

local function stroke(p58: userdata, p59, p60: number, p61: number?) -- Line: 293
    local v62 = {
        Color = p59,
        Thickness = p60,
        Transparency = p61 or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in pairs(v62) do
        UIStroke[i] = v;
    end;

    if p58 then
        UIStroke.Parent = p58;
    end;

    return UIStroke;
end;

local function makeLabel(p63: userdata, p64: string, p65: number, p66, p67: userdata?, p68: boolean?, p69: boolean?) -- Line: 302
    -- upvalues: FONT_BODY (copy)
    local v70 = {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 1,
        FontFace = p67 or FONT_BODY,
        TextSize = p65,
        TextColor3 = p66,
        RichText = p68 == true,
        Text = p64,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v70) do
        TextLabel[i] = v;
    end;

    if p63 then
        TextLabel.Parent = p63;
    end;

    if p69 then
        TextLabel.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
        TextLabel.TextStrokeTransparency = 0.84;
    end;

    return TextLabel;
end;

local function makeSlicedBox(p71: userdata, p72: string, p73, p74: number) -- Line: 321
    -- upvalues: GameConsole (copy)
    local v75 = GameConsole.Box("ImageLabel", p71, p72, p73, p74);
    local ChatFill = v75:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.Name = "Fill";
    end;

    return v75;
end;

local function makeActionBtn(p76: userdata, p77: string, p78: string, p79, p80: number?) -- Line: 328
    -- upvalues: AssetImages (copy), InventoryChrome (copy), Color3_fromRGB_ret (copy), FONT_SEMI (copy), FONT_BODY (copy)
    local v81 = {
        BackgroundTransparency = 1,
        AutoButtonColor = true,
        Name = p77,
        Image = AssetImages.Get("gui_box_upwhite.png"),
        ImageColor3 = InventoryChrome.ButtonTint(p79),
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(9, 9, 22, 22),
        ResampleMode = Enum.ResamplerMode.Pixelated
    };
    local ImageButton = Instance.new("ImageButton");

    for i, v in pairs(v81) do
        ImageButton[i] = v;
    end;

    if p76 then
        ImageButton.Parent = p76;
    end;

    local v82 = {
        BackgroundTransparency = 1,
        RichText = true,
        TextStrokeTransparency = 1,
        FontFace = FONT_SEMI or FONT_BODY,
        TextSize = p80 or 16,
        TextColor3 = Color3_fromRGB_ret,
        Text = p78,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v82) do
        TextLabel[i] = v;
    end;

    if ImageButton then
        TextLabel.Parent = ImageButton;
    end;

    TextLabel.Size = UDim2.new(1, -12, 1, -2);
    TextLabel.Position = UDim2.fromOffset(6, 0);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.ZIndex = ImageButton.ZIndex + 2;
    ImageButton:GetPropertyChangedSignal("ZIndex"):Connect(function() -- Line: 344
        -- upvalues: TextLabel (copy), ImageButton (copy)
        TextLabel.ZIndex = ImageButton.ZIndex + 2;
    end);
    InventoryChrome.Shadow(TextLabel);

    return ImageButton, TextLabel;
end;

local function drawItemOrGem(p83: userdata, p84: number, p85: number?) -- Line: 351
    -- upvalues: BannerConfig (copy), AssetImages (copy), StarlightCharmsConfig (copy), petHero (copy), BattleHudSprites (copy), heroRect (copy), ItemAtlas (copy), ItemIcon (copy)
    for _, child in ipairs(p83:GetChildren()) do
        if child:IsA("ImageLabel") then
            child:Destroy();
        end;
    end;

    local v86 = p85 or 0.76;

    if p84 == BannerConfig.ITEM_GEMS then
        local v87 = {
            Name = "GemIcon",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(v86, v86),
            Image = AssetImages.Get("cash_icon_overlay.png"),
            ResampleMode = Enum.ResamplerMode.Pixelated,
            ZIndex = p83.ZIndex + 2
        };
        local ImageLabel = Instance.new("ImageLabel");

        for i, v in pairs(v87) do
            ImageLabel[i] = v;
        end;

        if p83 then
            ImageLabel.Parent = p83;
        end;

        return;
    end;

    local v88 = BannerConfig.CharmOf(p84);
    local v89;

    if v88 then
        v89 = StarlightCharmsConfig.Get(v88);
    else
        v89 = nil;
    end;

    if v89 then
        local CELL_W = StarlightCharmsConfig.CELL_W;
        local CELL_H = StarlightCharmsConfig.CELL_H;
        local v90 = {
            Name = "Charm",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(v86 * CELL_W / CELL_H, v86),
            Image = AssetImages.Get(StarlightCharmsConfig.SHEET),
            ImageRectOffset = Vector2.new(v89.col * CELL_W, v89.row * CELL_H),
            ImageRectSize = Vector2.new(CELL_W, CELL_H),
            ResampleMode = Enum.ResamplerMode.Pixelated,
            ZIndex = p83.ZIndex + 2
        };
        local ImageLabel = Instance.new("ImageLabel");

        for i, v in pairs(v90) do
            ImageLabel[i] = v;
        end;

        if p83 then
            ImageLabel.Parent = p83;
        end;

        return;
    end;

    local v91 = BannerConfig.PetMaterial(p84);
    local v92;

    if v91 then
        v92 = nil;
    else
        v92 = petHero(p84);
    end;

    if not (v91 or v92) then
        local v93 = ItemAtlas[p84];

        if v93 then
            ItemIcon.Draw(p83, v93, UDim2.fromScale(v86, v86), true);

            for _, child in ipairs(p83:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.ZIndex = p83.ZIndex + 2;
                end;
            end;
        end;

        return;
    end;

    local v94 = {
        BackgroundTransparency = 1,
        Name = v91 and "Material" or "Pet",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(v86, v86),
        ResampleMode = Enum.ResamplerMode.Pixelated,
        ZIndex = p83.ZIndex + 2
    };
    local ImageLabel = Instance.new("ImageLabel");

    for i, v in pairs(v94) do
        ImageLabel[i] = v;
    end;

    if p83 then
        ImageLabel.Parent = p83;
    end;

    if not v91 then
        if v92 then
            ImageLabel.Image = AssetImages.Get(v92.sheet);
            local v95, v96 = heroRect(v92, 0);
            ImageLabel.ImageRectOffset = v95;
            ImageLabel.ImageRectSize = v96;
        end;

        return;
    end;

    local Apply = BattleHudSprites.Apply;
    local REWARD = BattleHudSprites.REWARD;
    local v97;

    if v91.key == "seeds" then
        v97 = "seed_" .. tostring(v91.element);
    else
        v97 = v91.key;
    end;

    Apply(ImageLabel, REWARD[v97]);
end;

local function rarityStyle(p98: number) -- Line: 417
    -- upvalues: BannerConfig (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy)
    if p98 == BannerConfig.RARITY_5 then
        return 4, Color3_fromRGB_ret, Color3_fromRGB_ret5, "★★★★★";
    end;

    if p98 == BannerConfig.RARITY_4 then
        return 2, Color3.fromRGB(212, 150, 255), Color3_fromRGB_ret6, "★★★★";
    end;

    return 0, Color3_fromRGB_ret, Color3_fromRGB_ret7, "★★★";
end;

local function makeItemSlot(p99: userdata, p100: number, p101: number, p102: number, p103: number, p104: number) -- Line: 426
    -- upvalues: BannerConfig (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), AssetImages (copy), drawItemOrGem (copy), formatNumber (copy), InventoryChrome (copy), FONT_BODY (copy)
    local v105, v106, v107;

    if p102 == BannerConfig.RARITY_5 then
        v105 = Color3_fromRGB_ret;
        v106 = Color3_fromRGB_ret5;
        v107 = 4;
    elseif p102 == BannerConfig.RARITY_4 then
        v105 = Color3.fromRGB(212, 150, 255);
        v106 = Color3_fromRGB_ret6;
        v107 = 2;
    else
        v105 = Color3_fromRGB_ret;
        v106 = Color3_fromRGB_ret7;
        v107 = 0;
    end;

    local v108 = {
        BackgroundTransparency = 1,
        AutoButtonColor = true,
        Name = "Item_" .. p100,
        Size = UDim2.fromOffset(p103, p103),
        Image = AssetImages.Get("gui_itembox.png"),
        ImageColor3 = v105,
        ImageRectOffset = Vector2.new(v107 * 40, 0),
        ImageRectSize = Vector2.new(40, 40),
        ResampleMode = Enum.ResamplerMode.Pixelated,
        ZIndex = p104
    };
    local ImageButton = Instance.new("ImageButton");

    for i, v in pairs(v108) do
        ImageButton[i] = v;
    end;

    if p99 then
        ImageButton.Parent = p99;
    end;

    drawItemOrGem(ImageButton, p100, 0.72);

    if p101 > 1 then
        local v109 = formatNumber(p101);
        local math_round_ret = math.round(p103 * 0.24);
        local math_clamp_ret = math.clamp(math_round_ret, 10, 14);
        local v110 = {
            BackgroundTransparency = 1,
            RichText = false,
            TextStrokeTransparency = 1,
            FontFace = InventoryChrome.COUNT_FONT or FONT_BODY,
            TextSize = math_clamp_ret,
            TextColor3 = Color3_fromRGB_ret,
            Text = v109,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel = Instance.new("TextLabel");

        for i, v in pairs(v110) do
            TextLabel[i] = v;
        end;

        if ImageButton then
            TextLabel.Parent = ImageButton;
        end;

        TextLabel.AnchorPoint = Vector2.new(1, 1);
        TextLabel.Position = UDim2.new(1, -4, 1, -3);
        TextLabel.Size = UDim2.new(1, -6, 0, 14);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.ZIndex = p104 + 4;
        InventoryChrome.Shadow(TextLabel);
    end;

    if p102 == BannerConfig.RARITY_5 then
        local v111 = {
            Thickness = 1.5,
            Transparency = 0.25,
            Color = v106,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        };
        local UIStroke = Instance.new("UIStroke");

        for i, v in pairs(v111) do
            UIStroke[i] = v;
        end;

        if ImageButton then
            UIStroke.Parent = ImageButton;
        end;
    end;

    return ImageButton;
end;

local function moving() -- Line: 458
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function textLabel(p112: userdata, p113: string, p114: string, p115: number, p116, p117: number, p118: boolean?, p119: boolean?, p120: userdata?) -- Line: 464
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local v121 = {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 1,
        Name = p113,
        FontFace = p120 or FONT,
        TextSize = p115,
        TextColor3 = p116,
        RichText = p118 == true,
        Text = p114,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = p117
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v121) do
        TextLabel[i] = v;
    end;

    if p112 then
        TextLabel.Parent = p112;
    end;

    if p119 or p118 then
        if not p119 and p118 then
            TextLabel.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
            TextLabel.TextStrokeTransparency = 0.84;
        end;

        return TextLabel;
    end;

    InventoryChrome.Shadow(TextLabel);

    return TextLabel;
end;

local function crossMark(p122: userdata, p123: number) -- Line: 490
    -- upvalues: Color3_fromRGB_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local v124 = {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, -1, 0.5, -2),
            Size = UDim2.new(0.44, 0, 0, 4),
            Rotation = v,
            BackgroundColor3 = Color3_fromRGB_ret,
            ZIndex = p123
        };
        local Frame = Instance.new("Frame");

        for i, v2 in pairs(v124) do
            Frame[i] = v2;
        end;

        if p122 then
            Frame.Parent = p122;
        end;
    end;
end;

local function walletChip(p125: userdata, p126: string, p127: number, p128: number, p129: boolean) -- Line: 505
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret17 (copy), drawItemOrGem (copy), textLabel (copy), Color3_fromRGB_ret (copy), ACCENT (copy)
    local v130 = GameConsole.Box("ImageButton", p125, p126, Color3_fromRGB_ret17, 0);
    v130.ZIndex = p128;
    v130.Selectable = true;
    local ChatFill = v130:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = p128;
    end;

    GameConsole.Pressable(v130);
    local v131 = {
        Name = "Icon",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 9, 0.5, -1),
        Size = UDim2.fromOffset(20, 20),
        ZIndex = p128 + 1
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v131) do
        Frame[i] = v;
    end;

    if v130 then
        Frame.Parent = v130;
    end;

    drawItemOrGem(Frame, p127, 1);
    local v132 = textLabel(v130, "Amount", "0", 14, Color3_fromRGB_ret, p128 + 2);
    v132.Position = UDim2.fromOffset(34, 0);
    v132.Size = UDim2.new(1, p129 and -52 or -40, 1, -3);

    if p129 then
        local v133 = textLabel(v130, "Plus", "+", 18, ACCENT, p128 + 2);
        v133.AnchorPoint = Vector2.new(1, 0);
        v133.Position = UDim2.new(1, -11, 0, -1);
        v133.Size = UDim2.new(0, 12, 1, -3);
        v133.TextXAlignment = Enum.TextXAlignment.Right;
    end;

    return v130, Frame, v132;
end;

local function exploreButton(p134: userdata, p135: string, p136, p137: number) -- Line: 536
    -- upvalues: AssetImages (copy), InventoryChrome (copy), GameConsole (copy), textLabel (copy), FONT_BODY (copy), FONT (copy)
    local v138 = {
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Selectable = true,
        Name = p135,
        Image = AssetImages.Get("gui_box_upwhite.png"),
        ImageColor3 = InventoryChrome.ButtonTint(p136),
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(9, 9, 22, 22),
        ResampleMode = Enum.ResamplerMode.Pixelated,
        ZIndex = p137
    };
    local ImageButton = Instance.new("ImageButton");

    for i, v in pairs(v138) do
        ImageButton[i] = v;
    end;

    if p134 then
        ImageButton.Parent = p134;
    end;

    GameConsole.Pressable(ImageButton);
    local v139 = {
        Name = "Token",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 10, 0.5, -2),
        Size = UDim2.fromOffset(30, 30),
        ZIndex = p137 + 1
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v139) do
        Frame[i] = v;
    end;

    if ImageButton then
        Frame.Parent = ImageButton;
    end;

    local v140 = textLabel(ImageButton, "Main", "", 16, InventoryChrome.ButtonColors.Text, p137 + 2, false, false, InventoryChrome.FONT);
    v140.Position = UDim2.fromOffset(48, 2);
    v140.Size = UDim2.new(1, -56, 0.56, -2);
    v140.TextYAlignment = Enum.TextYAlignment.Bottom;
    local v141 = {
        Name = "Sub",
        BackgroundTransparency = 1,
        TextSize = 11,
        RichText = false,
        Text = "",
        TextStrokeTransparency = 1,
        FontFace = FONT_BODY or FONT,
        TextColor3 = InventoryChrome.ButtonColors.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = p137 + 2
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v141) do
        TextLabel[i] = v;
    end;

    if ImageButton then
        TextLabel.Parent = ImageButton;
    end;

    TextLabel.Position = UDim2.new(0, 48, 0.56, 0);
    TextLabel.Size = UDim2.new(1, -56, 0.44, -5);
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;

    return {
        btn = ImageButton,
        icon = Frame,
        main = v140,
        sub = TextLabel
    };
end;

local function buildUi(u142: userdata) -- Line: 569
    -- upvalues: u5 (ref), u4 (ref), Color3_fromRGB_ret16 (copy), textLabel (copy), Color3_fromRGB_ret3 (copy), FONT_SEMI (copy), Color3_fromRGB_ret (copy), FONT (copy), AssetImages (copy), Color3_fromRGB_ret23 (copy), GameConsole (copy), crossMark (copy), walletChip (copy), BannerConfig (copy), BannerFX (copy), WinterSeason (copy), Color3_fromRGB_ret24 (copy), Color3_fromRGB_ret22 (copy), FONT_BODY (copy), u14 (ref), u13 (ref), GameAudio (copy), u20 (ref), Color3_fromRGB_ret21 (copy), Color3_fromRGB_ret19 (copy), Color3_fromRGB_ret10 (copy), FONT_EXTRA (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret5 (copy), Players (copy), PlayerPolicy (copy), InventoryChrome (copy), Color3_fromRGB_ret25 (copy), FONT2 (copy), exploreButton (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret8 (copy), u22 (ref), GuiService (copy), DialogMotion (copy), u25 (ref), u1 (copy), u6 (ref), LocalPlayer (copy), formatNumber (copy), makeActionBtn (copy), u3 (ref), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret15 (copy), makeItemSlot (copy), u16 (copy), Color3_fromRGB_ret9 (copy), u19 (ref), GrowtopiaText (copy), itemPlainName (copy), Color3_fromRGB_ret2 (copy), itemDisplayName (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), u15 (ref), Color3_fromRGB_ret4 (copy), InventoryConfig (copy), drawItemOrGem (copy), u21 (ref), petHero (copy), StarlightCharmsConfig (copy), heroRect (copy), PetSprites (copy), TweenService (copy), u24 (ref), Color3_fromRGB_ret18 (copy), ACCENT (copy), PetBattleConfig (copy), u17 (ref), UserInputService (copy), u23 (ref), u18 (ref), RunService (copy), ContentProvider (copy)
    local v143;

    if u5 then
        local v144 = {
            Name = "BannerMenu",
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Visible = false,
            Size = UDim2.fromScale(1, 1)
        };
        v143 = Instance.new("Frame");

        for i, v in pairs(v144) do
            v143[i] = v;
        end;

        if u142 then
            v143.Parent = u142;
        end;
    else
        local v145 = {
            Name = "BannerMenu",
            DisplayOrder = 44,
            ResetOnSpawn = false,
            Enabled = false,
            ScreenInsets = Enum.ScreenInsets.None,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        };
        v143 = Instance.new("ScreenGui");

        for i, v in pairs(v145) do
            v143[i] = v;
        end;

        if u142 then
            v143.Parent = u142;
        end;
    end;

    u4 = v143;
    local v146 = {
        Name = "Stage",
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Active = true,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_fromRGB_ret16
    };
    local Frame = Instance.new("Frame");
    local v147 = v143;

    for i, v in pairs(v146) do
        Frame[i] = v;
    end;

    if v143 then
        Frame.Parent = v143;
    end;

    local v148 = {
        Name = "Safe",
        BackgroundTransparency = 1,
        ZIndex = 10,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame2 = Instance.new("Frame");
    local v149 = v147;

    for i, v in pairs(v148) do
        Frame2[i] = v;
    end;

    if v147 then
        Frame2.Parent = v147;
    end;

    local v150 = {
        Name = "Top",
        BackgroundTransparency = 1,
        ZIndex = 10,
        Size = UDim2.new(1, 0, 0, 44)
    };
    local Frame3 = Instance.new("Frame");

    for i, v in pairs(v150) do
        Frame3[i] = v;
    end;

    if Frame2 then
        Frame3.Parent = Frame2;
    end;

    local u151 = textLabel(Frame3, "Explore", "EXPLORE", 12, Color3_fromRGB_ret3, 11, false, false, FONT_SEMI);
    u151.Position = UDim2.fromOffset(0, 2);
    u151.Size = UDim2.new(0.5, 0, 0, 16);
    local u152 = textLabel(Frame3, "Banner", "", 18, Color3_fromRGB_ret, 11, false, false, FONT);
    u152.Position = UDim2.fromOffset(0, 17);
    u152.Size = UDim2.new(0.5, 0, 0, 24);
    local v153 = {
        Name = "Close",
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Selectable = true,
        ZIndex = 12,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(40, 40),
        Image = AssetImages.Get("gui_box_upwhite.png"),
        ImageColor3 = Color3_fromRGB_ret23,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(9, 9, 22, 22),
        ResampleMode = Enum.ResamplerMode.Pixelated
    };
    local ImageButton = Instance.new("ImageButton");

    for i, v in pairs(v153) do
        ImageButton[i] = v;
    end;

    if Frame3 then
        ImageButton.Parent = Frame3;
    end;

    GameConsole.Pressable(ImageButton);
    crossMark(ImageButton, 13);
    local v154 = {
        Name = "Wallet",
        BackgroundTransparency = 1,
        ZIndex = 11,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -48, 0.5, 0),
        Size = UDim2.new(0.5, -56, 0, 36)
    };
    local Frame4 = Instance.new("Frame");

    for i, v in pairs(v154) do
        Frame4[i] = v;
    end;

    if Frame3 then
        Frame4.Parent = Frame3;
    end;

    local v155 = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout = Instance.new("UIListLayout");

    for i, v in pairs(v155) do
        UIListLayout[i] = v;
    end;

    if Frame4 then
        UIListLayout.Parent = Frame4;
    end;

    local u156, _, u157 = walletChip(Frame4, "Lunarium", BannerConfig.ITEM_LUNARIUM, 11, true);
    u156.LayoutOrder = 2;
    local u158, u159, u160 = walletChip(Frame4, "Token", BannerConfig.ITEM_SPECIAL_TOKEN, 11, true);
    u158.LayoutOrder = 3;

    for _, v in ipairs({ u156, u158 }) do
        v.Size = UDim2.fromOffset(118, 36);
    end;

    local u365 = (function() -- Line: 679
        -- upvalues: BannerFX (ref), Color3_fromRGB_ret (ref), Frame (copy), AssetImages (ref), WinterSeason (ref)
        local u161 = BannerFX.NewStage();
        local Random_new_ret = Random.new();
        local Vector2_new_ret = Vector2.new(0.7, 0.42);
        local u162 = {};

        local function anchor(p163: userdata, p164: number) -- Line: 686
            -- upvalues: u162 (copy), Vector2_new_ret (ref)
            table.insert(u162, {
                obj = p163,
                dy = p164
            });
            p163.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + p164);
        end;

        local u165 = {};

        local function halo(p166: userdata) -- Line: 693
            -- upvalues: Color3_fromRGB_ret (ref), u165 (copy), u162 (copy), Vector2_new_ret (ref)
            local v167 = {
                Name = "Halo",
                BackgroundTransparency = 1,
                ZIndex = 4,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(0.8, 0.8)
            };
            local Frame5 = Instance.new("Frame");

            for i, v in pairs(v167) do
                Frame5[i] = v;
            end;

            if p166 then
                Frame5.Parent = p166;
            end;

            local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");

            for i, v in pairs({
                AspectRatio = 1
            }) do
                UIAspectRatioConstraint[i] = v;
            end;

            if Frame5 then
                UIAspectRatioConstraint.Parent = Frame5;
            end;

            for _, v in ipairs({ { 1, 0.92 }, { 0.68, 0.86 }, { 0.42, 0.76 } }) do
                local v168 = {
                    BorderSizePixel = 0,
                    ZIndex = 4,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(v[1], v[1]),
                    BackgroundColor3 = Color3_fromRGB_ret,
                    BackgroundTransparency = v[2]
                };
                local Frame6 = Instance.new("Frame");

                for i, v2 in pairs(v168) do
                    Frame6[i] = v2;
                end;

                if Frame5 then
                    Frame6.Parent = Frame5;
                end;

                local v169 = {
                    CornerRadius = UDim.new(0.5, 0)
                };
                local UICorner = Instance.new("UICorner");

                for i, v2 in pairs(v169) do
                    UICorner[i] = v2;
                end;

                if Frame6 then
                    UICorner.Parent = Frame6;
                end;

                table.insert(u165, Frame6);
            end;

            table.insert(u162, {
                dy = 0,
                obj = Frame5
            });
            Frame5.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + 0);
        end;

        local function scene(p170: string, p171, p172, p173) -- Line: 735
            -- upvalues: Color3_fromRGB_ret (ref), Frame (ref)
            local v174 = {
                BorderSizePixel = 0,
                Visible = false,
                ZIndex = 3,
                Name = p170,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3_fromRGB_ret
            };
            local v175 = Frame;
            local Frame5 = Instance.new("Frame");

            for i, v in pairs(v174) do
                Frame5[i] = v;
            end;

            if v175 then
                Frame5.Parent = v175;
            end;

            local v176 = {
                Rotation = 90,
                Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p171), ColorSequenceKeypoint.new(0.6, p172), ColorSequenceKeypoint.new(1, p173) })
            };
            local UIGradient = Instance.new("UIGradient");

            for i, v in pairs(v176) do
                UIGradient[i] = v;
            end;

            if Frame5 then
                UIGradient.Parent = Frame5;
            end;

            return Frame5;
        end;

        local u177 = scene("Aurora", Color3.fromRGB(8, 22, 46), Color3.fromRGB(22, 20, 58), Color3.fromRGB(8, 10, 26));
        BannerFX.Starfield(u161, u177, 45, Random_new_ret, 2);
        local v178 = {
            { Color3.fromRGB(90, 255, 190), Color3.fromRGB(80, 200, 255), Color3.fromRGB(190, 120, 255) },
            { Color3.fromRGB(120, 230, 255), Color3.fromRGB(110, 255, 170), Color3.fromRGB(255, 140, 220) }
        };
        local u179 = {};
        local u180 = {};

        local function mound(p181: userdata, p182: number, p183, p184: number) -- Line: 718
            for i, v in ipairs({ 0.36, 0.24, 0.12 }) do
                local v185 = {
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(p182, 0, 0, -(i - 1) * 6),
                    Size = UDim2.new(v, 0, 0, 6),
                    BackgroundColor3 = p183,
                    ZIndex = p184
                };
                local Frame5 = Instance.new("Frame");

                for i2, v2 in pairs(v185) do
                    Frame5[i2] = v2;
                end;

                if p181 then
                    Frame5.Parent = p181;
                end;
            end;
        end;

        local u186 = nil;
        local u187 = nil;
        local u188 = "";

        for i, v in ipairs(v178) do
            local v189 = {
                BackgroundTransparency = 0.45,
                BorderSizePixel = 0,
                ZIndex = 4,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.18 + i * 0.1),
                Size = UDim2.new(1, 0, 0, 70 - i * 18),
                BackgroundColor3 = Color3_fromRGB_ret
            };
            local Frame5 = Instance.new("Frame");
            local v190 = v;

            for i2, v2 in pairs(v189) do
                Frame5[i2] = v2;
            end;

            if u177 then
                Frame5.Parent = u177;
            end;

            local v191 = {
                Rotation = -8 + i * 5,
                Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v190[1]), ColorSequenceKeypoint.new(0.5, v190[2]), ColorSequenceKeypoint.new(1, v190[3]) }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.3, 0.6),
                    NumberSequenceKeypoint.new(0.6, 0.8),
                    NumberSequenceKeypoint.new(1, 1)
                })
            };
            local UIGradient = Instance.new("UIGradient");

            for i2, v2 in pairs(v191) do
                UIGradient[i2] = v2;
            end;

            if Frame5 then
                UIGradient.Parent = Frame5;
            end;

            table.insert(u179, UIGradient);
        end;

        u161.Add(function(p192: number) -- Line: 789
            -- upvalues: u177 (copy), u179 (copy)
            if not u177.Parent then
                return true;
            end;

            if not u177.Visible then
                return nil;
            end;

            for i, v in ipairs(u179) do
                v.Offset = Vector2.new(math.sin(p192 * 0.18 + i * 1.7) * 0.22, 0);
            end;

            return nil;
        end);
        halo(u177);
        u180.character = u177;
        local v193 = scene("Meadow", Color3.fromRGB(6, 12, 30), Color3.fromRGB(12, 20, 44), Color3.fromRGB(10, 26, 34));
        BannerFX.Starfield(u161, v193, 55, Random_new_ret, 4);

        for i, v in ipairs({
            { 0, 0.12, Color3.fromRGB(10, 30, 36) },
            { 0.35, 0.08, Color3.fromRGB(7, 22, 28) }
        }) do
            local v194 = {
                BorderSizePixel = 0,
                Name = "Hill" .. i,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(v[1], 1),
                Size = UDim2.fromScale(1, v[2]),
                BackgroundColor3 = v[3],
                ZIndex = 5 + i
            };
            local Frame5 = Instance.new("Frame");

            for i2, v2 in pairs(v194) do
                Frame5[i2] = v2;
            end;

            if v193 then
                Frame5.Parent = v193;
            end;

            mound(Frame5, 0.3, v[3], 5 + i);
        end;

        BannerFX.Fireflies(u161, v193, 26, Random_new_ret, 8);
        halo(v193);
        u180.limited = v193;
        local u195 = scene("Nebula", Color3.fromRGB(6, 14, 36), Color3.fromRGB(10, 26, 58), Color3.fromRGB(4, 8, 22));
        BannerFX.Starfield(u161, u195, 55, Random_new_ret, 5);
        local u196 = {};

        for i = 1, 12 do
            local v197 = {
                BorderSizePixel = 0,
                ZIndex = 6,
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.fromOffset(Random_new_ret:NextInteger(40, 120), Random_new_ret:NextInteger(1, 2) * 2),
                BackgroundColor3 = Color3.fromRGB(190, 230, 255)
            };
            local Frame5 = Instance.new("Frame");
            local _ = i;

            for i2, v in pairs(v197) do
                Frame5[i2] = v;
            end;

            if u195 then
                Frame5.Parent = u195;
            end;

            local v198 = {
                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
            };
            local UIGradient = Instance.new("UIGradient");

            for i2, v in pairs(v198) do
                UIGradient[i2] = v;
            end;

            if Frame5 then
                UIGradient.Parent = Frame5;
            end;

            local v199 = {
                f = Frame5,
                x = Random_new_ret:NextNumber(0, 1.2),
                y = Random_new_ret:NextNumber(0.05, 0.95),
                speed = Random_new_ret:NextNumber(0.12, 0.35)
            };
            table.insert(u196, v199);
        end;

        u161.Add(function(p200: number, p201: number) -- Line: 841
            -- upvalues: u195 (copy), u196 (copy), Random_new_ret (copy)
            if not u195.Parent then
                return true;
            end;

            if not u195.Visible then
                return nil;
            end;

            for _, v in ipairs(u196) do
                v.x = v.x - v.speed * p201;

                if v.x < -0.25 then
                    v.x = 1.05;
                    v.y = Random_new_ret:NextNumber(0.05, 0.95);
                end;

                v.f.Position = UDim2.fromScale(v.x, v.y);
            end;

            return nil;
        end);
        halo(u195);
        u180.standard = u195;
        local u202 = scene("GoldenHour", Color3.fromRGB(64, 36, 88), Color3.fromRGB(234, 126, 88), Color3.fromRGB(255, 204, 128));
        BannerFX.Starfield(u161, u202, 14, Random_new_ret, 4);
        local u203 = AssetImages.Get("sunpaw.png");

        local function sunCell(p204: string, p205: number, p206: number, p207: number, p208: number, p209: number, p210: number) -- Line: 862
            -- upvalues: u203 (copy), u202 (copy), u162 (copy), Vector2_new_ret (ref)
            local v211 = {
                BackgroundTransparency = 1,
                Name = p204,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.76, 0.52),
                Size = UDim2.fromScale(p208, p208),
                Image = u203,
                ImageRectOffset = Vector2.new(p205, p206),
                ImageRectSize = Vector2.new(p207, p207),
                ImageTransparency = p209,
                ResampleMode = Enum.ResamplerMode.Pixelated,
                ZIndex = p210
            };
            local v212 = u202;
            local ImageLabel = Instance.new("ImageLabel");

            for i, v in pairs(v211) do
                ImageLabel[i] = v;
            end;

            if v212 then
                ImageLabel.Parent = v212;
            end;

            local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");

            for i, v in pairs({
                AspectRatio = 1
            }) do
                UIAspectRatioConstraint[i] = v;
            end;

            if ImageLabel then
                UIAspectRatioConstraint.Parent = ImageLabel;
            end;

            table.insert(u162, {
                dy = 0.08,
                obj = ImageLabel
            });
            ImageLabel.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + 0.08);

            return ImageLabel;
        end;

        local v213 = {
            Name = "Sun",
            BackgroundTransparency = 1,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.76, 0.52),
            Size = UDim2.fromScale(1.1, 1.1)
        };
        local Frame5 = Instance.new("Frame");

        for i, v in pairs(v213) do
            Frame5[i] = v;
        end;

        if u202 then
            Frame5.Parent = u202;
        end;

        local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");

        for i, v in pairs({
            AspectRatio = 1
        }) do
            UIAspectRatioConstraint[i] = v;
        end;

        if Frame5 then
            UIAspectRatioConstraint.Parent = Frame5;
        end;

        table.insert(u162, {
            dy = 0.08,
            obj = Frame5
        });
        Frame5.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + 0.08);
        local UIScale = Instance.new("UIScale");

        for i, v in pairs({}) do
            UIScale[i] = v;
        end;

        if Frame5 then
            UIScale.Parent = Frame5;
        end;

        for _, v in ipairs({ { 1, 0.86 }, { 0.72, 0.78 }, { 0.46, 0.62 }, { 0.26, 0.35 } }) do
            local v214 = {
                BorderSizePixel = 0,
                ZIndex = 4,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(v[1], v[1]),
                BackgroundColor3 = Color3.fromRGB(255, 232, 170),
                BackgroundTransparency = v[2]
            };
            local Frame6 = Instance.new("Frame");

            for i, v2 in pairs(v214) do
                Frame6[i] = v2;
            end;

            if Frame5 then
                Frame6.Parent = Frame5;
            end;

            local v215 = {
                CornerRadius = UDim.new(0.5, 0)
            };
            local UICorner = Instance.new("UICorner");

            for i, v2 in pairs(v215) do
                UICorner[i] = v2;
            end;

            if Frame6 then
                UICorner.Parent = Frame6;
            end;
        end;

        local u216 = sunCell("SunBurst", 384, 128, 64, 0.9, 0.45, 5);

        for i, v in ipairs({
            { 0, 0.18, Color3.fromRGB(110, 48, 78) },
            { 0.38, 0.11, Color3.fromRGB(66, 28, 60) }
        }) do
            local v217 = {
                BorderSizePixel = 0,
                Name = "Hill" .. i,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(v[1], 1),
                Size = UDim2.fromScale(1, v[2]),
                BackgroundColor3 = v[3],
                ZIndex = 6 + i
            };
            local Frame6 = Instance.new("Frame");
            local v218 = i;

            for i2, v2 in pairs(v217) do
                Frame6[i2] = v2;
            end;

            if u202 then
                Frame6.Parent = u202;
            end;

            mound(Frame6, 0.18 * v218 + 0.17, v[3], 6 + v218);
        end;

        local u219 = {};

        for i = 1, 12 do
            local v220 = {
                Name = "Paw",
                BackgroundTransparency = 1,
                ZIndex = 9,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(24, 24),
                Rotation = Random_new_ret:NextInteger(-25, 25),
                Image = u203,
                ImageRectOffset = Vector2.new(448, 64),
                ImageRectSize = Vector2.new(8, 8)
            };
            local v221;

            if i % 3 == 0 then
                v221 = Color3.fromRGB(255, 240, 200);
            else
                v221 = Color3.fromRGB(255, 214, 140);
            end;

            v220.ImageColor3 = v221;
            v220.ResampleMode = Enum.ResamplerMode.Pixelated;
            local ImageLabel = Instance.new("ImageLabel");
            local _ = i;

            for i2, v in pairs(v220) do
                ImageLabel[i2] = v;
            end;

            if u202 then
                ImageLabel.Parent = u202;
            end;

            local v222 = {
                f = ImageLabel,
                x = Random_new_ret:NextNumber(0.3, 0.98),
                y = Random_new_ret:NextNumber(0.2, 1.05),
                speed = Random_new_ret:NextNumber(0.035, 0.07),
                phase = Random_new_ret:NextNumber(0, 6)
            };
            table.insert(u219, v222);
        end;

        local u223 = {};

        for i = 1, 9 do
            local v224 = {
                Name = "Sparkle",
                BackgroundTransparency = 1,
                ZIndex = 8,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(Random_new_ret:NextNumber(0.45, 0.98), Random_new_ret:NextNumber(0.06, 0.6)),
                Size = UDim2.fromOffset(Random_new_ret:NextInteger(2, 3) * 8, 0),
                Image = u203,
                ImageRectOffset = Vector2.new(456, 64),
                ImageRectSize = Vector2.new(8, 8),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel = Instance.new("ImageLabel");
            local _ = i;

            for i2, v in pairs(v224) do
                ImageLabel[i2] = v;
            end;

            if u202 then
                ImageLabel.Parent = u202;
            end;

            ImageLabel.Size = UDim2.fromOffset(ImageLabel.Size.X.Offset, ImageLabel.Size.X.Offset);
            local v225 = {
                x = 0,
                y = 0,
                f = ImageLabel,
                speed = Random_new_ret:NextNumber(1.2, 2.6),
                phase = Random_new_ret:NextNumber(0, 6)
            };
            table.insert(u223, v225);
        end;

        u161.Add(function(p226: number, p227: number) -- Line: 952
            -- upvalues: u202 (copy), u216 (copy), UIScale (copy), u219 (copy), Random_new_ret (copy), u223 (copy)
            if not u202.Parent then
                return true;
            end;

            if not u202.Visible then
                return nil;
            end;

            u216.Rotation = p226 * 5;
            UIScale.Scale = math.sin(p226 * 1.3) * 0.04 + 1;

            for _, v in ipairs(u219) do
                v.y = v.y - v.speed * p227;

                if v.y < 0.08 then
                    v.y = 1.05;
                    v.x = Random_new_ret:NextNumber(0.3, 0.98);
                end;

                v.f.Position = UDim2.fromScale(v.x + math.sin(p226 * 0.9 + v.phase) * 0.012, v.y);
                v.f.ImageTransparency = math.clamp(1 - (v.y - 0.08) * 2.2, 0.15, 1);
            end;

            for _, v in ipairs(u223) do
                local f = v.f;
                local math_sin_ret = math.sin(p226 * v.speed + v.phase);
                f.ImageTransparency = math.abs(math_sin_ret) * 0.85 + 0.15;
            end;

            return nil;
        end);
        u180.petsun = u202;
        local u228 = scene("MoonlitTide", Color3.fromRGB(6, 18, 40), Color3.fromRGB(12, 40, 72), Color3.fromRGB(10, 52, 84));
        BannerFX.Starfield(u161, u228, 32, Random_new_ret, 4);
        local v229 = AssetImages.Get("tidewhisker_otter.png");
        local u230 = WinterSeason.Aurora(u228, 4);
        local v231 = {
            Name = "Moon",
            BackgroundTransparency = 1,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.9, 0.9)
        };
        local Frame6 = Instance.new("Frame");

        for i, v in pairs(v231) do
            Frame6[i] = v;
        end;

        if u228 then
            Frame6.Parent = u228;
        end;

        local UIAspectRatioConstraint2 = Instance.new("UIAspectRatioConstraint");

        for i, v in pairs({
            AspectRatio = 1
        }) do
            UIAspectRatioConstraint2[i] = v;
        end;

        if Frame6 then
            UIAspectRatioConstraint2.Parent = Frame6;
        end;

        table.insert(u162, {
            dy = 0.02,
            obj = Frame6
        });
        Frame6.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + 0.02);
        local UIScale2 = Instance.new("UIScale");

        for i, v in pairs({}) do
            UIScale2[i] = v;
        end;

        if Frame6 then
            UIScale2.Parent = Frame6;
        end;

        for _, v in ipairs({ { 1, 0.92 }, { 0.66, 0.86 }, { 0.4, 0.74 }, { 0.22, 0.4 } }) do
            local v232 = {
                BorderSizePixel = 0,
                ZIndex = 4,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(v[1], v[1]),
                BackgroundColor3 = Color3.fromRGB(214, 240, 255),
                BackgroundTransparency = v[2]
            };
            local Frame7 = Instance.new("Frame");

            for i, v2 in pairs(v232) do
                Frame7[i] = v2;
            end;

            if Frame6 then
                Frame7.Parent = Frame6;
            end;

            local v233 = {
                CornerRadius = UDim.new(0.5, 0)
            };
            local UICorner = Instance.new("UICorner");

            for i, v2 in pairs(v233) do
                UICorner[i] = v2;
            end;

            if Frame7 then
                UICorner.Parent = Frame7;
            end;
        end;

        local v234 = {
            Name = "Sea",
            BorderSizePixel = 0,
            ZIndex = 6,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 0.26),
            BackgroundColor3 = Color3.fromRGB(13, 59, 92)
        };
        local Frame7 = Instance.new("Frame");

        for i, v in pairs(v234) do
            Frame7[i] = v;
        end;

        if u228 then
            Frame7.Parent = u228;
        end;

        local v235 = {
            Name = "Rim",
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
            ZIndex = 6,
            Size = UDim2.new(1, 0, 0, 4),
            BackgroundColor3 = Color3.fromRGB(72, 184, 208)
        };
        local Frame8 = Instance.new("Frame");

        for i, v in pairs(v235) do
            Frame8[i] = v;
        end;

        if Frame7 then
            Frame8.Parent = Frame7;
        end;

        for i, v in ipairs({ { 0.06, 0.2 }, { 0.62, 0.16 } }) do
            local v236 = {
                BorderSizePixel = 0,
                ZIndex = 7,
                Name = "Floe" .. i,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(v[1], 0, 0, 10 + i * 8),
                Size = UDim2.new(v[2], 0, 0, 14),
                BackgroundColor3 = Color3.fromRGB(220, 239, 255)
            };
            local Frame9 = Instance.new("Frame");

            for i2, v2 in pairs(v236) do
                Frame9[i2] = v2;
            end;

            if Frame7 then
                Frame9.Parent = Frame7;
            end;

            mound(Frame9, 0.45, Color3.fromRGB(220, 239, 255), 7);
            local v237 = {
                Name = "Shade",
                BorderSizePixel = 0,
                ZIndex = 7,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.new(1, 0, 0, 3),
                BackgroundColor3 = Color3.fromRGB(150, 200, 235)
            };
            local Frame10 = Instance.new("Frame");

            for i2, v2 in pairs(v237) do
                Frame10[i2] = v2;
            end;

            if Frame9 then
                Frame10.Parent = Frame9;
            end;
        end;

        local u238 = {};

        for i = 1, 10 do
            local v239 = {
                Name = "Shimmer",
                BorderSizePixel = 0,
                ZIndex = 7,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(Random_new_ret:NextInteger(3, 8) * 8, 2)
            };
            local v240;

            if i % 3 == 0 then
                v240 = Color3.fromRGB(214, 248, 255);
            else
                v240 = Color3.fromRGB(82, 214, 240);
            end;

            v239.BackgroundColor3 = v240;
            local Frame9 = Instance.new("Frame");
            local _ = i;

            for i2, v in pairs(v239) do
                Frame9[i2] = v;
            end;

            if Frame7 then
                Frame9.Parent = Frame7;
            end;

            local v241 = {
                f = Frame9,
                x = Random_new_ret:NextNumber(0, 1),
                speed = Random_new_ret:NextNumber(0.006, 0.02),
                phase = Random_new_ret:NextNumber(0, 6)
            };
            Frame9.Position = UDim2.fromScale(v241.x, Random_new_ret:NextNumber(0.22, 0.92));
            table.insert(u238, v241);
        end;

        local u242 = {};

        for i = 1, 12 do
            local v243 = i % 3 == 0;
            local v244 = {
                BackgroundTransparency = 1,
                ZIndex = 9,
                Name = v243 and "Paw" or "Pearl",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(v243 and 24 or 16, v243 and 24 or 16),
                Rotation = not v243 and 0 or Random_new_ret:NextInteger(-25, 25),
                Image = v229,
                ImageRectOffset = Vector2.new(v243 and 448 or 456, 64),
                ImageRectSize = Vector2.new(8, 8),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel = Instance.new("ImageLabel");
            local _ = i;

            for i2, v in pairs(v244) do
                ImageLabel[i2] = v;
            end;

            if u228 then
                ImageLabel.Parent = u228;
            end;

            local v245 = {
                f = ImageLabel,
                x = Random_new_ret:NextNumber(0.3, 0.98),
                y = Random_new_ret:NextNumber(0.2, 1.05),
                speed = Random_new_ret:NextNumber(0.03, 0.06),
                phase = Random_new_ret:NextNumber(0, 6)
            };
            table.insert(u242, v245);
        end;

        u161.Add(function(p246: number, p247: number) -- Line: 1075
            -- upvalues: u228 (copy), u230 (copy), UIScale2 (copy), u238 (copy), u242 (copy), Random_new_ret (copy)
            if not u228.Parent then
                return true;
            end;

            if not u228.Visible then
                return nil;
            end;

            u230(p246);
            UIScale2.Scale = math.sin(p246 * 0.9) * 0.03 + 1;

            for _, v in ipairs(u238) do
                v.x = v.x + v.speed * p247;

                if v.x > 1.08 then
                    v.x = -0.08;
                end;

                v.f.Position = UDim2.new(v.x, 0, v.f.Position.Y.Scale, 0);
                local f = v.f;
                local math_sin_ret = math.sin(p246 * 0.8 + v.phase);
                f.BackgroundTransparency = math.abs(math_sin_ret) * 0.7 + 0.2;
            end;

            for _, v in ipairs(u242) do
                v.y = v.y - v.speed * p247;

                if v.y < 0.08 then
                    v.y = 1.05;
                    v.x = Random_new_ret:NextNumber(0.3, 0.98);
                end;

                v.f.Position = UDim2.fromScale(v.x + math.sin(p246 * 0.8 + v.phase) * 0.014, v.y);
                v.f.ImageTransparency = math.clamp(1 - (v.y - 0.08) * 2.2, 0.15, 1);
            end;

            return nil;
        end);
        u180.pet = u228;
        local u248 = scene("StarfallOrigin", Color3.fromRGB(26, 12, 50), Color3.fromRGB(108, 34, 114), Color3.fromRGB(164, 54, 136));
        BannerFX.Starfield(u161, u248, 42, Random_new_ret, 4);
        local v249 = AssetImages.Get("banner_demiurge_fx.png");
        local v250 = {
            { Color3.fromRGB(255, 126, 200), Color3.fromRGB(218, 122, 255), Color3.fromRGB(122, 232, 255) },
            { Color3.fromRGB(130, 238, 255), Color3.fromRGB(255, 168, 224), Color3.fromRGB(255, 102, 184) }
        };
        local u251 = {};

        for i, v in ipairs(v250) do
            local v252 = {
                BackgroundTransparency = 0.66,
                BorderSizePixel = 0,
                ZIndex = 4,
                Name = "ElysiaAurora" .. i,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.54, 0.14 + i * 0.11),
                Size = UDim2.new(1.1, 0, 0, 96 - i * 20),
                BackgroundColor3 = Color3_fromRGB_ret
            };
            local Frame9 = Instance.new("Frame");
            local v253 = v;

            for i2, v2 in pairs(v252) do
                Frame9[i2] = v2;
            end;

            if u248 then
                Frame9.Parent = u248;
            end;

            local v254 = {
                Rotation = -7 + i * 5,
                Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v253[1]), ColorSequenceKeypoint.new(0.5, v253[2]), ColorSequenceKeypoint.new(1, v253[3]) }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.32, 0.62),
                    NumberSequenceKeypoint.new(0.68, 0.8),
                    NumberSequenceKeypoint.new(1, 1)
                })
            };
            local UIGradient = Instance.new("UIGradient");

            for i2, v2 in pairs(v254) do
                UIGradient[i2] = v2;
            end;

            if Frame9 then
                UIGradient.Parent = Frame9;
            end;

            table.insert(u251, UIGradient);
        end;

        local v255 = {
            Name = "ElysiaHalo",
            BackgroundTransparency = 1,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.92, 0.92)
        };
        local Frame9 = Instance.new("Frame");

        for i, v in pairs(v255) do
            Frame9[i] = v;
        end;

        if u248 then
            Frame9.Parent = u248;
        end;

        local UIAspectRatioConstraint3 = Instance.new("UIAspectRatioConstraint");

        for i, v in pairs({
            AspectRatio = 1
        }) do
            UIAspectRatioConstraint3[i] = v;
        end;

        if Frame9 then
            UIAspectRatioConstraint3.Parent = Frame9;
        end;

        table.insert(u162, {
            dy = 0,
            obj = Frame9
        });
        Frame9.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + 0);
        local UIScale3 = Instance.new("UIScale");

        for i, v in pairs({}) do
            UIScale3[i] = v;
        end;

        if Frame9 then
            UIScale3.Parent = Frame9;
        end;

        for _, v in ipairs({
            { 1, 0.9, Color3.fromRGB(255, 102, 186) },
            { 0.68, 0.82, Color3.fromRGB(255, 168, 224) },
            { 0.42, 0.72, Color3.fromRGB(168, 240, 255) },
            { 0.22, 0.52, Color3.fromRGB(255, 242, 252) }
        }) do
            local v256 = {
                BorderSizePixel = 0,
                ZIndex = 4,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(v[1], v[1]),
                BackgroundColor3 = v[3],
                BackgroundTransparency = v[2]
            };
            local Frame10 = Instance.new("Frame");

            for i, v2 in pairs(v256) do
                Frame10[i] = v2;
            end;

            if Frame9 then
                Frame10.Parent = Frame9;
            end;

            local v257 = {
                CornerRadius = UDim.new(0.5, 0)
            };
            local UICorner = Instance.new("UICorner");

            for i, v2 in pairs(v257) do
                UICorner[i] = v2;
            end;

            if Frame10 then
                UICorner.Parent = Frame10;
            end;
        end;

        local v258 = {
            Name = "HeartCrestHalo",
            BackgroundTransparency = 1,
            ImageTransparency = 0.08,
            ZIndex = 5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.7, 0.7),
            Image = v249,
            ImageRectOffset = Vector2.new(0, 0),
            ImageRectSize = Vector2.new(128, 116),
            ResampleMode = Enum.ResamplerMode.Pixelated
        };
        local ImageLabel = Instance.new("ImageLabel");

        for i, v in pairs(v258) do
            ImageLabel[i] = v;
        end;

        if u248 then
            ImageLabel.Parent = u248;
        end;

        local UIAspectRatioConstraint4 = Instance.new("UIAspectRatioConstraint");

        for i, v in pairs({
            AspectRatio = 1.103448275862069
        }) do
            UIAspectRatioConstraint4[i] = v;
        end;

        if ImageLabel then
            UIAspectRatioConstraint4.Parent = ImageLabel;
        end;

        table.insert(u162, {
            dy = -0.025,
            obj = ImageLabel
        });
        ImageLabel.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + -0.025);
        local v259 = {
            Name = "CrystalSpireHorizon",
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            ZIndex = 6,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 80)
        };
        local Frame10 = Instance.new("Frame");

        for i, v in pairs(v259) do
            Frame10[i] = v;
        end;

        if u248 then
            Frame10.Parent = u248;
        end;

        for i = 0, 7 do
            local v260 = {
                BackgroundTransparency = 1,
                ZIndex = 6,
                Name = "SpireTile" .. i,
                Position = UDim2.fromOffset(i * 336, 0),
                Size = UDim2.fromOffset(336, 80),
                Image = v249,
                ImageRectOffset = Vector2.new(0, 258),
                ImageRectSize = Vector2.new(168, 40),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel2 = Instance.new("ImageLabel");
            local _ = i;

            for i2, v in pairs(v260) do
                ImageLabel2[i2] = v;
            end;

            if Frame10 then
                ImageLabel2.Parent = Frame10;
            end;
        end;

        local v261 = { Color3.fromRGB(255, 118, 200), Color3.fromRGB(255, 178, 230), Color3.fromRGB(146, 240, 255) };
        local u262 = {};

        for i = 1, 10 do
            local v263 = Random_new_ret:NextInteger(36, 62);
            local v264 = {
                BackgroundTransparency = 1,
                ImageTransparency = 0.74,
                ZIndex = 4,
                Name = "BokehHeart" .. i,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(v263, v263),
                Image = v249,
                ImageRectOffset = Vector2.new(176, 264),
                ImageRectSize = Vector2.new(24, 24),
                ImageColor3 = v261[i % #v261 + 1],
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel2 = Instance.new("ImageLabel");
            local _ = i;

            for i2, v in pairs(v264) do
                ImageLabel2[i2] = v;
            end;

            if u248 then
                ImageLabel2.Parent = u248;
            end;

            local v265 = Random_new_ret:NextNumber(0.28, 0.98);
            local v266 = Random_new_ret:NextNumber(0.08, 0.96);
            ImageLabel2.Position = UDim2.fromScale(v265, v266);
            local v267 = {
                vx = 0,
                baseX = 176,
                cellW = 24,
                fps = 0,
                f = ImageLabel2,
                x = v265,
                y = v266,
                vy = Random_new_ret:NextNumber(0.018, 0.036),
                phase = Random_new_ret:NextNumber(0, 6.28),
                baseAlpha = Random_new_ret:NextNumber(0.68, 0.84)
            };
            table.insert(u262, v267);
        end;

        local u268 = {};

        for i = 1, 20 do
            local v269 = i % 3;
            local v270, v271, v272, v273, v274, v275;

            if v269 == 0 then
                v270 = 36;
                v271 = 0;
                v272 = 20;
                v273 = 6;
                v274 = 36;
                v275 = 20;
            elseif v269 == 1 then
                v270 = 32;
                v271 = 84;
                v272 = 18;
                v273 = 6;
                v274 = 32;
                v275 = 18;
            else
                v270 = 28;
                v271 = 160;
                v272 = 16;
                v273 = 7;
                v274 = 28;
                v275 = 16;
            end;

            local v276 = {
                BackgroundTransparency = 1,
                ZIndex = 8,
                Name = v269 == 0 and "CrystalHeart" or (v269 == 1 and "TwinHearts" or "CrystalPetal"),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(v274, v270),
                Image = v249,
                ImageRectOffset = Vector2.new(v271, 234),
                ImageRectSize = Vector2.new(v275, v272),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel2 = Instance.new("ImageLabel");
            local _ = i;

            for i2, v in pairs(v276) do
                ImageLabel2[i2] = v;
            end;

            if u248 then
                ImageLabel2.Parent = u248;
            end;

            local v277 = Random_new_ret:NextNumber(0.32, 0.98);
            local v278 = Random_new_ret:NextNumber(0.1, 0.98);
            ImageLabel2.Position = UDim2.fromScale(v277, v278);
            local v279 = {
                baseAlpha = 0.06,
                f = ImageLabel2,
                x = v277,
                y = v278,
                vx = v269 ~= 2 and 0 or Random_new_ret:NextNumber(-0.018, 0.018),
                vy = Random_new_ret:NextNumber(0.032, 0.068),
                phase = Random_new_ret:NextNumber(0, 6.28),
                baseX = v271,
                cellW = v275,
                fps = v273
            };
            table.insert(u268, v279);
        end;

        local u280 = {};

        for i = 1, 3 do
            local v281 = {
                Rotation = -11,
                BackgroundTransparency = 1,
                ImageTransparency = 0.12,
                ZIndex = 7,
                Name = "LoveArrow" .. i,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(104, 40),
                Image = v249,
                ImageRectOffset = Vector2.new(228, 234),
                ImageRectSize = Vector2.new(52, 20),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel2 = Instance.new("ImageLabel");
            local v282 = i;

            for i2, v in pairs(v281) do
                ImageLabel2[i2] = v;
            end;

            if u248 then
                ImageLabel2.Parent = u248;
            end;

            local v283 = (v282 - 1) * 0.28 + 0.36;
            local v284 = (v282 - 1) * 0.13 + 0.12;
            ImageLabel2.Position = UDim2.fromScale(v283, v284);
            local v285 = {
                vy = -0.028,
                baseX = 228,
                cellW = 52,
                fps = 10,
                baseAlpha = 0.1,
                f = ImageLabel2,
                x = v283,
                y = v284,
                vx = Random_new_ret:NextNumber(0.14, 0.21),
                phase = v282 * 2.1
            };
            table.insert(u280, v285);
        end;

        u161.Add(function(p286: number, p287: number) -- Line: 1310
            -- upvalues: u248 (copy), ImageLabel (copy), UIScale3 (copy), u251 (copy), u262 (copy), Random_new_ret (copy), u268 (copy), u280 (copy)
            if not u248.Parent then
                return true;
            end;

            if not u248.Visible then
                return nil;
            end;

            local v288 = math.floor(p286 * 8) % 8;
            ImageLabel.ImageRectOffset = Vector2.new(v288 % 4 * 128, math.floor(v288 / 4) * 116);
            UIScale3.Scale = math.sin(p286 * 1.3) * 0.04 + 1;

            for i, v in ipairs(u251) do
                v.Offset = Vector2.new(math.sin(p286 * 0.22 + i * 1.9) * 0.24, 0);
            end;

            for _, v in ipairs(u262) do
                v.y = v.y - v.vy * p287;

                if v.y < 0.04 then
                    v.y = 1.04;
                    v.x = Random_new_ret:NextNumber(0.28, 0.98);
                end;

                v.f.Position = UDim2.fromScale(v.x + math.sin(p286 * 0.7 + v.phase) * 0.015, v.y);
                local f = v.f;
                local v289 = v.baseAlpha + math.sin(p286 * 1.2 + v.phase) * 0.1;
                f.ImageTransparency = math.clamp(v289, 0.58, 0.94);
            end;

            for _, v in ipairs(u268) do
                v.y = v.y - v.vy * p287;
                v.x = v.x + v.vx * p287;

                if v.y < 0.05 or (v.x < 0.24 or v.x > 1.04) then
                    v.y = 1.04;
                    v.x = Random_new_ret:NextNumber(0.32, 0.98);
                end;

                local v290 = math.floor(p286 * v.fps + v.phase) % 4;
                v.f.ImageRectOffset = Vector2.new(v.baseX + v290 * v.cellW, 234);
                v.f.Position = UDim2.fromScale(v.x + math.sin(p286 * 1.15 + v.phase) * 0.016, v.y);
                local math_clamp_ret = math.clamp(1 - (v.y - 0.05) * 2.4, 0, 1);
                v.f.ImageTransparency = math.clamp(v.baseAlpha + math_clamp_ret, 0.04, 1);
            end;

            for _, v in ipairs(u280) do
                v.x = v.x + v.vx * p287;
                v.y = v.y + v.vy * p287;

                if v.x > 1.14 or v.y < 0.02 then
                    v.x = Random_new_ret:NextNumber(0.18, 0.34);
                    v.y = Random_new_ret:NextNumber(0.18, 0.48);
                end;

                local v291 = math.floor(p286 * v.fps + v.phase) % 4;
                v.f.ImageRectOffset = Vector2.new(v.baseX + v291 * v.cellW, 234);
                v.f.Position = UDim2.fromScale(v.x, v.y);
                local math_clamp_ret = math.clamp((v.x - 0.2) * 5, 0, 1);
                local math_clamp_ret2 = math.clamp((1.1 - v.x) * 5, 0, 1);
                local f = v.f;
                local v292 = 1 - math.min(math_clamp_ret, math_clamp_ret2) * 0.88;
                f.ImageTransparency = math.clamp(v292, 0.08, 1);
            end;

            return nil;
        end);
        u180.limiteddemiurge = u248;
        local u293 = scene("ScorchedHorizon", Color3.fromRGB(5, 16, 22), Color3.fromRGB(10, 38, 40), Color3.fromRGB(16, 56, 48));
        BannerFX.Starfield(u161, u293, 36, Random_new_ret, 4);
        local v294 = AssetImages.Get("banner_fyrefly_fx.png");
        local v295 = {
            Name = "CombustionHalo",
            BackgroundTransparency = 1,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.94, 0.94)
        };
        local Frame11 = Instance.new("Frame");

        for i, v in pairs(v295) do
            Frame11[i] = v;
        end;

        if u293 then
            Frame11.Parent = u293;
        end;

        local UIAspectRatioConstraint5 = Instance.new("UIAspectRatioConstraint");

        for i, v in pairs({
            AspectRatio = 1
        }) do
            UIAspectRatioConstraint5[i] = v;
        end;

        if Frame11 then
            UIAspectRatioConstraint5.Parent = Frame11;
        end;

        table.insert(u162, {
            dy = 0.01,
            obj = Frame11
        });
        Frame11.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + 0.01);
        local UIScale4 = Instance.new("UIScale");

        for i, v in pairs({}) do
            UIScale4[i] = v;
        end;

        if Frame11 then
            UIScale4.Parent = Frame11;
        end;

        for _, v in ipairs({
            { 1, 0.9, Color3.fromRGB(54, 224, 174) },
            { 0.68, 0.82, Color3.fromRGB(116, 240, 200) },
            { 0.42, 0.72, Color3.fromRGB(255, 214, 130) },
            { 0.2, 0.48, Color3.fromRGB(235, 255, 246) }
        }) do
            local v296 = {
                BorderSizePixel = 0,
                ZIndex = 4,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(v[1], v[1]),
                BackgroundColor3 = v[3],
                BackgroundTransparency = v[2]
            };
            local Frame12 = Instance.new("Frame");

            for i, v2 in pairs(v296) do
                Frame12[i] = v2;
            end;

            if Frame11 then
                Frame12.Parent = Frame11;
            end;

            local v297 = {
                CornerRadius = UDim.new(0.5, 0)
            };
            local UICorner = Instance.new("UICorner");

            for i, v2 in pairs(v297) do
                UICorner[i] = v2;
            end;

            if Frame12 then
                UICorner.Parent = Frame12;
            end;
        end;

        local v298 = {
            Name = "WingReactorSeal",
            BackgroundTransparency = 1,
            ImageTransparency = 0.08,
            ZIndex = 5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.73, 0.73),
            Image = v294,
            ImageRectOffset = Vector2.new(0, 0),
            ImageRectSize = Vector2.new(128, 112),
            ResampleMode = Enum.ResamplerMode.Pixelated
        };
        local ImageLabel2 = Instance.new("ImageLabel");

        for i, v in pairs(v298) do
            ImageLabel2[i] = v;
        end;

        if u293 then
            ImageLabel2.Parent = u293;
        end;

        local UIAspectRatioConstraint6 = Instance.new("UIAspectRatioConstraint");
        local u299 = ImageLabel2;

        for i, v in pairs({
            AspectRatio = 1.1428571428571428
        }) do
            UIAspectRatioConstraint6[i] = v;
        end;

        if ImageLabel2 then
            UIAspectRatioConstraint6.Parent = ImageLabel2;
        end;

        table.insert(u162, {
            dy = -0.015,
            obj = u299
        });
        u299.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + -0.015);
        local v300 = {
            Name = "ScorchedMagmaHorizon",
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            ZIndex = 6,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 68)
        };
        local Frame12 = Instance.new("Frame");

        for i, v in pairs(v300) do
            Frame12[i] = v;
        end;

        if u293 then
            Frame12.Parent = u293;
        end;

        local u301 = {};

        for i = 0, 8 do
            local v302 = {
                BackgroundTransparency = 1,
                ZIndex = 6,
                Name = "MagmaTile" .. i,
                Position = UDim2.fromOffset(i * 320, 0),
                Size = UDim2.fromOffset(320, 68),
                Image = v294,
                ImageRectOffset = Vector2.new(0, 262),
                ImageRectSize = Vector2.new(160, 34),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel3 = Instance.new("ImageLabel");
            local _ = i;

            for i2, v in pairs(v302) do
                ImageLabel3[i2] = v;
            end;

            if Frame12 then
                ImageLabel3.Parent = Frame12;
            end;

            table.insert(u301, ImageLabel3);
        end;

        local u303 = {};

        for i, v in ipairs({ {
                x = 0.44,
                w = 36,
                h = 48,
                ph = 0
            }, {
                x = 0.55,
                w = 44,
                h = 58,
                ph = 1.2
            }, {
                x = 0.66,
                w = 48,
                h = 64,
                ph = 2.5
            }, {
                x = 0.78,
                w = 44,
                h = 58,
                ph = 0.7
            }, {
                x = 0.89,
                w = 48,
                h = 64,
                ph = 1.9
            }, {
                x = 0.96,
                w = 36,
                h = 48,
                ph = 3.1
            } }) do
            local v304 = {
                BackgroundTransparency = 1,
                ImageTransparency = 0.14,
                ZIndex = 7,
                Name = "PlasmaFlame" .. i,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.new(v.x, 0, 1, -6),
                Size = UDim2.fromOffset(v.w, v.h),
                Image = v294,
                ImageRectOffset = Vector2.new(68, 226),
                ImageRectSize = Vector2.new(24, 32),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel3 = Instance.new("ImageLabel");

            for i2, v2 in pairs(v304) do
                ImageLabel3[i2] = v2;
            end;

            if u293 then
                ImageLabel3.Parent = u293;
            end;

            table.insert(u303, {
                f = ImageLabel3,
                ph = v.ph
            });
        end;

        local u305 = {};

        for i = 1, 14 do
            local v306 = i % 3 == 0;
            local v307 = v306 and 30 or 22;
            local v308 = {
                BackgroundTransparency = 1,
                ZIndex = 8,
                Name = v306 and "EmberWingMote" or "FireflyMote",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(v307, v307),
                Image = v294,
                ImageRectOffset = Vector2.new(0, 226),
                ImageRectSize = Vector2.new(16, 16),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel3 = Instance.new("ImageLabel");
            local _ = i;

            for i2, v in pairs(v308) do
                ImageLabel3[i2] = v;
            end;

            if u293 then
                ImageLabel3.Parent = u293;
            end;

            local v309 = Random_new_ret:NextNumber(0.28, 0.98);
            local v310 = Random_new_ret:NextNumber(0.14, 0.98);
            ImageLabel3.Position = UDim2.fromScale(v309, v310);
            local v311 = {
                vx = 0,
                f = ImageLabel3,
                x = v309,
                y = v310,
                vy = Random_new_ret:NextNumber(0.036, 0.072),
                phase = Random_new_ret:NextNumber(0, 6.28)
            };
            table.insert(u305, v311);
        end;

        local u312 = {};

        for i = 1, 3 do
            local v313 = {
                Rotation = 18,
                BackgroundTransparency = 1,
                ImageTransparency = 0.14,
                ZIndex = 7,
                Name = "MeteoricSlash" .. i,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(96, 40),
                Image = v294,
                ImageRectOffset = Vector2.new(168, 226),
                ImageRectSize = Vector2.new(48, 20),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel3 = Instance.new("ImageLabel");
            local v314 = i;

            for i2, v in pairs(v313) do
                ImageLabel3[i2] = v;
            end;

            if u293 then
                ImageLabel3.Parent = u293;
            end;

            local v315 = (v314 - 1) * 0.24 + 0.36;
            local v316 = (v314 - 1) * 0.14 + 0.1;
            ImageLabel3.Position = UDim2.fromScale(v315, v316);
            local v317 = {
                f = ImageLabel3,
                x = v315,
                y = v316,
                vx = Random_new_ret:NextNumber(0.18, 0.26),
                vy = Random_new_ret:NextNumber(0.055, 0.085),
                phase = v314 * 1.7
            };
            table.insert(u312, v317);
        end;

        u161.Add(function(p318: number, p319: number) -- Line: 1512
            -- upvalues: u293 (copy), u299 (ref), UIScale4 (copy), u301 (copy), u303 (copy), u305 (copy), Random_new_ret (copy), u312 (copy)
            if not u293.Parent then
                return true;
            end;

            if not u293.Visible then
                return nil;
            end;

            local v320 = math.floor(p318 * 8) % 8;
            u299.ImageRectOffset = Vector2.new(v320 % 4 * 128, math.floor(v320 / 4) * 112);
            UIScale4.Scale = math.sin(p318 * 1.2) * 0.04 + 1;
            local v321 = math.floor(p318 * 5) % 4;
            local Vector2_new_ret2 = Vector2.new(v321 % 2 * 164, math.floor(v321 / 2) * 36 + 262);

            for _, v in ipairs(u301) do
                v.ImageRectOffset = Vector2_new_ret2;
            end;

            for _, v in ipairs(u303) do
                local v322 = math.floor(p318 * 8 + v.ph) % 4;
                v.f.ImageRectOffset = Vector2.new(v322 * 24 + 68, 226);
            end;

            for _, v in ipairs(u305) do
                v.y = v.y - v.vy * p319;

                if v.y < 0.06 then
                    v.y = 1.04;
                    v.x = Random_new_ret:NextNumber(0.28, 0.98);
                end;

                local v323 = math.floor(p318 * 7 + v.phase) % 4;
                v.f.ImageRectOffset = Vector2.new(v323 * 16, 226);
                v.f.Position = UDim2.fromScale(v.x + math.sin(p318 * 1.1 + v.phase) * 0.016, v.y);
                v.f.ImageTransparency = math.clamp(1 - (v.y - 0.06) * 2.2, 0.08, 1);
            end;

            for _, v in ipairs(u312) do
                v.x = v.x + v.vx * p319;
                v.y = v.y + v.vy * p319;

                if v.x > 1.14 or v.y > 0.72 then
                    v.x = Random_new_ret:NextNumber(0.22, 0.44);
                    v.y = Random_new_ret:NextNumber(0.05, 0.24);
                end;

                local v324 = math.floor(p318 * 10 + v.phase) % 4;
                v.f.ImageRectOffset = Vector2.new(v324 * 48 + 168, 226);
                v.f.Position = UDim2.fromScale(v.x, v.y);
                local math_clamp_ret = math.clamp((v.x - 0.22) * 5, 0, 1);
                local math_clamp_ret2 = math.clamp((1.1 - v.x) * 5, 0, 1);
                local f = v.f;
                local v325 = 1 - math.min(math_clamp_ret, math_clamp_ret2) * 0.86;
                f.ImageTransparency = math.clamp(v325, 0.1, 1);
            end;

            return nil;
        end);
        u180.petfyrefly = u293;
        local u326 = scene("Moonlit", Color3.fromRGB(10, 16, 44), Color3.fromRGB(30, 40, 88), Color3.fromRGB(52, 70, 120));
        BannerFX.Starfield(u161, u326, 40, Random_new_ret, 4);
        local v327 = {
            Name = "Moon",
            BackgroundTransparency = 1,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.76, 0.48),
            Size = UDim2.fromScale(0.9, 0.9)
        };
        local Frame13 = Instance.new("Frame");

        for i, v in pairs(v327) do
            Frame13[i] = v;
        end;

        if u326 then
            Frame13.Parent = u326;
        end;

        local UIAspectRatioConstraint7 = Instance.new("UIAspectRatioConstraint");

        for i, v in pairs({
            AspectRatio = 1
        }) do
            UIAspectRatioConstraint7[i] = v;
        end;

        if Frame13 then
            UIAspectRatioConstraint7.Parent = Frame13;
        end;

        table.insert(u162, {
            dy = 0.04,
            obj = Frame13
        });
        Frame13.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + 0.04);
        local UIScale5 = Instance.new("UIScale");

        for i, v in pairs({}) do
            UIScale5[i] = v;
        end;

        if Frame13 then
            UIScale5.Parent = Frame13;
        end;

        for _, v in ipairs({ { 1, 0.9 }, { 0.66, 0.82 }, { 0.4, 0.66 }, { 0.22, 0.2 } }) do
            local v328 = {
                BorderSizePixel = 0,
                ZIndex = 4,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(v[1], v[1]),
                BackgroundColor3 = Color3.fromRGB(214, 230, 255),
                BackgroundTransparency = v[2]
            };
            local Frame14 = Instance.new("Frame");

            for i, v2 in pairs(v328) do
                Frame14[i] = v2;
            end;

            if Frame13 then
                Frame14.Parent = Frame13;
            end;

            local v329 = {
                CornerRadius = UDim.new(0.5, 0)
            };
            local UICorner = Instance.new("UICorner");

            for i, v2 in pairs(v329) do
                UICorner[i] = v2;
            end;

            if Frame14 then
                UICorner.Parent = Frame14;
            end;
        end;

        for i, v in ipairs({
            { 0, 0.18, Color3.fromRGB(34, 44, 86) },
            { 0.38, 0.11, Color3.fromRGB(20, 26, 58) }
        }) do
            local v330 = {
                BorderSizePixel = 0,
                Name = "Hill" .. i,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(v[1], 1),
                Size = UDim2.fromScale(1, v[2]),
                BackgroundColor3 = v[3],
                ZIndex = 6 + i
            };
            local Frame14 = Instance.new("Frame");
            local v331 = i;

            for i2, v2 in pairs(v330) do
                Frame14[i2] = v2;
            end;

            if u326 then
                Frame14.Parent = u326;
            end;

            mound(Frame14, 0.18 * v331 + 0.17, v[3], 6 + v331);
        end;

        local u332 = {};

        for i = 1, 10 do
            local v333 = {
                Name = "Paw",
                BackgroundTransparency = 1,
                ZIndex = 9,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(24, 24),
                Rotation = Random_new_ret:NextInteger(-25, 25),
                Image = u203,
                ImageRectOffset = Vector2.new(448, 64),
                ImageRectSize = Vector2.new(8, 8)
            };
            local v334;

            if i % 3 == 0 then
                v334 = Color3.fromRGB(236, 244, 255);
            else
                v334 = Color3.fromRGB(170, 200, 255);
            end;

            v333.ImageColor3 = v334;
            v333.ResampleMode = Enum.ResamplerMode.Pixelated;
            local ImageLabel3 = Instance.new("ImageLabel");
            local _ = i;

            for i2, v in pairs(v333) do
                ImageLabel3[i2] = v;
            end;

            if u326 then
                ImageLabel3.Parent = u326;
            end;

            local v335 = {
                f = ImageLabel3,
                x = Random_new_ret:NextNumber(0.3, 0.98),
                y = Random_new_ret:NextNumber(0.2, 1.05),
                speed = Random_new_ret:NextNumber(0.03, 0.06),
                phase = Random_new_ret:NextNumber(0, 6)
            };
            table.insert(u332, v335);
        end;

        local u336 = {};

        for i = 1, 10 do
            local v337 = Random_new_ret:NextInteger(2, 3) * 8;
            local v338 = {
                Name = "Twinkle",
                BackgroundTransparency = 1,
                ZIndex = 8,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(Random_new_ret:NextNumber(0.4, 0.98), Random_new_ret:NextNumber(0.05, 0.55)),
                Size = UDim2.fromOffset(v337, v337),
                Image = u203,
                ImageRectOffset = Vector2.new(456, 64),
                ImageRectSize = Vector2.new(8, 8),
                ImageColor3 = Color3.fromRGB(200, 222, 255),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel3 = Instance.new("ImageLabel");
            local _ = i;

            for i2, v in pairs(v338) do
                ImageLabel3[i2] = v;
            end;

            if u326 then
                ImageLabel3.Parent = u326;
            end;

            local v339 = {
                x = 0,
                y = 0,
                f = ImageLabel3,
                speed = Random_new_ret:NextNumber(1, 2.2),
                phase = Random_new_ret:NextNumber(0, 6)
            };
            table.insert(u336, v339);
        end;

        u161.Add(function(p340: number, p341: number) -- Line: 1631
            -- upvalues: u326 (copy), UIScale5 (copy), u332 (copy), Random_new_ret (copy), u336 (copy)
            if not u326.Parent then
                return true;
            end;

            if not u326.Visible then
                return nil;
            end;

            UIScale5.Scale = math.sin(p340 * 0.8) * 0.03 + 1;

            for _, v in ipairs(u332) do
                v.y = v.y - v.speed * p341;

                if v.y < 0.08 then
                    v.y = 1.05;
                    v.x = Random_new_ret:NextNumber(0.3, 0.98);
                end;

                v.f.Position = UDim2.fromScale(v.x + math.sin(p340 * 0.9 + v.phase) * 0.012, v.y);
                v.f.ImageTransparency = math.clamp(1 - (v.y - 0.08) * 2.2, 0.2, 1);
            end;

            for _, v in ipairs(u336) do
                local f = v.f;
                local math_sin_ret = math.sin(p340 * v.speed + v.phase);
                f.ImageTransparency = math.abs(math_sin_ret) * 0.9 + 0.1;
            end;

            return nil;
        end);
        u180.standardpet = u326;
        local u342 = scene("Dawn", Color3.fromRGB(58, 62, 130), Color3.fromRGB(226, 140, 158), Color3.fromRGB(255, 210, 150));
        BannerFX.Starfield(u161, u342, 12, Random_new_ret, 4);
        local v343 = {
            Name = "Sun",
            BackgroundTransparency = 1,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 1)
        };
        local Frame14 = Instance.new("Frame");

        for i, v in pairs(v343) do
            Frame14[i] = v;
        end;

        if u342 then
            Frame14.Parent = u342;
        end;

        local UIAspectRatioConstraint8 = Instance.new("UIAspectRatioConstraint");

        for i, v in pairs({
            AspectRatio = 1
        }) do
            UIAspectRatioConstraint8[i] = v;
        end;

        if Frame14 then
            UIAspectRatioConstraint8.Parent = Frame14;
        end;

        table.insert(u162, {
            dy = 0.06,
            obj = Frame14
        });
        Frame14.Position = UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y + 0.06);
        local UIScale6 = Instance.new("UIScale");

        for i, v in pairs({}) do
            UIScale6[i] = v;
        end;

        if Frame14 then
            UIScale6.Parent = Frame14;
        end;

        for _, v in ipairs({ { 1, 0.88 }, { 0.7, 0.8 }, { 0.44, 0.62 }, { 0.24, 0.3 } }) do
            local v344 = {
                BorderSizePixel = 0,
                ZIndex = 4,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(v[1], v[1]),
                BackgroundColor3 = Color3.fromRGB(255, 226, 160),
                BackgroundTransparency = v[2]
            };
            local Frame15 = Instance.new("Frame");

            for i, v2 in pairs(v344) do
                Frame15[i] = v2;
            end;

            if Frame14 then
                Frame15.Parent = Frame14;
            end;

            local v345 = {
                CornerRadius = UDim.new(0.5, 0)
            };
            local UICorner = Instance.new("UICorner");

            for i, v2 in pairs(v345) do
                UICorner[i] = v2;
            end;

            if Frame15 then
                UICorner.Parent = Frame15;
            end;
        end;

        for i, v in ipairs({
            { 0, 0.18, Color3.fromRGB(168, 96, 124) },
            { 0.38, 0.11, Color3.fromRGB(112, 62, 104) }
        }) do
            local v346 = {
                BorderSizePixel = 0,
                Name = "Hill" .. i,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(v[1], 1),
                Size = UDim2.fromScale(1, v[2]),
                BackgroundColor3 = v[3],
                ZIndex = 6 + i
            };
            local Frame15 = Instance.new("Frame");
            local v347 = i;

            for i2, v2 in pairs(v346) do
                Frame15[i2] = v2;
            end;

            if u342 then
                Frame15.Parent = u342;
            end;

            mound(Frame15, 0.18 * v347 + 0.17, v[3], 6 + v347);
        end;

        local u348 = {};

        for i = 1, 16 do
            local v349 = i % 4 == 0 and 6 or 4;
            local v350 = {
                Name = "Mote",
                BorderSizePixel = 0,
                ZIndex = 9,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(v349, v349)
            };
            local v351;

            if i % 3 == 0 then
                v351 = Color3.fromRGB(255, 246, 214);
            else
                v351 = Color3.fromRGB(255, 214, 120);
            end;

            v350.BackgroundColor3 = v351;
            local Frame15 = Instance.new("Frame");
            local _ = i;

            for i2, v in pairs(v350) do
                Frame15[i2] = v;
            end;

            if u342 then
                Frame15.Parent = u342;
            end;

            local v352 = {
                f = Frame15,
                x = Random_new_ret:NextNumber(0.3, 0.98),
                y = Random_new_ret:NextNumber(0.2, 1.05),
                speed = Random_new_ret:NextNumber(0.03, 0.065),
                phase = Random_new_ret:NextNumber(0, 6)
            };
            table.insert(u348, v352);
        end;

        u161.Add(function(p353: number, p354: number) -- Line: 1702
            -- upvalues: u342 (copy), UIScale6 (copy), u348 (copy), Random_new_ret (copy)
            if not u342.Parent then
                return true;
            end;

            if not u342.Visible then
                return nil;
            end;

            UIScale6.Scale = math.sin(p353 * 0.9) * 0.03 + 1;

            for _, v in ipairs(u348) do
                v.y = v.y - v.speed * p354;

                if v.y < 0.08 then
                    v.y = 1.05;
                    v.x = Random_new_ret:NextNumber(0.3, 0.98);
                end;

                local f = v.f;
                f.Position = UDim2.fromScale(v.x + math.sin(p353 * 0.8 + v.phase) * 0.01, v.y);
                local math_clamp_ret = math.clamp(1 - (v.y - 0.08) * 2.2, 0.1, 1);
                local math_sin_ret = math.sin(p353 * 1.7 + v.phase);
                f.BackgroundTransparency = math_clamp_ret * (math.abs(math_sin_ret) * 0.4 + 0.6);
            end;

            return nil;
        end);
        u180.charm = u342;

        return {
            show = function(p355: string, p356) -- Line: 1721, Name: show
                -- upvalues: u188 (ref), u299 (ref), u180 (copy), u186 (ref), u165 (copy), Color3_fromRGB_ret (ref), u187 (ref), BannerFX (ref), u161 (copy), Frame (ref), Vector2_new_ret (ref)
                if p355 ~= u188 then
                    u188 = p355;
                    local v357 = p355 == "limitedfirefly";
                    u299.ImageTransparency = v357 and 0.74 or 0.08;
                    local v358 = v357 and "petfyrefly" or p355;

                    for i, v in pairs(u180) do
                        v.Visible = i == v358;
                    end;
                end;

                if u186 ~= p356 then
                    u186 = p356;

                    for _, v in ipairs(u165) do
                        v.BackgroundColor3 = p356:Lerp(Color3_fromRGB_ret, 0.35);
                    end;

                    local v359 = u187;

                    if v359 then
                        v359.Destroy();
                    end;

                    local v360 = BannerFX.Rays(u161, Frame, UDim2.fromScale(Vector2_new_ret.X, Vector2_new_ret.Y), 190, p356, 12, 9);
                    v360.mask.GroupTransparency = 0.68;
                    u187 = v360;
                end;
            end,

            step = function(p361: number) -- Line: 1740, Name: step
                -- upvalues: u161 (copy)
                u161.Step(p361);
            end,

            center = function(p362: number, p363: number) -- Line: 1744, Name: center
                -- upvalues: Vector2_new_ret (ref), u162 (copy), u187 (ref)
                Vector2_new_ret = Vector2.new(p362, p363);

                for _, v in ipairs(u162) do
                    v.obj.Position = UDim2.fromScale(p362, p363 + v.dy);
                end;

                local v364 = u187;

                if v364 then
                    v364.mask.Position = UDim2.fromScale(p362, p363);
                end;
            end
        };
    end)();
    local v366 = {
        Name = "LeftShade",
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        ZIndex = 10,
        Size = UDim2.fromScale(0.62, 1),
        BackgroundColor3 = Color3_fromRGB_ret16
    };
    local Frame5 = Instance.new("Frame");

    for i, v in pairs(v366) do
        Frame5[i] = v;
    end;

    if Frame then
        Frame5.Parent = Frame;
    end;

    local v367 = {
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.6, 0.55), NumberSequenceKeypoint.new(1, 1) })
    };
    local UIGradient = Instance.new("UIGradient");

    for i, v in pairs(v367) do
        UIGradient[i] = v;
    end;

    if Frame5 then
        UIGradient.Parent = Frame5;
    end;

    local u368 = {
        railW = 188,
        railBtnH = 52,
        compact = false,
        cardW = 330,
        cardRoom = 320,
        railPos = UDim2.new(),
        cardPos = UDim2.new()
    };
    local v369 = {
        Name = "Rail",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 0,
        ZIndex = 11,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y
    };
    local ScrollingFrame = Instance.new("ScrollingFrame");
    local u370 = {};

    for i, v in pairs(v369) do
        ScrollingFrame[i] = v;
    end;

    if Frame2 then
        ScrollingFrame.Parent = Frame2;
    end;

    local v371 = {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout2 = Instance.new("UIListLayout");

    for i, v in pairs(v371) do
        UIListLayout2[i] = v;
    end;

    if ScrollingFrame then
        UIListLayout2.Parent = ScrollingFrame;
    end;

    local u372 = { {
            key = "pet",
            group = "PETS"
        }, {
            key = "charm",
            group = "PETS"
        }, {
            key = "standardpet",
            group = "PETS"
        }, {
            key = "limited",
            group = "ITEMS"
        }, {
            key = "character",
            group = "ITEMS"
        }, {
            key = "standard",
            group = "ITEMS"
        } };
    local u373 = {};
    local v374 = 0;
    local u375 = {};

    local function u376() -- Line: 1822
    end;

    for _, v in ipairs(u372) do
        local u377;

        if u373[v.group] then
            u377 = v;
        else
            v374 = v374 + 1;
            local v378 = {
                BackgroundTransparency = 1,
                ZIndex = 12,
                Name = "Group_" .. v.group,
                LayoutOrder = v374,
                Size = UDim2.new(1, 0, 0, 20)
            };
            local Frame6 = Instance.new("Frame");
            u377 = v;

            for i, v2 in pairs(v378) do
                Frame6[i] = v2;
            end;

            if ScrollingFrame then
                Frame6.Parent = ScrollingFrame;
            end;

            local v379 = textLabel(Frame6, "Caption", u377.group, 12, Color3_fromRGB_ret3, 13, false, false, FONT_SEMI);
            v379.Size = UDim2.new(1, 0, 1, -2);
            v379.TextYAlignment = Enum.TextYAlignment.Bottom;
            u373[u377.group] = Frame6;
        end;

        v374 = v374 + 1;
        local v380 = {
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            Selectable = true,
            ZIndex = 12,
            Name = "Banner_" .. u377.key,
            LayoutOrder = v374,
            Size = UDim2.fromOffset(188, 52),
            Image = AssetImages.Get("gui_box_upwhite.png"),
            ImageColor3 = Color3_fromRGB_ret23,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(9, 9, 22, 22),
            ResampleMode = Enum.ResamplerMode.Pixelated
        };
        local ImageButton2 = Instance.new("ImageButton");

        for i, v2 in pairs(v380) do
            ImageButton2[i] = v2;
        end;

        if ScrollingFrame then
            ImageButton2.Parent = ScrollingFrame;
        end;

        GameConsole.Pressable(ImageButton2);
        local v381 = {
            Name = "RailArt",
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 13,
            Position = UDim2.fromOffset(2, 2),
            Size = UDim2.new(1, -4, 1, -4),
            ScaleType = Enum.ScaleType.Crop,
            ResampleMode = Enum.ResamplerMode.Pixelated
        };
        local ImageLabel = Instance.new("ImageLabel");

        for i, v2 in pairs(v381) do
            ImageLabel[i] = v2;
        end;

        if ImageButton2 then
            ImageLabel.Parent = ImageButton2;
        end;

        local v382 = {
            CornerRadius = UDim.new(0, 3)
        };
        local UICorner = Instance.new("UICorner");

        for i, v2 in pairs(v382) do
            UICorner[i] = v2;
        end;

        if ImageLabel then
            UICorner.Parent = ImageLabel;
        end;

        local v383 = {
            Thickness = 1.5,
            Transparency = 0.1,
            Color = Color3_fromRGB_ret24,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        };
        local UIStroke = Instance.new("UIStroke");

        for i, v2 in pairs(v383) do
            UIStroke[i] = v2;
        end;

        if ImageLabel then
            UIStroke.Parent = ImageLabel;
        end;

        UIStroke.Enabled = false;
        local v384 = {
            Name = "Art",
            BorderSizePixel = 0,
            ZIndex = 14,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 7, 0.5, -2),
            Size = UDim2.fromOffset(36, 36),
            BackgroundColor3 = Color3_fromRGB_ret22
        };
        local Frame6 = Instance.new("Frame");

        for i, v2 in pairs(v384) do
            Frame6[i] = v2;
        end;

        if ImageButton2 then
            Frame6.Parent = ImageButton2;
        end;

        local v385 = {
            CornerRadius = UDim.new(0, 3)
        };
        local UICorner2 = Instance.new("UICorner");

        for i, v2 in pairs(v385) do
            UICorner2[i] = v2;
        end;

        if Frame6 then
            UICorner2.Parent = Frame6;
        end;

        local v386 = {
            Thickness = 1,
            Transparency = 0.25,
            Color = Color3_fromRGB_ret24,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        };
        local UIStroke2 = Instance.new("UIStroke");

        for i, v2 in pairs(v386) do
            UIStroke2[i] = v2;
        end;

        if Frame6 then
            UIStroke2.Parent = Frame6;
        end;

        UIStroke2.Enabled = false;
        local v387 = textLabel(ImageButton2, "Name", "", 14, Color3_fromRGB_ret, 16, false, false, FONT_SEMI);
        local v388 = {
            Name = "Sub",
            BackgroundTransparency = 1,
            TextSize = 11,
            RichText = false,
            Text = "",
            TextStrokeTransparency = 1,
            ZIndex = 16,
            FontFace = FONT_BODY or FONT,
            TextColor3 = Color3_fromRGB_ret3,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd
        };
        local TextLabel = Instance.new("TextLabel");

        for i, v2 in pairs(v388) do
            TextLabel[i] = v2;
        end;

        if ImageButton2 then
            TextLabel.Parent = ImageButton2;
        end;

        ImageButton2.Activated:Connect(function() -- Line: 1883
            -- upvalues: u14 (ref), u13 (ref), u377 (copy), GameAudio (ref), u20 (ref), u376 (ref)
            if u14 ~= nil or u13 == u377.key then
                return;
            end;

            u13 = u377.key;
            GameAudio.Play("TabSwitch");

            if u20 then
                u20();
            end;

            u376();
        end);
        u375[u377.key] = {
            artId = nil,
            key = u377.key,
            group = u377.group,
            btn = ImageButton2,
            artBg = ImageLabel,
            artStroke = UIStroke,
            art = Frame6,
            artIconStroke = UIStroke2,
            name = v387,
            sub = TextLabel
        };
    end;

    local u389 = GameConsole.Box("ImageLabel", Frame2, "Card", Color3_fromRGB_ret21, 0.1);
    local ChatFill = u389:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.Name = "Fill";
    end;

    u389.ZIndex = 11;
    u389.Size = UDim2.fromOffset(330, 300);
    local v390 = {
        Name = "Body",
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 12,
        Position = UDim2.fromOffset(19, 18),
        Size = UDim2.new(1, -41, 1, -38)
    };
    local Frame6 = Instance.new("Frame");

    for i, v in pairs(v390) do
        Frame6[i] = v;
    end;

    if u389 then
        Frame6.Parent = u389;
    end;

    local v391 = {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout3 = Instance.new("UIListLayout");

    for i, v in pairs(v391) do
        UIListLayout3[i] = v;
    end;

    if Frame6 then
        UIListLayout3.Parent = Frame6;
    end;

    local v392 = {
        Name = "Kind",
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        ZIndex = 13,
        Size = UDim2.fromOffset(0, 22),
        AutomaticSize = Enum.AutomaticSize.X,
        Image = AssetImages.Get("gui_box_upwhite.png"),
        ImageColor3 = Color3_fromRGB_ret19,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(9, 9, 22, 22),
        ResampleMode = Enum.ResamplerMode.Pixelated
    };
    local ImageLabel = Instance.new("ImageLabel");

    for i, v in pairs(v392) do
        ImageLabel[i] = v;
    end;

    if Frame6 then
        ImageLabel.Parent = Frame6;
    end;

    local v393 = {
        PaddingLeft = UDim.new(0, 9),
        PaddingRight = UDim.new(0, 9)
    };
    local UIPadding = Instance.new("UIPadding");

    for i, v in pairs(v393) do
        UIPadding[i] = v;
    end;

    if ImageLabel then
        UIPadding.Parent = ImageLabel;
    end;

    local v394 = {
        Name = "Caption",
        BackgroundTransparency = 1,
        TextSize = 11,
        RichText = false,
        Text = "",
        TextStrokeTransparency = 1,
        ZIndex = 14,
        FontFace = FONT_SEMI or FONT,
        TextColor3 = Color3_fromRGB_ret10,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v394) do
        TextLabel[i] = v;
    end;

    if ImageLabel then
        TextLabel.Parent = ImageLabel;
    end;

    TextLabel.Size = UDim2.new(0, 0, 1, -3);
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.TextTruncate = Enum.TextTruncate.None;
    local v395 = {
        Name = "TitleRow",
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        ZIndex = 13,
        Size = UDim2.new(1, 0, 0, 32)
    };
    local Frame7 = Instance.new("Frame");

    for i, v in pairs(v395) do
        Frame7[i] = v;
    end;

    if Frame6 then
        Frame7.Parent = Frame6;
    end;

    local u396 = textLabel(Frame7, "Title", "", 26, Color3_fromRGB_ret, 14, false, false, FONT_EXTRA);
    u396.Size = UDim2.fromScale(1, 1);
    local v397 = {
        Name = "TitleArt",
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 14,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(317, 68),
        ScaleType = Enum.ScaleType.Fit,
        ResampleMode = Enum.ResamplerMode.Pixelated
    };
    local ImageLabel2 = Instance.new("ImageLabel");

    for i, v in pairs(v397) do
        ImageLabel2[i] = v;
    end;

    if Frame7 then
        ImageLabel2.Parent = Frame7;
    end;

    local v398 = {
        Name = "Availability",
        BackgroundTransparency = 1,
        TextSize = 13,
        RichText = false,
        Text = "",
        TextStrokeTransparency = 1,
        ZIndex = 13,
        FontFace = FONT_MEDIUM or FONT,
        TextColor3 = Color3_fromRGB_ret3,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel2 = Instance.new("TextLabel");

    for i, v in pairs(v398) do
        TextLabel2[i] = v;
    end;

    if Frame6 then
        TextLabel2.Parent = Frame6;
    end;

    TextLabel2.LayoutOrder = 3;
    TextLabel2.Size = UDim2.new(1, 0, 0, 18);
    local v399 = {
        Name = "Rules",
        BackgroundTransparency = 1,
        TextSize = 13,
        RichText = true,
        Text = "",
        TextStrokeTransparency = 1,
        ZIndex = 13,
        FontFace = FONT_MEDIUM or FONT,
        TextColor3 = Color3_fromRGB_ret,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel3 = Instance.new("TextLabel");

    for i, v in pairs(v399) do
        TextLabel3[i] = v;
    end;

    if Frame6 then
        TextLabel3.Parent = Frame6;
    end;

    TextLabel3.LayoutOrder = 4;
    TextLabel3.Size = UDim2.new(1, 0, 0, 36);
    TextLabel3.TextWrapped = true;
    TextLabel3.TextTruncate = Enum.TextTruncate.None;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
    local v400 = {
        Name = "Drops",
        LayoutOrder = 5,
        BackgroundTransparency = 1,
        ZIndex = 13,
        Size = UDim2.new(1, 0, 0, 44)
    };
    local Frame8 = Instance.new("Frame");

    for i, v in pairs(v400) do
        Frame8[i] = v;
    end;

    if Frame6 then
        Frame8.Parent = Frame6;
    end;

    local v401 = {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout4 = Instance.new("UIListLayout");

    for i, v in pairs(v401) do
        UIListLayout4[i] = v;
    end;

    if Frame8 then
        UIListLayout4.Parent = Frame8;
    end;

    local v402 = {
        Name = "Pity",
        LayoutOrder = 6,
        BorderSizePixel = 0,
        ZIndex = 13,
        Size = UDim2.new(1, 0, 0, 58),
        BackgroundColor3 = Color3_fromRGB_ret22
    };
    local Frame9 = Instance.new("Frame");
    local u403 = {};

    for i, v in pairs(v402) do
        Frame9[i] = v;
    end;

    if Frame6 then
        Frame9.Parent = Frame6;
    end;

    u403.box = Frame9;
    local box = u403.box;
    local v404 = {
        CornerRadius = UDim.new(0, 3)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v404) do
        UICorner[i] = v;
    end;

    if box then
        UICorner.Parent = box;
    end;

    local box2 = u403.box;
    local v405 = {
        Name = "Count",
        BackgroundTransparency = 1,
        TextSize = 13,
        RichText = true,
        Text = "",
        TextStrokeTransparency = 1,
        ZIndex = 14,
        FontFace = FONT_BODY or FONT,
        TextColor3 = Color3_fromRGB_ret,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel4 = Instance.new("TextLabel");

    for i, v in pairs(v405) do
        TextLabel4[i] = v;
    end;

    if box2 then
        TextLabel4.Parent = box2;
    end;

    u403.count = TextLabel4;
    u403.count.Position = UDim2.fromOffset(8, 4);
    u403.count.Size = UDim2.new(0.55, -8, 0, 18);
    local box3 = u403.box;
    local v406 = {
        Name = "Mode",
        BackgroundTransparency = 1,
        TextSize = 12,
        RichText = true,
        Text = "",
        TextStrokeTransparency = 1,
        ZIndex = 14,
        FontFace = FONT_BODY or FONT,
        TextColor3 = Color3_fromRGB_ret19,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel5 = Instance.new("TextLabel");

    for i, v in pairs(v406) do
        TextLabel5[i] = v;
    end;

    if box3 then
        TextLabel5.Parent = box3;
    end;

    u403.mode = TextLabel5;
    u403.mode.AnchorPoint = Vector2.new(1, 0);
    u403.mode.Position = UDim2.new(1, -8, 0, 4);
    u403.mode.Size = UDim2.new(0.45, 0, 0, 18);
    u403.mode.TextXAlignment = Enum.TextXAlignment.Right;
    local v407 = {
        BorderSizePixel = 0,
        ZIndex = 14,
        Position = UDim2.fromOffset(8, 25),
        Size = UDim2.new(1, -16, 0, 6),
        BackgroundColor3 = Color3.fromRGB(6, 26, 36)
    };
    local box4 = u403.box;
    local Frame10 = Instance.new("Frame");

    for i, v in pairs(v407) do
        Frame10[i] = v;
    end;

    if box4 then
        Frame10.Parent = box4;
    end;

    u403.trough = Frame10;
    local v408 = {
        BorderSizePixel = 0,
        ZIndex = 15,
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = Color3_fromRGB_ret5
    };
    local trough = u403.trough;
    local Frame11 = Instance.new("Frame");

    for i, v in pairs(v408) do
        Frame11[i] = v;
    end;

    if trough then
        Frame11.Parent = trough;
    end;

    u403.fill = Frame11;
    local v409 = {
        BorderSizePixel = 0,
        ZIndex = 16,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(BannerConfig.SOFT_PITY / BannerConfig.MAX_PITY, 0.5),
        Size = UDim2.new(0, 2, 1, 6),
        BackgroundColor3 = Color3.fromRGB(255, 150, 90)
    };
    local trough2 = u403.trough;
    local Frame12 = Instance.new("Frame");

    for i, v in pairs(v409) do
        Frame12[i] = v;
    end;

    if trough2 then
        Frame12.Parent = trough2;
    end;

    u403.soft = Frame12;
    local box5 = u403.box;
    local v410 = {
        Name = "Next",
        BackgroundTransparency = 1,
        TextSize = 12,
        RichText = true,
        Text = "",
        TextStrokeTransparency = 1,
        ZIndex = 14,
        FontFace = FONT_MEDIUM or FONT,
        TextColor3 = Color3_fromRGB_ret3,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel6 = Instance.new("TextLabel");

    for i, v in pairs(v410) do
        TextLabel6[i] = v;
    end;

    if box5 then
        TextLabel6.Parent = box5;
    end;

    u403.next = TextLabel6;
    u403.next.Position = UDim2.fromOffset(8, 35);
    u403.next.Size = UDim2.new(1, -16, 0, 18);
    local v411 = {
        Name = "BindNotice",
        BackgroundTransparency = 1,
        TextSize = 11,
        RichText = false,
        Text = "",
        TextStrokeTransparency = 1,
        ZIndex = 13,
        FontFace = FONT_MEDIUM or FONT,
        TextColor3 = Color3.fromRGB(255, 224, 138),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel7 = Instance.new("TextLabel");

    for i, v in pairs(v411) do
        TextLabel7[i] = v;
    end;

    if Frame6 then
        TextLabel7.Parent = Frame6;
    end;

    TextLabel7.LayoutOrder = 7;
    TextLabel7.Size = UDim2.new(1, 0, 0, 14);
    TextLabel7.TextWrapped = true;
    TextLabel7.TextTruncate = Enum.TextTruncate.None;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel7.Visible = false;

    local function fitCard() -- Line: 2050
        -- upvalues: u368 (copy), TextLabel3 (copy), u5 (ref), Players (ref), PlayerPolicy (ref), TextLabel7 (copy), ImageLabel (copy), Frame7 (copy), TextLabel2 (copy), u403 (copy), Frame8 (copy), u389 (copy)
        local cardW = u368.cardW;
        TextLabel3.Size = UDim2.new(1, 0, 0, (math.max(18, TextLabel3.TextBounds.Y)));
        local v412;

        if u5 then
            v412 = nil;
        else
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                v412 = PlayerPolicy.IsPaidTradeRestricted(LocalPlayer2) and "5-star pulls are account-bound in your region." or nil;
            else
                v412 = nil;
            end;
        end;

        local v413 = v412 ~= nil;
        local v414 = 0;

        if v413 and v412 then
            TextLabel7.Text = v412;
            TextLabel7.Visible = true;
            v414 = math.max(14, TextLabel7.TextBounds.Y);
            TextLabel7.Size = UDim2.new(1, 0, 0, v414);
        else
            TextLabel7.Visible = false;
            TextLabel7.Size = UDim2.new(1, 0, 0, 0);
        end;

        local v415 = ImageLabel.Size.Y.Offset + Frame7.Size.Y.Offset + TextLabel2.Size.Y.Offset + TextLabel3.Size.Y.Offset + u403.box.Size.Y.Offset + 24 + (not v413 and 0 or v414 + 6);
        local v416 = v415 + Frame8.Size.Y.Offset + 6;
        local v417 = 38 + v416 <= u368.cardRoom;
        Frame8.Visible = v417;

        if not v417 then
            v416 = v415;
        end;

        if v413 and 38 + v416 > u368.cardRoom then
            TextLabel7.Visible = false;
            v416 = v416 - (v414 + 6);
        end;

        u389.Size = UDim2.fromOffset(cardW, (math.min(u368.cardRoom, 38 + v416)));
    end;

    TextLabel3:GetPropertyChangedSignal("TextBounds"):Connect(fitCard);
    TextLabel7:GetPropertyChangedSignal("TextBounds"):Connect(fitCard);
    local Frame13 = Instance.new("Frame");
    local u418 = {};

    for i, v in pairs({
        Name = "HeroArea",
        BackgroundTransparency = 1,
        ZIndex = 11
    }) do
        Frame13[i] = v;
    end;

    if Frame2 then
        Frame13.Parent = Frame2;
    end;

    u418.area = Frame13;
    local area = u418.area;
    local UIScale = Instance.new("UIScale");

    for i, v in pairs({}) do
        UIScale[i] = v;
    end;

    if area then
        UIScale.Parent = area;
    end;

    u418.scale = UIScale;
    local v419 = {
        Name = "HeroSlot",
        BackgroundTransparency = 1,
        ZIndex = 12,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.42),
        Size = UDim2.fromOffset(150, 150),
        Image = AssetImages.Get("gui_itembox.png"),
        ImageRectOffset = Vector2.new(160, 0),
        ImageRectSize = Vector2.new(40, 40),
        ImageColor3 = Color3.fromRGB(255, 214, 120),
        ResampleMode = Enum.ResamplerMode.Pixelated
    };
    local area2 = u418.area;
    local ImageLabel3 = Instance.new("ImageLabel");

    for i, v in pairs(v419) do
        ImageLabel3[i] = v;
    end;

    if area2 then
        ImageLabel3.Parent = area2;
    end;

    u418.slot = ImageLabel3;
    local v420 = {
        Name = "HeroIcon",
        BackgroundTransparency = 1,
        ZIndex = 13,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.86, 0.86)
    };
    local slot = u418.slot;
    local Frame14 = Instance.new("Frame");

    for i, v in pairs(v420) do
        Frame14[i] = v;
    end;

    if slot then
        Frame14.Parent = slot;
    end;

    local v421 = {
        Name = "HeroSprite",
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 13,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.42),
        Size = UDim2.fromOffset(180, 180),
        ResampleMode = Enum.ResamplerMode.Pixelated,
        ScaleType = Enum.ScaleType.Fit
    };
    local area3 = u418.area;
    local ImageLabel4 = Instance.new("ImageLabel");

    for i, v in pairs(v421) do
        ImageLabel4[i] = v;
    end;

    if area3 then
        ImageLabel4.Parent = area3;
    end;

    local v422 = {
        Name = "HeroGlow",
        BackgroundTransparency = 1,
        ImageTransparency = 0.15,
        Visible = false,
        ZIndex = 12,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = AssetImages.Get("sunpaw.png"),
        ImageRectOffset = Vector2.new(384, 64),
        ImageRectSize = Vector2.new(64, 64),
        ResampleMode = Enum.ResamplerMode.Pixelated
    };
    local area4 = u418.area;
    local ImageLabel5 = Instance.new("ImageLabel");

    for i, v in pairs(v422) do
        ImageLabel5[i] = v;
    end;

    if area4 then
        ImageLabel5.Parent = area4;
    end;

    u418.stars = BannerFX.StarRow(u418.area, 5, 3, Color3_fromRGB_ret5, 3, 13, false, true);
    u418.stars.AnchorPoint = Vector2.new(0.5, 0);
    local v423 = {
        Name = "NamePlate",
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        ZIndex = 13,
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromOffset(0, 28),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3_fromRGB_ret22
    };
    local area5 = u418.area;
    local Frame15 = Instance.new("Frame");
    local u424 = nil;
    local u425 = false;
    local u426 = 0;

    for i, v in pairs(v423) do
        Frame15[i] = v;
    end;

    if area5 then
        Frame15.Parent = area5;
    end;

    local v427 = {
        CornerRadius = UDim.new(0, 3)
    };
    local UICorner2 = Instance.new("UICorner");

    for i, v in pairs(v427) do
        UICorner2[i] = v;
    end;

    if Frame15 then
        UICorner2.Parent = Frame15;
    end;

    local v428 = {
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12)
    };
    local UIPadding2 = Instance.new("UIPadding");

    for i, v in pairs(v428) do
        UIPadding2[i] = v;
    end;

    if Frame15 then
        UIPadding2.Parent = Frame15;
    end;

    local u429 = textLabel(Frame15, "Caption", "", 18, Color3_fromRGB_ret5, 15);
    u429.Size = UDim2.new(0, 0, 1, -2);
    u429.AutomaticSize = Enum.AutomaticSize.X;
    u429.TextTruncate = Enum.TextTruncate.None;
    local v430 = {
        Name = "Chip",
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        ZIndex = 13,
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromOffset(0, 22),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3_fromRGB_ret22
    };
    local area6 = u418.area;
    local Frame16 = Instance.new("Frame");

    for i, v in pairs(v430) do
        Frame16[i] = v;
    end;

    if area6 then
        Frame16.Parent = area6;
    end;

    local v431 = {
        CornerRadius = UDim.new(0, 3)
    };
    local UICorner3 = Instance.new("UICorner");

    for i, v in pairs(v431) do
        UICorner3[i] = v;
    end;

    if Frame16 then
        UICorner3.Parent = Frame16;
    end;

    local v432 = {
        PaddingLeft = UDim.new(0, 9),
        PaddingRight = UDim.new(0, 9)
    };
    local UIPadding3 = Instance.new("UIPadding");

    for i, v in pairs(v432) do
        UIPadding3[i] = v;
    end;

    if Frame16 then
        UIPadding3.Parent = Frame16;
    end;

    local v433 = {
        Name = "Caption",
        BackgroundTransparency = 1,
        TextSize = 12,
        RichText = false,
        Text = "",
        TextStrokeTransparency = 1,
        ZIndex = 14,
        FontFace = FONT_MEDIUM or FONT,
        TextColor3 = Color3_fromRGB_ret,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel8 = Instance.new("TextLabel");

    for i, v in pairs(v433) do
        TextLabel8[i] = v;
    end;

    if Frame16 then
        TextLabel8.Parent = Frame16;
    end;

    TextLabel8.Size = UDim2.new(0, 0, 1, 0);
    TextLabel8.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel8.TextTruncate = Enum.TextTruncate.None;

    local function sizeHero() -- Line: 2179
        -- upvalues: u418 (copy), u424 (ref), u13 (ref), u425 (ref), ImageLabel4 (copy), ImageLabel5 (copy), u426 (ref), Frame15 (copy), Frame16 (copy), TextLabel8 (copy)
        local X = u418.area.AbsoluteSize.X;
        local Y = u418.area.AbsoluteSize.Y;

        if X < 20 or Y < 20 then
            return;
        end;

        local v434;

        if u424 == nil then
            v434 = false;
        else
            v434 = u13 == "pet" and true or u13 == "standardpet";
        end;

        local v435;

        if u425 then
            local math_min_ret = math.min(Y * 0.62, X * 0.6 / 0.75);
            local math_floor_ret = math.floor(math_min_ret);
            ImageLabel4.Size = UDim2.fromOffset(math.floor(math_floor_ret * 0.75), math_floor_ret);
            v435 = math.floor(math_floor_ret / 2) + 8;
        elseif v434 then
            local math_min_ret = math.min(X * 0.7, Y * 0.66);
            local math_floor_ret = math.floor(math_min_ret);
            ImageLabel4.Size = UDim2.fromOffset(math_floor_ret, math_floor_ret);
            ImageLabel5.Position = UDim2.new(0.5, 0, 0.42, (math.floor(math_floor_ret * 0.43)));
            ImageLabel5.Size = UDim2.fromOffset(math.floor(math_floor_ret * 0.95), (math.floor(math_floor_ret * 0.2)));
            v435 = math.floor(math_floor_ret * 0.5) + 2;
        elseif u424 and u424.reel then
            local math_min_ret = math.min(X * 0.9, Y * 0.8);
            local math_floor_ret = math.floor(math_min_ret);
            ImageLabel4.Size = UDim2.fromOffset(math_floor_ret, math_floor_ret);
            v435 = math.ceil(math_floor_ret * 0.45) + 6;
        elseif u424 == nil or u424.h <= u424.w then
            local math_min_ret = math.min(X * 0.36, Y * 0.42);
            local math_clamp_ret = math.clamp(math_min_ret, 84, 190);
            local math_floor_ret = math.floor(math_clamp_ret);
            u418.slot.Size = UDim2.fromOffset(math_floor_ret, math_floor_ret);
            ImageLabel4.Size = UDim2.fromOffset(math.floor(math_floor_ret * 1.25), (math.floor(math_floor_ret * 1.25)));
            v435 = math.floor(math_floor_ret / 2) + 10;
        else
            local v436 = u424.w / u424.h;
            local math_min_ret = math.min(Y * 0.6, X * 0.56 / v436);
            local math_floor_ret = math.floor(math_min_ret);
            ImageLabel4.Size = UDim2.fromOffset(math.floor(math_floor_ret * v436), math_floor_ret);
            v435 = math.floor(math_floor_ret / 2) + 8;
        end;

        u426 = not (u424 and u424.offsetX) and 0 or math.round(ImageLabel4.Size.X.Offset * u424.offsetX);
        ImageLabel4.Position = UDim2.new(0.5, u426, 0.42, 0);

        if v434 then
            v434 = ImageLabel4.Visible;
        end;

        ImageLabel5.Visible = v434;
        u418.stars.Position = UDim2.new(0.5, 0, 0.42, v435);
        Frame15.Position = UDim2.new(0.5, 0, 0.42, v435 + 22);
        Frame16.Position = UDim2.new(0.5, 0, 0.42, v435 + 54);
        local v437 = 0.42 * Y + v435;
        Frame15.Visible = v437 + 50 <= Y;
        local v438;

        if TextLabel8.Text == "" then
            v438 = false;
        else
            v438 = v437 + 78 <= Y;
        end;

        Frame16.Visible = v438;
    end;

    u418.area:GetPropertyChangedSignal("AbsoluteSize"):Connect(sizeHero);
    local v439 = {
        Name = "BottomBar",
        BackgroundTransparency = 1,
        ZIndex = 11,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 14, 1, -10),
        Size = UDim2.new(1, -28, 0, 54)
    };
    local Frame17 = Instance.new("Frame");

    for i, v in pairs(v439) do
        Frame17[i] = v;
    end;

    if Frame2 then
        Frame17.Parent = Frame2;
    end;

    local v440 = {
        BackgroundTransparency = 1,
        ZIndex = 11,
        Size = UDim2.new(0.5, 0, 1, 0)
    };
    local Frame18 = Instance.new("Frame");

    for i, v in pairs(v440) do
        Frame18[i] = v;
    end;

    if Frame17 then
        Frame18.Parent = Frame17;
    end;

    local v441 = {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout5 = Instance.new("UIListLayout");

    for i, v in pairs(v441) do
        UIListLayout5[i] = v;
    end;

    if Frame18 then
        UIListLayout5.Parent = Frame18;
    end;

    local function toolButton(p442: string, p443: string, p444, p445: number) -- Line: 2249
        -- upvalues: AssetImages (ref), InventoryChrome (ref), Frame18 (copy), GameConsole (ref), textLabel (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref)
        local v446 = {
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            Selectable = true,
            ZIndex = 12,
            Name = p442,
            LayoutOrder = p445,
            Size = UDim2.fromOffset(120, 42),
            Image = AssetImages.Get("gui_box_upwhite.png"),
            ImageColor3 = InventoryChrome.ButtonTint(p444),
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(9, 9, 22, 22),
            ResampleMode = Enum.ResamplerMode.Pixelated
        };
        local v447 = Frame18;
        local ImageButton2 = Instance.new("ImageButton");

        for i, v in pairs(v446) do
            ImageButton2[i] = v;
        end;

        if v447 then
            ImageButton2.Parent = v447;
        end;

        GameConsole.Pressable(ImageButton2);
        local v448 = textLabel(ImageButton2, "Caption", p443, 14, Color3_fromRGB_ret, 13, false, false, FONT_SEMI);
        v448.Position = UDim2.fromOffset(6, 0);
        v448.Size = UDim2.new(1, -12, 1, -4);
        v448.TextXAlignment = Enum.TextXAlignment.Center;

        return ImageButton2, v448;
    end;

    local u449 = toolButton("GalacticStore", "Galactic Store", Color3_fromRGB_ret25, 1);
    local u450 = toolButton("Details", "Details & Odds", Color3_fromRGB_ret25, 2);
    local u451 = toolButton("History", "History", Color3_fromRGB_ret25, 3);
    local u452, u453 = toolButton("Starlight", "Starlight (0/1)", Color3.fromRGB(96, 70, 150), 4);
    local u454, v455 = toolButton("HatExchange", "Hat Exchange", Color3.fromRGB(96, 70, 150), 4);
    v455.FontFace = FONT2;
    u454.Visible = false;
    local v456 = {
        BackgroundTransparency = 1,
        ZIndex = 11,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0.5, 0, 1, 0)
    };
    local Frame19 = Instance.new("Frame");

    for i, v in pairs(v456) do
        Frame19[i] = v;
    end;

    if Frame17 then
        Frame19.Parent = Frame17;
    end;

    local v457 = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout6 = Instance.new("UIListLayout");

    for i, v in pairs(v457) do
        UIListLayout6[i] = v;
    end;

    if Frame19 then
        UIListLayout6.Parent = Frame19;
    end;

    local u458 = exploreButton(Frame19, "Pull1", Color3_fromRGB_ret20, 12);
    u458.btn.LayoutOrder = 1;
    u458.btn.Size = UDim2.fromOffset(184, 50);
    local u459 = exploreButton(Frame19, "Pull10", Color3_fromRGB_ret14, 12);
    u459.btn.LayoutOrder = 2;
    u459.btn.Size = UDim2.fromOffset(194, 50);
    local btn = u458.btn;
    local btn2 = u459.btn;
    local v460 = {
        Name = "Fader",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 19,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(4, 10, 18)
    };
    local Frame20 = Instance.new("Frame");
    local v461 = v149;

    for i, v in pairs(v460) do
        Frame20[i] = v;
    end;

    if v149 then
        Frame20.Parent = v149;
    end;

    local v462 = {
        Name = "ModalShade",
        BackgroundTransparency = 0.4,
        Visible = false,
        Active = true,
        ZIndex = 20,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(10, 44, 60)
    };
    local Frame21 = Instance.new("Frame");
    local v463 = v461;

    for i, v in pairs(v462) do
        Frame21[i] = v;
    end;

    if v461 then
        Frame21.Parent = v461;
    end;

    local u464 = GameConsole.Box("ImageLabel", Frame21, "ModalCard", Color3_fromRGB_ret11, 0.04);
    local ChatFill2 = u464:FindFirstChild("ChatFill");

    if ChatFill2 then
        ChatFill2.Name = "Fill";
    end;

    u464.AnchorPoint = Vector2.new(0.5, 0.5);
    u464.Position = UDim2.fromScale(0.5, 0.5);
    u464.Size = UDim2.fromOffset(660, 440);
    u464.ZIndex = 21;
    local v465 = {
        BackgroundTransparency = 1,
        TextSize = 22,
        RichText = false,
        Text = "",
        TextStrokeTransparency = 1,
        FontFace = FONT or FONT_BODY,
        TextColor3 = Color3_fromRGB_ret5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    };
    local TextLabel9 = Instance.new("TextLabel");

    for i, v in pairs(v465) do
        TextLabel9[i] = v;
    end;

    if u464 then
        TextLabel9.Parent = u464;
    end;

    TextLabel9.Position = UDim2.fromOffset(18, 12);
    TextLabel9.Size = UDim2.new(1, -64, 0, 28);
    TextLabel9.ZIndex = 23;
    InventoryChrome.Shadow(TextLabel9);
    local v466 = {
        BackgroundTransparency = 1,
        ZIndex = 24,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -6, 0, 3),
        Size = UDim2.fromOffset(44, 44),
        Image = AssetImages.Get("cross.png"),
        ResampleMode = Enum.ResamplerMode.Pixelated
    };
    local ImageButton2 = Instance.new("ImageButton");

    for i, v in pairs(v466) do
        ImageButton2[i] = v;
    end;

    if u464 then
        ImageButton2.Parent = u464;
    end;

    local v467 = {
        Name = "ModalBody",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 6,
        ZIndex = 22,
        Position = UDim2.fromOffset(16, 46),
        Size = UDim2.new(1, -32, 1, -62),
        ScrollBarImageColor3 = Color3_fromRGB_ret3,
        CanvasSize = UDim2.fromOffset(0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y
    };
    local ScrollingFrame2 = Instance.new("ScrollingFrame");

    for i, v in pairs(v467) do
        ScrollingFrame2[i] = v;
    end;

    if u464 then
        ScrollingFrame2.Parent = u464;
    end;

    local v468 = {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout7 = Instance.new("UIListLayout");

    for i, v in pairs(v468) do
        UIListLayout7[i] = v;
    end;

    if ScrollingFrame2 then
        UIListLayout7.Parent = ScrollingFrame2;
    end;

    local v469 = {
        Name = "RevealOverlay",
        BackgroundTransparency = 0,
        Visible = false,
        Active = true,
        ClipsDescendants = true,
        ZIndex = 35,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_fromRGB_ret
    };
    local Frame22 = Instance.new("Frame");
    local v470 = v463;

    for i, v in pairs(v469) do
        Frame22[i] = v;
    end;

    if v463 then
        Frame22.Parent = v463;
    end;

    local v471 = {
        Rotation = 90,
        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 14, 36)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(14, 22, 48)), ColorSequenceKeypoint.new(1, Color3.fromRGB(4, 6, 14)) })
    };
    local UIGradient2 = Instance.new("UIGradient");

    for i, v in pairs(v471) do
        UIGradient2[i] = v;
    end;

    if Frame22 then
        UIGradient2.Parent = Frame22;
    end;

    local v472 = {
        Name = "Toast",
        BackgroundTransparency = 0.08,
        Visible = false,
        ZIndex = 50,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 10),
        Size = UDim2.fromOffset(360, 36),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3_fromRGB_ret12
    };
    local Frame23 = Instance.new("Frame");
    local u473 = v470;

    for i, v in pairs(v472) do
        Frame23[i] = v;
    end;

    if v470 then
        Frame23.Parent = v470;
    end;

    local v474 = {
        CornerRadius = UDim.new(0, 8)
    };
    local UICorner4 = Instance.new("UICorner");

    for i, v in pairs(v474) do
        UICorner4[i] = v;
    end;

    if Frame23 then
        UICorner4.Parent = Frame23;
    end;

    local v475 = {
        Thickness = 1.5,
        Transparency = 0.15,
        Color = Color3_fromRGB_ret8,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in pairs(v475) do
        UIStroke[i] = v;
    end;

    if Frame23 then
        UIStroke.Parent = Frame23;
    end;

    local v476 = {
        PaddingLeft = UDim.new(0, 14),
        PaddingRight = UDim.new(0, 14)
    };
    local UIPadding4 = Instance.new("UIPadding");

    for i, v in pairs(v476) do
        UIPadding4[i] = v;
    end;

    if Frame23 then
        UIPadding4.Parent = Frame23;
    end;

    local v477 = {
        BackgroundTransparency = 1,
        TextSize = 14,
        RichText = false,
        Text = "",
        TextStrokeTransparency = 1,
        FontFace = FONT_BODY or FONT_BODY,
        TextColor3 = Color3_fromRGB_ret,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    };
    local TextLabel10 = Instance.new("TextLabel");

    for i, v in pairs(v477) do
        TextLabel10[i] = v;
    end;

    if Frame23 then
        TextLabel10.Parent = Frame23;
    end;

    TextLabel10.Size = UDim2.fromOffset(0, 36);
    TextLabel10.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel10.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel10.ZIndex = 51;
    local u478 = 0;

    u22 = function(p479: string, p480) -- Line: 2411
        -- upvalues: u478 (ref), UIStroke (copy), TextLabel10 (copy), Frame23 (copy)
        u478 = u478 + 1;
        local u481 = u478;
        UIStroke.Color = p480;
        TextLabel10.TextColor3 = p480;
        TextLabel10.Text = p479;
        Frame23.Visible = true;
        task.delay(3.2, function() -- Line: 2418
            -- upvalues: u478 (ref), u481 (copy), Frame23 (ref)
            if u478 == u481 then
                Frame23.Visible = false;
            end;
        end);
    end;

    local u482 = 0;
    local u483 = false;
    local u484 = nil;

    local function clearModalBody() -- Line: 2430
        -- upvalues: ScrollingFrame2 (copy)
        for _, child in ipairs(ScrollingFrame2:GetChildren()) do
            if not child:IsA("UIListLayout") then
                child:Destroy();
            end;
        end;

        ScrollingFrame2.CanvasPosition = Vector2.zero;
    end;

    local function closeModal(p485: boolean?) -- Line: 2437
        -- upvalues: Frame21 (copy), u14 (ref), u483 (ref), u5 (ref), GuiService (ref), u454 (copy), u482 (ref), DialogMotion (ref), u464 (copy)
        if not (Frame21.Visible or (u14 ~= nil or u483)) then
            return;
        end;

        if u14 == "hatExchange" and (not u5 and (GuiService.SelectedObject and u454.Visible)) then
            GuiService.SelectedObject = u454;
        end;

        u482 = u482 + 1;
        local u486 = u482;
        u14 = nil;

        if p485 ~= true then
            if u483 then
                return;
            end;

            u483 = true;
            DialogMotion.Close(u464, {
                shade = Frame21
            }, function() -- Line: 2455
                -- upvalues: u486 (copy), u482 (ref), u483 (ref), Frame21 (ref)
                if u486 ~= u482 then
                    return;
                end;

                u483 = false;
                Frame21.Visible = false;
            end);

            return;
        end;

        u483 = false;
        DialogMotion.Stop(u464);
        u464.Visible = false;
        Frame21.Visible = false;
        Frame21.BackgroundTransparency = 0.4;
    end;

    u25 = closeModal;

    local function openInsufficientTip(u487: any, u488: number) -- Line: 2463
        -- upvalues: u5 (ref), Players (ref), PlayerPolicy (ref), u1 (ref), u482 (ref), u483 (ref), DialogMotion (ref), u464 (copy), u14 (ref), Frame21 (copy), u473 (ref), TextLabel9 (copy), clearModalBody (copy), u6 (ref), LocalPlayer (ref), BannerConfig (ref), ScrollingFrame2 (copy), formatNumber (ref), Color3_fromRGB_ret3 (ref), FONT_MEDIUM (ref), FONT_BODY (ref), makeActionBtn (ref), Color3_fromRGB_ret14 (ref), closeModal (copy), GameAudio (ref), u3 (ref), Color3_fromRGB_ret13 (ref), u484 (ref), Color3_fromRGB_ret15 (ref)
        local v489;

        if u5 then
            v489 = false;
        else
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                v489 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer2);
            else
                v489 = false;
            end;
        end;

        if v489 then
            u1.Close();

            return;
        end;

        u482 = u482 + 1;
        u483 = false;
        DialogMotion.Stop(u464);
        u14 = "tip";
        Frame21.Visible = true;
        u464.Visible = true;
        local v490;

        if u5 then
            v490 = nil;
        else
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                v490 = PlayerPolicy.IsPaidTradeRestricted(LocalPlayer2) and "5-star pulls are account-bound in your region." or nil;
            else
                v490 = nil;
            end;
        end;

        local math_max_ret = math.max(200, u473.AbsoluteSize.Y - 24);
        local math_min_ret = math.min(v490 and 274 or 230, math_max_ret);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_max_ret2 = math.max(280, u473.AbsoluteSize.X - 28);
        u464.Size = UDim2_fromOffset(math.min(460, math_max_ret2), math_min_ret);
        TextLabel9.Text = "Insufficient Exploration Tokens";
        clearModalBody();
        local v491 = u6;
        local v492;

        if v491 then
            v492 = v491();
        else
            local Attribute = LocalPlayer:GetAttribute(BannerConfig.ATTRIBUTE);
            local Decode = BannerConfig.Decode;

            if typeof(Attribute) ~= "string" then
                Attribute = nil;
            end;

            v492 = Decode(Attribute);
        end;

        local v493 = BannerConfig.UsesGalacticToken(u487) and "Galactic Tokens" or "Galactic Special Tokens";
        local v494;

        if u488 == 1 then
            v494 = BannerConfig.COST_1X;
        else
            v494 = BannerConfig.COST_10X;
        end;

        local v495 = ScrollingFrame2;
        local v496 = {
            BackgroundTransparency = 1,
            TextSize = 15,
            RichText = true,
            TextStrokeTransparency = 1,
            FontFace = FONT_MEDIUM or FONT_BODY,
            TextColor3 = Color3_fromRGB_ret3,
            Text = string.format("You do not have enough <font color=\"#ffd24a\">%s</font>.\nSpend <font color=\"#7ce8ff\">%s Lunarium</font> (you have <font color=\"#ffffff\">%s</font>) to Explore ×%d?", v493, formatNumber(v494), formatNumber(v492.lu), u488),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel11 = Instance.new("TextLabel");

        for i, v in pairs(v496) do
            TextLabel11[i] = v;
        end;

        if v495 then
            TextLabel11.Parent = v495;
        end;

        TextLabel11.LayoutOrder = 1;
        TextLabel11.Size = UDim2.new(1, -8, 0, 0);
        TextLabel11.AutomaticSize = Enum.AutomaticSize.Y;
        TextLabel11.TextWrapped = true;
        TextLabel11.ZIndex = 23;

        if v490 then
            local v497 = ScrollingFrame2;
            local v498 = {
                BackgroundTransparency = 1,
                TextSize = 12,
                RichText = false,
                TextStrokeTransparency = 1,
                FontFace = FONT_MEDIUM or FONT_BODY,
                TextColor3 = Color3.fromRGB(255, 224, 138),
                Text = v490,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel12 = Instance.new("TextLabel");

            for i, v in pairs(v498) do
                TextLabel12[i] = v;
            end;

            if v497 then
                TextLabel12.Parent = v497;
            end;

            TextLabel12.LayoutOrder = 2;
            TextLabel12.Size = UDim2.new(1, -8, 0, 0);
            TextLabel12.AutomaticSize = Enum.AutomaticSize.Y;
            TextLabel12.TextWrapped = true;
            TextLabel12.ZIndex = 23;
        end;

        local v499 = {
            LayoutOrder = 3,
            BackgroundTransparency = 1,
            ZIndex = 23,
            Size = UDim2.new(1, -8, 0, 44)
        };
        local v500 = ScrollingFrame2;
        local Frame24 = Instance.new("Frame");

        for i, v in pairs(v499) do
            Frame24[i] = v;
        end;

        if v500 then
            Frame24.Parent = v500;
        end;

        local v501 = {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 12)
        };
        local UIListLayout8 = Instance.new("UIListLayout");

        for i, v in pairs(v501) do
            UIListLayout8[i] = v;
        end;

        if Frame24 then
            UIListLayout8.Parent = Frame24;
        end;

        if v494 <= v492.lu then
            local v502 = makeActionBtn(Frame24, "ConfirmLun", string.format("Spend %s Lunarium", formatNumber(v494)), Color3_fromRGB_ret14, 14);
            v502.Size = UDim2.fromOffset(186, 40);
            v502.ZIndex = 24;
            v502.Activated:Connect(function() -- Line: 2521
                -- upvalues: u5 (ref), Players (ref), PlayerPolicy (ref), u1 (ref), closeModal (ref), GameAudio (ref), u3 (ref), u487 (copy), u488 (copy)
                local v503;

                if u5 then
                    v503 = false;
                else
                    local LocalPlayer2 = Players.LocalPlayer;

                    if LocalPlayer2 then
                        v503 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer2);
                    else
                        v503 = false;
                    end;
                end;

                if v503 then
                    u1.Close();

                    return;
                end;

                closeModal();
                GameAudio.Play("DialogConfirm");

                if u3 then
                    u3("Pull", u487, u488, true);
                end;
            end);
        else
            local v504 = makeActionBtn(Frame24, "GoStore", "Get Lunarium in Store", Color3_fromRGB_ret13, 14);
            v504.Size = UDim2.fromOffset(196, 40);
            v504.ZIndex = 24;
            v504.Activated:Connect(function() -- Line: 2534
                -- upvalues: u484 (ref)
                u484("store");
            end);
        end;

        local v505 = makeActionBtn(Frame24, "CancelTip", "Cancel", Color3_fromRGB_ret15, 14);
        v505.Size = UDim2.fromOffset(110, 40);
        v505.ZIndex = 24;
        v505.Activated:Connect(function() -- Line: 2542
            -- upvalues: GameAudio (ref), closeModal (ref)
            GameAudio.Play("DialogCancel");
            closeModal();
        end);
        DialogMotion.Open(u464, {
            shadeAlpha = 0.4,
            shade = Frame21
        });
    end;

    local function renderStoreModal() -- Line: 2549
        -- upvalues: u5 (ref), Players (ref), PlayerPolicy (ref), Frame21 (copy), u14 (ref), u483 (ref), GuiService (ref), u454 (copy), u482 (ref), DialogMotion (ref), u464 (copy), u1 (ref), u473 (ref), TextLabel9 (copy), clearModalBody (copy), u6 (ref), LocalPlayer (ref), BannerConfig (ref), Color3_fromRGB_ret12 (ref), ScrollingFrame2 (copy), formatNumber (ref), Color3_fromRGB_ret (ref), FONT_BODY (ref), Color3_fromRGB_ret5 (ref), FONT_SEMI (ref), makeItemSlot (ref), Color3_fromRGB_ret3 (ref), FONT_MEDIUM (ref), u16 (ref), makeActionBtn (ref), Color3_fromRGB_ret15 (ref), FONT2 (ref), Color3_fromRGB_ret14 (ref), GameAudio (ref), u22 (ref), Color3_fromRGB_ret9 (ref), u3 (ref)
        local v506;

        if u5 then
            v506 = false;
        else
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                v506 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer2);
            else
                v506 = false;
            end;
        end;

        if v506 then
            if Frame21.Visible or (u14 ~= nil or u483) then
                if u14 == "hatExchange" and (not u5 and (GuiService.SelectedObject and u454.Visible)) then
                    GuiService.SelectedObject = u454;
                end;

                u482 = u482 + 1;
                u14 = nil;
                u483 = false;
                DialogMotion.Stop(u464);
                u464.Visible = false;
                Frame21.Visible = false;
                Frame21.BackgroundTransparency = 0.4;
            end;

            u1.Close();

            return;
        end;

        if not DialogMotion.IsAnimating(u464) then
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_max_ret = math.max(280, u473.AbsoluteSize.X - 24);
            local math_min_ret = math.min(680, math_max_ret);
            local math_max_ret2 = math.max(240, u473.AbsoluteSize.Y - 24);
            u464.Size = UDim2_fromOffset(math_min_ret, (math.min(470, math_max_ret2)));
        end;

        TextLabel9.Text = "Galactic Store";
        clearModalBody();
        local v507 = u6;
        local v508;

        if v507 then
            v508 = v507();
        else
            local Attribute = LocalPlayer:GetAttribute(BannerConfig.ATTRIBUTE);
            local Decode = BannerConfig.Decode;

            if typeof(Attribute) ~= "string" then
                Attribute = nil;
            end;

            v508 = Decode(Attribute);
        end;

        local _, v509 = BannerConfig.CreditCycle(os.time());
        local v510 = (v509 - os.time()) / 86400;
        local math_floor_ret = math.floor(v510);
        local math_max_ret = math.max(0, math_floor_ret);
        local v511 = {
            LayoutOrder = 1,
            BackgroundTransparency = 0.2,
            ZIndex = 23,
            Size = UDim2.new(1, -4, 0, 34),
            BackgroundColor3 = Color3_fromRGB_ret12
        };
        local v512 = ScrollingFrame2;
        local Frame24 = Instance.new("Frame");

        for i, v in pairs(v511) do
            Frame24[i] = v;
        end;

        if v512 then
            Frame24.Parent = v512;
        end;

        local v513 = {
            CornerRadius = UDim.new(0, 6)
        };
        local UICorner5 = Instance.new("UICorner");

        for i, v in pairs(v513) do
            UICorner5[i] = v;
        end;

        if Frame24 then
            UICorner5.Parent = Frame24;
        end;

        local v514 = {
            BackgroundTransparency = 1,
            TextSize = 13,
            RichText = true,
            TextStrokeTransparency = 1,
            FontFace = FONT_BODY or FONT_BODY,
            TextColor3 = Color3_fromRGB_ret,
            Text = string.format("Balances:  <font color=\"#7ce8ff\">%s Lunarium</font>   •   <font color=\"#7ef8ff\">%s Aurora Shards</font>   •   <font color=\"#ffd268\">%s Explore Credits</font>", formatNumber(v508.lu), formatNumber(v508.au), formatNumber(v508.cr)),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel11 = Instance.new("TextLabel");

        for i, v in pairs(v514) do
            TextLabel11[i] = v;
        end;

        if Frame24 then
            TextLabel11.Parent = Frame24;
        end;

        TextLabel11.Position = UDim2.fromOffset(10, 0);
        TextLabel11.Size = UDim2.new(1, -20, 1, 0);
        TextLabel11.ZIndex = 24;
        local v515 = {};
        local v516 = {
            method = "lunarium_gst",
            section = "Lunarium Token Trade",
            title = "Galactic Special Token",
            costText = "160 Lunarium each",
            targetId = BannerConfig.ITEM_SPECIAL_TOKEN,
            maxBuy = math.floor(v508.lu / BannerConfig.STORE_LUNARIUM_PRICE)
        };
        local v517 = {
            method = "lunarium_gt",
            section = "Lunarium Token Trade",
            title = "Galactic Token",
            costText = "160 Lunarium each",
            targetId = BannerConfig.ITEM_GALACTIC_TOKEN,
            maxBuy = math.floor(v508.lu / BannerConfig.STORE_LUNARIUM_PRICE)
        };
        local v518 = {
            method = "aurora_gst",
            section = "Aurora Shard Exchange (Earned from 4★ Pulls)",
            title = "Galactic Special Token",
            costText = "20 Aurora Shards each",
            targetId = BannerConfig.ITEM_SPECIAL_TOKEN,
            maxBuy = math.floor(v508.au / BannerConfig.STORE_AURORA_PRICE)
        };
        local v519 = {
            method = "aurora_gt",
            section = "Aurora Shard Exchange (Earned from 4★ Pulls)",
            title = "Galactic Token",
            costText = "20 Aurora Shards each",
            targetId = BannerConfig.ITEM_GALACTIC_TOKEN,
            maxBuy = math.floor(v508.au / BannerConfig.STORE_AURORA_PRICE)
        };
        local v520 = {
            method = "credit_gst",
            costText = "75 Explore Credits each",
            section = string.format("Monthly Credit Exchange (Resets in %dd · Earned from 3★ Pulls)", math_max_ret),
            targetId = BannerConfig.ITEM_SPECIAL_TOKEN,
            title = string.format("Galactic Special Token (%d/5 bought)", v508.cbGst)
        };
        local v521 = BannerConfig.STORE_CREDIT_LIMIT - v508.cbGst;
        local math_floor_ret2 = math.floor(v508.cr / BannerConfig.STORE_CREDIT_PRICE);
        v520.maxBuy = math.min(v521, math_floor_ret2);
        local v522 = {
            method = "credit_gt",
            costText = "75 Explore Credits each",
            section = string.format("Monthly Credit Exchange (Resets in %dd · Earned from 3★ Pulls)", math_max_ret),
            targetId = BannerConfig.ITEM_GALACTIC_TOKEN,
            title = string.format("Galactic Token (%d/5 bought)", v508.cbGt)
        };
        local v523 = BannerConfig.STORE_CREDIT_LIMIT - v508.cbGt;
        local math_floor_ret3 = math.floor(v508.cr / BannerConfig.STORE_CREDIT_PRICE);
        v522.maxBuy = math.min(v523, math_floor_ret3);
        v515[1], v515[2], v515[3], v515[4], v515[5], v515[6] = v516, v517, v518, v519, v520, v522;
        local v524 = "";
        local v525 = 2;

        for _, v in ipairs(v515) do
            local u526;

            if v.section == v524 then
                u526 = v;
            else
                v524 = v.section;
                local v527 = ScrollingFrame2;
                local v528 = {
                    BackgroundTransparency = 1,
                    TextSize = 14,
                    RichText = false,
                    TextStrokeTransparency = 1,
                    FontFace = FONT_SEMI or FONT_BODY,
                    TextColor3 = Color3_fromRGB_ret5,
                    Text = v.section,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                };
                local TextLabel12 = Instance.new("TextLabel");
                u526 = v;

                for i, v2 in pairs(v528) do
                    TextLabel12[i] = v2;
                end;

                if v527 then
                    TextLabel12.Parent = v527;
                end;

                TextLabel12.LayoutOrder = v525;
                TextLabel12.Size = UDim2.new(1, -8, 0, 22);
                TextLabel12.ZIndex = 23;
                v525 = v525 + 1;
            end;

            local v529 = {
                BackgroundTransparency = 0.25,
                ZIndex = 23,
                LayoutOrder = v525,
                Size = UDim2.new(1, -6, 0, 52),
                BackgroundColor3 = Color3_fromRGB_ret12
            };
            local v530 = ScrollingFrame2;
            local Frame25 = Instance.new("Frame");

            for i, v2 in pairs(v529) do
                Frame25[i] = v2;
            end;

            if v530 then
                Frame25.Parent = v530;
            end;

            local v531 = {
                CornerRadius = UDim.new(0, 6)
            };
            local UICorner6 = Instance.new("UICorner");

            for i, v2 in pairs(v531) do
                UICorner6[i] = v2;
            end;

            if Frame25 then
                UICorner6.Parent = Frame25;
            end;

            v525 = v525 + 1;
            local v532 = makeItemSlot(Frame25, u526.targetId, 1, BannerConfig.RARITY_5, 40, 24);
            v532.AnchorPoint = Vector2.new(0, 0.5);
            v532.Position = UDim2.new(0, 8, 0.5, 0);
            v532.Active = false;
            local v533 = {
                BackgroundTransparency = 1,
                TextSize = 14,
                RichText = false,
                TextStrokeTransparency = 1,
                FontFace = FONT_SEMI or FONT_BODY,
                TextColor3 = Color3_fromRGB_ret,
                Text = u526.title,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel12 = Instance.new("TextLabel");

            for i, v2 in pairs(v533) do
                TextLabel12[i] = v2;
            end;

            if Frame25 then
                TextLabel12.Parent = Frame25;
            end;

            TextLabel12.Position = UDim2.fromOffset(56, 7);
            TextLabel12.Size = UDim2.new(0.45, 0, 0, 18);
            TextLabel12.ZIndex = 24;
            local v534 = {
                BackgroundTransparency = 1,
                TextSize = 12,
                RichText = false,
                TextStrokeTransparency = 1,
                FontFace = FONT_MEDIUM or FONT_BODY,
                TextColor3 = Color3_fromRGB_ret3,
                Text = u526.costText,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel13 = Instance.new("TextLabel");

            for i, v2 in pairs(v534) do
                TextLabel13[i] = v2;
            end;

            if Frame25 then
                TextLabel13.Parent = Frame25;
            end;

            TextLabel13.Position = UDim2.fromOffset(56, 26);
            TextLabel13.Size = UDim2.new(0.45, 0, 0, 16);
            TextLabel13.ZIndex = 24;
            local v535 = u16[u526.method] or 1;
            local math_max_ret2 = math.max(1, u526.maxBuy);
            local math_clamp_ret = math.clamp(v535, 1, math_max_ret2);
            u16[u526.method] = math_clamp_ret;
            local v536 = {
                BackgroundTransparency = 1,
                ZIndex = 24,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -8, 0.5, 0),
                Size = UDim2.fromOffset(230, 36)
            };
            local Frame26 = Instance.new("Frame");

            for i, v2 in pairs(v536) do
                Frame26[i] = v2;
            end;

            if Frame25 then
                Frame26.Parent = Frame25;
            end;

            local v537 = {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 4),
                SortOrder = Enum.SortOrder.LayoutOrder
            };
            local UIListLayout8 = Instance.new("UIListLayout");

            for i, v2 in pairs(v537) do
                UIListLayout8[i] = v2;
            end;

            if Frame26 then
                UIListLayout8.Parent = Frame26;
            end;

            local v538 = makeActionBtn(Frame26, "Minus", "-", Color3_fromRGB_ret15, 15);
            v538.LayoutOrder = 1;
            v538.Size = UDim2.fromOffset(30, 32);
            v538.ZIndex = 25;
            local v539 = {
                BackgroundTransparency = 1,
                TextSize = 14,
                RichText = false,
                TextStrokeTransparency = 1,
                FontFace = FONT2 or FONT_BODY,
                TextColor3 = Color3_fromRGB_ret,
                Text = tostring(math_clamp_ret),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel14 = Instance.new("TextLabel");

            for i, v2 in pairs(v539) do
                TextLabel14[i] = v2;
            end;

            if Frame26 then
                TextLabel14.Parent = Frame26;
            end;

            local u540 = TextLabel14;
            u540.LayoutOrder = 2;
            u540.Size = UDim2.fromOffset(34, 32);
            u540.TextXAlignment = Enum.TextXAlignment.Center;
            u540.ZIndex = 25;
            local v541 = makeActionBtn(Frame26, "Plus", "+", Color3_fromRGB_ret15, 15);
            v541.LayoutOrder = 3;
            v541.Size = UDim2.fromOffset(30, 32);
            v541.ZIndex = 25;
            local v542 = makeActionBtn(Frame26, "Max", "Max", Color3_fromRGB_ret15, 12);
            v542.LayoutOrder = 4;
            v542.Size = UDim2.fromOffset(42, 32);
            v542.ZIndex = 25;
            local v543;

            if u526.maxBuy >= 1 then
                v543 = Color3_fromRGB_ret14;
            else
                v543 = Color3.fromRGB(70, 80, 90);
            end;

            local v544 = makeActionBtn(Frame26, "Buy", "Exchange", v543, 13);
            v544.LayoutOrder = 5;
            v544.Size = UDim2.fromOffset(78, 32);
            v544.ZIndex = 25;

            local function setQty(p545: number) -- Line: 2725
                -- upvalues: math_clamp_ret (ref), u526 (copy), u16 (ref), u540 (ref)
                local math_max_ret3 = math.max(1, u526.maxBuy);
                math_clamp_ret = math.clamp(p545, 1, math_max_ret3);
                u16[u526.method] = math_clamp_ret;
                u540.Text = tostring(math_clamp_ret);
            end;

            v538.Activated:Connect(function() -- Line: 2730
                -- upvalues: GameAudio (ref), math_clamp_ret (ref), u526 (copy), u16 (ref), u540 (ref)
                GameAudio.Play("InventorySelect");
                local math_max_ret3 = math.max(1, u526.maxBuy);
                math_clamp_ret = math.clamp(math_clamp_ret - 1, 1, math_max_ret3);
                u16[u526.method] = math_clamp_ret;
                u540.Text = tostring(math_clamp_ret);
            end);
            v541.Activated:Connect(function() -- Line: 2731
                -- upvalues: GameAudio (ref), math_clamp_ret (ref), u526 (copy), u16 (ref), u540 (ref)
                GameAudio.Play("InventorySelect");
                local math_max_ret3 = math.max(1, u526.maxBuy);
                math_clamp_ret = math.clamp(math_clamp_ret + 1, 1, math_max_ret3);
                u16[u526.method] = math_clamp_ret;
                u540.Text = tostring(math_clamp_ret);
            end);
            v542.Activated:Connect(function() -- Line: 2732
                -- upvalues: GameAudio (ref), u526 (copy), math_clamp_ret (ref), u16 (ref), u540 (ref)
                GameAudio.Play("InventorySelect");
                local math_max_ret3 = math.max(1, u526.maxBuy);
                local math_max_ret4 = math.max(1, u526.maxBuy);
                math_clamp_ret = math.clamp(math_max_ret3, 1, math_max_ret4);
                u16[u526.method] = math_clamp_ret;
                u540.Text = tostring(math_clamp_ret);
            end);
            v544.Activated:Connect(function() -- Line: 2733
                -- upvalues: u5 (ref), Players (ref), PlayerPolicy (ref), Frame21 (ref), u14 (ref), u483 (ref), GuiService (ref), u454 (ref), u482 (ref), DialogMotion (ref), u464 (ref), u1 (ref), u526 (copy), GameAudio (ref), u22 (ref), Color3_fromRGB_ret9 (ref), u3 (ref), math_clamp_ret (ref)
                local v546;

                if u5 then
                    v546 = false;
                else
                    local LocalPlayer2 = Players.LocalPlayer;

                    if LocalPlayer2 then
                        v546 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer2);
                    else
                        v546 = false;
                    end;
                end;

                if v546 then
                    if Frame21.Visible or (u14 ~= nil or u483) then
                        if u14 == "hatExchange" and (not u5 and (GuiService.SelectedObject and u454.Visible)) then
                            GuiService.SelectedObject = u454;
                        end;

                        u482 = u482 + 1;
                        u14 = nil;
                        u483 = false;
                        DialogMotion.Stop(u464);
                        u464.Visible = false;
                        Frame21.Visible = false;
                        Frame21.BackgroundTransparency = 0.4;
                    end;

                    u1.Close();

                    return;
                end;

                if u526.maxBuy < 1 then
                    GameAudio.Play("TradeError");

                    if u22 then
                        u22("Insufficient balance or monthly limit reached.", Color3_fromRGB_ret9);
                    end;

                    return;
                end;

                GameAudio.Play("DialogConfirm");

                if u3 then
                    u3("Exchange", u526.method, math_clamp_ret);
                end;
            end);
        end;
    end;

    local function renderDetailsModal() -- Line: 2750
        -- upvalues: DialogMotion (ref), u464 (copy), u473 (ref), BannerConfig (ref), u13 (ref), u6 (ref), LocalPlayer (ref), TextLabel9 (copy), u19 (ref), clearModalBody (copy), ScrollingFrame2 (copy), formatNumber (ref), Color3_fromRGB_ret3 (ref), FONT_BODY (ref), GrowtopiaText (ref), itemPlainName (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref), Color3_fromRGB_ret2 (ref), FONT_MEDIUM (ref), u5 (ref), Players (ref), PlayerPolicy (ref), Color3_fromRGB_ret12 (ref), makeItemSlot (ref), itemDisplayName (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret7 (ref)
        if not DialogMotion.IsAnimating(u464) then
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_max_ret = math.max(280, u473.AbsoluteSize.X - 24);
            local math_min_ret = math.min(680, math_max_ret);
            local math_max_ret2 = math.max(240, u473.AbsoluteSize.Y - 24);
            u464.Size = UDim2_fromOffset(math_min_ret, (math.min(470, math_max_ret2)));
        end;

        local v547 = BannerConfig.INDEX_BY_KEY[u13];
        local v548 = u6;
        local v549;

        if v548 then
            v549 = v548();
        else
            local Attribute = LocalPlayer:GetAttribute(BannerConfig.ATTRIBUTE);
            local Decode = BannerConfig.Decode;

            if typeof(Attribute) ~= "string" then
                Attribute = nil;
            end;

            v549 = Decode(Attribute);
        end;

        local v550 = BannerConfig.PityOf(u13);
        local v551 = BannerConfig.Consolidated(v550);
        TextLabel9.Text = u13 == "character" and "Character Banner Details" or (u13 == "limited" and "Limited Item Banner Details" or (u13 == "pet" and "Pet Banner Details" or (u13 == "standardpet" and "Standard Pets Details" or (u13 == "charm" and "Charm Banner Details" or "Celestial Voyage Details"))));
        local v552 = u19.standardPetEnabled == true;
        local v553;

        if u13 == "limited" then
            v553 = u19.limitedId;
        elseif u13 == "character" then
            v553 = u19.characterId;
        elseif u13 == "pet" then
            v553 = u19.petId or BannerConfig.PET_ROTATION[1].id;
        elseif u13 == "charm" then
            v553 = u19.charmId or BannerConfig.FindCharmDef(u19.petId).id;
        else
            v553 = nil;
        end;

        clearModalBody();
        local v554 = ScrollingFrame2;
        local v555 = {
            BackgroundTransparency = 1,
            TextSize = 13,
            RichText = true,
            TextStrokeTransparency = 1,
            FontFace = FONT_BODY or FONT_BODY,
            TextColor3 = Color3_fromRGB_ret3,
            Text = string.format("Current Pity: <font color=\"#ffd24a\">%d / %d</font> (5★)  •  <font color=\"#d48eff\">%d / %d</font> (4★)  •  Total Explorations: <font color=\"#ffffff\">%s</font>  •  Lunarium Spent: <font color=\"#7ce8ff\">%s</font>", v549.p5[v547] or 0, v550.maxPity, v549.p4[v547] or 0, v550.maxPity4, formatNumber(v549.pulls), formatNumber(v549.spent)),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel11 = Instance.new("TextLabel");

        for i, v in pairs(v555) do
            TextLabel11[i] = v;
        end;

        if v554 then
            TextLabel11.Parent = v554;
        end;

        TextLabel11.LayoutOrder = 1;
        TextLabel11.Size = UDim2.new(1, -8, 0, 0);
        TextLabel11.AutomaticSize = Enum.AutomaticSize.Y;
        TextLabel11.TextWrapped = true;
        TextLabel11.ZIndex = 23;
        local fiveStarRate = v550.fiveStarRate;
        local fourStarRate = v550.fourStarRate;
        local math_max_ret = math.max(0, 1 - fiveStarRate - fourStarRate);
        local v556 = string.format("%.1f%%", v550.softPityStep * 100):gsub("%.0%%$", "%%");
        local v557 = {};
        local v558 = v549.p5[v547] or 0;
        local v559 = v549.p4[v547] or 0;
        local v560;

        if u13 == "limited" and v549.ro[1] == false or (u13 == "character" and v549.ro[2] == false or u13 == "pet" and (v552 and v549.ro[3] == false)) then
            v560 = true;
        elseif u13 == "charm" then
            v560 = v549.ro[4] == false;
        else
            v560 = false;
        end;

        if v560 and v553 then
            local string_format = string.format;
            local Escape = GrowtopiaText.Escape;
            local v561 = itemPlainName(v553);
            table.insert(v557, string_format("<font color=\"#6cee84\">Guarantee Active:</font> Your next 5★ pull on this banner is 100%% guaranteed to be <font color=\"#ffd24a\">%s</font>.", Escape(v561)));
        elseif u13 == "standard" and v549.slPt >= 1 then
            local v562 = v549.slId <= 0 and "your chosen 5★ target" or GrowtopiaText.Escape((itemPlainName(v549.slId)));
            table.insert(v557, string.format("<font color=\"#6cee84\">Starlight Trails 1/1 Ready:</font> Your next 5★ pull is 100%% guaranteed to be <font color=\"#ffd24a\">%s</font>.", v562));
        end;

        if v558 + 1 >= v550.maxPity then
            table.insert(v557, "<font color=\"#ffd24a\">Hard Pity Active:</font> Your next Explore on this banner is 100% guaranteed to be a 5★.");
        elseif v550.softPity <= v558 then
            if v559 + 1 >= v550.maxPity4 then
                table.insert(v557, string.format("<font color=\"#ffba68\">Soft Pity Active (%d/%d):</font> Next Explore hits 4★ pity (100%% 4★), then 5★ odds keep rising (+%s/pull).", v558, v550.maxPity, v556));
            else
                local v563 = BannerConfig.NextChances(u13, v558, v559);
                local string_format = string.format;
                local maxPity = v550.maxPity;
                local v564 = BannerConfig.Percent(v563);
                table.insert(v557, string_format("<font color=\"#ffba68\">Soft Pity Active (%d/%d):</font> Next Explore 5★ chance is boosted to <font color=\"#ffd24a\">%s</font> (+%s/pull).", v558, maxPity, v564, v556));
            end;
        end;

        local v565 = 2;

        if #v557 > 0 then
            local v566 = ScrollingFrame2;
            local v567 = {
                BackgroundTransparency = 1,
                TextSize = 12,
                RichText = true,
                TextStrokeTransparency = 1,
                FontFace = FONT_SEMI or FONT_BODY,
                TextColor3 = Color3_fromRGB_ret,
                Text = table.concat(v557, "\n"),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel12 = Instance.new("TextLabel");

            for i, v in pairs(v567) do
                TextLabel12[i] = v;
            end;

            if v566 then
                TextLabel12.Parent = v566;
            end;

            TextLabel12.LayoutOrder = v565;
            TextLabel12.Size = UDim2.new(1, -8, 0, 0);
            TextLabel12.AutomaticSize = Enum.AutomaticSize.Y;
            TextLabel12.TextWrapped = true;
            TextLabel12.ZIndex = 23;
            v565 = v565 + 1;
        end;

        local string_format_ret = string.format("• Base Rates (total 100%%): 5★ %s (with pity: %s) · 4★ %s (guaranteed every %d pulls) · 3★ %s. Soft pity starts after pull %d (+%s/pull), 5★ guaranteed at %d.", BannerConfig.Percent(fiveStarRate), BannerConfig.Percent(v551.five), BannerConfig.Percent(fourStarRate), v550.maxPity4, BannerConfig.Percent(math_max_ret), v550.softPity, v556, v550.maxPity);
        local v568 = u13 ~= "charm" and {} or BannerConfig.CharmFeatured4(v553);
        local v569;

        if u13 == "charm" then
            v569 = string_format_ret .. "\n• 75/25 Rate-Up: a 5★ is the featured Starlight Charm 75% of the time, otherwise one of the 5 standard 5★ Starlight Charms. Losing guarantees the featured charm on your next 5★ here.\n• 4★ Drops: a 4★ Battle Pet or a 4★ Starlight Charm" .. (#v568 <= 0 and "" or string.format(", and %d%% of 4★ are one of this event\'s featured 4★ charms", (math.round(BannerConfig.CHARM_FEATURED4_WIN * 100)))) .. ". Every 4★ awards +8 Aurora Shards; every 3★ awards +20 Explore Credits.\n• 3★ Drops: Trial materials (to your Trials wallet) or 3★ Starlight Charms; charms go to Pets > Charms (it holds 60, and an Explore needs room for every charm it could give).\n• A duplicate charm is another copy for Superimposition. Battle Pets move between players only by trade; charms never leave your account.\n• The Charm Banner keeps its own pity and guarantee, apart from the Pet Banner\'s, and takes Special Tokens.";
        elseif u13 == "standardpet" then
            v569 = string_format_ret .. "\n• No 50/50: every 5★ is one of 5 standard Battle Pets or 5 Starlight Charms, all equally likely.\n• 4★ & 3★ Drops: 4★ drops are a 4★ Battle Pet or 4★ Starlight Charm (+8 Aurora Shards each); 3★ drops are Trial materials (to your Trials wallet) or 3★ Starlight Charms (+20 Explore Credits each). Charms go to Pets > Charms (it holds 60, and an Explore needs room for every charm it could give).\n• A duplicate Battle Pet raises its Resonance. A duplicate charm is another copy for Superimposition. Battle Pets move between players only by trade; charms never leave your account.\n• Standard Pets keep their own pity counter and take Galactic Tokens.";
        elseif u13 == "pet" and v552 then
            v569 = string_format_ret .. "\n• 50/50 Rate-Up: a 5★ is the featured Battle Pet 50% of the time, otherwise one of the 5 standard Battle Pets. Losing the 50/50 guarantees the featured pet on your next 5★ here.\n• 4★ & 3★ Drops: 4★ drops are a 4★ Battle Pet or 4★ farmable (+8 Aurora Shards each); 3★ drops are Trial materials (to your Trials wallet) or supplies (+20 Explore Credits each). Everything else goes to the backpack.\n• A duplicate Battle Pet raises its Resonance (Pet screen, Resonate). Battle Pets move between players only by trade.\n• The Pet Banner keeps its own pity and guarantee.";
        elseif u13 == "pet" then
            v569 = string_format_ret .. "\n• No 50/50: every 5★ on the Pet Banner is the featured Battle Pet.\n• 4★ & 3★ Drops: 4★ drops are a 4★ Battle Pet or 4★ farmable (+8 Aurora Shards each); 3★ drops are Trial materials (to your Trials wallet) or supplies (+20 Explore Credits each). Everything else goes to the backpack.\n• A duplicate Battle Pet raises its Resonance (Pet screen, Resonate). Battle Pets move between players only by trade.\n• The Pet Banner keeps its own pity counter.";
        elseif u13 == "standard" then
            v569 = string_format_ret .. "\n• Bonus Currency: Every 4★ awards +8 Aurora Shards; every 3★ awards +20 Explore Credits.\n• Starlight Trails: Choose a target 5★ item. If you pull a different 5★, you gain 1 Starlight Point, guaranteeing your chosen item on your next 5★!";
        else
            v569 = string_format_ret .. "\n• 50/50 Rate-Up: When a 5★ appears, there is a 50% chance it is the Featured 5★. Losing the 50/50 guarantees the next 5★ on this banner type is the Featured unit!\n• Bonus Currency: Every 4★ awards +8 Aurora Shards; every 3★ awards +20 Explore Credits.\n• Item Banner and Character Banner keep independent pity and guarantee counters that carry over when the featured unit changes.";
        end;

        local v570 = v569 .. string.format("\n• With pity, over many Explores: 5★ %s, 4★ %s, 3★ %s (a 5★ every %.1f Explores on average%s).", BannerConfig.Percent(v551.five), BannerConfig.Percent(v551.four), BannerConfig.Percent(v551.three), v551.perFive, (u13 == "standard" or u13 == "standardpet") and "" or (u13 == "pet" and not v552 and "; all of them featured" or string.format("; %.1f%% of them featured", v551.featured * 100)));
        local v571;

        if v553 then
            v571 = BannerConfig.ABILITIES[v553];
        else
            v571 = nil;
        end;

        if v571 and v553 then
            v570 = v570 .. "\n• " .. itemPlainName(v553) .. ": " .. v571.text;
        end;

        if u13 == "standardpet" then
            for _, v in ipairs(BannerConfig.STANDARD_PET_IDS) do
                local v572 = BannerConfig.ABILITIES[v];

                if v572 then
                    v570 = v570 .. string.format("\n• %s (%s): %s", itemPlainName(v), v572.short, v572.text);
                end;
            end;
        end;

        local v573;

        if u13 == "charm" then
            local math_round_ret = math.round(v550.featuredWin * 100);
            local v574 = 100 - math_round_ret;

            if #v568 > 0 then
                local math_round_ret2 = math.round(BannerConfig.CHARM_FEATURED4_WIN * 100);
                v573 = string.format("Within 5★ pulls, the featured Starlight Charm is %d%% (100%% when guaranteed) and the other 5★ charms split the remaining %d%% equally. Within 4★ pulls, the featured 4★ charms share %d%% equally and all other 4★ items split the remaining %d%% equally. All 3★ items have equal odds.", math_round_ret, v574, math_round_ret2, 100 - math_round_ret2);
            else
                v573 = string.format("Within 5★ pulls, the featured Starlight Charm is %d%% (100%% when guaranteed) and the other 5★ charms split the remaining %d%% equally. Within the 4★ and 3★ tiers, items have equal odds.", math_round_ret, v574);
            end;
        elseif u13 == "limited" or u13 == "character" then
            v573 = "Within 5★ pulls, the featured 5★ is 50% (100% when guaranteed) and the remaining 5★ items in the loss pool split the other 50% equally. Within the 4★ and 3★ tiers, items have equal odds.";
        elseif u13 == "pet" then
            v573 = v552 and #BannerConfig.PET_LOSS_POOL > 0 and "Within 5★ pulls, the featured 5★ Battle Pet is 50% (100% when guaranteed) and the standard 5★ Battle Pets split the other 50% equally. Within the 4★ and 3★ tiers, items have equal odds." or "Every 5★ pull awards the featured 5★ Battle Pet (100% of 5★ pulls). Within the 4★ and 3★ tiers, items have equal odds.";
        else
            v573 = u13 == "standard" and "Items within each star tier have equal odds (except when Starlight Trails 1/1 is active, which guarantees your chosen 5★ target on the next 5★ pull)." or "Items within each star tier have equal odds.";
        end;

        local u575 = {};

        for _, v in ipairs(BannerConfig.ItemOdds(u13, v553, v552)) do
            u575[v.rarity .. ":" .. v.id .. ":" .. v.count] = v;
        end;

        local v576 = ScrollingFrame2;
        local v577 = {
            BackgroundTransparency = 1,
            TextSize = 12,
            RichText = false,
            TextStrokeTransparency = 1,
            FontFace = FONT_MEDIUM or FONT_BODY,
            TextColor3 = Color3_fromRGB_ret2,
            Text = v570 .. "\n• Each item below shows its chance per Explore: base rate, then with pity. " .. v573,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel12 = Instance.new("TextLabel");

        for i, v in pairs(v577) do
            TextLabel12[i] = v;
        end;

        if v576 then
            TextLabel12.Parent = v576;
        end;

        TextLabel12.LayoutOrder = v565;
        TextLabel12.Size = UDim2.new(1, -8, 0, 0);
        TextLabel12.AutomaticSize = Enum.AutomaticSize.Y;
        TextLabel12.TextWrapped = true;
        TextLabel12.ZIndex = 23;
        local u578 = v565 + 1;
        local v579;

        if u5 then
            v579 = nil;
        else
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                v579 = PlayerPolicy.IsPaidTradeRestricted(LocalPlayer2) and "5-star pulls are account-bound in your region." or nil;
            else
                v579 = nil;
            end;
        end;

        if v579 then
            local v580 = ScrollingFrame2;
            local v581 = {
                BackgroundTransparency = 1,
                TextSize = 12,
                RichText = false,
                TextStrokeTransparency = 1,
                FontFace = FONT_MEDIUM or FONT_BODY,
                TextColor3 = Color3.fromRGB(255, 224, 138),
                Text = "Account Binding: " .. v579,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel13 = Instance.new("TextLabel");

            for i, v in pairs(v581) do
                TextLabel13[i] = v;
            end;

            if v580 then
                TextLabel13.Parent = v580;
            end;

            TextLabel13.LayoutOrder = u578;
            TextLabel13.Size = UDim2.new(1, -8, 0, 0);
            TextLabel13.AutomaticSize = Enum.AutomaticSize.Y;
            TextLabel13.TextWrapped = true;
            TextLabel13.ZIndex = 23;
            u578 = u578 + 1;
        end;

        local function addPoolGrid(p582: string, p583, p584: table) -- Line: 2922
            -- upvalues: ScrollingFrame2 (ref), FONT_SEMI (ref), FONT_BODY (ref), u578 (ref), Color3_fromRGB_ret12 (ref), makeItemSlot (ref), u575 (copy), itemDisplayName (ref), BannerConfig (ref), Color3_fromRGB_ret (ref)
            local v585 = ScrollingFrame2;
            local v586 = {
                BackgroundTransparency = 1,
                TextSize = 14,
                RichText = false,
                TextStrokeTransparency = 1,
                FontFace = FONT_SEMI or FONT_BODY,
                TextColor3 = p583,
                Text = p582,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel13 = Instance.new("TextLabel");

            for i, v in pairs(v586) do
                TextLabel13[i] = v;
            end;

            if v585 then
                TextLabel13.Parent = v585;
            end;

            TextLabel13.LayoutOrder = u578;
            TextLabel13.Size = UDim2.new(1, -8, 0, 20);
            TextLabel13.ZIndex = 23;
            u578 = u578 + 1;
            local v587 = {
                BackgroundTransparency = 1,
                ZIndex = 23,
                LayoutOrder = u578,
                Size = UDim2.new(1, -8, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y
            };
            local v588 = ScrollingFrame2;
            local Frame24 = Instance.new("Frame");

            for i, v in pairs(v587) do
                Frame24[i] = v;
            end;

            if v588 then
                Frame24.Parent = v588;
            end;

            u578 = u578 + 1;
            local v589 = {
                CellSize = UDim2.fromOffset(148, 44),
                CellPadding = UDim2.fromOffset(6, 6),
                SortOrder = Enum.SortOrder.LayoutOrder
            };
            local UIGridLayout = Instance.new("UIGridLayout");

            for i, v in pairs(v589) do
                UIGridLayout[i] = v;
            end;

            if Frame24 then
                UIGridLayout.Parent = Frame24;
            end;

            for i, v in ipairs(p584) do
                local v590 = {
                    BackgroundTransparency = 0.2,
                    ZIndex = 24,
                    LayoutOrder = i,
                    BackgroundColor3 = Color3_fromRGB_ret12
                };
                local Frame25 = Instance.new("Frame");
                local v591 = v;

                for i2, v2 in pairs(v590) do
                    Frame25[i2] = v2;
                end;

                if Frame24 then
                    Frame25.Parent = Frame24;
                end;

                local v592 = {
                    CornerRadius = UDim.new(0, 6)
                };
                local UICorner5 = Instance.new("UICorner");

                for i2, v2 in pairs(v592) do
                    UICorner5[i2] = v2;
                end;

                if Frame25 then
                    UICorner5.Parent = Frame25;
                end;

                local v593 = makeItemSlot(Frame25, v591.id, v591.count, v591.rarity, 36, 25);
                v593.AnchorPoint = Vector2.new(0, 0.5);
                v593.Position = UDim2.new(0, 4, 0.5, 0);
                v593.Active = false;
                local v594 = u575[v591.rarity .. ":" .. v591.id .. ":" .. v591.count];
                local v595 = {
                    BackgroundTransparency = 1,
                    TextSize = 11,
                    RichText = true,
                    TextStrokeTransparency = 1,
                    FontFace = FONT_BODY or FONT_BODY,
                    TextColor3 = Color3_fromRGB_ret,
                    Text = itemDisplayName(v591.id) .. (not v594 and "" or string.format("\n<font color=\"#9fd8ff\">%s • %s</font>", BannerConfig.Percent(v594.base), BannerConfig.Percent(v594.consolidated))),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                };
                local TextLabel14 = Instance.new("TextLabel");

                for i2, v2 in pairs(v595) do
                    TextLabel14[i2] = v2;
                end;

                if Frame25 then
                    TextLabel14.Parent = Frame25;
                end;

                TextLabel14.Position = UDim2.fromOffset(44, 4);
                TextLabel14.Size = UDim2.new(1, -48, 1, -8);
                TextLabel14.TextWrapped = true;
                TextLabel14.ZIndex = 25;
            end;
        end;

        if u13 == "character" then
            addPoolGrid("Featured 5★ Character (50% Rate-Up)", Color3_fromRGB_ret5, {
                {
                    count = 1,
                    rarity = 2,
                    id = u19.characterId
                }
            });
            addPoolGrid("Standard 50/50 Loss Pool (5★)", Color3_fromRGB_ret5, BannerConfig.NonFeaturedPoolExcluding(u19.characterId));
        elseif u13 == "limited" then
            addPoolGrid("Featured 5★ Weapon / Item (50% Rate-Up)", Color3_fromRGB_ret5, {
                {
                    count = 1,
                    rarity = 2,
                    id = u19.limitedId
                }
            });
            addPoolGrid("Standard 50/50 Loss Pool (5★)", Color3_fromRGB_ret5, BannerConfig.NonFeaturedPoolExcluding(u19.limitedId));
        else
            if u13 == "charm" then
                addPoolGrid("Featured 5★ Starlight Charm (75% Rate-Up)", Color3_fromRGB_ret5, {
                    {
                        count = 1,
                        rarity = 2,
                        id = v553
                    }
                });
                addPoolGrid("Standard 75/25 Loss Pool (5★ Starlight Charms)", Color3_fromRGB_ret5, BannerConfig.CHARM_LOSS_POOL);
                local v596 = BannerConfig.CharmFeatured4(v553);

                if #v596 > 0 then
                    addPoolGrid(string.format("Featured 4★ Starlight Charms (%d%% Rate-Up, +8 Aurora Shards)", (math.round(BannerConfig.CHARM_FEATURED4_WIN * 100))), Color3_fromRGB_ret6, v596);
                    addPoolGrid("Other 4★ Battle Pets and Starlight Charms (+8 Aurora Shards)", Color3_fromRGB_ret6, BannerConfig.WithoutRewards(BannerConfig.CHARM_4STAR, v596));
                else
                    addPoolGrid("4★ Battle Pets and Starlight Charms (+8 Aurora Shards)", Color3_fromRGB_ret6, BannerConfig.CHARM_4STAR);
                end;

                addPoolGrid("3★ Trial Materials and Starlight Charms (+20 Explore Credits)", Color3_fromRGB_ret7, BannerConfig.CHARM_3STAR);

                return;
            end;

            if u13 == "standardpet" then
                addPoolGrid("5★ Battle Pets and Starlight Charms (all equally likely)", Color3_fromRGB_ret5, BannerConfig.STANDARD_PET_5STAR);
                addPoolGrid("4★ Battle Pets and Starlight Charms (+8 Aurora Shards)", Color3_fromRGB_ret6, BannerConfig.STANDARD_PET_4STAR);
                addPoolGrid("3★ Trial Materials and Starlight Charms (+20 Explore Credits)", Color3_fromRGB_ret7, BannerConfig.STANDARD_PET_3STAR);

                return;
            end;

            if u13 == "pet" then
                local v597 = {
                    {
                        count = 1,
                        rarity = 2,
                        id = v553
                    }
                };

                if v552 then
                    addPoolGrid("Featured 5★ Battle Pet (50% Rate-Up)", Color3_fromRGB_ret5, v597);
                    addPoolGrid("Standard 50/50 Loss Pool (5★ Battle Pets)", Color3_fromRGB_ret5, BannerConfig.PET_LOSS_POOL);
                else
                    addPoolGrid("Featured 5★ Battle Pet (every 5★)", Color3_fromRGB_ret5, v597);
                end;

                addPoolGrid("4★ Battle Pets and Farmables (+8 Aurora Shards)", Color3_fromRGB_ret6, BannerConfig.PET_4STAR_POOL);
                addPoolGrid("3★ Trial Materials and Supplies (+20 Explore Credits)", Color3_fromRGB_ret7, BannerConfig.PET_3STAR_POOL);

                return;
            end;

            addPoolGrid("Celestial Voyage 5★ Pool", Color3_fromRGB_ret5, BannerConfig.STANDARD_5STAR);
        end;

        addPoolGrid("4★ Pool (+8 Aurora Shards)", Color3_fromRGB_ret6, BannerConfig.FOUR_STAR_POOL);
        addPoolGrid("3★ Pool (+20 Explore Credits)", Color3_fromRGB_ret7, BannerConfig.THREE_STAR_POOL);
    end;

    local function renderHistoryModal() -- Line: 3006
        -- upvalues: DialogMotion (ref), u464 (copy), u473 (ref), TextLabel9 (copy), clearModalBody (copy), u6 (ref), LocalPlayer (ref), BannerConfig (ref), Color3_fromRGB_ret12 (ref), ScrollingFrame2 (copy), u19 (ref), Color3_fromRGB_ret3 (ref), FONT_MEDIUM (ref), FONT_BODY (ref), u15 (ref), Color3_fromRGB_ret4 (ref), makeItemSlot (ref), GrowtopiaText (ref), itemPlainName (ref), formatNumber (ref), Color3_fromRGB_ret (ref), makeActionBtn (ref), Color3_fromRGB_ret15 (ref), GameAudio (ref), renderHistoryModal (copy), FONT_SEMI (ref), u3 (ref)
        if not DialogMotion.IsAnimating(u464) then
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_max_ret = math.max(280, u473.AbsoluteSize.X - 24);
            local math_min_ret = math.min(680, math_max_ret);
            local math_max_ret2 = math.max(240, u473.AbsoluteSize.Y - 24);
            u464.Size = UDim2_fromOffset(math_min_ret, (math.min(470, math_max_ret2)));
        end;

        TextLabel9.Text = "Explore History";
        clearModalBody();
        local v598 = u6;
        local v599;

        if v598 then
            v599 = v598();
        else
            local Attribute = LocalPlayer:GetAttribute(BannerConfig.ATTRIBUTE);
            local Decode = BannerConfig.Decode;

            if typeof(Attribute) ~= "string" then
                Attribute = nil;
            end;

            v599 = Decode(Attribute);
        end;

        local v600 = {
            LayoutOrder = 1,
            BackgroundTransparency = 0.2,
            ZIndex = 23,
            Size = UDim2.new(1, -6, 0, 46),
            BackgroundColor3 = Color3_fromRGB_ret12
        };
        local v601 = ScrollingFrame2;
        local Frame24 = Instance.new("Frame");

        for i, v in pairs(v600) do
            Frame24[i] = v;
        end;

        if v601 then
            Frame24.Parent = v601;
        end;

        local v602 = {
            CornerRadius = UDim.new(0, 6)
        };
        local UICorner5 = Instance.new("UICorner");

        for i, v in pairs(v602) do
            UICorner5[i] = v;
        end;

        if Frame24 then
            UICorner5.Parent = Frame24;
        end;

        local v603 = {
            BackgroundTransparency = 1,
            TextSize = 12,
            RichText = true,
            TextStrokeTransparency = 1,
            FontFace = FONT_MEDIUM or FONT_BODY,
            TextColor3 = Color3_fromRGB_ret3,
            Text = string.format("Item Pity: <font color=\"#ffd24a\">%d/90</font> (%s)   •   Character Pity: <font color=\"#ffd24a\">%d/90</font> (%s)   •   Standard Pity: <font color=\"#ffd24a\">%d/90</font>   •   Pet Pity: <font color=\"#ffd24a\">%d/90</font>%s%s\nLegend:  <font color=\"#6cee84\">[W]</font> Won 50/50   <font color=\"#ff6666\">[L]</font> Lost 50/50   <font color=\"#7ce8ff\">[G]</font> Guaranteed", v599.p5[1] or 0, v599.ro[1] and "50/50" or "<font color=\"#6cee84\">Guaranteed</font>", v599.p5[3] or 0, v599.ro[2] and "50/50" or "<font color=\"#6cee84\">Guaranteed</font>", v599.p5[2] or 0, v599.p5[BannerConfig.INDEX_PET] or 0, v599.ro[3] == false and " (<font color=\"#6cee84\">Guaranteed</font>)" or "", (u19.standardPetEnabled ~= true and "" or string.format("   •   Std Pets Pity: <font color=\"#ffd24a\">%d/90</font>", v599.p5[BannerConfig.INDEX_STANDARD_PET] or 0)) .. (u19.charmEnabled ~= true and "" or string.format("   •   Charm Pity: <font color=\"#ffd24a\">%d/%d</font>%s", v599.p5[BannerConfig.INDEX_CHARM] or 0, BannerConfig.PITY.charm.maxPity, v599.ro[4] == false and " (<font color=\"#6cee84\">Guaranteed</font>)" or ""))),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel11 = Instance.new("TextLabel");

        for i, v in pairs(v603) do
            TextLabel11[i] = v;
        end;

        if Frame24 then
            TextLabel11.Parent = Frame24;
        end;

        TextLabel11.Position = UDim2.fromOffset(10, 4);
        TextLabel11.Size = UDim2.new(1, -20, 1, -8);
        TextLabel11.ZIndex = 24;
        local v604 = #v599.h;
        local math_ceil_ret = math.ceil(v604 / BannerConfig.HISTORY_PAGE_SIZE);
        local math_max_ret = math.max(1, math_ceil_ret);
        u15 = math.clamp(u15, 1, math_max_ret);

        if v604 == 0 then
            local v605 = ScrollingFrame2;
            local v606 = {
                BackgroundTransparency = 1,
                TextSize = 14,
                RichText = false,
                Text = "No exploration records yet.",
                TextStrokeTransparency = 1,
                FontFace = FONT_MEDIUM or FONT_BODY,
                TextColor3 = Color3_fromRGB_ret4,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel12 = Instance.new("TextLabel");

            for i, v in pairs(v606) do
                TextLabel12[i] = v;
            end;

            if v605 then
                TextLabel12.Parent = v605;
            end;

            TextLabel12.LayoutOrder = 2;
            TextLabel12.Size = UDim2.new(1, -8, 0, 32);
            TextLabel12.ZIndex = 23;

            return;
        end;

        local math_min_ret = math.min(v604, u15 * BannerConfig.HISTORY_PAGE_SIZE);
        local v607 = 2;

        for i = (u15 - 1) * BannerConfig.HISTORY_PAGE_SIZE + 1, math_min_ret do
            local v608 = v599.h[i];
            local v609 = v608[1];
            local u610 = v608[2];
            local v611 = v608[3];
            local v612 = v608[4];
            local v613 = v608[5];
            local v614 = v608[6];
            local v615 = v608[7];
            local v616 = v608[8] or 1;
            local v617 = {
                BackgroundTransparency = 0.3,
                ZIndex = 23,
                LayoutOrder = v607,
                Size = UDim2.new(1, -6, 0, 38),
                BackgroundColor3 = Color3_fromRGB_ret12
            };
            local v618 = ScrollingFrame2;
            local Frame25 = Instance.new("Frame");
            local _ = i;

            for i2, v in pairs(v617) do
                Frame25[i2] = v;
            end;

            if v618 then
                Frame25.Parent = v618;
            end;

            local v619 = {
                CornerRadius = UDim.new(0, 5)
            };
            local UICorner6 = Instance.new("UICorner");

            for i2, v in pairs(v619) do
                UICorner6[i2] = v;
            end;

            if Frame25 then
                UICorner6.Parent = Frame25;
            end;

            v607 = v607 + 1;
            local v620 = makeItemSlot(Frame25, v609, v616, v611, 32, 24);
            v620.AnchorPoint = Vector2.new(0, 0.5);
            v620.Position = UDim2.new(0, 6, 0.5, 0);
            v620.Active = false;
            local v621 = "";

            if v611 == BannerConfig.RARITY_5 then
                v621 = v615 == BannerConfig.HIST_GUARANTEED and "<font color=\"#7ce8ff\">[G]</font> " or (v615 == BannerConfig.HIST_WON and "<font color=\"#6cee84\">[W]</font> " or (v615 == BannerConfig.HIST_LOST and "<font color=\"#ff6666\">[L]</font> " or v621));
            end;

            local v622;

            if v611 == BannerConfig.RARITY_4 then
                v622 = string.format("4★#%d", v614);
            else
                v622 = string.format("#%d", v613);
            end;

            local v623 = v612 == 3 and "Character" or (v612 == 1 and "Item" or (v612 == BannerConfig.INDEX_PET and "Pet" or (v612 == BannerConfig.INDEX_STANDARD_PET and "Std Pets" or (v612 == BannerConfig.INDEX_CHARM and "Charms" or "Standard"))));
            local v624 = {
                BackgroundTransparency = 1,
                TextSize = 13,
                RichText = true,
                TextStrokeTransparency = 1,
                FontFace = FONT_BODY or FONT_BODY,
                TextColor3 = Color3_fromRGB_ret,
                Text = string.format("%s<font color=\"#9ebfd2\">[%s]</font> <font color=\"%s\">%s</font>%s", v621, v622, v611 == 2 and "#ffd24a" or (v611 == 1 and "#d48eff" or "#ffffff"), GrowtopiaText.Escape((itemPlainName(v609))), v616 <= 1 and "" or " ×" .. formatNumber(v616)),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel12 = Instance.new("TextLabel");

            for i2, v in pairs(v624) do
                TextLabel12[i2] = v;
            end;

            if Frame25 then
                TextLabel12.Parent = Frame25;
            end;

            TextLabel12.Position = UDim2.fromOffset(44, 0);
            TextLabel12.Size = UDim2.new(0.62, 0, 1, 0);
            TextLabel12.ZIndex = 24;
            local string_format = string.format;
            local success, result = pcall(function() -- Line: 187
                -- upvalues: u610 (copy)
                return os.date("%m/%d %H:%M", u610);
            end);
            local v625 = {
                BackgroundTransparency = 1,
                TextSize = 11,
                RichText = false,
                TextStrokeTransparency = 1,
                FontFace = FONT_MEDIUM or FONT_BODY,
                TextColor3 = Color3_fromRGB_ret4,
                Text = string_format("%s  •  %s", v623, (not success or typeof(result) ~= "string") and "" or result),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel13 = Instance.new("TextLabel");

            for i2, v in pairs(v625) do
                TextLabel13[i2] = v;
            end;

            if Frame25 then
                TextLabel13.Parent = Frame25;
            end;

            TextLabel13.AnchorPoint = Vector2.new(1, 0);
            TextLabel13.Position = UDim2.new(1, -8, 0, 0);
            TextLabel13.Size = UDim2.new(0.34, 0, 1, 0);
            TextLabel13.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel13.ZIndex = 24;
        end;

        local v626 = {
            BackgroundTransparency = 1,
            ZIndex = 23,
            LayoutOrder = v607,
            Size = UDim2.new(1, -6, 0, 38)
        };
        local v627 = ScrollingFrame2;
        local Frame25 = Instance.new("Frame");

        for i, v in pairs(v626) do
            Frame25[i] = v;
        end;

        if v627 then
            Frame25.Parent = v627;
        end;

        local v628 = {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder
        };
        local UIListLayout8 = Instance.new("UIListLayout");

        for i, v in pairs(v628) do
            UIListLayout8[i] = v;
        end;

        if Frame25 then
            UIListLayout8.Parent = Frame25;
        end;

        if u15 > 1 then
            local v629 = makeActionBtn(Frame25, "Prev", "<< Prev", Color3_fromRGB_ret15, 13);
            v629.LayoutOrder = 1;
            v629.Size = UDim2.fromOffset(88, 32);
            v629.ZIndex = 24;
            v629.Activated:Connect(function() -- Line: 3122
                -- upvalues: u15 (ref), GameAudio (ref), renderHistoryModal (ref)
                u15 = u15 - 1;
                GameAudio.Play("InventorySelect");
                renderHistoryModal();
            end);
        end;

        local v630 = {
            BackgroundTransparency = 1,
            TextSize = 13,
            RichText = false,
            TextStrokeTransparency = 1,
            FontFace = FONT_SEMI or FONT_BODY,
            TextColor3 = Color3_fromRGB_ret3,
            Text = string.format("Page %d / %d", u15, math_max_ret),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel12 = Instance.new("TextLabel");

        for i, v in pairs(v630) do
            TextLabel12[i] = v;
        end;

        if Frame25 then
            TextLabel12.Parent = Frame25;
        end;

        TextLabel12.LayoutOrder = 2;
        TextLabel12.Size = UDim2.fromOffset(96, 32);
        TextLabel12.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel12.ZIndex = 24;

        if u15 < math_max_ret then
            local v631 = makeActionBtn(Frame25, "Next", "Next >>", Color3_fromRGB_ret15, 13);
            v631.LayoutOrder = 3;
            v631.Size = UDim2.fromOffset(88, 32);
            v631.ZIndex = 24;
            v631.Activated:Connect(function() -- Line: 3140
                -- upvalues: u15 (ref), GameAudio (ref), renderHistoryModal (ref)
                u15 = u15 + 1;
                GameAudio.Play("InventorySelect");
                renderHistoryModal();
            end);
        end;

        local v632 = makeActionBtn(Frame25, "ClearHist", "Clear History", Color3.fromRGB(136, 48, 56), 12);
        v632.LayoutOrder = 4;
        v632.Size = UDim2.fromOffset(114, 32);
        v632.ZIndex = 24;
        v632.Activated:Connect(function() -- Line: 3151
            -- upvalues: GameAudio (ref), u3 (ref)
            GameAudio.Play("DialogCancel");

            if u3 then
                u3("ClearHistory");
            end;
        end);
    end;

    local function renderStarlightModal() -- Line: 3157
        -- upvalues: DialogMotion (ref), u464 (copy), u473 (ref), TextLabel9 (copy), clearModalBody (copy), u6 (ref), LocalPlayer (ref), BannerConfig (ref), ScrollingFrame2 (copy), Color3_fromRGB_ret3 (ref), FONT_MEDIUM (ref), FONT_BODY (ref), GrowtopiaText (ref), itemPlainName (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret5 (ref), makeItemSlot (ref), itemDisplayName (ref), FONT_SEMI (ref), GameAudio (ref), u3 (ref), makeActionBtn (ref)
        if not DialogMotion.IsAnimating(u464) then
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_max_ret = math.max(280, u473.AbsoluteSize.X - 24);
            local math_min_ret = math.min(620, math_max_ret);
            local math_max_ret2 = math.max(240, u473.AbsoluteSize.Y - 24);
            u464.Size = UDim2_fromOffset(math_min_ret, (math.min(440, math_max_ret2)));
        end;

        TextLabel9.Text = "Starlight Trails (Celestial Voyage)";
        clearModalBody();
        local v633 = u6;
        local u634;

        if v633 then
            u634 = v633();
        else
            local Attribute = LocalPlayer:GetAttribute(BannerConfig.ATTRIBUTE);
            local Decode = BannerConfig.Decode;

            if typeof(Attribute) ~= "string" then
                Attribute = nil;
            end;

            u634 = Decode(Attribute);
        end;

        local v635 = ScrollingFrame2;
        local v636 = {
            BackgroundTransparency = 1,
            TextSize = 13,
            RichText = true,
            Text = "Chart a course toward a specific <font color=\"#ffd24a\">5-Star</font> item in Celestial Voyage.\nIf you receive a different 5-Star item, you gain <font color=\"#d48eff\">1 Starlight Point</font> (1/1), guaranteeing your next 5-Star in Celestial Voyage is your chosen item! Changing or cancelling resets points to 0.",
            TextStrokeTransparency = 1,
            FontFace = FONT_MEDIUM or FONT_BODY,
            TextColor3 = Color3_fromRGB_ret3,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel11 = Instance.new("TextLabel");

        for i, v in pairs(v636) do
            TextLabel11[i] = v;
        end;

        if v635 then
            TextLabel11.Parent = v635;
        end;

        TextLabel11.LayoutOrder = 1;
        TextLabel11.Size = UDim2.new(1, -8, 0, 56);
        TextLabel11.TextWrapped = true;
        TextLabel11.ZIndex = 23;
        local v637 = ScrollingFrame2;
        local v638 = {
            BackgroundTransparency = 1,
            TextSize = 14,
            RichText = true,
            TextStrokeTransparency = 1,
            FontFace = FONT_BODY or FONT_BODY,
            TextColor3 = Color3_fromRGB_ret,
            Text = u634.slId <= 0 and "Current Path: None selected (tap an item below to chart course)" or string.format("Current Path: <font color=\"#ffd24a\">%s</font>   •   Starlight Points: <font color=\"#6cee84\">%d / 1</font>", GrowtopiaText.Escape((itemPlainName(u634.slId))), u634.slPt),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel12 = Instance.new("TextLabel");

        for i, v in pairs(v638) do
            TextLabel12[i] = v;
        end;

        if v637 then
            TextLabel12.Parent = v637;
        end;

        TextLabel12.LayoutOrder = 2;
        TextLabel12.Size = UDim2.new(1, -8, 0, 24);
        TextLabel12.ZIndex = 23;
        local v639 = {
            LayoutOrder = 3,
            BackgroundTransparency = 1,
            ZIndex = 23,
            Size = UDim2.new(1, -8, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        };
        local v640 = ScrollingFrame2;
        local Frame24 = Instance.new("Frame");

        for i, v in pairs(v639) do
            Frame24[i] = v;
        end;

        if v640 then
            Frame24.Parent = v640;
        end;

        local v641 = {
            CellSize = UDim2.fromOffset(176, 50),
            CellPadding = UDim2.fromOffset(8, 8),
            SortOrder = Enum.SortOrder.LayoutOrder
        };
        local UIGridLayout = Instance.new("UIGridLayout");

        for i, v in pairs(v641) do
            UIGridLayout[i] = v;
        end;

        if Frame24 then
            UIGridLayout.Parent = Frame24;
        end;

        for i, v in ipairs(BannerConfig.STANDARD_5STAR) do
            local v642 = u634.slId == v.id;
            local v643 = {
                BackgroundTransparency = 0.15,
                Text = "",
                AutoButtonColor = true,
                ZIndex = 24,
                LayoutOrder = i
            };
            local v644;

            if v642 then
                v644 = Color3.fromRGB(48, 36, 78);
            else
                v644 = Color3_fromRGB_ret12;
            end;

            v643.BackgroundColor3 = v644;
            local TextButton = Instance.new("TextButton");
            local u645 = v;

            for i2, v2 in pairs(v643) do
                TextButton[i2] = v2;
            end;

            if Frame24 then
                TextButton.Parent = Frame24;
            end;

            local v646 = {
                CornerRadius = UDim.new(0, 7)
            };
            local UICorner5 = Instance.new("UICorner");

            for i2, v2 in pairs(v646) do
                UICorner5[i2] = v2;
            end;

            if TextButton then
                UICorner5.Parent = TextButton;
            end;

            local v647;

            if v642 then
                v647 = Color3_fromRGB_ret5;
            else
                v647 = Color3.fromRGB(72, 118, 150);
            end;

            local v648 = {
                Transparency = 0.2,
                Color = v647,
                Thickness = v642 and 2 or 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            };
            local UIStroke2 = Instance.new("UIStroke");

            for i2, v2 in pairs(v648) do
                UIStroke2[i2] = v2;
            end;

            if TextButton then
                UIStroke2.Parent = TextButton;
            end;

            local v649 = makeItemSlot(TextButton, u645.id, 1, BannerConfig.RARITY_5, 38, 25);
            v649.AnchorPoint = Vector2.new(0, 0.5);
            v649.Position = UDim2.new(0, 6, 0.5, 0);
            v649.Active = false;
            local v650 = {
                BackgroundTransparency = 1,
                TextSize = 12,
                RichText = true,
                TextStrokeTransparency = 1,
                FontFace = FONT_SEMI or FONT_BODY,
                TextColor3 = Color3_fromRGB_ret,
                Text = itemDisplayName(u645.id) .. (v642 and "\n<font color=\"#6cee84\">[Selected]</font>" or ""),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel13 = Instance.new("TextLabel");

            for i2, v2 in pairs(v650) do
                TextLabel13[i2] = v2;
            end;

            if TextButton then
                TextLabel13.Parent = TextButton;
            end;

            TextLabel13.Position = UDim2.fromOffset(50, 4);
            TextLabel13.Size = UDim2.new(1, -54, 1, -8);
            TextLabel13.TextWrapped = true;
            TextLabel13.ZIndex = 25;
            TextButton.Activated:Connect(function() -- Line: 3218
                -- upvalues: u634 (copy), u645 (copy), GameAudio (ref), u3 (ref)
                if u634.slId == u645.id then
                    return;
                end;

                GameAudio.Play("DialogConfirm");

                if u3 then
                    u3("SetStarlight", u645.id);
                end;
            end);
        end;

        if u634.slId > 0 then
            local v651 = makeActionBtn(ScrollingFrame2, "CancelSL", "Cancel Starlight Trails", Color3.fromRGB(136, 48, 56), 13);
            v651.LayoutOrder = 4;
            v651.Size = UDim2.fromOffset(196, 36);
            v651.ZIndex = 24;
            v651.Activated:Connect(function() -- Line: 3230
                -- upvalues: GameAudio (ref), u3 (ref)
                GameAudio.Play("DialogCancel");

                if u3 then
                    u3("SetStarlight", 0);
                end;
            end);
        end;
    end;

    local function renderHatExchange() -- Line: 3237
        -- upvalues: u5 (ref), GuiService (ref), BannerConfig (ref), LocalPlayer (ref), InventoryConfig (ref), Players (ref), PlayerPolicy (ref), u473 (ref), u464 (copy), TextLabel9 (copy), clearModalBody (copy), ScrollingFrame2 (copy), drawItemOrGem (ref), FONT2 (ref), FONT_BODY (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret3 (ref), GameConsole (ref), Color3_fromRGB_ret15 (ref), u14 (ref), GameAudio (ref), closeModal (copy), u1 (ref), u454 (copy), u3 (ref)
        local v652 = not u5 and GuiService.SelectedObject ~= nil;
        local HAT_EXCHANGE_COST_ID = BannerConfig.HAT_EXCHANGE_COST_ID;
        local u653 = not LocalPlayer and 0 or InventoryConfig.Count(LocalPlayer, HAT_EXCHANGE_COST_ID);
        local v654 = true;
        local v655;

        if u5 then
            v655 = nil;
        else
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                v655 = PlayerPolicy.IsPaidTradeRestricted(LocalPlayer2) and "5-star pulls are account-bound in your region." or nil;
            else
                v655 = nil;
            end;
        end;

        if v655 == nil then
            if u653 > 0 then
                v654 = InventoryConfig.Bound(LocalPlayer, HAT_EXCHANGE_COST_ID) == u653;
            else
                v654 = false;
            end;
        end;

        local v656 = (v654 or u473.AbsoluteSize.X < 430) and 296 or 270;
        u464.Size = UDim2.fromOffset(math.min(432, u473.AbsoluteSize.X - 28), (math.min(v656, u473.AbsoluteSize.Y - 24)));
        TextLabel9.Text = "Hat Exchange";
        clearModalBody();

        local function itemRow(p657: number, p658: number, p659: string, p660) -- Line: 3247
            -- upvalues: ScrollingFrame2 (ref), drawItemOrGem (ref), FONT2 (ref), FONT_BODY (ref)
            local v661 = {
                BackgroundTransparency = 1,
                ZIndex = 23,
                LayoutOrder = p657,
                Size = UDim2.new(1, -8, 0, 40)
            };
            local v662 = ScrollingFrame2;
            local Frame24 = Instance.new("Frame");

            for i, v in pairs(v661) do
                Frame24[i] = v;
            end;

            if v662 then
                Frame24.Parent = v662;
            end;

            local v663 = {
                BackgroundTransparency = 1,
                ZIndex = 24,
                Size = UDim2.fromOffset(40, 40)
            };
            local Frame25 = Instance.new("Frame");

            for i, v in pairs(v663) do
                Frame25[i] = v;
            end;

            if Frame24 then
                Frame25.Parent = Frame24;
            end;

            drawItemOrGem(Frame25, p658, 1);
            local v664 = {
                BackgroundTransparency = 1,
                TextSize = 16,
                RichText = false,
                TextStrokeTransparency = 1,
                FontFace = FONT2 or FONT_BODY,
                TextColor3 = p660,
                Text = p659,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            };
            local TextLabel11 = Instance.new("TextLabel");

            for i, v in pairs(v664) do
                TextLabel11[i] = v;
            end;

            if Frame24 then
                TextLabel11.Parent = Frame24;
            end;

            TextLabel11.Position = UDim2.fromOffset(48, 0);
            TextLabel11.Size = UDim2.new(1, -48, 1, 0);
            TextLabel11.TextWrapped = true;
            TextLabel11.ZIndex = 24;
        end;

        itemRow(1, HAT_EXCHANGE_COST_ID, "Give 1 Seele Scythe (" .. u653 .. " owned)", Color3_fromRGB_ret);
        itemRow(2, BannerConfig.HAT_EXCHANGE_REWARD_ID, "Get 1 TrailBlaze Hat (Lv.1)", Color3_fromRGB_ret5);
        local v665 = "This exchange is permanent. Unnumbered scythes go first, then the highest serial. Your hat gets a new number.";

        if v654 then
            v665 = v665 .. " Your hat will be account-bound.";
        end;

        local v666 = ScrollingFrame2;
        local v667 = {
            BackgroundTransparency = 1,
            TextSize = 14,
            RichText = false,
            TextStrokeTransparency = 1,
            FontFace = FONT_BODY or FONT_BODY,
            TextColor3 = Color3_fromRGB_ret3,
            Text = v665,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel11 = Instance.new("TextLabel");

        for i, v in pairs(v667) do
            TextLabel11[i] = v;
        end;

        if v666 then
            TextLabel11.Parent = v666;
        end;

        TextLabel11.LayoutOrder = 3;
        TextLabel11.Size = UDim2.new(1, -8, 0, 0);
        TextLabel11.TextWrapped = true;
        TextLabel11.AutomaticSize = Enum.AutomaticSize.Y;
        TextLabel11.ZIndex = 23;
        local v668 = {
            LayoutOrder = 4,
            BackgroundTransparency = 1,
            ZIndex = 23,
            Size = UDim2.new(1, -8, 0, 48)
        };
        local v669 = ScrollingFrame2;
        local Frame24 = Instance.new("Frame");

        for i, v in pairs(v668) do
            Frame24[i] = v;
        end;

        if v669 then
            Frame24.Parent = v669;
        end;

        local v670, v671 = GameConsole.PixelButton(Frame24, "CancelHatExchange", Color3_fromRGB_ret15);
        local v672, v673 = GameConsole.PixelButton(Frame24, "ConfirmHatExchange", Color3.fromRGB(24, 110, 88));

        for _, v in ipairs({ v670, v672 }) do
            v.Size = UDim2.new(0.5, -5, 0, 48);
            v.ZIndex = 24;
        end;

        v671.Text = "Cancel";
        v671.TextSize = 15;
        v673.Text = "Exchange";
        v673.TextSize = 15;
        v672.Position = UDim2.new(0.5, 5, 0, 0);
        v670.NextSelectionRight = v672;
        v672.NextSelectionLeft = v670;

        if v652 then
            GuiService.SelectedObject = v670;
        end;

        v670.Activated:Connect(function() -- Line: 3288
            -- upvalues: u14 (ref), GameAudio (ref), closeModal (ref)
            if u14 ~= "hatExchange" then
                return;
            end;

            GameAudio.Play("DialogCancel");
            closeModal();
        end);
        v672.Activated:Connect(function() -- Line: 3293
            -- upvalues: u14 (ref), u653 (copy), u1 (ref), closeModal (ref), u454 (ref), BannerConfig (ref), GameAudio (ref), u3 (ref)
            if u14 ~= "hatExchange" then
                return;
            end;

            if u653 == 0 then
                u1.Notice("error", "You need 1 Seele Scythe.");

                return;
            end;

            closeModal();

            if not (u454.Visible and BannerConfig.HatExchangeActive(os.time())) then
                u1.Notice("error", "The hat exchange has ended.");

                return;
            end;

            GameAudio.Play("DialogConfirm");

            if u3 then
                u3("hatExchange");
            end;
        end);
    end;

    u21 = function() -- Line: 3309
        -- upvalues: Frame21 (copy), u14 (ref), renderStoreModal (copy), renderDetailsModal (copy), renderHistoryModal (copy), renderHatExchange (copy), renderStarlightModal (copy)
        if not (Frame21.Visible and u14) then
            return;
        end;

        if u14 == "store" then
            renderStoreModal();

            return;
        end;

        if u14 == "details" then
            renderDetailsModal();

            return;
        end;

        if u14 == "history" then
            renderHistoryModal();

            return;
        end;

        if u14 == "hatExchange" then
            renderHatExchange();

            return;
        end;

        if u14 == "starlight" then
            renderStarlightModal();
        end;
    end;

    ImageButton2.Activated:Connect(function() -- Line: 3318
        -- upvalues: GameAudio (ref), closeModal (copy)
        GameAudio.Play("DialogClose");
        closeModal();
    end);

    local function exploreCost(p674: number, p675: number, p676: number, p677: string) -- Line: 3328
        -- upvalues: BannerConfig (ref), formatNumber (ref)
        local v678 = p677 .. (p674 == 1 and "" or "s");

        if p674 <= p675 then
            return string.format("%d %s", p674, v678);
        end;

        local v679;

        if p674 == 1 then
            v679 = BannerConfig.COST_1X;
        else
            v679 = BannerConfig.COST_10X;
        end;

        if v679 <= p676 then
            return formatNumber(v679) .. " Lunarium";
        end;

        return string.format("Needs %d %s", p674, v678);
    end;

    local function enabledBanners() -- Line: 3337
        -- upvalues: u19 (ref), BannerConfig (ref)
        local v680 = {};
        local v681;

        if u19.petEnabled == nil then
            v681 = BannerConfig.PET_BANNER_LIVE;
        else
            v681 = u19.petEnabled == true;
        end;

        v680.pet = v681;
        v680.charm = u19.charmEnabled == true;
        v680.standardpet = u19.standardPetEnabled == true;
        v680.limited = u19.limitedEnabled ~= false;
        v680.character = u19.characterEnabled == true;
        v680.standard = u19.standardEnabled ~= false;

        return v680;
    end;

    local function bannerLook(p682, p683) -- Line: 3352
        -- upvalues: BannerConfig (ref), u19 (ref), itemPlainName (ref), GrowtopiaText (ref)
        if p682 == "pet" then
            local v684 = BannerConfig.FindPetDef(u19.petId or BannerConfig.PET_ROTATION[1].id) or BannerConfig.PET_ROTATION[1];
            local v685 = itemPlainName(v684.id);
            local v686 = {
                short = "Limited",
                kind = "PET",
                title = v684.title,
                accent = v684.accent,
                featured = v684.id,
                art = v684.id,
                hero = v684.hero,
                wordmark = v684.wordmark,
                railArt = v684.railArt
            };
            local v687;

            if u19.standardPetEnabled == true then
                v687 = string.format("A 5★ is <font color=\"#FFD24A\">%s</font> half the time. Miss, and the next 5★ is guaranteed.", v685);
            else
                v687 = string.format("Every 5★ is <font color=\"#FFD24A\">%s</font>.", v685);
            end;

            v686.rule = v687;

            return v686;
        end;

        if p682 == "charm" then
            local v688 = BannerConfig.FindCharmDef(u19.petId);
            local v689 = u19.charmId or v688.id;

            return {
                short = "Charms",
                kind = "CHARM",
                title = v688.title,
                accent = v688.accent,
                featured = v689,
                art = v689,
                wordmark = v688.wordmark,
                railArt = v688.railArt,
                rule = string.format("A 5★ is <font color=\"#FFD24A\">%s</font> 75%% of the time. Miss, and the next 5★ is it.", (itemPlainName(v689)))
            };
        end;

        if p682 == "standardpet" then
            local STANDARD_PET_LOOK = BannerConfig.STANDARD_PET_LOOK;
            local STANDARD_PET_IDS = BannerConfig.STANDARD_PET_IDS;
            local v690 = STANDARD_PET_IDS[os.time() // 10 % #STANDARD_PET_IDS + 1];

            return {
                short = "Standard",
                kind = "STANDARD",
                rule = "Every 5★ is one of 5 Battle Pets or 5 Starlight Charms, all equally likely.",
                title = STANDARD_PET_LOOK.title,
                accent = STANDARD_PET_LOOK.accent,
                featured = v690,
                art = STANDARD_PET_IDS[1]
            };
        end;

        if p682 == "limited" or p682 == "character" then
            local v691 = p682 == "character";
            local v692;

            if v691 then
                v692 = u19.characterId;
            else
                v692 = u19.limitedId;
            end;

            local v693 = BannerConfig.FindRotationDef(v691, v692);

            if not v693 then
                if v691 then
                    v693 = BannerConfig.CHARACTER_ROTATION[1];
                else
                    v693 = BannerConfig.LIMITED_ROTATION[1];
                end;
            end;

            return {
                title = v693.title,
                short = v691 and "Character" or "Limited",
                kind = v691 and "CHARACTER" or "ITEM",
                accent = v693.accent,
                featured = v693.id,
                art = v693.id,
                hero = v693.hero,
                wordmark = v693.wordmark,
                railArt = v693.railArt,
                rule = string.format("A 5★ is <font color=\"#FFD24A\">%s</font> half the time. Miss, and the next 5★ is it.", GrowtopiaText.Escape((itemPlainName(v693.id))))
            };
        end;

        local v694 = 0;

        if p683.slId > 0 then
            for _, v in ipairs(BannerConfig.STANDARD_5STAR) do
                if v.id == p683.slId then
                    v694 = p683.slId;
                    break;
                end;
            end;
        end;

        local v695 = {
            title = "Celestial Voyage",
            short = "Voyage",
            kind = "STANDARD",
            accent = Color3.fromRGB(110, 206, 255)
        };
        local v696;

        if v694 > 0 then
            v696 = v694;
        else
            v696 = BannerConfig.STANDARD_5STAR[1].id;
        end;

        v695.featured = v696;
        v695.art = BannerConfig.ITEM_GALACTIC_TOKEN;
        local v697;

        if v694 > 0 then
            v697 = string.format("Starlight path: <font color=\"#FFD24A\">%s</font>. Miss it once and the next 5★ is it.", GrowtopiaText.Escape((itemPlainName(v694))));
        else
            v697 = string.format("Every 5★ is one of %d rare items. Pick one with Starlight to chase it.", #BannerConfig.STANDARD_5STAR);
        end;

        v695.rule = v697;

        return v695;
    end;

    u20 = function() -- Line: 3408
        -- upvalues: enabledBanners (copy), u13 (ref), u372 (copy), u6 (ref), LocalPlayer (ref), BannerConfig (ref), bannerLook (copy), u157 (copy), formatNumber (ref), drawItemOrGem (ref), u159 (copy), u160 (copy), u375 (copy), u368 (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref), AssetImages (ref), Color3_fromRGB_ret (ref), InventoryChrome (ref), Color3_fromRGB_ret22 (ref), u373 (copy), u152 (copy), u365 (copy), ImageLabel (copy), TextLabel (copy), Frame7 (copy), ImageLabel2 (copy), u396 (copy), TextLabel2 (copy), TextLabel3 (copy), petHero (ref), StarlightCharmsConfig (ref), u425 (ref), ImageLabel4 (copy), u418 (copy), u424 (ref), heroRect (ref), PetSprites (ref), ImageLabel5 (copy), Frame14 (copy), u429 (copy), itemPlainName (ref), TextLabel8 (copy), sizeHero (copy), u403 (copy), Color3_fromRGB_ret5 (ref), u19 (ref), u452 (copy), u453 (copy), u454 (copy), Frame8 (copy), makeItemSlot (ref), GameAudio (ref), u22 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret7 (ref), fitCard (copy), u458 (copy), u459 (copy)
        local v698 = enabledBanners();

        if not v698[u13] then
            for _, v in ipairs(u372) do
                if v698[v.key] then
                    u13 = v.key;
                    break;
                end;
            end;
        end;

        local v699 = u13;
        local v700 = u6;
        local v701;

        if v700 then
            v701 = v700();
        else
            local Attribute = LocalPlayer:GetAttribute(BannerConfig.ATTRIBUTE);
            local Decode = BannerConfig.Decode;

            if typeof(Attribute) ~= "string" then
                Attribute = nil;
            end;

            v701 = Decode(Attribute);
        end;

        local v702 = BannerConfig.INDEX_BY_KEY[v699];
        local v703 = BannerConfig.UsesGalacticToken(v699);
        local v704 = BannerConfig.PityOf(v699);
        local v705 = bannerLook(v699, v701);
        u157.Text = formatNumber(v701.lu);
        local v706;

        if v703 then
            v706 = BannerConfig.ITEM_GALACTIC_TOKEN;
        else
            v706 = BannerConfig.ITEM_SPECIAL_TOKEN;
        end;

        local v707;

        if v703 then
            v707 = v701.gt;
        else
            v707 = v701.gst;
        end;

        drawItemOrGem(u159, v706, 1);
        u160.Text = formatNumber(v707);
        local v708 = {};

        for _, v in ipairs(u372) do
            local v709 = u375[v.key];
            local v710 = v698[v.key] == true;
            v709.btn.Visible = v710;

            if v710 then
                v708[v.group] = true;
                local v711;

                if v.key == v699 then
                    v711 = v705;
                else
                    v711 = bannerLook(v.key, v701);
                end;

                local v712 = v.key == v699;
                local v713;

                if u368.compact then
                    v713 = v711.short;
                else
                    v713 = v711.featured == 14366 and "Firefly\'s Sword" or v711.title;
                end;

                v709.name.Text = v713;
                v709.sub.Text = (v.key == "standard" or v.key == "standardpet") and "Standard" or "Limited";
                v709.sub.Visible = not u368.compact;
                local v714;

                if v712 then
                    v714 = Color3_fromRGB_ret2;
                else
                    v714 = Color3_fromRGB_ret3;
                end;

                v709.sub.TextColor3 = v714;

                if v709.artId ~= v711.art then
                    v709.artId = v711.art;
                    drawItemOrGem(v709.art, v711.art, 0.86);
                end;

                local railArt = v711.railArt;

                if railArt then
                    v709.btn.ImageTransparency = 1;
                    v709.artBg.Visible = true;
                    v709.artBg.Image = AssetImages.Get(railArt.sheet);
                    v709.artBg.ImageRectOffset = Vector2.new(railArt.x, railArt.y);
                    v709.artBg.ImageRectSize = Vector2.new(railArt.w, railArt.h);
                    local artBg = v709.artBg;
                    local v715;

                    if v712 then
                        v715 = Color3_fromRGB_ret;
                    else
                        v715 = Color3.fromRGB(168, 178, 198);
                    end;

                    artBg.ImageColor3 = v715;
                    v709.artStroke.Enabled = true;
                    local artStroke = v709.artStroke;
                    local v716;

                    if v712 then
                        v716 = v711.accent;
                    else
                        v716 = Color3.fromRGB(48, 88, 112);
                    end;

                    artStroke.Color = v716;
                    v709.artStroke.Thickness = v712 and 2 or 1.2;
                    v709.artStroke.Transparency = v712 and 0.04 or 0.25;
                    v709.art.Position = UDim2.new(0, 7, 0.5, 0);
                    v709.art.BackgroundColor3 = Color3.fromRGB(8, 22, 34);
                    v709.art.BackgroundTransparency = 0.14;
                    v709.artIconStroke.Enabled = true;
                    local artIconStroke = v709.artIconStroke;
                    local v717;

                    if v712 then
                        v717 = v711.accent;
                    else
                        v717 = Color3.fromRGB(58, 98, 120);
                    end;

                    artIconStroke.Color = v717;

                    if not u368.compact then
                        local v718 = 7 + (u368.railBtnH - 16) + 8;
                        v709.name.Size = UDim2.new(1, -v718 - 48, 0, 20);
                        v709.sub.Size = UDim2.new(1, -v718 - 48, 0, 15);
                    end;
                else
                    v709.btn.ImageTransparency = 0;
                    local v719;

                    if v712 then
                        v719 = InventoryChrome.ButtonColors.Primary;
                    else
                        v719 = InventoryChrome.ButtonColors.Secondary;
                    end;

                    v709.btn.ImageColor3 = v719;
                    v709.artBg.Visible = false;
                    v709.artStroke.Enabled = false;
                    v709.art.Position = UDim2.new(0, 7, 0.5, -2);
                    v709.art.BackgroundColor3 = Color3_fromRGB_ret22;
                    v709.art.BackgroundTransparency = 0;
                    v709.artIconStroke.Enabled = false;

                    if not u368.compact then
                        local v720 = 7 + (u368.railBtnH - 16) + 8;
                        v709.name.Size = UDim2.new(1, -v720 - 8, 0, 20);
                        v709.sub.Size = UDim2.new(1, -v720 - 8, 0, 15);
                    end;
                end;

                v709.btn.Size = UDim2.fromOffset(u368.railW + (v712 and 10 or 0), u368.railBtnH);
            end;
        end;

        for i, v in pairs(u373) do
            v.Visible = v708[i] == true;
        end;

        u152.Text = v705.title;
        local v721;

        if v699 == "charm" then
            v721 = BannerConfig.CharmDefById(v705.featured);
        else
            v721 = nil;
        end;

        local v722;

        if v699 == "limited" or v699 == "character" then
            v722 = BannerConfig.FindRotationDef(v699 == "character", v705.featured);
        else
            v722 = nil;
        end;

        local v723;

        if v699 == "pet" and v705.featured == 17000 then
            v723 = "petsun";
        elseif v699 == "pet" and v705.featured == 17106 then
            v723 = "petfyrefly";
        elseif v721 and v721.scene then
            v723 = v721.scene;
        elseif v722 and v722.scene then
            v723 = v722.scene;
        else
            v723 = v699;
        end;

        u365.show(v723, v705.accent);
        ImageLabel.ImageColor3 = v705.accent;
        local v724 = v699 == "standard" and true or v699 == "standardpet";
        local v725 = u368.cardW < 330;
        local v726;

        if v724 then
            v726 = v705.kind;
        elseif v725 then
            v726 = "LIMITED " .. v705.kind;
        else
            v726 = v705.kind .. " EVENT";
        end;

        TextLabel.Text = v726;
        local wordmark = v705.wordmark;

        if v705.featured == 14366 then
            Frame7.Size = UDim2.new(1, 0, 0, u368.compact and 48 or 62);
            ImageLabel2.Visible = false;
            u396.Visible = true;
            u396.RichText = true;
            u396.Size = UDim2.fromScale(1, 1);
            u396.Text = u368.compact and "<font size=\"13\" color=\"#FFD783\">BLAZING</font>\n<font size=\"18\" color=\"#83FFE0\">Metamorphosis</font>" or "<font size=\"18\" color=\"#FFD783\">BLAZING</font>\n<font size=\"28\" color=\"#83FFE0\">Metamorphosis</font>";
        elseif wordmark then
            local math_max_ret = math.max(120, u368.cardW - 17 - 24);
            local math_floor_ret = math.floor((u368.compact and 44 or 68) * wordmark.w / wordmark.h);
            local math_min_ret = math.min(math_max_ret, math_floor_ret);
            local math_floor_ret2 = math.floor(math_min_ret * wordmark.h / wordmark.w);
            local math_max_ret2 = math.max(24, math_floor_ret2);
            Frame7.Size = UDim2.new(1, 0, 0, math_max_ret2);
            u396.Visible = false;
            u396.Text = "";
            ImageLabel2.Visible = true;
            ImageLabel2.Image = AssetImages.Get(wordmark.sheet);
            ImageLabel2.ImageRectOffset = Vector2.new(wordmark.x, wordmark.y);
            ImageLabel2.ImageRectSize = Vector2.new(wordmark.w, wordmark.h);
            ImageLabel2.Size = UDim2.fromOffset(math_min_ret, math_max_ret2);
        else
            local v727 = u368.compact and 26 or 32;
            Frame7.Size = UDim2.new(1, 0, 0, v727);
            ImageLabel2.Visible = false;
            u396.Visible = true;
            u396.RichText = false;
            u396.Size = UDim2.new(1, 0, 0, v727);
            u396.Text = v705.title;
        end;

        TextLabel2.Text = v724 and "Always open  ·  Galactic Tokens" or (v725 and "Can change anytime." or "Limited availability. Can change anytime.");
        local v728 = v699 ~= "charm" and {} or BannerConfig.CharmFeatured4(v705.featured);
        TextLabel3.Text = v705.rule .. (#v728 <= 0 and "\n<font color=\"#B8DAEB\">Every 10 Explores give a 4★ or better.</font>" or string.format("\n<font color=\"#B8DAEB\">Every 10 Explores give a 4★ or better, and a 4★ is a featured charm %d%% of the time.</font>", (math.round(BannerConfig.CHARM_FEATURED4_WIN * 100))));
        local featured = v705.featured;
        local v729 = v705.hero or petHero(featured);
        local v730 = BannerConfig.CharmOf(featured);
        local v731;

        if v730 then
            v731 = StarlightCharmsConfig.Get(v730);
        else
            v731 = nil;
        end;

        u425 = v731 ~= nil;

        if v731 then
            local CELL_W = StarlightCharmsConfig.CELL_W;
            local CELL_H = StarlightCharmsConfig.CELL_H;
            ImageLabel4.Visible = true;
            u418.slot.Visible = false;
            ImageLabel4.Image = AssetImages.Get(StarlightCharmsConfig.SHEET);
            ImageLabel4.ImageRectOffset = Vector2.new(v731.col * CELL_W, v731.row * CELL_H);
            ImageLabel4.ImageRectSize = Vector2.new(CELL_W, CELL_H);
            u424 = nil;
        elseif v729 then
            ImageLabel4.Visible = true;
            u418.slot.Visible = false;
            ImageLabel4.Image = AssetImages.Get(v729.sheet);
            local v732, v733 = heroRect(v729, os.clock());
            ImageLabel4.ImageRectOffset = v732;
            ImageLabel4.ImageRectSize = v733;
            u424 = v729;
            local v734;

            if u13 == "pet" then
                v734 = PetSprites[featured] and PetSprites[featured].big;
            else
                v734 = nil;
            end;

            local v735;

            if v734 then
                v735 = v734.aura;
            else
                v735 = v734;
            end;

            ImageLabel5.Image = AssetImages.Get(not v735 and "sunpaw.png" or v734.sheet);
            local v736;

            if v735 then
                v736 = Vector2.new(v735.x, v735.y);
            else
                v736 = Vector2.new(384, 64);
            end;

            ImageLabel5.ImageRectOffset = v736;
            local v737;

            if v735 then
                v737 = Vector2.new(v735.size, v735.size);
            else
                v737 = Vector2.new(64, 64);
            end;

            ImageLabel5.ImageRectSize = v737;
        else
            ImageLabel4.Visible = false;
            u418.slot.Visible = true;
            drawItemOrGem(Frame14, featured, 1);
            u424 = nil;
        end;

        u429.Text = itemPlainName(featured);
        local v738 = BannerConfig.ABILITIES[featured];
        local v739;

        if v731 then
            v739 = string.format("Starlight Charm  ·  %s", v731.role);
        else
            v739 = not v738 and "" or v738.short;
        end;

        TextLabel8.Text = v739;
        sizeHero();
        local v740 = v701.p5[v702] or 0;
        local v741 = v701.p4[v702] or 0;
        local v742 = v704.softPity <= v740;
        local math_max_ret = math.max(1, v704.maxPity4 - v741);
        local count = u403.count;
        local v743;

        if u368.compact then
            v743 = string.format("Pity <font color=\"#FFD24A\">%d</font> / %d", v740, v704.maxPity);
        else
            v743 = string.format("Pity <font color=\"#FFD24A\">%d</font> / %d   <font color=\"#B8DAEB\">·  4★ within %d</font>", v740, v704.maxPity, math_max_ret);
        end;

        count.Text = v743;
        local v744 = u368.compact and "Next" or "Next Explore";
        u403.fill.Size = UDim2.fromScale(math.clamp(v740 / v704.maxPity, 0, 1), 1);
        local fill = u403.fill;
        local v745;

        if v742 then
            v745 = Color3.fromRGB(255, 150, 90);
        else
            v745 = Color3_fromRGB_ret5;
        end;

        fill.BackgroundColor3 = v745;
        u403.soft.Position = UDim2.fromScale(v704.softPity / v704.maxPity, 0.5);

        if v740 + 1 >= v704.maxPity then
            u403.next.TextSize = u368.cardW < 235 and 11 or 12;
            u403.next.Text = v744 .. ": <font color=\"#FFD24A\">5★ 100% guaranteed</font>";
        elseif v741 + 1 >= v704.maxPity4 then
            u403.next.TextSize = u368.cardW < 235 and 11 or 12;
            u403.next.Text = v744 .. ": <font color=\"#CA84FF\">4★ 100% guaranteed</font>";
        else
            local v746, v747 = BannerConfig.NextChances(v699, v740, v741);
            local v748 = v746 * 100;
            local v749 = v747 * 100;
            local math_max_ret2 = math.max(0, 100 - v748 - v749);

            if u368.cardW >= 355 then
                u403.next.TextSize = 12;
                u403.next.Text = string.format("Next: <font color=\"#FFD24A\">5★ %.3f%%</font> · <font color=\"#CA84FF\">4★ %.3f%%</font> · <font color=\"#58D6FF\">3★ %.3f%%</font>", v748, v749, math_max_ret2);
            elseif u368.cardW >= 265 then
                u403.next.TextSize = 11;
                u403.next.Text = string.format("Next: <font color=\"#FFD24A\">5★ %.1f%%</font> · <font color=\"#CA84FF\">4★ %.1f%%</font> · <font color=\"#58D6FF\">3★ %.1f%%</font>", v748, v749, math_max_ret2);
            else
                u403.next.TextSize = 10;
                u403.next.Text = string.format("<font color=\"#FFD24A\">5★ %.1f%%</font> · <font color=\"#CA84FF\">4★ %.1f%%</font> · <font color=\"#58D6FF\">3★ %.1f%%</font>", v748, v749, math_max_ret2);
            end;
        end;

        if v699 == "standard" then
            u403.mode.Text = v701.slPt >= 1 and "<font color=\"#6CEE84\">Starlight ready</font>" or "Starlight 0 / 1";
        elseif v699 == "standardpet" then
            u403.mode.Text = "No 50/50";
        elseif v699 == "pet" and u19.standardPetEnabled ~= true then
            u403.mode.Text = "<font color=\"#6CEE84\">Every 5★ featured</font>";
        else
            u403.mode.Text = v701.ro[v699 == "character" and 2 or (v699 == "pet" and 3 or (v699 == "charm" and 4 or 1))] == false and "<font color=\"#6CEE84\">Next 5★: featured</font>" or (v742 and "<font color=\"#FF9A5A\">Odds rising</font>" or (v699 == "charm" and "75 / 25" or "50 / 50"));
        end;

        u452.Visible = v699 == "standard";
        u453.Text = string.format("Starlight (%d/1)", v701.slPt);
        local v750;

        if v699 == "limited" then
            v750 = v698.limited and BannerConfig.HatExchangeActive(os.time());
        else
            v750 = false;
        end;

        u454.Visible = v750;

        for _, child in ipairs(Frame8:GetChildren()) do
            if not child:IsA("UIListLayout") then
                child:Destroy();
            end;
        end;

        local v751 = u368.compact and 38 or 42;
        local math_floor_ret = math.floor((u368.cardW - 17 - 24 + 6) / (v751 + 6));
        local math_max_ret2 = math.max(1, math_floor_ret);
        local v752 = {};
        local v753, v754 = BannerConfig.Pools(v699);
        local v755;

        if #v728 > 0 then
            v755 = table.clone(v728);

            for _, v in ipairs(BannerConfig.WithoutRewards(v754, v728)) do
                table.insert(v755, v);
            end;
        else
            v755 = v754;
        end;

        if v699 == "standardpet" or v699 == "standard" then
            for i = 1, math.min(math_max_ret2 - 2, #v753) do
                table.insert(v752, v753[i]);
                local _ = i;
            end;
        else
            table.insert(v752, {
                count = 1,
                rarity = 2,
                id = featured
            });
        end;

        for i = 1, #v755 do
            if math_max_ret2 <= #v752 then
                break;
            end;

            table.insert(v752, v755[i]);
            local _ = i;
        end;

        for i, v in ipairs(v752) do
            local v756 = makeItemSlot(Frame8, v.id, v.count, v.rarity, v751, 14);
            v756.LayoutOrder = i;
            v756.Activated:Connect(function() -- Line: 3668
                -- upvalues: GameAudio (ref), u22 (ref), v (copy), itemPlainName (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret7 (ref)
                GameAudio.Play("InventorySelect");

                if u22 then
                    local string_format_ret = string.format("%s  %s", v.rarity == 2 and "5★" or (v.rarity == 1 and "4★" or "3★"), (itemPlainName(v.id)));
                    local v757;

                    if v.rarity == 2 then
                        v757 = Color3_fromRGB_ret5;
                    elseif v.rarity == 1 then
                        v757 = Color3_fromRGB_ret6;
                    else
                        v757 = Color3_fromRGB_ret7;
                    end;

                    u22(string_format_ret, v757);
                end;
            end);
        end;

        fitCard();
        local v758 = v703 and "Galactic Token" or "Special Token";
        drawItemOrGem(u458.icon, v706, 1);
        drawItemOrGem(u459.icon, v706, 1);
        u458.main.Text = "Explore ×1";
        u459.main.Text = "Explore ×10";
        local sub = u458.sub;
        local lu = v701.lu;
        local v759 = v758 .. "";
        local v760;

        if v707 >= 1 then
            v760 = string.format("%d %s", 1, v759);
        else
            local COST_1X = BannerConfig.COST_1X;

            if COST_1X <= lu then
                v760 = formatNumber(COST_1X) .. " Lunarium";
            else
                v760 = string.format("Needs %d %s", 1, v759);
            end;
        end;

        sub.Text = v760;
        local sub2 = u459.sub;
        local lu2 = v701.lu;
        local v761 = v758 .. "s";
        local v762;

        if v707 >= 10 then
            v762 = string.format("%d %s", 10, v761);
        else
            local COST_10X = BannerConfig.COST_10X;

            if COST_10X <= lu2 then
                v762 = formatNumber(COST_10X) .. " Lunarium";
            else
                v762 = string.format("Needs %d %s", 10, v761);
            end;
        end;

        sub2.Text = v762;
    end;

    local function slide(u763: userdata, p764, p765, p766: number) -- Line: 3694
        -- upvalues: u370 (copy), TweenService (ref)
        local v767 = u370[u763];

        if v767 then
            v767:Cancel();
        end;

        u763.Position = p764;
        local u768 = TweenService:Create(u763, TweenInfo.new(p766, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            Position = p765
        });
        u370[u763] = u768;
        u768.Completed:Once(function() -- Line: 3700
            -- upvalues: u370 (ref), u763 (copy), u768 (copy)
            if u370[u763] == u768 then
                u370[u763] = nil;
            end;
        end);
        u768:Play();
    end;

    u24 = function() -- Line: 3705
        -- upvalues: GuiService (ref), Frame20 (copy), TweenService (ref), slide (copy), ScrollingFrame (copy), u368 (copy), u389 (copy)
        if GuiService.ReducedMotionEnabled then
            return;
        end;

        Frame20.Visible = true;
        Frame20.BackgroundTransparency = 0;
        local v769 = TweenService:Create(Frame20, TweenInfo.new(0.28, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        });
        v769.Completed:Connect(function() -- Line: 3710
            -- upvalues: Frame20 (ref)
            Frame20.Visible = false;
        end);
        v769:Play();
        slide(ScrollingFrame, u368.railPos + UDim2.fromOffset(-16, 0), u368.railPos, 0.28);
        slide(u389, u368.cardPos + UDim2.fromOffset(12, 0), u368.cardPos, 0.28);
    end;

    local function _() -- Line: 3715
        -- upvalues: GuiService (ref), slide (copy), u389 (copy), u368 (copy), u418 (copy), TweenService (ref)
        if GuiService.ReducedMotionEnabled then
            return;
        end;

        slide(u389, u368.cardPos + UDim2.fromOffset(10, 0), u368.cardPos, 0.2);
        u418.scale.Scale = 0.9;
        TweenService:Create(u418.scale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end;

    local Color3_fromRGB_ret26 = Color3.fromRGB(214, 255, 140);
    local u770 = {
        [0] = {
            name = "3★",
            cell = 0,
            main = Color3.fromRGB(110, 180, 255),
            deep = Color3.fromRGB(26, 58, 120),
            fill = Color3.fromRGB(18, 38, 74)
        },
        [1] = {
            name = "4★",
            cell = 2,
            main = Color3.fromRGB(202, 140, 255),
            deep = Color3.fromRGB(70, 36, 132),
            fill = Color3.fromRGB(44, 26, 82)
        },
        [2] = {
            name = "5★",
            cell = 4,
            main = Color3.fromRGB(255, 206, 70),
            deep = Color3.fromRGB(138, 82, 16),
            fill = Color3.fromRGB(70, 46, 12)
        }
    };
    local v771 = {
        Name = "Camera",
        BackgroundTransparency = 1,
        ZIndex = 36,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame24 = Instance.new("Frame");
    local u772 = {};

    for i, v in pairs(v771) do
        Frame24[i] = v;
    end;

    if Frame22 then
        Frame24.Parent = Frame22;
    end;

    u772.camera = Frame24;
    local v773 = {
        Name = "Sky",
        BackgroundTransparency = 1,
        ZIndex = 36,
        Size = UDim2.fromScale(1, 1)
    };
    local camera = u772.camera;
    local Frame25 = Instance.new("Frame");

    for i, v in pairs(v773) do
        Frame25[i] = v;
    end;

    if camera then
        Frame25.Parent = camera;
    end;

    u772.sky = Frame25;
    local v774 = {
        Name = "Tint",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 37,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_fromRGB_ret
    };
    local camera2 = u772.camera;
    local Frame26 = Instance.new("Frame");

    for i, v in pairs(v774) do
        Frame26[i] = v;
    end;

    if camera2 then
        Frame26.Parent = camera2;
    end;

    u772.tint = Frame26;
    local tint = u772.tint;
    local UIGradient3 = Instance.new("UIGradient");

    for i, v in pairs({
        Rotation = 90
    }) do
        UIGradient3[i] = v;
    end;

    if tint then
        UIGradient3.Parent = tint;
    end;

    u772.tintGrad = UIGradient3;
    local v775 = {
        Name = "Halo",
        BackgroundTransparency = 1,
        ZIndex = 38,
        Size = UDim2.fromScale(1, 1)
    };
    local camera3 = u772.camera;
    local Frame27 = Instance.new("Frame");

    for i, v in pairs(v775) do
        Frame27[i] = v;
    end;

    if camera3 then
        Frame27.Parent = camera3;
    end;

    u772.halo = Frame27;
    local v776 = {
        Name = "Fx",
        BackgroundTransparency = 1,
        ZIndex = 39,
        Size = UDim2.fromScale(1, 1)
    };
    local camera4 = u772.camera;
    local Frame28 = Instance.new("Frame");

    for i, v in pairs(v776) do
        Frame28[i] = v;
    end;

    if camera4 then
        Frame28.Parent = camera4;
    end;

    u772.fx = Frame28;
    local v777 = {
        Name = "Showcase",
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 40,
        Size = UDim2.fromScale(1, 1)
    };
    local camera5 = u772.camera;
    local Frame29 = Instance.new("Frame");

    for i, v in pairs(v777) do
        Frame29[i] = v;
    end;

    if camera5 then
        Frame29.Parent = camera5;
    end;

    u772.show = Frame29;
    local v778 = {
        Name = "Results",
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 41,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame30 = Instance.new("Frame");

    for i, v in pairs(v778) do
        Frame30[i] = v;
    end;

    if Frame22 then
        Frame30.Parent = Frame22;
    end;

    u772.results = Frame30;
    local v779 = {
        Name = "Flash",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 50,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_fromRGB_ret
    };
    local Frame31 = Instance.new("Frame");

    for i, v in pairs(v779) do
        Frame31[i] = v;
    end;

    if Frame22 then
        Frame31.Parent = Frame22;
    end;

    u772.flash = Frame31;
    local u780 = makeActionBtn(Frame22, "Skip", "Skip", Color3_fromRGB_ret18, 14);
    u780.AnchorPoint = Vector2.new(1, 0);
    u780.Position = UDim2.new(1, -16, 0, 14);
    u780.Size = UDim2.fromOffset(84, 36);
    u780.ZIndex = 51;
    local v781 = {
        Name = "Slot",
        BackgroundTransparency = 1,
        ZIndex = 41,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.66, 0.46),
        Size = UDim2.fromOffset(200, 200),
        Image = AssetImages.Get("gui_itembox.png"),
        ImageRectSize = Vector2.new(40, 40),
        ResampleMode = Enum.ResamplerMode.Pixelated
    };
    local show = u772.show;
    local ImageLabel6 = Instance.new("ImageLabel");

    for i, v in pairs(v781) do
        ImageLabel6[i] = v;
    end;

    if show then
        ImageLabel6.Parent = show;
    end;

    u772.slot = ImageLabel6;
    local slot2 = u772.slot;
    local UIScale2 = Instance.new("UIScale");

    for i, v in pairs({
        Scale = 1
    }) do
        UIScale2[i] = v;
    end;

    if slot2 then
        UIScale2.Parent = slot2;
    end;

    u772.slotScale = UIScale2;
    local v782 = {
        Name = "Art",
        BackgroundTransparency = 1,
        ZIndex = 42,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.84, 0.84)
    };
    local slot3 = u772.slot;
    local Frame32 = Instance.new("Frame");

    for i, v in pairs(v782) do
        Frame32[i] = v;
    end;

    if slot3 then
        Frame32.Parent = slot3;
    end;

    u772.art = Frame32;
    local v783 = {
        Name = "Hero",
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 41,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.66, 0.46),
        Size = UDim2.fromOffset(300, 300),
        ScaleType = Enum.ScaleType.Fit,
        ResampleMode = Enum.ResamplerMode.Pixelated
    };
    local show2 = u772.show;
    local ImageLabel7 = Instance.new("ImageLabel");

    for i, v in pairs(v783) do
        ImageLabel7[i] = v;
    end;

    if show2 then
        ImageLabel7.Parent = show2;
    end;

    u772.heroArt = ImageLabel7;
    local heroArt = u772.heroArt;
    local UIScale3 = Instance.new("UIScale");

    for i, v in pairs({
        Scale = 1
    }) do
        UIScale3[i] = v;
    end;

    if heroArt then
        UIScale3.Parent = heroArt;
    end;

    u772.heroScale = UIScale3;
    local show3 = u772.show;
    local Color3_fromRGB_ret27 = Color3.fromRGB(8, 12, 28);
    local v784 = GameConsole.Box("ImageLabel", show3, "Plate", Color3_fromRGB_ret27, 0.15);
    local ChatFill3 = v784:FindFirstChild("ChatFill");

    if ChatFill3 then
        ChatFill3.Name = "Fill";
    end;

    u772.plate = v784;
    u772.plate.AnchorPoint = Vector2.new(0, 0.5);
    u772.plate.Position = UDim2.fromScale(0.05, 0.5);
    u772.plate.Size = UDim2.fromOffset(360, 150);
    u772.plate.ZIndex = 42;
    local v785 = {
        BackgroundTransparency = 1,
        ZIndex = 43,
        Position = UDim2.fromOffset(7, 8),
        Size = UDim2.new(1, -17, 1, -18)
    };
    local plate = u772.plate;
    local Frame33 = Instance.new("Frame");

    for i, v in pairs(v785) do
        Frame33[i] = v;
    end;

    if plate then
        Frame33.Parent = plate;
    end;

    u772.plateIn = Frame33;
    local v786 = {
        BackgroundTransparency = 1,
        ZIndex = 44,
        Position = UDim2.fromOffset(14, 12),
        Size = UDim2.new(1, -28, 0, 32)
    };
    local plateIn = u772.plateIn;
    local Frame34 = Instance.new("Frame");

    for i, v in pairs(v786) do
        Frame34[i] = v;
    end;

    if plateIn then
        Frame34.Parent = plateIn;
    end;

    u772.starsHolder = Frame34;
    u772.name = textLabel(u772.plateIn, "Name", "", 26, Color3_fromRGB_ret, 44, false, false, FONT_EXTRA);
    u772.name.Position = UDim2.fromOffset(14, 48);
    u772.name.Size = UDim2.new(1, -28, 0, 32);
    local v787 = {
        Name = "New",
        BorderSizePixel = 0,
        ZIndex = 44,
        Position = UDim2.fromOffset(14, 86),
        Size = UDim2.fromOffset(46, 18),
        BackgroundColor3 = ACCENT
    };
    local plateIn2 = u772.plateIn;
    local Frame35 = Instance.new("Frame");

    for i, v in pairs(v787) do
        Frame35[i] = v;
    end;

    if plateIn2 then
        Frame35.Parent = plateIn2;
    end;

    u772.newTag = Frame35;
    local newTag = u772.newTag;
    local v788 = {
        Name = "Text",
        BackgroundTransparency = 1,
        TextSize = 12,
        RichText = false,
        Text = "NEW",
        TextStrokeTransparency = 1,
        ZIndex = 45,
        FontFace = FONT or FONT,
        TextColor3 = Color3.fromRGB(19, 38, 12),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel11 = Instance.new("TextLabel");

    for i, v in pairs(v788) do
        TextLabel11[i] = v;
    end;

    if newTag then
        TextLabel11.Parent = newTag;
    end;

    TextLabel11.Size = UDim2.fromScale(1, 1);
    TextLabel11.TextXAlignment = Enum.TextXAlignment.Center;
    local plateIn3 = u772.plateIn;
    local v789 = {
        Name = "Status",
        BackgroundTransparency = 1,
        TextSize = 14,
        RichText = true,
        Text = "",
        TextStrokeTransparency = 1,
        ZIndex = 44,
        FontFace = FONT_MEDIUM or FONT,
        TextColor3 = Color3_fromRGB_ret3,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel12 = Instance.new("TextLabel");

    for i, v in pairs(v789) do
        TextLabel12[i] = v;
    end;

    if plateIn3 then
        TextLabel12.Parent = plateIn3;
    end;

    u772.status = TextLabel12;
    u772.status.Position = UDim2.fromOffset(14, 108);
    u772.status.Size = UDim2.new(1, -28, 0, 20);
    u772.counter = textLabel(u772.show, "Counter", "", 15, Color3_fromRGB_ret3, 44, false, false, FONT_SEMI);
    u772.counter.Position = UDim2.fromOffset(20, 18);
    u772.counter.Size = UDim2.fromOffset(160, 22);
    local show4 = u772.show;
    local v790 = {
        Name = "Hint",
        BackgroundTransparency = 1,
        TextSize = 14,
        RichText = false,
        Text = "Tap to continue",
        TextStrokeTransparency = 1,
        ZIndex = 44,
        FontFace = FONT_MEDIUM or FONT,
        TextColor3 = Color3_fromRGB_ret4,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel13 = Instance.new("TextLabel");

    for i, v in pairs(v790) do
        TextLabel13[i] = v;
    end;

    if show4 then
        TextLabel13.Parent = show4;
    end;

    u772.hint = TextLabel13;
    u772.hint.AnchorPoint = Vector2.new(0.5, 1);
    u772.hint.Position = UDim2.new(0.5, 0, 1, -18);
    u772.hint.Size = UDim2.new(0.6, 0, 0, 20);
    u772.hint.TextXAlignment = Enum.TextXAlignment.Center;
    local v791, v792, v793 = walletChip(u772.show, "Bonus", BannerConfig.ITEM_AURORA_SHARD, 44, false);
    u772.bonusChip = v791;
    u772.bonusIcon = v792;
    u772.bonusText = v793;
    u772.bonusChip.Active = false;
    u772.bonusChip.Selectable = false;
    u772.bonusChip.AnchorPoint = Vector2.new(1, 1);
    u772.bonusChip.Position = UDim2.new(1, -18, 1, -48);
    u772.bonusChip.Size = UDim2.fromOffset(150, 36);
    u772.resTitle = textLabel(u772.results, "Title", "", 24, Color3_fromRGB_ret, 42, false, false, FONT_EXTRA);
    u772.resTitle.AnchorPoint = Vector2.new(0.5, 0);
    u772.resTitle.Position = UDim2.new(0.5, 0, 0, 16);
    u772.resTitle.Size = UDim2.new(0.8, 0, 0, 32);
    u772.resTitle.TextXAlignment = Enum.TextXAlignment.Center;
    local resTitle = u772.resTitle;
    local UIScale4 = Instance.new("UIScale");

    for i, v in pairs({
        Scale = 1
    }) do
        UIScale4[i] = v;
    end;

    if resTitle then
        UIScale4.Parent = resTitle;
    end;

    u772.resTitleScale = UIScale4;
    local v794 = {
        Name = "Grid",
        BackgroundTransparency = 1,
        ZIndex = 42,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.48)
    };
    local results = u772.results;
    local Frame36 = Instance.new("Frame");

    for i, v in pairs(v794) do
        Frame36[i] = v;
    end;

    if results then
        Frame36.Parent = results;
    end;

    u772.grid = Frame36;
    local v795 = {
        Name = "Rebates",
        BackgroundTransparency = 1,
        ZIndex = 42,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -74),
        Size = UDim2.fromOffset(340, 36)
    };
    local results2 = u772.results;
    local Frame37 = Instance.new("Frame");

    for i, v in pairs(v795) do
        Frame37[i] = v;
    end;

    if results2 then
        Frame37.Parent = results2;
    end;

    u772.rebates = Frame37;
    local v796 = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local rebates = u772.rebates;
    local UIListLayout8 = Instance.new("UIListLayout");

    for i, v in pairs(v796) do
        UIListLayout8[i] = v;
    end;

    if rebates then
        UIListLayout8.Parent = rebates;
    end;

    u772.doneBtn = makeActionBtn(u772.results, "Done", "Done", Color3_fromRGB_ret18, 15);
    u772.doneBtn.AnchorPoint = Vector2.new(1, 1);
    u772.doneBtn.Position = UDim2.new(0.5, -6, 1, -18);
    u772.doneBtn.Size = UDim2.fromOffset(140, 46);
    u772.doneBtn.ZIndex = 43;
    u772.again = exploreButton(u772.results, "Again", Color3_fromRGB_ret14, 43);
    u772.again.btn.AnchorPoint = Vector2.new(0, 1);
    u772.again.btn.Position = UDim2.new(0.5, 6, 1, -18);
    u772.again.btn.Size = UDim2.fromOffset(200, 46);
    local Random_new_ret = Random.new();
    local u797 = BannerFX.NewStage();
    local u798 = {};
    local u799 = {};
    local u800 = 0;
    local u801 = nil;
    local u802 = false;
    local u803 = 0;
    local u804 = 0;
    local u805 = 0;
    local u806 = nil;
    local u807 = 1;

    local function tween(p808: userdata, p809: number, p810: table, p811: any, p812: any) -- Line: 3864
        -- upvalues: TweenService (ref)
        local v813 = TweenService:Create(p808, TweenInfo.new(p809, p811 or Enum.EasingStyle.Quad, p812 or Enum.EasingDirection.Out), p810);
        v813:Play();

        return v813;
    end;

    local function square(p814: userdata, p815: number, p816, p817: number, p818: number) -- Line: 3870
        local v819 = {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(p815, p815),
            BackgroundColor3 = p816,
            BackgroundTransparency = p817,
            ZIndex = p818
        };
        local Frame38 = Instance.new("Frame");

        for i, v in pairs(v819) do
            Frame38[i] = v;
        end;

        if p814 then
            Frame38.Parent = p814;
        end;

        return Frame38;
    end;

    local function spawn(p820, p821, p822: number, p823: number, p824, p825: number, p826: number, p827: number?) -- Line: 3882
        -- upvalues: square (copy), u772 (copy), u798 (copy)
        local v828 = square(u772.fx, p822, p824, p825, 40);
        v828.Position = UDim2.fromOffset(p820.X, p820.Y);
        table.insert(u798, {
            age = 0,
            gui = v828,
            pos = p820,
            vel = p821,
            life = p826,
            s0 = p822,
            s1 = p823,
            a0 = p825,
            drag = p827 or 1
        });
    end;

    local function burst(p829, p830, p831: number, p832: number) -- Line: 3889
        -- upvalues: Random_new_ret (copy), BannerFX (ref), spawn (copy), Color3_fromRGB_ret (ref)
        for i = 1, p831 do
            local v833 = i / p831 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.2, 0.2);
            local v834 = Vector2.new(math.cos(v833), (math.sin(v833))) * p832 * Random_new_ret:NextNumber(0.55, 1.15);
            local v835 = BannerFX.Snap(Random_new_ret:NextNumber(4, 10));
            local v836;

            if i % 3 == 0 then
                v836 = Color3_fromRGB_ret;
            else
                v836 = p830;
            end;

            spawn(p829, v834, v835, 2, v836, 0, Random_new_ret:NextNumber(0.45, 0.8), 0.92);
            local _ = i;
        end;
    end;

    local function shake(p837: number, p838: number) -- Line: 3898
        -- upvalues: u804 (ref), u803 (ref), u805 (ref)
        u804 = p837;
        u803 = u805 + p838;
    end;

    local function flash(p839, p840: number, p841: number) -- Line: 3903
        -- upvalues: u772 (copy), TweenService (ref)
        u772.flash.BackgroundColor3 = p839;
        u772.flash.BackgroundTransparency = p840;
        TweenService:Create(u772.flash, TweenInfo.new(p841, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
    end;

    local function pullSongOf(p842: string, p843: number, p844: number, p845: number, p846: number, p847: number, p848: number, p849: number, p850: number, p851: number) -- Line: 3922
        return table.freeze({
            cue = p842,
            period = p843,
            beat0 = p844,
            start = p844 + p845 * p843 - 0.03,
            fall = p844 + p846 * p843,
            drop = p844 + p847 * p843,
            show3 = p848,
            show4 = p849,
            strong = p850,
            length = p851
        });
    end;

    local u852 = {
        PullTheme = table.freeze({
            cue = "PullTheme",
            period = 0.49914,
            beat0 = 0.062,
            start = 0.53114,
            fall = 4.55426,
            drop = 5.55254,
            show3 = 2,
            show4 = 4,
            strong = 0,
            length = 64.75
        }),
        PullTheme5 = table.freeze({
            cue = "PullTheme5",
            period = 0.66202,
            beat0 = 0.172,
            start = 5.43816,
            fall = 8.778260000000001,
            drop = 10.764320000000001,
            show3 = 1,
            show4 = 3,
            strong = 1,
            length = 92.78
        })
    };
    local PullTheme = u852.PullTheme;
    local u853 = 0;
    local u854 = 0;
    local u855 = 0;
    local u856 = nil;
    local u857 = nil;
    local u858 = "idle";
    local Vector2_zero = Vector2.zero;
    local u859 = nil;

    local function songNow() -- Line: 3946
        -- upvalues: u5 (ref), GameAudio (ref), PullTheme (ref), u853 (ref), u854 (ref), u855 (ref)
        local v860;

        if u5 then
            v860 = nil;
        else
            v860 = GameAudio.ScreenMusicTime();
        end;

        local v861 = v860 or PullTheme.start + (os.clock() - u853);

        if v861 + 1 < u854 then
            u855 = u855 + 1;
        end;

        u854 = v861;

        return v861 + u855 * PullTheme.length;
    end;

    local function beatTime(p862: number) -- Line: 3954
        -- upvalues: PullTheme (ref)
        return PullTheme.beat0 + p862 * PullTheme.period;
    end;

    local function nextBeat(p863: number, p864: boolean?) -- Line: 3959
        -- upvalues: PullTheme (ref)
        local math_ceil_ret = math.ceil((p863 - PullTheme.beat0) / PullTheme.period - 0.001);

        if p864 and math_ceil_ret % 2 ~= PullTheme.strong then
            math_ceil_ret = math_ceil_ret + 1;
        end;

        return PullTheme.beat0 + math_ceil_ret * PullTheme.period;
    end;

    local function resetSongClock() -- Line: 3965
        -- upvalues: u853 (ref), u854 (ref), u855 (ref), u856 (ref), u857 (ref)
        u853 = os.clock();
        u854 = 0;
        u855 = 0;
        u856 = nil;
        u857 = nil;
    end;

    local function pulseRing(p865, p866, p867: number, p868: number, p869: number, p870: number) -- Line: 3974
        -- upvalues: u772 (copy), TweenService (ref)
        local v871 = {
            Rotation = 45,
            BackgroundTransparency = 1,
            ZIndex = 40,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(p865.X, p865.Y),
            Size = UDim2.fromOffset(p867, p867)
        };
        local fx = u772.fx;
        local Frame38 = Instance.new("Frame");

        for i, v in pairs(v871) do
            Frame38[i] = v;
        end;

        if fx then
            Frame38.Parent = fx;
        end;

        local UIStroke2 = Instance.new("UIStroke");

        for i, v in pairs({
            Transparency = 0.1,
            Color = p866,
            Thickness = p870
        }) do
            UIStroke2[i] = v;
        end;

        if Frame38 then
            UIStroke2.Parent = Frame38;
        end;

        local v872 = {
            Size = UDim2.fromOffset(p868, p868)
        };
        TweenService:Create(Frame38, TweenInfo.new(p869, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out), v872):Play();
        TweenService:Create(UIStroke2, TweenInfo.new(p869, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1
        }):Play();
        task.delay(p869, function() -- Line: 3986
            -- upvalues: Frame38 (copy)
            Frame38:Destroy();
        end);
    end;

    local function onBeat(p873: number, p874: boolean) -- Line: 3992
        -- upvalues: u858 (ref), pulseRing (copy), Vector2_zero (ref), Color3_fromRGB_ret26 (copy), PullTheme (ref), spawn (copy), u859 (ref), TweenService (ref), u772 (copy)
        if u858 == "gather" then
            pulseRing(Vector2_zero, Color3_fromRGB_ret26, p874 and 10 or 14, p874 and 54 or 90, PullTheme.period * 0.9, p874 and 2 or 3);
            spawn(Vector2_zero, Vector2.zero, 6, p874 and 16 or 24, Color3_fromRGB_ret26, 0.6, PullTheme.period * 0.6, 1);

            return;
        end;

        if p874 then
            return;
        end;

        if u858 == "show" then
            local v875 = u859;

            if v875 and v875.mask.Parent then
                v875.scale.Scale = p873 % 2 == PullTheme.strong and 1.12 or 1.05;
                TweenService:Create(v875.scale, TweenInfo.new(PullTheme.period * 0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play();
            end;
        elseif u858 == "results" then
            u772.resTitleScale.Scale = p873 % 2 == PullTheme.strong and 1.07 or 1.03;
            TweenService:Create(u772.resTitleScale, TweenInfo.new(PullTheme.period * 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end;
    end;

    local function stepReveal(p876: number) -- Line: 4011
        -- upvalues: u805 (ref), u797 (copy), u858 (ref), u5 (ref), GameAudio (ref), PullTheme (ref), u853 (ref), u854 (ref), u855 (ref), u856 (ref), onBeat (copy), u857 (ref), pulseRing (copy), Vector2_zero (ref), Color3_fromRGB_ret26 (copy), spawn (copy), u798 (copy), BannerFX (ref), u799 (copy), u806 (ref), Random_new_ret (copy), Color3_fromRGB_ret (ref), u803 (ref), u804 (ref), u772 (copy)
        u805 = u805 + p876;
        u797.Step(p876);

        if u858 ~= "idle" then
            local v877;

            if u5 then
                v877 = nil;
            else
                v877 = GameAudio.ScreenMusicTime();
            end;

            local v878 = v877 or PullTheme.start + (os.clock() - u853);

            if v878 + 1 < u854 then
                u855 = u855 + 1;
            end;

            u854 = v878;
            local v879 = v878 + u855 * PullTheme.length;
            local math_floor_ret = math.floor((v879 - PullTheme.beat0) / PullTheme.period);
            local math_floor_ret2 = math.floor((v879 - PullTheme.beat0) / (PullTheme.period / 2));

            if u856 == nil or math_floor_ret < u856 then
                u856 = math_floor_ret;
            elseif u856 < math_floor_ret then
                u856 = math_floor_ret;
                onBeat(math_floor_ret, false);
            end;

            if u857 == nil or math_floor_ret2 < u857 then
                u857 = math_floor_ret2;
            elseif u857 < math_floor_ret2 then
                u857 = math_floor_ret2;

                if math_floor_ret2 % 2 == 1 and (PullTheme.cue == "PullTheme5" and (PullTheme.fall - PullTheme.period * 3 <= v879 and u858 == "gather")) then
                    pulseRing(Vector2_zero, Color3_fromRGB_ret26, 10, 54, PullTheme.period * 0.9, 2);
                    spawn(Vector2_zero, Vector2.zero, 6, 16, Color3_fromRGB_ret26, 0.6, PullTheme.period * 0.6, 1);
                end;
            end;
        end;

        for i = #u798, 1, -1 do
            local v880 = u798[i];
            v880.age = v880.age + p876;
            local v881;

            if v880.age >= v880.life or not v880.gui.Parent then
                v880.gui:Destroy();
                table.remove(u798, i);
                v881 = i;
            else
                v880.vel = v880.vel * v880.drag;
                v880.pos = v880.pos + v880.vel * p876;
                local v882 = v880.age / v880.life;
                local v883 = BannerFX.Snap(v880.s0 + (v880.s1 - v880.s0) * v882);
                v880.gui.Position = UDim2.fromOffset(v880.pos.X, v880.pos.Y);
                v880.gui.Size = UDim2.fromOffset(v883, v883);
                v880.gui.BackgroundTransparency = v880.a0 + (1 - v880.a0) * v882 * v882;
                v881 = i;
            end;
        end;

        for _, v in ipairs(u799) do
            if not v.arrived then
                local v884 = (os.clock() - v.t0) / v.dur;
                local math_clamp_ret = math.clamp(v884, 0, 1);

                if math_clamp_ret > 0 then
                    local v885 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                    local v886 = v.from:Lerp(v.ctrl, v885):Lerp(v.ctrl:Lerp(v.to, v885), v885);
                    local Vector2_new = Vector2.new;
                    local v887 = os.clock() * 7 + v.phase;
                    local v888 = Vector2_new(math.sin(v887) * 6 * (1 - v885), 0);
                    v.core.Position = UDim2.fromOffset(v886.X + v888.X, v886.Y);
                    v.halo.Position = v.core.Position;
                    v.core.Visible = true;
                    v.halo.Visible = true;
                    local v889 = os.clock() * 11 + v.phase;
                    local v890 = math.sin(v889) * 0.5 + 0.5;
                    v.core.BackgroundTransparency = 0.35 - v890 * 0.35;

                    if math_clamp_ret >= 1 then
                        v.arrived = true;
                        v.core.Visible = false;
                        v.halo.Visible = false;
                    end;
                end;
            end;
        end;

        if u806 then
            local v891 = (os.clock() - u806.t0) / u806.dur;
            local math_clamp_ret = math.clamp(v891, 0, 1);
            local v892 = math_clamp_ret * math_clamp_ret * math_clamp_ret;
            local v893 = u806.from:Lerp(u806.ctrl, v892):Lerp(u806.ctrl:Lerp(u806.to, v892), v892);
            u806.head.Position = UDim2.fromOffset(v893.X, v893.Y);
            u806.glow.Position = u806.head.Position;
            u806.core.Position = u806.head.Position;
            local v894 = v893 - u806.last;
            u806.last = v893;

            if v894.Magnitude > 0.5 then
                spawn(v893, -v894.Unit * 30, u806.size * 0.8, 2, u806.color, 0.1, 0.42, 0.9);

                if Random_new_ret:NextNumber() < 0.5 then
                    spawn(v893 + Vector2.new(Random_new_ret:NextNumber(-8, 8), Random_new_ret:NextNumber(-8, 8)), Vector2.new(Random_new_ret:NextNumber(-40, 40), Random_new_ret:NextNumber(-40, 40)), 4, 2, Color3_fromRGB_ret, 0.2, 0.5, 0.95);
                end;
            end;
        end;

        if u805 >= u803 then
            if u772.camera.Position ~= UDim2.fromOffset(0, 0) then
                u772.camera.Position = UDim2.fromOffset(0, 0);
            end;

            return;
        end;

        local v895 = u804 * math.min(1, (u803 - u805) * 3);
        u772.camera.Position = UDim2.fromOffset(BannerFX.Snap(Random_new_ret:NextNumber(-v895, v895)), BannerFX.Snap(Random_new_ret:NextNumber(-v895, v895)));
    end;

    local function stopRevealFx() -- Line: 4100
        -- upvalues: u801 (ref)
        local v896 = u801;

        if v896 then
            v896:Disconnect();
        end;

        u801 = nil;
    end;

    local function clearLayer(p897: userdata) -- Line: 4106
        for _, child in ipairs(p897:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;
    end;

    local function clearReveal() -- Line: 4112
        -- upvalues: u798 (copy), u799 (copy), u806 (ref), u797 (copy), clearLayer (copy), u772 (copy)
        for _, v in ipairs(u798) do
            v.gui:Destroy();
        end;

        table.clear(u798);

        for _, v in ipairs(u799) do
            v.core:Destroy();
            v.halo:Destroy();
        end;

        table.clear(u799);

        if u806 then
            u806.head:Destroy();
            u806.glow:Destroy();
            u806.core:Destroy();
            u806 = nil;
        end;

        u797.Clear();
        clearLayer(u772.sky);
        clearLayer(u772.halo);
        clearLayer(u772.fx);
        clearLayer(u772.grid);

        for _, child in ipairs(u772.rebates:GetChildren()) do
            if not child:IsA("UIListLayout") then
                child:Destroy();
            end;
        end;

        u772.show.Visible = false;
        u772.results.Visible = false;
        u772.tint.BackgroundTransparency = 1;
        u772.flash.BackgroundTransparency = 1;
        u772.camera.Position = UDim2.fromOffset(0, 0);
    end;

    local function heroFor(p898: table) -- Line: 4141
        -- upvalues: petHero (ref), BannerConfig (ref)
        local v899 = petHero(p898.id);

        if v899 then
            return v899;
        end;

        local v900 = BannerConfig.FindRotationDef(true, p898.id) or BannerConfig.FindRotationDef(false, p898.id);

        if v900 then
            return v900.hero;
        end;

        return nil;
    end;

    local function showItem(u901: table, p902: number, p903: number, u904: function, u905: number) -- Line: 4152
        -- upvalues: u770 (copy), Frame22 (copy), clearLayer (copy), u772 (copy), Color3_fromRGB_ret (ref), TweenService (ref), petHero (ref), BannerConfig (ref), BannerFX (ref), u797 (copy), u859 (ref), AssetImages (ref), heroRect (ref), drawItemOrGem (ref), pulseRing (copy), PullTheme (ref), burst (copy), u804 (ref), u803 (ref), u805 (ref), GameAudio (ref), itemPlainName (ref), formatNumber (ref), StarlightCharmsConfig (ref), PetBattleConfig (ref), u5 (ref), u853 (ref), u854 (ref), u855 (ref), u802 (ref), u17 (ref)
        local v906 = u770[u901.rarity] or u770[0];
        local AbsoluteSize = Frame22.AbsoluteSize;
        local v907 = AbsoluteSize.X < AbsoluteSize.Y * 1.2;
        local math_min_ret = math.min(AbsoluteSize.X * 0.34, AbsoluteSize.Y * 0.46);
        local math_clamp_ret = math.clamp(math_min_ret, 120, 260);
        local math_floor_ret = math.floor(math_clamp_ret);
        clearLayer(u772.halo);
        clearLayer(u772.starsHolder);

        for _, child in ipairs(u772.art:GetChildren()) do
            child:Destroy();
        end;

        u772.show.Visible = true;
        u772.counter.Text = p903 <= 1 and "" or string.format("%d / %d", p902, p903);
        u772.hint.Visible = false;
        u772.tint.BackgroundColor3 = Color3_fromRGB_ret;
        u772.tintGrad.Color = ColorSequence.new(Color3.fromRGB(6, 8, 20), v906.deep);
        u772.tint.BackgroundTransparency = 0.6;
        local v908 = {
            BackgroundTransparency = u901.rarity == 2 and 0.05 or (u901.rarity == 1 and 0.2 or 0.4)
        };
        TweenService:Create(u772.tint, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v908):Play();
        local v909;

        if v907 then
            v909 = UDim2.fromScale(0.5, 0.34);
        else
            v909 = UDim2.fromScale(0.66, 0.46);
        end;

        local u910 = petHero(u901.id);

        if not u910 then
            local v911 = BannerConfig.FindRotationDef(true, u901.id) or BannerConfig.FindRotationDef(false, u901.id);

            if v911 then
                u910 = v911.hero;
            else
                u910 = nil;
            end;
        end;

        if u901.rarity >= 1 then
            local v912 = BannerFX.Rays(u797, u772.halo, v909, math.floor(math_floor_ret * (u901.rarity == 2 and 1.25 or 0.95)), v906.main, u901.rarity == 2 and 14 or 10, 38);
            v912.mask.GroupTransparency = 1;
            v912.scale.Scale = 0.6;
            local v913 = {
                GroupTransparency = u901.rarity == 2 and 0.1 or 0.4
            };
            TweenService:Create(v912.mask, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v913):Play();
            TweenService:Create(v912.scale, TweenInfo.new(0.5, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
            u859 = v912;
        else
            u859 = nil;
        end;

        if u910 then
            u772.slot.Visible = false;
            u772.heroArt.Visible = true;
            local math_floor_ret2 = math.floor(math_floor_ret * 1.5);
            local v914 = not u910.offsetX and 0 or math.round(math_floor_ret2 * u910.offsetX);
            u772.heroArt.Position = v909 + UDim2.fromOffset(v914, 0);
            u772.heroArt.Size = UDim2.fromOffset(math_floor_ret2, math_floor_ret2);
            local u915 = AssetImages.Get(u910.sheet);
            u772.heroArt.Image = u915;
            local heroArt2 = u772.heroArt;
            local heroArt3 = u772.heroArt;
            local v916, v917 = heroRect(u910, 0);
            heroArt2.ImageRectOffset = v916;
            heroArt3.ImageRectSize = v917;

            if u910.clips then
                local os_clock_ret = os.clock();
                local heroArt4 = u772.heroArt;
                task.spawn(function() -- Line: 4199
                    -- upvalues: u904 (copy), heroArt4 (copy), u915 (copy), os_clock_ret (copy), heroRect (ref), u910 (copy)
                    while u904() and (heroArt4.Visible and (heroArt4.Image == u915 and os.clock() - os_clock_ret < 30)) do
                        local v918, v919 = heroRect(u910, os.clock() - os_clock_ret);
                        heroArt4.ImageRectOffset = v918;
                        heroArt4.ImageRectSize = v919;
                        task.wait();
                    end;
                end);
            end;

            u772.heroScale.Scale = 0.3;
            TweenService:Create(u772.heroScale, TweenInfo.new(0.4, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        else
            u772.heroArt.Visible = false;
            u772.slot.Visible = true;
            u772.slot.Position = v909;
            u772.slot.Size = UDim2.fromOffset(math_floor_ret, math_floor_ret);
            u772.slot.ImageRectOffset = Vector2.new(v906.cell * 40, 0);
            drawItemOrGem(u772.art, u901.id, 1);
            u772.slotScale.Scale = 0.3;
            TweenService:Create(u772.slotScale, TweenInfo.new(0.38, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end;

        local Vector2_new_ret = Vector2.new(AbsoluteSize.X * v909.X.Scale, AbsoluteSize.Y * v909.Y.Scale);
        pulseRing(Vector2_new_ret, v906.main, math.floor(math_floor_ret * 0.5), math.floor(math_floor_ret * (u901.rarity == 2 and 3 or 2)), PullTheme.period * (u901.rarity == 2 and 2 or 1.2), u901.rarity == 2 and 5 or 3);
        burst(Vector2_new_ret, v906.main, u901.rarity == 2 and 28 or (u901.rarity == 1 and 18 or 10), math_floor_ret * (u901.rarity == 2 and 3.2 or 2.4));

        if u901.rarity == 2 then
            local v920 = v906.main:Lerp(Color3_fromRGB_ret, 0.5);
            u772.flash.BackgroundColor3 = v920;
            u772.flash.BackgroundTransparency = 0.15;
            TweenService:Create(u772.flash, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
            u804 = 10;
            u803 = u805 + 0.45;
            GameAudio.Play("BigBoom");
        elseif u901.rarity == 1 then
            u772.flash.BackgroundColor3 = v906.main;
            u772.flash.BackgroundTransparency = 0.55;
            TweenService:Create(u772.flash, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
            GameAudio.Play("SpliceSuccess");
        else
            GameAudio.Play("ItemPickup");
        end;

        local plate2 = u772.plate;
        local v921;

        if v907 then
            v921 = Vector2.new(0.5, 0);
        else
            v921 = Vector2.new(0, 0.5);
        end;

        plate2.AnchorPoint = v921;
        local plate3 = u772.plate;
        local v922;

        if v907 then
            v922 = UDim2.new(0.5, 0, 0.34, (math.floor(math_floor_ret * 0.62)));
        else
            v922 = UDim2.fromScale(0.05, 0.5);
        end;

        plate3.Position = v922;
        local plate4 = u772.plate;
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_min_ret2 = math.min(AbsoluteSize.X - 24, v907 and 420 or AbsoluteSize.X * 0.4);
        plate4.Size = UDim2_fromOffset(math.floor(math_min_ret2), 150);
        local v923;

        if typeof(u901.serial) == "table" and #u901.serial > 0 then
            local v924 = {};

            for _, v in ipairs(u901.serial) do
                local v925 = "#" .. tostring(v);
                table.insert(v924, v925);
            end;

            v923 = "  " .. table.concat(v924, ", ");
        else
            v923 = "";
        end;

        u772.name.Text = itemPlainName(u901.id) .. (u901.count <= 1 and "" or "  ×" .. formatNumber(u901.count)) .. v923;
        local name = u772.name;
        local v926;

        if u901.rarity == 2 then
            v926 = v906.main:Lerp(Color3_fromRGB_ret, 0.3);
        else
            v926 = Color3_fromRGB_ret;
        end;

        name.TextColor3 = v926;
        u772.newTag.Visible = u901.isNew;
        local v927 = u901.rarity == 2 and (u901.status == BannerConfig.HIST_GUARANTEED and "<font color=\"#6CEE84\">Featured (it was guaranteed)</font>" or (u901.status == BannerConfig.HIST_WON and "<font color=\"#6CEE84\">Featured: you won the 50/50</font>" or (u901.status == BannerConfig.HIST_LOST and "<font color=\"#FF9A5A\">Not the featured one: your next 5★ is</font>" or "Standard 5★"))) or "";
        local v928 = BannerConfig.CharmOf(u901.id);
        local v929;

        if v928 then
            v929 = StarlightCharmsConfig.Get(v928);
        else
            v929 = nil;
        end;

        local v930;

        if PetBattleConfig.IsBattlePet(u901.id) then
            local v931;

            if u901.rarity == 2 and u901.status ~= BannerConfig.HIST_NORMAL then
                v931 = u901.status ~= BannerConfig.HIST_LOST;
            else
                v931 = false;
            end;

            local v932 = v931 and "Featured 5★ Battle Pet" or (u901.rarity == 2 and "5★ Battle Pet" or "Battle Pet");

            if u901.status == BannerConfig.HIST_LOST and u901.rarity == 2 then
                v930 = "<font color=\"#FF9A5A\">Lost the 50/50: your next 5★ here is the featured pet</font>";
            elseif u901.isNew then
                v930 = string.format("<font color=\"#FFD24A\">New %s: it joins your Pets</font>", v932);
            else
                v930 = string.format("<font color=\"#B8DAEB\">Duplicate %s: Resonate it on the Pet screen</font>", v932);
            end;
        elseif v929 then
            if u901.rarity == 2 and u901.status == BannerConfig.HIST_LOST then
                v930 = "<font color=\"#FF9A5A\">Lost the 75/25: your next 5★ here is the featured charm</font>";
            elseif u901.rarity == 2 and u901.status == BannerConfig.HIST_WON then
                v930 = string.format("<font color=\"#6CEE84\">Featured: you won the 75/25</font><font color=\"#B8DAEB\">  ·  %s, in Pets > Charms</font>", v929.role);
            elseif u901.rarity == 2 and u901.status == BannerConfig.HIST_GUARANTEED then
                v930 = string.format("<font color=\"#6CEE84\">Featured (it was guaranteed)</font><font color=\"#B8DAEB\">  ·  %s, in Pets > Charms</font>", v929.role);
            else
                v930 = string.format("<font color=\"#FFD24A\">Starlight Charm</font>  ·  %s  ·  %s<font color=\"#B8DAEB\">, in Pets > Charms</font>", v929.role, v929.passiveName);
            end;
        else
            v930 = BannerConfig.PetMaterial(u901.id) and "<font color=\"#B8DAEB\">Added to your Trials wallet</font>" or v927;
        end;

        u772.status.Text = v930;
        u772.status.Position = UDim2.fromOffset(u901.isNew and 70 or 14, 86);
        local v933, u934 = BannerFX.StarRow(u772.starsHolder, u901.rarity + 3, 4, v906.main, 4, 45, false, true, true);
        v933.Size = UDim2.fromScale(1, 1);

        for _, v in ipairs(u934) do
            local UIScale5 = Instance.new("UIScale");
            local v935 = v;

            for i, v2 in pairs({
                Scale = 0
            }) do
                UIScale5[i] = v2;
            end;

            if v935 then
                UIScale5.Parent = v935;
            end;
        end;

        u772.name.Visible = false;
        u772.name.Position = UDim2.fromOffset(-12, 48);
        local v936;

        if u901.rarity == 1 then
            v936 = BannerConfig.AURORA_PER_4STAR;
        else
            v936 = u901.rarity ~= 0 and 0 or BannerConfig.CREDITS_PER_3STAR;
        end;

        u772.bonusChip.Visible = v936 > 0;

        if v936 > 0 then
            local v937;

            if u901.rarity == 1 then
                v937 = BannerConfig.ITEM_AURORA_SHARD;
            else
                v937 = BannerConfig.ITEM_EXPLORE_CREDIT;
            end;

            drawItemOrGem(u772.bonusIcon, v937, 1);
            u772.bonusText.Text = string.format("+%d %s", v936, u901.rarity == 1 and "Aurora" or "Credits");
        end;

        local u938 = PullTheme;
        task.spawn(function() -- Line: 4296
            -- upvalues: u901 (copy), u938 (copy), u934 (copy), u905 (copy), u5 (ref), GameAudio (ref), PullTheme (ref), u853 (ref), u854 (ref), u855 (ref), u904 (copy), TweenService (ref), u772 (ref)
            local v939;

            if u901.rarity == 2 then
                v939 = u938.period / 2;
            else
                v939 = u938.period / 4;
            end;

            for i, v in ipairs(u934) do
                local v940 = u905 + u938.period / 2 + (i - 1) * v939;
                local v941 = v;

                while true do
                    local v942;

                    if true then
                        if u5 then
                            v942 = nil;
                        else
                            v942 = GameAudio.ScreenMusicTime();
                        end;
                    end;

                    local v943 = v942 or PullTheme.start + (os.clock() - u853);

                    if v943 + 1 < u854 then
                        u855 = u855 + 1;
                    end;

                    u854 = v943;

                    if v943 + u855 * PullTheme.length >= v940 then
                        break;
                    end;

                    if not (u904() and v941.Parent) then
                        return;
                    end;

                    task.wait();
                end;

                if not (u904() and v941.Parent) then
                    return;
                end;

                local v944 = v941:FindFirstChildOfClass("UIScale");

                if v944 then
                    TweenService:Create(v944, TweenInfo.new(0.2, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Scale = 1
                    }):Play();
                end;

                GameAudio.Play(u901.rarity == 2 and i == #u934 and "Achievement" or "InventorySelect");
            end;

            if not u904() then
                return;
            end;

            u772.name.Visible = true;
            local name2 = u772.name;
            local v945 = {
                Position = UDim2.fromOffset(14, 48)
            };
            TweenService:Create(name2, TweenInfo.new(0.25, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v945):Play();
        end);
        u802 = false;
        local v946;

        if u901.rarity == 0 then
            v946 = u938.show3;
        else
            v946 = u901.rarity ~= 1 and (1 / 0) or u938.show4;
        end;

        local v947 = u905 + v946 * u938.period;
        local v948;

        if u901.rarity == 2 then
            v948 = u938.period * 2;
        else
            v948 = u938.period / 2;
        end;

        local v949 = u905 + v948;
        local v950 = false;

        while not u17 and u904() do
            local v951;

            if u5 then
                v951 = nil;
            else
                v951 = GameAudio.ScreenMusicTime();
            end;

            local v952 = v951 or PullTheme.start + (os.clock() - u853);

            if v952 + 1 < u854 then
                u855 = u855 + 1;
            end;

            u854 = v952;
            local v953 = v952 + u855 * PullTheme.length;

            if v947 <= v953 then
                return v947;
            end;

            if u802 and v949 <= v953 then
                local math_ceil_ret = math.ceil((v953 - PullTheme.beat0) / PullTheme.period - 0.001);

                return PullTheme.beat0 + math_ceil_ret * PullTheme.period;
            end;

            u802 = false;

            if not v950 and u905 + 1.2 <= v953 then
                u772.hint.Visible = true;
                v950 = true;
            end;

            task.wait();
        end;

        return nil;
    end;

    local function rebateChip(p954: number, p955: number, p956: number, p957: string) -- Line: 4338
        -- upvalues: walletChip (ref), u772 (copy), drawItemOrGem (ref), formatNumber (ref)
        local v958, v959, v960 = walletChip(u772.rebates, "Rebate" .. p954, p955, 43, false);
        v958.Active = false;
        v958.Selectable = false;
        v958.LayoutOrder = p954;
        v958.Size = UDim2.fromOffset(176, 36);
        drawItemOrGem(v959, p955, 1);
        v960.Text = string.format("+%s %s", formatNumber(p956), p957);
    end;

    local function buildResults(p961: table, p962: number, p963: number, p964: boolean) -- Line: 4348
        -- upvalues: clearLayer (copy), u772 (copy), TweenService (ref), Color3_fromRGB_ret5 (ref), u770 (copy), Color3_fromRGB_ret (ref), Frame22 (copy), GameConsole (ref), AssetImages (ref), drawItemOrGem (ref), textLabel (ref), formatNumber (ref), InventoryChrome (ref), BannerFX (ref), itemPlainName (ref), FONT_SEMI (ref), FONT (ref), ACCENT (ref), PullTheme (ref), GameAudio (ref), rebateChip (copy), BannerConfig (ref), u6 (ref), LocalPlayer (ref), u13 (ref), u807 (ref), UserInputService (ref), GuiService (ref)
        clearLayer(u772.grid);

        for _, child in ipairs(u772.rebates:GetChildren()) do
            if not child:IsA("UIListLayout") then
                child:Destroy();
            end;
        end;

        u772.results.Visible = true;
        u772.show.Visible = false;
        TweenService:Create(u772.tint, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
        clearLayer(u772.halo);
        local v965 = {};

        for i, v in ipairs(p961) do
            table.insert(v965, {
                p = v,
                i = i
            });
        end;

        table.sort(v965, function(p966, p967) -- Line: 4361
            if p966.p.rarity == p967.p.rarity then
                return p966.i < p967.i;
            end;

            return p966.p.rarity > p967.p.rarity;
        end);
        local v968 = #v965 <= 0 and 0 or v965[1].p.rarity;
        u772.resTitle.Text = string.format("Explore ×%d", #p961);
        local v969;

        if v968 == 2 then
            v969 = Color3_fromRGB_ret5;
        elseif v968 == 1 then
            v969 = u770[1].main;
        else
            v969 = Color3_fromRGB_ret;
        end;

        u772.resTitle.TextColor3 = v969;
        local AbsoluteSize = Frame22.AbsoluteSize;
        local v970 = #v965;
        local v971 = v970 <= 1 and 1 or (AbsoluteSize.X < AbsoluteSize.Y * 1.15 and 3 or 5);
        local math_ceil_ret = math.ceil(v970 / v971);
        local math_min_ret = math.min(AbsoluteSize.X - 32, 900);
        local math_min_ret2 = math.min((math_min_ret - (v971 - 1) * 10) / v971, (AbsoluteSize.Y - 64 - 140 - (math_ceil_ret - 1) * 10) / math_ceil_ret / 1.32);
        local math_floor_ret = math.floor(math_min_ret2);

        if v970 == 1 then
            math_floor_ret = math.min(math_floor_ret, 190);
        end;

        local math_max_ret = math.max(math_floor_ret, 64);
        local math_floor_ret2 = math.floor(math_max_ret * 1.32);
        u772.grid.Size = UDim2.fromOffset(v971 * math_max_ret + (v971 - 1) * 10, math_ceil_ret * math_floor_ret2 + (math_ceil_ret - 1) * 10);

        for i, v in ipairs(v965) do
            local p = v.p;
            local u972 = u770[p.rarity] or u770[0];
            local u973 = GameConsole.Box("ImageLabel", u772.grid, "Card" .. i, u972.fill, 0);
            local ChatFill4 = u973:FindFirstChild("ChatFill");

            if ChatFill4 then
                ChatFill4.Name = "Fill";
            end;

            u973.AnchorPoint = Vector2.new(0.5, 0.5);
            u973.Position = UDim2.fromOffset((i - 1) % v971 * (math_max_ret + 10) + math_max_ret // 2, (i - 1) // v971 * (math_floor_ret2 + 10) + math_floor_ret2 // 2);
            u973.Size = UDim2.fromOffset(math_max_ret, math_floor_ret2);
            u973.ZIndex = 43;
            local v974 = {
                BackgroundTransparency = 1,
                ZIndex = 44,
                Position = UDim2.fromOffset(7, 8),
                Size = UDim2.new(1, -17, 1, -18)
            };
            local Frame38 = Instance.new("Frame");
            local v975 = i;

            for i2, v2 in pairs(v974) do
                Frame38[i2] = v2;
            end;

            if u973 then
                Frame38.Parent = u973;
            end;

            local math_floor_ret3 = math.floor(math_max_ret * 0.62);
            local v976 = {
                BackgroundTransparency = 1,
                ZIndex = 45,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, 6),
                Size = UDim2.fromOffset(math_floor_ret3, math_floor_ret3),
                Image = AssetImages.Get("gui_itembox.png"),
                ImageRectOffset = Vector2.new(u972.cell * 40, 0),
                ImageRectSize = Vector2.new(40, 40),
                ResampleMode = Enum.ResamplerMode.Pixelated
            };
            local ImageLabel8 = Instance.new("ImageLabel");

            for i2, v2 in pairs(v976) do
                ImageLabel8[i2] = v2;
            end;

            if Frame38 then
                ImageLabel8.Parent = Frame38;
            end;

            local v977 = {
                BackgroundTransparency = 1,
                ZIndex = 46,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.82, 0.82)
            };
            local Frame39 = Instance.new("Frame");

            for i2, v2 in pairs(v977) do
                Frame39[i2] = v2;
            end;

            if ImageLabel8 then
                Frame39.Parent = ImageLabel8;
            end;

            drawItemOrGem(Frame39, p.id, 1);

            if p.count > 1 then
                local v978 = "×" .. formatNumber(p.count);
                local math_floor_ret4 = math.floor(math_max_ret / 8);
                local v979 = textLabel(ImageLabel8, "Count", v978, math.max(11, math_floor_ret4), Color3_fromRGB_ret, 48, false, false, InventoryChrome.COUNT_FONT);
                v979.AnchorPoint = Vector2.new(1, 1);
                v979.Position = UDim2.new(1, -3, 1, -2);
                v979.Size = UDim2.new(1, -6, 0, 16);
                v979.TextXAlignment = Enum.TextXAlignment.Right;
            end;

            local v980 = math_max_ret >= 120 and 3 or 2;
            BannerFX.StarRow(Frame38, p.rarity + 3, v980, u972.main, 2, 46, true, true).Position = UDim2.fromOffset(0, math_floor_ret3 + 12);
            local v981 = itemPlainName(p.id);
            local math_floor_ret4 = math.floor(math_max_ret / 10);
            local v982 = {
                Name = "Name",
                BackgroundTransparency = 1,
                RichText = false,
                TextStrokeTransparency = 1,
                ZIndex = 46,
                FontFace = FONT_SEMI or FONT,
                TextSize = math.max(10, math_floor_ret4),
                TextColor3 = Color3_fromRGB_ret,
                Text = v981,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextTruncate = Enum.TextTruncate.AtEnd
            };
            local TextLabel14 = Instance.new("TextLabel");

            for i2, v2 in pairs(v982) do
                TextLabel14[i2] = v2;
            end;

            if Frame38 then
                TextLabel14.Parent = Frame38;
            end;

            TextLabel14.Position = UDim2.fromOffset(4, math_floor_ret3 + 12 + v980 * 5 + 6);
            local UDim2_new = UDim2.new;
            local math_floor_ret5 = math.floor(math_max_ret / 7);
            TextLabel14.Size = UDim2_new(1, -8, 0, (math.max(14, math_floor_ret5)));
            TextLabel14.TextXAlignment = Enum.TextXAlignment.Center;

            if p.isNew then
                local v983 = {
                    BorderSizePixel = 0,
                    ZIndex = 49,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -2, 0, 2),
                    Size = UDim2.fromOffset(34, 15),
                    BackgroundColor3 = ACCENT
                };
                local Frame40 = Instance.new("Frame");

                for i2, v2 in pairs(v983) do
                    Frame40[i2] = v2;
                end;

                if Frame38 then
                    Frame40.Parent = Frame38;
                end;

                local v984 = {
                    Name = "Text",
                    BackgroundTransparency = 1,
                    TextSize = 10,
                    RichText = false,
                    Text = "NEW",
                    TextStrokeTransparency = 1,
                    ZIndex = 50,
                    FontFace = FONT or FONT,
                    TextColor3 = Color3.fromRGB(19, 38, 12),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextTruncate = Enum.TextTruncate.AtEnd
                };
                local TextLabel15 = Instance.new("TextLabel");

                for i2, v2 in pairs(v984) do
                    TextLabel15[i2] = v2;
                end;

                if Frame40 then
                    TextLabel15.Parent = Frame40;
                end;

                TextLabel15.Size = UDim2.fromScale(1, 1);
                TextLabel15.TextXAlignment = Enum.TextXAlignment.Center;
            end;

            if p964 then
                local UIScale5 = Instance.new("UIScale");

                for i2, v2 in pairs({
                    Scale = 0
                }) do
                    UIScale5[i2] = v2;
                end;

                if u973 then
                    UIScale5.Parent = u973;
                end;

                u973.Rotation = -8;
                task.delay((v975 - 1) * PullTheme.period / 8, function() -- Line: 4432
                    -- upvalues: u973 (copy), UIScale5 (copy), TweenService (ref), p (copy), u972 (copy), Frame38 (copy), GameAudio (ref)
                    if not u973.Parent then
                        return;
                    end;

                    TweenService:Create(UIScale5, TweenInfo.new(0.32, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Scale = 1
                    }):Play();
                    TweenService:Create(u973, TweenInfo.new(0.32, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Rotation = 0
                    }):Play();

                    if p.rarity >= 1 then
                        local v985 = {
                            BackgroundTransparency = 0.3,
                            BorderSizePixel = 0,
                            ZIndex = 52,
                            Size = UDim2.fromScale(1, 1),
                            BackgroundColor3 = u972.main
                        };
                        local v986 = Frame38;
                        local Frame40 = Instance.new("Frame");

                        for i2, v2 in pairs(v985) do
                            Frame40[i2] = v2;
                        end;

                        if v986 then
                            Frame40.Parent = v986;
                        end;

                        TweenService:Create(Frame40, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            BackgroundTransparency = 1
                        }):Play();
                        task.delay(0.5, function() -- Line: 4440
                            -- upvalues: Frame40 (copy)
                            Frame40:Destroy();
                        end);
                        GameAudio.Play(p.rarity == 2 and "Achievement" or "InventorySelect");
                    end;
                end);
            end;
        end;

        if p962 > 0 then
            rebateChip(1, BannerConfig.ITEM_AURORA_SHARD, p962, "Aurora");
        end;

        if p963 > 0 then
            rebateChip(2, BannerConfig.ITEM_EXPLORE_CREDIT, p963, "Credits");
        end;

        local v987 = u6;
        local v988;

        if v987 then
            v988 = v987();
        else
            local Attribute = LocalPlayer:GetAttribute(BannerConfig.ATTRIBUTE);
            local Decode = BannerConfig.Decode;

            if typeof(Attribute) ~= "string" then
                Attribute = nil;
            end;

            v988 = Decode(Attribute);
        end;

        local v989 = BannerConfig.UsesGalacticToken(u13);
        local v990;

        if v989 then
            v990 = BannerConfig.ITEM_GALACTIC_TOKEN;
        else
            v990 = BannerConfig.ITEM_SPECIAL_TOKEN;
        end;

        local v991;

        if v989 then
            v991 = v988.gt;
        else
            v991 = v988.gst;
        end;

        drawItemOrGem(u772.again.icon, v990, 1);
        u772.again.main.Text = string.format("Explore ×%d again", u807);
        local sub = u772.again.sub;
        local v992;

        if u807 <= v991 then
            v992 = string.format("%d of %d tokens", u807, v991);
        else
            local v993;

            if u807 == 1 then
                v993 = BannerConfig.COST_1X;
            else
                v993 = BannerConfig.COST_10X;
            end;

            v992 = string.format("%s Lunarium", formatNumber(v993));
        end;

        sub.Text = v992;
        local doneBtn = u772.doneBtn;
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_floor_ret3 = math.floor(AbsoluteSize.X * 0.3);
        doneBtn.Size = UDim2_fromOffset(math.min(140, math_floor_ret3), 46);
        local btn3 = u772.again.btn;
        local UDim2_fromOffset2 = UDim2.fromOffset;
        local math_floor_ret4 = math.floor(AbsoluteSize.X * 0.46);
        btn3.Size = UDim2_fromOffset2(math.min(214, math_floor_ret4), 46);

        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            GuiService.SelectedObject = u772.doneBtn;
        end;
    end;

    u23 = function(p994: any, u995: table, u996: number, u997: number) -- Line: 4469
        -- upvalues: u800 (ref), Frame21 (copy), u14 (ref), u483 (ref), u5 (ref), GuiService (ref), u454 (copy), u482 (ref), DialogMotion (ref), u464 (copy), u17 (ref), u18 (ref), clearReveal (copy), Frame22 (copy), u780 (copy), u807 (ref), BannerConfig (ref), PullTheme (ref), u852 (copy), u853 (ref), u854 (ref), u855 (ref), u856 (ref), u857 (ref), GameAudio (ref), u858 (ref), u801 (ref), u805 (ref), RunService (ref), u4 (ref), stepReveal (copy), u802 (ref), u770 (copy), TweenService (ref), BannerFX (ref), u797 (copy), u772 (copy), Random_new_ret (copy), Vector2_zero (ref), square (copy), Color3_fromRGB_ret26 (copy), u799 (copy), u806 (ref), Color3_fromRGB_ret (ref), burst (copy), pulseRing (copy), u804 (ref), u803 (ref), showItem (copy), buildResults (copy)
        u800 = u800 + 1;
        local u998 = u800;

        if Frame21.Visible or (u14 ~= nil or u483) then
            if u14 == "hatExchange" and (not u5 and (GuiService.SelectedObject and u454.Visible)) then
                GuiService.SelectedObject = u454;
            end;

            u482 = u482 + 1;
            u14 = nil;
            u483 = false;
            DialogMotion.Stop(u464);
            u464.Visible = false;
            Frame21.Visible = false;
            Frame21.BackgroundTransparency = 0.4;
        end;

        u14 = "reveal";
        u17 = false;
        u18 = false;
        clearReveal();
        Frame22.Visible = true;
        u780.Visible = true;
        u807 = #u995;
        local RARITY_3 = BannerConfig.RARITY_3;

        for _, v in ipairs(u995) do
            if RARITY_3 < v.rarity then
                RARITY_3 = v.rarity;
            end;
        end;

        local v999;

        if RARITY_3 == BannerConfig.RARITY_5 then
            v999 = u852.PullTheme5;
        else
            v999 = u852.PullTheme;
        end;

        PullTheme = v999;
        u853 = os.clock();
        u854 = 0;
        u855 = 0;
        u856 = nil;
        u857 = nil;

        if not u5 then
            GameAudio.SetScreenMusic(PullTheme.cue, PullTheme.start);
        end;

        u858 = "gather";
        local v1000 = u801;

        if v1000 then
            v1000:Disconnect();
        end;

        u801 = nil;
        u805 = 0;
        local v1001;

        if RunService:IsRunning() and RunService:IsClient() then
            v1001 = RunService.RenderStepped;
        else
            v1001 = RunService.Heartbeat;
        end;

        u801 = v1001:Connect(function(p1002: number) -- Line: 4494
            -- upvalues: Frame22 (ref), u4 (ref), u801 (ref), stepReveal (ref)
            if Frame22.Visible then
                local v1003 = u4;
                local v1004;

                if v1003 then
                    if v1003:IsA("LayerCollector") then
                        v1004 = v1003.Enabled;
                    else
                        v1004 = v1003.Visible == true;
                    end;
                else
                    v1004 = false;
                end;

                if v1004 then
                    stepReveal(p1002);

                    return;
                end;
            end;

            local v1005 = u801;

            if v1005 then
                v1005:Disconnect();
            end;

            u801 = nil;
        end);

        local function alive() -- Line: 4502
            -- upvalues: u998 (copy), u800 (ref), Frame22 (ref), u4 (ref)
            local v1006;

            if u998 == u800 then
                v1006 = Frame22.Visible;

                if v1006 then
                    local v1007 = u4;

                    if not v1007 then
                        return false;
                    end;

                    if v1007:IsA("LayerCollector") then
                        return v1007.Enabled;
                    end;

                    v1006 = v1007.Visible == true;
                end;
            else
                v1006 = false;
            end;

            return v1006;
        end;

        local function waitSong(p1008: number, p1009: boolean?) -- Line: 4507
            -- upvalues: u802 (ref), u5 (ref), GameAudio (ref), PullTheme (ref), u853 (ref), u854 (ref), u855 (ref), u17 (ref), u998 (copy), u800 (ref), Frame22 (ref), u4 (ref)
            u802 = false;

            while true do
                local v1010;

                if true then
                    if u5 then
                        v1010 = nil;
                    else
                        v1010 = GameAudio.ScreenMusicTime();
                    end;
                end;

                local v1011 = v1010 or PullTheme.start + (os.clock() - u853);

                if v1011 + 1 < u854 then
                    u855 = u855 + 1;
                end;

                u854 = v1011;

                if v1011 + u855 * PullTheme.length >= p1008 then
                    local v1012 = not u17;

                    if v1012 then
                        if u998 == u800 then
                            v1012 = Frame22.Visible;

                            if v1012 then
                                local v1013 = u4;

                                if not v1013 then
                                    return false;
                                end;

                                if v1013:IsA("LayerCollector") then
                                    return v1013.Enabled;
                                end;

                                v1012 = v1013.Visible == true;
                            end;
                        else
                            v1012 = false;
                        end;
                    end;

                    return v1012;
                end;

                if u17 then
                    break;
                end;

                local v1014;

                if u998 == u800 then
                    v1014 = Frame22.Visible;

                    if v1014 then
                        local v1015 = u4;

                        if v1015 then
                            if v1015:IsA("LayerCollector") then
                                v1014 = v1015.Enabled;
                            else
                                v1014 = v1015.Visible == true;
                            end;
                        else
                            v1014 = false;
                        end;
                    end;
                else
                    v1014 = false;
                end;

                if not v1014 then
                    break;
                end;

                if p1009 and u802 then
                    return true;
                end;

                task.wait();
            end;

            return false;
        end;

        local u1016 = u770[RARITY_3] or u770[0];
        local u1017 = #u995;
        local u1018 = PullTheme;
        Frame22.BackgroundTransparency = 1;
        TweenService:Create(Frame22, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0
        }):Play();
        task.spawn(function() -- Line: 4523
            -- upvalues: u998 (copy), u800 (ref), Frame22 (ref), u4 (ref), u5 (ref), GameAudio (ref), PullTheme (ref), u853 (ref), u854 (ref), u855 (ref), BannerFX (ref), u797 (ref), u772 (ref), Random_new_ret (ref), GuiService (ref), Vector2_zero (ref), u858 (ref), u1018 (copy), u1017 (copy), square (ref), Color3_fromRGB_ret26 (ref), u799 (ref), waitSong (copy), u17 (ref), u802 (ref), u856 (ref), u857 (ref), RARITY_3 (ref), u806 (ref), u1016 (copy), Color3_fromRGB_ret (ref), TweenService (ref), burst (ref), pulseRing (ref), u804 (ref), u803 (ref), u805 (ref), u995 (copy), BannerConfig (ref), showItem (ref), alive (copy), u780 (ref), buildResults (ref), u996 (copy), u997 (copy), u18 (ref)
            task.wait();
            local v1019;

            if u998 == u800 then
                v1019 = Frame22.Visible;

                if v1019 then
                    local v1020 = u4;

                    if v1020 then
                        if v1020:IsA("LayerCollector") then
                            v1019 = v1020.Enabled;
                        else
                            v1019 = v1020.Visible == true;
                        end;
                    else
                        v1019 = false;
                    end;
                end;
            else
                v1019 = false;
            end;

            if not v1019 then
                return;
            end;

            local AbsoluteSize = Frame22.AbsoluteSize;
            local u1021 = {};
            local v1022;

            if u5 then
                v1022 = nil;
            else
                v1022 = GameAudio.ScreenMusicTime();
            end;

            local v1023 = v1022 or PullTheme.start + (os.clock() - u853);

            if v1023 + 1 < u854 then
                u855 = u855 + 1;
            end;

            u854 = v1023;
            local u1024 = v1023 + u855 * PullTheme.length;
            BannerFX.Starfield(u797, u772.sky, 80, Random_new_ret, 36);
            (function() -- Line: 4531, Name: sequence
                -- upvalues: GuiService (ref), AbsoluteSize (copy), Vector2_zero (ref), u858 (ref), u5 (ref), GameAudio (ref), PullTheme (ref), u853 (ref), u854 (ref), u855 (ref), u1018 (ref), u1017 (ref), square (ref), u772 (ref), Color3_fromRGB_ret26 (ref), u799 (ref), Random_new_ret (ref), waitSong (ref), u17 (ref), u998 (ref), u800 (ref), Frame22 (ref), u4 (ref), u802 (ref), u856 (ref), u857 (ref), RARITY_3 (ref), u806 (ref), u1016 (ref), Color3_fromRGB_ret (ref), TweenService (ref), burst (ref), pulseRing (ref), u804 (ref), u803 (ref), u805 (ref), u995 (ref), BannerConfig (ref), u1021 (copy), showItem (ref), alive (ref), u1024 (ref)
                if GuiService.ReducedMotionEnabled then
                    return;
                end;

                local Vector2_new_ret = Vector2.new(AbsoluteSize.X * 0.24, AbsoluteSize.Y * 0.22);
                Vector2_zero = Vector2_new_ret;
                u858 = "gather";
                local v1025;

                if u5 then
                    v1025 = nil;
                else
                    v1025 = GameAudio.ScreenMusicTime();
                end;

                local v1026 = v1025 or PullTheme.start + (os.clock() - u853);

                if v1026 + 1 < u854 then
                    u855 = u855 + 1;
                end;

                u854 = v1026;
                local v1027 = v1026 + u855 * PullTheme.length;
                local v1028 = u1018.fall - u1018.period;
                local math_max_ret = math.max(u1018.start, v1028 - 1.2);

                for i = 1, u1017 do
                    local v1029 = square(u772.fx, u1017 == 1 and 8 or 6, Color3_fromRGB_ret26, 0, 41);
                    local v1030 = square(u772.fx, u1017 == 1 and 22 or 16, Color3_fromRGB_ret26, 0.8, 40);
                    v1029.Visible = false;
                    v1030.Visible = false;
                    local math_min_ret = math.min(u1018.start + (i - 1) * u1018.period / 2, math_max_ret);
                    local v1031 = {
                        arrived = false,
                        core = v1029,
                        halo = v1030,
                        from = Vector2.new(Random_new_ret:NextNumber(AbsoluteSize.X * 0.1, AbsoluteSize.X * 0.9), AbsoluteSize.Y + 12),
                        ctrl = Vector2.new(Random_new_ret:NextNumber(AbsoluteSize.X * 0.15, AbsoluteSize.X * 0.85), Random_new_ret:NextNumber(AbsoluteSize.Y * 0.2, AbsoluteSize.Y * 0.7)),
                        to = Vector2_new_ret + Vector2.new(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10)),
                        t0 = os.clock() + (math_min_ret - v1027),
                        dur = math.max(0.4, v1028 - math_min_ret),
                        phase = Random_new_ret:NextNumber(0, 6.283185307179586)
                    };
                    table.insert(u799, v1031);
                    local _ = i;
                end;

                if not waitSong(u1018.fall, true) then
                    if u17 then
                        return;
                    end;

                    local v1032;

                    if u998 == u800 then
                        v1032 = Frame22.Visible;

                        if v1032 then
                            local v1033 = u4;

                            if v1033 then
                                if v1033:IsA("LayerCollector") then
                                    v1032 = v1033.Enabled;
                                else
                                    v1032 = v1033.Visible == true;
                                end;
                            else
                                v1032 = false;
                            end;
                        end;
                    else
                        v1032 = false;
                    end;

                    if not v1032 then
                        return;
                    end;
                end;

                if u802 then
                    if not u5 then
                        GameAudio.SeekScreenMusic(u1018.fall);
                    end;

                    u853 = os.clock();
                    u854 = 0;
                    u855 = 0;
                    u856 = nil;
                    u857 = nil;
                    u853 = os.clock() - (u1018.fall - u1018.start);
                end;

                u858 = "fall";
                local v1034 = RARITY_3 == 2 and 18 or (RARITY_3 == 1 and 14 or 12);
                local v1035 = {
                    color = u1016.main,
                    size = v1034,
                    from = Vector2_new_ret,
                    ctrl = Vector2.new(AbsoluteSize.X * 0.42, AbsoluteSize.Y * 0.12),
                    to = Vector2.new(AbsoluteSize.X * 0.5, AbsoluteSize.Y * 0.5),
                    t0 = os.clock()
                };
                local drop = u1018.drop;
                local v1036;

                if u5 then
                    v1036 = nil;
                else
                    v1036 = GameAudio.ScreenMusicTime();
                end;

                local v1037 = v1036 or PullTheme.start + (os.clock() - u853);

                if v1037 + 1 < u854 then
                    u855 = u855 + 1;
                end;

                u854 = v1037;
                v1035.dur = math.max(0.3, drop - (v1037 + u855 * PullTheme.length));
                v1035.last = Vector2_new_ret;
                v1035.glow = square(u772.fx, v1034 * 3, u1016.main, 0.7, 41);
                v1035.head = square(u772.fx, v1034, u1016.main, 0, 42);
                v1035.core = square(u772.fx, math.floor(v1034 * 0.5), Color3_fromRGB_ret, 0, 43);
                u806 = v1035;

                for _, v in ipairs(u799) do
                    v.arrived = true;
                    v.core.Visible = false;
                    v.halo.Visible = false;
                end;

                local v1038 = waitSong(u1018.drop, true);

                if u802 then
                    if not u5 then
                        GameAudio.SeekScreenMusic(u1018.drop);
                    end;

                    u853 = os.clock();
                    u854 = 0;
                    u855 = 0;
                    u856 = nil;
                    u857 = nil;
                    u853 = os.clock() - (u1018.drop - u1018.start);
                end;

                local v1039 = u806;
                u806 = nil;

                if v1039 then
                    v1039.head:Destroy();
                    v1039.glow:Destroy();
                    v1039.core:Destroy();
                end;

                if not v1038 then
                    if u17 then
                        return;
                    end;

                    local v1040;

                    if u998 == u800 then
                        v1040 = Frame22.Visible;

                        if v1040 then
                            local v1041 = u4;

                            if v1041 then
                                if v1041:IsA("LayerCollector") then
                                    v1040 = v1041.Enabled;
                                else
                                    v1040 = v1041.Visible == true;
                                end;
                            else
                                v1040 = false;
                            end;
                        end;
                    else
                        v1040 = false;
                    end;

                    if not v1040 then
                        return;
                    end;
                end;

                u858 = "show";
                local Vector2_new_ret2 = Vector2.new(AbsoluteSize.X * 0.5, AbsoluteSize.Y * 0.5);
                local v1042 = u1016.main:Lerp(Color3_fromRGB_ret, 0.4);
                u772.flash.BackgroundColor3 = v1042;
                u772.flash.BackgroundTransparency = 0;
                TweenService:Create(u772.flash, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1
                }):Play();
                burst(Vector2_new_ret2, u1016.main, RARITY_3 == 2 and 36 or 24, math.max(AbsoluteSize.X, AbsoluteSize.Y) * 0.9);
                pulseRing(Vector2_new_ret2, u1016.main, 40, math.max(AbsoluteSize.X, AbsoluteSize.Y) * 1.3, u1018.period * 1.6, RARITY_3 == 2 and 6 or 4);

                if RARITY_3 == 2 then
                    u804 = 12;
                    u803 = u805 + 0.55;
                end;

                local v1043 = u1018.drop + u1018.period;

                for i, v in ipairs(u995) do
                    if v.rarity == BannerConfig.RARITY_5 then
                        local math_ceil_ret = math.ceil((v1043 - PullTheme.beat0) / PullTheme.period - 0.001);

                        if math_ceil_ret % 2 ~= PullTheme.strong then
                            math_ceil_ret = math_ceil_ret + 1;
                        end;

                        v1043 = PullTheme.beat0 + math_ceil_ret * PullTheme.period;
                    end;

                    if not waitSong(v1043) then
                        return;
                    end;

                    u1021[i] = true;
                    v1043 = showItem(v, i, u1017, alive, v1043);

                    if not v1043 then
                        return;
                    end;
                end;

                u1024 = v1043;
            end)();
            local v1044;

            if u998 == u800 then
                v1044 = Frame22.Visible;

                if v1044 then
                    local v1045 = u4;

                    if v1045 then
                        if v1045:IsA("LayerCollector") then
                            v1044 = v1045.Enabled;
                        else
                            v1044 = v1045.Visible == true;
                        end;
                    else
                        v1044 = false;
                    end;
                end;
            else
                v1044 = false;
            end;

            if not v1044 then
                return;
            end;

            if u806 then
                u806.head:Destroy();
                u806.glow:Destroy();
                u806.core:Destroy();
                u806 = nil;
            end;

            for _, v in ipairs(u799) do
                v.core.Visible = false;
                v.halo.Visible = false;
            end;

            if u17 and not GuiService.ReducedMotionEnabled then
                u17 = false;
                u858 = "show";

                for i, v in ipairs(u995) do
                    if v.rarity == BannerConfig.RARITY_5 and not u1021[i] then
                        u1021[i] = true;
                        local v1046;

                        if u5 then
                            v1046 = nil;
                        else
                            v1046 = GameAudio.ScreenMusicTime();
                        end;

                        local v1047 = v1046 or PullTheme.start + (os.clock() - u853);

                        if v1047 + 1 < u854 then
                            u855 = u855 + 1;
                        end;

                        u854 = v1047;
                        local math_ceil_ret = math.ceil((v1047 + u855 * PullTheme.length - PullTheme.beat0) / PullTheme.period - 0.001);

                        if math_ceil_ret % 2 ~= PullTheme.strong then
                            math_ceil_ret = math_ceil_ret + 1;
                        end;

                        local v1048 = PullTheme.beat0 + math_ceil_ret * PullTheme.period;

                        if not waitSong(v1048) then
                            break;
                        end;

                        local v1049 = showItem(v, i, u1017, alive, v1048);

                        if not v1049 then
                            break;
                        end;

                        u1024 = v1049;
                    end;
                end;
            end;

            u17 = false;
            local v1050;

            if u998 == u800 then
                v1050 = Frame22.Visible;

                if v1050 then
                    local v1051 = u4;

                    if v1051 then
                        if v1051:IsA("LayerCollector") then
                            v1050 = v1051.Enabled;
                        else
                            v1050 = v1051.Visible == true;
                        end;
                    else
                        v1050 = false;
                    end;
                end;
            else
                v1050 = false;
            end;

            if not v1050 then
                return;
            end;

            if not GuiService.ReducedMotionEnabled then
                local v1052;

                if u5 then
                    v1052 = nil;
                else
                    v1052 = GameAudio.ScreenMusicTime();
                end;

                local v1053 = v1052 or PullTheme.start + (os.clock() - u853);

                if v1053 + 1 < u854 then
                    u855 = u855 + 1;
                end;

                u854 = v1053;
                local math_ceil_ret = math.ceil((v1053 + u855 * PullTheme.length - PullTheme.beat0) / PullTheme.period - 0.001);
                waitSong((math.max(u1024, PullTheme.beat0 + math_ceil_ret * PullTheme.period)));
            end;

            u17 = false;
            local v1054;

            if u998 == u800 then
                v1054 = Frame22.Visible;

                if v1054 then
                    local v1055 = u4;

                    if v1055 then
                        if v1055:IsA("LayerCollector") then
                            v1054 = v1055.Enabled;
                        else
                            v1054 = v1055.Visible == true;
                        end;
                    else
                        v1054 = false;
                    end;
                end;
            else
                v1054 = false;
            end;

            if not v1054 then
                return;
            end;

            u858 = "results";
            u780.Visible = false;
            buildResults(u995, u996, u997, not GuiService.ReducedMotionEnabled);
            u18 = true;
        end);
    end;

    u780.Activated:Connect(function() -- Line: 4656
        -- upvalues: u17 (ref)
        u17 = true;
    end);
    Frame22.InputBegan:Connect(function(p1056: userdata) -- Line: 4659
        -- upvalues: u802 (ref)
        local UserInputType = p1056.UserInputType;

        if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
            u802 = true;
        end;
    end);

    local function closeReveal() -- Line: 4664
        -- upvalues: u800 (ref), u858 (ref), Frame22 (copy), u801 (ref), clearReveal (copy), u14 (ref), u5 (ref), u4 (ref), GameAudio (ref), u20 (ref)
        u800 = u800 + 1;
        u858 = "idle";
        Frame22.Visible = false;
        local v1057 = u801;

        if v1057 then
            v1057:Disconnect();
        end;

        u801 = nil;
        clearReveal();
        u14 = nil;

        if not u5 then
            local v1058 = u4;
            local v1059;

            if v1058 then
                if v1058:IsA("LayerCollector") then
                    v1059 = v1058.Enabled;
                else
                    v1059 = v1058.Visible == true;
                end;
            else
                v1059 = false;
            end;

            if v1059 then
                GameAudio.SetScreenMusic("BannerTheme");
            end;
        end;

        if u20 then
            u20();
        end;
    end;

    u772.doneBtn.Activated:Connect(function() -- Line: 4674
        -- upvalues: GameAudio (ref), u800 (ref), u858 (ref), Frame22 (copy), u801 (ref), clearReveal (copy), u14 (ref), u5 (ref), u4 (ref), u20 (ref)
        GameAudio.Play("DialogConfirm");
        u800 = u800 + 1;
        u858 = "idle";
        Frame22.Visible = false;
        local v1060 = u801;

        if v1060 then
            v1060:Disconnect();
        end;

        u801 = nil;
        clearReveal();
        u14 = nil;

        if not u5 then
            local v1061 = u4;
            local v1062;

            if v1061 then
                if v1061:IsA("LayerCollector") then
                    v1062 = v1061.Enabled;
                else
                    v1062 = v1061.Visible == true;
                end;
            else
                v1062 = false;
            end;

            if v1062 then
                GameAudio.SetScreenMusic("BannerTheme");
            end;
        end;

        if u20 then
            u20();
        end;
    end);
    u772.again.btn.Activated:Connect(function() -- Line: 4678
        -- upvalues: u807 (ref), u800 (ref), u858 (ref), Frame22 (copy), u801 (ref), clearReveal (copy), u14 (ref), u5 (ref), u4 (ref), GameAudio (ref), u20 (ref), Players (ref), PlayerPolicy (ref), u1 (ref), u6 (ref), LocalPlayer (ref), BannerConfig (ref), u13 (ref), u3 (ref), openInsufficientTip (copy)
        local v1063 = u807;
        u800 = u800 + 1;
        u858 = "idle";
        Frame22.Visible = false;
        local v1064 = u801;

        if v1064 then
            v1064:Disconnect();
        end;

        u801 = nil;
        clearReveal();
        u14 = nil;

        if not u5 then
            local v1065 = u4;
            local v1066;

            if v1065 then
                if v1065:IsA("LayerCollector") then
                    v1066 = v1065.Enabled;
                else
                    v1066 = v1065.Visible == true;
                end;
            else
                v1066 = false;
            end;

            if v1066 then
                GameAudio.SetScreenMusic("BannerTheme");
            end;
        end;

        if u20 then
            u20();
        end;

        local v1067;

        if u5 then
            v1067 = false;
        else
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                v1067 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer2);
            else
                v1067 = false;
            end;
        end;

        if v1067 then
            u1.Close();

            return;
        end;

        local v1068 = u6;
        local v1069;

        if v1068 then
            v1069 = v1068();
        else
            local Attribute = LocalPlayer:GetAttribute(BannerConfig.ATTRIBUTE);
            local Decode = BannerConfig.Decode;

            if typeof(Attribute) ~= "string" then
                Attribute = nil;
            end;

            v1069 = Decode(Attribute);
        end;

        local v1070;

        if BannerConfig.UsesGalacticToken(u13) then
            v1070 = v1069.gt;
        else
            v1070 = v1069.gst;
        end;

        if v1063 <= v1070 then
            GameAudio.Play("DialogConfirm");

            if u3 then
                u3("Pull", u13, v1063, false);
            end;
        else
            GameAudio.Play("DialogOpen");
            openInsufficientTip(u13, v1063);
        end;
    end);

    local function requestPull(p1071: number) -- Line: 4700
        -- upvalues: u5 (ref), Players (ref), PlayerPolicy (ref), u1 (ref), u14 (ref), u6 (ref), LocalPlayer (ref), BannerConfig (ref), u13 (ref), GameAudio (ref), u3 (ref), openInsufficientTip (copy)
        local v1072;

        if u5 then
            v1072 = false;
        else
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                v1072 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer2);
            else
                v1072 = false;
            end;
        end;

        if v1072 then
            u1.Close();

            return;
        end;

        if u14 ~= nil then
            return;
        end;

        local v1073 = u6;
        local v1074;

        if v1073 then
            v1074 = v1073();
        else
            local Attribute = LocalPlayer:GetAttribute(BannerConfig.ATTRIBUTE);
            local Decode = BannerConfig.Decode;

            if typeof(Attribute) ~= "string" then
                Attribute = nil;
            end;

            v1074 = Decode(Attribute);
        end;

        local v1075;

        if BannerConfig.UsesGalacticToken(u13) then
            v1075 = v1074.gt;
        else
            v1075 = v1074.gst;
        end;

        if p1071 <= v1075 then
            GameAudio.Play("DialogConfirm");

            if u3 then
                u3("Pull", u13, p1071, false);
            end;
        else
            GameAudio.Play("DialogOpen");
            openInsufficientTip(u13, p1071);
        end;
    end;

    btn.Activated:Connect(function() -- Line: 4717
        -- upvalues: requestPull (copy)
        requestPull(1);
    end);
    btn2.Activated:Connect(function() -- Line: 4718
        -- upvalues: requestPull (copy)
        requestPull(10);
    end);

    u484 = function(p1076: string) -- Line: 4720
        -- upvalues: u5 (ref), Players (ref), PlayerPolicy (ref), u1 (ref), u14 (ref), u482 (ref), u483 (ref), DialogMotion (ref), u464 (copy), Frame21 (copy), GameAudio (ref), u21 (ref)
        local v1077;

        if u5 then
            v1077 = false;
        else
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                v1077 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer2);
            else
                v1077 = false;
            end;
        end;

        if v1077 then
            u1.Close();

            return;
        end;

        if u14 == "reveal" then
            return;
        end;

        u482 = u482 + 1;
        u483 = false;
        DialogMotion.Stop(u464);
        u14 = p1076;
        Frame21.Visible = true;
        u464.Visible = true;
        GameAudio.Play("DialogOpen");

        if u21 then
            u21();
        end;

        DialogMotion.Open(u464, {
            shadeAlpha = 0.4,
            shade = Frame21
        });
    end;

    u449.Activated:Connect(function() -- Line: 4737
        -- upvalues: u484 (ref)
        u484("store");
    end);
    u156.Activated:Connect(function() -- Line: 4738
        -- upvalues: u484 (ref)
        u484("store");
    end);
    u158.Activated:Connect(function() -- Line: 4739
        -- upvalues: u484 (ref)
        u484("store");
    end);
    u450.Activated:Connect(function() -- Line: 4740
        -- upvalues: u484 (ref)
        u484("details");
    end);
    u451.Activated:Connect(function() -- Line: 4741
        -- upvalues: u15 (ref), u484 (ref)
        u15 = 1;
        u484("history");
    end);
    u452.Activated:Connect(function() -- Line: 4742
        -- upvalues: u484 (ref)
        u484("starlight");
    end);
    u454.Activated:Connect(function() -- Line: 4743
        -- upvalues: u14 (ref), u454 (copy), u484 (ref)
        if not u14 and u454.Visible then
            u484("hatExchange");
        end;
    end);
    ImageButton.Activated:Connect(function() -- Line: 4747
        -- upvalues: u1 (ref)
        u1.Close("DialogClose");
    end);
    local Vector2_zero2 = Vector2.zero;

    local function resize() -- Line: 4755
        -- upvalues: u473 (ref), u370 (copy), u5 (ref), GuiService (ref), Frame2 (copy), u368 (copy), Frame3 (copy), u151 (copy), u152 (copy), u156 (copy), u158 (copy), ImageButton (copy), Frame4 (copy), Frame17 (copy), Frame18 (copy), Frame19 (copy), u449 (copy), u450 (copy), u451 (copy), u452 (copy), u454 (copy), btn (copy), btn2 (copy), u458 (copy), u459 (copy), UIListLayout2 (copy), ScrollingFrame (copy), u375 (copy), u373 (copy), u389 (copy), u396 (copy), TextLabel3 (copy), TextLabel2 (copy), u418 (copy), u365 (copy), u20 (ref), sizeHero (copy), Vector2_zero2 (ref), Frame21 (copy), u483 (ref), u14 (ref), DialogMotion (ref), u464 (copy), u21 (ref)
        local AbsoluteSize = u473.AbsoluteSize;

        if AbsoluteSize.X < 100 or AbsoluteSize.Y < 100 then
            return;
        end;

        local X = AbsoluteSize.X;
        local Y = AbsoluteSize.Y;
        local v1078 = 0;
        local v1079 = 0;
        local v1080 = 0;
        local v1081 = 0;

        for i, v in pairs(u370) do
            u370[i] = nil;
            v:Cancel();
        end;

        if not u5 then
            local v1082, v1083, v1084, v1085 = pcall(function() -- Line: 4766
                -- upvalues: GuiService (ref)
                return GuiService:GetInsetArea(Enum.ScreenInsets.None), GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets), GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets);
            end);

            if v1082 and (v1083 and (v1084 and (v1085 and math.abs(v1083.Max.X - v1083.Min.X - AbsoluteSize.X) <= 4))) then
                v1079 = math.round(v1084.Min.X - v1083.Min.X);
                v1080 = math.round(v1084.Min.Y - v1083.Min.Y);
                X = math.round(v1084.Max.X - v1084.Min.X);
                Y = math.round(v1084.Max.Y - v1084.Min.Y);
                local math_round_ret = math.round(v1085.Min.Y - v1084.Min.Y);
                v1078 = math.max(0, math_round_ret);
            end;

            local TopbarInset = GuiService.TopbarInset;

            if TopbarInset.Width > 0 and v1078 > 0 then
                local math_round_ret = math.round(TopbarInset.Min.X - v1079);
                v1081 = math.max(0, math_round_ret);
            end;
        end;

        Frame2.Position = UDim2.fromOffset(v1079, v1080);
        Frame2.Size = UDim2.fromOffset(X, Y);
        local v1086 = X < 900 and true or Y < 430;
        local v1087 = X < 640;
        u368.compact = v1086;
        local v1088 = v1086 and 8 or 14;
        local v1089 = v1078 < 44 and 6 or math.floor((v1078 - 44) / 2);
        Frame3.Position = UDim2.fromOffset(v1088, v1089);
        Frame3.Size = UDim2.new(1, -v1088 * 2, 0, 44);
        local math_max_ret = math.max(0, v1081 - v1088 + 6);
        u151.Position = UDim2.fromOffset(math_max_ret, 1);
        u152.Position = UDim2.fromOffset(math_max_ret, v1086 and 14 or 16);
        u152.TextSize = v1086 and 16 or 18;
        local v1090 = v1086 and 104 or 118;

        for _, v in ipairs({ u156, u158 }) do
            v.Size = UDim2.fromOffset(v1090, 38);
        end;

        ImageButton.Size = UDim2.fromOffset(44, 44);
        Frame4.Position = UDim2.new(1, -48, 0.5, 0);
        Frame4.Visible = not v1087;
        local v1091 = X - v1088 * 2 - math_max_ret - (v1087 and 52 or v1090 * 2 + 44 + 22);
        u151.Size = UDim2.fromOffset(math.max(0, v1091), 14);
        u152.Size = UDim2.fromOffset(math.max(0, v1091), 24);
        local v1092 = v1086 and 50 or 54;
        local v1093 = v1086 and 6 or 10;
        local v1094 = X < 960 and true or v1086;
        local v1095 = X < 684;
        local v1096;

        if v1095 then
            v1096 = v1092 * 2;
        else
            v1096 = v1092;
        end;

        Frame17.Position = UDim2.new(0, v1088, 1, -v1093);
        Frame17.Size = UDim2.new(1, -v1088 * 2, 0, v1096);
        Frame18.Size = UDim2.new(v1095 and 1 or 0.5, 0, 0, v1092);
        Frame19.Size = Frame18.Size;
        Frame19.Position = UDim2.new(1, 0, 0, v1096 - v1092);
        local math_max_ret2 = math.max(44, v1092 - 6);
        u449.Size = UDim2.fromOffset(X < 354 and 54 or (v1094 and 70 or 132), math_max_ret2);
        u450.Size = UDim2.fromOffset(X < 354 and 50 or (v1094 and 64 or 132), math_max_ret2);
        u451.Size = UDim2.fromOffset(X < 354 and 66 or (v1094 and 74 or 92), math_max_ret2);
        u452.Size = UDim2.fromOffset(v1094 and 96 or 124, math_max_ret2);
        u454.Size = UDim2.fromOffset(v1094 and 112 or 144, math_max_ret2);

        for _, v in ipairs({
            u449,
            u450,
            u451,
            u452,
            u454
        }) do
            local Caption = v:FindFirstChild("Caption");

            if Caption then
                Caption.TextSize = v1094 and 12 or 14;
            end;
        end;

        local Caption = u449:FindFirstChild("Caption");

        if Caption then
            Caption.Text = v1094 and "Store" or "Galactic Store";
        end;

        local Caption2 = u450:FindFirstChild("Caption");

        if Caption2 then
            Caption2.Text = v1094 and "Odds" or "Details & Odds";
        end;

        local v1097 = v1087 and 132 or (v1086 and 150 or 184);
        btn.Size = UDim2.fromOffset(v1097, v1092 - 4);
        btn2.Size = UDim2.fromOffset(v1097 + 10, v1092 - 4);
        u458.main.TextSize = v1086 and 14 or 16;
        u459.main.TextSize = v1086 and 14 or 16;
        local v1098 = math.max(v1078, v1089 + 44) + (v1086 and 4 or 10);
        local math_max_ret3 = math.max(60, Y - v1093 - v1096 - (v1086 and 6 or 10) - v1098);
        u368.railW = v1087 and 104 or (v1086 and 124 or 188);
        u368.railBtnH = v1086 and 44 or 52;
        UIListLayout2.Padding = UDim.new(0, v1086 and 4 or 6);
        u368.railPos = UDim2.fromOffset(v1088, v1098);
        ScrollingFrame.Position = u368.railPos;
        ScrollingFrame.Size = UDim2.fromOffset(u368.railW + 12, math_max_ret3);
        local v1099 = u368.railBtnH - 16;

        for _, v in pairs(u375) do
            v.art.Size = UDim2.fromOffset(v1099, v1099);
            local v1100 = 7 + v1099 + 8;
            v.name.TextSize = v1086 and 13 or 14;

            if v1086 then
                v.name.Position = UDim2.fromOffset(v1100, 0);
                v.name.Size = UDim2.new(1, -v1100 - 6, 1, -4);
            else
                v.name.Position = UDim2.fromOffset(v1100, 7);
                v.name.Size = UDim2.new(1, -v1100 - 8, 0, 20);
                v.sub.Position = UDim2.fromOffset(v1100, 26);
                v.sub.Size = UDim2.new(1, -v1100 - 8, 0, 15);
            end;
        end;

        for _, v in pairs(u373) do
            v.Size = UDim2.new(1, 0, 0, v1086 and 14 or 20);
        end;

        local v1101 = v1088 + u368.railW + 10 + (v1086 and 10 or 18);
        local math_clamp_ret = math.clamp(X * 0.3, v1087 and 210 or 250, 380);
        u368.cardW = math.floor(math_clamp_ret);
        u368.cardRoom = math_max_ret3;
        u368.cardPos = UDim2.fromOffset(v1101, v1098);
        u389.Position = u368.cardPos;
        u396.TextSize = v1086 and 20 or 26;
        u396.Size = UDim2.new(1, 0, 0, v1086 and 26 or 32);
        TextLabel3.TextSize = v1086 and 12 or 13;
        TextLabel2.TextSize = v1086 and 12 or 13;
        local v1102 = v1101 + u368.cardW + (v1086 and 4 or 12);
        local math_max_ret4 = math.max(60, X - v1088 - v1102);
        u418.area.Position = UDim2.fromOffset(v1102, v1098);
        u418.area.Size = UDim2.fromOffset(math_max_ret4, math_max_ret3);
        u365.center((v1079 + v1102 + math_max_ret4 / 2) / AbsoluteSize.X, (v1080 + v1098 + math_max_ret3 * 0.42) / AbsoluteSize.Y);

        if u20 then
            u20();
        end;

        sizeHero();

        if AbsoluteSize ~= Vector2_zero2 then
            Vector2_zero2 = AbsoluteSize;

            if Frame21.Visible and not (u483 or (u14 == nil or u14 == "reveal")) then
                if DialogMotion.IsAnimating(u464) then
                    DialogMotion.Stop(u464);
                end;

                if u14 == "tip" then
                    local UDim2_fromOffset = UDim2.fromOffset;
                    local math_max_ret5 = math.max(280, AbsoluteSize.X - 28);
                    u464.Size = UDim2_fromOffset(math.min(460, math_max_ret5), 230);

                    return;
                end;

                if u21 then
                    u21();
                end;
            end;
        end;
    end;

    u473:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    u473.Destroying:Once(function() -- Line: 4896
        -- upvalues: DialogMotion (ref), u464 (copy)
        DialogMotion.Stop(u464);
    end);

    if not u5 then
        GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(resize);
    end;

    resize();
    local u1103 = 0;
    local u1104 = os.time() // 10;
    local u1105 = 0;
    local v1106;

    if RunService:IsRunning() and RunService:IsClient() then
        v1106 = RunService.RenderStepped;
    else
        v1106 = RunService.Heartbeat;
    end;

    v1106:Connect(function(p1107) -- Line: 4908
        -- upvalues: u4 (ref), u13 (ref), u1105 (ref), u454 (copy), u19 (ref), BannerConfig (ref), u14 (ref), closeModal (copy), u1 (ref), GuiService (ref), u1103 (ref), u365 (copy), BannerFX (ref), u418 (copy), u424 (ref), ImageLabel4 (copy), u426 (ref), heroRect (ref), u20 (ref), u1104 (ref)
        local v1108 = u4;
        local v1109;

        if v1108 then
            if v1108:IsA("LayerCollector") then
                v1109 = v1108.Enabled;
            else
                v1109 = v1108.Visible == true;
            end;
        else
            v1109 = false;
        end;

        if not v1109 then
            return;
        end;

        if u13 == "limited" and u1105 ~= os.time() then
            u1105 = os.time();
            local v1110;

            if u19.limitedEnabled == false then
                v1110 = false;
            else
                v1110 = BannerConfig.HatExchangeActive(u1105);
            end;

            u454.Visible = v1110;

            if not u454.Visible and u14 == "hatExchange" then
                closeModal();
                u1.Notice("error", "The hat exchange has ended.");
            end;
        end;

        local v1111 = not GuiService.ReducedMotionEnabled;

        if v1111 then
            u1103 = u1103 + p1107;

            if u14 ~= "reveal" then
                u365.step(p1107);
            end;
        end;

        local v1112 = not v1111 and 0 or BannerFX.Snap(math.sin(u1103 * 2.1) * 4);
        u418.slot.Position = UDim2.new(0.5, 0, 0.42, v1112);
        local v1113 = u424;

        if v1113 and v1113.clips then
            local v1114;

            if u13 == "pet" and true or u13 == "standardpet" then
                v1114 = UDim2.new(0.5, u426, 0.42, 0);
            else
                v1114 = UDim2.new(0.5, u426, 0.42, v1112);
            end;

            ImageLabel4.Position = v1114;
            local v1115, v1116 = heroRect(v1113, not v1111 and 0 or u1103);
            ImageLabel4.ImageRectOffset = v1115;
            ImageLabel4.ImageRectSize = v1116;
        else
            ImageLabel4.Position = UDim2.new(0.5, u426, 0.42, v1112);
        end;

        if u13 == "standardpet" and (u14 == nil and u20) then
            local v1117 = os.time() // 10;

            if v1117 ~= u1104 then
                u1104 = v1117;
                u20();
            end;
        end;
    end);

    if not u5 then
        LocalPlayer:GetAttributeChangedSignal(BannerConfig.ATTRIBUTE):Connect(function() -- Line: 4944
            -- upvalues: u4 (ref), u20 (ref), u21 (ref)
            local v1118 = u4;
            local v1119;

            if v1118 then
                if v1118:IsA("LayerCollector") then
                    v1119 = v1118.Enabled;
                else
                    v1119 = v1118.Visible == true;
                end;
            else
                v1119 = false;
            end;

            if not v1119 then
                return;
            end;

            if u20 then
                u20();
            end;

            if u21 then
                u21();
            end;
        end);

        local function enforceBannerPolicy() -- Line: 4949
            -- upvalues: u4 (ref), u5 (ref), Players (ref), PlayerPolicy (ref), u1 (ref)
            local v1120 = u4;
            local v1121;

            if v1120 then
                if v1120:IsA("LayerCollector") then
                    v1121 = v1120.Enabled;
                else
                    v1121 = v1120.Visible == true;
                end;
            else
                v1121 = false;
            end;

            if v1121 then
                local v1122;

                if u5 then
                    v1122 = false;
                else
                    local LocalPlayer2 = Players.LocalPlayer;

                    if LocalPlayer2 then
                        v1122 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer2);
                    else
                        v1122 = false;
                    end;
                end;

                if v1122 then
                    u1.Close();
                end;
            end;
        end;

        LocalPlayer:GetAttributeChangedSignal("PolicyLoaded"):Connect(enforceBannerPolicy);
        LocalPlayer:GetAttributeChangedSignal("PaidRandomRestricted"):Connect(enforceBannerPolicy);
        UserInputService.InputBegan:Connect(function(p1123, p1124) -- Line: 4957
            -- upvalues: u4 (ref), u14 (ref), u18 (ref), u17 (ref), Frame22 (copy), GameAudio (ref), closeModal (copy), u1 (ref)
            local v1125 = u4;
            local v1126;

            if v1125 then
                if v1125:IsA("LayerCollector") then
                    v1126 = v1125.Enabled;
                else
                    v1126 = v1125.Visible == true;
                end;
            else
                v1126 = false;
            end;

            if not v1126 then
                return;
            end;

            if p1123.KeyCode == Enum.KeyCode.Escape or p1123.KeyCode == Enum.KeyCode.ButtonB then
                if u14 == "reveal" then
                    if not u18 then
                        u17 = true;

                        return;
                    end;

                    Frame22.Visible = false;
                    u14 = nil;
                    GameAudio.Play("DialogClose");
                    GameAudio.SetScreenMusic("BannerTheme");

                    return;
                end;

                if u14 ~= nil then
                    GameAudio.Play("DialogClose");
                    closeModal();

                    return;
                end;

                if not p1124 then
                    u1.Close("DialogClose");
                end;
            end;
        end);
        u142:GetAttributeChangedSignal("WorldMenuOpen"):Connect(function() -- Line: 4978
            -- upvalues: u142 (copy), u1 (ref)
            if u142:GetAttribute("WorldMenuOpen") then
                u1.Close();
            end;
        end);
        u142.ChildAdded:Connect(function(p1127) -- Line: 4981
            -- upvalues: u1 (ref)
            if p1127.Name == "DialogRequest" then
                u1.Close();
            end;
        end);
        LocalPlayer.CharacterAdded:Connect(function() -- Line: 4984
            -- upvalues: u1 (ref)
            u1.Close();
        end);
    end;

    task.delay(6, function() -- Line: 4990
        -- upvalues: AssetImages (ref), ContentProvider (ref)
        local u1128 = {};

        for _, v in ipairs({ "banner_demiurge_fx.png", "banner_fyrefly_fx.png", "banner_2_3_chrome.png", "heartbow.png", "fyrefly_type_iv.png", "firefly_model.png", "castorice_model.png", "march7th_model.png", "cyrene_model.png" }) do
            local ImageLabel8 = Instance.new("ImageLabel");
            ImageLabel8.Image = AssetImages.Get(v);
            table.insert(u1128, ImageLabel8);
        end;

        pcall(function() -- Line: 5001
            -- upvalues: ContentProvider (ref), u1128 (copy)
            ContentProvider:PreloadAsync(u1128);
        end);

        for _, v in ipairs(u1128) do
            v:Destroy();
        end;
    end);
end;

function u1.Mount(p1129: table) -- Line: 5006
    -- upvalues: u4 (ref), u5 (ref), u6 (ref), u7 (ref), u3 (ref), u2 (ref), buildUi (copy)
    if u4 then
        return;
    end;

    u5 = p1129.embedded == true;
    u6 = p1129.getState;
    u7 = p1129.getGems;
    u3 = p1129.send;

    if not u5 and p1129.parent:IsA("PlayerGui") then
        u2 = p1129.parent;
    end;

    buildUi(p1129.parent);
end;

function u1.Init(p1130: userdata, p1131: function) -- Line: 5018
    -- upvalues: u1 (copy)
    u1.Mount({
        parent = p1130,
        send = p1131
    });
end;

function u1.Refresh() -- Line: 5023
    -- upvalues: u4 (ref), u20 (ref), u14 (ref), u21 (ref)
    local v1132 = u4;
    local v1133;

    if v1132 then
        if v1132:IsA("LayerCollector") then
            v1133 = v1132.Enabled;
        else
            v1133 = v1132.Visible == true;
        end;
    else
        v1133 = false;
    end;

    if not v1133 then
        return;
    end;

    if u20 then
        u20();
    end;

    if u14 ~= nil and (u14 ~= "reveal" and u21) then
        u21();
    end;
end;

function u1.SelectTab(p1134) -- Line: 5030
    -- upvalues: BannerConfig (copy), u13 (ref), u4 (ref), u20 (ref)
    if BannerConfig.INDEX_BY_KEY[p1134] == nil then
        return;
    end;

    u13 = p1134;
    local v1135 = u4;
    local v1136;

    if v1135 then
        if v1135:IsA("LayerCollector") then
            v1136 = v1135.Enabled;
        else
            v1136 = v1135.Visible == true;
        end;
    else
        v1136 = false;
    end;

    if v1136 and u20 then
        u20();
    end;
end;

function u1.IsOpen() -- Line: 5036
    -- upvalues: u4 (ref)
    local v1137 = u4;

    if not v1137 then
        return false;
    end;

    if v1137:IsA("LayerCollector") then
        return v1137.Enabled;
    end;

    return v1137.Visible == true;
end;

function u1.Sync(p1138) -- Line: 5040
    -- upvalues: u19 (ref), u4 (ref), u20 (ref)
    u19 = p1138;
    local v1139 = u4;
    local v1140;

    if v1139 then
        if v1139:IsA("LayerCollector") then
            v1140 = v1139.Enabled;
        else
            v1140 = v1139.Visible == true;
        end;
    else
        v1140 = false;
    end;

    if v1140 and u20 then
        u20();
    end;
end;

function u1.Open(p1141) -- Line: 5047
    -- upvalues: u5 (ref), Players (copy), PlayerPolicy (copy), u1 (copy), u2 (ref), u4 (ref), u19 (ref), u25 (ref), u14 (ref), u12 (ref), GameAudio (copy), u20 (ref), u24 (ref)
    local v1142;

    if u5 then
        v1142 = false;
    else
        local LocalPlayer2 = Players.LocalPlayer;

        if LocalPlayer2 then
            v1142 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer2);
        else
            v1142 = false;
        end;
    end;

    if v1142 then
        u1.Close();

        return;
    end;

    local v1143 = u2;
    local v1144 = u4;

    if not v1144 then
        return;
    end;

    if v1143 and v1143:GetAttribute("WorldMenuOpen") then
        return;
    end;

    if v1143 then
        local v1145 = u4;
        local v1146;

        if v1145 then
            if v1145:IsA("LayerCollector") then
                v1146 = v1145.Enabled;
            else
                v1146 = v1145.Visible == true;
            end;
        else
            v1146 = false;
        end;

        if not v1146 and v1143:GetAttribute("DialogOpen") then
            return;
        end;
    end;

    if p1141 then
        u19 = p1141;
    end;

    if u25 then
        u25(true);
    else
        u14 = nil;
        local ModalShade = v1144:FindFirstChild("ModalShade");

        if ModalShade then
            ModalShade.Visible = false;
        end;
    end;

    local RevealOverlay = v1144:FindFirstChild("RevealOverlay");

    if RevealOverlay then
        RevealOverlay.Visible = false;
    end;

    local v1147 = u4;
    local v1148;

    if v1147 then
        if v1147:IsA("LayerCollector") then
            v1148 = v1147.Enabled;
        else
            v1148 = v1147.Visible == true;
        end;
    else
        v1148 = false;
    end;

    local v1149 = not v1148;

    if v1149 then
        local v1150 = u4;

        if v1150 then
            if v1150:IsA("LayerCollector") then
                v1150.Enabled = true;
            else
                v1150.Visible = true;
            end;
        end;

        if v1143 and not v1143:GetAttribute("DialogOpen") then
            u12 = true;
            v1143:SetAttribute("DialogOpen", true);
            v1143:SetAttribute("StoreOpen", true);
        end;

        GameAudio.Play("DialogOpen");

        if not u5 then
            GameAudio.SetScreenMusic("BannerTheme");
            GameAudio.PreloadScreenMusic({ "PullTheme", "PullTheme5" });
        end;
    end;

    if u20 then
        u20();
    end;

    if v1149 and u24 then
        u24();
    end;
end;

function u1.Close(p1151: string?) -- Line: 5089
    -- upvalues: u2 (ref), u4 (ref), u25 (ref), u14 (ref), u12 (ref), GameAudio (copy), u5 (ref)
    local v1152 = u2;
    local v1153 = u4;
    local v1154;

    if v1153 then
        if v1153:IsA("LayerCollector") then
            v1154 = v1153.Enabled;
        else
            v1154 = v1153.Visible == true;
        end;
    else
        v1154 = false;
    end;

    if not v1154 then
        return;
    end;

    if u25 then
        u25(true);
    end;

    local v1155 = u4;

    if v1155 then
        if v1155:IsA("LayerCollector") then
            v1155.Enabled = false;
        else
            v1155.Visible = false;
        end;
    end;

    u14 = nil;

    if u12 and v1152 then
        u12 = false;
        v1152:SetAttribute("DialogOpen", nil);
        v1152:SetAttribute("StoreOpen", nil);
    end;

    if p1151 then
        GameAudio.Play(p1151);
    end;

    if not u5 then
        GameAudio.SetScreenMusic(nil);
    end;
end;

function u1.ShowPulled(p1156: any, p1157: table, p1158: number, p1159: number) -- Line: 5104
    -- upvalues: u4 (ref), u23 (ref)
    local v1160 = u4;
    local v1161;

    if v1160 then
        if v1160:IsA("LayerCollector") then
            v1161 = v1160.Enabled;
        else
            v1161 = v1160.Visible == true;
        end;
    else
        v1161 = false;
    end;

    if not v1161 then
        return;
    end;

    if u23 then
        u23(p1156, p1157, p1158, p1159);
    end;
end;

function u1.Notice(p1162: string, p1163: string) -- Line: 5111
    -- upvalues: u4 (ref), GameAudio (copy), u22 (ref), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy)
    local v1164 = u4;
    local v1165;

    if v1164 then
        if v1164:IsA("LayerCollector") then
            v1165 = v1164.Enabled;
        else
            v1165 = v1164.Visible == true;
        end;
    else
        v1165 = false;
    end;

    if not v1165 then
        return;
    end;

    if p1162 == "ok" then
        GameAudio.Play("TradeComplete");

        if u22 then
            u22(p1163, Color3_fromRGB_ret8);
        end;
    else
        GameAudio.Play("TradeError");

        if u22 then
            u22(p1163, Color3_fromRGB_ret9);
        end;
    end;
end;

return u1;