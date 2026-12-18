-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local BattleHudSprites = require(script_Parent.BattleHudSprites);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local PetUiKit = require(script_Parent.PetUiKit);
local InventoryChrome = require(script_Parent.InventoryChrome);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PetStats = require(script_Parent.PetStats);
local StarlightCharmsConfig = require(script_Parent.StarlightCharmsConfig);
local u1 = {
    SKY_TOP = Color3.fromRGB(18, 56, 76),
    SKY_MID = Color3.fromRGB(11, 36, 52),
    SKY_BOT = Color3.fromRGB(6, 20, 30),
    SCRIM = Color3.fromRGB(11, 34, 49),
    SCRIM_DEEP = Color3.fromRGB(8, 25, 37),
    TILE = Color3.fromRGB(17, 47, 66),
    TILE_HOVER = Color3.fromRGB(26, 66, 90),
    TILE_ON = Color3.fromRGB(28, 75, 102),
    LINE = Color3.fromRGB(142, 213, 240),
    TEXT = Color3.fromRGB(244, 250, 252),
    WHITE = Color3.new(1, 1, 1),
    MUTED = Color3.fromRGB(178, 213, 228),
    DIM = Color3.fromRGB(152, 188, 206),
    GOLD = Color3.fromRGB(255, 212, 121),
    GOLD_BG = Color3.fromRGB(64, 52, 24),
    LIME = Color3.fromRGB(108, 232, 148),
    FIREFLY = GameConsole.ACCENT,
    PURP = Color3.fromRGB(202, 168, 255),
    BLUE = Color3.fromRGB(120, 207, 255),
    SHORT = Color3.fromRGB(255, 158, 148),
    SLOT_TAG_INK = Color3.fromRGB(11, 34, 49),
    TOAST_OK = Color3.fromRGB(26, 96, 64),
    TOAST_BAD = Color3.fromRGB(134, 30, 48),
    FONT_BOLD = PetUiKit.FONT,
    FONT_BODY = PetUiKit.FONT_BODY,
    T_HOVER = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    T_SWAP = TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
    T_POP = TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    T_FILL = TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
    T_OPEN = TweenInfo.new(0.24, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out),
    T_CLOSE = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
    UI_SHEET = "pet_ui_icons.png",
    V3_SHEET = "pet_menu_icons_v3.png",
    ORBIT_RING = "pet_orbit_ring.png",
    STAGE_BG = "pet_stage_bg.png",
    PET_BTN_IMG = "pet_menu_button.png",
    MAT_SHEET = "pet_materials.png",
    TOME_ELEM_SHEET = "pet_tomes_elem.png",
    CLOSE_SHEET = "phone_menu_icons.png",
    MATS = PetBattleConfig.MATERIALS,
    MAT_CELLS = {
        [17010] = { 0, 0 },
        [17012] = { 1, 0 },
        [17014] = { 2, 0 },
        [17016] = { 3, 0 },
        [17018] = { 0, 1 },
        [17020] = { 1, 1 },
        [17022] = { 2, 1 },
        [17024] = { 3, 1 },
        [17336] = { 0, 0 },
        [17338] = { 1, 0 },
        [17340] = { 2, 0 },
        [17342] = { 3, 0 }
    }
};
u1.MAT_SHEETS = {
    [17336] = u1.TOME_ELEM_SHEET,
    [17338] = u1.TOME_ELEM_SHEET,
    [17340] = u1.TOME_ELEM_SHEET,
    [17342] = u1.TOME_ELEM_SHEET
};
u1.V3_CELLS = {
    charm = { 0, 0 },
    collar = { 1, 0 },
    paws = { 2, 0 },
    slot_charm = { 3, 0 },
    core = { 4, 0 },
    lock = { 0, 1 },
    unlock = { 1, 1 },
    trash = { 2, 1 },
    filter = { 3, 1 },
    rename = { 4, 1 }
};
u1.SLOT_V3_KEY = {
    collar = "collar",
    paws = "paws",
    charm = "slot_charm",
    core = "core"
};

function u1.Moving() -- Line: 213
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

