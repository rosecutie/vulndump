-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TextService = game:GetService("TextService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local BubbleSkins = require(script_Parent.BubbleSkins);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local InventoryConfig = require(script_Parent.InventoryConfig);
local GrowtokenPayment = require(script_Parent.GrowtokenPayment);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PlayerPolicy = require(script_Parent.PlayerPolicy);
local TradeOnly = require(script_Parent.TradeOnly);
local WinterSeason = require(script_Parent.WinterSeason);
local WorldLockPricing = require(script_Parent.WorldLockPricing);
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_BODY = InventoryChrome.FONT_BODY;
local FONT_BODY2 = InventoryChrome.FONT_BODY;
local Color3_fromRGB_ret = Color3.fromRGB(10, 44, 60);
local Color3_fromRGB_ret2 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret3 = Color3.fromRGB(46, 130, 162);
local Color3_fromRGB_ret4 = Color3.fromRGB(40, 140, 186);
local Color3_fromRGB_ret5 = Color3.fromRGB(28, 70, 78);
local Color3_fromRGB_ret6 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret7 = Color3.fromRGB(17, 44, 57);
local Color3_fromRGB_ret8 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret9 = Color3.fromRGB(38, 96, 122);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret10 = Color3.fromRGB(190, 222, 234);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret11 = Color3.fromRGB(121, 227, 95);
local utf8_char_ret = utf8.char(57346);
local Vector2_new_ret = Vector2.new(40, 80);
local Vector2_new_ret2 = Vector2.new(440, 64);
local Vector2_new_ret3 = Vector2.new(0, 192);
local Vector2_new_ret4 = Vector2.new(0, 256);
local TweenInfo_new_ret = TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret5 = TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret6 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

local function moving() -- Line: 155
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local Color3_fromRGB_ret12 = Color3.fromRGB(255, 107, 107);
local Color3_fromRGB_ret13 = Color3.fromRGB(98, 56, 16);
local Color3_fromRGB_ret14 = Color3.fromRGB(255, 214, 102);

local function isMarketTab(p1: string?) -- Line: 166
    local v2;

    if p1 == nil then
        v2 = false;
    else
        v2 = string.sub(p1, 1, 6) == "night_";
    end;

    return v2;
end;

local Color3_fromRGB_ret15 = Color3.fromRGB(34, 38, 86);
local Color3_fromRGB_ret16 = Color3.fromRGB(52, 56, 116);
local Color3_fromRGB_ret17 = Color3.fromRGB(20, 22, 56);
local Color3_fromRGB_ret18 = Color3.fromRGB(44, 48, 104);
local Color3_fromRGB_ret19 = Color3.fromRGB(255, 209, 102);
local Color3_fromRGB_ret20 = Color3.fromRGB(48, 32, 6);

local function untilReset(p3: number) -- Line: 179
    local v4 = p3 - workspace:GetServerTimeNow();
    local math_floor_ret = math.floor(v4);
    local math_max_ret = math.max(60, math_floor_ret);
    local v5 = math_max_ret // 86400;
    local v6 = math_max_ret % 86400 // 3600;
    local v7 = math_max_ret % 3600 // 60;

    if v5 > 0 then
        return string.format("%dd %dh", v5, v6);
    end;

    if v6 > 0 then
        return string.format("%dh %dm", v6, v7);
    end;

    return string.format("%dm", (math.max(1, v7)));
end;

local function entryTotalCost(p8: table, p9: number) -- Line: 204
    -- upvalues: WorldLockPricing (copy)
    if p8.wlBoughtToday == nil then
        return (p8.price or 0) * p9;
    end;

    return WorldLockPricing.TotalCost(p8.wlBoughtToday, p9);
end;

local function entryMaxAffordable(p10: table, p11: number, p12: number) -- Line: 211
    -- upvalues: WorldLockPricing (copy)
    local math_max_ret = math.max(1, p12);

    if p10.wlBoughtToday == nil then
        local v13 = p10.price or 0;

        return v13 <= 0 and 1 or math.clamp(p11 // v13, 1, math_max_ret);
    end;

    local v14 = WorldLockPricing.MaxAffordable(p10.wlBoughtToday, p11, math_max_ret);

    return math.clamp(v14, 1, math_max_ret);
end;

local function blockedBadge(p15: string) -- Line: 221
    -- upvalues: Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret12 (copy)
    local string_match_ret = string.match(p15, "[Rr]each level (%d+)");

    if string_match_ret then
        return "Lv " .. string_match_ret .. "+", Color3_fromRGB_ret14;
    end;

    if string.find(string.lower(p15), "closed", 1, true) then
        return "Closed", Color3_fromRGB_ret12;
    end;

    return "Locked", Color3_fromRGB_ret14;
end;

local function blank(p16: userdata, p17: string) -- Line: 232
    local Frame = Instance.new("Frame");
    Frame.Name = p17;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p16;

    return Frame;
end;

local function label(p18: userdata, p19: string, p20: string, p21, p22: boolean?, p23: userdata?) -- Line: 259
    -- upvalues: FONT (copy), Color3_new_ret (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p19;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p23 or FONT;
    TextLabel.TextColor3 = p21 or Color3_new_ret;
    TextLabel.Text = p20;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p18;

    if p22 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function gem(p24: userdata) -- Line: 274
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Gem";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("cash_icon_overlay.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = p24;

    return ImageLabel;
end;

local function drawItem(p25: userdata, p26: number?, p27: number, p28: string?) -- Line: 285
    -- upvalues: ItemAtlas (copy), ItemIcon (copy), AssetImages (copy)
    local v29;

    if p26 then
        v29 = ItemAtlas[p26];
    else
        v29 = nil;
    end;

    if not (v29 or p28) then
        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Art";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p25;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromScale(p27, p27);
    Frame.ZIndex = 3;
    Instance.new("UIAspectRatioConstraint").Parent = Frame;

    if v29 then
        ItemIcon.Draw(Frame, v29, UDim2.fromScale(1, 1), true);

        return;
    end;

    if p28 then
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Picture";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = AssetImages.Get(p28);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = Frame.ZIndex;
        ImageLabel.Parent = Frame;
    end;
end;

local function drawBubble(p30: userdata, p31: string, p32: number) -- Line: 311
    -- upvalues: BubbleSkins (copy), FONT_BODY2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Art";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p30;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromScale(1, p32);
    Frame.ZIndex = 3;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Stage";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromOffset(170, 80);
    Frame2.ZIndex = 3;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame2;
    Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 324, Name: refit
        -- upvalues: Frame (copy), UIScale (copy)
        local AbsoluteSize = Frame.AbsoluteSize;

        if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 then
            UIScale.Scale = math.min(AbsoluteSize.X / 170, AbsoluteSize.Y / 80);
        end;
    end);
    local AbsoluteSize = Frame.AbsoluteSize;

    if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 then
        UIScale.Scale = math.min(AbsoluteSize.X / 170, AbsoluteSize.Y / 80);
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Box";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame2;
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.5);
    Frame3.Size = UDim2.fromOffset(120, 44);
    Frame3.ZIndex = 3;
    local v33 = BubbleSkins.Build(p31, Frame3);

    for _, descendant in ipairs(Frame3:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = descendant.ZIndex + 3;
        end;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Sample";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.FontFace = FONT_BODY2;
    TextLabel.TextSize = 20;
    TextLabel.Text = "Hello!";
    TextLabel.TextColor3 = v33.text.color;
    TextLabel.TextStrokeColor3 = v33.text.stroke;
    TextLabel.TextStrokeTransparency = v33.text.strokeTransparency;
    TextLabel.ZIndex = 12;
    TextLabel.Parent = v33.textHost;
end;

local function drawArt(p34: userdata, p35: table, p36: number) -- Line: 354
    -- upvalues: drawBubble (copy), drawItem (copy)
    if p35.bubble then
        drawBubble(p34, p35.bubble, p36);

        return;
    end;

    drawItem(p34, p35.itemId, p36, p35.image);
end;

local function ribbon(p37: userdata, p38: string, p39) -- Line: 358
    -- upvalues: AssetImages (copy), Vector2_new_ret2 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p38;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("firefly_store_overlays.png");
    ImageLabel.ImageRectOffset = p39;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ZIndex = 4;
    ImageLabel.Parent = p37;

    return ImageLabel;
end;

local u40 = {};
local v41 = {};

local function grouped(p42: number) -- Line: 199
    return string.format("%d", (math.floor(p42))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function box(p43: string, p44: userdata, p45: string, p46, p47: number) -- Line: 242
    -- upvalues: AssetImages (copy), GameConsole (copy)
    local Instance_new_ret = Instance.new(p43);
    Instance_new_ret.Name = p45;
    Instance_new_ret.BackgroundTransparency = 1;
    Instance_new_ret.Image = AssetImages.Get("gui_box.png");
    Instance_new_ret.ImageRectSize = Vector2.new(30, 30);
    Instance_new_ret.ScaleType = Enum.ScaleType.Slice;
    Instance_new_ret.SliceCenter = Rect.new(8, 8, 21, 21);
    Instance_new_ret.ResampleMode = Enum.ResamplerMode.Pixelated;

    if p43 == "ImageButton" then
        Instance_new_ret.AutoButtonColor = false;
    end;

    Instance_new_ret.Parent = p44;
    GameConsole.AddFrameFill(Instance_new_ret, p46, p47);

    return Instance_new_ret;
end;

local function glyph(p48: userdata, p49: table, p50) -- Line: 371
    for _, v in ipairs(p49) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BorderSizePixel = 0;
        Frame.BackgroundColor3 = p50;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.42, 0, 0, 4);
        Frame.Rotation = v;
        Frame.ZIndex = 4;
        Frame.Parent = p48;
    end;
end;

local function limitNote(p51: table) -- Line: 188
    -- upvalues: untilReset (copy)
    local v52 = p51.period == "week";
    local v53 = v52 and "Monday 00:00 UTC" or "00:00 UTC";

    if p51.left <= 0 then
        return string.format("Sold out for you: limit %d per %s. More in %s (%s).", p51.max, v52 and "week" or "day", untilReset(p51.resets), v53);
    end;

    return string.format("%d of %d left %s. Resets in %s (%s).", p51.left, p51.max, v52 and "this week" or "today", untilReset(p51.resets), v53);
end;

for i, v in ipairs({ "winterfest", "build", "packs", "farming", "hobbies", "pets", "ghosts", "surgery", "gems", "nightmarket", "locks", "blasts", "weather", "worldtools", "itempacks", "outfits", "awesome", "ancestral", "farm", "providers", "fishing", "cooking", "science", "geiger", "steampunk", "lunarium", "goods", "hair", "cosmetics" }) do
    u40[v] = Vector2.new((i - 1) % 8 * 16, (i - 1) // 8 * 16);
end;

local u54 = {
    winterfest = "winterfest",
    build = "build",
    packs = "packs",
    farming = "farming",
    hobbies = "hobbies",
    pets = "pets",
    ghosts = "ghosts",
    surgery = "surgery",
    cosmetics = "cosmetics",
    gems = "gems"
};
local u55 = {
    locks_menu = "locks",
    blast_menu = "blasts",
    weather_menu = "weather",
    world_tools_menu = "worldtools",
    itempack_menu = "itempacks",
    outfits_menu = "outfits",
    awesome_menu = "awesome",
    ancestral_menu = "ancestral",
    farm_menu = "farm",
    providers_menu = "providers",
    hobby_menu = "fishing",
    cooking_menu = "cooking",
    science_menu = "science",
    geiger_menu = "geiger",
    steam_menu = "steampunk",
    gems_menu = "gems",
    lunarium_menu = "lunarium",
    bubbles_menu = "cosmetics",
    night_market = "goods",
    night_clothes = "outfits",
    night_hair = "hair"
};

local function pixelIcon(p56: userdata, p57: string?) -- Line: 412
    -- upvalues: u40 (copy), AssetImages (copy)
    if p57 then
        p57 = u40[p57];
    end;

    if not p57 then
        return false;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Art";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = AssetImages.Get("store_icons.png");
    ImageLabel.ImageRectOffset = p57;
    ImageLabel.ImageRectSize = Vector2.new(16, 16);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p56.ZIndex;
    ImageLabel.Parent = p56;

    return true;
end;

local function scaleOf(p58: userdata) -- Line: 428
    local v59 = p58:FindFirstChildOfClass("UIScale");

    if v59 then
        return v59;
    end;

    local UIScale = Instance.new("UIScale");
    UIScale.Parent = p58;

    return UIScale;
end;

local function pinnedShop(p60: userdata, p61: string, p62: string, p63: number, p64: boolean) -- Line: 436
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret18 (copy), Color3_fromRGB_ret9 (copy), FONT (copy), pixelIcon (copy), drawItem (copy)
    local v65;

    if p64 then
        v65 = Color3_fromRGB_ret18;
    else
        v65 = Color3_fromRGB_ret9;
    end;

    local v66, v67 = GameConsole.PixelButton(p60, p61, v65);
    v67.FontFace = FONT;
    v67.Text = p62;
    v67.TextXAlignment = Enum.TextXAlignment.Left;
    v67.TextTruncate = Enum.TextTruncate.AtEnd;
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = v66;
    Frame.AnchorPoint = Vector2.new(0, 0.5);
    Frame.ZIndex = 3;

    if not (p64 and pixelIcon(Frame, "nightmarket")) then
        drawItem(Frame, p63, 1);
    end;

    return {
        button = v66,
        caption = v67,
        icon = Frame
    };
end;

function v41.mount(u68: userdata, u69: userdata, u70: table) -- Line: 449
    -- upvalues: Color3_fromRGB_ret (copy), box (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret2 (copy), Vector2_new_ret4 (copy), AssetImages (copy), Vector2_new_ret2 (copy), FONT_BODY (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), GameConsole (copy), ACCENT (copy), glyph (copy), Color3_fromRGB_ret8 (copy), drawItem (copy), pinnedShop (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret19 (copy), FONT_BODY2 (copy), FONT_SEMI (copy), ItemIcon (copy), Vector2_new_ret (copy), Vector2_new_ret3 (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret14 (copy), PlayerPolicy (copy), grouped (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret2 (copy), GrowtokenPayment (copy), TweenInfo_new_ret4 (copy), GameAudio (copy), script_Parent (copy), DialogMotion (copy), Color3_fromRGB_ret9 (copy), pixelIcon (copy), u54 (copy), TextService (copy), u55 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret12 (copy), utf8_char_ret (copy), Color3_fromRGB_ret11 (copy), WinterSeason (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), drawBubble (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret17 (copy), UserInputService (copy), TweenInfo_new_ret3 (copy), TweenInfo_new_ret (copy), Color3_fromRGB_ret5 (copy), untilReset (copy), InventoryConfig (copy), TradeOnly (copy), WorldLockPricing (copy), limitNote (copy), TweenInfo_new_ret5 (copy), TweenInfo_new_ret6 (copy), Color3_fromRGB_ret15 (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "StoreNew";
    ScreenGui.DisplayOrder = 20;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u68;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BackgroundTransparency = 0.5;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    Frame.Parent = ScreenGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Panel";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Active = true;
    local u71 = box("ImageLabel", Frame2, "Rail", Color3_fromRGB_ret6, 0.1);
    u71.ZIndex = 0;
    local u72 = box("ImageLabel", Frame2, "Goods", Color3_fromRGB_ret2, 0.06);
    u72.ZIndex = 0;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Title";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("firefly_store_overlays.png");
    ImageLabel.ImageRectOffset = Vector2_new_ret4;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ZIndex = 4;
    ImageLabel.Parent = Frame2;
    local u73 = box("ImageLabel", Frame2, "Search", Color3_fromRGB_ret6, 0);
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "Query";
    TextBox.BackgroundTransparency = 1;
    TextBox.ClearTextOnFocus = false;
    TextBox.FontFace = FONT_BODY;
    TextBox.PlaceholderText = "Search the store";
    TextBox.PlaceholderColor3 = Color3.fromRGB(160, 198, 212);
    TextBox.Text = "";
    TextBox.TextColor3 = Color3_new_ret;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.TextTruncate = Enum.TextTruncate.AtEnd;
    TextBox.ZIndex = 3;
    TextBox.Parent = u73;
    local u74 = box("ImageLabel", Frame2, "Balance", Color3_fromRGB_ret6, 0);
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Gem";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = AssetImages.Get("cash_icon_overlay.png");
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = 3;
    ImageLabel2.Parent = u74;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Amount";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel.Text = "0";
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = u74;
    InventoryChrome.Shadow(TextLabel);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
    local u75 = GameConsole.PixelButton(Frame2, "GetGems", ACCENT);
    glyph(u75, { 0, 90 }, InventoryChrome.ButtonColors.Text);
    u75.Visible = false;
    local u76 = GameConsole.PixelButton(Frame2, "Close", Color3_fromRGB_ret8);
    glyph(u76, { 45, -45 }, Color3_new_ret);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Lock";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u74;
    Frame3.ZIndex = 3;
    Frame3.Visible = false;
    drawItem(Frame3, 242, 1);
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Tabs";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 0;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.Parent = Frame2;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = ScrollingFrame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0, 2);
    UIPadding.PaddingBottom = UDim.new(0, 6);
    UIPadding.Parent = ScrollingFrame;
    local u77 = pinnedShop(Frame2, "NightMarket", "Night Market", 9162, true);
    local u78 = pinnedShop(Frame2, "GrowtokenStore", "Growtokens", 1486, false);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Growtoken";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = u74;
    Frame4.ZIndex = 3;
    Frame4.Visible = false;
    drawItem(Frame4, 1486, 1);
    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.Name = "SubTabs";
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.X;
    ScrollingFrame2.ScrollBarThickness = 0;
    ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.X;
    ScrollingFrame2.CanvasSize = UDim2.new();
    ScrollingFrame2.Parent = Frame2;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Padding = UDim.new(0, 6);
    UIListLayout2.Parent = ScrollingFrame2;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Blurb";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_BODY or FONT;
    TextLabel2.TextColor3 = Color3_fromRGB_ret10 or Color3_new_ret;
    TextLabel2.Text = "";
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.ZIndex = 3;
    TextLabel2.Parent = Frame2;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Note";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_BODY2 or FONT;
    TextLabel3.TextColor3 = Color3_fromRGB_ret19 or Color3_new_ret;
    TextLabel3.Text = "";
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.ZIndex = 3;
    TextLabel3.Parent = Frame2;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel3.Visible = false;
    local ScrollingFrame3 = Instance.new("ScrollingFrame");
    ScrollingFrame3.Name = "Cards";
    ScrollingFrame3.BackgroundTransparency = 1;
    ScrollingFrame3.BorderSizePixel = 0;
    ScrollingFrame3.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame3.ScrollBarThickness = 5;
    ScrollingFrame3.ScrollBarImageColor3 = Color3_fromRGB_ret10;
    ScrollingFrame3.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar;
    ScrollingFrame3.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame3.CanvasSize = UDim2.new();
    ScrollingFrame3.Parent = Frame2;
    local UIListLayout3 = Instance.new("UIListLayout");
    UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout3.Parent = ScrollingFrame3;
    local UIPadding2 = Instance.new("UIPadding");
    UIPadding2.Parent = ScrollingFrame3;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Supporters";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = ScrollingFrame3;
    Frame5.LayoutOrder = 1;
    Frame5.Visible = false;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Packs";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = ScrollingFrame3;
    Frame6.LayoutOrder = 2;
    Frame6.AutomaticSize = Enum.AutomaticSize.Y;
    Frame6.Size = UDim2.fromScale(1, 0);
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.Parent = Frame6;
    local u79 = box("ImageLabel", Frame2, "Moderation", Color3_fromRGB_ret6, 0);
    u79.Visible = false;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Text";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT_BODY or FONT;
    TextLabel4.TextColor3 = Color3_fromRGB_ret10 or Color3_new_ret;
    TextLabel4.Text = "<font color=\"#f0f1c7\">Please spend in moderation.</font> Every pack is optional. Take breaks, and if you\'re under 18, ask a parent or guardian before buying.";
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.ZIndex = 3;
    TextLabel4.Parent = u79;
    TextLabel4.RichText = true;
    TextLabel4.TextWrapped = true;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Notice";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.Parent = Frame2;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Text";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT_BODY2 or FONT;
    TextLabel5.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel5.Text = "";
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.ZIndex = 3;
    TextLabel5.Parent = Frame7;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel5.TextWrapped = true;
    local u80, u81 = GameConsole.PixelButton(Frame7, "Action", Color3_fromRGB_ret8);
    u81.FontFace = FONT_SEMI;
    u80.Visible = false;
    local u82 = nil;
    u80.Activated:Connect(function() -- Line: 606
        -- upvalues: u82 (ref)
        if u82 then
            u82();
        end;
    end);
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "Heading";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = FONT;
    TextLabel6.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel6.Text = "";
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextStrokeTransparency = 1;
    TextLabel6.ZIndex = 3;
    TextLabel6.Parent = Frame2;
    InventoryChrome.Shadow(TextLabel6);
    TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel6.Visible = false;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "SheetShade";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret;
    TextButton.BackgroundTransparency = 0.35;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.Visible = false;
    TextButton.ZIndex = 4;
    TextButton.Parent = Frame2;
    local u83 = box("ImageLabel", Frame2, "Detail", Color3_fromRGB_ret2, 0);
    u83.Active = true;
    u83.ClipsDescendants = true;
    u83.ZIndex = 5;
    local u84, u85 = GameConsole.PixelButton(u83, "Back", Color3_fromRGB_ret8);
    u85.FontFace = FONT_SEMI;
    u85.Text = "Back";
    local u86 = ItemIcon.Sprite(u83, "gui_itembox.png", Vector2_new_ret, 40, UDim2.fromOffset(80, 80));
    u86.Name = "ArtSlot";
    u86.ZIndex = 2;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "Holder";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.Parent = u86;
    Frame8.Size = UDim2.fromScale(1, 1);
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "Title";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT or FONT;
    TextLabel7.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel7.Text = "";
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextStrokeTransparency = 1;
    TextLabel7.ZIndex = 3;
    TextLabel7.Parent = u83;
    InventoryChrome.Shadow(TextLabel7);
    TextLabel7.TextWrapped = true;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Subtitle";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT_BODY or FONT;
    TextLabel8.TextColor3 = Color3_fromRGB_ret10 or Color3_new_ret;
    TextLabel8.Text = "";
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextStrokeTransparency = 1;
    TextLabel8.ZIndex = 3;
    TextLabel8.Parent = u83;
    TextLabel8.TextWrapped = true;
    TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
    local ScrollingFrame4 = Instance.new("ScrollingFrame");
    ScrollingFrame4.Name = "About";
    ScrollingFrame4.BackgroundTransparency = 1;
    ScrollingFrame4.BorderSizePixel = 0;
    ScrollingFrame4.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame4.ScrollBarThickness = 4;
    ScrollingFrame4.ScrollBarImageColor3 = Color3_fromRGB_ret10;
    ScrollingFrame4.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar;
    ScrollingFrame4.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame4.CanvasSize = UDim2.new();
    ScrollingFrame4.ZIndex = 3;
    ScrollingFrame4.Parent = u83;
    local UIPadding3 = Instance.new("UIPadding");
    UIPadding3.PaddingBottom = UDim.new(0, 6);
    UIPadding3.Parent = ScrollingFrame4;
    local TextLabel9 = Instance.new("TextLabel");
    TextLabel9.Name = "Text";
    TextLabel9.BackgroundTransparency = 1;
    TextLabel9.FontFace = FONT_BODY or FONT;
    TextLabel9.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel9.Text = "";
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel9.TextStrokeTransparency = 1;
    TextLabel9.ZIndex = 3;
    TextLabel9.Parent = ScrollingFrame4;
    TextLabel9.RichText = true;
    TextLabel9.TextWrapped = true;
    TextLabel9.TextTruncate = Enum.TextTruncate.None;
    TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel9.Size = UDim2.new(1, -8, 0, 0);
    TextLabel9.AutomaticSize = Enum.AutomaticSize.Y;
    local u87, u88 = GameConsole.PixelButton(u83, "Buy", ACCENT);
    u88.FontFace = FONT_SEMI;
    local TextLabel10 = Instance.new("TextLabel");
    TextLabel10.Name = "Note";
    TextLabel10.BackgroundTransparency = 1;
    TextLabel10.FontFace = FONT_BODY or FONT;
    TextLabel10.TextColor3 = Color3_fromRGB_ret10 or Color3_new_ret;
    TextLabel10.Text = "";
    TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel10.TextStrokeTransparency = 1;
    TextLabel10.ZIndex = 3;
    TextLabel10.Parent = u83;
    TextLabel10.TextWrapped = true;
    local u89, u90 = GameConsole.PixelButton(u83, "GetGems", Color3_fromRGB_ret8);
    u90.FontFace = FONT_SEMI;
    u90.Text = "Get gems";
    local u91, u92 = GameConsole.PixelButton(u83, "Gift", Color3_fromRGB_ret8);
    u92.FontFace = FONT_SEMI;
    u92.Text = "Gift";
    u91.Visible = false;
    local u93 = box("ImageLabel", u83, "GiftName", Color3_fromRGB_ret6, 0);
    u93.Visible = false;
    local TextBox2 = Instance.new("TextBox");
    TextBox2.Name = "FireflyName";
    TextBox2.BackgroundTransparency = 1;
    TextBox2.ClearTextOnFocus = false;
    TextBox2.FontFace = FONT_BODY;
    TextBox2.PlaceholderText = "Friend\'s Firefly name";
    TextBox2.PlaceholderColor3 = Color3.fromRGB(160, 198, 212);
    TextBox2.Text = "";
    TextBox2.TextColor3 = Color3_new_ret;
    TextBox2.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextBox2.Position = UDim2.fromOffset(10, 0);
    TextBox2.Size = UDim2.new(1, -20, 1, 0);
    TextBox2.ZIndex = 3;
    TextBox2.Parent = u93;
    local u94 = nil;
    local u95 = {
        left = 0,
        width = 0,
        giftWidth = 0,
        gap = 0
    };
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "Count";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.Parent = u83;
    Frame9.Visible = false;
    local u96 = GameConsole.PixelButton(Frame9, "Less", Color3_fromRGB_ret8);
    glyph(u96, { 0 }, Color3_new_ret);
    local u97 = GameConsole.PixelButton(Frame9, "More", Color3_fromRGB_ret8);
    glyph(u97, { 0, 90 }, Color3_new_ret);
    local u98, u99 = GameConsole.PixelButton(Frame9, "Max", Color3_fromRGB_ret8);
    u99.FontFace = FONT_SEMI;
    u99.Text = "Max";
    local u100 = box("ImageLabel", Frame9, "Field", Color3_fromRGB_ret6, 0);
    local TextBox3 = Instance.new("TextBox");
    TextBox3.Name = "Amount";
    TextBox3.BackgroundTransparency = 1;
    TextBox3.ClearTextOnFocus = true;
    TextBox3.FontFace = FONT_BODY2;
    TextBox3.PlaceholderText = "1";
    TextBox3.PlaceholderColor3 = Color3.fromRGB(160, 198, 212);
    TextBox3.Text = "1";
    TextBox3.TextColor3 = Color3_new_ret;
    TextBox3.TextXAlignment = Enum.TextXAlignment.Center;
    TextBox3.Position = UDim2.fromOffset(6, -1);
    TextBox3.Size = UDim2.new(1, -16, 1, -3);
    TextBox3.ZIndex = 3;
    TextBox3.Parent = u100;
    local TextLabel11 = Instance.new("TextLabel");
    TextLabel11.Name = "Empty";
    TextLabel11.BackgroundTransparency = 1;
    TextLabel11.FontFace = FONT_BODY or FONT;
    TextLabel11.TextColor3 = Color3_fromRGB_ret10 or Color3_new_ret;
    TextLabel11.Text = "Pick an item to see what it gives you.";
    TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel11.TextStrokeTransparency = 1;
    TextLabel11.ZIndex = 3;
    TextLabel11.Parent = u83;
    TextLabel11.TextWrapped = true;
    TextLabel11.TextXAlignment = Enum.TextXAlignment.Center;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "Received";
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Image = AssetImages.Get("firefly_store_overlays.png");
    ImageLabel3.ImageRectOffset = Vector2_new_ret3;
    ImageLabel3.ImageRectSize = Vector2_new_ret2;
    ImageLabel3.ZIndex = 4;
    ImageLabel3.Parent = u83;
    ImageLabel3.Visible = false;
    ImageLabel3.ZIndex = 6;
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "ConfirmShade";
    TextButton2.Text = "";
    TextButton2.AutoButtonColor = false;
    TextButton2.BorderSizePixel = 0;
    TextButton2.BackgroundColor3 = Color3_fromRGB_ret;
    TextButton2.BackgroundTransparency = 0.3;
    TextButton2.Size = UDim2.fromScale(1, 1);
    TextButton2.Visible = false;
    TextButton2.ZIndex = 20;
    TextButton2.Parent = Frame2;
    local u101 = box("ImageLabel", TextButton2, "Confirm", Color3_fromRGB_ret2, 0);
    u101.Active = true;
    u101.AnchorPoint = Vector2.new(0.5, 0.5);
    u101.Position = UDim2.fromScale(0.5, 0.5);
    local TextLabel12 = Instance.new("TextLabel");
    TextLabel12.Name = "Heading";
    TextLabel12.BackgroundTransparency = 1;
    TextLabel12.FontFace = FONT or FONT;
    TextLabel12.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel12.Text = "Confirm purchase";
    TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel12.TextStrokeTransparency = 1;
    TextLabel12.ZIndex = 3;
    TextLabel12.Parent = u101;
    InventoryChrome.Shadow(TextLabel12);
    local u102 = ItemIcon.Sprite(u101, "gui_itembox.png", Vector2_new_ret, 40, UDim2.fromOffset(64, 64));
    u102.Name = "ArtSlot";
    u102.ZIndex = 2;
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "Holder";
    Frame10.BackgroundTransparency = 1;
    Frame10.BorderSizePixel = 0;
    Frame10.Parent = u102;
    Frame10.Size = UDim2.fromScale(1, 1);
    local TextLabel13 = Instance.new("TextLabel");
    TextLabel13.Name = "What";
    TextLabel13.BackgroundTransparency = 1;
    TextLabel13.FontFace = FONT_SEMI or FONT;
    TextLabel13.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel13.Text = "";
    TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel13.TextStrokeTransparency = 1;
    TextLabel13.ZIndex = 3;
    TextLabel13.Parent = u101;
    TextLabel13.TextWrapped = true;
    TextLabel13.TextYAlignment = Enum.TextYAlignment.Top;
    local TextLabel14 = Instance.new("TextLabel");
    TextLabel14.Name = "Each";
    TextLabel14.BackgroundTransparency = 1;
    TextLabel14.FontFace = FONT_BODY or FONT;
    TextLabel14.TextColor3 = Color3_fromRGB_ret10 or Color3_new_ret;
    TextLabel14.Text = "";
    TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel14.TextStrokeTransparency = 1;
    TextLabel14.ZIndex = 3;
    TextLabel14.Parent = u101;
    TextLabel14.TextWrapped = true;
    TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel14.TextYAlignment = Enum.TextYAlignment.Top;
    local u103 = box("ImageLabel", u101, "Total", Color3_fromRGB_ret6, 0);
    local TextLabel15 = Instance.new("TextLabel");
    TextLabel15.Name = "Label";
    TextLabel15.BackgroundTransparency = 1;
    TextLabel15.FontFace = FONT_BODY2 or FONT;
    TextLabel15.TextColor3 = Color3_fromRGB_ret10 or Color3_new_ret;
    TextLabel15.Text = "Total";
    TextLabel15.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel15.TextStrokeTransparency = 1;
    TextLabel15.ZIndex = 3;
    TextLabel15.Parent = u103;
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "Row";
    Frame11.BackgroundTransparency = 1;
    Frame11.BorderSizePixel = 0;
    Frame11.Parent = u103;
    Frame11.ZIndex = 3;
    local UIListLayout4 = Instance.new("UIListLayout");
    UIListLayout4.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Right;
    UIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout4.Padding = UDim.new(0, 6);
    UIListLayout4.Parent = Frame11;
    local ImageLabel4 = Instance.new("ImageLabel");
    ImageLabel4.Name = "Gem";
    ImageLabel4.BackgroundTransparency = 1;
    ImageLabel4.Image = AssetImages.Get("cash_icon_overlay.png");
    ImageLabel4.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel4.ZIndex = 3;
    ImageLabel4.Parent = Frame11;
    ImageLabel4.LayoutOrder = 1;
    local TextLabel16 = Instance.new("TextLabel");
    TextLabel16.Name = "Amount";
    TextLabel16.BackgroundTransparency = 1;
    TextLabel16.FontFace = FONT or FONT;
    TextLabel16.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel16.Text = "";
    TextLabel16.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel16.TextStrokeTransparency = 1;
    TextLabel16.ZIndex = 3;
    TextLabel16.Parent = Frame11;
    TextLabel16.LayoutOrder = 2;
    TextLabel16.AutomaticSize = Enum.AutomaticSize.X;
    local TextLabel17 = Instance.new("TextLabel");
    TextLabel17.Name = "After";
    TextLabel17.BackgroundTransparency = 1;
    TextLabel17.FontFace = FONT_BODY or FONT;
    TextLabel17.TextColor3 = Color3_fromRGB_ret10 or Color3_new_ret;
    TextLabel17.Text = "";
    TextLabel17.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel17.TextStrokeTransparency = 1;
    TextLabel17.ZIndex = 3;
    TextLabel17.Parent = u101;
    TextLabel17.TextWrapped = true;
    local u104 = box("ImageLabel", u101, "BackpackWarn", Color3_fromRGB_ret13, 0);
    u104.Visible = false;
    u104.ZIndex = 2;
    local TextLabel18 = Instance.new("TextLabel");
    TextLabel18.Name = "Text";
    TextLabel18.BackgroundTransparency = 1;
    TextLabel18.FontFace = FONT_SEMI or FONT;
    TextLabel18.TextColor3 = Color3_fromRGB_ret14 or Color3_new_ret;
    TextLabel18.Text = "";
    TextLabel18.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel18.TextStrokeTransparency = 1;
    TextLabel18.ZIndex = 3;
    TextLabel18.Parent = u104;
    TextLabel18.TextWrapped = true;
    TextLabel18.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel18.Position = UDim2.fromOffset(12, 6);
    TextLabel18.Size = UDim2.new(1, -26, 1, -14);
    TextLabel18.ZIndex = 3;
    local u105, u106 = GameConsole.PixelButton(u101, "Cancel", Color3_fromRGB_ret8);
    u106.FontFace = FONT_SEMI;
    u106.Text = "Cancel";
    local u107, u108 = GameConsole.PixelButton(u101, "Buy", ACCENT);
    u108.FontFace = FONT_SEMI;
    u108.Text = "Buy";
    local CaptionShadow = u107:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    local u109 = false;
    local u110 = 0;
    local u111 = 0;
    local u112 = 0;
    local u113 = false;
    local u114 = 0;
    local u115 = 0;
    local u116 = 0;
    local u117 = 0;
    local u118 = 0;
    local u119 = 0;
    local u120 = 0;
    local u121 = 0;
    local u122 = 0;
    local u123 = 0;
    local u124 = {};
    local u125 = {};
    local u126 = {};
    local u127 = {};
    local u128 = {};
    local u129 = {};
    local u130 = {};
    local u131 = {};
    local u132 = false;
    local u133 = {
        rawMain = nil,
        randomRestricted = PlayerPolicy.IsPaidRandomRestricted(u69),
        tradeRestricted = PlayerPolicy.IsPaidTradeRestricted(u69),
        staleRetry = {}
    };
    local u134 = nil;
    local u135 = nil;
    local u136 = "";
    local u137 = false;
    local u138 = 0;
    local u139 = false;
    local u140 = false;
    local u141 = {};
    local u142 = {
        unit = 48,
        text = 16,
        small = 13,
        tab = 44,
        tabIcon = 28,
        chip = 40
    };
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = -1;
    local u143 = nil;
    local u144 = 0;
    local u145 = 1;
    local u146 = nil;
    local u147 = nil;
    local u148 = {
        aboutTop = 0,
        aboutHeight = 0,
        countHeight = 0,
        gap = 0,
        noteFull = 0,
        noteNarrow = 0,
        noteHeight = 0
    };
    local u149 = {
        width = 0,
        inset = 18,
        inner = 0,
        gap = 8,
        button = 44,
        afterTop = 0,
        afterFull = 45,
        afterShort = 24,
        warnHeight = 56,
        whatLeft = 0,
        whatTop = 0,
        whatWidth = 0,
        artSize = 64
    };
    local u150 = "gems";
    local u151 = nil;
    local u152 = { {
            code = "night_market",
            name = "Goods",
            icon = 9162
        } };
    local u153 = "night_market";

    local function activeTab() -- Line: 858
        -- upvalues: u150 (ref), u153 (ref), u134 (ref)
        if u150 == "market" then
            return u153;
        end;

        return u150 == "tokens" and "growtoken_store" or u134;
    end;

    local function groupOf(p154: string?) -- Line: 862
        -- upvalues: u125 (copy)
        for _, v in ipairs(u125) do
            local v155 = v;

            for _, v2 in ipairs(v.tabs) do
                if v2.code == p154 then
                    return v155;
                end;
            end;
        end;

        return nil;
    end;

    local function chipTabs() -- Line: 870
        -- upvalues: u150 (ref), u152 (ref), groupOf (copy), u134 (ref)
        if u150 == "market" then
            return u152;
        end;

        if u150 == "tokens" then
            return {};
        end;

        local v156 = groupOf(u134);

        return not v156 and {} or v156.tabs;
    end;

    local function balanceNow() -- Line: 877
        -- upvalues: u69 (copy)
        local Attribute = u69:GetAttribute("Gems");

        return (typeof(Attribute) ~= "number" or (Attribute < 0 or Attribute >= (1 / 0))) and 0 or math.floor(Attribute);
    end;

    local function lockPrice(p157: number, p158: boolean?) -- Line: 883
        -- upvalues: grouped (ref)
        if p157 % 10000 == 0 then
            local v159 = p157 // 10000;

            return grouped(v159) .. (not p158 and " BGL" or " Blue Gem Lock" .. (v159 == 1 and "" or "s"));
        end;

        if p157 % 100 ~= 0 then
            return grouped(p157) .. (not p158 and " WL" or " World Lock" .. (p157 == 1 and "" or "s"));
        end;

        local v160 = p157 // 100;

        return grouped(v160) .. (not p158 and " DL" or " Diamond Lock" .. (v160 == 1 and "" or "s"));
    end;

    local function freeLocks(p161: number) -- Line: 895
        -- upvalues: u69 (copy)
        local Attribute = u69:GetAttribute("Inventory_" .. p161);
        local Attribute2 = u69:GetAttribute("Bound_" .. p161);
        local v162 = typeof(Attribute) ~= "number" and 0 or Attribute;
        local v163;

        if typeof(Attribute2) == "number" and Attribute2 > 0 then
            local math_floor_ret = math.floor(Attribute2);
            v163 = math.min(math_floor_ret, v162);
        else
            v163 = 0;
        end;

        return math.max(0, v162 - v163);
    end;

    local function lockValue() -- Line: 902
        -- upvalues: freeLocks (copy)
        return freeLocks(242) + freeLocks(1796) * 100 + freeLocks(7188) * 10000;
    end;

    local function breakNote(p164: number) -- Line: 907
        -- upvalues: freeLocks (copy)
        local v165 = freeLocks(242);

        if p164 <= v165 then
            return "";
        end;

        local v166 = p164 - v165;

        if v166 > freeLocks(1796) * 100 then
            return " A Blue Gem Lock will be broken for change.";
        end;

        local math_ceil_ret = math.ceil(v166 / 100);

        return string.format(" %d Diamond Lock%s will be broken: you get %d World Locks back.", math_ceil_ret, math_ceil_ret == 1 and "" or "s", math_ceil_ret * 100 - v166);
    end;

    local function gemsTab() -- Line: 921
        -- upvalues: u124 (copy), u129 (copy)
        for _, v in ipairs(u124) do
            if v.code == "gems_menu" then
                return v.code;
            end;
        end;

        for _, v in ipairs(u124) do
            local v167 = u129[v.code];

            if v167 then
                local v168 = v;

                for _, v2 in ipairs(v167) do
                    if v2.robux then
                        return v168.code;
                    end;
                end;
            end;
        end;

        return nil;
    end;

    local function request(p169: string) -- Line: 936
        -- upvalues: PlayerPolicy (ref), u69 (copy), u130 (copy), u70 (copy)
        if p169 == "lunarium_menu" and PlayerPolicy.IsPaidRandomRestricted(u69) then
            return;
        end;

        u130[p169] = os.clock();
        u70.navigate(p169);
    end;

    local function pump() -- Line: 943
        -- upvalues: u109 (ref), u132 (ref), u130 (copy), u129 (copy), u124 (copy), PlayerPolicy (ref), u69 (copy), u70 (copy)
        if not (u109 and u132) then
            return;
        end;

        for i, v in pairs(u130) do
            if not u129[i] and os.clock() - v < 6 then
                return;
            end;
        end;

        for _, v in ipairs(u124) do
            if v.code ~= "song_market" and not (u129[v.code] or u130[v.code]) then
                local code = v.code;

                if code == "lunarium_menu" and PlayerPolicy.IsPaidRandomRestricted(u69) then
                    return;
                end;

                u130[code] = os.clock();
                u70.navigate(code);

                return;
            end;
        end;
    end;

    local u170 = nil;
    local u171 = nil;
    local u172 = nil;

    local function tint(p173: userdata, p174, p175: boolean?) -- Line: 960
        -- upvalues: GuiService (ref), TweenService (ref), TweenInfo_new_ret2 (ref)
        if p175 and not GuiService.ReducedMotionEnabled then
            TweenService:Create(p173, TweenInfo_new_ret2, {
                ImageColor3 = p174
            }):Play();

            return;
        end;

        p173.ImageColor3 = p174;
    end;

    local function paintButton(p176: userdata, p177: userdata, p178: boolean, p179: boolean, p180: boolean?) -- Line: 969
        -- upvalues: tint (copy), InventoryChrome (ref)
        local v181;

        if p178 then
            v181 = InventoryChrome.ButtonColors.Primary;
        else
            v181 = InventoryChrome.ButtonColors.Secondary;
        end;

        tint(p176, v181, p180);
        local CaptionShadow2 = p176:FindFirstChild("CaptionShadow");

        if CaptionShadow2 then
            CaptionShadow2.Visible = not p178 and p177.Visible;
        end;
    end;

    local function paintTabs(p182: boolean?) -- Line: 974
        -- upvalues: u150 (ref), u136 (ref), groupOf (copy), u134 (ref), u126 (copy), tint (copy), InventoryChrome (ref), u127 (copy), u153 (ref), u77 (copy), u78 (copy)
        local v183 = u150 == "market";
        local v184;

        if u150 == "gems" and u136 == "" then
            v184 = groupOf(u134);
        else
            v184 = nil;
        end;

        for i, v in pairs(u126) do
            local button = v.button;
            local caption = v.caption;
            local v185;

            if v184 == nil then
                v185 = false;
            else
                v185 = v184.key == i;
            end;

            local v186;

            if v185 then
                v186 = InventoryChrome.ButtonColors.Primary;
            else
                v186 = InventoryChrome.ButtonColors.Secondary;
            end;

            tint(button, v186, p182);
            local CaptionShadow2 = button:FindFirstChild("CaptionShadow");

            if CaptionShadow2 then
                CaptionShadow2.Visible = not v185 and caption.Visible;
            end;
        end;

        for i, v in pairs(u127) do
            local button = v.button;
            local caption = v.caption;
            local v187;

            if v183 or u136 == "" then
                local v188;

                if u150 == "market" then
                    v188 = u153;
                else
                    v188 = u150 == "tokens" and "growtoken_store" or u134;
                end;

                v187 = i == v188;
            else
                v187 = false;
            end;

            local v189;

            if v187 then
                v189 = InventoryChrome.ButtonColors.Primary;
            else
                v189 = InventoryChrome.ButtonColors.Secondary;
            end;

            tint(button, v189, p182);
            local CaptionShadow2 = button:FindFirstChild("CaptionShadow");

            if CaptionShadow2 then
                CaptionShadow2.Visible = not v187 and caption.Visible;
            end;
        end;

        local button = u77.button;
        local caption = u77.caption;

        if v183 then
            v183 = u136 == "";
        end;

        local v190;

        if v183 then
            v190 = InventoryChrome.ButtonColors.Primary;
        else
            v190 = InventoryChrome.ButtonColors.Secondary;
        end;

        tint(button, v190, p182);
        local CaptionShadow2 = button:FindFirstChild("CaptionShadow");

        if CaptionShadow2 then
            CaptionShadow2.Visible = not v183 and caption.Visible;
        end;

        local button2 = u78.button;
        local caption2 = u78.caption;
        local v191 = u150 == "tokens";
        local v192;

        if v191 then
            v192 = InventoryChrome.ButtonColors.Primary;
        else
            v192 = InventoryChrome.ButtonColors.Secondary;
        end;

        tint(button2, v192, p182);
        local CaptionShadow3 = button2:FindFirstChild("CaptionShadow");

        if CaptionShadow3 then
            CaptionShadow3.Visible = not v191 and caption2.Visible;
        end;
    end;

    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 987
        -- upvalues: TextLabel (copy), grouped (ref), NumberValue (copy)
        local math_round_ret = math.round(NumberValue.Value);
        TextLabel.Text = grouped((math.max(0, math_round_ret)));
    end);

    local function paintBalance() -- Line: 990
        -- upvalues: u150 (ref), freeLocks (copy), GrowtokenPayment (ref), u69 (copy), u143 (ref), NumberValue (copy), u109 (ref), GuiService (ref), TextLabel (copy), grouped (ref), GameConsole (ref), Frame4 (copy), Frame3 (copy), ImageLabel2 (copy), TweenService (ref), TweenInfo_new_ret4 (ref), u75 (copy), gemsTab (copy)
        local v193;

        if u150 == "market" then
            v193 = freeLocks(242) + freeLocks(1796) * 100 + freeLocks(7188) * 10000;
        elseif u150 == "tokens" then
            v193 = GrowtokenPayment.Balance(u69);
        else
            local Attribute = u69:GetAttribute("Gems");
            v193 = (typeof(Attribute) ~= "number" or (Attribute < 0 or Attribute >= (1 / 0))) and 0 or math.floor(Attribute);
        end;

        if u143 then
            u143:Cancel();
            u143 = nil;
        end;

        local Value = NumberValue.Value;

        if Value < 0 or (not u109 or GuiService.ReducedMotionEnabled) then
            NumberValue.Value = v193;
            TextLabel.Text = grouped(v193);
        elseif v193 ~= Value then
            if Value < v193 then
                local v194;

                if u150 == "tokens" then
                    v194 = Frame4;
                elseif u150 == "market" then
                    v194 = Frame3;
                else
                    v194 = ImageLabel2;
                end;

                GameConsole.Pop(v194, 1.4);
            end;

            local v195 = TweenService:Create(NumberValue, TweenInfo_new_ret4, {
                Value = v193
            });
            u143 = v195;
            v195:Play();
        end;

        local v196;

        if u150 == "gems" then
            v196 = gemsTab() ~= nil;
        else
            v196 = false;
        end;

        u75.Visible = v196;
    end;

    local function accent() -- Line: 1010
        -- upvalues: u150 (ref), Color3_fromRGB_ret19 (ref), ACCENT (ref)
        if u150 == "market" then
            return Color3_fromRGB_ret19;
        end;

        return ACCENT;
    end;

    local function paintCards(p197: boolean?) -- Line: 1014
        -- upvalues: u141 (copy), tint (copy), u135 (ref), u150 (ref), Color3_fromRGB_ret19 (ref), ACCENT (ref), Color3_new_ret (ref)
        for i, v in pairs(u141) do
            local v198;

            if u135 == nil or u135.code ~= i then
                v198 = Color3_new_ret;
            elseif u150 == "market" then
                v198 = Color3_fromRGB_ret19;
            else
                v198 = ACCENT;
            end;

            tint(v, v198, p197);
        end;
    end;

    local u199 = nil;
    local u200 = nil;
    local u201 = nil;
    local u202 = nil;
    local u203 = nil;

    local function selectTab(p204: string) -- Line: 1026
        -- upvalues: PlayerPolicy (ref), u69 (copy), GameAudio (ref), script_Parent (ref), u68 (copy), u109 (ref), selectTab (copy), u203 (ref), u150 (ref), u199 (ref), groupOf (copy), u134 (ref), u153 (ref), u136 (ref), u128 (copy), TextBox (copy), u135 (ref), u112 (ref), u113 (ref), u140 (ref), DialogMotion (ref), u83 (copy), u172 (ref), u126 (copy), GameConsole (ref), u127 (copy), paintTabs (copy), u129 (copy), u130 (copy), u70 (copy), ScrollingFrame3 (copy), u170 (ref)
        if p204 == "lunarium_menu" and PlayerPolicy.IsPaidRandomRestricted(u69) then
            return;
        end;

        if p204 == "song_market" then
            GameAudio.Play("Click");
            local success, result = pcall(require, script_Parent:FindFirstChild("SongMarketPanel"));

            if success and result then
                result.Open(u68, {
                    back = function(p205: string?) -- Line: 1035, Name: back
                        -- upvalues: u109 (ref), selectTab (ref)
                        if p205 and u109 then
                            selectTab(p205);
                        end;
                    end,

                    close = function() -- Line: 1038, Name: close
                        -- upvalues: u203 (ref)
                        if u203 then
                            u203();
                        end;
                    end
                });
            end;

            return;
        end;

        local v206;

        if p204 == "growtoken_store" then
            v206 = "tokens";
        else
            local v207;

            if p204 == nil then
                v207 = false;
            else
                v207 = string.sub(p204, 1, 6) == "night_";
            end;

            v206 = v207 and "market" or "gems";
        end;

        if u150 ~= v206 then
            u199(v206, p204);

            return;
        end;

        local v208 = groupOf(u134);

        if u150 == "market" then
            if u153 == p204 then
                return;
            end;

            u153 = p204;
        else
            if u134 == p204 and u136 == "" then
                return;
            end;

            u134 = p204;
            local v209 = groupOf(p204);

            if v209 then
                u128[v209.key] = p204;
            end;
        end;

        if u136 ~= "" then
            u136 = "";
            TextBox.Text = "";
        end;

        u135 = nil;
        u112 = u112 + 1;
        u113 = false;
        u140 = false;
        DialogMotion.Stop(u83);
        GameAudio.Play("InventorySelect");

        if u150 == "market" or groupOf(p204) == v208 then
            local v210 = u127[p204];

            if v210 then
                GameConsole.Pop(v210.button, 1.06);
            end;
        else
            u172();
            local v211 = groupOf(p204);

            if v211 then
                v211 = u126[v211.key];
            end;

            if v211 then
                GameConsole.Pop(v211.button, 1.04);
            end;
        end;

        paintTabs(true);

        if not u129[p204] then
            local v212 = u130[p204];

            if not (v212 and os.clock() - v212 < 6 or p204 == "lunarium_menu" and PlayerPolicy.IsPaidRandomRestricted(u69)) then
                u130[p204] = os.clock();
                u70.navigate(p204);
            end;
        end;

        ScrollingFrame3.CanvasPosition = Vector2.zero;
        u170(true);
    end;

    local function selectGroup(p213: string) -- Line: 1090
        -- upvalues: u125 (copy), u128 (copy), u150 (ref), u136 (ref), groupOf (copy), u134 (ref), selectTab (copy)
        for _, v in ipairs(u125) do
            if v.key == p213 and #v.tabs > 0 then
                local v214 = u128[p213];
                local v215 = false;
                local v216;

                if v214 then
                    v216 = v;

                    for _, v2 in ipairs(v.tabs) do
                        if v2.code == v214 then
                            v215 = true;
                            break;
                        end;
                    end;
                else
                    v216 = v;
                end;

                if not v215 then
                    v214 = v216.tabs[1].code;
                end;

                if u150 == "gems" and (u136 == "" and groupOf(u134) == v216) then
                    return;
                end;

                selectTab(v214);

                return;
            end;
        end;
    end;

    local function buildTabs() -- Line: 1111
        -- upvalues: ScrollingFrame (copy), u126 (copy), u125 (copy), u142 (copy), GameConsole (ref), Color3_fromRGB_ret9 (ref), FONT_SEMI (ref), pixelIcon (ref), u54 (ref), drawItem (ref), selectGroup (copy), paintTabs (copy)
        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child:IsA("Frame") then
                child:Destroy();
            end;
        end;

        table.clear(u126);

        for i, v in ipairs(u125) do
            local key = v.key;
            local Frame12 = Instance.new("Frame");
            Frame12.Name = key;
            Frame12.BackgroundTransparency = 1;
            Frame12.BorderSizePixel = 0;
            Frame12.Parent = ScrollingFrame;
            Frame12.LayoutOrder = i;
            Frame12.Size = UDim2.new(1, 0, 0, u142.tab);
            local v217, v218 = GameConsole.PixelButton(Frame12, "Button", Color3_fromRGB_ret9);
            v217.AnchorPoint = Vector2.new(0.5, 0.5);
            v217.Position = UDim2.fromScale(0.5, 0.5);
            v217.Size = UDim2.fromScale(1, 1);
            v218.FontFace = FONT_SEMI;
            v218.Text = v.name;
            v218.TextXAlignment = Enum.TextXAlignment.Left;
            v218.TextTruncate = Enum.TextTruncate.AtEnd;
            local Frame13 = Instance.new("Frame");
            Frame13.Name = "Icon";
            Frame13.BackgroundTransparency = 1;
            Frame13.BorderSizePixel = 0;
            Frame13.Parent = v217;
            Frame13.AnchorPoint = Vector2.new(0, 0.5);
            Frame13.ZIndex = 3;

            if not pixelIcon(Frame13, u54[v.key]) then
                drawItem(Frame13, v.icon, 1);
            end;

            v217.Activated:Connect(function() -- Line: 1133
                -- upvalues: selectGroup (ref), v (copy)
                selectGroup(v.key);
            end);
            u126[v.key] = {
                button = v217,
                caption = v218,
                icon = Frame13
            };
        end;

        paintTabs();
    end;

    local function layoutChips() -- Line: 1140
        -- upvalues: u127 (copy), TextService (ref), u142 (copy)
        for _, v in pairs(u127) do
            local X = TextService:GetTextSize(v.caption.Text, u142.small + 1, Enum.Font.MontserratBold, Vector2.new(1000, 100)).X;
            v.caption.TextSize = u142.small + 1;
            local icon = v.icon;

            if icon then
                v.button.Size = UDim2.fromOffset(X + 34 + 22, u142.chip);
                icon.Position = UDim2.new(0, 14, 0.5, -10);
                icon.Size = UDim2.fromOffset(16, 16);
                v.caption.TextXAlignment = Enum.TextXAlignment.Left;
                v.caption.Position = UDim2.fromOffset(36, -2);
                v.caption.Size = UDim2.new(1, -46, 1, 0);
            else
                v.button.Size = UDim2.fromOffset(X + 34, u142.chip);
            end;
        end;
    end;

    u172 = function() -- Line: 1159
        -- upvalues: ScrollingFrame2 (copy), u127 (copy), chipTabs (copy), u150 (ref), GameConsole (ref), Color3_fromRGB_ret9 (ref), FONT_SEMI (ref), u55 (ref), pixelIcon (ref), selectTab (copy), layoutChips (copy), paintTabs (copy), u200 (ref)
        for _, child in ipairs(ScrollingFrame2:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        table.clear(u127);
        local v219 = chipTabs();

        if #v219 > 1 or u150 == "market" then
            for i, v in ipairs(v219) do
                local v220, v221 = GameConsole.PixelButton(ScrollingFrame2, v.code, Color3_fromRGB_ret9);
                v220.LayoutOrder = i;
                v221.FontFace = FONT_SEMI;
                v221.Text = v.name;
                local v222;

                if u55[v.code] then
                    v222 = Instance.new("Frame");
                    v222.Name = "Icon";
                    v222.BackgroundTransparency = 1;
                    v222.BorderSizePixel = 0;
                    v222.Parent = v220;
                    v222.ZIndex = 3;
                    pixelIcon(v222, u55[v.code]);
                else
                    v222 = nil;
                end;

                v220.Activated:Connect(function() -- Line: 1179
                    -- upvalues: selectTab (ref), v (copy)
                    selectTab(v.code);
                end);
                u127[v.code] = {
                    button = v220,
                    caption = v221,
                    icon = v222
                };
            end;
        end;

        ScrollingFrame2.CanvasPosition = Vector2.zero;
        layoutChips();
        paintTabs();
        u200();
    end;

    local function layoutTabs(p223: number) -- Line: 1189
        -- upvalues: u126 (copy), u77 (copy), u78 (copy), u142 (copy), layoutChips (copy), paintTabs (copy)
        local v224 = {};

        for _, v in pairs(u126) do
            table.insert(v224, v);
        end;

        table.insert(v224, u77);
        table.insert(v224, u78);

        for _, v in ipairs(v224) do
            if v.button ~= u77.button and v.button ~= u78.button then
                v.button.Parent.Size = UDim2.new(1, 0, 0, u142.tab);
            end;

            v.icon.Size = UDim2.fromOffset(u142.tabIcon, u142.tabIcon);
            local v225 = p223 < 120;
            v.caption.Visible = not v225;
            v.icon.Position = UDim2.new(0, not v225 and 9 or (p223 - u142.tabIcon) / 2 - 2, 0.5, -2);
            local v226 = 9 + u142.tabIcon + 8;
            v.caption.Position = UDim2.fromOffset(v226, -2);
            v.caption.Size = UDim2.new(1, -v226 - 8, 1, 0);
            v.caption.TextSize = u142.text;
        end;

        layoutChips();
        paintTabs();
    end;

    local function priceChip(p227: userdata, p228: table, p229: number) -- Line: 1213
        -- upvalues: AssetImages (ref), Color3_fromRGB_ret7 (ref), Color3_new_ret (ref), FONT (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret10 (ref), utf8_char_ret (ref), grouped (ref), Color3_fromRGB_ret11 (ref), drawItem (ref)
        local ImageLabel5 = Instance.new("ImageLabel");
        ImageLabel5.Name = "Price";
        ImageLabel5.BackgroundTransparency = 1;
        ImageLabel5.Image = AssetImages.Get("gui_box_upwhite.png");
        ImageLabel5.ImageColor3 = Color3_fromRGB_ret7;
        ImageLabel5.ScaleType = Enum.ScaleType.Slice;
        ImageLabel5.SliceCenter = Rect.new(9, 9, 22, 22);
        ImageLabel5.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel5.ZIndex = 3;
        ImageLabel5.Parent = p227;
        local Frame12 = Instance.new("Frame");
        Frame12.Name = "Row";
        Frame12.BackgroundTransparency = 1;
        Frame12.BorderSizePixel = 0;
        Frame12.Parent = ImageLabel5;
        Frame12.Size = UDim2.new(1, 0, 1, -3);
        Frame12.ZIndex = 4;
        local UIListLayout5 = Instance.new("UIListLayout");
        UIListLayout5.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Center;
        UIListLayout5.VerticalAlignment = Enum.VerticalAlignment.Center;
        UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout5.Padding = UDim.new(0, 5);
        UIListLayout5.Parent = Frame12;
        local TextLabel19 = Instance.new("TextLabel");
        TextLabel19.Name = "Amount";
        TextLabel19.BackgroundTransparency = 1;
        TextLabel19.FontFace = FONT;
        TextLabel19.TextColor3 = Color3_new_ret or Color3_new_ret;
        TextLabel19.Text = "";
        TextLabel19.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel19.TextStrokeTransparency = 1;
        TextLabel19.ZIndex = 3;
        TextLabel19.Parent = Frame12;
        TextLabel19.LayoutOrder = 2;
        TextLabel19.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel19.Size = UDim2.fromOffset(0, p229);
        TextLabel19.TextSize = p229;
        TextLabel19.ZIndex = 4;

        if p228.limit and p228.limit.left <= 0 or p228.stock and p228.stock.left <= 0 then
            TextLabel19.Text = "Sold out";
            TextLabel19.TextColor3 = Color3_fromRGB_ret12;

            return ImageLabel5;
        end;

        if p228.owned then
            TextLabel19.Text = "Owned";
            TextLabel19.TextColor3 = Color3_fromRGB_ret10;

            return ImageLabel5;
        end;

        if p228.robux then
            TextLabel19.Text = utf8_char_ret .. " " .. grouped(p228.robux);
            TextLabel19.TextColor3 = Color3_fromRGB_ret11;

            return ImageLabel5;
        end;

        if p228.tokens then
            local Frame13 = Instance.new("Frame");
            Frame13.Name = "Growtoken";
            Frame13.BackgroundTransparency = 1;
            Frame13.BorderSizePixel = 0;
            Frame13.Parent = Frame12;
            Frame13.LayoutOrder = 1;
            Frame13.Size = UDim2.fromOffset(p229, p229);
            drawItem(Frame13, 1486, 1);
            TextLabel19.Text = grouped(p228.tokens);

            return ImageLabel5;
        end;

        if p228.locks then
            local Frame13 = Instance.new("Frame");
            Frame13.Name = "Lock";
            Frame13.BackgroundTransparency = 1;
            Frame13.BorderSizePixel = 0;
            Frame13.Parent = Frame12;
            Frame13.LayoutOrder = 1;
            Frame13.Size = UDim2.fromOffset(p229, p229);
            drawItem(Frame13, p228.locks % 10000 == 0 and 7188 or (p228.locks % 100 == 0 and 1796 or 242), 1);
            local locks = p228.locks;
            local v230;

            if locks % 10000 == 0 then
                v230 = grouped(locks // 10000) .. " BGL";
            elseif locks % 100 == 0 then
                v230 = grouped(locks // 100) .. " DL";
            else
                v230 = grouped(locks) .. " WL";
            end;

            TextLabel19.Text = v230;

            return ImageLabel5;
        end;

        if not p228.price then
            TextLabel19.Text = "Maxed";
            TextLabel19.TextColor3 = Color3_fromRGB_ret10;

            return ImageLabel5;
        end;

        local ImageLabel6 = Instance.new("ImageLabel");
        ImageLabel6.Name = "Gem";
        ImageLabel6.BackgroundTransparency = 1;
        ImageLabel6.Image = AssetImages.Get("cash_icon_overlay.png");
        ImageLabel6.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel6.ZIndex = 3;
        ImageLabel6.Parent = Frame12;
        ImageLabel6.LayoutOrder = 1;
        ImageLabel6.Size = UDim2.fromOffset(p229, p229);
        ImageLabel6.ZIndex = 4;
        TextLabel19.Text = grouped(p228.price);

        return ImageLabel5;
    end;

    local function pick(p231: table) -- Line: 1274
        -- upvalues: u139 (ref), u140 (ref), u135 (ref), ScrollingFrame4 (copy), GameAudio (ref), paintCards (copy), u112 (ref), u113 (ref), DialogMotion (ref), u83 (copy), u171 (ref), TextButton (copy), GameConsole (ref), u86 (copy)
        local v232 = u139 and not u140;
        u135 = p231;
        ScrollingFrame4.CanvasPosition = Vector2.zero;
        GameAudio.Play("InventorySelect");
        paintCards(true);

        if v232 then
            u112 = u112 + 1;
            u113 = false;
            DialogMotion.Stop(u83);
        end;

        u140 = true;
        u171();

        if v232 then
            DialogMotion.Open(u83, {
                shadeAlpha = 0.35,
                shade = TextButton
            });

            return;
        end;

        GameConsole.Pop(u86, 1.12);
    end;

    local function buildCard(u233: table, p234: number, p235: number?) -- Line: 1297
        -- upvalues: Frame6 (copy), WinterSeason (ref), box (ref), Color3_fromRGB_ret16 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret3 (ref), GameConsole (ref), Color3_new_ret (ref), FONT_SEMI (ref), FONT (ref), InventoryChrome (ref), u139 (ref), u142 (copy), drawBubble (ref), drawItem (ref), Color3_fromRGB_ret19 (ref), Color3_fromRGB_ret20 (ref), Color3_fromRGB_ret17 (ref), FONT_BODY2 (ref), Color3_fromRGB_ret10 (ref), FONT_BODY (ref), priceChip (copy), AssetImages (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret12 (ref), ACCENT (ref), Color3_fromRGB_ret14 (ref), GuiService (ref), UserInputService (ref), TweenInfo_new_ret3 (ref), pick (copy), u141 (copy), TweenInfo_new_ret (ref)
        local code = u233.code;
        local Frame12 = Instance.new("Frame");
        Frame12.Name = code;
        Frame12.BackgroundTransparency = 1;
        Frame12.BorderSizePixel = 0;
        Frame12.Parent = Frame6;
        Frame12.LayoutOrder = p234;
        local v236 = WinterSeason.IsOn();
        local v237 = u233.stock ~= nil;
        local v238;

        if v237 then
            v238 = Color3_fromRGB_ret16;
        elseif v236 then
            v238 = Color3_fromRGB_ret4;
        else
            v238 = Color3_fromRGB_ret3;
        end;

        local u239 = box("ImageButton", Frame12, "Card", v238, 0);
        u239.AnchorPoint = Vector2.new(0.5, 0.5);
        u239.Position = UDim2.fromScale(0.5, 0.5);
        u239.Size = UDim2.fromScale(1, 1);
        u239.Selectable = true;
        local u240 = u239:FindFirstChildOfClass("UIScale");

        if not u240 then
            u240 = Instance.new("UIScale");
            u240.Parent = u239;
        end;

        GameConsole.Pressable(u239);

        if v236 then
            WinterSeason.SnowCap(u239, 1, WinterSeason.CAP_RISE, 1, 5);
        end;

        if u233.supporter then
            require(script.Parent.SupporterCard).Draw(u239, u233.supporter);
        else
            local title = u233.title;
            local TextLabel19 = Instance.new("TextLabel");
            TextLabel19.Name = "Title";
            TextLabel19.BackgroundTransparency = 1;
            TextLabel19.FontFace = FONT_SEMI or FONT;
            TextLabel19.TextColor3 = Color3_new_ret or Color3_new_ret;
            TextLabel19.Text = title;
            TextLabel19.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel19.TextStrokeTransparency = 1;
            TextLabel19.ZIndex = 3;
            TextLabel19.Parent = u239;
            InventoryChrome.Shadow(TextLabel19);
            TextLabel19.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel19.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel19.TextWrapped = true;
            TextLabel19.TextScaled = true;
            TextLabel19.Position = UDim2.new(0, u139 and 9 or 12, 0, u139 and 9 or 12);
            TextLabel19.Size = UDim2.new(1, u139 and -20 or -26, u139 and 0.2 or 0.22, 0);

            for _, v in ipairs({ TextLabel19, u239:FindFirstChild("TitleShadow") }) do
                local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
                UITextSizeConstraint.MaxTextSize = u142.text;
                UITextSizeConstraint.MinTextSize = 10;
                UITextSizeConstraint.Parent = v;
            end;

            local Frame13 = Instance.new("Frame");
            Frame13.Name = "ArtArea";
            Frame13.BackgroundTransparency = 1;
            Frame13.BorderSizePixel = 0;
            Frame13.Parent = u239;
            Frame13.Position = UDim2.fromScale(0, u139 and 0.27 or 0.3);
            Frame13.Size = UDim2.fromScale(1, u139 and 0.42 or 0.38);

            if u233.bubble then
                drawBubble(Frame13, u233.bubble, 0.95);
            else
                drawItem(Frame13, u233.itemId, 0.95, u233.image);
            end;

            if u233.rare then
                TextLabel19.TextColor3 = Color3_fromRGB_ret19;
                local TextLabel20 = Instance.new("TextLabel");
                TextLabel20.Name = "Rare";
                TextLabel20.BackgroundTransparency = 1;
                TextLabel20.FontFace = FONT;
                TextLabel20.TextColor3 = Color3_fromRGB_ret20 or Color3_new_ret;
                TextLabel20.Text = "RARE";
                TextLabel20.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel20.TextStrokeTransparency = 1;
                TextLabel20.ZIndex = 3;
                TextLabel20.Parent = u239;
                TextLabel20.BackgroundTransparency = 0;
                TextLabel20.BackgroundColor3 = Color3_fromRGB_ret19;
                TextLabel20.BorderSizePixel = 0;
                TextLabel20.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel20.TextSize = u142.small - 1;
                TextLabel20.Position = UDim2.new(0, u139 and 8 or 11, u139 and 0.25 or 0.28, 0);
                TextLabel20.Size = UDim2.fromOffset(u142.small * 3 + 6, u142.small + 6);
                TextLabel20.ZIndex = 4;
            end;

            local stock = u233.stock;

            if stock then
                local Frame14 = Instance.new("Frame");
                Frame14.Name = "Stock";
                Frame14.BorderSizePixel = 0;
                Frame14.BackgroundColor3 = Color3_fromRGB_ret17;
                Frame14.Position = UDim2.new(0, u139 and 12 or 14, u139 and 0.7 or 0.69, 0);
                Frame14.Size = UDim2.new(1, u139 and -28 or -32, 0, u142.small + 6);
                Frame14.ZIndex = 3;
                Frame14.Parent = u239;
                local v241 = stock.max <= 0 and 0 or math.clamp(stock.left / stock.max, 0, 1);
                local Frame15 = Instance.new("Frame");
                Frame15.Name = "Fill";
                Frame15.BorderSizePixel = 0;
                local v242;

                if v241 < 0.25 then
                    v242 = Color3.fromRGB(176, 84, 58);
                else
                    v242 = Color3.fromRGB(150, 116, 36);
                end;

                Frame15.BackgroundColor3 = v242;
                Frame15.Size = UDim2.fromScale(v241, 1);
                Frame15.ZIndex = 3;
                Frame15.Parent = Frame14;
                local v243 = stock.left <= 0 and "Sold out today" or string.format("%d/%d left", stock.left, stock.max);
                local TextLabel20 = Instance.new("TextLabel");
                TextLabel20.Name = "Text";
                TextLabel20.BackgroundTransparency = 1;
                TextLabel20.FontFace = FONT_BODY2 or FONT;
                TextLabel20.TextColor3 = Color3_new_ret or Color3_new_ret;
                TextLabel20.Text = v243;
                TextLabel20.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel20.TextStrokeTransparency = 1;
                TextLabel20.ZIndex = 3;
                TextLabel20.Parent = Frame14;
                TextLabel20.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel20.Size = UDim2.fromScale(1, 1);
                TextLabel20.TextSize = u142.small - 1;
                TextLabel20.ZIndex = 4;
            elseif u233.subtitle and (u233.subtitle ~= "" and not u139) then
                local subtitle = u233.subtitle;
                local TextLabel20 = Instance.new("TextLabel");
                TextLabel20.Name = "Subtitle";
                TextLabel20.BackgroundTransparency = 1;
                TextLabel20.FontFace = FONT_BODY or FONT;
                TextLabel20.TextColor3 = Color3_fromRGB_ret10 or Color3_new_ret;
                TextLabel20.Text = subtitle;
                TextLabel20.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel20.TextStrokeTransparency = 1;
                TextLabel20.ZIndex = 3;
                TextLabel20.Parent = u239;
                TextLabel20.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel20.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel20.TextSize = u142.small;
                TextLabel20.Position = UDim2.new(0, 10, 0.69, 0);
                TextLabel20.Size = UDim2.new(1, -22, 0.08, 0);
            end;

            local v244 = priceChip(u239, u233, u142.text);
            v244.AnchorPoint = Vector2.new(0.5, 1);
            v244.Position = UDim2.new(0.5, -2, 1, u139 and -10 or -12);
            v244.Size = UDim2.new(1, u139 and -24 or -30, u139 and 0.2 or 0.15, u139 and 2 or 6);
            local limit = u233.limit;

            if limit then
                local ImageLabel5 = Instance.new("ImageLabel");
                ImageLabel5.Name = "Limit";
                ImageLabel5.BackgroundTransparency = 1;
                ImageLabel5.Image = AssetImages.Get("gui_box_upwhite.png");
                ImageLabel5.ImageColor3 = Color3_fromRGB_ret7;
                ImageLabel5.ScaleType = Enum.ScaleType.Slice;
                ImageLabel5.SliceCenter = Rect.new(9, 9, 22, 22);
                ImageLabel5.ResampleMode = Enum.ResamplerMode.Pixelated;
                ImageLabel5.AnchorPoint = Vector2.new(1, 0);
                ImageLabel5.Position = UDim2.new(1, u139 and -7 or -10, u139 and 0.25 or 0.28, 0);
                ImageLabel5.Size = UDim2.fromOffset(0, u142.small + 10);
                ImageLabel5.AutomaticSize = Enum.AutomaticSize.X;
                ImageLabel5.ZIndex = 4;
                ImageLabel5.Parent = u239;
                local UIPadding4 = Instance.new("UIPadding");
                UIPadding4.PaddingLeft = UDim.new(0, 7);
                UIPadding4.PaddingRight = UDim.new(0, 7);
                UIPadding4.PaddingBottom = UDim.new(0, 3);
                UIPadding4.Parent = ImageLabel5;
                local v245 = limit.period == "week" and " this week" or " today";
                local v246;

                if limit.left <= 0 then
                    v246 = v237 and "Limit reached" or "Sold out";
                elseif v237 then
                    v246 = tostring(limit.left) .. " for you";
                else
                    v246 = tostring(limit.left) .. " left" .. ((u139 or u233.blocked) and "" or v245);
                end;

                local v247;

                if limit.left <= 0 then
                    v247 = Color3_fromRGB_ret12;
                elseif v237 then
                    v247 = Color3_fromRGB_ret19;
                else
                    v247 = ACCENT;
                end;

                local TextLabel20 = Instance.new("TextLabel");
                TextLabel20.Name = "Text";
                TextLabel20.BackgroundTransparency = 1;
                TextLabel20.FontFace = FONT_BODY2 or FONT;
                TextLabel20.TextColor3 = v247 or Color3_new_ret;
                TextLabel20.Text = v246;
                TextLabel20.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel20.TextStrokeTransparency = 1;
                TextLabel20.ZIndex = 3;
                TextLabel20.Parent = ImageLabel5;
                TextLabel20.AutomaticSize = Enum.AutomaticSize.X;
                TextLabel20.Size = UDim2.fromScale(0, 1);
                TextLabel20.TextSize = u142.small;
                TextLabel20.ZIndex = 5;
            end;

            if u233.blocked and (not limit or limit.left > 0) and (not stock or stock.left > 0) then
                local blocked = u233.blocked;
                local string_match_ret = string.match(blocked, "[Rr]each level (%d+)");
                local v248, v249;

                if string_match_ret then
                    v248 = "Lv " .. string_match_ret .. "+";
                    v249 = Color3_fromRGB_ret14;
                elseif string.find(string.lower(blocked), "closed", 1, true) then
                    v249 = Color3_fromRGB_ret12;
                    v248 = "Closed";
                else
                    v249 = Color3_fromRGB_ret14;
                    v248 = "Locked";
                end;

                local ImageLabel5 = Instance.new("ImageLabel");
                ImageLabel5.Name = "Blocked";
                ImageLabel5.BackgroundTransparency = 1;
                ImageLabel5.Image = AssetImages.Get("gui_box_upwhite.png");
                ImageLabel5.ImageColor3 = Color3_fromRGB_ret7;
                ImageLabel5.ScaleType = Enum.ScaleType.Slice;
                ImageLabel5.SliceCenter = Rect.new(9, 9, 22, 22);
                ImageLabel5.ResampleMode = Enum.ResamplerMode.Pixelated;
                ImageLabel5.AnchorPoint = Vector2.new(0, 0);
                ImageLabel5.Position = UDim2.new(0, u139 and 7 or 10, u139 and 0.25 or 0.28, not u233.rare and 0 or u142.small + 10);
                ImageLabel5.Size = UDim2.fromOffset(0, u142.small + 10);
                ImageLabel5.AutomaticSize = Enum.AutomaticSize.X;
                ImageLabel5.ZIndex = 4;
                ImageLabel5.Parent = u239;
                local UIPadding4 = Instance.new("UIPadding");
                UIPadding4.PaddingLeft = UDim.new(0, 7);
                UIPadding4.PaddingRight = UDim.new(0, 7);
                UIPadding4.PaddingBottom = UDim.new(0, 3);
                UIPadding4.Parent = ImageLabel5;
                local TextLabel20 = Instance.new("TextLabel");
                TextLabel20.Name = "Text";
                TextLabel20.BackgroundTransparency = 1;
                TextLabel20.FontFace = FONT or FONT;
                TextLabel20.TextColor3 = v249 or Color3_new_ret;
                TextLabel20.Text = v248;
                TextLabel20.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel20.TextStrokeTransparency = 1;
                TextLabel20.ZIndex = 3;
                TextLabel20.Parent = ImageLabel5;
                TextLabel20.AutomaticSize = Enum.AutomaticSize.X;
                TextLabel20.Size = UDim2.fromScale(0, 1);
                TextLabel20.TextSize = u142.small;
                TextLabel20.ZIndex = 5;
            end;
        end;

        u239.MouseEnter:Connect(function() -- Line: 1457
            -- upvalues: GuiService (ref), UserInputService (ref), GameConsole (ref), u239 (copy), TweenInfo_new_ret3 (ref)
            if not GuiService.ReducedMotionEnabled and UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
                GameConsole.ScaleTo(u239, 1.04, TweenInfo_new_ret3);
            end;
        end);
        u239.MouseLeave:Connect(function() -- Line: 1462
            -- upvalues: u240 (copy), GameConsole (ref), u239 (copy), TweenInfo_new_ret3 (ref)
            if u240.Scale ~= 1 then
                GameConsole.ScaleTo(u239, 1, TweenInfo_new_ret3);
            end;
        end);
        u239.Activated:Connect(function() -- Line: 1465
            -- upvalues: pick (ref), u233 (copy)
            pick(u233);
        end);
        u141[u233.code] = u239;

        if p235 and not GuiService.ReducedMotionEnabled then
            u240.Scale = 0.6;
            task.delay(p235, function() -- Line: 1471
                -- upvalues: u239 (copy), GameConsole (ref), TweenInfo_new_ret (ref), u240 (copy)
                if u239.Parent then
                    GameConsole.ScaleTo(u239, 1, TweenInfo_new_ret, u240.Scale);
                end;
            end);
        end;
    end;

    local u250 = {
        stacked = false,
        height = 220,
        part = 190,
        gap = 8
    };

    local function buildHero(u251: table, p252: boolean?) -- Line: 1480
        -- upvalues: u250 (copy), Frame5 (copy), box (ref), Color3_fromRGB_ret5 (ref), GameConsole (ref), u142 (copy), GuiService (ref), UserInputService (ref), TweenInfo_new_ret3 (ref), pick (copy), u141 (copy), TweenInfo_new_ret (ref)
        local SupporterCard = require(script.Parent.SupporterCard);
        local gap = u250.gap;
        Frame5.Visible = true;
        Frame5.Size = UDim2.new(1, 0, 0, u250.height);
        local code = u251.code;
        local Frame12 = Instance.new("Frame");
        Frame12.Name = code;
        Frame12.BackgroundTransparency = 1;
        Frame12.BorderSizePixel = 0;
        Frame12.Parent = Frame5;
        local Frame13 = Instance.new("Frame");
        Frame13.Name = "Board";
        Frame13.BackgroundTransparency = 1;
        Frame13.BorderSizePixel = 0;
        Frame13.Parent = Frame5;

        if u250.stacked then
            Frame12.Size = UDim2.new(1, 0, 0, u250.part);
            Frame13.Position = UDim2.fromOffset(0, u250.part + gap);
            Frame13.Size = UDim2.new(1, 0, 0, u250.height - u250.part - gap);
        else
            Frame12.Size = UDim2.new(0.56, -math.floor(gap / 2), 1, 0);
            Frame13.Position = UDim2.new(0.56, math.ceil(gap / 2), 0, 0);
            Frame13.Size = UDim2.new(0.44, -math.ceil(gap / 2), 1, 0);
        end;

        local u253 = box("ImageButton", Frame12, "Card", Color3_fromRGB_ret5, 0);
        u253.AnchorPoint = Vector2.new(0.5, 0.5);
        u253.Position = UDim2.fromScale(0.5, 0.5);
        u253.Size = UDim2.fromScale(1, 1);
        u253.Selectable = true;
        local u254 = u253:FindFirstChildOfClass("UIScale");

        if not u254 then
            u254 = Instance.new("UIScale");
            u254.Parent = u253;
        end;

        GameConsole.Pressable(u253);
        SupporterCard.DrawHero(u253, u251.supporter, u142.text, u142.small);
        u253.MouseEnter:Connect(function() -- Line: 1504
            -- upvalues: GuiService (ref), UserInputService (ref), GameConsole (ref), u253 (copy), TweenInfo_new_ret3 (ref)
            if not GuiService.ReducedMotionEnabled and UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
                GameConsole.ScaleTo(u253, 1.015, TweenInfo_new_ret3);
            end;
        end);
        u253.MouseLeave:Connect(function() -- Line: 1509
            -- upvalues: u254 (copy), GameConsole (ref), u253 (copy), TweenInfo_new_ret3 (ref)
            if u254.Scale ~= 1 then
                GameConsole.ScaleTo(u253, 1, TweenInfo_new_ret3);
            end;
        end);
        u253.Activated:Connect(function() -- Line: 1512
            -- upvalues: pick (ref), u251 (copy)
            pick(u251);
        end);
        u141[u251.code] = u253;
        local v255 = box("ImageLabel", Frame13, "Card", Color3_fromRGB_ret5, 0);
        v255.AnchorPoint = Vector2.new(0.5, 0.5);
        v255.Position = UDim2.fromScale(0.5, 0.5);
        v255.Size = UDim2.fromScale(1, 1);
        SupporterCard.DrawBoard(v255, u251.board, u142.text, u142.small);

        if p252 and not GuiService.ReducedMotionEnabled then
            for i, v in ipairs({ u253, v255 }) do
                local u256 = v:FindFirstChildOfClass("UIScale");

                if not u256 then
                    u256 = Instance.new("UIScale");
                    u256.Parent = v;
                end;

                u256.Scale = 0.85;
                task.delay((i - 1) * 0.05, function() -- Line: 1524
                    -- upvalues: v (copy), GameConsole (ref), TweenInfo_new_ret (ref), u256 (copy)
                    if v.Parent then
                        GameConsole.ScaleTo(v, 1, TweenInfo_new_ret, u256.Scale);
                    end;
                end);
            end;
        end;
    end;

    local u257 = {
        left = 0,
        top = 0,
        width = 0,
        height = 0,
        note = 40,
        gap = 8
    };

    local function fitBody(p258: boolean) -- Line: 1533
        -- upvalues: u79 (copy), u257 (copy), ScrollingFrame3 (copy), Frame7 (copy)
        u79.Visible = p258;
        local v259 = u257.height - (not p258 and 0 or u257.note + u257.gap);
        ScrollingFrame3.Position = UDim2.fromOffset(u257.left, u257.top);
        ScrollingFrame3.Size = UDim2.fromOffset(u257.width, v259);
        Frame7.Position = ScrollingFrame3.Position;
        Frame7.Size = ScrollingFrame3.Size;
        u79.Position = UDim2.fromOffset(u257.left, u257.top + v259 + u257.gap);
        u79.Size = UDim2.fromOffset(u257.width, u257.note);
    end;

    local function setNotice(p260: string?, p261: string?, p262: function?) -- Line: 1544
        -- upvalues: Frame7 (copy), TextLabel5 (copy), u80 (copy), u81 (copy), u82 (ref)
        Frame7.Visible = p260 ~= nil;
        TextLabel5.Text = p260 or "";
        u80.Visible = p261 ~= nil;
        u81.Text = p261 or "";
        u82 = p262;
    end;

    local function words(p263: string) -- Line: 1553
        return " " .. p263:lower():gsub("[^%w]+", " ");
    end;

    local function searchResults() -- Line: 1556
        -- upvalues: u136 (ref), u150 (ref), u124 (copy), u129 (copy)
        local v264 = (" " .. u136:lower():gsub("[^%w]+", " ")):gsub("%s+$", "");
        local v265 = {};
        local v266 = {};

        for _, v in ipairs(u150 == "tokens" and { {
                code = "growtoken_store",
                name = "Growtokens"
            } } or u124) do
            for _, v2 in ipairs(u129[v.code] or {}) do
                if not (v265[v2.code] or (v2.isTab or (v2.supporter or not (" " .. (v2.title .. " " .. (v2.subtitle or "")):lower():gsub("[^%w]+", " ")):find(v264, 1, true)))) then
                    v265[v2.code] = true;
                    table.insert(v266, v2);
                end;
            end;
        end;

        return v266;
    end;

    u170 = function(p267: boolean?) -- Line: 1575
        -- upvalues: u141 (copy), Frame5 (copy), u150 (ref), u129 (copy), u153 (ref), u136 (ref), searchResults (copy), u134 (ref), u132 (ref), u130 (copy), PlayerPolicy (ref), u69 (copy), u70 (copy), u170 (ref), Frame7 (copy), TextLabel5 (copy), u80 (copy), u81 (copy), u82 (ref), TextBox (copy), buildHero (copy), buildCard (copy), fitBody (copy), u135 (ref), u112 (ref), u113 (ref), u140 (ref), DialogMotion (ref), u83 (copy), paintCards (copy), u171 (ref)
        for _, v in pairs(u141) do
            (v.Parent or v):Destroy();
        end;

        table.clear(u141);
        Frame5:ClearAllChildren();
        Frame5.Visible = false;
        local v268 = false;
        local v269 = nil;
        local v270 = u150 == "market";

        if v270 then
            v269 = u129[u153];
        elseif u136 == "" then
            local v271;

            if u150 == "market" then
                v271 = u153;
            else
                v271 = u150 == "tokens" and "growtoken_store" or u134;
            end;

            if v271 then
                v269 = u129[v271];
            end;
        else
            v269 = searchResults();
        end;

        local v272;

        if u150 == "tokens" then
            v272 = u129.growtoken_store == nil;
        elseif v270 then
            v272 = v269 == nil;
        else
            v272 = not u132;

            if not v272 then
                if u136 == "" then
                    v272 = v269 == nil;
                else
                    v272 = false;
                end;
            end;
        end;

        if v272 then
            local u273;

            if u150 == "market" then
                u273 = u153;
            else
                u273 = u150 == "tokens" and "growtoken_store" or u134;
            end;

            local v274;

            if u273 then
                v274 = u130[u273];
            else
                v274 = nil;
            end;

            if u273 and (v274 and os.clock() - v274 >= 6) then
                local v275 = v270 and "The Night Market didn\'t load." or "This tab didn\'t load.";

                local function v277() -- Line: 1597
                    -- upvalues: u273 (copy), PlayerPolicy (ref), u69 (ref), u130 (ref), u70 (ref), u170 (ref)
                    local v276 = u273;

                    if v276 ~= "lunarium_menu" or not PlayerPolicy.IsPaidRandomRestricted(u69) then
                        u130[v276] = os.clock();
                        u70.navigate(v276);
                    end;

                    u170();
                end;

                Frame7.Visible = v275 ~= nil;
                TextLabel5.Text = v275 or "";
                u80.Visible = true;
                u81.Text = "Try again";
                u82 = v277;
            else
                local v278 = v270 and "Lighting the lanterns..." or "Loading the store...";
                Frame7.Visible = v278 ~= nil;
                TextLabel5.Text = v278 or "";
                u80.Visible = false;
                u81.Text = "";
                u82 = nil;
            end;
        elseif v269 and #v269 == 0 then
            if v270 then
                Frame7.Visible = true;
                TextLabel5.Text = "The Night Market has nothing for sale today. Come back after 00:00 UTC.";
                u80.Visible = false;
                u81.Text = "";
                u82 = nil;
            elseif u136 == "" then
                Frame7.Visible = true;
                TextLabel5.Text = "Nothing in this tab yet.";
                u80.Visible = false;
                u81.Text = "";
                u82 = nil;
            else
                local string_format_ret = string.format("Nothing matches \"%s\".", u136);

                local function v279() -- Line: 1608
                    -- upvalues: TextBox (ref)
                    TextBox.Text = "";
                end;

                Frame7.Visible = string_format_ret ~= nil;
                TextLabel5.Text = string_format_ret or "";
                u80.Visible = true;
                u81.Text = "Clear search";
                u82 = v279;
            end;
        else
            Frame7.Visible = false;
            TextLabel5.Text = "";
            u80.Visible = false;
            u81.Text = "";
            u82 = nil;
            local v280 = 0;

            for i, v in ipairs(v269 or {}) do
                v268 = v.robux and true or v268;

                if v.supporter then
                    buildHero(v, p267);
                elseif not v.isTab then
                    v280 = v280 + 1;
                    local v281;

                    if p267 and v280 <= 16 then
                        v281 = (v280 - 1) * 0.03;
                    else
                        v281 = nil;
                    end;

                    buildCard(v, i, v281);
                end;
            end;
        end;

        fitBody(v268);

        if u135 and not u141[u135.code] then
            u135 = nil;
            u112 = u112 + 1;
            u113 = false;
            u140 = false;
            DialogMotion.Stop(u83);
        elseif u135 then
            for _, v in ipairs(v269 or {}) do
                if v.code == u135.code then
                    u135 = v;
                end;
            end;
        end;

        paintCards();
        u171();
    end;

    u200 = function() -- Line: 1647
        -- upvalues: u150 (ref), u136 (ref), u127 (copy), ScrollingFrame2 (copy), TextLabel6 (copy), u124 (copy), u134 (ref), TextLabel2 (copy), u151 (ref), TextLabel3 (copy), untilReset (ref)
        local v282 = u150 == "market";
        local v283 = u136 ~= "";
        local v284 = not v283 and next(u127) ~= nil;
        ScrollingFrame2.Visible = v284;
        TextLabel6.Visible = not v284;
        local v285 = "";

        if v283 then
            TextLabel6.Text = string.format("Results for \"%s\"", u136);
        elseif u150 == "tokens" then
            TextLabel6.Text = "Growtoken Store";

            if TextLabel6.Size.X.Offset < 340 then
                v285 = "1 Mega = 100 Growtokens";
            else
                v285 = "Earn Growtokens from Crazy Jim and Sales-Man.";
            end;
        else
            for _, v in ipairs(u124) do
                if v.code == u134 then
                    TextLabel6.Text = v.name;
                    v285 = v.blurb or (v.subtitle or "");
                end;
            end;
        end;

        TextLabel2.Text = v285;
        TextLabel2.Visible = not v284 and v285 ~= "";
        local v286 = u151;

        if v282 then
            if v284 then
                v284 = v286 ~= nil;
            end;
        else
            v284 = v282;
        end;

        TextLabel3.Visible = v284;

        if v286 then
            TextLabel3.Text = v286.closed and "Closed by staff for now" or "New goods in " .. untilReset(v286.resets);
        end;
    end;

    local function backpackWarning(p287: table, p288: number) -- Line: 1679
        -- upvalues: GrowtokenPayment (ref), u69 (copy), InventoryConfig (ref), TradeOnly (ref)
        if p287.noSlot or (p287.robux or (p287.bubble or (p287.supporter or p287.isTab))) then
            return nil, nil;
        end;

        if p287.tokens then
            local v289 = GrowtokenPayment.After(u69, p287.tokens);

            if v289 then
                for _, v in ipairs(p287.possibleIds or { p287.itemId }) do
                    v289[v] = InventoryConfig.Count(u69, v) + 1;

                    if not InventoryConfig.FitsAfter(u69, v289) then
                        return "Make room for the item and any Growtoken change.", "Make room for the item and any Growtoken change.";
                    end;

                    v289[v] = nil;
                end;
            end;

            return nil, nil;
        end;

        if not (p287.price or p287.locks) then
            return nil, nil;
        end;

        local v290 = InventoryConfig.Used(u69);
        local v291 = InventoryConfig.Slots(u69);
        local math_max_ret = math.max(0, v291 - v290);
        local math_max_ret2 = math.max(1, p288);
        local rewards = p287.rewards;
        local v292 = not rewards and (p287.locks and p287.itemId) and {
            {
                id = p287.itemId,
                count = p287.bundle or 1
            }
        } or rewards;
        local v293 = nil;
        local v294 = 0;

        if v292 and #v292 > 0 then
            local v295 = {};

            for _, v in ipairs(v292) do
                v295[v.id] = (v295[v.id] or 0) + v.count * math_max_ret2;
            end;

            local v296 = false;

            for i, v in pairs(v295) do
                local v297 = InventoryConfig.Count(u69, i);
                v296 = v297 + v > InventoryConfig.StackLimit(i) and true or v296;

                if v297 <= 0 and not TradeOnly.Stays(i) then
                    v294 = v294 + 1;
                end;
            end;

            if math_max_ret < v294 then
                if math_max_ret <= 0 then
                    v293 = "full";
                else
                    v293 = "slots";
                end;
            elseif v296 then
                v293 = "stack";
            end;
        elseif v291 <= v290 then
            v293 = "full";
        end;

        if not v293 then
            return nil, nil;
        end;

        local v298 = p287.locks ~= nil;

        if v293 == "full" then
            if v298 then
                return string.format("Backpack full (%d/%d)! Clear a slot before buying.", v290, v291), string.format("Warning: Backpack full (%d/%d)! Clear a slot before buying, unless paying locks frees one.", v290, v291);
            end;

            return string.format("Backpack full (%d/%d)! Extra items drop at your feet (5m safe).", v290, v291), string.format("Warning: Backpack full (%d/%d)! Items that won\'t fit will drop at your feet (reserved for you for 5 min).", v290, v291);
        end;

        if v293 ~= "slots" then
            if v298 then
                return "Stack limit reached! You can\'t hold any more of this item.", "Warning: Your stack is at the limit! You can\'t hold any more of this item.";
            end;

            return "Stack limit reached! Extra items drop at your feet (5m safe).", "Warning: Your stack is near the limit! Extra items will drop at your feet (reserved for you for 5 min).";
        end;

        local v299 = math_max_ret == 1 and "" or "s";

        if v298 then
            return string.format("Only %d free slot%s (%d/%d)! Needs %d slots.", math_max_ret, v299, v290, v291, v294), string.format("Warning: Only %d free backpack slot%s (%d/%d), and this needs %d slots. Clear room before buying.", math_max_ret, v299, v290, v291, v294);
        end;

        return string.format("Only %d free slot%s (%d/%d)! Extras drop at your feet (5m safe).", math_max_ret, v299, v290, v291), string.format("Warning: Only %d free slot%s (%d/%d), and this gives %d new items. Extras will drop at your feet (reserved for you for 5 min).", math_max_ret, v299, v290, v291, v294);
    end;

    u171 = function() -- Line: 1761
        -- upvalues: u135 (ref), u139 (ref), u113 (ref), u83 (copy), u140 (ref), TextButton (copy), u200 (ref), u84 (copy), u86 (copy), TextLabel7 (copy), TextLabel8 (copy), ScrollingFrame4 (copy), u87 (copy), TextLabel11 (copy), TextLabel10 (copy), u89 (copy), Frame9 (copy), u70 (copy), PlayerPolicy (ref), u69 (copy), u94 (ref), u91 (copy), u93 (copy), u92 (copy), u95 (copy), Frame8 (copy), drawBubble (ref), drawItem (ref), Color3_new_ret (ref), Color3_fromRGB_ret10 (ref), u142 (copy), TextLabel9 (copy), u137 (ref), u146 (ref), u145 (ref), TextBox3 (copy), u148 (copy), u88 (copy), u151 (ref), untilReset (ref), lockPrice (copy), grouped (ref), utf8_char_ret (ref), TextBox2 (copy), GrowtokenPayment (ref), freeLocks (copy), WorldLockPricing (ref), gemsTab (copy), backpackWarning (copy), Color3_fromRGB_ret14 (ref), limitNote (ref), tint (copy), InventoryChrome (ref)
        local v300 = u135;

        if not (u139 and u113) then
            u83.Visible = not u139 or u140 and v300 ~= nil;
            TextButton.Visible = u139 and u83.Visible;
        end;

        u200();
        u84.Visible = u139;
        local v301 = v300 ~= nil;

        for _, v in ipairs({
            u86,
            TextLabel7,
            TextLabel8,
            ScrollingFrame4,
            u87
        }) do
            v.Visible = v301;
        end;

        if v300 and v300.supporter then
            u87.Visible = false;
        end;

        TextLabel11.Visible = not v301;
        TextLabel10.Visible = false;
        u89.Visible = false;
        Frame9.Visible = false;
        local v302;

        if v300 == nil or v300.robux == nil then
            v302 = false;
        else
            v302 = not v300.supporter;

            if v302 then
                if v300.limit == nil then
                    v302 = not (v300.bubble or v300.blocked);

                    if v302 then
                        if u70.gift == nil then
                            v302 = false;
                        else
                            v302 = not PlayerPolicy.IsPaidTradeRestricted(u69);
                        end;
                    end;
                else
                    v302 = false;
                end;
            end;
        end;

        if not (v302 and (not v300 or u94 == v300.code)) then
            u94 = nil;
        end;

        local v303 = u94 ~= nil;
        u91.Visible = v302;
        u93.Visible = v303;
        u92.Text = v303 and "Cancel" or "Gift";
        local v304 = u95;
        local v305;

        if v302 then
            v305 = v304.width - v304.giftWidth - v304.gap;
        else
            v305 = v304.width;
        end;

        u87.Size = UDim2.new(0, v305, u87.Size.Y.Scale, u87.Size.Y.Offset);
        u91.Position = UDim2.new(0, v304.left + v305 + v304.gap, u87.Position.Y.Scale, u87.Position.Y.Offset);
        u91.Size = UDim2.new(0, v304.giftWidth, u87.Size.Y.Scale, u87.Size.Y.Offset);
        local Art = Frame8:FindFirstChild("Art");

        if Art then
            Art:Destroy();
        end;

        if not v300 then
            return;
        end;

        local v306 = Frame8;
        local v307 = v300.bubble and 0.9 or 0.66;

        if v300.bubble then
            drawBubble(v306, v300.bubble, v307);
        else
            drawItem(v306, v300.itemId, v307, v300.image);
        end;

        TextLabel7.Text = v300.title;
        local v308;

        if v303 then
            v308 = v300.giftPayout;
        else
            v308 = nil;
        end;

        local v309;

        if v300.giftPayout then
            v309 = Color3_new_ret;
        else
            v309 = Color3_fromRGB_ret10;
        end;

        TextLabel8.TextColor3 = v309;
        local v310;

        if v308 then
            v310 = u142.text;
        else
            v310 = u142.small;
        end;

        TextLabel8.TextSize = v310;

        if v308 then
            TextLabel8.Text = "Your friend gets " .. v308;
            TextLabel9.Text = "The 2x bonus only applies when you buy for yourself. Gifts don\'t use either player\'s first-buy bonus.";
        else
            TextLabel8.Text = v300.subtitle or "";
            TextLabel9.Text = v300.description or "";
        end;

        local Attribute = u69:GetAttribute("Gems");
        local v311 = (typeof(Attribute) ~= "number" or (Attribute < 0 or Attribute >= (1 / 0))) and 0 or math.floor(Attribute);
        local v312 = not u137;
        local limit = v300.limit;

        if u146 ~= v300.code then
            u146 = v300.code;
            u145 = 1;
        end;

        u145 = math.clamp(u145, 1, v300.bulk or 1);
        local v313;

        if (v300.bulk or 1) > 1 and v300.price ~= nil then
            v313 = not v303;

            if v313 then
                local v314;

                if limit then
                    v314 = limit.left <= 0;
                else
                    v314 = limit;
                end;

                v313 = not v314 and not v300.blocked;
            end;
        else
            v313 = false;
        end;

        Frame9.Visible = v313;

        if not TextBox3:IsFocused() then
            TextBox3.Text = tostring(u145);
        end;

        local v315 = u148;
        ScrollingFrame4.Size = UDim2.fromOffset(ScrollingFrame4.Size.X.Offset, (math.max(40, v315.aboutHeight - (not v313 and 0 or v315.countHeight + v315.gap))));

        if u137 then
            u88.Text = "Buying...";
        elseif limit and limit.left <= 0 then
            u88.Text = "Sold out";
            v312 = false;
        elseif v300.stock and v300.stock.left <= 0 then
            u88.Text = "Sold out";
            TextLabel10.Visible = true;
            TextLabel10.Text = not u151 and "Every bundle is gone until the restock at 00:00 UTC." or "Every bundle is gone. New goods in " .. untilReset(u151.resets) .. " (00:00 UTC).";
            v312 = false;
        elseif v300.blocked then
            v312 = false;
            local v316;

            if v300.locks then
                v316 = "Buy for " .. lockPrice(v300.locks, true);
            else
                v316 = not v300.price and "Not available" or "Buy for " .. grouped(v300.price) .. " gems";
            end;

            u88.Text = v316;
            TextLabel10.Visible = true;
            TextLabel10.Text = v300.blocked;
        elseif v300.owned then
            u88.Text = "Owned";
            TextLabel10.Visible = true;
            TextLabel10.Text = "It\'s yours! Pick it in your profile under Chat Bubble.";
            v312 = false;
        elseif v300.robux and v303 then
            u88.Text = "Gift for " .. utf8_char_ret .. " " .. grouped(v300.robux);
            v312 = TextBox2.Text:match("%S") ~= nil;
        elseif v300.robux then
            u88.Text = "Buy for " .. utf8_char_ret .. " " .. grouped(v300.robux);
        elseif v300.tokens then
            u88.Text = "Buy for " .. grouped(v300.tokens) .. " Growtokens";
            local v317 = v300.tokens - GrowtokenPayment.Balance(u69);

            if v317 > 0 then
                TextLabel10.Visible = true;
                TextLabel10.Text = "You need " .. grouped(v317) .. " more Growtoken" .. (v317 == 1 and "." or "s.");
                v312 = false;
            end;
        elseif v300.locks then
            u88.Text = "Buy for " .. lockPrice(v300.locks, true);
            local v318 = freeLocks(242) + freeLocks(1796) * 100 + freeLocks(7188) * 10000;

            if v318 < v300.locks then
                TextLabel10.Visible = true;
                TextLabel10.Text = "You need " .. grouped(v300.locks - v318) .. " more World Locks\' worth.";
                v312 = false;
            end;
        elseif v300.price then
            local v319 = u145;
            local v320;

            if v300.wlBoughtToday == nil then
                v320 = (v300.price or 0) * v319;
            else
                v320 = WorldLockPricing.TotalCost(v300.wlBoughtToday, v319);
            end;

            local v321;

            if u145 > 1 then
                v321 = "Buy " .. u145 .. " for " .. grouped(v320) .. " gems";
            else
                v321 = "Buy for " .. grouped(v320) .. " gems";
            end;

            u88.Text = v321;

            if v311 < v320 then
                TextLabel10.Visible = true;
                TextLabel10.Text = "You need " .. grouped(v320 - v311) .. " more gems.";
                u89.Visible = gemsTab() ~= nil;
                v312 = false;
            end;
        else
            u88.Text = "Not available";
            v312 = false;
        end;

        if v303 then
            TextLabel10.Visible = false;
            u89.Visible = false;
        end;

        TextLabel10.TextColor3 = Color3_fromRGB_ret10;

        if v312 and not (v303 or TextLabel10.Visible) then
            local v322 = backpackWarning(v300, not v313 and 1 or u145);

            if v322 then
                TextLabel10.Visible = true;
                TextLabel10.Text = v322;
                TextLabel10.TextColor3 = Color3_fromRGB_ret14;

                if v300.tokens then
                    v312 = false;
                end;
            end;
        end;

        if limit and not TextLabel10.Visible then
            TextLabel10.Visible = true;
            TextLabel10.Text = limitNote(limit);
        end;

        if v300.wlBoughtToday ~= nil and not TextLabel10.Visible then
            TextLabel10.Visible = true;
            TextLabel10.Text = WorldLockPricing.Describe(v300.wlBoughtToday);
        end;

        if v315.noteFull > 0 then
            local v323;

            if u89.Visible then
                v323 = v315.noteNarrow;
            else
                v323 = v315.noteFull;
            end;

            TextLabel10.Size = UDim2.fromOffset(v323, v315.noteHeight);
        end;

        u87.Active = v312;
        local v324;

        if v312 then
            v324 = InventoryChrome.ButtonColors.Primary;
        else
            v324 = InventoryChrome.ButtonColors.Disabled;
        end;

        tint(u87, v324, true);
        local CaptionShadow2 = u87:FindFirstChild("CaptionShadow");

        if CaptionShadow2 then
            CaptionShadow2.Visible = not v312;
        end;
    end;

    local function showReceived() -- Line: 1907
        -- upvalues: GuiService (ref), u144 (ref), u83 (copy), u142 (copy), Vector2_new_ret2 (ref), ImageLabel3 (copy), TweenService (ref), TweenInfo_new_ret5 (ref), TweenInfo_new_ret6 (ref)
        if GuiService.ReducedMotionEnabled then
            return;
        end;

        u144 = u144 + 1;
        local u325 = u144;
        local math_min_ret = math.min(u83.AbsoluteSize.X - 24, u142.unit * 6.2);
        local math_round_ret = math.round(math_min_ret * Vector2_new_ret2.Y / Vector2_new_ret2.X);
        ImageLabel3.Size = UDim2.fromOffset(math_min_ret, math_round_ret);
        ImageLabel3.Position = UDim2.fromOffset(-math_min_ret, 12);
        ImageLabel3.Visible = true;
        TweenService:Create(ImageLabel3, TweenInfo_new_ret5, {
            Position = UDim2.fromOffset(7, 12)
        }):Play();
        task.delay(1.8, function() -- Line: 1917
            -- upvalues: u144 (ref), u325 (copy), TweenService (ref), ImageLabel3 (ref), TweenInfo_new_ret6 (ref), math_min_ret (copy)
            if u144 ~= u325 then
                return;
            end;

            local v326 = TweenService:Create(ImageLabel3, TweenInfo_new_ret6, {
                Position = UDim2.fromOffset(-math_min_ret, 12)
            });
            v326.Completed:Once(function() -- Line: 1920
                -- upvalues: u144 (ref), u325 (ref), ImageLabel3 (ref)
                if u144 == u325 then
                    ImageLabel3.Visible = false;
                end;
            end);
            v326:Play();
        end);
    end;

    local function jumpToGems() -- Line: 1927
        -- upvalues: gemsTab (copy), selectTab (copy)
        local v327 = gemsTab();

        if v327 then
            selectTab(v327);
        end;
    end;

    u75.Activated:Connect(jumpToGems);
    u89.Activated:Connect(jumpToGems);

    local function closeSheet() -- Line: 1934
        -- upvalues: u140 (ref), u113 (ref), u139 (ref), u83 (copy), u112 (ref), DialogMotion (ref), u171 (ref), TextButton (copy)
        if not u140 or u113 then
            return;
        end;

        u140 = false;

        if not (u139 and u83.Visible) then
            u112 = u112 + 1;
            DialogMotion.Stop(u83);
            u171();

            return;
        end;

        u112 = u112 + 1;
        local u328 = u112;
        u113 = true;
        DialogMotion.Close(u83, {
            shade = TextButton
        }, function() -- Line: 1946
            -- upvalues: u112 (ref), u328 (copy), u113 (ref), u140 (ref), u171 (ref)
            if u112 ~= u328 then
                return;
            end;

            u113 = false;

            if not u140 then
                u171();
            end;
        end);
    end;

    u84.Activated:Connect(closeSheet);
    TextButton.Activated:Connect(closeSheet);

    local function send(p329: table, p330: number) -- Line: 1957
        -- upvalues: u94 (ref), PlayerPolicy (ref), u69 (copy), u171 (ref), u137 (ref), u138 (ref), u109 (ref), u70 (copy), TextBox2 (copy)
        if u94 == p329.code and PlayerPolicy.IsPaidTradeRestricted(u69) then
            u94 = nil;
            u171();

            return;
        end;

        u137 = true;
        u138 = u138 + 1;
        local u331 = u138;
        task.delay(p329.robux and 3 or 6, function() -- Line: 1967
            -- upvalues: u138 (ref), u331 (copy), u137 (ref), u109 (ref), u171 (ref)
            if u138 == u331 and u137 then
                u137 = false;

                if u109 then
                    u171();
                end;
            end;
        end);
        u171();
        local gift = u70.gift;

        if u94 == p329.code and gift then
            gift(p329, (TextBox2.Text:gsub("^%s+", ""):gsub("%s+$", "")));

            return;
        end;

        if p330 <= 1 then
            p330 = nil;
        end;

        u70.buy(p329, p330);
    end;

    local function layoutConfirm(p332: boolean, p333: boolean, p334: boolean?) -- Line: 1982
        -- upvalues: u149 (copy), u142 (copy), TextLabel13 (copy), TextLabel14 (copy), TextLabel17 (copy), u104 (copy), TextLabel18 (copy), u105 (copy), u107 (copy), DialogMotion (ref), u101 (copy), u122 (ref), u123 (ref)
        local v335 = u149;

        if v335.width <= 0 then
            return;
        end;

        if p334 then
            local v336 = math.round(u142.text * 1.1) + 2;
            local v337 = v335.whatTop + v336 + 2;
            local math_max_ret = math.max(u142.small + 4, v335.artSize + v335.gap - v336 - 4);
            TextLabel13.Position = UDim2.fromOffset(v335.whatLeft, v335.whatTop + 2);
            TextLabel13.Size = UDim2.fromOffset(v335.whatWidth, v336);
            TextLabel14.Position = UDim2.fromOffset(v335.whatLeft, v337);
            TextLabel14.Size = UDim2.fromOffset(v335.whatWidth, math_max_ret);
        else
            TextLabel13.Position = UDim2.fromOffset(v335.whatLeft, v335.whatTop + 2);
            TextLabel13.Size = UDim2.fromOffset(v335.whatWidth, (math.round(v335.artSize * 0.62)));
            TextLabel14.Position = UDim2.fromOffset(v335.whatLeft, v335.whatTop + math.round(v335.artSize * 0.66));
            TextLabel14.Size = UDim2.fromOffset(v335.whatWidth, u142.small + 4);
        end;

        local v338;

        if p332 and not p333 then
            v338 = v335.afterShort;
        else
            v338 = v335.afterFull;
        end;

        TextLabel17.Position = UDim2.fromOffset(v335.inset, v335.afterTop);
        TextLabel17.Size = UDim2.fromOffset(v335.inner, v338);
        local v339 = v335.afterTop + v338 + v335.gap;
        u104.Visible = p332;

        if p332 then
            u104.Position = UDim2.fromOffset(v335.inset - 3, v339);
            u104.Size = UDim2.fromOffset(v335.inner + 3, v335.warnHeight);
            TextLabel18.TextSize = u142.small;
            v339 = v339 + (v335.warnHeight + v335.gap);
        end;

        local math_round_ret = math.round((v335.inner + 3 - v335.gap) * 0.4);
        u105.Position = UDim2.fromOffset(v335.inset - 3, v339);
        u105.Size = UDim2.fromOffset(math_round_ret, v335.button);
        u107.Position = UDim2.fromOffset(v335.inset - 3 + math_round_ret + v335.gap, v339);
        u107.Size = UDim2.fromOffset(v335.inner + 3 - math_round_ret - v335.gap, v335.button);
        local v340 = v339 + v335.button + v335.inset + 1;

        if DialogMotion.IsAnimating(u101) then
            if v335.width ~= u122 or v340 ~= u123 then
                DialogMotion.Stop(u101);
                u101.Size = UDim2.fromOffset(v335.width, v340);
                u122 = v335.width;
                u123 = v340;
            end;
        else
            u101.Size = UDim2.fromOffset(v335.width, v340);
            u122 = v335.width;
            u123 = v340;
        end;
    end;

    local function fillConfirm() -- Line: 2028
        -- upvalues: u147 (ref), Frame10 (copy), drawItem (ref), TextLabel13 (copy), grouped (ref), TextLabel14 (copy), ImageLabel4 (copy), TextLabel16 (copy), GrowtokenPayment (ref), u69 (copy), TextLabel17 (copy), lockPrice (copy), freeLocks (copy), breakNote (copy), WorldLockPricing (ref), backpackWarning (copy), TextLabel18 (copy), layoutConfirm (copy), u107 (copy), u108 (copy), tint (copy), InventoryChrome (ref)
        local v341 = u147;

        if not v341 then
            return;
        end;

        local entry = v341.entry;
        local count = v341.count;
        local Art = Frame10:FindFirstChild("Art");

        if Art then
            Art:Destroy();
        end;

        drawItem(Frame10, entry.itemId, 0.66, entry.image);
        local v342;

        if entry.bundle then
            v342 = grouped(entry.bundle) .. " " .. entry.title;
        elseif count > 1 then
            v342 = grouped(count) .. " x " .. entry.title;
        else
            v342 = entry.title;
        end;

        TextLabel13.Text = v342;

        if entry.tokens then
            TextLabel14.Text = "";
            ImageLabel4.Visible = false;
            TextLabel16.Text = grouped(entry.tokens) .. " Growtokens";
            local v343 = GrowtokenPayment.Balance(u69) - entry.tokens;
            TextLabel17.Text = v343 < 0 and "You no longer have enough Growtokens." or "You\'ll have " .. grouped(v343) .. " Growtoken" .. (v343 == 1 and "" or "s") .. " left.";
        elseif entry.locks then
            TextLabel14.Text = "";
            ImageLabel4.Visible = false;
            TextLabel16.Text = lockPrice(entry.locks, true);
            local v344 = freeLocks(242) + freeLocks(1796) * 100 + freeLocks(7188) * 10000 - entry.locks;
            TextLabel17.Text = "You\'ll have " .. grouped((math.max(0, v344))) .. " World Locks\' worth left." .. breakNote(entry.locks);
        else
            local v345;

            if entry.wlBoughtToday == nil then
                v345 = (entry.price or 0) * count;
            else
                v345 = WorldLockPricing.TotalCost(entry.wlBoughtToday, count);
            end;

            if entry.wlBoughtToday == nil then
                TextLabel14.Text = count <= 1 and "" or grouped(entry.price or 0) .. " gems each";
            else
                local v346;

                if count > 1 then
                    v346 = "Progressive daily rate (" .. WorldLockPricing.Describe(entry.wlBoughtToday) .. ")";
                else
                    v346 = WorldLockPricing.Describe(entry.wlBoughtToday);
                end;

                TextLabel14.Text = v346;
            end;

            ImageLabel4.Visible = true;
            TextLabel16.Text = grouped(v345);
            local Attribute = u69:GetAttribute("Gems");
            local v347 = (typeof(Attribute) ~= "number" or (Attribute < 0 or Attribute >= (1 / 0))) and 0 or math.floor(Attribute);
            TextLabel17.Text = "You\'ll have " .. grouped((math.max(0, v347 - v345))) .. " gems left.";
        end;

        local _, v348 = backpackWarning(entry, count);
        local v349 = v348 ~= nil;
        TextLabel18.Text = v348 or "";
        layoutConfirm(v349, entry.locks ~= nil and true or entry.tokens ~= nil, entry.wlBoughtToday ~= nil);
        local v350 = not entry.tokens or not v349 and GrowtokenPayment.Balance(u69) >= entry.tokens;
        u107.Active = v350;

        if not u107.Active then
            u108.Text = "Unavailable";
            tint(u107, InventoryChrome.ButtonColors.Disabled, true);

            return;
        end;

        if v349 and not entry.locks then
            u108.Text = count <= 1 and "Buy anyway" or "Buy " .. grouped(count) .. " anyway";
            tint(u107, InventoryChrome.ButtonColors.Danger, true);

            return;
        end;

        u108.Text = count <= 1 and "Buy" or "Buy " .. grouped(count);
        tint(u107, InventoryChrome.ButtonColors.Primary, true);
    end;

    local function closeConfirmNow() -- Line: 2081
        -- upvalues: u111 (ref), u147 (ref), DialogMotion (ref), u101 (copy), TextButton2 (copy), GuiService (ref), u87 (copy)
        u111 = u111 + 1;
        u147 = nil;
        DialogMotion.Stop(u101);
        u101.Visible = false;
        TextButton2.Visible = false;

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(TextButton2) then
            local v351;

            if u87.Visible then
                v351 = u87;
            else
                v351 = nil;
            end;

            GuiService.SelectedObject = v351;
        end;
    end;

    local function closeConfirm() -- Line: 2092
        -- upvalues: u147 (ref), u111 (ref), GuiService (ref), TextButton2 (copy), u87 (copy), DialogMotion (ref), u101 (copy)
        if not u147 then
            return;
        end;

        u111 = u111 + 1;
        local u352 = u111;
        u147 = nil;

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(TextButton2) then
            local v353;

            if u87.Visible then
                v353 = u87;
            else
                v353 = nil;
            end;

            GuiService.SelectedObject = v353;
        end;

        if TextButton2.Visible then
            DialogMotion.Close(u101, {
                shade = TextButton2
            }, function() -- Line: 2105
                -- upvalues: u111 (ref), u352 (copy), u147 (ref), TextButton2 (ref)
                if u111 ~= u352 or u147 ~= nil then
                    return;
                end;

                TextButton2.Visible = false;
            end);

            return;
        end;

        DialogMotion.Stop(u101);
        u101.Visible = false;
    end;

    local function openConfirm(p354: table, p355: number) -- Line: 2111
        -- upvalues: u111 (ref), DialogMotion (ref), u101 (copy), u147 (ref), TextButton2 (copy), fillConfirm (copy), GameAudio (ref), UserInputService (ref), GuiService (ref), u107 (copy)
        u111 = u111 + 1;
        DialogMotion.Stop(u101);
        u147 = {
            entry = p354,
            count = p355
        };
        TextButton2.Visible = true;
        u101.Visible = true;
        fillConfirm();
        GameAudio.Play("DialogOpen");
        DialogMotion.Open(u101, {
            shadeAlpha = 0.3,
            shade = TextButton2
        });

        if UserInputService.GamepadEnabled then
            GuiService.SelectedObject = u107;
        end;
    end;

    u87.Activated:Connect(function() -- Line: 2126
        -- upvalues: u135 (ref), u137 (ref), u87 (copy), u94 (ref), send (copy), openConfirm (copy), Frame9 (copy), u145 (ref)
        local v356 = u135;

        if not (v356 and (not u137 and u87.Active)) then
            return;
        end;

        if v356.robux or u94 == v356.code then
            send(v356, 1);

            return;
        end;

        openConfirm(v356, not Frame9.Visible and 1 or u145);
    end);
    u107.Activated:Connect(function() -- Line: 2136
        -- upvalues: u147 (ref), u107 (copy), closeConfirm (copy), u137 (ref), u109 (ref), u135 (ref), send (copy)
        local v357 = u147;

        if not (v357 and u107.Active) then
            return;
        end;

        closeConfirm();

        if u137 or not u109 then
            return;
        end;

        local v358 = u135;

        if not v358 or v358.code ~= v357.entry.code then
            return;
        end;

        send(v358, v357.count);
    end);
    u105.Activated:Connect(function() -- Line: 2146
        -- upvalues: u147 (ref), GameAudio (ref), closeConfirm (copy)
        if not u147 then
            return;
        end;

        GameAudio.Play("DialogCancel");
        closeConfirm();
    end);
    TextButton2.Activated:Connect(function() -- Line: 2151
        -- upvalues: u147 (ref), GameAudio (ref), closeConfirm (copy)
        if not u147 then
            return;
        end;

        GameAudio.Play("DialogCancel");
        closeConfirm();
    end);

    local function setCount(p359: number) -- Line: 2158
        -- upvalues: u135 (ref), u145 (ref), u171 (ref)
        local v360 = u135;

        if not v360 then
            return;
        end;

        local math_floor_ret = math.floor(p359);
        local math_clamp_ret = math.clamp(math_floor_ret, 1, v360.bulk or 1);

        if math_clamp_ret == u145 then
            return;
        end;

        u145 = math_clamp_ret;
        u171();
    end;

    local function holdStep(p361: userdata, u362: number) -- Line: 2166
        -- upvalues: GameAudio (ref), u145 (ref), u135 (ref), u171 (ref), u109 (ref), Frame9 (copy)
        local u363 = 0;
        p361.InputBegan:Connect(function(p364) -- Line: 2168
            -- upvalues: u363 (ref), GameAudio (ref), u145 (ref), u362 (copy), u135 (ref), u171 (ref), u109 (ref), Frame9 (ref)
            local UserInputType = p364.UserInputType;

            if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
                return;
            end;

            u363 = u363 + 1;
            local u365 = u363;
            GameAudio.Play("InventorySelect");
            local v366 = u145 + u362;
            local v367 = u135;

            if v367 then
                local math_floor_ret = math.floor(v366);
                local math_clamp_ret = math.clamp(math_floor_ret, 1, v367.bulk or 1);

                if math_clamp_ret ~= u145 then
                    u145 = math_clamp_ret;
                    u171();
                end;
            end;

            task.delay(0.4, function() -- Line: 2175
                -- upvalues: u363 (ref), u365 (copy), u109 (ref), Frame9 (ref), u145 (ref), u362 (ref), u135 (ref), u171 (ref)
                local v368 = 0;

                while u363 == u365 and (u109 and Frame9.Visible) do
                    v368 = v368 + 1;
                    local v369 = u145 + u362 * (v368 > 30 and 10 or (v368 > 12 and 5 or 1));
                    local v370 = u135;

                    if v370 then
                        local math_floor_ret = math.floor(v369);
                        local math_clamp_ret = math.clamp(math_floor_ret, 1, v370.bulk or 1);

                        if math_clamp_ret ~= u145 then
                            u145 = math_clamp_ret;
                            u171();
                        end;
                    end;

                    task.wait(0.07);
                end;
            end);
        end);
        p361.InputEnded:Connect(function(p371) -- Line: 2184
            -- upvalues: u363 (ref)
            local UserInputType = p371.UserInputType;

            if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
                u363 = u363 + 1;
            end;
        end);
        p361.MouseLeave:Connect(function() -- Line: 2188
            -- upvalues: u363 (ref)
            u363 = u363 + 1;
        end);
        p361.Activated:Connect(function(p372) -- Line: 2190
            -- upvalues: GameAudio (ref), u145 (ref), u362 (copy), u135 (ref), u171 (ref)
            if p372 then
                p372 = p372.UserInputType;
            end;

            if p372 == Enum.UserInputType.MouseButton1 or p372 == Enum.UserInputType.Touch then
                return;
            end;

            GameAudio.Play("InventorySelect");
            local v373 = u135;

            if not v373 then
                return;
            end;

            local math_floor_ret = math.floor(u145 + u362);
            local math_clamp_ret = math.clamp(math_floor_ret, 1, v373.bulk or 1);

            if math_clamp_ret == u145 then
                return;
            end;

            u145 = math_clamp_ret;
            u171();
        end);
    end;

    holdStep(u96, -1);
    holdStep(u97, 1);
    u98.Activated:Connect(function() -- Line: 2200
        -- upvalues: u135 (ref), GameAudio (ref), u69 (copy), WorldLockPricing (ref), u145 (ref), u171 (ref), GameConsole (ref), u100 (copy)
        local v374 = u135;

        if not (v374 and (v374.price and v374.price > 0)) then
            return;
        end;

        GameAudio.Play("InventorySelect");
        local Attribute = u69:GetAttribute("Gems");
        local v375 = (typeof(Attribute) ~= "number" or (Attribute < 0 or Attribute >= (1 / 0))) and 0 or math.floor(Attribute);
        local math_max_ret = math.max(1, v374.bulk or 1);
        local v376;

        if v374.wlBoughtToday == nil then
            local v377 = v374.price or 0;
            v376 = v377 <= 0 and 1 or math.clamp(v375 // v377, 1, math_max_ret);
        else
            local v378 = WorldLockPricing.MaxAffordable(v374.wlBoughtToday, v375, math_max_ret);
            v376 = math.clamp(v378, 1, math_max_ret);
        end;

        local v379 = u135;

        if v379 then
            local math_floor_ret = math.floor(v376);
            local math_clamp_ret = math.clamp(math_floor_ret, 1, v379.bulk or 1);

            if math_clamp_ret ~= u145 then
                u145 = math_clamp_ret;
                u171();
            end;
        end;

        GameConsole.Pop(u100, 1.08);
    end);
    TextBox3:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 2207
        -- upvalues: TextBox3 (copy)
        local v380 = TextBox3.Text:gsub("%D", ""):sub(1, 4);

        if v380 ~= TextBox3.Text then
            TextBox3.Text = v380;
        end;
    end);
    TextBox3.FocusLost:Connect(function() -- Line: 2211
        -- upvalues: TextBox3 (copy), u135 (ref), u145 (ref), u171 (ref)
        local v381 = tonumber(TextBox3.Text);
        local v382 = v381 and u135;

        if v382 then
            local math_floor_ret = math.floor(v381);
            local math_clamp_ret = math.clamp(math_floor_ret, 1, v382.bulk or 1);

            if math_clamp_ret ~= u145 then
                u145 = math_clamp_ret;
                u171();
            end;
        end;

        TextBox3.Text = tostring(u145);
    end);
    u91.Activated:Connect(function() -- Line: 2217
        -- upvalues: u135 (ref), u137 (ref), PlayerPolicy (ref), u69 (copy), GameAudio (ref), u94 (ref), u93 (copy), TextBox2 (copy), ScrollingFrame4 (copy), u171 (ref)
        local v383 = u135;

        if not v383 or (u137 or PlayerPolicy.IsPaidTradeRestricted(u69)) then
            return;
        end;

        GameAudio.Play("InventorySelect");

        if u94 == v383.code then
            u94 = nil;
        else
            u94 = v383.code;
            task.defer(function() -- Line: 2225
                -- upvalues: u93 (ref), TextBox2 (ref)
                if u93.Visible then
                    TextBox2:CaptureFocus();
                end;
            end);
        end;

        ScrollingFrame4.CanvasPosition = Vector2.zero;
        u171();
    end);
    TextBox2:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 2230
        -- upvalues: TextBox2 (copy), u94 (ref), u109 (ref), u171 (ref)
        if #TextBox2.Text > 32 then
            TextBox2.Text = TextBox2.Text:sub(1, 32);

            return;
        end;

        if u94 and u109 then
            u171();
        end;
    end);
    TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 2235
        -- upvalues: TextBox (copy), u136 (ref), u135 (ref), u112 (ref), u113 (ref), u140 (ref), DialogMotion (ref), u83 (copy), u150 (ref), NumberValue (copy), u201 (ref), u172 (ref), u202 (ref), paintTabs (copy), u200 (ref), ScrollingFrame3 (copy), u170 (ref)
        local v384 = TextBox.Text:match("^%s*(.-)%s*$") or "";

        if v384 == u136 then
            return;
        end;

        u136 = v384;
        u135 = nil;
        u112 = u112 + 1;
        u113 = false;
        u140 = false;
        DialogMotion.Stop(u83);

        if u136 ~= "" and u150 == "market" then
            u150 = "gems";
            NumberValue.Value = -1;
            u201();
            u172();
            u202();
        end;

        paintTabs(true);
        u200();
        ScrollingFrame3.CanvasPosition = Vector2.zero;
        u170();
    end);

    u202 = function() -- Line: 2259
        -- upvalues: u150 (ref), DialogMotion (ref), ScreenGui (copy), u139 (ref), Frame2 (copy), u114 (ref), u115 (ref), u116 (ref), u117 (ref), u142 (copy), Vector2_new_ret2 (ref), ImageLabel (copy), u76 (copy), u75 (copy), u74 (copy), ImageLabel2 (copy), TextLabel (copy), Frame3 (copy), Frame4 (copy), u73 (copy), TextBox (copy), u71 (copy), u78 (copy), u77 (copy), UIListLayout (copy), ScrollingFrame (copy), layoutTabs (copy), u72 (copy), TextLabel3 (copy), ScrollingFrame2 (copy), TextLabel6 (copy), TextLabel2 (copy), u257 (copy), TextLabel4 (copy), fitBody (copy), u79 (copy), TextLabel5 (copy), u80 (copy), u81 (copy), UIPadding2 (copy), UIListLayout3 (copy), ScrollingFrame3 (copy), u250 (copy), UIGridLayout (copy), u83 (copy), u118 (ref), u119 (ref), u120 (ref), u121 (ref), u112 (ref), u113 (ref), u84 (copy), u85 (copy), u86 (copy), TextLabel7 (copy), TextLabel8 (copy), ScrollingFrame4 (copy), u148 (copy), Frame9 (copy), u96 (copy), u100 (copy), u97 (copy), u98 (copy), u99 (copy), TextBox3 (copy), TextLabel12 (copy), u102 (copy), u149 (copy), TextLabel13 (copy), TextLabel14 (copy), u103 (copy), TextLabel15 (copy), Frame11 (copy), TextLabel16 (copy), ImageLabel4 (copy), TextLabel17 (copy), u106 (copy), u108 (copy), u147 (ref), fillConfirm (copy), layoutConfirm (copy), TextLabel9 (copy), u87 (copy), u95 (copy), u92 (copy), u88 (copy), TextLabel10 (copy), u89 (copy), u90 (copy), u93 (copy), TextBox2 (copy), TextLabel11 (copy), paintBalance (copy), u109 (ref), u200 (ref), u170 (ref)
        local v385 = u150 == "market";
        local v386, v387 = DialogMotion.Viewport(ScreenGui);

        if v386.X < 50 or v386.Y < 50 then
            return;
        end;

        local v388 = v386.Y - v387;
        u139 = v388 < 520 and true or v386.X < 760;
        local v389 = u139 and 4 or 12;
        local v390 = v386.X - v389 * 2;
        local v391 = v388 - v389 * 2;
        local math_round_ret = math.round(v386.X / 2);
        local math_round_ret2 = math.round(v387 + v389 + v391 / 2);

        if DialogMotion.IsAnimating(Frame2) then
            if v390 ~= u114 or (v391 ~= u115 or (math_round_ret ~= u116 or math_round_ret2 ~= u117)) then
                DialogMotion.Stop(Frame2);
                Frame2.Size = UDim2.fromOffset(v390, v391);
                Frame2.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);
                u114 = v390;
                u115 = v391;
                u116 = math_round_ret;
                u117 = math_round_ret2;
            end;
        else
            Frame2.Size = UDim2.fromOffset(v390, v391);
            Frame2.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);
            u114 = v390;
            u115 = v391;
            u116 = math_round_ret;
            u117 = math_round_ret2;
        end;

        local v392;

        if u139 then
            local math_round_ret3 = math.round(v391 * 0.13);
            v392 = math.clamp(math_round_ret3, 36, 44);
        else
            local math_round_ret3 = math.round(v391 * 0.075);
            v392 = math.clamp(math_round_ret3, 40, 56);
        end;

        u142.unit = v392;
        local v393 = v390 < 480;
        local v394;

        if v393 then
            v394 = 14;
        else
            local math_round_ret3 = math.round(v391 * 0.026);
            v394 = math.clamp(math_round_ret3, 14, 18);
        end;

        u142.text = v394;
        u142.small = math.max(12, u142.text - 3);
        local math_round_ret3 = math.round(v392 * 0.95);
        u142.tab = math.clamp(math_round_ret3, 44, 50);
        u142.tabIcon = 32;
        local v395;

        if u139 then
            v395 = 40;
        else
            local math_round_ret4 = math.round(v392 * 0.86);
            v395 = math.clamp(math_round_ret4, 36, 44);
        end;

        u142.chip = v395;
        local v396;

        if u139 then
            v396 = 8;
        else
            local math_round_ret4 = math.round(v392 * 0.2);
            v396 = math.max(8, math_round_ret4);
        end;

        local v397;

        if u139 then
            v397 = v392;
        else
            v397 = math.round(v392 * 0.92);
        end;

        local math_max_ret = math.max(44, v397);
        local math_round_ret4 = math.round(math_max_ret * 0.86 * Vector2_new_ret2.X / Vector2_new_ret2.Y);
        ImageLabel.Visible = not u139;
        ImageLabel.Position = UDim2.fromOffset(-4, 2);
        ImageLabel.Size = UDim2.fromOffset(math_round_ret4, (math.round(math_max_ret * 0.86)));
        u76.Position = UDim2.fromOffset(v390 - math_max_ret, 0);
        u76.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
        u75.Position = UDim2.fromOffset(v390 - math_max_ret * 2 - v396, 0);
        u75.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
        local v398 = v393 and 102 or math.round(v392 * (u139 and 3.6 or 3.4));
        local v399;

        if u150 == "gems" then
            v399 = v390 - math_max_ret * 2 - v396 * 2;
        else
            v399 = v390 - math_max_ret - v396;
        end;

        u74.Position = UDim2.fromOffset(v399 - v398, 0);
        u74.Size = UDim2.fromOffset(v398, math_max_ret);
        local math_round_ret5 = math.round(math_max_ret * 0.46);
        ImageLabel2.Position = UDim2.new(0, 13, 0.5, -math_round_ret5 / 2 - 2);
        ImageLabel2.Size = UDim2.fromOffset(math_round_ret5, math_round_ret5);
        TextLabel.Position = UDim2.fromOffset(math_round_ret5 + 13 + 6, -2);
        TextLabel.Size = UDim2.new(1, -(math_round_ret5 + 13 + 6) - 16, 1, 0);
        TextLabel.TextSize = v393 and 13 or math.round(math_max_ret * 0.38);
        Frame3.Position = ImageLabel2.Position;
        Frame3.Size = ImageLabel2.Size;
        Frame4.Position = ImageLabel2.Position;
        Frame4.Size = ImageLabel2.Size;
        local v400 = u139 and 0 or math_round_ret4 + v396;
        u73.Position = UDim2.fromOffset(v400, 0);
        u73.Size = UDim2.fromOffset(math.max(80, v399 - v398 - v396 - v400), math_max_ret);
        TextBox.Position = UDim2.fromOffset(14, -1);
        TextBox.Size = UDim2.new(1, -30, 1, -3);
        TextBox.TextSize = u142.text;
        TextBox.PlaceholderText = v393 and "Search" or (u150 == "tokens" and "Search Growtokens" or "Search the store");
        local v401 = math_max_ret + v396;
        local v402 = v391 - v401;
        local v403;

        if v393 then
            v403 = 76;
        elseif u139 then
            v403 = 180;
        else
            local math_round_ret6 = math.round(v390 * 0.17);
            v403 = math.clamp(math_round_ret6, 200, 250);
        end;

        u71.Position = UDim2.fromOffset(0, v401);
        u71.Size = UDim2.fromOffset(v403, v402);
        local v404 = v403 - 22;
        local v405 = v401 + v402 - 14 - u142.tab;
        u78.button.Position = UDim2.fromOffset(8, v405);
        u78.button.Size = UDim2.fromOffset(v404, u142.tab);
        local v406 = v405 - u142.tab - 6;
        u77.button.Position = UDim2.fromOffset(8, v406);
        u77.button.Size = UDim2.fromOffset(v404, u142.tab);
        UIListLayout.Padding = UDim.new(0, u139 and 6 or 5);
        ScrollingFrame.Position = UDim2.fromOffset(8, v401 + 9);
        ScrollingFrame.Size = UDim2.fromOffset(v404, (math.max(u142.tab, v406 - 8 - (v401 + 9))));
        layoutTabs(v404);
        local v407 = v403 + v396;
        local v408 = v390 - v407;
        u72.Position = UDim2.fromOffset(v407, v401);
        u72.Size = UDim2.fromOffset(v408, v402);
        local v409 = v407 + 12;
        local v410 = v401 + 12;
        local v411 = v407 + v408 - 15;
        local v412 = v401 + v402 - 15;
        local math_round_ret6 = math.round(v408 * 0.3);
        local math_clamp_ret = math.clamp(math_round_ret6, 260, 360);
        local v413;

        if u139 then
            v413 = v411;
        else
            v413 = v411 - math_clamp_ret - v396;
        end;

        local v414 = v413 - v409;
        local v415;

        if v385 then
            local math_min_ret = math.min(v414 * 0.4, u142.small * 16);
            v415 = math.round(math_min_ret);
        else
            v415 = 0;
        end;

        TextLabel3.Position = UDim2.fromOffset(v413 - v415, v410);
        TextLabel3.Size = UDim2.fromOffset(v415 - 4, u142.chip);
        TextLabel3.TextSize = u142.small;
        ScrollingFrame2.Position = UDim2.fromOffset(v409, v410);
        ScrollingFrame2.Size = UDim2.fromOffset(v414 - (not v385 and 0 or v415 + v396), u142.chip + 4);
        TextLabel6.Position = UDim2.fromOffset(v409 + 2, v410 - 2);
        TextLabel6.Size = UDim2.fromOffset(v414 - 4, u142.text + 8);
        TextLabel6.TextSize = u142.text + 3;
        TextLabel2.Position = UDim2.fromOffset(v409 + 2, v410 + u142.text + 8);
        TextLabel2.Size = UDim2.fromOffset(v414 - 4, u142.small + 4);
        TextLabel2.TextSize = u142.small;
        local v416 = v410 + u142.chip + v396;
        u257.left = v409 - 4;
        u257.top = v416 - 4;
        u257.width = v414 + 8;
        u257.height = v412 - v416 + 4;
        u257.gap = v396;
        u257.note = u142.small * 2 + 22;
        TextLabel4.Position = UDim2.fromOffset(14, 5);
        TextLabel4.Size = UDim2.new(1, -30, 1, -15);
        TextLabel4.TextSize = u142.small;
        fitBody(u79.Visible);
        TextLabel5.Position = UDim2.new(0, 16, 0.5, -u142.text * 2 - 4);
        TextLabel5.Size = UDim2.new(1, -32, 0, u142.text * 2);
        TextLabel5.TextSize = u142.text;
        u80.AnchorPoint = Vector2.new(0.5, 0);
        u80.Position = UDim2.new(0.5, 0, 0.5, v396);
        u80.Size = UDim2.fromOffset(math.round(v392 * 3.2), (math.round(v392 * 0.85)));
        u81.TextSize = u142.text;
        local UDim_new_ret = UDim.new(0, 4);
        local UDim_new_ret2 = UDim.new(0, 4);
        UIPadding2.PaddingLeft = UDim_new_ret;
        UIPadding2.PaddingRight = UDim_new_ret2;
        local UDim_new_ret3 = UDim.new(0, 4);
        local UDim_new_ret4 = UDim.new(0, v396);
        UIPadding2.PaddingTop = UDim_new_ret3;
        UIPadding2.PaddingBottom = UDim_new_ret4;
        UIListLayout3.Padding = UDim.new(0, v396);
        local v417 = v414 - 8 - ScrollingFrame3.ScrollBarThickness;
        u250.gap = v396;
        u250.stacked = v417 < 520;

        if u250.stacked then
            local math_round_ret7 = math.round(v417 * 0.55);
            u250.part = math.clamp(math_round_ret7, 180, 220);
            u250.height = u250.part + v396 + 230;
        else
            local v418;

            if u139 then
                local math_round_ret7 = math.round(v417 * 0.26);
                v418 = math.clamp(math_round_ret7, 170, 220);
            else
                local math_round_ret7 = math.round(v417 * 0.36);
                v418 = math.clamp(math_round_ret7, 196, 270);
            end;

            u250.height = v418;
        end;

        local v419 = u139 and 126 or 148;
        local v420;

        if v393 then
            v420 = 1;
        else
            local math_floor_ret = math.floor((v417 + v396) / (v419 + v396));
            v420 = math.max(1, math_floor_ret);
        end;

        local math_floor_ret = math.floor((v417 - v396 * (v420 - 1)) / v420);
        UIGridLayout.CellSize = UDim2.fromOffset(math_floor_ret, (math.round(math_floor_ret * (u139 and 1 or 1.22))));
        UIGridLayout.CellPadding = UDim2.fromOffset(v396, v396);
        local math_min_ret = math.min(v390 - 40, 640);
        local v421;

        if u139 then
            v421 = v391 - 24;
        else
            v421 = v412 - v410 + 6;
        end;

        local v422;

        if u139 then
            v422 = math.round((v390 - math_min_ret) / 2);
        else
            v422 = v411 - math_clamp_ret + 4;
        end;

        local v423 = u139 and 12 or v410 - 3;
        local v424;

        if u139 then
            v424 = math_min_ret;
        else
            v424 = math_clamp_ret;
        end;

        if DialogMotion.IsAnimating(u83) then
            if not (u139 and (v422 == u118 and (v423 == u119 and (v424 == u120 and v421 == u121)))) then
                u112 = u112 + 1;
                u113 = false;
                DialogMotion.Stop(u83);
                u83.Position = UDim2.fromOffset(v422, v423);
                u83.Size = UDim2.fromOffset(v424, v421);
                u118 = v422;
                u119 = v423;
                u120 = v424;
                u121 = v421;
            end;
        else
            u83.Position = UDim2.fromOffset(v422, v423);
            u83.Size = UDim2.fromOffset(v424, v421);
            u118 = v422;
            u119 = v423;
            u120 = v424;
            u121 = v421;
        end;

        if u139 then
            math_clamp_ret = math_min_ret;
        end;

        local v425 = math_clamp_ret - 32 - 3;
        local v426 = u139;

        if v426 then
            if v421 < 360 then
                v426 = v425 >= 440;
            else
                v426 = false;
            end;
        end;

        local math_round_ret7 = math.round(v392 * 3.4);
        local v427 = u139 and 44 or 0;
        u84.Position = UDim2.fromOffset((not v426 and 0 or v425 - math_round_ret7) + 14, 14);
        u84.Size = UDim2.fromOffset(math_round_ret7, v427);
        u85.TextSize = u142.text;
        local v428 = ((not u139 or v426) and 0 or v427 + v396) + 14;
        local math_min_ret2 = math.min(v425 * 0.4, v421 * (u139 and 0.24 or 0.26));
        local math_round_ret8 = math.round(math_min_ret2);
        u86.Position = UDim2.fromOffset(14, v428);
        u86.Size = UDim2.fromOffset(math_round_ret8, math_round_ret8);
        local v429 = math_round_ret8 + 14 + v396;
        local v430 = v425 + 16 - v429 - (not v426 and 0 or math_round_ret7 + v396);
        TextLabel7.Position = UDim2.fromOffset(v429, v428 + 2);
        TextLabel7.Size = UDim2.fromOffset(v430, (math.round(math_round_ret8 * 0.56)));
        TextLabel7.TextSize = math.round(u142.text * 1.3);
        TextLabel8.Position = UDim2.fromOffset(v429, v428 + math.round(math_round_ret8 * 0.6));
        TextLabel8.Size = UDim2.fromOffset(v430, (math.round(math_round_ret8 * 0.4)));
        TextLabel8.TextSize = u142.small;
        local math_round_ret9 = math.round(v392 * 0.92);
        local math_max_ret2 = math.max(44, math_round_ret9);
        local math_max_ret3 = math.max(40, u142.small * 2 + 6);
        local v431 = math_max_ret2 + math_max_ret3 + v396 * 2;
        local v432 = v428 + math_round_ret8 + v396;
        ScrollingFrame4.Position = UDim2.fromOffset(14, v432);
        ScrollingFrame4.Size = UDim2.fromOffset(v425, (math.max(40, v421 - v432 - v431 - 6)));
        u148.aboutHeight = v421 - v432 - v431 - 6;
        u148.gap = v396;
        local math_round_ret10 = math.round(v392 * 0.82);
        local math_max_ret4 = math.max(34, math_round_ret10);
        u148.countHeight = math_max_ret4;
        Frame9.Position = UDim2.new(0, 13, 1, -16 - math_max_ret2 - v396 - math_max_ret3 - v396 - math_max_ret4 + 2);
        Frame9.Size = UDim2.fromOffset(v425 + 3, math_max_ret4);
        local math_round_ret11 = math.round(math_max_ret4 * 1.7);
        local math_max_ret5 = math.max(44, v425 + 3 - math_max_ret4 * 2 - math_round_ret11 - v396 * 3);
        u96.Position = UDim2.fromOffset(0, 0);
        u96.Size = UDim2.fromOffset(math_max_ret4, math_max_ret4);
        u100.Position = UDim2.fromOffset(math_max_ret4 + v396, 0);
        u100.Size = UDim2.fromOffset(math_max_ret5, math_max_ret4);
        u97.Position = UDim2.fromOffset(math_max_ret4 + v396 * 2 + math_max_ret5, 0);
        u97.Size = UDim2.fromOffset(math_max_ret4, math_max_ret4);
        u98.Position = UDim2.fromOffset(math_max_ret4 * 2 + v396 * 3 + math_max_ret5, 0);
        u98.Size = UDim2.fromOffset(math_round_ret11, math_max_ret4);
        u99.TextSize = u142.text;
        TextBox3.TextSize = math.round(u142.text * 1.15);
        local math_min_ret3 = math.min(v390 - 32, 420);
        local v433 = u139 and 14 or 18;
        local v434 = math_min_ret3 - v433 * 2 - 3;
        local math_round_ret12 = math.round(u142.text * 1.25);
        local math_round_ret13 = math.round(v392 * (u139 and 1.15 or 1.35));
        local math_round_ret14 = math.round(v392 * 0.92);
        local math_max_ret6 = math.max(44, math_round_ret14);
        local math_round_ret15 = math.round(u142.text * 2.3);
        local v435 = v433 - 2;
        TextLabel12.Position = UDim2.fromOffset(v433, v435);
        TextLabel12.Size = UDim2.fromOffset(v434, math_round_ret12 + 4);
        TextLabel12.TextSize = math_round_ret12;
        local v436 = v435 + (math_round_ret12 + 4 + v396);
        u102.Position = UDim2.fromOffset(v433 - 2, v436);
        u102.Size = UDim2.fromOffset(math_round_ret13, math_round_ret13);
        local v437 = v433 - 2 + math_round_ret13 + v396;
        local v438 = v433 + v434 - v437;
        u149.whatLeft = v437;
        u149.whatTop = v436;
        u149.whatWidth = v438;
        u149.artSize = math_round_ret13;
        TextLabel13.Position = UDim2.fromOffset(v437, v436 + 2);
        TextLabel13.Size = UDim2.fromOffset(v438, (math.round(math_round_ret13 * 0.62)));
        TextLabel13.TextSize = math.round(u142.text * 1.1);
        TextLabel14.Position = UDim2.fromOffset(v437, v436 + math.round(math_round_ret13 * 0.66));
        TextLabel14.Size = UDim2.fromOffset(v438, u142.small + 4);
        TextLabel14.TextSize = u142.small;
        local v439 = v436 + (math_round_ret13 + v396);
        u103.Position = UDim2.fromOffset(v433 - 3, v439);
        u103.Size = UDim2.fromOffset(v434 + 3, math_round_ret15);
        TextLabel15.Position = UDim2.fromOffset(14, -2);
        TextLabel15.Size = UDim2.new(0, 80, 1, 0);
        TextLabel15.TextSize = u142.text;
        local math_round_ret16 = math.round(math_round_ret15 * 0.42);
        local math_round_ret17 = math.round(u142.text * 1.25);
        Frame11.Position = UDim2.fromOffset(0, -2);
        Frame11.Size = UDim2.new(1, -18, 1, 0);
        TextLabel16.Size = UDim2.fromOffset(0, math_round_ret17 + 4);
        TextLabel16.TextSize = math_round_ret17;
        ImageLabel4.Size = UDim2.fromOffset(math_round_ret16, math_round_ret16);
        TextLabel17.TextSize = u142.small;
        u106.TextSize = math.round(u142.text * 1.1);
        u108.TextSize = math.round(u142.text * 1.1);
        u149.width = math_min_ret3;
        u149.inset = v433;
        u149.inner = v434;
        u149.gap = v396;
        u149.button = math_max_ret6;
        u149.afterTop = v439 + (math_round_ret15 + 6);
        u149.afterFull = u142.small * 3 + 6;
        u149.afterShort = u142.small * 2 + 2;
        u149.warnHeight = u142.small * 3 + 22;

        if u147 then
            fillConfirm();
        else
            layoutConfirm(false, false);
        end;

        TextLabel9.Size = UDim2.new(1, -8, 0, 0);
        TextLabel9.TextSize = u142.text;
        u87.Position = UDim2.new(0, 13, 1, -16 - math_max_ret2 + 2);
        u87.Size = UDim2.fromOffset(v425 + 3, math_max_ret2);
        u95.left = 13;
        u95.width = v425 + 3;
        u95.gap = v396;
        local math_round_ret18 = math.round(v425 * 0.3);
        u95.giftWidth = math.clamp(math_round_ret18, 70, 130);
        u92.TextSize = math.round(u142.text * 1.1);
        u88.TextSize = math.round(u142.text * 1.1);
        local math_round_ret19 = math.round(v392 * 2.3);
        u148.noteFull = v425;
        u148.noteNarrow = v425 - math_round_ret19 - v396;
        u148.noteHeight = math_max_ret3;
        TextLabel10.Position = UDim2.new(0, 14, 1, -16 - math_max_ret2 - v396 - math_max_ret3 + 2);
        local v440;

        if u89.Visible then
            v440 = u148.noteNarrow;
        else
            v440 = u148.noteFull;
        end;

        TextLabel10.Size = UDim2.fromOffset(v440, math_max_ret3);
        TextLabel10.TextSize = u142.small;
        u89.Position = UDim2.new(0, v425 + 14 - math_round_ret19, 1, -16 - math_max_ret2 - v396 - math_max_ret3 + 2);
        u89.Size = UDim2.fromOffset(math_round_ret19, math_max_ret3 + 4);
        u90.TextSize = u142.small;
        u93.Position = UDim2.new(0, 14, 1, -16 - math_max_ret2 - v396 - math_max_ret3 + 2);
        u93.Size = UDim2.fromOffset(v425, math_max_ret3 + 4);
        TextBox2.TextSize = u142.text;
        TextLabel11.Position = UDim2.new(0, 16, 0.5, -u142.text);
        TextLabel11.Size = UDim2.fromOffset(v425, u142.text * 3);
        TextLabel11.TextSize = u142.text;
        paintBalance();

        if u109 then
            u200();
            u170();
        end;
    end;

    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(u202);
    GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(u202);

    local function setFill(p441: userdata, p442) -- Line: 2570
        local ChatFill = p441:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.BackgroundColor3 = p442;
        end;
    end;

    u201 = function() -- Line: 2575
        -- upvalues: u150 (ref), u72 (copy), Color3_fromRGB_ret15 (ref), Color3_fromRGB_ret2 (ref), u83 (copy), u101 (copy), u74 (copy), Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret6 (ref), u73 (copy), ImageLabel2 (copy), Frame3 (copy), Frame4 (copy), paintTabs (copy)
        local v443 = u150 == "market";
        local v444;

        if v443 then
            v444 = Color3_fromRGB_ret15;
        else
            v444 = Color3_fromRGB_ret2;
        end;

        local ChatFill = u72:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.BackgroundColor3 = v444;
        end;

        local v445;

        if v443 then
            v445 = Color3_fromRGB_ret15;
        else
            v445 = Color3_fromRGB_ret2;
        end;

        local ChatFill2 = u83:FindFirstChild("ChatFill");

        if ChatFill2 then
            ChatFill2.BackgroundColor3 = v445;
        end;

        local v446;

        if v443 then
            v446 = Color3_fromRGB_ret15;
        else
            v446 = Color3_fromRGB_ret2;
        end;

        local ChatFill3 = u101:FindFirstChild("ChatFill");

        if ChatFill3 then
            ChatFill3.BackgroundColor3 = v446;
        end;

        local v447;

        if v443 then
            v447 = Color3_fromRGB_ret17;
        else
            v447 = Color3_fromRGB_ret6;
        end;

        local ChatFill4 = u74:FindFirstChild("ChatFill");

        if ChatFill4 then
            ChatFill4.BackgroundColor3 = v447;
        end;

        local v448;

        if v443 then
            v448 = Color3_fromRGB_ret17;
        else
            v448 = Color3_fromRGB_ret6;
        end;

        local ChatFill5 = u73:FindFirstChild("ChatFill");

        if ChatFill5 then
            ChatFill5.BackgroundColor3 = v448;
        end;

        ImageLabel2.Visible = u150 == "gems";
        Frame3.Visible = v443;
        Frame4.Visible = u150 == "tokens";
        paintTabs();
    end;

    u199 = function(p449: string, p450: string?) -- Line: 2588
        -- upvalues: GameAudio (ref), u150 (ref), u153 (ref), u134 (ref), groupOf (copy), u128 (copy), u135 (ref), u112 (ref), u113 (ref), u140 (ref), DialogMotion (ref), u83 (copy), u111 (ref), u147 (ref), u101 (copy), TextButton2 (copy), GuiService (ref), u87 (copy), u136 (ref), TextBox (copy), NumberValue (copy), ScrollingFrame3 (copy), u201 (ref), u172 (ref), u129 (copy), PlayerPolicy (ref), u69 (copy), u130 (copy), u70 (copy), u202 (ref), u170 (ref), GameConsole (ref), u77 (copy)
        GameAudio.Play("InventorySelect");
        local v451 = p449 ~= u150;
        u150 = p449;

        if p449 == "market" then
            if p450 then
                u153 = p450;
            end;
        elseif p449 == "gems" and p450 then
            u134 = p450;
            local v452 = groupOf(p450);

            if v452 then
                u128[v452.key] = p450;
            end;
        end;

        if v451 or p450 then
            u135 = nil;
            u112 = u112 + 1;
            u113 = false;
            u140 = false;
            DialogMotion.Stop(u83);
            u111 = u111 + 1;
            u147 = nil;
            DialogMotion.Stop(u101);
            u101.Visible = false;
            TextButton2.Visible = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(TextButton2) then
                local v453;

                if u87.Visible then
                    v453 = u87;
                else
                    v453 = nil;
                end;

                GuiService.SelectedObject = v453;
            end;

            if u136 ~= "" then
                u136 = "";
                TextBox.Text = "";
            end;

            if v451 then
                NumberValue.Value = -1;
            end;

            ScrollingFrame3.CanvasPosition = Vector2.zero;
        end;

        u201();
        u172();

        if u150 == "market" and not u129[u153] then
            local v454 = u153;

            if v454 ~= "lunarium_menu" or not PlayerPolicy.IsPaidRandomRestricted(u69) then
                u130[v454] = os.clock();
                u70.navigate(v454);
            end;
        end;

        if u150 == "gems" and (u134 and not u129[u134]) then
            local v455 = u134;

            if v455 ~= "lunarium_menu" or not PlayerPolicy.IsPaidRandomRestricted(u69) then
                u130[v455] = os.clock();
                u70.navigate(v455);
            end;
        end;

        if u150 == "tokens" and not u129.growtoken_store then
            u130.growtoken_store = os.clock();
            u70.navigate("growtoken_store");
        end;

        u202();
        u170(true);

        if u150 == "market" then
            GameConsole.Pop(u77.button, 1.04);
        end;
    end;

    u78.button.Activated:Connect(function() -- Line: 2622
        -- upvalues: u150 (ref), u136 (ref), u199 (ref)
        if u150 ~= "tokens" or u136 ~= "" then
            u199("tokens", "growtoken_store");
        end;
    end);
    u77.button.Activated:Connect(function() -- Line: 2625
        -- upvalues: u150 (ref), u136 (ref), u199 (ref)
        if u150 ~= "market" or u136 ~= "" then
            u199("market");
        end;
    end);
    local u456 = {};
    local u457 = {};
    local u458 = false;

    local function isTransientModal(p459: userdata) -- Line: 2638
        return p459.Name == "WorldPauseMenu" and true or p459:GetAttribute("TransientModal") == true;
    end;

    local function cover(p460: boolean) -- Line: 2641
        -- upvalues: u457 (copy), u456 (copy), u68 (copy), ScreenGui (copy), u458 (ref), u109 (ref)
        for _, v in ipairs(u457) do
            v:Disconnect();
        end;

        table.clear(u457);

        if p460 then
            if not u68 then
                return;
            end;

            for _, child in ipairs(u68:GetChildren()) do
                if child:IsA("ScreenGui") and (child ~= ScreenGui and (child.DisplayOrder < 20 and child.Name ~= "Freecam")) then
                    if child.Name == "WorldPauseMenu" and true or child:GetAttribute("TransientModal") == true then
                        if child.Enabled then
                            child.Enabled = false;
                        end;
                    else
                        u456[child] = child.Enabled;
                        u458 = true;
                        child.Enabled = false;
                        u458 = false;
                        local PropertyChangedSignal = child:GetPropertyChangedSignal("Enabled");
                        table.insert(u457, PropertyChangedSignal:Connect(function() -- Line: 2667
                            -- upvalues: u458 (ref), u109 (ref), u456 (ref), child (copy)
                            if u458 or not u109 then
                                return;
                            end;

                            u456[child] = child.Enabled;

                            if child.Enabled then
                                u458 = true;
                                child.Enabled = false;
                                u458 = false;
                            end;
                        end));
                    end;
                end;
            end;

            return;
        end;

        for i, v in pairs(u456) do
            if not (v and (i.Name == "WorldPauseMenu" or i:GetAttribute("TransientModal") == true)) and i.Parent then
                i.Enabled = v;
            end;
        end;

        table.clear(u456);
    end;

    local function close() -- Line: 2679
        -- upvalues: u109 (ref), u110 (ref), u111 (ref), u147 (ref), DialogMotion (ref), u101 (copy), TextButton2 (copy), GuiService (ref), u87 (copy), u112 (ref), u113 (ref), u140 (ref), u83 (copy), cover (copy), TextBox (copy), u137 (ref), u135 (ref), u131 (copy), u130 (copy), u129 (copy), u132 (ref), u133 (copy), ScreenGui (copy), u70 (copy), GameAudio (ref), u141 (copy), Frame2 (copy), Frame (copy)
        if not u109 then
            return;
        end;

        u109 = false;
        u110 = u110 + 1;
        local u461 = u110;
        u111 = u111 + 1;
        u147 = nil;
        DialogMotion.Stop(u101);
        u101.Visible = false;
        TextButton2.Visible = false;

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(TextButton2) then
            local v462;

            if u87.Visible then
                v462 = u87;
            else
                v462 = nil;
            end;

            GuiService.SelectedObject = v462;
        end;

        u112 = u112 + 1;
        u113 = false;
        u140 = false;
        DialogMotion.Stop(u83);
        cover(false);
        TextBox:ReleaseFocus();
        u137 = false;
        u135 = nil;
        table.clear(u131);
        local os_clock_ret = os.clock();

        for i in pairs(u130) do
            if i ~= "main_menu" then
                if u129[i] then
                    local v463;

                    if i == nil then
                        v463 = false;
                    else
                        v463 = string.sub(i, 1, 6) == "night_";
                    end;

                    if v463 then
                        u131[i] = os_clock_ret;
                    end;
                else
                    u131[i] = os_clock_ret;
                end;
            end;
        end;

        table.clear(u129);
        table.clear(u130);
        u132 = false;
        u133.rawMain = nil;
        table.clear(u133.staleRetry);

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            GuiService.SelectedObject = nil;
        end;

        u70.closed();
        GameAudio.Play("DialogCancel");
        DialogMotion.Close(Frame2, {
            shade = Frame
        }, function() -- Line: 2711, Name: finish
            -- upvalues: u110 (ref), u461 (copy), u109 (ref), ScreenGui (ref), u141 (ref)
            if u110 ~= u461 or u109 then
                return;
            end;

            ScreenGui.Enabled = false;

            for _, v in pairs(u141) do
                (v.Parent or v):Destroy();
            end;

            table.clear(u141);
        end);
    end;

    u76.Activated:Connect(close);
    u203 = close;

    local function openStore(p464: string?) -- Line: 2722
        -- upvalues: PlayerPolicy (ref), u69 (copy), u150 (ref), u153 (ref), u134 (ref), u109 (ref), u110 (ref), DialogMotion (ref), Frame2 (copy), u136 (ref), TextBox (copy), ScreenGui (copy), Frame (copy), u70 (copy), cover (copy), GameAudio (ref), u132 (ref), u130 (copy), u129 (copy), buildTabs (copy), u172 (ref), u201 (ref), u202 (ref), u170 (ref), UserInputService (ref), GuiService (ref), u76 (copy)
        if p464 == "lunarium_menu" and PlayerPolicy.IsPaidRandomRestricted(u69) then
            p464 = nil;
        end;

        if p464 == "growtoken_store" then
            u150 = "tokens";
        else
            local v465;

            if p464 == nil then
                v465 = false;
            else
                v465 = string.sub(p464, 1, 6) == "night_";
            end;

            if v465 then
                u150 = "market";
                u153 = p464;
            elseif p464 and p464 ~= "main_menu" then
                u134 = p464;
                u150 = "gems";
            end;
        end;

        if u109 then
            return;
        end;

        u109 = true;
        u110 = u110 + 1;
        DialogMotion.Stop(Frame2);
        u136 = "";
        TextBox.Text = "";
        ScreenGui.Enabled = true;
        Frame.Visible = true;
        Frame2.Visible = true;
        u70.opened();
        cover(true);
        GameAudio.Play("DialogOpen");

        if not u132 then
            u130.main_menu = os.clock();
            u70.navigate("main_menu");
        end;

        if u134 and not u129[u134] then
            local v466 = u134;

            if v466 ~= "lunarium_menu" or not PlayerPolicy.IsPaidRandomRestricted(u69) then
                u130[v466] = os.clock();
                u70.navigate(v466);
            end;
        end;

        if u150 == "market" and not u129[u153] then
            local v467 = u153;

            if v467 ~= "lunarium_menu" or not PlayerPolicy.IsPaidRandomRestricted(u69) then
                u130[v467] = os.clock();
                u70.navigate(v467);
            end;
        end;

        if u150 == "tokens" and not u129.growtoken_store then
            u130.growtoken_store = os.clock();
            u70.navigate("growtoken_store");
        end;

        buildTabs();
        u172();
        u201();
        u202();
        u170();
        DialogMotion.Open(Frame2, {
            shadeAlpha = 0.5,
            shade = Frame
        });

        if UserInputService.GamepadEnabled then
            GuiService.SelectedObject = u76;
        end;
    end;

    local function rebuildCatalogFromMain(p468: table) -- Line: 2764
        -- upvalues: PlayerPolicy (ref), u69 (copy), u124 (copy), u125 (copy), u129 (copy), u134 (ref), buildTabs (copy), u172 (ref), u202 (ref)
        local v469 = PlayerPolicy.IsPaidRandomRestricted(u69);
        table.clear(u124);
        table.clear(u125);
        local u470 = {};

        local function addTo(p471: string, p472: string, p473: number?, p474: table) -- Line: 2770
            -- upvalues: u470 (copy), u125 (ref)
            local v475 = u470[p471];

            if not v475 then
                v475 = {
                    key = p471,
                    name = p472,
                    icon = p473,
                    tabs = {}
                };
                u470[p471] = v475;
                table.insert(u125, v475);
            end;

            table.insert(v475.tabs, p474);
        end;

        local v476 = {};

        for _, v in ipairs(p468.entries) do
            if v.isTab then
                if not v469 or v.code ~= "lunarium_menu" then
                    local v477 = {
                        code = v.code,
                        name = v.title,
                        subtitle = v.subtitle,
                        icon = v.itemId,
                        group = v.group,
                        blurb = v.blurb
                    };
                    table.insert(u124, v477);
                    addTo(v.group or v.code, v.groupName or v.title, v.groupIcon or v.itemId, v477);
                end;
            else
                table.insert(v476, v);
            end;
        end;

        if #v476 > 0 then
            local v478 = {
                name = "Home",
                code = p468.tab
            };
            table.insert(u124, 1, v478);
            table.insert(u125, 1, {
                name = "Home",
                key = p468.tab,
                tabs = { v478 }
            });
            u129[p468.tab] = v476;
        end;

        local v479 = false;
        local v480 = false;

        for _, v in ipairs(u124) do
            v479 = v.code == u134 and true or v479;

            if v.code == "gems_menu" then
                v480 = true;
            end;
        end;

        if not v479 then
            local v481;

            if u134 == "lunarium_menu" and v480 then
                v481 = "gems_menu";
            elseif u124[1] then
                v481 = u124[1].code;
            else
                v481 = nil;
            end;

            u134 = v481;
        end;

        buildTabs();
        u172();
        u202();
    end;

    local function receive(p482: table) -- Line: 2813
        -- upvalues: u109 (ref), u131 (copy), PlayerPolicy (ref), u69 (copy), u130 (copy), u129 (copy), u132 (ref), u133 (copy), u70 (copy), openStore (copy), rebuildCatalogFromMain (copy), u134 (ref), u151 (ref), u152 (ref), u150 (ref), u172 (ref), u200 (ref), paintBalance (copy), u153 (ref), u136 (ref), u170 (ref), pump (copy)
        if not u109 then
            local v483 = u131[p482.tab];
            u131[p482.tab] = nil;

            if v483 and os.clock() - v483 < 6 then
                return;
            end;
        end;

        u131[p482.tab] = nil;

        if not (p482.isMain or (p482.tab ~= "lunarium_menu" or not PlayerPolicy.IsPaidRandomRestricted(u69))) then
            u130[p482.tab] = nil;

            return;
        end;

        local tab = p482.tab;
        local v484;

        if tab == nil then
            v484 = false;
        else
            v484 = string.sub(tab, 1, 6) == "night_";
        end;

        if not v484 then
            if PlayerPolicy.IsLoaded(u69) and p482.paidRandomRestricted ~= nil then
                local v485 = PlayerPolicy.IsPaidRandomRestricted(u69);

                if p482.paidRandomRestricted == true ~= v485 then
                    u130[p482.tab] = nil;
                    u129[p482.tab] = nil;

                    if p482.isMain then
                        u132 = false;
                        u133.rawMain = nil;
                    end;

                    if u133.staleRetry[p482.tab] ~= v485 then
                        u133.staleRetry[p482.tab] = v485;
                        local tab2 = p482.tab;

                        if tab2 == "lunarium_menu" and PlayerPolicy.IsPaidRandomRestricted(u69) then
                            return;
                        end;

                        u130[tab2] = os.clock();
                        u70.navigate(tab2);
                    end;

                    return;
                end;
            end;

            u133.staleRetry[p482.tab] = nil;
        end;

        local v486 = false;

        if p482.isMain then
            u132 = true;
            u133.rawMain = p482;
            u130[p482.tab] = nil;

            if not u109 then
                openStore(nil);
            end;

            rebuildCatalogFromMain(p482);

            if u134 and not (u129[u134] or u130[u134]) then
                local v487 = u134;

                if v487 ~= "lunarium_menu" or not PlayerPolicy.IsPaidRandomRestricted(u69) then
                    u130[v487] = os.clock();
                    u70.navigate(v487);
                end;
            end;
        else
            v486 = u129[p482.tab] == nil;
            u129[p482.tab] = p482.entries;
            u130[p482.tab] = nil;
            local tab2 = p482.tab;
            local v488;

            if tab2 == nil then
                v488 = false;
            else
                v488 = string.sub(tab2, 1, 6) == "night_";
            end;

            if v488 then
                u151 = p482.market or u151;
                local v489 = p482.market and p482.market.sections;

                if typeof(v489) == "table" and #v489 > 0 then
                    local v490 = {};

                    for _, v in ipairs(v489) do
                        table.insert(v490, {
                            code = v.tab,
                            name = v.title,
                            icon = v.icon
                        });
                    end;

                    local v491 = #v490 ~= #u152;

                    for i, v in ipairs(v490) do
                        if not u152[i] or u152[i].code ~= v.code then
                            v491 = true;
                        end;
                    end;

                    u152 = v490;

                    if v491 and u150 == "market" then
                        u172();
                    end;
                end;

                if u150 == "market" then
                    u200();
                end;
            end;

            if not u109 then
                openStore(p482.tab);
            end;
        end;

        paintBalance();
        local v492, v493, v494;

        if p482.isMain then
            v492 = u170;

            if v486 then
                if u136 == "" then
                    v493 = p482.tab;

                    if u150 == "market" then
                        v494 = u153;
                    else
                        v494 = u150 == "tokens" and "growtoken_store" or u134;
                    end;

                    v486 = v493 == v494;
                else
                    v486 = false;
                end;
            end;

            v492(v486);
        else
            local v495;

            if u150 == "market" then
                v495 = u153;
            else
                v495 = u150 == "tokens" and "growtoken_store" or u134;
            end;

            if p482.tab == v495 then
                v492 = u170;

                if v486 then
                    if u136 == "" then
                        v493 = p482.tab;

                        if u150 == "market" then
                            v494 = u153;
                        else
                            v494 = u150 == "tokens" and "growtoken_store" or u134;
                        end;

                        v486 = v493 == v494;
                    else
                        v486 = false;
                    end;
                end;

                v492(v486);
            elseif u150 == "gems" and u136 ~= "" then
                local tab2 = p482.tab;
                local v496;

                if tab2 == nil then
                    v496 = false;
                else
                    v496 = string.sub(tab2, 1, 6) == "night_";
                end;

                if not v496 then
                    v492 = u170;

                    if v486 then
                        if u136 == "" then
                            v493 = p482.tab;

                            if u150 == "market" then
                                v494 = u153;
                            else
                                v494 = u150 == "tokens" and "growtoken_store" or u134;
                            end;

                            v486 = v493 == v494;
                        else
                            v486 = false;
                        end;
                    end;

                    v492(v486);
                end;
            end;
        end;

        pump();
    end;

    local u497 = u69:GetAttributeChangedSignal("Gems"):Connect(function() -- Line: 2882
        -- upvalues: paintBalance (copy), u109 (ref), u171 (ref), fillConfirm (copy)
        paintBalance();

        if u109 then
            u171();
        end;

        fillConfirm();
    end);
    local u500 = UserInputService.InputBegan:Connect(function(p498, p499) -- Line: 2887
        -- upvalues: u109 (ref), u147 (ref), GameAudio (ref), closeConfirm (copy), u139 (ref), u140 (ref), closeSheet (copy), close (copy)
        if not u109 or p499 then
            return;
        end;

        if p498.KeyCode == Enum.KeyCode.Escape or p498.KeyCode == Enum.KeyCode.ButtonB then
            if u147 then
                GameAudio.Play("DialogCancel");
                closeConfirm();

                return;
            end;

            if u139 and u140 then
                closeSheet();

                return;
            end;

            close();
        end;
    end);
    local u513 = u69.AttributeChanged:Connect(function(p501) -- Line: 2901
        -- upvalues: PlayerPolicy (ref), u69 (copy), u133 (copy), u94 (ref), u129 (copy), u130 (copy), u132 (ref), u109 (ref), u150 (ref), u111 (ref), u147 (ref), DialogMotion (ref), u101 (copy), TextButton2 (copy), GuiService (ref), u87 (copy), u70 (copy), u134 (ref), u170 (ref), u171 (ref), paintBalance (copy), fillConfirm (copy)
        if p501 ~= "PolicyLoaded" and (p501 ~= "PaidRandomRestricted" and p501 ~= "PaidTradeRestricted") then
            local v502 = (p501 == "Inventory_242" or (p501 == "Inventory_1796" or (p501 == "Inventory_7188" or (p501 == "Bound_242" or p501 == "Bound_1796")))) and true or p501 == "Bound_7188";

            if not (v502 or (p501 == "BackpackSlots" or (p501 == "KeepsakeSlots" or string.sub(p501, 1, 10) == "Inventory_") or string.sub(p501, 1, 6) == "Bound_")) then
                return;
            end;

            if v502 and u150 == "market" then
                paintBalance();
            end;

            if u150 == "tokens" and (p501 == "Inventory_1486" or p501 == "Inventory_6802") then
                paintBalance();
            end;

            if u109 then
                u171();
            end;

            fillConfirm();

            return;
        end;

        local v503 = PlayerPolicy.IsPaidRandomRestricted(u69);
        local v504 = PlayerPolicy.IsPaidTradeRestricted(u69);
        local v505 = v503 ~= u133.randomRestricted;
        local v506 = v504 ~= u133.tradeRestricted;
        u133.randomRestricted = v503;
        u133.tradeRestricted = v504;

        if v504 then
            u94 = nil;
        end;

        if v505 then
            for i in pairs(u129) do
                local v507;

                if i == nil then
                    v507 = false;
                else
                    v507 = string.sub(i, 1, 6) == "night_";
                end;

                if not v507 then
                    u129[i] = nil;
                end;
            end;

            for i in pairs(u130) do
                local v508;

                if i == nil then
                    v508 = false;
                else
                    v508 = string.sub(i, 1, 6) == "night_";
                end;

                if not v508 then
                    u130[i] = nil;
                end;
            end;

            u132 = false;
            u133.rawMain = nil;
            table.clear(u133.staleRetry);

            if u109 then
                if u150 ~= "market" then
                    u111 = u111 + 1;
                    u147 = nil;
                    DialogMotion.Stop(u101);
                    u101.Visible = false;
                    TextButton2.Visible = false;

                    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(TextButton2) then
                        local v509;

                        if u87.Visible then
                            v509 = u87;
                        else
                            v509 = nil;
                        end;

                        GuiService.SelectedObject = v509;
                    end;
                end;

                u130.main_menu = os.clock();
                u70.navigate("main_menu");

                if u150 == "tokens" then
                    u130.growtoken_store = os.clock();
                    u70.navigate("growtoken_store");
                end;

                if u134 and (u134 ~= "main_menu" and u134 ~= "song_market") then
                    local v510 = u134;
                    local v511;

                    if v510 == nil then
                        v511 = false;
                    else
                        v511 = string.sub(v510, 1, 6) == "night_";
                    end;

                    if not (v511 or v503 and u134 == "lunarium_menu") then
                        local v512 = u134;

                        if v512 ~= "lunarium_menu" or not PlayerPolicy.IsPaidRandomRestricted(u69) then
                            u130[v512] = os.clock();
                            u70.navigate(v512);
                        end;
                    end;
                end;

                if u150 ~= "market" then
                    u170();
                end;
            end;
        end;

        if v506 and (u109 and (not v505 or u150 == "market")) then
            u171();
        end;
    end);
    task.spawn(function() -- Line: 2959
        -- upvalues: ScreenGui (copy), u109 (ref), u150 (ref), u200 (ref), u137 (ref), u147 (ref), u153 (ref), PlayerPolicy (ref), u69 (copy), u130 (copy), u70 (copy)
        local os_clock_ret = os.clock();

        while ScreenGui.Parent do
            task.wait(1);

            if u109 and u150 == "market" then
                u200();

                if not (u137 or (u147 or os.clock() - os_clock_ret < 15)) then
                    os_clock_ret = os.clock();
                    local v514 = u153;

                    if v514 ~= "lunarium_menu" or not PlayerPolicy.IsPaidRandomRestricted(u69) then
                        u130[v514] = os.clock();
                        u70.navigate(v514);
                    end;
                end;
            else
                os_clock_ret = os.clock();
            end;
        end;
    end);
    ScreenGui.Destroying:Once(function() -- Line: 2974
        -- upvalues: u497 (copy), u500 (copy), u513 (copy), cover (copy)
        u497:Disconnect();
        u500:Disconnect();
        u513:Disconnect();
        cover(false);
    end);
    u202();

    return {
        Receive = receive,

        PurchaseResult = function(p515: boolean) -- Line: 2984, Name: PurchaseResult
            -- upvalues: u137 (ref), u138 (ref), u109 (ref), u145 (ref), showReceived (copy), GameConsole (ref), u86 (copy), u150 (ref), u134 (ref), PlayerPolicy (ref), u69 (copy), u130 (copy), u70 (copy), u171 (ref)
            u137 = false;
            u138 = u138 + 1;

            if not u109 then
                return;
            end;

            if p515 then
                u145 = 1;
                showReceived();
                GameConsole.Pop(u86, 1.18);

                if u150 == "gems" and u134 then
                    local v516 = u134;

                    if v516 ~= "lunarium_menu" or not PlayerPolicy.IsPaidRandomRestricted(u69) then
                        u130[v516] = os.clock();
                        u70.navigate(v516);
                    end;
                end;
            end;

            u171();
        end,

        Close = close,

        IsOpen = function() -- Line: 2999, Name: IsOpen
            -- upvalues: u109 (ref)
            return u109;
        end
    };
end;

return v41;