function u1.Commas(p2: number) -- Line: 217
    return string.format("%d", (math.floor(p2))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

function u1.Short(p3: number) -- Line: 222
    return string.format("%.1f", p3):gsub("%.0$", "");
end;

function u1.RarityColor(p4: number) -- Line: 227
    -- upvalues: u1 (copy)
    if p4 >= 5 then
        return u1.GOLD;
    end;

    if p4 == 4 then
        return u1.PURP;
    end;

    return u1.BLUE;
end;

function u1.MaterialsOf(p5: table?) -- Line: 236
    if p5 then
        p5 = p5.materials;
    end;

    return {
        treats = p5 and (tonumber(p5.treats) or 0) or 0,
        cores = p5 and (tonumber(p5.cores) or 0) or 0,
        dust = p5 and (tonumber(p5.dust) or 0) or 0,
        crests = p5 and (tonumber(p5.crests) or 0) or 0,
        seeds = (not p5 or typeof(p5.seeds) ~= "table") and {} or p5.seeds
    };
end;

function u1.RosterEntryOf(p6: table?, p7: number) -- Line: 247
    if p6 then
        p6 = p6.roster[tostring(p7)];
    end;

    if typeof(p6) == "table" then
        return p6;
    end;

    return nil;
end;

function u1.PetName(p8: table?, p9: number) -- Line: 252
    -- upvalues: u1 (copy), PetBattleConfig (copy)
    local v10 = u1.RosterEntryOf(p8, p9);
    local v11;

    if v10 and (typeof(v10.nickname) == "string" and v10.nickname ~= "") then
        v11 = v10.nickname;
    else
        v11 = nil;
    end;

    local Pet = PetBattleConfig.GetPet(p9);

    if not v11 then
        if Pet then
            return Pet.name;
        end;

        v11 = "Pet";
    end;

    return v11;
end;

function u1.LeashSlotOf(p12: table?, p13: number) -- Line: 259
    for i, v in ipairs(not p12 and {} or p12.leash) do
        if v.id == p13 then
            return i;
        end;
    end;

    return nil;
end;

function u1.StatsOf(p14: table, p15: number) -- Line: 266
    -- upvalues: PetStats (copy)
    return PetStats.Compute(p15, p14.roster[tostring(p15)], p14.artifacts, p14.charms);
end;

function u1.Measure(p16: userdata, p17: number?) -- Line: 271
    -- upvalues: GuiService (copy)
    local AbsoluteSize = p16.AbsoluteSize;
    local X = AbsoluteSize.X;
    local Y = AbsoluteSize.Y;
    local v18, v19, v20, v21 = pcall(function() -- Line: 274
        -- upvalues: GuiService (ref)
        return GuiService:GetInsetArea(Enum.ScreenInsets.None), GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets), GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets);
    end);
    local v22, v23, v24;

    if v18 and (v19 and (v20 and (v21 and (p16.ScreenInsets == Enum.ScreenInsets.None and (v19.Width >= 2 and v19.Height >= 2))))) then
        AbsoluteSize = v19.Max - v19.Min;
        v22 = math.round(v20.Min.X - v19.Min.X);
        v23 = math.round(v20.Min.Y - v19.Min.Y);
        X = math.round(v20.Max.X - v20.Min.X);
        Y = math.round(v20.Max.Y - v20.Min.Y);
        local math_round_ret = math.round(v21.Min.Y - v20.Min.Y);
        v24 = math.max(0, math_round_ret);
    else
        v24 = 0;
        v22 = 0;
        v23 = 0;
    end;

    local v25 = (not p17 or p17 <= 0) and 1 or p17;

    if v25 ~= 1 then
        AbsoluteSize = AbsoluteSize / v25;
        v22 = math.round(v22 / v25);
        v23 = math.round(v23 / v25);
        X = math.round(X / v25);
        Y = math.round(Y / v25);
        v24 = math.round(v24 / v25);
    end;

    local math_max_ret = math.max(200, Y - v24);
    local v26 = X < 640 and X < Y and "phonePortrait" or ((X < 920 or math_max_ret < 410) and "phoneLandscape" or (X < 1120 and "tablet" or "desktop"));
    local v27 = v26 == "phoneLandscape" and true or v26 == "phonePortrait";
    local v28;

    if v27 then
        local math_min_ret = math.min(X / 46, math_max_ret / 24);
        local math_round_ret = math.round(math_min_ret);
        v28 = math.clamp(math_round_ret, 12, 14);
    else
        v28 = v26 == "tablet" and 14 or 15;
    end;

    return {
        button = 44,
        view = AbsoluteSize,
        sx = v22,
        sy = v23,
        sw = X,
        sh = Y,
        band = v24,
        tier = v26,
        narrow = v27,
        compact = v27,
        text = v28,
        head = v28 + 4,
        headerH = v27 and 48 or 56
    };
end;

function u1.Blank(p29: userdata, p30: string, p31: number?) -- Line: 326
    -- upvalues: PetUiKit (copy)
    local v32 = PetUiKit.Blank(p29, p30);

    if p31 then
        v32.ZIndex = p31;
    end;

    return v32;
end;

function u1.Solid(p33: userdata, p34: string, p35, p36: number?, p37: number?) -- Line: 332
    -- upvalues: PetUiKit (copy)
    local v38 = PetUiKit.Solid(p33, p34, p35);

    if p36 then
        v38.BackgroundTransparency = p36;
    end;

    if p37 then
        v38.ZIndex = p37;
    end;

    return v38;
end;

function u1.Round(p39: userdata, p40: number) -- Line: 339
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p40);
    UICorner.Parent = p39;

    return UICorner;
end;

function u1.Circle(p41: userdata) -- Line: 346
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = p41;

    return UICorner;
end;

function u1.Stroke(p42: userdata, p43, p44: number?, p45: number?) -- Line: 353
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p43;
    UIStroke.Thickness = p44 or 1;
    UIStroke.Transparency = p45 or 0;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = p42;

    return UIStroke;
end;

function u1.Hairline(p46: userdata, p47: number, p48: number, p49: number, p50: number, p51, p52: number?, p53: number?) -- Line: 363
    -- upvalues: u1 (copy)
    local v54 = u1.Solid(p46, "Hairline", p51 or u1.LINE, p52 or 0.76, p53 or 6);
    v54.Position = UDim2.fromOffset(math.round(p47), (math.round(p48)));
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_round_ret = math.round(p49);
    local math_max_ret = math.max(1, math_round_ret);
    local math_round_ret2 = math.round(p50);
    v54.Size = UDim2_fromOffset(math_max_ret, (math.max(1, math_round_ret2)));

    return v54;
end;

u1.CHROME = {
    panel = "pet_panel.png",
    btn = "pet_btn.png",
    btnDown = "pet_btn_down.png",
    tile = "pet_tile.png",
    select = "pet_select.png",
    ring = "pet_ring.png",
    ringSel = "pet_ring_sel.png",
    bg = "pet_menu_bg.png"
};
u1.SLICE_SCALE = 2;
u1.PANEL_SLICE = Rect.new(6, 6, 15, 15);
u1.BTN_SLICE = Rect.new(3, 3, 16, 13);
u1.TILE_SLICE = Rect.new(4, 4, 12, 12);
u1.PANEL_SHADOW = 4;
u1.PANEL_EDGE = 6;
u1.BTN_SHADOW = 4;
u1.BTN_LIP = 4;
u1.KEY_TINT = InventoryChrome.ButtonColors.Secondary;
u1.KEY_TINT_ON = InventoryChrome.ButtonColors.Primary;
u1.KEY_TINT_GOLD = Color3.fromRGB(110, 84, 32);
u1.SLOT_TINT = Color3.fromRGB(44, 96, 122);
u1.SLOT_TINT_ON = Color3.fromRGB(70, 128, 156);
local u55 = {
    dark = u1.KEY_TINT,
    primary = u1.KEY_TINT_ON,
    go = u1.KEY_TINT_ON,
    danger = InventoryChrome.ButtonColors.Danger,
    gold = u1.KEY_TINT_ON,
    ghost = u1.KEY_TINT,
    disabled = InventoryChrome.ButtonColors.Disabled
};
u1.BUTTON_TINTS = u55;
local Frame = Instance.new("Frame");
Frame.Name = "NoSelectionImage";
Frame.BackgroundTransparency = 1;
Frame.Size = UDim2.fromScale(0, 0);

function u1.Sliced(p56: userdata, p57: string, p58: string, p59, p60: number?, p61) -- Line: 422
    -- upvalues: AssetImages (copy), u1 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p57;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(p58);
    ImageLabel.ImageColor3 = p61 or u1.WHITE;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = p59;
    ImageLabel.SliceScale = u1.SLICE_SCALE;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = p60 or 0;
    ImageLabel.Parent = p56;

    return ImageLabel;
end;

function u1.Backdrop(p62: userdata, p63: number?) -- Line: 439
    -- upvalues: u1 (copy), AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Backdrop";
    ImageLabel.BackgroundColor3 = u1.SKY_BOT;
    ImageLabel.BackgroundTransparency = 0;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = AssetImages.Get(u1.CHROME.bg);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Crop;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = p63 or 0;
    ImageLabel.Parent = p62;

    return ImageLabel;
end;

local function stripFlatLook(p64: userdata) -- Line: 454
    for _, child in ipairs(p64:GetChildren()) do
        if child:IsA("UICorner") or child:IsA("UIStroke") then
            child:Destroy();
        end;
    end;

    p64.BackgroundTransparency = 1;
    p64.BorderSizePixel = 0;
end;

function u1.Chrome(u65: userdata, u66: string, p67: table?) -- Line: 480
    -- upvalues: stripFlatLook (copy), u1 (copy), AssetImages (copy), InventoryChrome (copy), TweenService (copy), Frame (copy)
    local u68 = p67 or {};
    stripFlatLook(u65);
    local u69 = u65:IsA("GuiButton");
    local tint = u68.tint;

    if not tint then
        if u66 == "tile" then
            tint = u1.SLOT_TINT;
        elseif u66 == "panel" then
            tint = u1.WHITE;
        elseif u68.active then
            tint = u1.KEY_TINT_ON;
        else
            tint = u1.KEY_TINT;
        end;
    end;

    local u70 = nil;
    local u71;

    if u66 == "panel" then
        u71 = u1.Sliced(u65, "Skin", u1.CHROME.panel, u1.PANEL_SLICE, 0);
    elseif u66 == "tile" then
        u71 = u1.Sliced(u65, "Skin", u1.CHROME.tile, u1.TILE_SLICE, 0, tint);
    elseif u66 == "ring" then
        u71 = Instance.new("ImageLabel");
        u71.Name = "Skin";
        u71.BackgroundTransparency = 1;
        u71.Image = AssetImages.Get(u1.CHROME.ring);
        u71.ImageColor3 = tint;
        u71.ResampleMode = Enum.ResamplerMode.Pixelated;
        u71.ScaleType = Enum.ScaleType.Fit;
        u71.Size = UDim2.fromScale(1, 1);
        u71.ZIndex = 0;
        u71.Parent = u65;
    else
        u71 = u1.Sliced(u65, "Skin", u1.CHROME.btn, u1.BTN_SLICE, 0, tint);
    end;

    if u66 ~= "panel" then
        if u66 == "ring" then
            u70 = Instance.new("ImageLabel");
            u70.Name = "Select";
            u70.BackgroundTransparency = 1;
            u70.Image = AssetImages.Get(u1.CHROME.ringSel);
            u70.ResampleMode = Enum.ResamplerMode.Pixelated;
            u70.ScaleType = Enum.ScaleType.Fit;
            u70.Size = UDim2.fromScale(1, 1);
            u70.ZIndex = 50;
            u70.Visible = false;
            u70.Parent = u65;
        else
            u70 = u1.Sliced(u65, "Select", u1.CHROME.select, u1.TILE_SLICE, 50);
            local v72 = u66 ~= "raised" and 0 or u1.BTN_SHADOW;
            u70.Size = UDim2.new(1, -v72, 1, -v72);
            u70.Visible = false;
        end;
    end;

    local u73 = u68.active == true;
    local u74 = false;
    local u75 = false;
    local u76 = false;
    local u77 = tint;
    local u78 = {};

    local function refresh() -- Line: 534
        -- upvalues: u66 (copy), u77 (ref), u1 (ref), u76 (ref), InventoryChrome (ref), u74 (ref), u75 (ref), u69 (copy), TweenService (ref), u71 (ref), u70 (ref), u73 (ref)
        if u66 == "panel" then
            return;
        end;

        local v79 = u77;

        if u66 == "raised" and (u77 == u1.KEY_TINT or u77 == u1.KEY_TINT_ON) then
            if u76 then
                v79 = InventoryChrome.ButtonColors.Pressed;
            elseif u74 or u75 then
                v79 = InventoryChrome.ButtonColors.Hover;
            else
                v79 = u77;
            end;
        elseif (u74 or u75) and u77 ~= InventoryChrome.ButtonColors.Disabled then
            v79 = u77:Lerp(u1.WHITE, 0.08);
        end;

        if u1.Moving() and u69 then
            TweenService:Create(u71, u1.T_HOVER, {
                ImageColor3 = v79
            }):Play();
        else
            u71.ImageColor3 = v79;
        end;

        if u70 then
            u70.Visible = u73 or u75;
        end;
    end;

    local function setPressed(p80: boolean) -- Line: 550
        -- upvalues: u66 (copy), u68 (copy), u76 (ref), refresh (copy), u71 (ref), AssetImages (ref), u1 (ref), u65 (copy), u70 (ref), u78 (copy)
        if u66 ~= "raised" or (u68.press == false or u76 == p80) then
            return;
        end;

        u76 = p80;
        refresh();
        local v81;

        if p80 then
            v81 = u1.CHROME.btnDown;
        else
            v81 = u1.CHROME.btn;
        end;

        u71.Image = AssetImages.Get(v81);

        for _, child in ipairs(u65:GetChildren()) do
            if child:IsA("GuiObject") and (child ~= u71 and (child ~= u70 and child.Name ~= "Skin")) then
                if p80 then
                    u78[child] = child.Position;
                    child.Position = child.Position + UDim2.fromOffset(0, u1.BTN_LIP);
                elseif u78[child] then
                    child.Position = u78[child];
                end;
            end;
        end;

        if not p80 then
            table.clear(u78);
        end;
    end;

    if u69 then
        u65.AutoButtonColor = false;
        u65.SelectionImageObject = Frame;
        u65.MouseEnter:Connect(function() -- Line: 572
            -- upvalues: u74 (ref), refresh (copy), u68 (copy)
            u74 = true;
            refresh();

            if u68.hoverFn then
                u68.hoverFn();
            end;
        end);
        u65.MouseLeave:Connect(function() -- Line: 577
            -- upvalues: u74 (ref), u76 (ref), setPressed (copy), refresh (copy)
            u74 = false;

            if u76 then
                setPressed(false);

                return;
            end;

            refresh();
        end);
        u65.SelectionGained:Connect(function() -- Line: 581
            -- upvalues: u75 (ref), refresh (copy), u68 (copy)
            u75 = true;
            refresh();

            if u68.hoverFn then
                u68.hoverFn();
            end;
        end);
        u65.SelectionLost:Connect(function() -- Line: 586
            -- upvalues: u75 (ref), refresh (copy)
            u75 = false;
            refresh();
        end);
        u65.InputBegan:Connect(function(p82) -- Line: 590
            -- upvalues: setPressed (copy)
            local UserInputType = p82.UserInputType;

            if UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.Touch or p82.KeyCode == Enum.KeyCode.ButtonA) then
                setPressed(true);
            end;
        end);
        u65.InputEnded:Connect(function(p83) -- Line: 597
            -- upvalues: setPressed (copy)
            local UserInputType = p83.UserInputType;

            if UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.Touch or p83.KeyCode == Enum.KeyCode.ButtonA) then
                setPressed(false);
            end;
        end);
    end;

    refresh();

    return {
        skin = u71,
        select = u70,

        setActive = function(p84: boolean) -- Line: 610, Name: setActive
            -- upvalues: u73 (ref), refresh (copy)
            u73 = p84;
            refresh();
        end,

        setTint = function(p85) -- Line: 614, Name: setTint
            -- upvalues: u77 (ref), refresh (copy)
            u77 = p85;
            refresh();
        end
    };
end;

function u1.TextShadow(p86: userdata) -- Line: 622
    -- upvalues: InventoryChrome (copy)
    return InventoryChrome.Shadow(p86);
end;

function u1.Scrim(p87: userdata, p88: string, p89: number?, p90: number?, p91: number?) -- Line: 629
    -- upvalues: u1 (copy)
    local v92 = u1.Blank(p87, p88, p91 or 5);
    u1.Chrome(v92, "panel");

    return v92;
end;

u1.Panel = u1.Scrim;

function u1.Slot(p93: userdata, p94: string, p95, p96: number?) -- Line: 638
    -- upvalues: u1 (copy)
    local v97 = u1.Blank(p93, p94, p96 or 7);
    u1.Chrome(v97, "tile", {
        tint = p95
    });

    return v97;
end;

function u1.Label(p98: userdata, p99: string, p100: string, p101, p102: number?, p103: boolean?, p104: number?) -- Line: 645
    -- upvalues: u1 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p99;
    TextLabel.BackgroundTransparency = 1;
    local v105;

    if p103 then
        v105 = u1.FONT_BOLD;
    else
        v105 = u1.FONT_BODY;
    end;

    TextLabel.FontFace = v105;
    TextLabel.Text = p100;
    TextLabel.TextColor3 = p101 or u1.TEXT;
    TextLabel.TextSize = p102 or 14;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = p104 or 8;
    TextLabel.Parent = p98;

    return TextLabel;
end;

function u1.Wrapped(p106: userdata, p107: string, p108: string, p109, p110: number?, p111: boolean?, p112: number?) -- Line: 660
    -- upvalues: u1 (copy)
    local v113 = u1.Label(p106, p107, p108, p109, p110, p111, p112);
    v113.TextWrapped = true;
    v113.TextTruncate = Enum.TextTruncate.None;
    v113.TextYAlignment = Enum.TextYAlignment.Top;

    return v113;
end;

function u1.Scroller(p114: userdata, p115: string, p116: boolean?, p117: number?) -- Line: 668
    -- upvalues: u1 (copy)
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = p115;
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = p116 and 0 or 4;
    ScrollingFrame.ScrollBarImageColor3 = u1.LINE;
    ScrollingFrame.ScrollBarImageTransparency = 0.45;
    ScrollingFrame.CanvasSize = UDim2.new();

    if p116 then
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X;
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.X;
    else
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    end;

    ScrollingFrame.ZIndex = p117 or 6;
    ScrollingFrame.Parent = p114;

    return ScrollingFrame;
end;

function u1.Pop(p118: userdata, p119: number?) -- Line: 689
    -- upvalues: u1 (copy), GameConsole (copy)
    if u1.Moving() then
        GameConsole.ScaleTo(p118, 1, u1.T_POP, p119 or 0.88);
    end;
end;

function u1.SheetCell(p120: userdata, p121: string, p122: number, p123: number, p124: number, p125: number?, p126: number?) -- Line: 697
    -- upvalues: AssetImages (copy)
    local v127 = p125 or 32;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Sprite";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(p121);
    ImageLabel.ImageRectOffset = Vector2.new(p122 * v127, p123 * v127);
    ImageLabel.ImageRectSize = Vector2.new(v127, v127);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p124, p124);
    ImageLabel.ZIndex = p126 or 9;
    ImageLabel.Parent = p120;

    return ImageLabel;
end;

function u1.UiIcon(p128: userdata, p129: number, p130: number, p131: number, p132: number?) -- Line: 713
    -- upvalues: u1 (copy)
    return u1.SheetCell(p128, u1.UI_SHEET, p129, p130, p131, 32, p132);
end;

function u1.V3Icon(p133: userdata, p134: string, p135: number, p136: number?) -- Line: 717
    -- upvalues: u1 (copy)
    local v137 = u1.V3_CELLS[p134] or { 0, 0 };
    local v138 = u1.SheetCell(p133, u1.V3_SHEET, v137[1], v137[2], p135, 32, p136);
    v138.Name = "V3_" .. p134;

    return v138;
end;

function u1.MatIcon(p139: userdata, p140: number, p141: number, p142: number?) -- Line: 724
    -- upvalues: u1 (copy)
    local v143 = u1.MAT_CELLS[p140] or { 0, 0 };
    local v144 = u1.SheetCell(p139, u1.MAT_SHEETS[p140] or u1.MAT_SHEET, v143[1], v143[2], p141, 32, p142);
    v144.Name = "Mat_" .. tostring(p140);

    return v144;
end;

function u1.OrbitRing(p145: userdata, p146: number, p147: number?) -- Line: 732
    -- upvalues: AssetImages (copy), u1 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "OrbitRing";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(u1.ORBIT_RING);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p146, p146);
    ImageLabel.ZIndex = p147 or 5;
    ImageLabel.Parent = p145;

    return ImageLabel;
end;

function u1.CharmSprite(p148: userdata, p149: number, p150: number, p151: number, p152: number?) -- Line: 745
    -- upvalues: StarlightCharmsConfig (copy), AssetImages (copy)
    local v153 = StarlightCharmsConfig.Get(p149);
    local v154 = not v153 and 0 or v153.col;
    local v155 = not v153 and 0 or v153.row;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "CharmCard_" .. tostring(p149);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(StarlightCharmsConfig.SHEET);
    ImageLabel.ImageRectOffset = Vector2.new(v154 * StarlightCharmsConfig.CELL_W, v155 * StarlightCharmsConfig.CELL_H);
    ImageLabel.ImageRectSize = Vector2.new(StarlightCharmsConfig.CELL_W, StarlightCharmsConfig.CELL_H);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p150, p151);
    ImageLabel.ZIndex = p152 or 8;
    ImageLabel.Parent = p148;

    return ImageLabel;
end;

function u1.ArtifactSprite(p156: userdata, p157: table, p158: number, p159: number?) -- Line: 763
    -- upvalues: PetUiKit (copy)
    local v160 = PetUiKit.ArtifactSprite(p156, p157, p158);
    v160.ZIndex = p159 or 8;

    return v160;
end;

function u1.PetIcon(p161: userdata, p162: string, p163: number, p164: number?) -- Line: 769
    -- upvalues: PetUiKit (copy)
    local v165 = PetUiKit.PetIcon(p161, p162, p163);

    if v165 and p164 then
        v165.ZIndex = p164;
    end;

    return v165;
end;

function u1.ItemIcon(p166: userdata, p167: number, p168: number, p169: number?) -- Line: 775
    -- upvalues: PetUiKit (copy)
    local v170 = PetUiKit.Icon(p166, p167, p168);
    local v171 = p169 or 8;
    v170.ZIndex = v171;

    for _, descendant in ipairs(v170:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = v171;
        end;
    end;

    return v170;
end;

function u1.PetSprite(p172: userdata, p173: number, p174: number, p175: table, p176: number?) -- Line: 785
    -- upvalues: PetUiKit (copy)
    local v177, v178 = PetUiKit.PetSprite(p172, p173, p174);
    local v179 = p176 or 8;
    v177.ZIndex = v179;

    for _, descendant in ipairs(v177:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = v179;
        end;
    end;

    if v178 then
        table.insert(p175, v178);
    end;

    return v177;
end;

function u1.AbilityIcon(p180: userdata, p181: string, p182: number, p183: number?) -- Line: 796
    -- upvalues: BattleHudSprites (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "AbilityIcon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromOffset(p182, p182);
    ImageLabel.ZIndex = p183 or 9;
    BattleHudSprites.Apply(ImageLabel, BattleHudSprites.ABILITY[p181]);
    ImageLabel.Parent = p180;

    return ImageLabel;
end;

function u1.ElementChip(p184: userdata, p185: string, p186: number, p187: number?) -- Line: 807
    -- upvalues: PetUiKit (copy)
    local v188 = PetUiKit.ElementChip(p184, p185, p186);
    local v189 = p187 or 8;
    v188.ZIndex = v189;

    for _, descendant in ipairs(v188:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = v189 + 1;
        end;
    end;

    return v188;
end;

function u1.Button(p190: userdata, p191: string, p192: string, p193: string?, p194: number?, p195: function?, p196: number?) -- Line: 820
    -- upvalues: u1 (copy), InventoryChrome (copy), u55 (copy)
    local v197 = p193 or "dark";
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p191;
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Text = "";
    TextButton.Selectable = true;
    TextButton.ZIndex = 7;
    TextButton.Parent = p190;
    local v198 = u1.Label(TextButton, "Label", p192, InventoryChrome.ButtonColors.Text, p194 or 14, true, 9);
    v198.TextXAlignment = Enum.TextXAlignment.Center;
    v198.Position = UDim2.fromOffset(8, 0);
    v198.Size = UDim2.new(1, -(16 + u1.BTN_SHADOW), 1, -(u1.BTN_SHADOW + u1.BTN_LIP));
    InventoryChrome.Shadow(v198);
    u1.Chrome(TextButton, "raised", {
        tint = u55[v197],
        hoverFn = p195,
        press = v197 ~= "disabled"
    });

    return TextButton, v198;
end;

function u1.FaceCenter(p199: number, p200: number) -- Line: 853
    -- upvalues: u1 (copy)
    return Vector2.new(math.round((p199 - u1.BTN_SHADOW) / 2), (math.round((p200 - u1.BTN_SHADOW - u1.BTN_LIP) / 2)));
end;

function u1.IconButton(p201: userdata, p202: string, p203: number, p204: boolean?, p205: boolean?, p206: function?, p207: number?) -- Line: 859
    -- upvalues: u1 (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p202;
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Text = "";
    TextButton.Selectable = true;
    TextButton.Size = UDim2.fromOffset(p203, p203);
    TextButton.ZIndex = p207 or 8;
    TextButton.Parent = p201;
    local Chrome = u1.Chrome;
    local v208 = {
        active = p204
    };
    local v209;

    if p204 then
        v209 = u1.KEY_TINT_ON;
    else
        v209 = u1.KEY_TINT;
    end;

    v208.tint = v209;
    v208.hoverFn = p206;
    Chrome(TextButton, p205 and "ring" or "raised", v208);

    return TextButton;
end;

function u1.ProgressBar(p210: userdata, p211: number, p212: number, p213: number, p214: number, p215: number, p216: number?, p217) -- Line: 887
    -- upvalues: u1 (copy), TweenService (copy)
    local math_max_ret = math.max(12, p214);
    local v218 = u1.Blank(p210, "ProgressTrack", 7);
    v218.Position = UDim2.fromOffset(p211, p212 - math.floor((math_max_ret - p214) / 2));
    v218.Size = UDim2.fromOffset(math.max(16, p213), math_max_ret);
    u1.Chrome(v218, "tile", {
        tint = u1.SLOT_TINT
    }).skin.SliceScale = 1;
    local v219 = u1.Blank(v218, "Inner", 8);
    v219.Position = UDim2.fromOffset(3, 3);
    v219.Size = UDim2.new(1, -6, 1, -6);
    v219.ClipsDescendants = true;
    local math_clamp_ret = math.clamp(p215, 0, 1);
    local v220;

    if p216 == nil then
        v220 = false;
    else
        v220 = u1.Moving() and math.abs(p216 - math_clamp_ret) > 0.001;
    end;

    local v221 = u1.Solid(v219, "Fill", p217 or u1.LIME, 0, 8);
    local UDim2_fromScale = UDim2.fromScale;
    local v222;

    if v220 then
        v222 = math.clamp(p216, 0, 1);
    else
        v222 = math_clamp_ret;
    end;

    v221.Size = UDim2_fromScale(v222, 1);
    u1.Solid(v221, "Shine", u1.WHITE, 0.55, 9).Size = UDim2.new(1, 0, 0, 2);

    if v220 then
        TweenService:Create(v221, u1.T_FILL, {
            Size = UDim2.fromScale(math_clamp_ret, 1)
        }):Play();
    end;

    return v218;
end;

function u1.StatRow(p223: userdata, p224: string, p225: string?, p226: string, p227: string, p228: string?, p229: number, p230: number, p231: number, p232: number, p233: boolean?, p234: boolean?, p235: number?) -- Line: 923
    -- upvalues: u1 (copy)
    local v236 = u1.Blank(p223, p224, p235 or 8);
    v236.Position = UDim2.fromOffset(0, p229);
    v236.Size = UDim2.fromOffset(p230, p231);

    if p233 then
        u1.Slot(v236, "Highlight", u1.KEY_TINT_GOLD, p235 or 8).Size = UDim2.fromScale(1, 1);
    end;

    local v237 = p233 and 10 or 2;

    if p225 then
        local v238 = u1.PetIcon(v236, p225, 16, (p235 or 8) + 1);

        if v238 then
            v238.Position = UDim2.fromOffset(v237, (math.round((p231 - 16) / 2)));

            if p234 then
                v238.ImageTransparency = 0.45;
            end;

            v237 = v237 + 22;
        end;
    end;

    local v239;

    if p233 then
        v239 = u1.GOLD;
    elseif p234 then
        v239 = u1.DIM;
    else
        v239 = u1.MUTED;
    end;

    local v240;

    if p233 then
        v240 = u1.GOLD;
    elseif p234 then
        v240 = u1.DIM;
    else
        v240 = u1.TEXT;
    end;

    local v241 = u1.Label(v236, "Name", p226, v239, p232, p233 == true, (p235 or 8) + 1);
    v241.Position = UDim2.fromOffset(v237, 0);
    v241.Size = UDim2.new(0.58, -v237, 1, 0);
    local v242 = p233 and 10 or 2;

    if not p228 or p228 == "" then
        local v243 = u1.Label(v236, "Value", p227, v240, p232, true, (p235 or 8) + 1);
        v243.TextXAlignment = Enum.TextXAlignment.Right;
        v243.Position = UDim2.new(0.55, 0, 0, 0);
        v243.Size = UDim2.new(0.45, -v242, 1, 0);

        return v236;
    end;

    local v244 = math.round(#p228 * (p232 * 0.56)) + 6;
    local math_max_ret = math.max(46, v244);
    local v245 = u1.Label(v236, "Extra", p228, u1.LIME, math.max(11, p232 - 2), true, (p235 or 8) + 1);
    v245.TextXAlignment = Enum.TextXAlignment.Right;
    v245.Position = UDim2.new(1, -(math_max_ret + v242), 0, 0);
    v245.Size = UDim2.new(0, math_max_ret, 1, 0);
    local v246 = u1.Label(v236, "Value", p227, v240, p232, true, (p235 or 8) + 1);
    v246.TextXAlignment = Enum.TextXAlignment.Right;
    v246.Position = UDim2.new(0.52, 0, 0, 0);
    v246.Size = UDim2.new(0.48, -(math_max_ret + v242 + 4), 1, 0);

    return v236;
end;

function u1.MaterialRow(p247: userdata, p248: string, p249: table, p250: number, p251: number, p252: number, p253: number?) -- Line: 988
    -- upvalues: u1 (copy)
    local v254 = u1.Blank(p247, p248, p253 or 8);
    v254.Position = UDim2.fromOffset(0, p250);
    v254.Size = UDim2.fromOffset(p251, 46);

    if #p249 == 0 then
        return v254, 0;
    end;

    local math_floor_ret = math.floor((p251 - (#p249 - 1) * 6) / #p249);

    for i, v in ipairs(p249) do
        local v255 = v.need == nil and true or v.have >= v.need;
        local Slot = u1.Slot;
        local v256;

        if v255 then
            v256 = u1.SLOT_TINT;
        else
            v256 = Color3.fromRGB(120, 52, 58);
        end;

        local v257 = Slot(v254, "Mat_" .. i, v256, p253 or 8);
        v257.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + 6), 0);
        v257.Size = UDim2.fromOffset(math_floor_ret, 46);
        local v258 = u1.MatIcon(v257, v.id, 28, (p253 or 8) + 1);
        v258.AnchorPoint = Vector2.new(0, 0.5);
        v258.Position = UDim2.new(0, 7, 0.5, 0);
        local v259 = u1.Label(v257, "Name", v.label, u1.MUTED, math.max(10, p252 - 3), false, (p253 or 8) + 1);
        v259.Position = UDim2.fromOffset(41, 5);
        v259.Size = UDim2.new(1, -47, 0, 15);
        local v260;

        if v.need then
            v260 = string.format("%s / %s", u1.Commas(v.have), u1.Commas(v.need));
        else
            v260 = u1.Commas(v.have);
        end;

        local v261;

        if v255 then
            v261 = u1.TEXT;
        else
            v261 = u1.SHORT;
        end;

        local v262 = u1.Label(v257, "Count", v260, v261, math.max(12, p252 - 1), true, (p253 or 8) + 1);
        v262.Position = UDim2.fromOffset(41, 22);
        v262.Size = UDim2.new(1, -47, 0, 18);
    end;

    return v254, 46;
end;

function u1.PlayClick() -- Line: 1020
    -- upvalues: GameAudio (copy)
    GameAudio.Play("Click");
end;

return u1;