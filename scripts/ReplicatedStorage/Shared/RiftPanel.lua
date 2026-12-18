-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local EnemyBestiary = require(script_Parent.EnemyBestiary);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PetUiKit = require(script_Parent.PetUiKit);
local PetSprites = require(script_Parent.PetSprites);
local RiftBlessings = require(script_Parent.RiftBlessings);
local RiftConfig = require(script_Parent.RiftConfig);
local RiftRankConfig = require(script_Parent.RiftRankConfig);
local RiftRankedView = require(script_Parent.RiftRankedView);
local StarlightCharmsConfig = require(script_Parent.StarlightCharmsConfig);
local StarlightChrome = require(script_Parent.StarlightChrome);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret3 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret4 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret5 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret6 = Color3.fromRGB(92, 166, 196);
local Color3_fromRGB_ret7 = Color3.fromRGB(120, 203, 232);
local Color3_fromRGB_ret8 = Color3.fromRGB(40, 88, 112);
local Color3_fromRGB_ret9 = Color3.fromRGB(35, 90, 122);
local Color3_fromRGB_ret10 = Color3.fromRGB(13, 30, 44);
local Color3_fromRGB_ret11 = Color3.fromRGB(62, 45, 18);
local Color3_fromRGB_ret12 = Color3.fromRGB(56, 92, 108);
local Color3_fromRGB_ret13 = Color3.fromRGB(255, 208, 110);
local Color3_fromRGB_ret14 = Color3.fromRGB(126, 50, 60);
local Color3_fromRGB_ret15 = Color3.fromRGB(44, 112, 138);
local Color3_fromRGB_ret16 = Color3.fromRGB(255, 168, 156);
local Color3_fromRGB_ret17 = Color3.fromRGB(84, 204, 140);
local Color3_fromRGB_ret18 = Color3.fromRGB(228, 86, 72);
local Color3_fromRGB_ret19 = Color3.fromRGB(142, 224, 255);
local Color3_fromRGB_ret20 = Color3.fromRGB(8, 18, 26);
local Color3_fromRGB_ret21 = Color3.fromRGB(150, 190, 206);
local Color3_fromRGB_ret22 = Color3.fromRGB(56, 146, 178);
local u2 = {
    ember = Color3.fromRGB(235, 96, 58),
    fault = Color3.fromRGB(214, 162, 68),
    bastion = Color3.fromRGB(116, 190, 230),
    bloom = Color3.fromRGB(96, 204, 150),
    chime = Color3.fromRGB(186, 150, 240)
};
local u3 = {
    ember = Color3.fromRGB(255, 140, 110),
    fault = u2.fault,
    bastion = u2.bastion,
    bloom = u2.bloom,
    chime = u2.chime
};
local u4 = { Color3.fromRGB(120, 180, 255), Color3.fromRGB(190, 140, 255), Color3.fromRGB(255, 208, 110) };
local u5 = {
    ember = { { { 0, 4 }, { 0, 1 }, { 2, 3 }, { 4, 1 }, { 4, 4 } }, { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 5, 1 } } },
    fault = { { { 1, 0 }, { 3, 1 }, { 1, 2 }, { 3, 3 }, { 2, 4 } }, { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 } } },
    bastion = { { { 0, 0 }, { 4, 0 }, { 4, 2 }, { 2, 4 }, { 0, 2 } }, { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 5, 1 } } },
    bloom = { { { 2, 2 }, { 2, 0 }, { 4, 2 }, { 2, 4 }, { 0, 2 } }, { { 1, 2 }, { 1, 3 }, { 1, 4 }, { 1, 5 } } },
    chime = { { { 0, 0 }, { 4, 0 }, { 1, 3 }, { 2, 4 }, { 3, 2 } }, { { 1, 2 }, { 1, 3 }, { 1, 4 }, { 2, 5 } } }
};
local u6 = {
    combat = -18005,
    elite = -18104,
    mystery = 120,
    treasure = 596,
    rest = 1048
};
local u7 = {
    Fire = PetBattleConfig.UI_RECTS.EL_FIRE,
    Water = PetBattleConfig.UI_RECTS.EL_WATER,
    Earth = PetBattleConfig.UI_RECTS.EL_EARTH,
    Air = PetBattleConfig.UI_RECTS.EL_AIR
};

local function moving() -- Line: 104
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function blank(p8: userdata, p9: string, p10: number?) -- Line: 108
    local Frame = Instance.new("Frame");
    Frame.Name = p9;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p10 or 5;
    Frame.Parent = p8;

    return Frame;
end;

local function solid(p11: userdata, p12: string, p13, p14: number?) -- Line: 118
    local Frame = Instance.new("Frame");
    Frame.Name = p12;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p14 or 5;
    Frame.Parent = p11;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p13;

    return Frame;
end;

local function label(p15: userdata, p16: string, p17: string, p18: number, p19, p20: any, p21: boolean?) -- Line: 125
    -- upvalues: FONT_MEDIUM (copy), FONT_SEMI (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p16;
    TextLabel.BackgroundTransparency = 1;
    local v22;

    if p20 == true then
        v22 = FONT_MEDIUM;
    elseif p20 == "semi" then
        v22 = FONT_SEMI;
    else
        v22 = FONT;
    end;

    TextLabel.FontFace = v22;
    TextLabel.Text = p17;
    TextLabel.TextSize = p18;
    TextLabel.TextColor3 = p19;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.ZIndex = 6;
    TextLabel.Parent = p15;

    if p21 == nil then
        if p20 == true then
            p21 = false;
        else
            p21 = p20 ~= "semi";
        end;
    end;

    if p21 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function box(p23: userdata, p24: string, p25, p26: number?, p27: string?) -- Line: 144
    -- upvalues: GameConsole (copy)
    local v28 = GameConsole.Box(p27 or "ImageLabel", p23, p24, p25, p26 or 0);
    v28.ZIndex = 4;
    local ChatFill = v28:FindFirstChild("ChatFill");

    if ChatFill and ChatFill:IsA("GuiObject") then
        ChatFill.ZIndex = 4;
    end;

    return v28;
end;

local function pixelButton(p29: userdata, p30: string, p31: string, p32, p33: number) -- Line: 152
    -- upvalues: GameConsole (copy), FONT_SEMI (copy)
    local v34, v35 = GameConsole.PixelButton(p29, p30, p32);
    v34.Selectable = true;
    v34.ZIndex = 6;
    v35.ZIndex = 7;
    v35.FontFace = FONT_SEMI;
    v35.Text = p31;
    v35.TextSize = p33;

    return v34, v35;
end;

local function itemIcon(p36: userdata, p37: number, p38: number) -- Line: 163
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 6;
    Frame.Parent = p36;
    Frame.Size = UDim2.fromOffset(p38, p38);
    local v39 = ItemAtlas[p37];

    if v39 then
        ItemIcon.Draw(Frame, v39, UDim2.fromScale(1, 1));
    end;

    for _, descendant in ipairs(Frame:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = 6;
        end;
    end;

    return Frame;
end;

local function enemyIcon(p40: userdata, p41: number, p42: number) -- Line: 175
    -- upvalues: PetSprites (copy), AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Enemy";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p42, p42);
    ImageLabel.ZIndex = 6;
    local v43 = PetSprites[p41];

    if v43 then
        v43 = v43.big;
    end;

    if v43 then
        local v44 = v43.cellSize or 64;
        ImageLabel.Image = AssetImages.Get(v43.sheet);
        ImageLabel.ImageRectOffset = Vector2.new(v43.idle.x + v44, v43.idle.y);
        ImageLabel.ImageRectSize = Vector2.new(-v44, v44);
    end;

    ImageLabel.Parent = p40;

    return ImageLabel;
end;

local function roomIcon(p45: userdata, p46: string, p47: string?, p48: number) -- Line: 195
    -- upvalues: EnemyBestiary (copy), enemyIcon (copy), u6 (copy), itemIcon (copy)
    if p46 == "boss" then
        local v49 = EnemyBestiary.Get(p47 or "");

        return enemyIcon(p45, not v49 and 18201 or v49.id, p48);
    end;

    local v50 = u6[p46] or 120;

    if v50 < 0 then
        return enemyIcon(p45, -v50, p48);
    end;

    return itemIcon(p45, v50, p48);
end;

local function elementIcon(p51: userdata, p52: string, p53: number) -- Line: 205
    -- upvalues: PetUiKit (copy), u7 (copy), PetBattleConfig (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Element";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p53, p53);
    ImageLabel.ZIndex = 6;
    local v54 = not PetUiKit.ApplyIcon(ImageLabel, p52) and u7[p52];

    if v54 then
        ImageLabel.Image = PetBattleConfig.UI_SHEET;
        ImageLabel.ImageRectOffset = Vector2.new(v54.x, v54.y);
        ImageLabel.ImageRectSize = Vector2.new(v54.w, v54.h);
    end;

    ImageLabel.Parent = p51;

    return ImageLabel;
end;

local function line(p55: userdata, p56: number, p57: number, p58: number, p59: number, p60, p61: number, p62: number) -- Line: 224
    local v63 = p58 - p56;
    local v64 = p59 - p57;
    local math_sqrt_ret = math.sqrt(v63 * v63 + v64 * v64);
    local Frame = Instance.new("Frame");
    Frame.Name = "Line";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p62 or 5;
    Frame.Parent = p55;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p60;
    Frame.Position = UDim2.fromOffset(math.round((p56 + p58) / 2 - math_sqrt_ret / 2), (math.round((p57 + p59) / 2 - p61 / 2)));
    Frame.Size = UDim2.fromOffset(math.round(math_sqrt_ret), p61);
    local math_atan2_ret = math.atan2(v64, v63);
    Frame.Rotation = math.deg(math_atan2_ret);

    return Frame;
end;

local function mark(p65: userdata, p66: string?, p67: number, p68) -- Line: 235
    -- upvalues: u5 (copy), u2 (copy), Color3_new_ret (copy), line (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Mark";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 6;
    Frame.Parent = p65;
    Frame.Size = UDim2.fromOffset(p67, p67);
    local v69 = u5[p66 or ""];

    if not v69 then
        return Frame;
    end;

    local v70 = p68 or (u2[p66] or Color3_new_ret);
    local v71 = (p67 - 4) / 4;
    local v72 = {};

    for i, v in ipairs(v69[1]) do
        v72[i] = { v[1] * v71 + 2, v[2] * v71 + 2 };
    end;

    for _, v in ipairs(v69[2]) do
        local v73 = v72[v[1]];
        local v74 = v72[v[2]];
        local v75 = v73[1];
        local v76 = v73[2];
        local v77 = v74[1];
        local v78 = v74[2];
        local math_floor_ret = math.floor(p67 / 14);
        line(Frame, v75, v76, v77, v78, v70, math.max(1, math_floor_ret), 6);
    end;

    local math_floor_ret = math.floor(p67 / 6);
    local math_max_ret = math.max(3, math_floor_ret);

    for _, v in ipairs(v72) do
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Dot";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 7;
        Frame2.Parent = Frame;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = v70;
        Frame2.Position = UDim2.fromOffset(math.round(v[1] - math_max_ret / 2), (math.round(v[2] - math_max_ret / 2)));
        Frame2.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
    end;

    return Frame;
end;

local function pop(p79: userdata, p80: number?) -- Line: 257
    -- upvalues: GuiService (copy), TweenService (copy)
    if GuiService.ReducedMotionEnabled then
        return;
    end;

    local v81 = p79:FindFirstChildOfClass("UIScale") or Instance.new("UIScale");
    v81.Parent = p79;
    v81.Scale = p80 or 1.25;
    TweenService:Create(v81, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
end;

local function familyName(p82: string?) -- Line: 265
    -- upvalues: RiftBlessings (copy)
    local v83 = RiftBlessings.Family(p82);

    return not v83 and "" or v83.name;
end;

local function span(p84: number) -- Line: 271
    local math_floor_ret = math.floor(p84);
    local math_max_ret = math.max(0, math_floor_ret);
    local v85 = math_max_ret // 86400;
    local v86 = math_max_ret % 86400 // 3600;

    if v85 > 0 then
        return string.format("%dd %dh", v85, v86);
    end;

    local v87 = math_max_ret % 3600 // 60;

    if v86 > 0 then
        return string.format("%dh %dm", v86, v87);
    end;

    return string.format("%d:%02d", v87, math_max_ret % 60);
end;

local u88 = nil;

function v1.Get(u89: userdata, u90: userdata) -- Line: 282
    -- upvalues: u88 (ref), Color3_new_ret (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret2 (copy), GameConsole (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret4 (copy), FONT_SEMI (copy), Color3_fromRGB_ret5 (copy), RiftRankedView (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret14 (copy), ReplicatedStorage (copy), Color3_fromRGB_ret15 (copy), RiftRankConfig (copy), DialogMotion (copy), GuiService (copy), RiftConfig (copy), line (copy), Color3_fromRGB_ret21 (copy), pop (copy), roomIcon (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret18 (copy), Color3_fromRGB_ret17 (copy), mark (copy), itemIcon (copy), Color3_fromRGB_ret19 (copy), RiftBlessings (copy), u3 (copy), GameAudio (copy), EnemyBestiary (copy), enemyIcon (copy), elementIcon (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret12 (copy), u4 (copy), u2 (copy), Color3_fromRGB_ret22 (copy), TweenService (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), span (copy), ItemAtlas (copy), StarlightCharmsConfig (copy), label (copy), u6 (copy), StarlightChrome (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret16 (copy), RunService (copy), UserInputService (copy)
    if u88 then
        return u88;
    end;

    local u91 = {};
    u88 = u91;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "StarlightRift";
    ScreenGui.DisplayOrder = 16;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u89;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 1;
    Frame.Parent = ScreenGui;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_new_ret;
    Frame.BackgroundTransparency = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 12, 38)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(16, 26, 62)), ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 34, 46)) });
    UIGradient.Parent = Frame;
    local Random_new_ret = Random.new(1127);
    local u92 = {};

    for i = 1, 70 do
        local v93 = i % 9 == 0 and 4 or (i % 3 == 0 and 3 or 2);
        local v94;

        if i % 4 == 0 then
            v94 = Color3_fromRGB_ret13;
        else
            v94 = Color3.fromRGB(200, 226, 255);
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Star";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 1;
        Frame2.Parent = Frame;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = v94;
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Position = UDim2.fromScale(Random_new_ret:NextNumber(), Random_new_ret:NextNumber());
        Frame2.Size = UDim2.fromOffset(v93, v93);
        local v95 = Random_new_ret:NextNumber(0.15, 0.6);
        Frame2.BackgroundTransparency = v95;
        local v96 = {
            f = Frame2,
            base = v95,
            speed = Random_new_ret:NextNumber(0.6, 2.2),
            phase = Random_new_ret:NextNumber(0, 6)
        };
        table.insert(u92, v96);
        local _ = i;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Constellations";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    Frame2.Size = UDim2.fromScale(1, 1);

    local function constellation(p97: table) -- Line: 326
        -- upvalues: Frame2 (copy)
        local v98 = {};

        for _, v in ipairs(p97) do
            local Color3_fromRGB_ret23 = Color3.fromRGB(220, 236, 255);
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Point";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.ZIndex = 1;
            Frame3.Parent = Frame2;
            Frame3.BackgroundTransparency = 0;
            Frame3.BackgroundColor3 = Color3_fromRGB_ret23;
            Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame3.Position = UDim2.fromScale(v[1], v[2]);
            Frame3.Size = UDim2.fromOffset(4, 4);
            Frame3.BackgroundTransparency = 0.35;
            table.insert(v98, Vector2.new(v[1], v[2]));
        end;

        for i = 1, #v98 - 1 do
            local v99 = v98[i];
            local v100 = v98[i + 1];
            local Color3_fromRGB_ret23 = Color3.fromRGB(150, 190, 230);
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Line";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.ZIndex = 1;
            Frame3.Parent = Frame2;
            Frame3.BackgroundTransparency = 0;
            Frame3.BackgroundColor3 = Color3_fromRGB_ret23;
            Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame3.BackgroundTransparency = 0.78;
            Frame3:SetAttribute("A", v99);
            Frame3:SetAttribute("B", v100);
            local _ = i;
        end;
    end;

    constellation({ { 0.06, 0.18 }, { 0.13, 0.1 }, { 0.2, 0.16 }, { 0.26, 0.07 } });
    constellation({ { 0.8, 0.86 }, { 0.87, 0.78 }, { 0.93, 0.84 }, { 0.9, 0.94 } });
    constellation({ { 0.72, 0.08 }, { 0.78, 0.15 }, { 0.86, 0.11 } });

    local function placeLines() -- Line: 349
        -- upvalues: Frame (copy), Frame2 (copy)
        local AbsoluteSize = Frame.AbsoluteSize;

        for _, child in ipairs(Frame2:GetChildren()) do
            local Attribute = child:GetAttribute("A");
            local Attribute2 = child:GetAttribute("B");

            if child:IsA("Frame") and (typeof(Attribute) == "Vector2" and typeof(Attribute2) == "Vector2") then
                local Vector2_new_ret = Vector2.new(Attribute.X * AbsoluteSize.X, Attribute.Y * AbsoluteSize.Y);
                local Vector2_new_ret2 = Vector2.new(Attribute2.X * AbsoluteSize.X, Attribute2.Y * AbsoluteSize.Y);
                local v101 = (Vector2_new_ret + Vector2_new_ret2) / 2;
                child.Position = UDim2.fromOffset(v101.X, v101.Y);
                child.Size = UDim2.fromOffset((Vector2_new_ret2 - Vector2_new_ret).Magnitude, 2);
                local math_atan2_ret = math.atan2(Vector2_new_ret2.Y - Vector2_new_ret.Y, Vector2_new_ret2.X - Vector2_new_ret.X);
                child.Rotation = math.deg(math_atan2_ret);
            end;
        end;
    end;

    Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(placeLines);
    task.defer(placeLines);
    local u102 = GameConsole.Box("ImageLabel", Frame, "Panel", Color3_fromRGB_ret2, 0.3);
    u102.ZIndex = 4;
    local ChatFill = u102:FindFirstChild("ChatFill");

    if ChatFill and ChatFill:IsA("GuiObject") then
        ChatFill.ZIndex = 4;
    end;

    u102.AnchorPoint = Vector2.new(0.5, 0.5);
    u102.Active = true;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Starlight Rift";
    TextLabel.TextSize = 22;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.ZIndex = 6;
    TextLabel.Parent = u102;
    InventoryChrome.Shadow(TextLabel);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Subtitle";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_MEDIUM;
    TextLabel2.Text = "";
    TextLabel2.TextSize = 14;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel2.TextWrapped = true;
    TextLabel2.ZIndex = 6;
    TextLabel2.Parent = u102;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    local u103 = GameConsole.Box("ImageLabel", u102, "Motes", Color3_fromRGB_ret4, 0);
    u103.ZIndex = 4;
    local ChatFill2 = u103:FindFirstChild("ChatFill");

    if ChatFill2 and ChatFill2:IsA("GuiObject") then
        ChatFill2.ZIndex = 4;
    end;

    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Text";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_SEMI;
    TextLabel3.Text = "";
    TextLabel3.TextSize = 13;
    TextLabel3.TextColor3 = Color3_new_ret;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel3.TextWrapped = true;
    TextLabel3.ZIndex = 6;
    TextLabel3.Parent = u103;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
    local u104 = GameConsole.Box("ImageLabel", u102, "Points", Color3_fromRGB_ret4, 0);
    u104.ZIndex = 4;
    local ChatFill3 = u104:FindFirstChild("ChatFill");

    if ChatFill3 and ChatFill3:IsA("GuiObject") then
        ChatFill3.ZIndex = 4;
    end;

    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Text";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT_SEMI;
    TextLabel4.Text = "";
    TextLabel4.TextSize = 13;
    TextLabel4.TextColor3 = Color3_fromRGB_ret13;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel4.TextWrapped = true;
    TextLabel4.ZIndex = 6;
    TextLabel4.Parent = u104;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
    local u105, v106 = GameConsole.PixelButton(u102, "Close", Color3_fromRGB_ret5);
    u105.Selectable = true;
    u105.ZIndex = 6;
    v106.ZIndex = 7;
    v106.FontFace = FONT_SEMI;
    v106.Text = "X";
    v106.TextSize = 16;
    local u107 = {
        state = nil,
        asking = false,
        failed = false,
        askedAt = 0,
        fetchedAt = 0,
        subTab = "standing",
        boardMode = "global",
        notice = nil,
        noticeToken = 0,
        layoutSig = ""
    };
    local v108 = GameConsole.Box("ImageButton", u102, "RankChip", InventoryChrome.ButtonColors.Secondary, 0);
    v108.ZIndex = 4;
    local ChatFill4 = v108:FindFirstChild("ChatFill");

    if ChatFill4 and ChatFill4:IsA("GuiObject") then
        ChatFill4.ZIndex = 4;
    end;

    v108.Selectable = true;
    v108.ZIndex = 6;
    local ChatFill5 = v108:FindFirstChild("ChatFill");

    if ChatFill5 and ChatFill5:IsA("GuiObject") then
        ChatFill5.ZIndex = 6;
    end;

    GameConsole.Pressable(v108);
    local v109 = RiftRankedView.BadgeIcon(v108, 1, 24, 7);
    v109.Position = UDim2.fromOffset(10, 10);
    local Text = InventoryChrome.ButtonColors.Text;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Text";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT;
    TextLabel5.Text = "Stardust III · 0 RP";
    TextLabel5.TextSize = 13;
    TextLabel5.TextColor3 = Text;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel5.TextWrapped = true;
    TextLabel5.ZIndex = 6;
    TextLabel5.Parent = v108;
    TextLabel5.TextWrapped = false;
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel5.Position = UDim2.fromOffset(40, 0);
    TextLabel5.Size = UDim2.new(1, -48, 1, 0);
    TextLabel5.ZIndex = 7;
    local v110, v111 = GameConsole.PixelButton(u102, "GoStarlight", Color3_fromRGB_ret9);
    v110.Selectable = true;
    v110.ZIndex = 6;
    v111.ZIndex = 7;
    v111.FontFace = FONT_SEMI;
    v111.Text = "Go to Starlight";
    v111.TextSize = 13;
    v111.FontFace = FONT;
    u107.rankChip = v108;
    u107.rankBadge = v109;
    u107.rankText = TextLabel5;
    u107.hubBtn = v110;
    u107.hubCap = v111;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Path";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 5;
    Frame3.Parent = u102;
    local u112 = GameConsole.Box("ImageLabel", u102, "Side", Color3_fromRGB_ret3, 0.1);
    u112.ZIndex = 4;
    local ChatFill6 = u112:FindFirstChild("ChatFill");

    if ChatFill6 and ChatFill6:IsA("GuiObject") then
        ChatFill6.ZIndex = 4;
    end;

    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "List";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret5;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ZIndex = 5;
    ScrollingFrame.Parent = u112;
    local u113, u114 = GameConsole.PixelButton(u112, "Leave", Color3_fromRGB_ret5);
    u113.Selectable = true;
    u113.ZIndex = 6;
    u114.ZIndex = 7;
    u114.FontFace = FONT_SEMI;
    u114.Text = "Leave run";
    u114.TextSize = 14;
    local u115 = GameConsole.Box("ImageLabel", u102, "Room", Color3_fromRGB_ret3, 0.1);
    u115.ZIndex = 4;
    local ChatFill7 = u115:FindFirstChild("ChatFill");

    if ChatFill7 and ChatFill7:IsA("GuiObject") then
        ChatFill7.ZIndex = 4;
    end;

    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.Name = "Content";
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ScrollBarThickness = 5;
    ScrollingFrame2.ScrollBarImageColor3 = Color3_fromRGB_ret5;
    ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame2.ZIndex = 5;
    ScrollingFrame2.Parent = u115;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Team";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 5;
    Frame4.Parent = u102;
    local u116 = GameConsole.Box("ImageLabel", u102, "Blessings", Color3_fromRGB_ret3, 0);
    u116.ZIndex = 4;
    local ChatFill8 = u116:FindFirstChild("ChatFill");

    if ChatFill8 and ChatFill8:IsA("GuiObject") then
        ChatFill8.ZIndex = 4;
    end;

    u116.Visible = false;
    u116.ZIndex = 20;
    local ScrollingFrame3 = Instance.new("ScrollingFrame");
    ScrollingFrame3.Name = "List";
    ScrollingFrame3.BackgroundTransparency = 1;
    ScrollingFrame3.BorderSizePixel = 0;
    ScrollingFrame3.ScrollBarThickness = 5;
    ScrollingFrame3.ScrollBarImageColor3 = Color3_fromRGB_ret5;
    ScrollingFrame3.ZIndex = 21;
    ScrollingFrame3.Parent = u116;
    local u117 = GameConsole.Box("ImageLabel", u102, "Toast", Color3_fromRGB_ret14, 0);
    u117.ZIndex = 4;
    local ChatFill9 = u117:FindFirstChild("ChatFill");

    if ChatFill9 and ChatFill9:IsA("GuiObject") then
        ChatFill9.ZIndex = 4;
    end;

    u117.AnchorPoint = Vector2.new(0.5, 0);
    u117.Visible = false;
    u117.ZIndex = 30;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "Message";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = FONT_MEDIUM;
    TextLabel6.Text = "";
    TextLabel6.TextSize = 13;
    TextLabel6.TextColor3 = Color3_new_ret;
    TextLabel6.TextStrokeTransparency = 1;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel6.TextWrapped = true;
    TextLabel6.ZIndex = 6;
    TextLabel6.Parent = u117;
    TextLabel6.ZIndex = 31;
    TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
    local u118 = false;
    local u119 = false;
    local u120 = false;
    local u121 = false;
    local u122 = nil;
    local u123 = false;
    local u124 = false;
    local u125 = 0;
    local u126 = false;
    local u127 = 0;
    local u128 = 1;
    local u129 = 1;
    local u130 = "start";
    local u131 = "pick";
    local u132 = nil;
    local u133 = 0;
    local u134 = false;
    local u135 = false;
    local u136 = 0;
    local u137 = 0;
    local u138 = "";
    local u139 = 0;
    local u140 = nil;
    local u141 = {};
    local u142 = nil;
    local u143 = {
        wide = true,
        portrait = false,
        text = 14,
        small = 12,
        head = 20,
        button = 44,
        pad = 14,
        leftW = 280,
        inner = 1100,
        roomW = 800,
        roomH = 500,
        bottom = 0
    };

    local function remote() -- Line: 488
        -- upvalues: ReplicatedStorage (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Rift");
        end;

        if Events and Events:IsA("RemoteEvent") then
            return Events;
        end;

        return nil;
    end;

    local u144 = nil;

    local function send(p145: string, p146: any, p147: any, p148: any) -- Line: 496
        -- upvalues: ReplicatedStorage (ref), u126 (ref), u127 (ref), u118 (ref), u144 (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Rift");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            Events = nil;
        end;

        if not Events or u126 then
            return;
        end;

        u126 = true;
        u127 = os.clock();
        local u149 = u127;
        Events:FireServer(p145, p146, p147, p148);
        task.delay(4, function() -- Line: 503
            -- upvalues: u126 (ref), u127 (ref), u149 (copy), u118 (ref), u144 (ref)
            if u126 and u127 == u149 then
                u126 = false;

                if u118 then
                    u144();
                end;
            end;
        end);
        u144();
    end;

    local function toast(p150: string, p151: boolean?) -- Line: 512
        -- upvalues: u137 (ref), TextLabel6 (copy), u117 (copy), Color3_fromRGB_ret15 (ref), Color3_fromRGB_ret14 (ref), GameConsole (ref)
        u137 = u137 + 1;
        local u152 = u137;
        TextLabel6.Text = p150;
        local ChatFill10 = u117:FindFirstChild("ChatFill");

        if ChatFill10 and ChatFill10:IsA("Frame") then
            local v153;

            if p151 then
                v153 = Color3_fromRGB_ret15;
            else
                v153 = Color3_fromRGB_ret14;
            end;

            ChatFill10.BackgroundColor3 = v153;
        end;

        u117.Visible = true;
        GameConsole.Pop(u117, 1.06);
        task.delay(p151 and 4 or 2.5, function() -- Line: 520
            -- upvalues: u137 (ref), u152 (copy), u117 (ref)
            if u137 == u152 then
                u117.Visible = false;
            end;
        end);
    end;

    local function clear(p154: userdata) -- Line: 525
        for _, child in ipairs(p154:GetChildren()) do
            if not child:IsA("UIComponent") then
                child:Destroy();
            end;
        end;
    end;

    local function inStarlightHub() -- Line: 531
        -- upvalues: u90 (copy), RiftRankConfig (ref)
        local Character = u90.Character;
        local v155;

        if Character == nil then
            v155 = false;
        else
            v155 = Character:GetAttribute("WorldName") == RiftRankConfig.HUB_WORLD;
        end;

        return v155;
    end;

    local function currentRankInfo() -- Line: 536
        -- upvalues: RiftRankConfig (ref), u107 (copy), u122 (ref), u90 (copy)
        local v156 = RiftRankConfig.SeasonAt(os.time());
        local state = u107.state;

        if typeof(state) == "table" then
            local v157 = tonumber(state.rp) or 0;
            local v158;

            if typeof(state.pos) == "number" and state.pos > 0 then
                v158 = math.floor(state.pos);
            else
                v158 = nil;
            end;

            local v159;

            if typeof(state.rank) == "table" and typeof(state.rank.def) == "table" then
                v159 = state.rank;
            else
                v159 = RiftRankConfig.RankOf(v157, v158);
            end;

            local v160;

            if typeof(state.seasonInfo) == "table" then
                v160 = state.seasonInfo;
            else
                v160 = v156;
            end;

            return {
                rp = v157,
                rankName = tostring(v159.def.name or "Stardust III"),
                tier = tonumber(v159.def.tier) or 1,
                emblem = tonumber(v159.def.emblem) or 1,
                pos = v158,
                unclaimed = tonumber(state.unclaimed) or 0,
                season = tostring(state.season or v156.key),
                seasonLabel = tostring(v160.label or v156.label),
                seasonEndsAt = tonumber(v160.endsAt) or v156.endsAt
            };
        end;

        local v161 = u122 and u122.rank;

        if typeof(v161) == "table" then
            local v162 = tonumber(v161.rp) or 0;
            local v163;

            if typeof(v161.pos) == "number" and v161.pos > 0 then
                v163 = math.floor(v161.pos);
            else
                v163 = nil;
            end;

            local def = RiftRankConfig.RankOf(v162, v163).def;

            return {
                rp = v162,
                rankName = tostring(v161.rankName or def.name),
                tier = tonumber(v161.tier) or def.tier,
                emblem = tonumber(v161.emblem) or def.emblem,
                pos = v163,
                unclaimed = tonumber(v161.unclaimed) or 0,
                season = tostring(v161.season or v156.key),
                seasonLabel = tostring(v161.seasonLabel or v156.label),
                seasonEndsAt = tonumber(v161.seasonEndsAt) or v156.endsAt
            };
        end;

        local v164 = tonumber(u90:GetAttribute(RiftRankConfig.ATTR_RP)) or 0;
        local def = RiftRankConfig.RankOf(v164).def;
        local v165 = {
            pos = nil,
            unclaimed = 0,
            rp = v164
        };
        local v166 = u90:GetAttribute(RiftRankConfig.ATTR_RANK) or def.name;
        v165.rankName = tostring(v166);
        v165.tier = tonumber(u90:GetAttribute(RiftRankConfig.ATTR_TIER)) or def.tier;
        v165.emblem = tonumber(u90:GetAttribute(RiftRankConfig.ATTR_EMBLEM)) or def.emblem;
        v165.season = v156.key;
        v165.seasonLabel = v156.label;
        v165.seasonEndsAt = v156.endsAt;

        return v165;
    end;

    local function requestRank(p167: boolean?) -- Line: 588
        -- upvalues: u107 (copy), ReplicatedStorage (ref), u118 (ref), u144 (ref)
        local os_clock_ret = os.clock();

        if not (p167 or (u107.state == nil or os_clock_ret - u107.fetchedAt >= 15)) then
            return;
        end;

        if u107.asking and os_clock_ret - u107.askedAt < 2 then
            return;
        end;

        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Rift");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            Events = nil;
        end;

        u107.asking = true;
        u107.askedAt = os_clock_ret;
        u107.failed = false;

        if Events then
            Events:FireServer("RankGet");
            local askedAt = u107.askedAt;
            task.delay(6, function() -- Line: 604
                -- upvalues: u107 (ref), askedAt (copy), u118 (ref), u144 (ref)
                if u107.asking and u107.askedAt == askedAt then
                    u107.asking = false;

                    if u107.state == nil then
                        u107.failed = true;

                        if u118 then
                            u144();
                        end;
                    end;
                end;
            end);

            return;
        end;

        u107.asking = false;
        u107.failed = u107.state == nil;

        if u118 then
            u144();
        end;
    end;

    local function measure() -- Line: 618
        -- upvalues: u118 (ref), u119 (ref), measure (copy), u144 (ref), DialogMotion (ref), u102 (copy), u116 (copy), ScreenGui (copy), GuiService (ref), u122 (ref), u90 (copy), RiftRankConfig (ref), u130 (ref), u107 (copy), u143 (ref), u105 (copy), TextLabel (copy), TextLabel2 (copy), u103 (copy), u104 (copy), TextLabel3 (copy), TextLabel4 (copy), Frame3 (copy), u112 (copy), ScrollingFrame (copy), u113 (copy), u115 (copy), ScrollingFrame2 (copy), Frame4 (copy), ScrollingFrame3 (copy), u117 (copy), TextLabel6 (copy)
        local function refresh() -- Line: 619
            -- upvalues: u118 (ref), u119 (ref), measure (ref), u144 (ref)
            if u118 and not u119 then
                measure();
                u144();
            end;
        end;

        if DialogMotion.DeferLayout(u102, refresh) or DialogMotion.DeferLayout(u116, refresh) then
            return;
        end;

        local AbsoluteSize = ScreenGui.AbsoluteSize;
        local X = AbsoluteSize.X;
        local Y = AbsoluteSize.Y;
        local v168, v169, v170, v171 = pcall(function() -- Line: 627
            -- upvalues: GuiService (ref)
            return GuiService:GetInsetArea(Enum.ScreenInsets.None), GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets), GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets);
        end);
        local v172, v173, v174;

        if v168 and (v169 and (v170 and (v171 and (v169.Width >= 2 and v169.Height >= 2)))) then
            v172 = math.round(v170.Min.X - v169.Min.X);
            v173 = math.round(v170.Min.Y - v169.Min.Y);
            X = math.round(v170.Max.X - v170.Min.X);
            Y = math.round(v170.Max.Y - v170.Min.Y);
            local math_round_ret = math.round(v171.Min.Y - v170.Min.Y);
            v174 = math.max(0, math_round_ret);
        else
            v174 = 0;
            v172 = 0;
            v173 = 0;
        end;

        local math_max_ret = math.max(240, Y - v174);
        local v175 = X < 520;
        local v176;

        if X >= 836 then
            v176 = math_max_ret >= 430;
        else
            v176 = false;
        end;

        local v177;

        if u122 == nil then
            v177 = false;
        else
            v177 = typeof(u122.run) == "table";
        end;

        local v178 = not v177;

        if v178 then
            local Character = u90.Character;
            local v179;

            if Character == nil then
                v179 = false;
            else
                v179 = Character:GetAttribute("WorldName") == RiftRankConfig.HUB_WORLD;
            end;

            v178 = not v179;
        end;

        local v180 = not v176 and (v177 or u130 == "start");
        local v181 = v176 or v177;
        u107.layoutSig = string.format("%s:%s:%s:%s:%s", tostring(v176), tostring(v175), tostring(v177), tostring(v178), (tostring(v180)));
        local v182 = v176 and 14 or 4;
        local v183 = X - v182 * 2;
        local v184 = math_max_ret - v182 * 2;
        u102.Size = UDim2.fromOffset(v183, v184);
        u102.Position = UDim2.fromOffset(v172 + math.round(X / 2), v173 + v174 + v182 + math.round(v184 / 2));
        local v185 = v176 and 14 or 8;
        local v186 = v183 - v185 * 2;
        local v187 = v175 and 102 or (v176 and 56 or 52);
        local v188 = v181 and (v176 and 52 or 22) or 0;
        local v189;

        if v176 then
            local math_round_ret = math.round(v186 * 0.26);
            v189 = math.clamp(math_round_ret, 250, 320);
        else
            v189 = 0;
        end;

        local v190 = v180 and 58 or 0;
        u143 = {
            button = 44,
            roomH = 0,
            wide = v176,
            portrait = v175,
            text = v176 and 14 or 12,
            small = v176 and 12 or 11,
            head = v176 and 20 or 16,
            pad = v185,
            leftW = v189,
            inner = v186,
            roomW = v186 - (not v176 and 0 or v189 + 12),
            bottom = v190
        };
        local v191 = v176 and 6 or 4;
        u105.Size = UDim2.fromOffset(44, 44);
        u105.Position = UDim2.fromOffset(v185 + v186 - 44, v191);
        TextLabel.TextSize = v176 and 22 or 17;
        TextLabel.Position = UDim2.fromOffset(v185 + 2, v176 and 14 or 10);
        TextLabel.Size = UDim2.fromOffset(v176 and 176 or 138, 26);
        local rankChip = u107.rankChip;
        local hubBtn = u107.hubBtn;
        local hubCap = u107.hubCap;

        if v175 then
            TextLabel2.TextSize = 11;
            TextLabel2.Position = UDim2.fromOffset(v185 + 2, 32);
            TextLabel2.Size = UDim2.fromOffset(math.max(80, v186 - 44 - 14), 16);
            TextLabel2.Visible = true;

            if v177 then
                local math_floor_ret = math.floor((v186 - 8) / 2);
                u103.Size = UDim2.fromOffset(math_floor_ret, 38);
                u103.Position = UDim2.fromOffset(v185, 56);
                u104.Size = UDim2.fromOffset(v186 - math_floor_ret - 8, 38);
                u104.Position = UDim2.fromOffset(v185 + math_floor_ret + 8, 56);
            else
                hubCap.Text = "Go to Starlight";
                hubCap.TextSize = 12;

                if v178 then
                    local math_floor_ret = math.floor((v186 - 8) * 0.54);
                    rankChip.Size = UDim2.fromOffset(math_floor_ret, 44);
                    rankChip.Position = UDim2.fromOffset(v185, 54);
                    hubBtn.Size = UDim2.fromOffset(v186 - math_floor_ret - 8, 44);
                    hubBtn.Position = UDim2.fromOffset(v185 + math_floor_ret + 8, 54);
                else
                    rankChip.Size = UDim2.fromOffset(v186, 44);
                    rankChip.Position = UDim2.fromOffset(v185, 54);
                end;
            end;
        else
            local v192 = v185 + v186 - 44 - 8;
            local v193;

            if v177 then
                local v194 = v176 and 134 or 106;
                u104.Size = UDim2.fromOffset(v194, v176 and 36 or 32);
                u104.Position = UDim2.fromOffset(v192 - v194, 10);
                u103.Size = UDim2.fromOffset(v194, v176 and 36 or 32);
                u103.Position = UDim2.fromOffset(v192 - v194 * 2 - 6, 10);
                v193 = v192 - (v194 * 2 + 12);
            else
                if v178 then
                    local v195 = v176 and 152 or 128;
                    hubCap.Text = v176 and "Go to Starlight" or "Starlight Hub";
                    hubCap.TextSize = v176 and 13 or 12;
                    hubBtn.Size = UDim2.fromOffset(v195, 44);
                    hubBtn.Position = UDim2.fromOffset(v192 - v195, v191);
                    v192 = v192 - (v195 + 8);
                end;

                local v196 = v176 and 196 or 156;
                rankChip.Size = UDim2.fromOffset(v196, 44);
                rankChip.Position = UDim2.fromOffset(v192 - v196, v191);
                v193 = v192 - (v196 + 10);
            end;

            local v197 = v185 + (v176 and 186 or 144);
            local v198 = v193 - v197;
            TextLabel2.TextSize = v176 and 13 or 11;
            TextLabel2.Position = UDim2.fromOffset(v197, v176 and 19 or 15);
            TextLabel2.Size = UDim2.fromOffset(math.max(0, v198), 20);
            TextLabel2.Visible = v198 >= 70;
        end;

        for _, v in ipairs({ TextLabel3, TextLabel4 }) do
            v.TextSize = v176 and 13 or 11;
            v.Position = UDim2.fromOffset(0, -1);
            v.Size = UDim2.fromScale(1, 1);
        end;

        Frame3.Visible = v181;
        Frame3.Position = UDim2.fromOffset(v185, v187);
        Frame3.Size = UDim2.fromOffset(v186, v188);
        local v199 = v187 + v188 + (v181 and (v176 and 6 or 4) or 2);
        local v200 = v184 - v199 - v185 - v190;
        u112.Visible = v176;
        u112.Position = UDim2.fromOffset(v185, v199);
        u112.Size = UDim2.fromOffset(v189, v200);
        ScrollingFrame.Position = UDim2.fromOffset(8, 8);
        ScrollingFrame.Size = UDim2.fromOffset(math.max(0, v189 - 16), v200 - 16 - 52);
        u113.Position = UDim2.fromOffset(12, v200 - 52);
        u113.Size = UDim2.fromOffset(math.max(0, v189 - 24), 44);
        u115.Position = UDim2.fromOffset(v185 + (not v176 and 0 or v189 + 12), v199);
        u115.Size = UDim2.fromOffset(u143.roomW, v200);
        ScrollingFrame2.Position = UDim2.fromOffset(6, 6);
        ScrollingFrame2.Size = UDim2.fromOffset(u143.roomW - 12, v200 - 12);
        u143.roomH = v200 - 12;
        Frame4.Visible = v180;
        Frame4.Position = UDim2.fromOffset(v185, v184 - v185 - v190 + 4);
        Frame4.Size = UDim2.fromOffset(v186, (math.max(0, v190 - 4)));
        u116.Position = u115.Position;
        u116.Size = u115.Size;
        ScrollingFrame3.Position = UDim2.fromOffset(8, 8);
        ScrollingFrame3.Size = UDim2.fromOffset(u143.roomW - 16, v200 - 16);
        u117.Position = UDim2.new(0.5, 0, 0, v199 + 8);
        u117.Size = UDim2.fromOffset(math.min(440, v186 - 20), 46);
        TextLabel6.Position = UDim2.fromOffset(12, 4);
        TextLabel6.Size = UDim2.new(1, -26, 1, -12);
    end;

    local function run() -- Line: 772
        -- upvalues: u122 (ref)
        if u122 and typeof(u122.run) == "table" then
            return u122.run;
        end;

        return nil;
    end;

    local function worldInfo(p201: number) -- Line: 777
        -- upvalues: u122 (ref)
        local v202 = u122 and u122.progress;

        if v202 then
            v202 = v202.worlds;
        end;

        local v203;

        if typeof(v202) == "table" then
            v203 = v202[p201];
        else
            v203 = nil;
        end;

        return v203 or {};
    end;

    local function shownBoss() -- Line: 784
        -- upvalues: u122 (ref), u128 (ref)
        local v204;

        if u122 and typeof(u122.run) == "table" then
            v204 = u122.run;
        else
            v204 = nil;
        end;

        if v204 and v204.boss then
            return v204.boss;
        end;

        local v205 = u128;
        local v206 = u122 and u122.progress;

        if v206 then
            v206 = v206.worlds;
        end;

        local v207;

        if typeof(v206) == "table" then
            v207 = v206[v205];
        else
            v207 = nil;
        end;

        local v208 = (v207 or {}).boss or u122 and u122.boss;

        return v208;
    end;

    local function renderPath(p209: table?) -- Line: 791
        -- upvalues: clear (copy), Frame3 (copy), u143 (ref), RiftConfig (ref), line (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret21 (ref), Color3_new_ret (ref), u139 (ref), pop (ref), roomIcon (ref), u122 (ref), u128 (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref)
        clear(Frame3);
        local inner = u143.inner;
        local math_min_ret = math.min(inner - 40, u143.wide and 560 or 380);
        local math_floor_ret = math.floor((inner - math_min_ret) / 2);
        local v210 = u143.wide and 10 or 9;
        local v211 = not p209 and 0 or p209.room;
        local v212 = not p209 and "" or p209.phase;
        local v213 = not p209 and {} or p209.path;
        local v214;

        if v212 == "doors" or (v212 == "draft" or v212 == "keepsake") then
            v214 = true;
        elseif v212 == "done" and p209 ~= nil then
            v214 = p209.outcome == "won";
        else
            v214 = false;
        end;

        local v215;

        if v214 then
            v215 = v211;
        else
            v215 = math.max(0, v211 - 1);
        end;

        for i = 1, RiftConfig.ROOMS - 1 do
            local v216;

            if i < v215 then
                v216 = Color3_fromRGB_ret13;
            else
                v216 = Color3_fromRGB_ret21;
            end;

            line(Frame3, math_floor_ret + (i - 1) * math_min_ret / 5, v210, math_floor_ret + i * math_min_ret / 5, v210, v216, 2, 5);
            local _ = i;
        end;

        for i = 1, RiftConfig.ROOMS do
            local v217 = math_floor_ret + (i - 1) * math_min_ret / 5;
            local v218 = i <= v215;
            local v219;

            if v214 or (v212 == "done" or i ~= v211) then
                if v212 == "doors" then
                    v219 = i == v211 + 1;
                else
                    v219 = false;
                end;
            else
                v219 = true;
            end;

            local v220;

            if v219 then
                v220 = u143.wide and 14 or 11;
            else
                v220 = u143.wide and 10 or 8;
            end;

            local v221;

            if v218 then
                v221 = Color3_fromRGB_ret13;
            elseif v219 then
                v221 = Color3_new_ret;
            else
                v221 = Color3_fromRGB_ret21;
            end;

            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Star" .. i;
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.ZIndex = 7;
            Frame5.Parent = Frame3;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = v221;
            Frame5.Position = UDim2.fromOffset(math.round(v217 - v220 / 2), (math.round(v210 - v220 / 2)));
            Frame5.Size = UDim2.fromOffset(v220, v220);
            Frame5.Rotation = 45;

            if v218 and (i == v215 and u139 ~= v215) then
                pop(Frame5, 1.8);
            end;

            local v222;

            if u143.wide then
                local v223 = v213[i] or (i == RiftConfig.REST_ROOM and "rest" or (i == RiftConfig.BOSS_ROOM and "boss" or nil));

                if v223 then
                    local v224;

                    if u122 and typeof(u122.run) == "table" then
                        v224 = u122.run;
                    else
                        v224 = nil;
                    end;

                    local v225;

                    if v224 and v224.boss then
                        v225 = v224.boss;
                    else
                        local v226 = u128;
                        local v227 = u122 and u122.progress;

                        if v227 then
                            v227 = v227.worlds;
                        end;

                        local v228;

                        if typeof(v227) == "table" then
                            v228 = v227[v226];
                        else
                            v228 = nil;
                        end;

                        v225 = (v228 or {}).boss or u122 and u122.boss;
                    end;

                    roomIcon(Frame3, v223, v225, 24).Position = UDim2.fromOffset(math.round(v217 - 12), v210 + 12);
                    v222 = i;
                else
                    local TextLabel7 = Instance.new("TextLabel");
                    TextLabel7.Name = "Unknown";
                    TextLabel7.BackgroundTransparency = 1;
                    TextLabel7.FontFace = FONT_SEMI;
                    TextLabel7.Text = "?";
                    TextLabel7.TextSize = 12;
                    TextLabel7.TextColor3 = Color3_fromRGB_ret;
                    TextLabel7.TextStrokeTransparency = 1;
                    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
                    TextLabel7.TextWrapped = true;
                    TextLabel7.ZIndex = 6;
                    TextLabel7.Parent = Frame3;
                    TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel7.Position = UDim2.fromOffset(math.round(v217 - 12), v210 + 14);
                    TextLabel7.Size = UDim2.fromOffset(24, 18);
                    v222 = i;
                end;
            else
                v222 = i;
            end;
        end;

        u139 = v215;
    end;

    local function hpBar(p229: userdata, p230: number, p231: number, p232: number, p233: number, p234: number) -- Line: 834
        -- upvalues: Color3_fromRGB_ret20 (ref), Color3_fromRGB_ret18 (ref), Color3_fromRGB_ret17 (ref)
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Hp";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.ZIndex = 6;
        Frame5.Parent = p229;
        Frame5.BackgroundTransparency = 0;
        Frame5.BackgroundColor3 = Color3_fromRGB_ret20;
        Frame5.Position = UDim2.fromOffset(p230, p231);
        Frame5.Size = UDim2.fromOffset(p232, p234);
        local v235;

        if p233 < 0.3 then
            v235 = Color3_fromRGB_ret18;
        else
            v235 = Color3_fromRGB_ret17;
        end;

        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Fill";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.ZIndex = 7;
        Frame6.Parent = Frame5;
        Frame6.BackgroundTransparency = 0;
        Frame6.BackgroundColor3 = v235;
        Frame6.Size = UDim2.new(math.clamp(p233, 0, 1), 0, 1, 0);

        return Frame5;
    end;

    local function blessingRow(p236: userdata, u237: table, p238: number, p239: number) -- Line: 844
        -- upvalues: mark (ref), u143 (ref), Color3_new_ret (ref), FONT_SEMI (ref), toast (copy)
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Blessing";
        TextButton.BackgroundTransparency = 1;
        TextButton.Text = "";
        TextButton.Position = UDim2.fromOffset(0, p238);
        TextButton.Size = UDim2.fromOffset(p239, 26);
        TextButton.ZIndex = 6;
        TextButton.Selectable = true;
        TextButton.Parent = p236;
        mark(TextButton, u237.family, 16).Position = UDim2.fromOffset(4, 4);
        local name = u237.name;
        local v240 = u143.text - 1;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Name";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_SEMI;
        TextLabel7.Text = name;
        TextLabel7.TextSize = v240;
        TextLabel7.TextColor3 = Color3_new_ret;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = TextButton;
        TextLabel7.Position = UDim2.fromOffset(28, 4);
        TextLabel7.Size = UDim2.fromOffset(p239 - 32, 20);
        TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
        TextButton.Activated:Connect(function() -- Line: 860
            -- upvalues: toast (ref), u237 (copy)
            toast(string.format("%s (%s, %d★): %s", u237.name, u237.familyName or "", u237.stars or 1, u237.text), true);
        end);

        return p238 + 26;
    end;

    local function renderSide(u241: userdata, p242: boolean) -- Line: 867
        -- upvalues: clear (copy), u122 (ref), u143 (ref), Color3_new_ret (ref), FONT (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), Color3_fromRGB_ret4 (ref), GameConsole (ref), itemIcon (ref), FONT_SEMI (ref), hpBar (copy), Color3_fromRGB_ret20 (ref), Color3_fromRGB_ret19 (ref), Color3_fromRGB_ret18 (ref), RiftBlessings (ref), u3 (ref), blessingRow (copy), toast (copy), currentRankInfo (copy), RiftRankConfig (ref), RiftRankedView (ref), Color3_fromRGB_ret13 (ref), u130 (ref), GameAudio (ref), ScrollingFrame2 (copy), requestRank (copy), u144 (ref), RiftConfig (ref), u128 (ref), EnemyBestiary (ref), enemyIcon (ref), elementIcon (ref), mark (ref)
        clear(u241);
        local v243;

        if u122 and typeof(u122.run) == "table" then
            v243 = u122.run;
        else
            v243 = nil;
        end;

        local X = u241.AbsoluteSize.X;

        if X <= 0 then
            X = u143.leftW - 16;
        end;

        local u244 = 4;

        local function heading(p245: string) -- Line: 873
            -- upvalues: u241 (copy), u143 (ref), Color3_new_ret (ref), FONT (ref), u244 (ref), X (ref)
            local v246 = u143.text + 1;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Heading";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = p245;
            TextLabel7.TextSize = v246;
            TextLabel7.TextColor3 = Color3_new_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = u241;
            TextLabel7.Position = UDim2.fromOffset(6, u244);
            TextLabel7.Size = UDim2.fromOffset(X - 12, 20);
            u244 = u244 + 24;
        end;

        if p242 then
            heading("Team");
            local v247;

            if v243 then
                v247 = v243.team;
            else
                v247 = not (u122 and u122.team) and {} or u122.team;
            end;

            if #v247 == 0 then
                local small = u143.small;
                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "NoTeam";
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT_MEDIUM;
                TextLabel7.Text = "Your Battle Team is empty.";
                TextLabel7.TextSize = small;
                TextLabel7.TextColor3 = Color3_fromRGB_ret;
                TextLabel7.TextStrokeTransparency = 1;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel7.TextWrapped = true;
                TextLabel7.ZIndex = 6;
                TextLabel7.Parent = u241;
                TextLabel7.Position = UDim2.fromOffset(6, u244);
                TextLabel7.Size = UDim2.fromOffset(X - 12, 34);
                u244 = u244 + 38;
            end;

            for _, v in ipairs(v247) do
                local v248 = GameConsole.Box("ImageLabel", u241, "Pet", Color3_fromRGB_ret4, 0);
                v248.ZIndex = 4;
                local ChatFill10 = v248:FindFirstChild("ChatFill");

                if ChatFill10 and ChatFill10:IsA("GuiObject") then
                    ChatFill10.ZIndex = 4;
                end;

                v248.Position = UDim2.fromOffset(2, u244);
                v248.Size = UDim2.fromOffset(X - 4, 48);
                itemIcon(v248, v.petId, 32).Position = UDim2.fromOffset(8, 8);
                local v249 = not v243 and true or v.alive;
                local v250 = v.name or "Pet";
                local v251 = u143.text - 1;
                local v252;

                if v249 then
                    v252 = Color3_new_ret;
                else
                    v252 = Color3_fromRGB_ret;
                end;

                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "Name";
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT_SEMI;
                TextLabel7.Text = v250;
                TextLabel7.TextSize = v251;
                TextLabel7.TextColor3 = v252;
                TextLabel7.TextStrokeTransparency = 1;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel7.TextWrapped = true;
                TextLabel7.ZIndex = 6;
                TextLabel7.Parent = v248;
                TextLabel7.Position = UDim2.fromOffset(48, 5);
                TextLabel7.Size = UDim2.fromOffset(X - 60, 18);
                TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;

                if v243 then
                    if v249 then
                        local math_max_ret = math.max(60, X - 4 - 48 - 52);
                        hpBar(v248, 48, 26, math_max_ret, v.hp, 9);
                        local string_format_ret = string.format("%d%%", (math.floor(v.hp * 100 + 0.5)));
                        local TextLabel8 = Instance.new("TextLabel");
                        TextLabel8.Name = "Pct";
                        TextLabel8.BackgroundTransparency = 1;
                        TextLabel8.FontFace = FONT_SEMI;
                        TextLabel8.Text = string_format_ret;
                        TextLabel8.TextSize = 11;
                        TextLabel8.TextColor3 = Color3_new_ret;
                        TextLabel8.TextStrokeTransparency = 1;
                        TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
                        TextLabel8.TextWrapped = true;
                        TextLabel8.ZIndex = 6;
                        TextLabel8.Parent = v248;
                        TextLabel8.Position = UDim2.fromOffset(math_max_ret + 48 + 6, 23);
                        TextLabel8.Size = UDim2.fromOffset(44, 16);

                        if v.energy then
                            local Frame5 = Instance.new("Frame");
                            Frame5.Name = "Energy";
                            Frame5.BackgroundTransparency = 1;
                            Frame5.BorderSizePixel = 0;
                            Frame5.ZIndex = 6;
                            Frame5.Parent = v248;
                            Frame5.BackgroundTransparency = 0;
                            Frame5.BackgroundColor3 = Color3_fromRGB_ret20;
                            Frame5.Position = UDim2.fromOffset(48, 38);
                            Frame5.Size = UDim2.fromOffset(math_max_ret, 3);
                            local Frame6 = Instance.new("Frame");
                            Frame6.Name = "Fill";
                            Frame6.BackgroundTransparency = 1;
                            Frame6.BorderSizePixel = 0;
                            Frame6.ZIndex = 7;
                            Frame6.Parent = Frame5;
                            Frame6.BackgroundTransparency = 0;
                            Frame6.BackgroundColor3 = Color3_fromRGB_ret19;
                            Frame6.Size = UDim2.new(math.clamp(v.energy / 100, 0, 1), 0, 1, 0);
                        end;
                    else
                        local TextLabel8 = Instance.new("TextLabel");
                        TextLabel8.Name = "KO";
                        TextLabel8.BackgroundTransparency = 1;
                        TextLabel8.FontFace = FONT_SEMI;
                        TextLabel8.Text = "Knocked out";
                        TextLabel8.TextSize = 11;
                        TextLabel8.TextColor3 = Color3_fromRGB_ret18;
                        TextLabel8.TextStrokeTransparency = 1;
                        TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
                        TextLabel8.TextWrapped = true;
                        TextLabel8.ZIndex = 6;
                        TextLabel8.Parent = v248;
                        TextLabel8.Position = UDim2.fromOffset(48, 25);
                        TextLabel8.Size = UDim2.fromOffset(X - 60, 16);
                    end;
                else
                    local string_format_ret = string.format("Lv %d", v.level or 1);
                    local TextLabel8 = Instance.new("TextLabel");
                    TextLabel8.Name = "Level";
                    TextLabel8.BackgroundTransparency = 1;
                    TextLabel8.FontFace = FONT_MEDIUM;
                    TextLabel8.Text = string_format_ret;
                    TextLabel8.TextSize = 11;
                    TextLabel8.TextColor3 = Color3_fromRGB_ret;
                    TextLabel8.TextStrokeTransparency = 1;
                    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
                    TextLabel8.TextWrapped = true;
                    TextLabel8.ZIndex = 6;
                    TextLabel8.Parent = v248;
                    TextLabel8.Position = UDim2.fromOffset(48, 25);
                    TextLabel8.Size = UDim2.fromOffset(80, 16);
                end;

                u244 = u244 + 54;
            end;

            u244 = u244 + 6;
        end;

        if v243 then
            local v253 = v243.blessings or {};
            local string_format_ret = string.format("Blessings %d", #v253);
            local v254 = u143.text + 1;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Heading";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = string_format_ret;
            TextLabel7.TextSize = v254;
            TextLabel7.TextColor3 = Color3_new_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = u241;
            TextLabel7.Position = UDim2.fromOffset(6, u244);
            TextLabel7.Size = UDim2.fromOffset(X - 130, 20);
            local v255 = tonumber(v243.burstCount) or 0;
            local v256 = RiftBlessings.TO_UNLOCK <= v255;
            local v257 = RiftBlessings.Family(v243.constellation);
            local v258 = GameConsole.Box("ImageLabel", u241, "Burst", Color3_fromRGB_ret4, 0);
            v258.ZIndex = 4;
            local ChatFill10 = v258:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v258.Position = UDim2.fromOffset(X - 120, u244 - 2);
            v258.Size = UDim2.fromOffset(116, 24);
            local v259;

            if v256 and v257 then
                v259 = v257.burst .. " ready";
            else
                v259 = string.format("%s %d/%d", not v257 and "" or (v257.name:match("^(%S+)") or v257.name), v255, RiftBlessings.TO_UNLOCK);
            end;

            local v260;

            if v256 then
                v260 = GameConsole.ACCENT;
            else
                v260 = u3[v243.constellation] or Color3_new_ret;
            end;

            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Text";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = v259;
            TextLabel8.TextSize = 11;
            TextLabel8.TextColor3 = v260;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v258;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel8.Position = UDim2.fromOffset(0, -1);
            TextLabel8.Size = UDim2.fromScale(1, 1);
            u244 = u244 + 26;

            if #v253 == 0 then
                local small = u143.small;
                local TextLabel9 = Instance.new("TextLabel");
                TextLabel9.Name = "None";
                TextLabel9.BackgroundTransparency = 1;
                TextLabel9.FontFace = FONT_MEDIUM;
                TextLabel9.Text = "Clear a room to pick your first Blessing.";
                TextLabel9.TextSize = small;
                TextLabel9.TextColor3 = Color3_fromRGB_ret;
                TextLabel9.TextStrokeTransparency = 1;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel9.TextWrapped = true;
                TextLabel9.ZIndex = 6;
                TextLabel9.Parent = u241;
                TextLabel9.Position = UDim2.fromOffset(6, u244);
                TextLabel9.Size = UDim2.fromOffset(X - 12, 34);
                u244 = u244 + 38;
            end;

            for _, v in ipairs(v253) do
                u244 = blessingRow(u241, v, u244, X);
            end;

            local v261 = v243.keepsakes or {};

            if #v261 > 0 then
                u244 = u244 + 8;
                heading("Keepsakes");

                for _, v in ipairs(v261) do
                    local TextButton = Instance.new("TextButton");
                    TextButton.Name = "Keepsake";
                    TextButton.BackgroundTransparency = 1;
                    TextButton.Text = "";
                    TextButton.Position = UDim2.fromOffset(0, u244);
                    TextButton.Size = UDim2.fromOffset(X, 24);
                    TextButton.ZIndex = 6;
                    TextButton.Selectable = true;
                    TextButton.Parent = u241;
                    local name = v.name;
                    local v262 = u143.text - 1;
                    local TextLabel9 = Instance.new("TextLabel");
                    TextLabel9.Name = "Name";
                    TextLabel9.BackgroundTransparency = 1;
                    TextLabel9.FontFace = FONT_MEDIUM;
                    TextLabel9.Text = name;
                    TextLabel9.TextSize = v262;
                    TextLabel9.TextColor3 = Color3_fromRGB_ret;
                    TextLabel9.TextStrokeTransparency = 1;
                    TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
                    TextLabel9.TextWrapped = true;
                    TextLabel9.ZIndex = 6;
                    TextLabel9.Parent = TextButton;
                    TextLabel9.Position = UDim2.fromOffset(8, 3);
                    TextLabel9.Size = UDim2.fromOffset(X - 12, 20);
                    TextButton.Activated:Connect(function() -- Line: 972
                        -- upvalues: toast (ref), v (copy)
                        toast(v.name .. ": " .. v.text, true);
                    end);
                    u244 = u244 + 24;
                end;
            end;
        elseif u122 then
            local v263 = currentRankInfo();
            local v264 = RiftRankConfig.RankOf(v263.rp, v263.pos);
            local v265 = RiftRankedView.TierColor(v263.tier);
            local v266 = GameConsole.Box("ImageButton", u241, "SideRankCard", Color3_fromRGB_ret4, 0);
            v266.ZIndex = 4;
            local ChatFill10 = v266:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v266.Selectable = true;
            v266.Position = UDim2.fromOffset(2, u244);
            v266.Size = UDim2.fromOffset(X - 4, 62);
            GameConsole.Pressable(v266);
            RiftRankedView.BadgeIcon(v266, v263.emblem, 34, 7).Position = UDim2.fromOffset(8, 14);
            local rankName = v263.rankName;
            local v267 = u143.text - 1;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "RankName";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_SEMI;
            TextLabel7.Text = rankName;
            TextLabel7.TextSize = v267;
            TextLabel7.TextColor3 = v265;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = v266;
            TextLabel7.TextWrapped = false;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.Position = UDim2.fromOffset(48, 8);
            TextLabel7.Size = UDim2.fromOffset(X - 62, 18);
            local string_format_ret = string.format("%s · %s RP", v263.seasonLabel, RiftRankedView.Commas(v263.rp));
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "RankRP";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = string_format_ret;
            TextLabel8.TextSize = 11;
            TextLabel8.TextColor3 = Color3_fromRGB_ret13;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v266;
            TextLabel8.TextWrapped = false;
            TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel8.Position = UDim2.fromOffset(48, 27);
            TextLabel8.Size = UDim2.fromOffset(X - 62, 16);
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "RankTrack";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.ZIndex = 6;
            Frame5.Parent = v266;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = Color3_fromRGB_ret20;
            Frame5.Position = UDim2.fromOffset(48, 47);
            Frame5.Size = UDim2.fromOffset(X - 62, 6);
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Fill";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.ZIndex = 7;
            Frame6.Parent = Frame5;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = v265;
            Frame6.Size = UDim2.new(math.clamp(v264.progress, 0, 1), 0, 1, 0);
            v266.Activated:Connect(function() -- Line: 1004
                -- upvalues: u130 (ref), GameAudio (ref), ScrollingFrame2 (ref), requestRank (ref), u144 (ref)
                u130 = "ranks";
                GameAudio.Play("BattleSelect");
                ScrollingFrame2.CanvasPosition = Vector2.zero;
                requestRank(false);
                u144();
            end);
            u244 = u244 + 70;
            local v268 = RiftConfig.World(u128);
            heading(not v268 and "This week" or "This week in " .. v268.name);
            local Get = EnemyBestiary.Get;
            local v269;

            if u122 and typeof(u122.run) == "table" then
                v269 = u122.run;
            else
                v269 = nil;
            end;

            local v270;

            if v269 and v269.boss then
                v270 = v269.boss;
            else
                local v271 = u128;
                local v272 = u122 and u122.progress;

                if v272 then
                    v272 = v272.worlds;
                end;

                local v273;

                if typeof(v272) == "table" then
                    v273 = v272[v271];
                else
                    v273 = nil;
                end;

                v270 = (v273 or {}).boss or u122 and u122.boss;
            end;

            local v274 = Get(v270 or "");

            if v274 then
                local v275 = GameConsole.Box("ImageLabel", u241, "Boss", Color3_fromRGB_ret4, 0);
                v275.ZIndex = 4;
                local ChatFill11 = v275:FindFirstChild("ChatFill");

                if ChatFill11 and ChatFill11:IsA("GuiObject") then
                    ChatFill11.ZIndex = 4;
                end;

                v275.Position = UDim2.fromOffset(2, u244);
                v275.Size = UDim2.fromOffset(X - 4, 64);
                enemyIcon(v275, v274.id, 48).Position = UDim2.fromOffset(6, 8);
                local name = v274.name;
                local v276 = u143.text - 1;
                local TextLabel9 = Instance.new("TextLabel");
                TextLabel9.Name = "Name";
                TextLabel9.BackgroundTransparency = 1;
                TextLabel9.FontFace = FONT_SEMI;
                TextLabel9.Text = name;
                TextLabel9.TextSize = v276;
                TextLabel9.TextColor3 = Color3_new_ret;
                TextLabel9.TextStrokeTransparency = 1;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel9.TextWrapped = true;
                TextLabel9.ZIndex = 6;
                TextLabel9.Parent = v275;
                TextLabel9.Position = UDim2.fromOffset(60, 6);
                TextLabel9.Size = UDim2.fromOffset(X - 70, 34);
                local TextLabel10 = Instance.new("TextLabel");
                TextLabel10.Name = "Weak";
                TextLabel10.BackgroundTransparency = 1;
                TextLabel10.FontFace = FONT_MEDIUM;
                TextLabel10.Text = "Weak to";
                TextLabel10.TextSize = 11;
                TextLabel10.TextColor3 = Color3_fromRGB_ret;
                TextLabel10.TextStrokeTransparency = 1;
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel10.TextWrapped = true;
                TextLabel10.ZIndex = 6;
                TextLabel10.Parent = v275;
                TextLabel10.Position = UDim2.fromOffset(60, 42);
                TextLabel10.Size = UDim2.fromOffset(52, 16);

                for i, v in ipairs(v274.weaknesses) do
                    elementIcon(v275, v, 16).Position = UDim2.fromOffset(112 + (i - 1) * 20, 41);
                end;

                u244 = u244 + 70;
            end;

            local v277 = RiftBlessings.Family(u122.featured);

            if v277 then
                mark(u241, v277.key, 22).Position = UDim2.fromOffset(6, u244 + 2);
                local v278 = v277.name .. " is featured";
                local v279 = u143.text - 1;
                local v280 = u3[v277.key] or Color3_new_ret;
                local TextLabel9 = Instance.new("TextLabel");
                TextLabel9.Name = "Featured";
                TextLabel9.BackgroundTransparency = 1;
                TextLabel9.FontFace = FONT_SEMI;
                TextLabel9.Text = v278;
                TextLabel9.TextSize = v279;
                TextLabel9.TextColor3 = v280;
                TextLabel9.TextStrokeTransparency = 1;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel9.TextWrapped = true;
                TextLabel9.ZIndex = 6;
                TextLabel9.Parent = u241;
                TextLabel9.Position = UDim2.fromOffset(34, u244);
                TextLabel9.Size = UDim2.fromOffset(X - 40, 20);
                local small = u143.small;
                local TextLabel10 = Instance.new("TextLabel");
                TextLabel10.Name = "Why";
                TextLabel10.BackgroundTransparency = 1;
                TextLabel10.FontFace = FONT_MEDIUM;
                TextLabel10.Text = "+10% Rift Points, and its Burst starts half full.";
                TextLabel10.TextSize = small;
                TextLabel10.TextColor3 = Color3_fromRGB_ret;
                TextLabel10.TextStrokeTransparency = 1;
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel10.TextWrapped = true;
                TextLabel10.ZIndex = 6;
                TextLabel10.Parent = u241;
                TextLabel10.Position = UDim2.fromOffset(34, u244 + 20);
                TextLabel10.Size = UDim2.fromOffset(X - 40, 32);
                u244 = u244 + 56;
            end;
        end;

        u241.CanvasSize = UDim2.fromOffset(0, u244 + 8);
    end;

    local function renderBottom() -- Line: 1052
        -- upvalues: clear (copy), Frame4 (copy), u143 (ref), u122 (ref), Color3_fromRGB_ret3 (ref), GameConsole (ref), itemIcon (ref), Color3_new_ret (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref), hpBar (copy), Color3_fromRGB_ret18 (ref), FONT_MEDIUM (ref), RiftBlessings (ref), u134 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret5 (ref), u144 (ref)
        clear(Frame4);

        if not Frame4.Visible or u143.wide then
            return;
        end;

        local v281;

        if u122 and typeof(u122.run) == "table" then
            v281 = u122.run;
        else
            v281 = nil;
        end;

        local v282;

        if v281 then
            v282 = v281.team;
        else
            v282 = not (u122 and u122.team) and {} or u122.team;
        end;

        local math_floor_ret = math.floor((u143.inner - 176) / 3);
        local math_min_ret = math.min(150, math_floor_ret);

        for i, v in ipairs(v282) do
            local v283 = GameConsole.Box("ImageLabel", Frame4, "Pet", Color3_fromRGB_ret3, 0.1);
            v283.ZIndex = 4;
            local ChatFill10 = v283:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v283.Position = UDim2.fromOffset((i - 1) * (math_min_ret + 6), 0);
            v283.Size = UDim2.fromOffset(math_min_ret, 50);
            itemIcon(v283, v.petId, 30).Position = UDim2.fromOffset(6, 9);
            local v284 = not v281 and true or v.alive;
            local v285 = v.name or "Pet";
            local v286;

            if v284 then
                v286 = Color3_new_ret;
            else
                v286 = Color3_fromRGB_ret;
            end;

            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Name";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_SEMI;
            TextLabel7.Text = v285;
            TextLabel7.TextSize = 11;
            TextLabel7.TextColor3 = v286;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = v283;
            TextLabel7.Position = UDim2.fromOffset(42, 5);
            TextLabel7.Size = UDim2.fromOffset(math_min_ret - 48, 16);
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;

            if v281 and v284 then
                hpBar(v283, 42, 28, math_min_ret - 52, v.hp, 8);
            elseif v281 then
                local TextLabel8 = Instance.new("TextLabel");
                TextLabel8.Name = "KO";
                TextLabel8.BackgroundTransparency = 1;
                TextLabel8.FontFace = FONT_SEMI;
                TextLabel8.Text = "KO";
                TextLabel8.TextSize = 11;
                TextLabel8.TextColor3 = Color3_fromRGB_ret18;
                TextLabel8.TextStrokeTransparency = 1;
                TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel8.TextWrapped = true;
                TextLabel8.ZIndex = 6;
                TextLabel8.Parent = v283;
                TextLabel8.Position = UDim2.fromOffset(42, 25);
                TextLabel8.Size = UDim2.fromOffset(40, 14);
            else
                local string_format_ret = string.format("Lv %d", v.level or 1);
                local TextLabel8 = Instance.new("TextLabel");
                TextLabel8.Name = "Level";
                TextLabel8.BackgroundTransparency = 1;
                TextLabel8.FontFace = FONT_MEDIUM;
                TextLabel8.Text = string_format_ret;
                TextLabel8.TextSize = 11;
                TextLabel8.TextColor3 = Color3_fromRGB_ret;
                TextLabel8.TextStrokeTransparency = 1;
                TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel8.TextWrapped = true;
                TextLabel8.ZIndex = 6;
                TextLabel8.Parent = v283;
                TextLabel8.Position = UDim2.fromOffset(42, 25);
                TextLabel8.Size = UDim2.fromOffset(60, 14);
            end;
        end;

        if v281 then
            local v287 = tonumber(v281.burstCount) or 0;
            local v288 = RiftBlessings.Family(v281.constellation);
            local string_format_ret = string.format("Blessings %d · %s %d/%d", #(v281.blessings or {}), not v288 and "" or (v288.name:match("^(%S+)") or v288.name), v287, RiftBlessings.TO_UNLOCK);

            if u134 then
                string_format_ret = string_format_ret:gsub("^Blessings", "Close");
            end;

            local v289;

            if u134 then
                v289 = Color3_fromRGB_ret6;
            else
                v289 = Color3_fromRGB_ret5;
            end;

            local v290, v291 = GameConsole.PixelButton(Frame4, "BlessingsButton", v289);
            v290.Selectable = true;
            v290.ZIndex = 6;
            v291.ZIndex = 7;
            v291.FontFace = FONT_SEMI;
            v291.Text = string_format_ret;
            v291.TextSize = 12;
            v290.Position = UDim2.fromOffset((math_min_ret + 6) * 3, 3);
            v290.Size = UDim2.fromOffset(math.max(150, u143.inner - (math_min_ret + 6) * 3), 44);
            v291.TextScaled = false;
            v290.Activated:Connect(function() -- Line: 1091
                -- upvalues: u134 (ref), u144 (ref)
                u134 = not u134;
                u144();
            end);
        end;
    end;

    local u292 = 0;

    local function roomHeading(p293: string, p294: string?, p295: number?) -- Line: 1102
        -- upvalues: u143 (ref), ScrollingFrame2 (copy), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), u292 (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref)
        local v296 = u143.roomW - 40 - (p295 or 0);
        local head = u143.head;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Heading";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT;
        TextLabel7.Text = p293;
        TextLabel7.TextSize = head;
        TextLabel7.TextColor3 = Color3_new_ret;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel7);
        TextLabel7.Position = UDim2.fromOffset(12, u292 + 8);
        TextLabel7.Size = UDim2.fromOffset(v296, u143.head + 6);
        TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
        u292 = u292 + (u143.head + 14);

        if p294 and p294 ~= "" then
            local v297 = u143.text - 1;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Sub";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = p294;
            TextLabel8.TextSize = v297;
            TextLabel8.TextColor3 = Color3_fromRGB_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = ScrollingFrame2;
            TextLabel8.Position = UDim2.fromOffset(12, u292);
            TextLabel8.Size = UDim2.fromOffset(v296, (u143.text + 4) * 2);
            u292 = u292 + (u143.text + 10);
        end;
    end;

    local function actionButton(p298: string, p299: string, p300, p301: number, p302: number, u303: function, p304: boolean?) -- Line: 1117
        -- upvalues: u126 (ref), ScrollingFrame2 (copy), Color3_fromRGB_ret12 (ref), u143 (ref), GameConsole (ref), FONT_SEMI (ref), u292 (ref)
        local u305;

        if p304 == false then
            u305 = false;
        else
            u305 = not u126;
        end;

        if not u305 then
            p300 = Color3_fromRGB_ret12;
        end;

        local v306 = u143.text + 1;
        local v307, v308 = GameConsole.PixelButton(ScrollingFrame2, p298, p300);
        v307.Selectable = true;
        v307.ZIndex = 6;
        v308.ZIndex = 7;
        v308.FontFace = FONT_SEMI;
        v308.Text = p299;
        v308.TextSize = v306;
        v307.Position = UDim2.fromOffset(p301, u292);
        v307.Size = UDim2.fromOffset(p302, u143.button);
        v307.Activated:Connect(function() -- Line: 1122
            -- upvalues: u305 (copy), u303 (copy)
            if u305 then
                u303();
            end;
        end);

        return v307;
    end;

    local function pinned(p309: string, p310: string, p311, p312: number, p313: function, p314: boolean?) -- Line: 1130
        -- upvalues: u292 (ref), actionButton (copy), u143 (ref)
        local v315 = u292;
        u292 = p312 + 2;
        actionButton(p309, p310, p311, u143.roomW - 24 - 150, 150, p313, p314);
        u292 = v315;
    end;

    local function card(p316: userdata, p317: table, p318: number, p319: number, p320: number, p321: number, u322: function, p323: number?, p324: table?) -- Line: 1138
        -- upvalues: Color3_fromRGB_ret6 (ref), u4 (ref), Color3_fromRGB_ret4 (ref), GameConsole (ref), u143 (ref), u2 (ref), Color3_new_ret (ref), mark (ref), u3 (ref), FONT_SEMI (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret22 (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), RiftBlessings (ref), u126 (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret5 (ref)
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Card";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.ZIndex = 5;
        Frame5.Parent = p316;
        Frame5.Position = UDim2.fromOffset(p318, p319);
        Frame5.Size = UDim2.fromOffset(p320, p321);
        local v325 = p317.kind == "keepsake";
        local v326;

        if v325 then
            v326 = Color3_fromRGB_ret6;
        else
            v326 = u4[p317.stars or 1];
        end;

        local v327 = GameConsole.Box("ImageLabel", Frame5, "Body", Color3_fromRGB_ret4, 0);
        v327.ZIndex = 4;
        local ChatFill10 = v327:FindFirstChild("ChatFill");

        if ChatFill10 and ChatFill10:IsA("GuiObject") then
            ChatFill10.ZIndex = 4;
        end;

        v327.ImageColor3 = v326;
        v327.Size = UDim2.fromScale(1, 1);
        local v328 = u143.wide == false;
        local v329 = 8;
        local v330;

        if v325 then
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Kind";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_SEMI;
            TextLabel7.Text = "Keepsake";
            TextLabel7.TextSize = v328 and 11 or 13;
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = v327;
            TextLabel7.Position = UDim2.fromOffset(12, v329 + 8);
            TextLabel7.Size = UDim2.fromOffset(p320 - 24, 18);
            v330 = v329 + (v328 and 30 or 36);
        else
            local v331 = u2[p317.family] or Color3_new_ret;
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Band";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.ZIndex = 6;
            Frame6.Parent = v327;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = v331;
            Frame6.Position = UDim2.fromOffset(7, 7);
            Frame6.Size = UDim2.new(1, -14, 0, 4);
            mark(v327, p317.family, v328 and 18 or 22).Position = UDim2.fromOffset(12, v329 + 9);
            local v332 = p317.familyName or "";
            local v333 = u3[p317.family] or Color3_new_ret;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Family";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_SEMI;
            TextLabel7.Text = v332;
            TextLabel7.TextSize = v328 and 11 or 13;
            TextLabel7.TextColor3 = v333;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = v327;
            TextLabel7.Position = UDim2.fromOffset(v328 and 36 or 42, v329 + 10);
            TextLabel7.Size = UDim2.fromOffset(p320 - 60, 18);
            local v334 = v329 + (v328 and 32 or 40);
            local string_rep_ret = string.rep("★", p317.stars or 1);
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Stars";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = string_rep_ret;
            TextLabel8.TextSize = v328 and 13 or 16;
            TextLabel8.TextColor3 = Color3_fromRGB_ret13;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v327;
            TextLabel8.Position = UDim2.fromOffset(12, v334);
            TextLabel8.Size = UDim2.fromOffset(80, 20);

            if p317.kind == "upgrade" then
                local Frame7 = Instance.new("Frame");
                Frame7.Name = "Tag";
                Frame7.BackgroundTransparency = 1;
                Frame7.BorderSizePixel = 0;
                Frame7.ZIndex = 6;
                Frame7.Parent = v327;
                Frame7.BackgroundTransparency = 0;
                Frame7.BackgroundColor3 = Color3_fromRGB_ret22;
                Frame7.Position = UDim2.fromOffset(p320 - (v328 and 74 or 86), v334 - 1);
                Frame7.Size = UDim2.fromOffset(v328 and 62 or 74, 20);
                local UICorner = Instance.new("UICorner");
                UICorner.CornerRadius = UDim.new(0, 3);
                UICorner.Parent = Frame7;
                local TextLabel9 = Instance.new("TextLabel");
                TextLabel9.Name = "Text";
                TextLabel9.BackgroundTransparency = 1;
                TextLabel9.FontFace = FONT_SEMI;
                TextLabel9.Text = "Upgrade";
                TextLabel9.TextSize = 11;
                TextLabel9.TextColor3 = Color3_new_ret;
                TextLabel9.TextStrokeTransparency = 1;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel9.TextWrapped = true;
                TextLabel9.ZIndex = 6;
                TextLabel9.Parent = Frame7;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel9.Position = UDim2.fromOffset(0, 2);
                TextLabel9.Size = UDim2.fromScale(1, 1);
            end;

            v330 = v334 + (v328 and 20 or 26);
        end;

        local name = p317.name;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Name";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_SEMI;
        TextLabel7.Text = name;
        TextLabel7.TextSize = v328 and 15 or 19;
        TextLabel7.TextColor3 = Color3_new_ret;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = v327;
        TextLabel7.Position = UDim2.fromOffset(12, v330);
        TextLabel7.Size = UDim2.fromOffset(p320 - 24, v328 and 20 or 24);
        TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
        local v335 = v330 + (v328 and 22 or 30);
        local v336 = v328 and 50 or 58;
        local v337 = p321 - v335 - v336 - 4;

        if p317.kind == "upgrade" and (p317.before and not v328) then
            local v338 = "Now: " .. p317.before;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Now";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = v338;
            TextLabel8.TextSize = v328 and 10 or 12;
            TextLabel8.TextColor3 = Color3_fromRGB_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v327;
            TextLabel8.Position = UDim2.fromOffset(12, v335);
            TextLabel8.Size = UDim2.fromOffset(p320 - 24, (math.floor(v337 / 2)));
            local v339 = "Then: " .. p317.text;
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "After";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_MEDIUM;
            TextLabel9.Text = v339;
            TextLabel9.TextSize = v328 and 11 or 13;
            TextLabel9.TextColor3 = Color3_new_ret;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel9.TextWrapped = true;
            TextLabel9.ZIndex = 6;
            TextLabel9.Parent = v327;
            TextLabel9.Position = UDim2.fromOffset(12, v335 + math.floor(v337 / 2));
            TextLabel9.Size = UDim2.fromOffset(p320 - 24, (math.ceil(v337 / 2)));
        else
            local v340 = p317.text or "";
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Text";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = v340;
            TextLabel8.TextSize = v328 and 11 or 13;
            TextLabel8.TextColor3 = Color3_fromRGB_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v327;
            TextLabel8.Position = UDim2.fromOffset(12, v335);
            TextLabel8.Size = UDim2.fromOffset(p320 - 24, v337);
        end;

        if p324 and (p317.kind == "blessing" and (p317.family == p324.constellation and (tonumber(p324.burstCount) or 0) == RiftBlessings.TO_UNLOCK - 1)) then
            local v341 = RiftBlessings.Family(p324.constellation);

            if v341 and not v328 then
                local string_format_ret = string.format("Your 3rd %s: unlocks %s", v341.name:match("^(%S+)") or v341.name, v341.burst);
                local v342 = u3[p317.family] or Color3_new_ret;
                local TextLabel8 = Instance.new("TextLabel");
                TextLabel8.Name = "Burst";
                TextLabel8.BackgroundTransparency = 1;
                TextLabel8.FontFace = FONT_MEDIUM;
                TextLabel8.Text = string_format_ret;
                TextLabel8.TextSize = 12;
                TextLabel8.TextColor3 = v342;
                TextLabel8.TextStrokeTransparency = 1;
                TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel8.TextWrapped = true;
                TextLabel8.ZIndex = 6;
                TextLabel8.Parent = v327;
                TextLabel8.Position = UDim2.fromOffset(12, p321 - v336 - 22);
                TextLabel8.Size = UDim2.fromOffset(p320 - 24, 18);
            end;
        end;

        local u343 = not (u126 or p317.sold) and (not p323 or p323 <= (p324 and p324.motes or 0));
        local v344;

        if p317.sold then
            v344 = "Bought";
        elseif p323 then
            if u343 then
                v344 = string.format("Buy · %d", p323);
            else
                v344 = string.format("Need %d", p323);
            end;
        else
            v344 = "Take";
        end;

        local v345;

        if u343 then
            if p323 then
                v345 = Color3_fromRGB_ret5;
            else
                v345 = GameConsole.ACCENT;
            end;
        else
            v345 = Color3_fromRGB_ret12;
        end;

        local v346, v347 = GameConsole.PixelButton(v327, "Take", v345);
        v346.Selectable = true;
        v346.ZIndex = 6;
        v347.ZIndex = 7;
        v347.FontFace = FONT_SEMI;
        v347.Text = v344;
        v347.TextSize = v328 and 14 or 16;
        v346.Position = UDim2.fromOffset(12, p321 - v336);
        v346.Size = UDim2.fromOffset(p320 - 24, v328 and 40 or 46);
        v346.Activated:Connect(function() -- Line: 1218
            -- upvalues: u343 (copy), u322 (copy)
            if u343 then
                u322();
            end;
        end);

        return Frame5;
    end;

    local function cardRow(p348: table, p349: number, u350: function, p351: boolean?, p352: table?, p353: boolean) -- Line: 1225
        -- upvalues: u143 (ref), Color3_fromRGB_ret5 (ref), u292 (ref), ScrollingFrame2 (copy), card (copy), GuiService (ref), TweenService (ref), u141 (copy)
        local v354 = u143.roomW - 24;
        local v355 = u143.wide and 220 or 150;
        local v356 = u143.wide and 250 or 190;
        local v357 = u143.wide and 16 or 8;
        local v358 = (v354 - v357 * (#p348 - 1)) / math.max(1, #p348);
        local math_floor_ret = math.floor(v358);
        local math_clamp_ret = math.clamp(math_floor_ret, v355, v356);
        local v359 = math_clamp_ret * #p348 + v357 * (#p348 - 1);
        local ScrollingFrame4 = Instance.new("ScrollingFrame");
        ScrollingFrame4.Name = "Cards";
        ScrollingFrame4.BackgroundTransparency = 1;
        ScrollingFrame4.BorderSizePixel = 0;
        ScrollingFrame4.ScrollBarThickness = v354 < v359 and 5 or 0;
        ScrollingFrame4.ScrollBarImageColor3 = Color3_fromRGB_ret5;
        ScrollingFrame4.ScrollingDirection = Enum.ScrollingDirection.X;
        ScrollingFrame4.ZIndex = 5;
        ScrollingFrame4.Position = UDim2.fromOffset(12, u292);
        ScrollingFrame4.Size = UDim2.fromOffset(v354, p349 + (v354 < v359 and 8 or 0));
        ScrollingFrame4.CanvasSize = UDim2.fromOffset(math.max(v354, v359), 0);
        ScrollingFrame4.Parent = ScrollingFrame2;
        local v360 = v359 >= v354 and 0 or math.floor((v354 - v359) / 2);
        local v361 = {};

        for i, v in ipairs(p348) do
            local function v362() -- Line: 1247
                -- upvalues: u350 (copy), i (copy)
                u350(i);
            end;

            local v363;

            if p351 then
                v363 = v.price;
            else
                v363 = nil;
            end;

            local u364 = card(ScrollingFrame4, v, v360 + (i - 1) * (math_clamp_ret + v357), 0, math_clamp_ret, p349, v362, v363, p352);
            table.insert(v361, u364);

            if p353 and not GuiService.ReducedMotionEnabled then
                local Position = u364.Position;
                u364.Position = Position + UDim2.fromOffset(0, 10);
                task.delay((i - 1) * 0.05, function() -- Line: 1252
                    -- upvalues: TweenService (ref), u364 (copy), Position (copy)
                    TweenService:Create(u364, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Position = Position
                    }):Play();
                end);
            end;

            if i <= 4 then
                u141[i] = function() -- Line: 1256
                    -- upvalues: u350 (copy), i (copy)
                    u350(i);
                end;
            end;
        end;

        u292 = u292 + (p349 + (v354 < v359 and 8 or 0) + 12);

        return v361;
    end;

    local function cardGrid(p365: table, p366: number, u367: function, p368: table) -- Line: 1263
        -- upvalues: u143 (ref), card (copy), ScrollingFrame2 (copy), u292 (ref)
        local v369 = u143.roomW - 24;
        local v370 = u143.wide and 14 or 8;
        local math_floor_ret = math.floor((v369 + v370) / ((u143.wide and 200 or 150) + v370));
        local math_min_ret = math.min(#p365, math_floor_ret);
        local math_max_ret = math.max(1, math_min_ret);
        local v371 = u143.wide and 240 or 190;
        local math_floor_ret2 = math.floor((v369 - v370 * (math_max_ret - 1)) / math_max_ret);
        local math_min_ret2 = math.min(v371, math_floor_ret2);
        local v372 = math.floor((v369 - (math_min_ret2 * math_max_ret + v370 * (math_max_ret - 1))) / 2) + 12;

        for i, v in ipairs(p365) do
            card(ScrollingFrame2, v, v372 + (i - 1) % math_max_ret * (math_min_ret2 + v370), u292 + (i - 1) // math_max_ret * (p366 + v370), math_min_ret2, p366, function() -- Line: 1273
                -- upvalues: u367 (copy), i (copy)
                u367(i);
            end, v.price, p368);
        end;

        u292 = u292 + (math.ceil(#p365 / math_max_ret) * (p366 + v370) + 6);
    end;

    local function renderLineup(p373: number) -- Line: 1279
        -- upvalues: u122 (ref), u143 (ref), RiftConfig (ref), u128 (ref), u129 (ref), roomHeading (copy), u132 (ref), RiftBlessings (ref), ScrollingFrame2 (copy), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), u292 (ref), Color3_fromRGB_ret4 (ref), GameConsole (ref), Color3_fromRGB_ret13 (ref), FONT_SEMI (ref), itemIcon (ref), Color3_new_ret (ref), Color3_fromRGB_ret18 (ref), GameAudio (ref), send (copy), u126 (ref), u131 (ref), u144 (ref), actionButton (copy), Color3_fromRGB_ret5 (ref), u140 (ref)
        local v374 = not u143.wide;
        local v375 = RiftConfig.World(u128) or RiftConfig.WORLDS[1];
        local v376 = RiftConfig.Difficulty(u129, u128) or v375.difficulties[1];
        local string_format = string.format;
        local name = v375.name;
        local name2 = v376.name;
        local v377 = RiftBlessings.Family(u132);
        roomHeading("Your lineup", string_format("%s · Difficulty %s · %s", name, name2, not v377 and "" or v377.name), v374 and 160 or nil);
        local string_format_ret = string.format("These pets go in, in this order (up to 3), and keep their HP from fight to fight. Built for Lv %d.", v376.level);
        local small = u143.small;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "LineupNote";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_MEDIUM;
        TextLabel7.Text = string_format_ret;
        TextLabel7.TextSize = small;
        TextLabel7.TextColor3 = Color3_fromRGB_ret;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = ScrollingFrame2;
        TextLabel7.Position = UDim2.fromOffset(12, u292);
        TextLabel7.Size = UDim2.fromOffset(u143.roomW - 40, 32);
        u292 = u292 + 38;
        local v378 = u122.team or {};
        local v379 = u143.wide and 3 or 1;
        local math_floor_ret = math.floor((u143.roomW - 24 - (v379 - 1) * 8) / v379);
        local v380 = u143.wide and 92 or 58;

        if #v378 == 0 then
            local text = u143.text;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "NoTeam";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = "Your Battle Team is empty. Add at least 1 Battle Pet to enter.";
            TextLabel8.TextSize = text;
            TextLabel8.TextColor3 = Color3_fromRGB_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = ScrollingFrame2;
            TextLabel8.Position = UDim2.fromOffset(12, u292);
            TextLabel8.Size = UDim2.fromOffset(u143.roomW - 40, 40);
            u292 = u292 + 46;
        end;

        for i, v in ipairs(v378) do
            local v381 = GameConsole.Box("ImageLabel", ScrollingFrame2, "Pet" .. i, Color3_fromRGB_ret4, 0);
            v381.ZIndex = 4;
            local ChatFill10 = v381:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v381.Position = UDim2.fromOffset(12 + (i - 1) % v379 * (math_floor_ret + 8), u292 + (i - 1) // v379 * (v380 + 8));
            v381.Size = UDim2.fromOffset(math_floor_ret, v380);
            local v382 = tostring(i);
            local small2 = u143.small;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Slot";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = v382;
            TextLabel8.TextSize = small2;
            TextLabel8.TextColor3 = Color3_fromRGB_ret13;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v381;
            TextLabel8.Position = UDim2.fromOffset(10, 6);
            TextLabel8.Size = UDim2.fromOffset(20, 16);
            itemIcon(v381, v.petId, u143.wide and 48 or 36).Position = UDim2.fromOffset(u143.wide and 26 or 24, u143.wide and 22 or 11);
            local v383 = u143.wide and 86 or 70;
            local v384 = v.name or "Pet";
            local text = u143.text;
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "Name";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_SEMI;
            TextLabel9.Text = v384;
            TextLabel9.TextSize = text;
            TextLabel9.TextColor3 = Color3_new_ret;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel9.TextWrapped = true;
            TextLabel9.ZIndex = 6;
            TextLabel9.Parent = v381;
            TextLabel9.Position = UDim2.fromOffset(v383, u143.wide and 24 or 10);
            TextLabel9.Size = UDim2.fromOffset(math_floor_ret - v383 - 10, 20);
            TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
            local v385 = tonumber(v.level) or 1;
            local string_format_ret2 = string.format("Lv %d", v385);
            local small3 = u143.small;
            local v386;

            if v385 < v376.level then
                v386 = Color3_fromRGB_ret18;
            else
                v386 = Color3_fromRGB_ret;
            end;

            local TextLabel10 = Instance.new("TextLabel");
            TextLabel10.Name = "Level";
            TextLabel10.BackgroundTransparency = 1;
            TextLabel10.FontFace = FONT_MEDIUM;
            TextLabel10.Text = string_format_ret2;
            TextLabel10.TextSize = small3;
            TextLabel10.TextColor3 = v386;
            TextLabel10.TextStrokeTransparency = 1;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel10.TextWrapped = true;
            TextLabel10.ZIndex = 6;
            TextLabel10.Parent = v381;
            TextLabel10.Position = UDim2.fromOffset(v383, u143.wide and 48 or 32);
            TextLabel10.Size = UDim2.fromOffset(math_floor_ret - v383 - 10, 16);
        end;

        u292 = u292 + (math.ceil(#v378 / v379) * (v380 + 8) + 10);

        local function v387() -- Line: 1324
            -- upvalues: GameAudio (ref), send (ref), u129 (ref), u132 (ref), u128 (ref)
            GameAudio.Play("BattleSkillConfirm");
            send("Start", u129, u132, u128);
        end;

        local v388 = #v378 > 0;
        local v389 = u126 and "Entering..." or "Enter " .. v375.name;

        local function back() -- Line: 1330
            -- upvalues: u131 (ref), GameAudio (ref), u144 (ref)
            u131 = "pick";
            GameAudio.Play("BattleSelect");
            u144();
        end;

        if v374 then
            local v390 = u292;
            u292 = p373 + 2;
            actionButton("Enter", v389, GameConsole.ACCENT, u143.roomW - 24 - 150, 150, v387, v388);
            u292 = v390;
            local math_floor_ret2 = math.floor((u143.roomW - 24 - 8) / 2);
            actionButton("Back", "Back", Color3_fromRGB_ret5, 12, math_floor_ret2, back);
            actionButton("OpenTeam", "Change lineup", Color3_fromRGB_ret5, math_floor_ret2 + 12 + 8, math_floor_ret2, function() -- Line: 1339
                -- upvalues: send (ref)
                send("OpenTeam");
            end);
        else
            actionButton("Enter", v389, GameConsole.ACCENT, 12, 260, v387, v388);
            actionButton("OpenTeam", "Change lineup", Color3_fromRGB_ret5, 280, 200, function() -- Line: 1342
                -- upvalues: send (ref)
                send("OpenTeam");
            end);
            actionButton("Back", "Back", Color3_fromRGB_ret5, 488, 120, back);
        end;

        u292 = u292 + (u143.button + 10);

        if v388 then
            u140 = v387;
        end;
    end;

    local function renderLobby() -- Line: 1349
        -- upvalues: u122 (ref), u292 (ref), u143 (ref), u131 (ref), renderLineup (copy), roomHeading (copy), EnemyBestiary (ref), u128 (ref), ScrollingFrame2 (copy), RiftBlessings (ref), Color3_fromRGB_ret13 (ref), FONT_SEMI (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), Color3_new_ret (ref), FONT (ref), RiftConfig (ref), Color3_fromRGB_ret4 (ref), GameConsole (ref), toast (copy), u129 (ref), GameAudio (ref), u144 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret12 (ref), u141 (copy), u132 (ref), mark (ref), u3 (ref), actionButton (copy), u140 (ref)
        local v391 = u122;
        local v392 = u292;
        local v393 = not u143.wide;

        if u131 == "lineup" and not v391.locked then
            renderLineup(v392);

            return;
        end;

        roomHeading("Start a run", not v393 and "Pick a Rift World and a difficulty, then your lineup. In each room, beat every roaming enemy to open the portals." or nil, v393 and 160 or nil);

        if not u143.wide then
            local Get = EnemyBestiary.Get;
            local v394;

            if u122 and typeof(u122.run) == "table" then
                v394 = u122.run;
            else
                v394 = nil;
            end;

            local v395;

            if v394 and v394.boss then
                v395 = v394.boss;
            else
                local v396 = u128;
                local v397 = u122 and u122.progress;

                if v397 then
                    v397 = v397.worlds;
                end;

                local v398;

                if typeof(v397) == "table" then
                    v398 = v397[v396];
                else
                    v398 = nil;
                end;

                v395 = (v398 or {}).boss or u122 and u122.boss;
            end;

            local v399 = Get(v395 or "");
            local string_format = string.format;
            local v400 = not v399 and "?" or v399.name;
            local v401 = RiftBlessings.Family(v391.featured);
            local v402 = string_format("This week: %s · %s featured", v400, not v401 and "" or v401.name);
            local small = u143.small;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Week";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_SEMI;
            TextLabel7.Text = v402;
            TextLabel7.TextSize = small;
            TextLabel7.TextColor3 = Color3_fromRGB_ret13;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = ScrollingFrame2;
            TextLabel7.Position = UDim2.fromOffset(12, u292);
            TextLabel7.Size = UDim2.fromOffset(u143.roomW - 50 - 150, 16);
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            u292 = u292 + 22;
        end;

        if v391.locked then
            local locked = v391.locked;
            local text = u143.text;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Locked";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_MEDIUM;
            TextLabel7.Text = locked;
            TextLabel7.TextSize = text;
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = ScrollingFrame2;
            TextLabel7.Position = UDim2.fromOffset(12, u292);
            TextLabel7.Size = UDim2.fromOffset(u143.roomW - 40, 40);
            u292 = u292 + 44;

            return;
        end;

        local v403 = u128;
        local v404 = u122 and u122.progress;

        if v404 then
            v404 = v404.worlds;
        end;

        local v405;

        if typeof(v404) == "table" then
            v405 = v404[v403];
        else
            v405 = nil;
        end;

        if (v405 or {}).open ~= true then
            u128 = 1;
        end;

        local v406 = u143.text + 1;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "WorldHeading";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT;
        TextLabel7.Text = "Rift World";
        TextLabel7.TextSize = v406;
        TextLabel7.TextColor3 = Color3_new_ret;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = ScrollingFrame2;
        TextLabel7.Position = UDim2.fromOffset(12, u292);
        TextLabel7.Size = UDim2.fromOffset(200, 20);
        u292 = u292 + 26;
        local v407 = #RiftConfig.WORLDS;
        local math_floor_ret = math.floor((u143.roomW - 24 - (v407 - 1) * 8) / v407);
        local v408 = u143.wide and 70 or 56;

        for i, v in ipairs(RiftConfig.WORLDS) do
            local v409 = u122 and u122.progress;

            if v409 then
                v409 = v409.worlds;
            end;

            local v410;

            if typeof(v409) == "table" then
                v410 = v409[i];
            else
                v410 = nil;
            end;

            local u411 = (v410 or {}).open == true;
            local v412 = i == u128;
            local v413;

            if v412 then
                v413 = Color3.fromRGB(24, 76, 98);
            else
                v413 = Color3_fromRGB_ret4;
            end;

            local v414 = GameConsole.Box("ImageButton", ScrollingFrame2, "World_" .. i, v413, 0);
            v414.ZIndex = 4;
            local ChatFill10 = v414:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v414.Selectable = true;

            if v412 then
                local UIStroke = Instance.new("UIStroke");
                UIStroke.Color = Color3_new_ret;
                UIStroke.Thickness = 3;
                UIStroke.Parent = v414;
            end;

            v414.Position = UDim2.fromOffset(12 + (i - 1) * (math_floor_ret + 8), u292);
            v414.Size = UDim2.fromOffset(math_floor_ret, v408);
            GameConsole.Pressable(v414);
            local name = v.name;
            local v415 = u143.wide and 15 or 13;
            local v416;

            if u411 then
                v416 = Color3_new_ret;
            else
                v416 = Color3_fromRGB_ret;
            end;

            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Name";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = name;
            TextLabel8.TextSize = v415;
            TextLabel8.TextColor3 = v416;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v414;
            TextLabel8.Position = UDim2.fromOffset(10, u143.wide and 8 or 6);
            TextLabel8.Size = UDim2.fromOffset(math_floor_ret - 20, 20);
            TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
            local v417 = RiftConfig.World(i - 1);
            local u418 = not v417 and "the Rift World before it" or v417.name;
            local v419;

            if u411 then
                v419 = string.format("%s · %d difficulties", v.place, #v.difficulties);
            else
                v419 = string.format("Clear %s to open", u418);
            end;

            local small = u143.small;
            local v420;

            if u411 then
                v420 = Color3_fromRGB_ret13;
            else
                v420 = Color3_fromRGB_ret;
            end;

            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "About";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_MEDIUM;
            TextLabel9.Text = v419;
            TextLabel9.TextSize = small;
            TextLabel9.TextColor3 = v420;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel9.TextWrapped = true;
            TextLabel9.ZIndex = 6;
            TextLabel9.Parent = v414;
            TextLabel9.Position = UDim2.fromOffset(10, u143.wide and 30 or 26);
            TextLabel9.Size = UDim2.fromOffset(math_floor_ret - 20, u143.wide and 32 or 26);
            v414.Activated:Connect(function() -- Line: 1411
                -- upvalues: u411 (copy), toast (ref), u418 (copy), v (copy), u128 (ref), i (copy), u129 (ref), GameAudio (ref), u144 (ref)
                if not u411 then
                    toast(string.format("Clear %s once to open %s.", u418, v.name));

                    return;
                end;

                if u128 ~= i then
                    u128 = i;
                    u129 = 1;
                end;

                GameAudio.Play("BattleSelect");
                u144();
            end);
        end;

        u292 = u292 + (v408 + 14);
        local difficulties = (RiftConfig.World(u128) or RiftConfig.WORLDS[1]).difficulties;
        local v421 = u143.text + 1;
        local TextLabel8 = Instance.new("TextLabel");
        TextLabel8.Name = "DiffHeading";
        TextLabel8.BackgroundTransparency = 1;
        TextLabel8.FontFace = FONT;
        TextLabel8.Text = "Difficulty";
        TextLabel8.TextSize = v421;
        TextLabel8.TextColor3 = Color3_new_ret;
        TextLabel8.TextStrokeTransparency = 1;
        TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel8.TextWrapped = true;
        TextLabel8.ZIndex = 6;
        TextLabel8.Parent = ScrollingFrame2;
        TextLabel8.Position = UDim2.fromOffset(12, u292);
        TextLabel8.Size = UDim2.fromOffset(200, 20);
        u292 = u292 + 26;
        local v422 = u143.wide and #difficulties or 3;
        local math_floor_ret2 = math.floor((u143.roomW - 24 - (v422 - 1) * 8) / v422);
        local v423 = u128;
        local v424 = u122 and u122.progress;

        if v424 then
            v424 = v424.worlds;
        end;

        local v425;

        if typeof(v424) == "table" then
            v425 = v424[v423];
        else
            v425 = nil;
        end;

        local v426 = tonumber((v425 or {}).unlocked) or 1;

        if v426 < u129 then
            u129 = math.max(1, v426);
        end;

        for i, v in ipairs(difficulties) do
            local u427 = i <= v426;
            local v428;

            if u427 then
                if u143.wide and v422 <= 4 then
                    v428 = string.format("%s · built for Lv %d", v.name, v.level);
                else
                    v428 = string.format("%s · Lv %d", v.name, v.level);
                end;
            else
                v428 = string.format("%s · locked", v.name);
            end;

            local v429;

            if i == u129 then
                v429 = Color3_fromRGB_ret6;
            elseif u427 then
                v429 = Color3_fromRGB_ret5;
            else
                v429 = Color3_fromRGB_ret12;
            end;

            local v430 = u143.text - 1;
            local v431, v432 = GameConsole.PixelButton(ScrollingFrame2, "Diff" .. i, v429);
            v431.Selectable = true;
            v431.ZIndex = 6;
            v432.ZIndex = 7;
            v432.FontFace = FONT_SEMI;
            v432.Text = v428;
            v432.TextSize = v430;
            v431.Position = UDim2.fromOffset(12 + (i - 1) % v422 * (math_floor_ret2 + 8), u292 + (i - 1) // v422 * (u143.button + 8));
            v431.Size = UDim2.fromOffset(math_floor_ret2, u143.button);
            v431.Activated:Connect(function() -- Line: 1446
                -- upvalues: u427 (copy), toast (ref), difficulties (copy), i (copy), v (copy), u129 (ref), GameAudio (ref), u144 (ref)
                if not u427 then
                    toast(string.format("Clear difficulty %s to open %s.", difficulties[i - 1].name, v.name));

                    return;
                end;

                u129 = i;
                GameAudio.Play("BattleSelect");
                u144();
            end);

            if u427 and i <= 4 then
                u141[i] = function() -- Line: 1456
                    -- upvalues: u129 (ref), i (copy), u144 (ref)
                    u129 = i;
                    u144();
                end;
            end;
        end;

        u292 = u292 + (math.ceil(#difficulties / v422) * (u143.button + 8) + 6);
        local v433 = difficulties[u129];

        if v433 and (v433.firstClearItem or (v433.pick5 or v433.apexUws)) then
            local v434 = u128;
            local v435 = u122 and u122.progress;

            if v435 then
                v435 = v435.worlds;
            end;

            local v436;

            if typeof(v435) == "table" then
                v436 = v435[v434];
            else
                v436 = nil;
            end;

            local v437 = table.find((v436 or {}).cleared or {}, u129) ~= nil;
            local v438 = not v433.firstClearItem and "5★ Starlight Charm" or string.format("%dx %s", v433.firstClearItem.count, v433.firstClearItem.name);
            local v439;

            if v433.firstClearItem or v433.pick5 then
                if v437 then
                    v439 = string.format("Difficulty %s first clear claimed (%d Lunarium + %s).", v433.name, v433.firstClear, v438);
                else
                    v439 = string.format("First clear reward: %d Lunarium + %s!", v433.firstClear, v438);
                end;
            else
                v439 = "";
            end;

            local v440;

            if v433.apexUws then
                v440 = v391.progress and v391.progress.apexUws == true and "Weekly Apex: 1x Ultra World Spray claimed" or "Weekly Apex: +1x Ultra World Spray!";

                if v439 ~= "" then
                    v440 = v439 .. "  ·  " .. v440;
                end;
            else
                v440 = v439;
            end;

            local v441 = not v437;

            if not v441 then
                if v433.apexUws == true then
                    v441 = not (v391.progress and v391.progress.apexUws == true);
                else
                    v441 = false;
                end;
            end;

            local small = u143.small;
            local v442;

            if v441 then
                v442 = Color3_fromRGB_ret13;
            else
                v442 = Color3_fromRGB_ret;
            end;

            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "DiffFirstClear";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_MEDIUM;
            TextLabel9.Text = v440;
            TextLabel9.TextSize = small;
            TextLabel9.TextColor3 = v442;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel9.TextWrapped = true;
            TextLabel9.ZIndex = 6;
            TextLabel9.Parent = ScrollingFrame2;
            TextLabel9.Position = UDim2.fromOffset(12, u292 - 2);
            TextLabel9.Size = UDim2.fromOffset(u143.roomW - 24, 18);
            u292 = u292 + 20;
        end;

        local v443 = u143.text + 1;
        local TextLabel9 = Instance.new("TextLabel");
        TextLabel9.Name = "FamilyHeading";
        TextLabel9.BackgroundTransparency = 1;
        TextLabel9.FontFace = FONT;
        TextLabel9.Text = "Constellation";
        TextLabel9.TextSize = v443;
        TextLabel9.TextColor3 = Color3_new_ret;
        TextLabel9.TextStrokeTransparency = 1;
        TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel9.TextWrapped = true;
        TextLabel9.ZIndex = 6;
        TextLabel9.Parent = ScrollingFrame2;
        TextLabel9.Position = UDim2.fromOffset(12, u292);
        TextLabel9.Size = UDim2.fromOffset(200, 20);
        local small = u143.small;
        local TextLabel10 = Instance.new("TextLabel");
        TextLabel10.Name = "FamilyNote";
        TextLabel10.BackgroundTransparency = 1;
        TextLabel10.FontFace = FONT_MEDIUM;
        TextLabel10.Text = "Its Blessings come up more often. Hold 3 of them for its Burst.";
        TextLabel10.TextSize = small;
        TextLabel10.TextColor3 = Color3_fromRGB_ret;
        TextLabel10.TextStrokeTransparency = 1;
        TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel10.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel10.TextWrapped = true;
        TextLabel10.ZIndex = 6;
        TextLabel10.Parent = ScrollingFrame2;
        TextLabel10.Position = UDim2.fromOffset(150, u292 + 2);
        TextLabel10.Size = UDim2.fromOffset(u143.roomW - 170, 18);
        TextLabel10.Visible = u143.wide;
        u292 = u292 + 26;
        u132 = u132 or v391.featured;
        local v444 = #RiftBlessings.FAMILIES;
        local v445 = not u143.wide and 3 or v444;
        local math_floor_ret3 = math.floor((u143.roomW - 24 - (v445 - 1) * 8) / v445);
        local v446 = u143.wide and 132 or 64;

        for i, v in ipairs(RiftBlessings.FAMILIES) do
            local v447 = v.key == u132;
            local v448 = "Family_" .. v.key;
            local v449;

            if v447 then
                v449 = Color3.fromRGB(24, 76, 98);
            else
                v449 = Color3_fromRGB_ret4;
            end;

            local v450 = GameConsole.Box("ImageButton", ScrollingFrame2, v448, v449, 0);
            v450.ZIndex = 4;
            local ChatFill10 = v450:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v450.Selectable = true;

            if v447 then
                local UIStroke = Instance.new("UIStroke");
                UIStroke.Color = Color3_new_ret;
                UIStroke.Thickness = 3;
                UIStroke.Parent = v450;
            end;

            v450.Position = UDim2.fromOffset(12 + (i - 1) % v445 * (math_floor_ret3 + 8), u292 + (i - 1) // v445 * (v446 + 8));
            v450.Size = UDim2.fromOffset(math_floor_ret3, v446);
            GameConsole.Pressable(v450);
            mark(v450, v.key, u143.wide and 26 or 18).Position = UDim2.fromOffset(10, 10);
            local name = v.name;
            local v451 = u143.wide and 14 or 12;
            local v452 = u3[v.key] or Color3_new_ret;
            local TextLabel11 = Instance.new("TextLabel");
            TextLabel11.Name = "Name";
            TextLabel11.BackgroundTransparency = 1;
            TextLabel11.FontFace = FONT_SEMI;
            TextLabel11.Text = name;
            TextLabel11.TextSize = v451;
            TextLabel11.TextColor3 = v452;
            TextLabel11.TextStrokeTransparency = 1;
            TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel11.TextWrapped = true;
            TextLabel11.ZIndex = 6;
            TextLabel11.Parent = v450;
            TextLabel11.Position = UDim2.fromOffset(u143.wide and 42 or 32, u143.wide and 13 or 9);
            TextLabel11.Size = UDim2.fromOffset(math_floor_ret3 - 48, 18);
            TextLabel11.TextTruncate = Enum.TextTruncate.AtEnd;

            if u143.wide then
                local about = v.about;
                local TextLabel12 = Instance.new("TextLabel");
                TextLabel12.Name = "About";
                TextLabel12.BackgroundTransparency = 1;
                TextLabel12.FontFace = FONT_MEDIUM;
                TextLabel12.Text = about;
                TextLabel12.TextSize = 12;
                TextLabel12.TextColor3 = Color3_fromRGB_ret;
                TextLabel12.TextStrokeTransparency = 1;
                TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel12.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel12.TextWrapped = true;
                TextLabel12.ZIndex = 6;
                TextLabel12.Parent = v450;
                TextLabel12.Position = UDim2.fromOffset(10, 44);
                TextLabel12.Size = UDim2.fromOffset(math_floor_ret3 - 20, 32);
                local v453 = "Burst: " .. v.burst;
                local TextLabel13 = Instance.new("TextLabel");
                TextLabel13.Name = "Burst";
                TextLabel13.BackgroundTransparency = 1;
                TextLabel13.FontFace = FONT_SEMI;
                TextLabel13.Text = v453;
                TextLabel13.TextSize = 12;
                TextLabel13.TextColor3 = Color3_new_ret;
                TextLabel13.TextStrokeTransparency = 1;
                TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel13.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel13.TextWrapped = true;
                TextLabel13.ZIndex = 6;
                TextLabel13.Parent = v450;
                TextLabel13.Position = UDim2.fromOffset(10, v446 - 50);
                TextLabel13.Size = UDim2.fromOffset(math_floor_ret3 - 20, 16);

                if v.key == v391.featured then
                    local TextLabel14 = Instance.new("TextLabel");
                    TextLabel14.Name = "Featured";
                    TextLabel14.BackgroundTransparency = 1;
                    TextLabel14.FontFace = FONT_SEMI;
                    TextLabel14.Text = "Featured this week";
                    TextLabel14.TextSize = 11;
                    TextLabel14.TextColor3 = Color3_fromRGB_ret13;
                    TextLabel14.TextStrokeTransparency = 1;
                    TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel14.TextYAlignment = Enum.TextYAlignment.Top;
                    TextLabel14.TextWrapped = true;
                    TextLabel14.ZIndex = 6;
                    TextLabel14.Parent = v450;
                    TextLabel14.Position = UDim2.fromOffset(10, v446 - 30);
                    TextLabel14.Size = UDim2.fromOffset(math_floor_ret3 - 20, 16);
                end;
            else
                local v454 = v.key == v391.featured and "Featured" or v.about;
                local v455;

                if v.key == v391.featured then
                    v455 = Color3_fromRGB_ret13;
                else
                    v455 = Color3_fromRGB_ret;
                end;

                local TextLabel12 = Instance.new("TextLabel");
                TextLabel12.Name = "About";
                TextLabel12.BackgroundTransparency = 1;
                TextLabel12.FontFace = FONT_MEDIUM;
                TextLabel12.Text = v454;
                TextLabel12.TextSize = 10;
                TextLabel12.TextColor3 = v455;
                TextLabel12.TextStrokeTransparency = 1;
                TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel12.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel12.TextWrapped = true;
                TextLabel12.ZIndex = 6;
                TextLabel12.Parent = v450;
                TextLabel12.Position = UDim2.fromOffset(10, 32);
                TextLabel12.Size = UDim2.fromOffset(math_floor_ret3 - 16, 28);
            end;

            v450.Activated:Connect(function() -- Line: 1543
                -- upvalues: u132 (ref), v (copy), GameAudio (ref), u144 (ref)
                u132 = v.key;
                GameAudio.Play("BattleSelect");
                u144();
            end);
        end;

        u292 = u292 + (math.ceil(v444 / v445) * (v446 + 8) + 8);
        local v456 = RiftBlessings.Family(u132);

        if v456 then
            local v457 = v456.burst .. ": " .. v456.burstText;
            local small2 = u143.small;
            local TextLabel11 = Instance.new("TextLabel");
            TextLabel11.Name = "BurstText";
            TextLabel11.BackgroundTransparency = 1;
            TextLabel11.FontFace = FONT_MEDIUM;
            TextLabel11.Text = v457;
            TextLabel11.TextSize = small2;
            TextLabel11.TextColor3 = Color3_fromRGB_ret;
            TextLabel11.TextStrokeTransparency = 1;
            TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel11.TextWrapped = true;
            TextLabel11.ZIndex = 6;
            TextLabel11.Parent = ScrollingFrame2;
            TextLabel11.Position = UDim2.fromOffset(12, u292);
            TextLabel11.Size = UDim2.fromOffset(u143.roomW - 40, 32);
            u292 = u292 + (u143.wide and 26 or 30);
        end;

        local function v458() -- Line: 1558
            -- upvalues: u131 (ref), GameAudio (ref), u144 (ref)
            u131 = "lineup";
            GameAudio.Play("BattleSelect");
            u144();
        end;

        if v393 then
            local v459 = u292;
            u292 = v392 + 2;
            actionButton("Next", "Next: lineup", GameConsole.ACCENT, u143.roomW - 24 - 150, 150, v458, nil);
            u292 = v459;
        else
            actionButton("Next", "Next: lineup", GameConsole.ACCENT, 12, 220, v458);
            u292 = u292 + (u143.button + 10);
        end;

        u140 = v458;
    end;

    local function renderTabs() -- Line: 1573
        -- upvalues: u122 (ref), RiftConfig (ref), currentRankInfo (copy), u143 (ref), u130 (ref), ScrollingFrame2 (copy), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret8 (ref), GameConsole (ref), FONT_SEMI (ref), u292 (ref), FONT (ref), Color3_fromRGB_ret13 (ref), GameAudio (ref), requestRank (copy), u144 (ref)
        local v460 = u122.progress or {};
        local v461 = v460.pick5 and 1 or 0;

        for i, v in ipairs(RiftConfig.TRACK) do
            if (v460.points or 0) >= v.points and not table.find(v460.claimed or {}, i) then
                v461 = v461 + 1;
            end;
        end;

        local unclaimed = currentRankInfo().unclaimed;
        local v462 = u143.portrait and 6 or 8;
        local v463 = u143.wide and 156 or 136;
        local math_floor_ret = math.floor((u143.roomW - 24 - v462 * 3) / 4);
        local math_min_ret = math.min(v463, math_floor_ret);

        for i, v in ipairs({ { "start", "Play" }, { "track", "Weekly" }, { "ranks", "Ranks" }, { "journal", "Journal" } }) do
            local v464 = u130 == v[1];
            local v465 = v[2];
            local v466;

            if v464 then
                v466 = Color3_fromRGB_ret7;
            else
                v466 = Color3_fromRGB_ret8;
            end;

            local v467 = u143.portrait and 12 or 13;
            local v468, v469 = GameConsole.PixelButton(ScrollingFrame2, "Tab_" .. v[1], v466);
            v468.Selectable = true;
            v468.ZIndex = 6;
            v469.ZIndex = 7;
            v469.FontFace = FONT_SEMI;
            v469.Text = v465;
            v469.TextSize = v467;
            v468.Position = UDim2.fromOffset(12 + (i - 1) * (math_min_ret + v462), u292 + 4);
            v468.Size = UDim2.fromOffset(math_min_ret, 44);
            local v470;

            if v464 then
                v470 = FONT;
            else
                v470 = FONT_SEMI;
            end;

            v469.FontFace = v470;
            local CaptionShadow = v468:FindFirstChild("CaptionShadow");

            if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                CaptionShadow.Visible = not v464;
            end;

            if v[1] == "track" and v461 > 0 then
                local ACCENT = GameConsole.ACCENT;
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "Ready";
                Frame5.BackgroundTransparency = 1;
                Frame5.BorderSizePixel = 0;
                Frame5.ZIndex = 9;
                Frame5.Parent = v468;
                Frame5.BackgroundTransparency = 0;
                Frame5.BackgroundColor3 = ACCENT;
                Frame5.AnchorPoint = Vector2.new(1, 0);
                Frame5.Position = UDim2.new(1, -7, 0, 7);
                Frame5.Size = UDim2.fromOffset(8, 8);
            elseif v[1] == "ranks" and unclaimed > 0 then
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "RankReady";
                Frame5.BackgroundTransparency = 1;
                Frame5.BorderSizePixel = 0;
                Frame5.ZIndex = 9;
                Frame5.Parent = v468;
                Frame5.BackgroundTransparency = 0;
                Frame5.BackgroundColor3 = Color3_fromRGB_ret13;
                Frame5.AnchorPoint = Vector2.new(1, 0);
                Frame5.Position = UDim2.new(1, -7, 0, 7);
                Frame5.Size = UDim2.fromOffset(8, 8);
            end;

            v468.Activated:Connect(function() -- Line: 1603
                -- upvalues: u130 (ref), v (copy), GameAudio (ref), ScrollingFrame2 (ref), requestRank (ref), u144 (ref)
                if u130 == v[1] then
                    return;
                end;

                u130 = v[1];
                GameAudio.Play("BattleSelect");
                ScrollingFrame2.CanvasPosition = Vector2.zero;

                if u130 == "ranks" then
                    requestRank(false);
                end;

                u144();
            end);
        end;

        u292 = u292 + 54;
    end;

    local function renderTrack() -- Line: 1617
        -- upvalues: u122 (ref), RiftConfig (ref), roomHeading (copy), span (ref), u143 (ref), ScrollingFrame2 (copy), Color3_fromRGB_ret20 (ref), u292 (ref), Color3_fromRGB_ret13 (ref), Color3_new_ret (ref), FONT_SEMI (ref), Color3_fromRGB_ret4 (ref), GameConsole (ref), itemIcon (ref), ItemAtlas (ref), FONT_MEDIUM (ref), u126 (ref), Color3_fromRGB_ret12 (ref), GameAudio (ref), send (copy), FONT (ref), StarlightCharmsConfig (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret (ref)
        local v471 = u122;
        local v472 = v471.progress or {};
        local v473 = tonumber(v472.points) or 0;
        local v474 = tonumber(v472.cap) or RiftConfig.POINT_CAP;
        local v475 = (tonumber(v471.endsAt) or 0) - workspace:GetServerTimeNow();
        roomHeading("Weekly track", string.format("Resets Monday in %s. Rooms you clear add Rift Points, up to %d a week.", span(v475), v474));
        local v476 = u143.roomW - 48;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Bar";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.ZIndex = 6;
        Frame5.Parent = ScrollingFrame2;
        Frame5.BackgroundTransparency = 0;
        Frame5.BackgroundColor3 = Color3_fromRGB_ret20;
        Frame5.Position = UDim2.fromOffset(12, u292 + 4);
        Frame5.Size = UDim2.fromOffset(v476, 12);
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Fill";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.ZIndex = 7;
        Frame6.Parent = Frame5;
        Frame6.BackgroundTransparency = 0;
        Frame6.BackgroundColor3 = Color3_fromRGB_ret13;
        Frame6.Size = UDim2.new(math.clamp(v473 / v474, 0, 1), 0, 1, 0);

        for _, v in ipairs(RiftConfig.TRACK) do
            local Frame7 = Instance.new("Frame");
            Frame7.Name = "Notch";
            Frame7.BackgroundTransparency = 1;
            Frame7.BorderSizePixel = 0;
            Frame7.ZIndex = 8;
            Frame7.Parent = Frame5;
            Frame7.BackgroundTransparency = 0;
            Frame7.BackgroundColor3 = Color3_new_ret;
            Frame7.Position = UDim2.new(v.points / v474, -1, 0, -3);
            Frame7.Size = UDim2.fromOffset(2, 18);
        end;

        local string_format_ret = string.format("%d / %d Rift Points", v473, v474);
        local text = u143.text;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Points";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_SEMI;
        TextLabel7.Text = string_format_ret;
        TextLabel7.TextSize = text;
        TextLabel7.TextColor3 = Color3_fromRGB_ret13;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = ScrollingFrame2;
        TextLabel7.Position = UDim2.fromOffset(12, u292 + 22);
        TextLabel7.Size = UDim2.fromOffset(v476, 20);
        u292 = u292 + 50;

        for i, v in ipairs(RiftConfig.TRACK) do
            local v477 = GameConsole.Box("ImageLabel", ScrollingFrame2, "Milestone" .. i, Color3_fromRGB_ret4, 0);
            v477.ZIndex = 4;
            local ChatFill10 = v477:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v477.Position = UDim2.fromOffset(12, u292);
            v477.Size = UDim2.fromOffset(v476, u143.wide and 54 or 48);
            local v478 = tostring(v.points);
            local v479 = u143.text + 1;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "At";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = v478;
            TextLabel8.TextSize = v479;
            TextLabel8.TextColor3 = Color3_fromRGB_ret13;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v477;
            TextLabel8.Position = UDim2.fromOffset(12, u143.wide and 16 or 13);
            TextLabel8.Size = UDim2.fromOffset(60, 20);
            itemIcon(v477, 9508, u143.wide and 26 or 22).Position = UDim2.fromOffset(72, u143.wide and 14 or 13);
            local string_format = string.format;
            local lunarium = v.lunarium;
            local v480;

            if v.prize.kind == "charm" then
                v480 = v.items and "Starlight Charm" or RiftConfig.PRIZE_NAMES.charm;
            else
                v480 = string.format("%d %s", v.prize.amount, RiftConfig.PRIZE_NAMES[v.prize.kind] or v.prize.kind);
            end;

            local v481 = string_format("%d Lunarium  ·  %s", lunarium, v480);
            local v482 = v;
            local u483 = i;

            for _, v2 in ipairs(v.items or {}) do
                local v484 = ItemAtlas[v2[1]];
                local v485;

                if v484 then
                    v485 = v484.name;
                else
                    v485 = "Item " .. v2[1];
                end;

                v481 = v481 .. string.format("  ·  %s%s", v2[2] <= 1 and "" or v2[2] .. " ", v485);
            end;

            local small = u143.small;
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "What";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_MEDIUM;
            TextLabel9.Text = v481;
            TextLabel9.TextSize = small;
            TextLabel9.TextColor3 = Color3_new_ret;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel9.TextWrapped = true;
            TextLabel9.ZIndex = 6;
            TextLabel9.Parent = v477;
            TextLabel9.Position = UDim2.fromOffset(106, u143.wide and 10 or 8);
            TextLabel9.Size = UDim2.fromOffset(v476 - 106 - 150, 34);
            local u486 = table.find(v472.claimed or {}, u483) ~= nil;
            local u487 = v482.points <= v473;
            local v488 = u486 and "Collected" or (u487 and "Claim" or string.format("Reach %d", v482.points));
            local v489;

            if u487 and not (u486 or u126) then
                v489 = GameConsole.ACCENT;
            else
                v489 = Color3_fromRGB_ret12;
            end;

            local v490 = u143.text - 1;
            local v491, v492 = GameConsole.PixelButton(v477, "Claim", v489);
            v491.Selectable = true;
            v491.ZIndex = 6;
            v492.ZIndex = 7;
            v492.FontFace = FONT_SEMI;
            v492.Text = v488;
            v492.TextSize = v490;
            v491.Position = UDim2.fromOffset(v476 - 140, u143.wide and 7 or 5);
            v491.Size = UDim2.fromOffset(130, u143.wide and 40 or 38);
            v491.Activated:Connect(function() -- Line: 1664
                -- upvalues: u487 (copy), u486 (copy), u126 (ref), GameAudio (ref), send (ref), u483 (copy)
                if u487 and not (u486 or u126) then
                    GameAudio.Play("BattleSkillConfirm");
                    send("Claim", u483);
                end;
            end);
            u292 = u292 + ((u143.wide and 54 or 48) + 6);
        end;

        if v472.pick5 then
            u292 = u292 + 8;
            local v493 = u143.text + 1;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Pick5";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT;
            TextLabel8.Text = "Rift World 1 IV cleared: pick your 5★ Starlight Charm";
            TextLabel8.TextSize = v493;
            TextLabel8.TextColor3 = Color3_fromRGB_ret13;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = ScrollingFrame2;
            TextLabel8.Position = UDim2.fromOffset(12, u292);
            TextLabel8.Size = UDim2.fromOffset(v476, 22);
            u292 = u292 + 28;
            local v494 = {};

            for _, v in ipairs(StarlightCharmsConfig.LIST) do
                if v.rarity == 5 and not v.limited then
                    table.insert(v494, v);
                end;
            end;

            local v495 = u143.wide and 4 or 2;
            local math_floor_ret = math.floor((v476 - (v495 - 1) * 8) / v495);

            for i, v in ipairs(v494) do
                local name = v.name;
                local small = u143.small;
                local v496, v497 = GameConsole.PixelButton(ScrollingFrame2, "Charm" .. v.id, Color3_fromRGB_ret5);
                v496.Selectable = true;
                v496.ZIndex = 6;
                v497.ZIndex = 7;
                v497.FontFace = FONT_SEMI;
                v497.Text = name;
                v497.TextSize = small;
                v496.Position = UDim2.fromOffset(12 + (i - 1) % v495 * (math_floor_ret + 8), u292 + (i - 1) // v495 * (u143.button + 8));
                v496.Size = UDim2.fromOffset(math_floor_ret, u143.button);
                v496.Activated:Connect(function() -- Line: 1690
                    -- upvalues: u126 (ref), GameAudio (ref), send (ref), v (copy)
                    if u126 then
                        return;
                    end;

                    GameAudio.Play("BattleSkillConfirm");
                    send("PickCharm", v.id);
                end);
            end;

            u292 = u292 + (math.ceil(#v494 / v495) * (u143.button + 8) + 4);
        end;

        u292 = u292 + 8;
        local v498 = u143.text + 1;
        local TextLabel8 = Instance.new("TextLabel");
        TextLabel8.Name = "FirstClears";
        TextLabel8.BackgroundTransparency = 1;
        TextLabel8.FontFace = FONT;
        TextLabel8.Text = "First clears (once each)";
        TextLabel8.TextSize = v498;
        TextLabel8.TextColor3 = Color3_new_ret;
        TextLabel8.TextStrokeTransparency = 1;
        TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel8.TextWrapped = true;
        TextLabel8.ZIndex = 6;
        TextLabel8.Parent = ScrollingFrame2;
        TextLabel8.Position = UDim2.fromOffset(12, u292);
        TextLabel8.Size = UDim2.fromOffset(v476, 20);
        u292 = u292 + 26;

        for i, v in ipairs(RiftConfig.WORLDS) do
            local v499 = (v472.worlds or {})[i] or {};
            local v500 = v.name .. " · " .. v.place;
            local small = u143.small;
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "World" .. i;
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_SEMI;
            TextLabel9.Text = v500;
            TextLabel9.TextSize = small;
            TextLabel9.TextColor3 = Color3_fromRGB_ret13;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel9.TextWrapped = true;
            TextLabel9.ZIndex = 6;
            TextLabel9.Parent = ScrollingFrame2;
            TextLabel9.Position = UDim2.fromOffset(12, u292);
            TextLabel9.Size = UDim2.fromOffset(v476, 16);
            u292 = u292 + 20;
            local v501 = not u143.wide and 3 or math.max(4, #v.difficulties);
            local math_floor_ret = math.floor((v476 - (v501 - 1) * 8) / v501);
            local v502 = i;

            for i2, v2 in ipairs(v.difficulties) do
                local v503 = table.find(v499.cleared or {}, i2) ~= nil;
                local v504 = GameConsole.Box("ImageLabel", ScrollingFrame2, "Clear" .. v502 .. "_" .. i2, Color3_fromRGB_ret4, 0);
                v504.ZIndex = 4;
                local ChatFill10 = v504:FindFirstChild("ChatFill");

                if ChatFill10 and ChatFill10:IsA("GuiObject") then
                    ChatFill10.ZIndex = 4;
                end;

                v504.Position = UDim2.fromOffset(12 + (i2 - 1) % v501 * (math_floor_ret + 8), u292 + (i2 - 1) // v501 * 54);
                v504.Size = UDim2.fromOffset(math_floor_ret, 46);
                local v505;

                if v2.firstClearItem then
                    v505 = " + " .. v2.firstClearItem.name;
                else
                    v505 = v2.pick5 and " + 5★ Charm" or "";
                end;

                local string_format_ret2 = string.format("%s · %d Lunarium%s", v2.name, v2.firstClear, v505);
                local small2 = u143.small;
                local v506;

                if v503 then
                    v506 = Color3_fromRGB_ret;
                elseif v2.firstClearItem then
                    v506 = Color3_fromRGB_ret13;
                else
                    v506 = Color3_new_ret;
                end;

                local TextLabel10 = Instance.new("TextLabel");
                TextLabel10.Name = "Text";
                TextLabel10.BackgroundTransparency = 1;
                TextLabel10.FontFace = FONT_SEMI;
                TextLabel10.Text = string_format_ret2;
                TextLabel10.TextSize = small2;
                TextLabel10.TextColor3 = v506;
                TextLabel10.TextStrokeTransparency = 1;
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel10.TextWrapped = true;
                TextLabel10.ZIndex = 6;
                TextLabel10.Parent = v504;
                TextLabel10.Position = UDim2.fromOffset(10, 5);
                TextLabel10.Size = UDim2.fromOffset(math_floor_ret - 20, 18);
                TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
                local small3 = u143.small;
                local v507;

                if v503 then
                    v507 = Color3_fromRGB_ret13;
                else
                    v507 = Color3_fromRGB_ret;
                end;

                local TextLabel11 = Instance.new("TextLabel");
                TextLabel11.Name = "State";
                TextLabel11.BackgroundTransparency = 1;
                TextLabel11.FontFace = FONT_MEDIUM;
                TextLabel11.Text = v503 and "Cleared" or "Not yet";
                TextLabel11.TextSize = small3;
                TextLabel11.TextColor3 = v507;
                TextLabel11.TextStrokeTransparency = 1;
                TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel11.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel11.TextWrapped = true;
                TextLabel11.ZIndex = 6;
                TextLabel11.Parent = v504;
                TextLabel11.Position = UDim2.fromOffset(10, 24);
                TextLabel11.Size = UDim2.fromOffset(math_floor_ret - 20, 16);
            end;

            u292 = u292 + (math.ceil(#v.difficulties / v501) * 54 + 6);
        end;

        u292 = u292 + 4;
    end;

    local function renderJournal() -- Line: 1737
        -- upvalues: u122 (ref), RiftBlessings (ref), RiftConfig (ref), EnemyBestiary (ref), roomHeading (copy), u143 (ref), ScrollingFrame2 (copy), Color3_new_ret (ref), FONT (ref), u292 (ref), Color3_fromRGB_ret4 (ref), GameConsole (ref), mark (ref), Color3_fromRGB_ret21 (ref), enemyIcon (ref), label (ref), Color3_fromRGB_ret (ref)
        local v508 = u122;
        local v509 = v508.progress and v508.progress.journal or {};
        local v510 = {};
        local v511 = {};

        for i, v in ipairs(RiftBlessings.LIST) do
            local v512 = {
                name = v.name,
                family = v.family,
                found = RiftConfig.Has(tonumber(v509.b) or 0, i)
            };
            table.insert(v510, v512);
        end;

        table.insert(v511, { "Blessings", RiftConfig.JOURNAL.blessing, v510 });
        local v513 = {};

        for i, v in ipairs(RiftConfig.KEEPSAKES) do
            if not v.later then
                local v514 = {
                    name = v.name,
                    found = RiftConfig.Has(tonumber(v509.k) or 0, i)
                };
                table.insert(v513, v514);
            end;
        end;

        table.insert(v511, { "Keepsakes", RiftConfig.JOURNAL.keepsake, v513 });
        local v515 = {};

        for i, v in ipairs(RiftConfig.MYSTERIES) do
            local v516 = {
                name = v.title,
                found = RiftConfig.Has(tonumber(v509.m) or 0, i)
            };
            table.insert(v515, v516);
        end;

        table.insert(v511, { "Mystery rooms", RiftConfig.JOURNAL.mystery, v515 });
        local v517 = {};

        for i, v in ipairs(RiftConfig.BOSSES) do
            local v518 = EnemyBestiary.Get(v);
            local v519 = {};
            local v520;

            if v518 then
                v520 = v518.name;
            else
                v520 = v;
            end;

            v519.name = v520;
            local v521;

            if v518 then
                v521 = v518.id;
            else
                v521 = nil;
            end;

            v519.enemy = v521;
            v519.found = RiftConfig.Has(tonumber(v509.x) or 0, i);
            table.insert(v517, v519);
        end;

        table.insert(v511, { "Bosses beaten", RiftConfig.JOURNAL.boss, v517 });
        local v522 = 0;
        local v523 = 0;
        local v524 = 0;
        local v525 = 0;

        for _, v in ipairs(v511) do
            local v526 = v;

            for _, v2 in ipairs(v[3]) do
                v522 = v522 + 1;
                v523 = v523 + v526[2];

                if v2.found then
                    v524 = v524 + 1;
                    v525 = v525 + v526[2];
                end;
            end;
        end;

        roomHeading("Rift Journal", string.format("%d of %d found. %d of %d Lunarium earned: each new find pays once.", v524, v522, v525, v523));
        local v527 = u143.roomW - 48;

        for _, v in ipairs(v511) do
            local string_format_ret = string.format("%s · %d Lunarium each", v[1], v[2]);
            local text = u143.text;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Section";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = string_format_ret;
            TextLabel7.TextSize = text;
            TextLabel7.TextColor3 = Color3_new_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = ScrollingFrame2;
            TextLabel7.Position = UDim2.fromOffset(12, u292);
            TextLabel7.Size = UDim2.fromOffset(v527, 20);
            u292 = u292 + 26;
            local math_floor_ret = math.floor((v527 + 6) / ((u143.wide and 168 or 140) + 6));
            local math_max_ret = math.max(1, math_floor_ret);

            if v[3][1] and v[3][1].enemy then
                math_max_ret = math.max(1, math_max_ret // 2);
            end;

            local math_floor_ret2 = math.floor((v527 - (math_max_ret - 1) * 6) / math_max_ret);

            for i, v2 in ipairs(v[3]) do
                local v528;

                if v2.found then
                    v528 = Color3.fromRGB(24, 76, 98);
                else
                    v528 = Color3_fromRGB_ret4;
                end;

                local v529 = GameConsole.Box("ImageLabel", ScrollingFrame2, "Entry", v528, 0);
                v529.ZIndex = 4;
                local ChatFill10 = v529:FindFirstChild("ChatFill");

                if ChatFill10 and ChatFill10:IsA("GuiObject") then
                    ChatFill10.ZIndex = 4;
                end;

                v529.Position = UDim2.fromOffset(12 + (i - 1) % math_max_ret * (math_floor_ret2 + 6), u292 + (i - 1) // math_max_ret * 34);
                v529.Size = UDim2.fromOffset(math_floor_ret2, 30);
                local v530 = 8;

                if v2.family then
                    local v531;

                    if v2.found then
                        v531 = nil;
                    else
                        v531 = Color3_fromRGB_ret21;
                    end;

                    mark(v529, v2.family, 16, v531).Position = UDim2.fromOffset(8, 7);
                    v530 = 30;
                elseif v2.enemy then
                    local v532 = enemyIcon(v529, v2.enemy, 22);
                    v532.Position = UDim2.fromOffset(6, 4);

                    if v2.found then
                        v530 = 32;
                    else
                        v532.ImageTransparency = 0.6;
                        v530 = 32;
                    end;
                end;

                local v533;

                if v2.found then
                    v533 = Color3_new_ret;
                else
                    v533 = Color3_fromRGB_ret;
                end;

                local v534 = label(v529, "Name", v2.name, u143.small, v533, v2.found and "semi" or true);
                v534.Position = UDim2.fromOffset(v530, 7);
                v534.Size = UDim2.fromOffset(math_floor_ret2 - v530 - 6, 18);
                v534.TextTruncate = Enum.TextTruncate.AtEnd;
            end;

            u292 = u292 + (math.ceil(#v[3] / math_max_ret) * 34 + 10);
        end;
    end;

    local function walked() -- Line: 1813
        -- upvalues: u122 (ref)
        local v535;

        if u122 == nil then
            v535 = false;
        else
            v535 = u122.inRoom ~= nil;
        end;

        return v535;
    end;

    local function roomButton(p536: string, p537: number?) -- Line: 1817
        -- upvalues: u143 (ref), u122 (ref), GameAudio (ref), u91 (copy), GameConsole (ref), u292 (ref), actionButton (copy), u140 (ref), u126 (ref), send (copy)
        local v538 = u143.wide and 260 or 220;
        local math_floor_ret = math.floor((u143.roomW - 12 - v538) / 2);

        if u122 and u122.inRoom then
            local function v539() -- Line: 1821
                -- upvalues: GameAudio (ref), u91 (ref)
                GameAudio.Play("BattleSelect");
                u91.Close();
            end;

            if p537 == nil then
                actionButton(p536, "Back to the room", GameConsole.ACCENT, math_floor_ret, v538, v539);
                u292 = u292 + (u143.button + 10);
            else
                local v540 = u292;
                u292 = p537 + 2;
                actionButton(p536, "Back to room", GameConsole.ACCENT, u143.roomW - 24 - 150, 150, v539, nil);
                u292 = v540;
            end;

            u140 = v539;

            return;
        end;

        local function v541() -- Line: 1833
            -- upvalues: u126 (ref), GameAudio (ref), send (ref)
            if u126 then
                return;
            end;

            GameAudio.Play("BattleSkillConfirm");
            send("Enter");
        end;

        if p537 == nil then
            actionButton(p536, u126 and "Entering..." or "Enter the room", GameConsole.ACCENT, math_floor_ret, v538, v541, not u126);
            u292 = u292 + (u143.button + 10);
        else
            local v542 = u292;
            u292 = p537 + 2;
            actionButton(p536, u126 and "Entering..." or "Enter room", GameConsole.ACCENT, u143.roomW - 24 - 150, 150, v541, not u126);
            u292 = v542;
        end;

        u140 = v541;
    end;

    local function renderTreasure(p543: table) -- Line: 1848
        -- upvalues: u292 (ref), u143 (ref), roomHeading (copy), ScrollingFrame2 (copy), u6 (ref), enemyIcon (ref), itemIcon (ref), roomButton (copy)
        local v544 = u292;
        local v545 = not u143.wide and not u143.portrait;
        roomHeading(string.format("Room %d: Treasure", p543.room), "A chest waits somewhere in this room. Walk up to it to open it: Star Motes and a Blessing.", v545 and 160 or nil);
        local v546 = u143.wide and 72 or 52;
        local v547 = ScrollingFrame2;
        local v548 = u6.treasure or 120;
        local v549;

        if v548 < 0 then
            v549 = enemyIcon(v547, -v548, v546);
        else
            v549 = itemIcon(v547, v548, v546);
        end;

        v549.Position = UDim2.fromOffset(math.floor((u143.roomW - 12 - v546) / 2), u292);
        u292 = u292 + (v546 + 14);

        if not v545 then
            v544 = nil;
        end;

        roomButton("Room", v544);
    end;

    local function renderFight(p550: table) -- Line: 1860
        -- upvalues: u292 (ref), u143 (ref), RiftConfig (ref), roomHeading (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret4 (ref), GameConsole (ref), enemyIcon (ref), Color3_new_ret (ref), Color3_fromRGB_ret13 (ref), FONT_SEMI (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), elementIcon (ref), u122 (ref), roomButton (copy), GameAudio (ref), send (copy), u126 (ref), actionButton (copy), u140 (ref)
        local v551 = u292;
        local v552 = not u143.wide and not u143.portrait;
        local v553 = RiftConfig.ROOM_INFO[p550.path[p550.room] or "combat"];
        local v554 = p550.fightKind or "combat";
        local v555;

        if v554 == "boss" then
            v555 = string.format("This week\'s boss. Win to clear %s.", p550.worldName or "the Rift");
        else
            v555 = (v554 == "elite" or v554 == "golem_fight") and "Win: pick a 3★ Blessing and a Keepsake." or (v554 == "mimic" and "Win: pick a Keepsake." or "Win: pick a Blessing.");
        end;

        local string_format_ret = string.format("Room %d: %s", p550.room, not v553 and "Fight" or v553.name);

        if p550.notice then
            v555 = p550.notice .. " " .. v555;
        end;

        roomHeading(string_format_ret, v555, v552 and 160 or nil);
        local v556 = p550.enemies or {};
        local v557 = u143.wide and 72 or 48;
        local v558 = u143.wide and 150 or 110;
        local v559 = math.floor((u143.roomW - 24 - #v556 * v558) / 2) + 12;
        local math_max_ret = math.max(12, v559);

        for i, v in ipairs(v556) do
            local v560 = GameConsole.Box("ImageLabel", ScrollingFrame2, "Enemy", Color3_fromRGB_ret4, 0);
            v560.ZIndex = 4;
            local ChatFill10 = v560:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v560.Position = UDim2.fromOffset(math_max_ret + (i - 1) * v558, u292);
            v560.Size = UDim2.fromOffset(v558 - 8, v557 + (u143.wide and 64 or 50));
            enemyIcon(v560, v.id, v557).Position = UDim2.fromOffset(math.floor((v558 - 8 - v557) / 2), 6);
            local name = v.name;
            local small = u143.small;
            local v561;

            if v.tier == "normal" then
                v561 = Color3_new_ret;
            else
                v561 = Color3_fromRGB_ret13;
            end;

            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Name";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_SEMI;
            TextLabel7.Text = name;
            TextLabel7.TextSize = small;
            TextLabel7.TextColor3 = v561;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = v560;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel7.Position = UDim2.fromOffset(4, v557 + 8);
            TextLabel7.Size = UDim2.fromOffset(v558 - 16, 30);
            local v562 = v557 + (u143.wide and 40 or 30);
            local math_floor_ret = math.floor((v558 - 8 - (#(v.weaknesses or {}) * 20 + 50)) / 2);
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Weak";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = "Weak";
            TextLabel8.TextSize = 10;
            TextLabel8.TextColor3 = Color3_fromRGB_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v560;
            TextLabel8.Position = UDim2.fromOffset(math_floor_ret, v562 + 2);
            TextLabel8.Size = UDim2.fromOffset(46, 14);

            for i2, v2 in ipairs(v.weaknesses or {}) do
                elementIcon(v560, v2, 16).Position = UDim2.fromOffset(math_floor_ret + 46 + (i2 - 1) * 20, v562);
            end;
        end;

        u292 = u292 + (v557 + (u143.wide and 64 or 50) + 16);
        local v563 = u122 and u122.inBattle and p550.phase == "fight";
        local v564 = p550.phase == "battle";
        local v565;

        if u122 == nil then
            v565 = false;
        else
            v565 = u122.inRoom ~= nil;
        end;

        if not v565 or v564 then
            local function v566() -- Line: 1911
                -- upvalues: GameAudio (ref), send (ref)
                GameAudio.Play("BattleSkillConfirm");
                send("Fight");
            end;

            local v567 = v564 and "Fighting..." or (u126 and "Starting..." or (v563 and "Finish your current battle first" or "Fight"));

            if v552 then
                local v568 = u292;
                u292 = v551 + 2;
                actionButton("Fight", v564 and "Fighting..." or (u126 and "Starting..." or (v563 and "In battle" or "Fight")), GameConsole.ACCENT, u143.roomW - 24 - 150, 150, v566, not v564 and not v563);
                u292 = v568;
            else
                local v569 = u143.wide and 260 or 220;
                local ACCENT = GameConsole.ACCENT;
                local math_floor_ret = math.floor((u143.roomW - 12 - v569) / 2);
                actionButton("Fight", v567, ACCENT, math_floor_ret, v569, v566, not v564 and not v563);
                u292 = u292 + (u143.button + 10);
            end;

            if not (v564 or v563) then
                u140 = v566;
            end;

            return;
        end;

        local small = u143.small;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Hint";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_MEDIUM;
        TextLabel7.Text = v554 == "boss" and "Walk up to the boss and punch it to fight." or "Punch it to fight.";
        TextLabel7.TextSize = small;
        TextLabel7.TextColor3 = Color3_fromRGB_ret;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = ScrollingFrame2;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel7.Position = UDim2.fromOffset(12, u292);
        TextLabel7.Size = UDim2.fromOffset(u143.roomW - 36, 34);
        u292 = u292 + 40;

        if not v552 then
            v551 = nil;
        end;

        roomButton("Room", v551);
    end;

    local function renderClear(p570: table) -- Line: 1929
        -- upvalues: u292 (ref), u143 (ref), RiftConfig (ref), roomHeading (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret4 (ref), GameConsole (ref), enemyIcon (ref), Color3_fromRGB_ret (ref), Color3_new_ret (ref), Color3_fromRGB_ret13 (ref), FONT_SEMI (ref), FONT_MEDIUM (ref), roomButton (copy)
        local v571 = u292;
        local v572 = not u143.wide and not u143.portrait;
        local v573 = RiftConfig.ROOM_INFO[p570.path[p570.room] or "combat"];
        local v574 = tonumber(p570.left) or 0;
        local v575 = tonumber(p570.total) or 0;
        local v576 = p570.path[p570.room] == "elite" and "Clear it for a 3★ Blessing and a Keepsake." or "Clear it for a Blessing.";
        roomHeading(string.format("Room %d: %s", p570.room, not v573 and "Fight" or v573.name), string.format("%d of %d roaming enemies left. The portals open once they\'re all beaten. %s", v574, v575, v576), v572 and 160 or nil);
        local v577 = p570.roamers or {};
        local v578 = u143.wide and 64 or 44;
        local v579 = u143.wide and 150 or 104;
        local v580 = math.floor((u143.roomW - 24 - #v577 * v579) / 2) + 12;
        local math_max_ret = math.max(12, v580);

        for i, v in ipairs(v577) do
            local v581 = GameConsole.Box("ImageLabel", ScrollingFrame2, "Roamer", Color3_fromRGB_ret4, 0);
            v581.ZIndex = 4;
            local ChatFill10 = v581:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v581.Position = UDim2.fromOffset(math_max_ret + (i - 1) * v579, u292);
            v581.Size = UDim2.fromOffset(v579 - 8, v578 + (u143.wide and 60 or 48));
            local v582 = enemyIcon(v581, v.id, v578);
            v582.Position = UDim2.fromOffset(math.floor((v579 - 8 - v578) / 2), 6);
            v582.ImageTransparency = v.beaten and 0.65 or 0;
            local name = v.name;
            local small = u143.small;
            local v583;

            if v.beaten then
                v583 = Color3_fromRGB_ret;
            elseif v.tier == "normal" then
                v583 = Color3_new_ret;
            else
                v583 = Color3_fromRGB_ret13;
            end;

            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Name";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_SEMI;
            TextLabel7.Text = name;
            TextLabel7.TextSize = small;
            TextLabel7.TextColor3 = v583;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = v581;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel7.Position = UDim2.fromOffset(4, v578 + 8);
            TextLabel7.Size = UDim2.fromOffset(v579 - 16, 30);
            local v584 = v.beaten and "Beaten" or (v.tier == "elite" and "Elite" or "Roaming");
            local v585;

            if v.beaten then
                v585 = Color3_fromRGB_ret13;
            else
                v585 = Color3_fromRGB_ret;
            end;

            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Status";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = v584;
            TextLabel8.TextSize = 10;
            TextLabel8.TextColor3 = v585;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v581;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel8.Position = UDim2.fromOffset(4, v578 + (u143.wide and 38 or 30));
            TextLabel8.Size = UDim2.fromOffset(v579 - 16, 14);
        end;

        u292 = u292 + (v578 + (u143.wide and 60 or 48) + 14);
        local small = u143.small;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Hint";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_MEDIUM;
        TextLabel7.Text = "Punch an enemy first for a Head Start; if it touches you first, you\'re Ambushed. Jump to another ledge to get away.";
        TextLabel7.TextSize = small;
        TextLabel7.TextColor3 = Color3_fromRGB_ret;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = ScrollingFrame2;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel7.Position = UDim2.fromOffset(12, u292);
        TextLabel7.Size = UDim2.fromOffset(u143.roomW - 36, 34);
        u292 = u292 + 40;

        if not v572 then
            v571 = nil;
        end;

        roomButton("Room", v571);
    end;

    local function renderDoors(p586: table) -- Line: 1969
        -- upvalues: u292 (ref), u122 (ref), u143 (ref), roomHeading (copy), RiftConfig (ref), ScrollingFrame2 (copy), Color3_fromRGB_ret4 (ref), GameConsole (ref), Color3_fromRGB_ret13 (ref), Color3_new_ret (ref), roomIcon (ref), u128 (ref), FONT (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), FONT_SEMI (ref), u126 (ref), GameAudio (ref), send (copy), u141 (copy), u140 (ref), roomButton (copy)
        local v587 = u292;
        local v588 = p586.room + 1;
        local v589;

        if u122 == nil then
            v589 = false;
        else
            v589 = u122.inRoom ~= nil;
        end;

        local v590 = v589 and not u143.wide and not u143.portrait;

        if v589 then
            roomHeading(v588 == RiftConfig.BOSS_ROOM and "The boss is waiting" or string.format("Room %d: pick a portal", v588), not p586.notice and "Walk into a Rift Portal to go on." or p586.notice .. " Walk into a Rift Portal to go on.", v590 and 160 or nil);
        else
            roomHeading(v588 == RiftConfig.BOSS_ROOM and "The boss is waiting" or string.format("Room %d: pick a door", v588), p586.notice);
        end;

        local v591 = p586.doors or {};
        local v592 = u143.wide and 20 or 10;
        local v593 = u143.wide and 300 or 220;
        local v594 = (u143.roomW - 24 - v592 * (#v591 - 1)) / math.max(1, #v591);
        local math_floor_ret = math.floor(v594);
        local math_min_ret = math.min(v593, math_floor_ret);
        local v595 = u143.wide and 210 or 150;
        local math_floor_ret2 = math.floor((u143.roomW - 12 - (math_min_ret * #v591 + v592 * (#v591 - 1))) / 2);

        for i, v in ipairs(v591) do
            local v596 = RiftConfig.ROOM_INFO[v];
            local v597 = GameConsole.Box("ImageButton", ScrollingFrame2, "Door" .. i, Color3_fromRGB_ret4, 0);
            v597.ZIndex = 4;
            local ChatFill10 = v597:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v597.Selectable = true;
            v597.Position = UDim2.fromOffset(math_floor_ret2 + (i - 1) * (math_min_ret + v592), u292);
            v597.Size = UDim2.fromOffset(math_min_ret, v595);
            local v598;

            if v == "elite" or v == "boss" then
                v598 = Color3_fromRGB_ret13;
            else
                v598 = Color3_new_ret;
            end;

            v597.ImageColor3 = v598;
            GameConsole.Pressable(v597);
            local v599 = u143.wide and 64 or 44;
            local v600;

            if u122 and typeof(u122.run) == "table" then
                v600 = u122.run;
            else
                v600 = nil;
            end;

            local v601;

            if v600 and v600.boss then
                v601 = v600.boss;
            else
                local v602 = u128;
                local v603 = u122 and u122.progress;

                if v603 then
                    v603 = v603.worlds;
                end;

                local v604;

                if typeof(v603) == "table" then
                    v604 = v603[v602];
                else
                    v604 = nil;
                end;

                v601 = (v604 or {}).boss or u122 and u122.boss;
            end;

            roomIcon(v597, v, v601, v599).Position = UDim2.fromOffset(math.floor((math_min_ret - v599) / 2), 12);
            local v605;

            if v596 then
                v605 = v596.name;
            else
                v605 = v;
            end;

            local v606 = u143.wide and 19 or 15;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Name";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = v605;
            TextLabel7.TextSize = v606;
            TextLabel7.TextColor3 = Color3_new_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = v597;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel7.Position = UDim2.fromOffset(8, v599 + 20);
            TextLabel7.Size = UDim2.fromOffset(math_min_ret - 16, 24);
            local v607 = not v596 and "" or v596.about;
            local small = u143.small;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "About";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = v607;
            TextLabel8.TextSize = small;
            TextLabel8.TextColor3 = Color3_fromRGB_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v597;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel8.Position = UDim2.fromOffset(10, v599 + 46);
            TextLabel8.Size = UDim2.fromOffset(math_min_ret - 20, 40);

            if v596 and v596.points > 0 then
                local string_format_ret = string.format("+%d Rift Points", v596.points);
                local small2 = u143.small;
                local TextLabel9 = Instance.new("TextLabel");
                TextLabel9.Name = "Points";
                TextLabel9.BackgroundTransparency = 1;
                TextLabel9.FontFace = FONT_SEMI;
                TextLabel9.Text = string_format_ret;
                TextLabel9.TextSize = small2;
                TextLabel9.TextColor3 = Color3_fromRGB_ret13;
                TextLabel9.TextStrokeTransparency = 1;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel9.TextWrapped = true;
                TextLabel9.ZIndex = 6;
                TextLabel9.Parent = v597;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel9.Position = UDim2.fromOffset(8, v595 - 26);
                TextLabel9.Size = UDim2.fromOffset(math_min_ret - 16, 18);
            end;

            if not v589 then
                local function v608() -- Line: 2013
                    -- upvalues: u126 (ref), GameAudio (ref), send (ref), i (copy)
                    if u126 then
                        return;
                    end;

                    GameAudio.Play("BattleSelect");
                    send("Door", i);
                end;

                v597.Activated:Connect(v608);

                if i <= 4 then
                    u141[i] = v608;
                end;

                if #v591 == 1 then
                    u140 = v608;
                end;
            end;
        end;

        u292 = u292 + (v595 + 12);

        if p586.nextDoors then
            local v609 = {};

            for _, v in ipairs(p586.nextDoors) do
                local v610 = RiftConfig.ROOM_INFO[v];
                local v611;

                if v610 then
                    v611 = v610.name;
                else
                    v611 = v;
                end;

                table.insert(v609, v611);
            end;

            local v612 = "Star Compass: after this, " .. table.concat(v609, " or ") .. ".";
            local small = u143.small;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Compass";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_MEDIUM;
            TextLabel7.Text = v612;
            TextLabel7.TextSize = small;
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = ScrollingFrame2;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel7.Position = UDim2.fromOffset(12, u292);
            TextLabel7.Size = UDim2.fromOffset(u143.roomW - 36, 18);
            u292 = u292 + 24;
        end;

        if v589 then
            if not v590 then
                v587 = nil;
            end;

            roomButton("Room", v587);
        end;
    end;

    local function renderPick(u613: table) -- Line: 2039
        -- upvalues: u138 (ref), u292 (ref), roomHeading (copy), u143 (ref), GameAudio (ref), send (copy), actionButton (copy), Color3_fromRGB_ret5 (ref), u142 (ref), cardRow (copy)
        local u614 = u613.offer or {};
        local u615 = u614.kind == "keepsake";
        local v616 = (u614.kind or "") .. u613.room;

        for _, v in ipairs(u614.cards or {}) do
            v616 = v616 .. v.id;
        end;

        local v617 = v616 ~= u138;
        u138 = v616;
        local v618 = u292;
        roomHeading(u615 and "Pick a Keepsake" or "Pick a Blessing", u613.notice);
        local v619 = u614.cards or {};
        local v620 = u143.wide and 250 or 172;

        local function extras(p621: number, p622: boolean) -- Line: 2052
            -- upvalues: u615 (copy), u614 (copy), u613 (copy), u143 (ref), u292 (ref), GameAudio (ref), send (ref), actionButton (ref), Color3_fromRGB_ret5 (ref), u142 (ref)
            if u615 then
                return;
            end;

            local v623 = tonumber(u614.rerollCost) or 0;
            local v624 = v623 == 0 and true or v623 <= (u613.motes or 0);
            local v625 = v623 == 0 and "Reroll · free" or string.format("Reroll · %d Motes", v623);
            local string_format_ret = string.format("Skip · +%d Motes", tonumber(u614.skipMotes) or 15);
            local v626 = u143.wide and 190 or 130;
            local v627 = u143.wide and 190 or 150;
            local v628 = u292;
            u292 = p621;
            local v629;

            if p622 then
                v629 = math.floor(u143.roomW / 2) - v626 - 14;
            else
                v629 = u143.roomW - 24 - v627 - 8 - v626;
            end;

            local v630;

            if p622 then
                v630 = math.floor(u143.roomW / 2) + 2;
            else
                v630 = u143.roomW - 24 - v627;
            end;

            local function v631() -- Line: 2064
                -- upvalues: GameAudio (ref), send (ref)
                GameAudio.Play("BattleSelect");
                send("Reroll");
            end;

            actionButton("Reroll", v625, Color3_fromRGB_ret5, v629, v626, v631, v624);

            if v624 then
                u142 = v631;
            end;

            actionButton("Skip", string_format_ret, Color3_fromRGB_ret5, v630, v627, function() -- Line: 2070
                -- upvalues: GameAudio (ref), send (ref)
                GameAudio.Play("BattleSelect");
                send("Skip");
            end);
            u292 = v628;
        end;

        if not u143.wide then
            extras(v618 + 2, false);
        end;

        if u143.wide then
            local v632 = math.floor((u143.roomH - (v620 + u143.button + 30)) / 2) - 10;
            u292 = math.max(u292 + 8, v632);
        end;

        cardRow(v619, v620, function(p633) -- Line: 2081
            -- upvalues: GameAudio (ref), send (ref)
            GameAudio.Play("BattleSkillConfirm");
            send("Pick", p633);
        end, false, u613, v617);

        if u143.wide then
            extras(u292, true);
            u292 = u292 + (u143.button + 10);
        end;
    end;

    local function renderMystery(p634: table) -- Line: 2091
        -- upvalues: roomHeading (copy), u292 (ref), u143 (ref), GameAudio (ref), send (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret4 (ref), GameConsole (ref), Color3_new_ret (ref), FONT_SEMI (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), u126 (ref), u141 (copy), u140 (ref)
        local v635 = p634.mystery or {};
        roomHeading(v635.title or "Mystery", v635.text);
        u292 = u292 + 6;
        local math_min_ret = math.min(u143.roomW - 48, u143.wide and 520 or 420);
        local math_floor_ret = math.floor((u143.roomW - 12 - math_min_ret) / 2);

        for i, v in ipairs(v635.choices or {}) do
            local function v636() -- Line: 2098
                -- upvalues: GameAudio (ref), send (ref), i (copy)
                GameAudio.Play("BattleSelect");
                send("Choose", i);
            end;

            local v637;

            if i == 1 then
                v637 = Color3.fromRGB(36, 96, 122);
            else
                v637 = Color3_fromRGB_ret4;
            end;

            local v638 = GameConsole.Box("ImageButton", ScrollingFrame2, "Choice" .. i, v637, 0);
            v638.ZIndex = 4;
            local ChatFill10 = v638:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v638.Selectable = true;
            local v639;

            if i == 1 then
                v639 = GameConsole.ACCENT;
            else
                v639 = Color3_new_ret;
            end;

            v638.ImageColor3 = v639;
            v638.Position = UDim2.fromOffset(math_floor_ret, u292);
            v638.Size = UDim2.fromOffset(math_min_ret, u143.wide and 70 or 58);
            GameConsole.Pressable(v638);
            local label2 = v.label;
            local v640 = u143.text + 2;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Label";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_SEMI;
            TextLabel7.Text = label2;
            TextLabel7.TextSize = v640;
            TextLabel7.TextColor3 = Color3_new_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = v638;
            TextLabel7.Position = UDim2.fromOffset(16, 10);
            TextLabel7.Size = UDim2.fromOffset(math_min_ret - 32, 22);
            local detail = v.detail;
            local small = u143.small;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Detail";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = detail;
            TextLabel8.TextSize = small;
            TextLabel8.TextColor3 = Color3_fromRGB_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v638;
            TextLabel8.Position = UDim2.fromOffset(16, u143.wide and 36 or 32);
            TextLabel8.Size = UDim2.fromOffset(math_min_ret - 32, 30);
            v638.Activated:Connect(function() -- Line: 2114
                -- upvalues: u126 (ref), GameAudio (ref), send (ref), i (copy)
                if not u126 then
                    GameAudio.Play("BattleSelect");
                    send("Choose", i);
                end;
            end);
            u141[i] = v636;

            if i == 1 then
                u140 = v636;
            end;

            u292 = u292 + ((u143.wide and 70 or 58) + 10);
        end;
    end;

    local function renderRest(p641: table) -- Line: 2123
        -- upvalues: u292 (ref), roomHeading (copy), ScrollingFrame2 (copy), u143 (ref), Color3_new_ret (ref), FONT (ref), cardGrid (copy), GameAudio (ref), send (copy), GameConsole (ref), actionButton (copy), u140 (ref)
        local v642 = u292;
        roomHeading("Rest", p641.notice or "Every pet is healed and back on its feet.", 160);
        local string_format_ret = string.format("Shop · you have %d Star Motes", p641.motes or 0);
        local v643 = u143.text + 1;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Shop";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT;
        TextLabel7.Text = string_format_ret;
        TextLabel7.TextSize = v643;
        TextLabel7.TextColor3 = Color3_new_ret;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = ScrollingFrame2;
        TextLabel7.Position = UDim2.fromOffset(12, u292);
        TextLabel7.Size = UDim2.fromOffset(u143.roomW - 40, 20);
        u292 = u292 + 28;
        cardGrid(p641.shop or {}, u143.wide and 240 or 168, function(p644) -- Line: 2131
            -- upvalues: GameAudio (ref), send (ref)
            GameAudio.Play("BattleSelect");
            send("Buy", p644);
        end, p641);

        local function v645() -- Line: 2135
            -- upvalues: GameAudio (ref), send (ref)
            GameAudio.Play("BattleSkillConfirm");
            send("Continue");
        end;

        local v646 = u292;
        u292 = v642 + 2;
        actionButton("OnToBoss", "On to the boss", GameConsole.ACCENT, u143.roomW - 24 - 150, 150, v645, nil);
        u292 = v646;
        u140 = v645;
    end;

    local function renderDone(p647: table) -- Line: 2143
        -- upvalues: u292 (ref), u143 (ref), roomHeading (copy), RiftConfig (ref), ScrollingFrame2 (copy), Color3_fromRGB_ret4 (ref), GameConsole (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), Color3_fromRGB_ret13 (ref), Color3_new_ret (ref), FONT_SEMI (ref), u122 (ref), RiftRankConfig (ref), RiftRankedView (ref), StarlightChrome (ref), Color3_fromRGB_ret10 (ref), FONT (ref), InventoryChrome (ref), Color3_fromRGB_ret11 (ref), pop (ref), actionButton (copy), Color3_fromRGB_ret5 (ref), GameAudio (ref), send (copy), u140 (ref)
        local v648;

        if p647.outcome == "won" then
            v648 = string.format("You cleared %s!", p647.worldName or "the Starlight Rift");
        elseif p647.outcome == "left" then
            v648 = string.format("You left the run in room %d.", p647.room);
        else
            v648 = string.format("The run ended in room %d.", p647.room);
        end;

        local v649 = u292;
        local v650 = not u143.wide;
        roomHeading(v648, p647.notice, v650 and 160 or nil);
        local v651 = {};
        local v652 = {};
        local string_format = string.format;
        local v653;

        if p647.outcome == "won" then
            v653 = RiftConfig.ROOMS;
        else
            v653 = math.max(0, p647.room - 1);
        end;

        v652[1], v652[2] = "Rooms cleared", string_format("%d of %d", v653, RiftConfig.ROOMS);
        v651[1], v651[2], v651[3] = v652, { "Rift Points", (tostring(p647.points or 0)) }, { "Blessings", (tostring(#(p647.blessings or {}))) };

        for _, v in ipairs(v651) do
            local v654 = GameConsole.Box("ImageLabel", ScrollingFrame2, "Stat", Color3_fromRGB_ret4, 0);
            v654.ZIndex = 4;
            local ChatFill10 = v654:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 4;
            end;

            v654.Position = UDim2.fromOffset(12, u292);
            v654.Size = UDim2.fromOffset(math.min(420, u143.roomW - 36), 36);
            local v655 = v[1];
            local text = u143.text;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Name";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_MEDIUM;
            TextLabel7.Text = v655;
            TextLabel7.TextSize = text;
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel7.TextWrapped = true;
            TextLabel7.ZIndex = 6;
            TextLabel7.Parent = v654;
            TextLabel7.Position = UDim2.fromOffset(12, 9);
            TextLabel7.Size = UDim2.fromOffset(200, 18);
            local v656 = v[2];
            local v657 = u143.text + 1;
            local v658;

            if v[1] == "Rift Points" then
                v658 = Color3_fromRGB_ret13;
            else
                v658 = Color3_new_ret;
            end;

            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Value";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = v656;
            TextLabel8.TextSize = v657;
            TextLabel8.TextColor3 = v658;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v654;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel8.Position = UDim2.fromOffset(0, 8);
            TextLabel8.Size = UDim2.new(1, -12, 0, 20);
            u292 = u292 + 42;
        end;

        local v659 = u122 and u122.progress or {};
        local string_format_ret = string.format("Weekly track: %d / %d Rift Points.", tonumber(v659.points) or 0, tonumber(v659.cap) or RiftConfig.POINT_CAP);
        local text = u143.text;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Track";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_SEMI;
        TextLabel7.Text = string_format_ret;
        TextLabel7.TextSize = text;
        TextLabel7.TextColor3 = Color3_fromRGB_ret13;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = ScrollingFrame2;
        TextLabel7.Position = UDim2.fromOffset(12, u292 + 4);
        TextLabel7.Size = UDim2.fromOffset(u143.roomW - 40, 20);
        u292 = u292 + 32;
        local v660 = u122 and u122.rankAward or p647.rankAward;

        if typeof(v660) == "table" and (tonumber(v660.delta) or 0) > 0 then
            local v661 = tonumber(v660.delta) or 0;
            local math_floor_ret = math.floor(v661);
            local v662 = tonumber(v660.rp) or 0;
            local math_floor_ret2 = math.floor(v662);
            local v663;

            if typeof(v660.pos) == "number" and v660.pos > 0 then
                v663 = math.floor(v660.pos);
            else
                v663 = nil;
            end;

            local v664 = v660.promoted == true;
            local def = RiftRankConfig.RankOf(math_floor_ret2, v663).def;
            local v665;

            if typeof(v660.newRank) == "table" then
                v665 = v660.newRank;
            else
                v665 = nil;
            end;

            local v666;

            if v665 and typeof(v665.name) == "string" then
                v666 = v665.name;
            elseif typeof(v660.newRank) == "string" then
                v666 = v660.newRank;
            else
                v666 = def.name;
            end;

            local v667;

            if v665 and typeof(v665.tier) == "number" then
                v667 = v665.tier;
            else
                v667 = def.tier;
            end;

            local v668;

            if v665 and typeof(v665.emblem) == "number" then
                v668 = v665.emblem;
            else
                v668 = def.emblem;
            end;

            local v669 = RiftRankedView.TierColor(v667);
            local math_min_ret = math.min(460, u143.roomW - 28);
            local v670 = v664 and 78 or 64;
            local v671;

            if v664 then
                v671 = StarlightChrome.Box("ImageLabel", ScrollingFrame2, "SeasonRPBanner", "starlight", Color3_fromRGB_ret10, 0);
            else
                v671 = GameConsole.Box("ImageLabel", ScrollingFrame2, "SeasonRPBanner", Color3_fromRGB_ret4, 0);
                v671.ZIndex = 4;
                local ChatFill10 = v671:FindFirstChild("ChatFill");

                if ChatFill10 and ChatFill10:IsA("GuiObject") then
                    ChatFill10.ZIndex = 4;
                end;
            end;

            v671.ZIndex = 5;
            local ChatFill10 = v671:FindFirstChild("ChatFill");

            if ChatFill10 and ChatFill10:IsA("GuiObject") then
                ChatFill10.ZIndex = 5;
            end;

            v671.Position = UDim2.fromOffset(12, u292);
            v671.Size = UDim2.fromOffset(math_min_ret, v670);
            RiftRankedView.BadgeIcon(v671, v668, 42, 7).Position = UDim2.fromOffset(12, (math.floor((v670 - 42) / 2)));
            local string_format_ret2 = string.format("+%s Season RP", RiftRankedView.Commas(math_floor_ret));
            local v672 = u143.wide and 17 or 15;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "RPDelta";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT;
            TextLabel8.Text = string_format_ret2;
            TextLabel8.TextSize = v672;
            TextLabel8.TextColor3 = Color3_fromRGB_ret13;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = v671;
            InventoryChrome.Shadow(TextLabel8);
            TextLabel8.TextWrapped = false;
            TextLabel8.Position = UDim2.fromOffset(64, v664 and 10 or 11);
            TextLabel8.Size = UDim2.fromOffset(math_min_ret - 154, 22);
            local v673 = RiftRankedView.Commas(math_floor_ret2) .. " RP";
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "RPTotal";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_SEMI;
            TextLabel9.Text = v673;
            TextLabel9.TextSize = 12;
            TextLabel9.TextColor3 = Color3_fromRGB_ret;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel9.TextWrapped = true;
            TextLabel9.ZIndex = 6;
            TextLabel9.Parent = v671;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel9.TextWrapped = false;
            TextLabel9.Position = UDim2.fromOffset(math_min_ret - 94, v664 and 12 or 13);
            TextLabel9.Size = UDim2.fromOffset(80, 18);

            if v664 then
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "PromoPill";
                Frame5.BackgroundTransparency = 1;
                Frame5.BorderSizePixel = 0;
                Frame5.ZIndex = 6;
                Frame5.Parent = v671;
                Frame5.BackgroundTransparency = 0;
                Frame5.BackgroundColor3 = Color3_fromRGB_ret11;
                Frame5.Position = UDim2.fromOffset(64, 38);
                Frame5.Size = UDim2.fromOffset(math_min_ret - 78, 26);
                local v674 = u143.wide and 13 or 12;
                local TextLabel10 = Instance.new("TextLabel");
                TextLabel10.Name = "Txt";
                TextLabel10.BackgroundTransparency = 1;
                TextLabel10.FontFace = FONT;
                TextLabel10.Text = "Promoted to " .. v666 .. "!";
                TextLabel10.TextSize = v674;
                TextLabel10.TextColor3 = Color3_fromRGB_ret13;
                TextLabel10.TextStrokeTransparency = 1;
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel10.TextWrapped = true;
                TextLabel10.ZIndex = 6;
                TextLabel10.Parent = Frame5;
                TextLabel10.TextWrapped = false;
                TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel10.Position = UDim2.fromOffset(10, 0);
                TextLabel10.Size = UDim2.new(1, -20, 1, 0);
                pop(v671, 1.06);
            else
                local TextLabel10 = Instance.new("TextLabel");
                TextLabel10.Name = "RankNow";
                TextLabel10.BackgroundTransparency = 1;
                TextLabel10.FontFace = FONT_SEMI;
                TextLabel10.Text = "Current Rank: " .. v666;
                TextLabel10.TextSize = 12;
                TextLabel10.TextColor3 = v669;
                TextLabel10.TextStrokeTransparency = 1;
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel10.TextWrapped = true;
                TextLabel10.ZIndex = 6;
                TextLabel10.Parent = v671;
                TextLabel10.TextWrapped = false;
                TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel10.Position = UDim2.fromOffset(64, 36);
                TextLabel10.Size = UDim2.fromOffset(math_min_ret - 78, 18);
            end;

            u292 = u292 + (v670 + 10);
        end;

        if p647.afterglow then
            local v675 = "Afterglow: " .. p647.afterglow .. ".";
            local v676 = u143.text - 1;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "AfterglowGot";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = v675;
            TextLabel8.TextSize = v676;
            TextLabel8.TextColor3 = Color3_new_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = ScrollingFrame2;
            TextLabel8.Position = UDim2.fromOffset(12, u292);
            TextLabel8.Size = UDim2.fromOffset(u143.roomW - 40, 36);
            u292 = u292 + 40;
        elseif p647.afterglowOpen then
            local AFTERGLOW = RiftConfig.AFTERGLOW;
            local v677 = RiftConfig.Difficulty(p647.difficulty, p647.world) or RiftConfig.WORLDS[1].difficulties[1];
            local string_format_ret2 = string.format("Afterglow: %d Relic Essence Crystals and a %d%% chance at a Starlight Charm (4★ %d%%, else 3★).", v677.dust, math.floor(v677.charm * 100 + 0.5), (math.floor(AFTERGLOW.fourStar * 100 + 0.5)));
            local small = u143.small;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "AfterglowAbout";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = string_format_ret2;
            TextLabel8.TextSize = small;
            TextLabel8.TextColor3 = Color3_fromRGB_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel8.TextWrapped = true;
            TextLabel8.ZIndex = 6;
            TextLabel8.Parent = ScrollingFrame2;
            TextLabel8.Position = UDim2.fromOffset(12, u292);
            TextLabel8.Size = UDim2.fromOffset(u143.roomW - 40, 32);
            u292 = u292 + 36;
            actionButton("Afterglow", string.format("Afterglow · %d Glow", AFTERGLOW.cost), Color3_fromRGB_ret5, 12, 220, function() -- Line: 2250
                -- upvalues: GameAudio (ref), send (ref)
                GameAudio.Play("BattleSelect");
                send("Afterglow");
            end);
            u292 = u292 + (u143.button + 8);
        end;

        local function v678() -- Line: 2256
            -- upvalues: send (ref)
            send("Close");
        end;

        if v650 then
            local v679 = u292;
            u292 = v649 + 2;
            actionButton("Close", "Close", GameConsole.ACCENT, u143.roomW - 24 - 150, 150, v678, nil);
            u292 = v679;
        else
            actionButton("Close", "Close", GameConsole.ACCENT, 12, 200, v678);
            u292 = u292 + (u143.button + 10);
        end;

        u140 = v678;
    end;

    local function renderRoom() -- Line: 2266
        -- upvalues: clear (copy), ScrollingFrame2 (copy), u292 (ref), u140 (ref), u142 (ref), u141 (copy), u122 (ref), u124 (ref), u143 (ref), Color3_fromRGB_ret16 (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), actionButton (copy), Color3_fromRGB_ret5 (ref), u91 (copy), u131 (ref), renderTabs (copy), u130 (ref), renderTrack (copy), RiftRankedView (ref), u90 (copy), u107 (copy), u126 (ref), RiftRankConfig (ref), u144 (ref), send (copy), requestRank (copy), ReplicatedStorage (ref), renderJournal (copy), renderLobby (copy), renderClear (copy), renderFight (copy), renderDoors (copy), renderTreasure (copy), renderPick (copy), renderMystery (copy), renderRest (copy), renderDone (copy)
        clear(ScrollingFrame2);
        u292 = 0;
        u140 = nil;
        u142 = nil;
        table.clear(u141);

        if u122 then
            local v680;

            if u122 and typeof(u122.run) == "table" then
                v680 = u122.run;
            else
                v680 = nil;
            end;

            if v680 then
                u131 = "pick";
            end;

            if v680 then
                if v680.phase == "clear" then
                    renderClear(v680);
                elseif v680.phase == "fight" or v680.phase == "battle" then
                    renderFight(v680);
                elseif v680.phase == "doors" then
                    renderDoors(v680);
                elseif v680.phase == "treasure" then
                    renderTreasure(v680);
                elseif v680.phase == "draft" or v680.phase == "keepsake" then
                    renderPick(v680);
                elseif v680.phase == "mystery" then
                    renderMystery(v680);
                elseif v680.phase == "rest" then
                    renderRest(v680);
                elseif v680.phase == "done" then
                    renderDone(v680);
                end;
            else
                renderTabs();

                if u130 == "track" then
                    renderTrack();
                elseif u130 == "ranks" then
                    local Render = RiftRankedView.Render;
                    local v681 = {
                        parent = ScrollingFrame2,
                        player = u90,
                        sizes = u143,
                        startY = u292,
                        state = u122,
                        rankState = u107.state,
                        rankAsking = u107.asking,
                        rankFailed = u107.failed,
                        pending = u126
                    };
                    local Character = u90.Character;
                    local v682;

                    if Character == nil then
                        v682 = false;
                    else
                        v682 = Character:GetAttribute("WorldName") == RiftRankConfig.HUB_WORLD;
                    end;

                    v681.inHub = v682;
                    v681.subTab = u107.subTab;
                    v681.boardMode = u107.boardMode;
                    v681.notice = u107.notice;

                    function v681.onSubTab(p683) -- Line: 2307
                        -- upvalues: u107 (ref), ScrollingFrame2 (ref), u144 (ref)
                        u107.subTab = p683;
                        ScrollingFrame2.CanvasPosition = Vector2.zero;
                        u144();
                    end;

                    function v681.onBoardMode(p684) -- Line: 2312
                        -- upvalues: u107 (ref), u144 (ref)
                        u107.boardMode = p684;
                        u144();
                    end;

                    function v681.onClaimMilestone(p685) -- Line: 2316
                        -- upvalues: send (ref)
                        send("RankClaim", p685);
                    end;

                    function v681.onSetTitle(p686) -- Line: 2319
                        -- upvalues: send (ref)
                        send("RankTitle", p686);
                    end;

                    function v681.onRetry() -- Line: 2322
                        -- upvalues: requestRank (ref), u144 (ref)
                        requestRank(true);
                        u144();
                    end;

                    function v681.onGoPlay() -- Line: 2326
                        -- upvalues: u130 (ref), ScrollingFrame2 (ref), u144 (ref)
                        u130 = "start";
                        ScrollingFrame2.CanvasPosition = Vector2.zero;
                        u144();
                    end;

                    function v681.onGoHub() -- Line: 2331
                        -- upvalues: ReplicatedStorage (ref), u91 (ref)
                        local Events = ReplicatedStorage:FindFirstChild("Events");

                        if Events then
                            Events = Events:FindFirstChild("Rift");
                        end;

                        if not (Events and Events:IsA("RemoteEvent")) then
                            Events = nil;
                        end;

                        if Events then
                            Events:FireServer("GoHub");
                        end;

                        u91.Close();
                    end;

                    function v681.onRegisterNumbered(p687, p688) -- Line: 2336
                        -- upvalues: u141 (ref)
                        u141[p687] = p688;
                    end;

                    function v681.onRegisterPrimary(p689) -- Line: 2339
                        -- upvalues: u140 (ref)
                        u140 = p689;
                    end;

                    u292 = Render(v681);
                elseif u130 == "journal" then
                    renderJournal();
                else
                    renderLobby();
                end;
            end;

            ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, u292 + 8);

            return;
        end;

        local text = u143.text;
        local v690;

        if u124 then
            v690 = Color3_fromRGB_ret16;
        else
            v690 = Color3_fromRGB_ret;
        end;

        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Status";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_MEDIUM;
        TextLabel7.Text = u124 and "The Rift didn\'t answer." or "Opening the Rift...";
        TextLabel7.TextSize = text;
        TextLabel7.TextColor3 = v690;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel7.TextWrapped = true;
        TextLabel7.ZIndex = 6;
        TextLabel7.Parent = ScrollingFrame2;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel7.Position = UDim2.fromOffset(12, (math.floor(u143.roomH * 0.35)));
        TextLabel7.Size = UDim2.fromOffset(u143.roomW - 36, 22);

        if u124 then
            u292 = math.floor(u143.roomH * 0.35) + 34;
            actionButton("Retry", "Try again", Color3_fromRGB_ret5, math.floor((u143.roomW - 12 - 180) / 2), 180, function() -- Line: 2280
                -- upvalues: u91 (ref)
                u91.Open();
            end);
        end;
    end;

    u144 = function() -- Line: 2368
        -- upvalues: u118 (ref), u122 (ref), u90 (copy), RiftRankConfig (ref), u143 (ref), u130 (ref), u107 (copy), measure (copy), RiftConfig (ref), currentRankInfo (copy), TextLabel2 (copy), RiftBlessings (ref), u103 (copy), u104 (copy), TextLabel3 (copy), TextLabel4 (copy), RiftRankedView (ref), Frame3 (copy), renderPath (copy), renderSide (copy), ScrollingFrame (copy), u113 (copy), u134 (ref), u116 (copy), ScrollingFrame3 (copy), Color3_fromRGB_ret5 (ref), GameConsole (ref), FONT_SEMI (ref), u133 (ref), send (copy), u144 (ref), u135 (ref), u136 (ref), DialogMotion (ref), renderBottom (copy), renderRoom (copy), u114 (copy)
        if not u118 then
            return;
        end;

        local v691;

        if u122 and typeof(u122.run) == "table" then
            v691 = u122.run;
        else
            v691 = nil;
        end;

        local v692 = v691 ~= nil;
        local v693 = not v692;

        if v693 then
            local Character = u90.Character;
            local v694;

            if Character == nil then
                v694 = false;
            else
                v694 = Character:GetAttribute("WorldName") == RiftRankConfig.HUB_WORLD;
            end;

            v693 = not v694;
        end;

        local v695 = not u143.wide and (v692 or u130 == "start");

        if string.format("%s:%s:%s:%s:%s", tostring(u143.wide), tostring(u143.portrait), tostring(v692), tostring(v693), (tostring(v695))) ~= u107.layoutSig then
            measure();
        end;

        local v696;

        if v691 then
            v696 = RiftConfig.Difficulty(v691.difficulty, v691.world or 1);
        else
            v696 = nil;
        end;

        local v697 = currentRankInfo();
        local v698;

        if v691 and v696 then
            local string_format = string.format;
            local v699 = v691.worldName or "Rift World 1";
            local name = v696.name;
            local v700 = RiftBlessings.Family(v691.constellation);
            v698 = string_format("%s · %s · %s", v699, name, not v700 and "" or v700.name);
        else
            v698 = string.format("%s Season · Weekly run", v697.seasonLabel);
        end;

        TextLabel2.Text = v698;
        u103.Visible = v692;
        u104.Visible = v692;
        TextLabel3.Text = not v691 and "" or string.format("%d Star Motes", v691.motes or 0);
        TextLabel4.Text = not v691 and "" or string.format("%d Rift Points", v691.points or 0);
        local rankBadge = u107.rankBadge;
        local rankText = u107.rankText;
        local hubBtn = u107.hubBtn;
        u107.rankChip.Visible = not v692;
        hubBtn.Visible = v693;

        if not v692 then
            local v701, v702 = RiftRankConfig.BadgeRect(v697.emblem);
            rankBadge.ImageRectOffset = v701;
            rankBadge.ImageRectSize = v702;
            rankText.Text = string.format("%s · %s RP", v697.rankName, RiftRankedView.Commas(v697.rp));
        end;

        if Frame3.Visible then
            renderPath(v691);
        end;

        if u143.wide then
            renderSide(ScrollingFrame, true);
            local v703;

            if v691 == nil then
                v703 = false;
            else
                v703 = v691.phase ~= "done";
            end;

            u113.Visible = v703;
        end;

        if not (u143.wide or v691) then
            u134 = false;
        end;

        if u134 and not u143.wide then
            u116.Visible = true;
            renderSide(ScrollingFrame3, false);
            local v704, v705 = GameConsole.PixelButton(ScrollingFrame3, "Leave", Color3_fromRGB_ret5);
            v704.Selectable = true;
            v704.ZIndex = 6;
            v705.ZIndex = 7;
            v705.FontFace = FONT_SEMI;
            v705.Text = "";
            v705.TextSize = 14;
            v705.Text = os.clock() < u133 and "Tap again to leave" or "Leave run";
            v704.Position = UDim2.fromOffset(6, ScrollingFrame3.CanvasSize.Y.Offset + 4);
            v704.Size = UDim2.fromOffset(200, 44);
            ScrollingFrame3.CanvasSize = UDim2.fromOffset(0, ScrollingFrame3.CanvasSize.Y.Offset + 56);
            v704.Activated:Connect(function() -- Line: 2417
                -- upvalues: u133 (ref), u134 (ref), send (ref), u144 (ref)
                if os.clock() >= u133 then
                    u133 = os.clock() + 3;
                    u144();

                    return;
                end;

                u133 = 0;
                u134 = false;
                send("Leave");
            end);

            if not u135 then
                u135 = true;
                u136 = u136 + 1;
                DialogMotion.Open(u116);
            end;
        elseif u135 then
            u135 = false;
            u136 = u136 + 1;
            local u706 = u136;

            if u143.wide or not u118 then
                DialogMotion.Stop(u116);
                u116.Visible = false;
            else
                DialogMotion.Close(u116, nil, function() -- Line: 2440
                    -- upvalues: u136 (ref), u706 (copy), u134 (ref), u116 (ref)
                    if u136 ~= u706 then
                        return;
                    end;

                    if not u134 then
                        u116.Visible = false;
                    end;
                end);
            end;
        else
            u116.Visible = false;
        end;

        renderBottom();
        renderRoom();
        u114.Text = os.clock() < u133 and "Tap again to leave" or "Leave run";
    end;

    u113.Activated:Connect(function() -- Line: 2453
        -- upvalues: u126 (ref), u133 (ref), send (copy), u114 (copy), u118 (ref)
        if u126 then
            return;
        end;

        if os.clock() < u133 then
            u133 = 0;
            send("Leave");

            return;
        end;

        u133 = os.clock() + 3;
        u114.Text = "Tap again to leave";
        task.delay(3.05, function() -- Line: 2461
            -- upvalues: u118 (ref), u133 (ref), u114 (ref)
            if u118 and u133 <= os.clock() then
                u114.Text = "Leave run";
            end;
        end);
    end);

    local function ask() -- Line: 2470
        -- upvalues: ReplicatedStorage (ref), u123 (ref), u125 (ref), u124 (ref), u122 (ref), u144 (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Rift");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            Events = nil;
        end;

        u123 = true;
        u125 = os.clock();

        if Events then
            Events:FireServer("Get");
            local u707 = u125;
            task.delay(6, function() -- Line: 2482
                -- upvalues: u123 (ref), u125 (ref), u707 (copy), u122 (ref), u124 (ref), u144 (ref)
                if u123 and u125 == u707 then
                    u123 = false;

                    if u122 == nil then
                        u124 = true;
                        u144();
                    end;
                end;
            end);

            return;
        end;

        u123 = false;
        u124 = u122 == nil;
        u144();
    end;

    local function openPanel(p708: string?) -- Line: 2493
        -- upvalues: u130 (ref), u131 (ref), u119 (ref), u118 (ref), requestRank (copy), u144 (ref), u121 (ref), ScreenGui (copy), Frame (copy), u102 (copy), GameAudio (ref), u89 (copy), u120 (ref), u124 (ref), measure (copy), ask (copy), DialogMotion (ref)
        if p708 == "ranks" then
            u130 = "ranks";
        elseif p708 == "start" then
            u130 = "start";
            u131 = "pick";
        elseif p708 == "track" or p708 == "journal" then
            u130 = p708;
        end;

        local v709 = u119;

        if u118 and not u119 then
            if u130 == "ranks" then
                requestRank(true);
            end;

            u144();

            return;
        end;

        u118 = true;
        u119 = false;
        u121 = false;
        ScreenGui.Enabled = true;
        Frame.Visible = true;
        u102.Visible = true;
        GameAudio.SetRiftMusic("lobby", true);

        if not v709 then
            if u89:GetAttribute("DialogOpen") ~= true then
                u120 = true;
                u89:SetAttribute("DialogOpen", true);
            end;

            GameAudio.Play("DialogOpen");
        end;

        u124 = false;
        measure();
        u144();
        ask();

        if u130 == "ranks" then
            requestRank(true);
        end;

        DialogMotion.Open(u102, {
            shadeAlpha = 0,
            shade = Frame
        });
    end;

    local function closePanel(p710: boolean?) -- Line: 2535
        -- upvalues: u118 (ref), u119 (ref), u135 (ref), DialogMotion (ref), u116 (copy), u136 (ref), u121 (ref), GameAudio (ref), ScreenGui (copy), u134 (ref), GuiService (ref), u120 (ref), u89 (copy), u102 (copy), Frame (copy)
        if not u118 or u119 then
            return;
        end;

        u119 = true;

        if u135 or DialogMotion.IsAnimating(u116) then
            u136 = u136 + 1;
            u135 = false;
            DialogMotion.Stop(u116);
            u116.Visible = false;
        end;

        if not p710 then
            u121 = false;
            GameAudio.Play("DialogClose");
        end;

        local function done() -- Line: 2548
            -- upvalues: u119 (ref), u118 (ref), ScreenGui (ref), GameAudio (ref), u134 (ref), u135 (ref), GuiService (ref), u120 (ref), u89 (ref)
            if not u119 then
                return;
            end;

            u119 = false;
            u118 = false;
            ScreenGui.Enabled = false;
            GameAudio.SetRiftMusic("lobby", false);
            u134 = false;
            u135 = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            if u120 and u89:GetAttribute("DialogVisible") ~= true then
                u89:SetAttribute("DialogOpen", nil);
            end;

            u120 = false;
        end;

        if not p710 then
            DialogMotion.Close(u102, {
                shade = Frame
            }, done);

            return;
        end;

        DialogMotion.Stop(u102);
        done();
    end;

    local u711 = 0;
    RunService.RenderStepped:Connect(function(p712) -- Line: 2574
        -- upvalues: u118 (ref), GuiService (ref), u711 (ref), u92 (copy)
        if not u118 or GuiService.ReducedMotionEnabled then
            return;
        end;

        u711 = u711 + p712;

        for _, v in ipairs(u92) do
            v.f.BackgroundTransparency = v.base + (1 - v.base) * 0.7 * (math.sin(u711 * v.speed + v.phase) * 0.5 + 0.5);
        end;
    end);
    u91.Open = openPanel;

    function u91.Close() -- Line: 2583
        -- upvalues: closePanel (copy)
        closePanel(false);
    end;

    function u91.IsOpen() -- Line: 2584
        -- upvalues: u118 (ref)
        return u118;
    end;

    u105.Activated:Connect(u91.Close);
    u107.rankChip.Activated:Connect(function() -- Line: 2586
        -- upvalues: u122 (ref), u130 (ref), u107 (copy), GameAudio (ref), ScrollingFrame2 (copy), requestRank (copy), u144 (ref)
        local v713;

        if u122 and typeof(u122.run) == "table" then
            v713 = u122.run;
        else
            v713 = nil;
        end;

        if v713 ~= nil then
            return;
        end;

        u130 = "ranks";
        u107.subTab = "standing";
        GameAudio.Play("BattleSelect");
        ScrollingFrame2.CanvasPosition = Vector2.zero;
        requestRank(false);
        u144();
    end);
    u107.hubBtn.Activated:Connect(function() -- Line: 2595
        -- upvalues: u122 (ref), u90 (copy), RiftRankConfig (ref), GameAudio (ref), ReplicatedStorage (ref), u91 (copy)
        local v714;

        if u122 and typeof(u122.run) == "table" then
            v714 = u122.run;
        else
            v714 = nil;
        end;

        if v714 == nil then
            local Character = u90.Character;
            local v715;

            if Character == nil then
                v715 = false;
            else
                v715 = Character:GetAttribute("WorldName") == RiftRankConfig.HUB_WORLD;
            end;

            if not v715 then
                GameAudio.Play("Click");
                local Events = ReplicatedStorage:FindFirstChild("Events");

                if Events then
                    Events = Events:FindFirstChild("Rift");
                end;

                if not (Events and Events:IsA("RemoteEvent")) then
                    Events = nil;
                end;

                if Events then
                    Events:FireServer("GoHub");
                end;

                u91.Close();
            end;
        end;
    end);
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 2603
        -- upvalues: u118 (ref), measure (copy), u144 (ref)
        if u118 then
            measure();
            u144();
        end;
    end);
    u89:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 2610
        -- upvalues: u118 (ref), u119 (ref), u89 (copy), u120 (ref)
        if u118 and (not u119 and u89:GetAttribute("DialogOpen") ~= true) then
            u120 = true;
            u89:SetAttribute("DialogOpen", true);
        end;
    end);
    u90:GetAttributeChangedSignal("PetBattleActive"):Connect(function() -- Line: 2618
        -- upvalues: u90 (copy), u118 (ref), u122 (ref), u121 (ref), u119 (ref), u135 (ref), DialogMotion (ref), u116 (copy), u136 (ref), ScreenGui (copy), GameAudio (ref), u134 (ref), GuiService (ref), u120 (ref), u89 (copy), u102 (copy)
        if u90:GetAttribute("PetBattleActive") == true and u118 then
            local v716;

            if u122 and typeof(u122.run) == "table" then
                v716 = u122.run;
            else
                v716 = nil;
            end;

            if v716 and (v716.phase == "fight" or v716.phase == "battle") then
                u121 = true;

                if u118 then
                    if u119 then
                        return;
                    end;

                    u119 = true;

                    if u135 or DialogMotion.IsAnimating(u116) then
                        u136 = u136 + 1;
                        u135 = false;
                        DialogMotion.Stop(u116);
                        u116.Visible = false;
                    end;

                    local function v717() -- Line: 2548
                        -- upvalues: u119 (ref), u118 (ref), ScreenGui (ref), GameAudio (ref), u134 (ref), u135 (ref), GuiService (ref), u120 (ref), u89 (ref)
                        if not u119 then
                            return;
                        end;

                        u119 = false;
                        u118 = false;
                        ScreenGui.Enabled = false;
                        GameAudio.SetRiftMusic("lobby", false);
                        u134 = false;
                        u135 = false;

                        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                            GuiService.SelectedObject = nil;
                        end;

                        if u120 and u89:GetAttribute("DialogVisible") ~= true then
                            u89:SetAttribute("DialogOpen", nil);
                        end;

                        u120 = false;
                    end;

                    DialogMotion.Stop(u102);
                    v717();
                end;
            end;
        end;
    end);

    local function watchBattleScreen(u718: userdata) -- Line: 2627
        -- upvalues: u121 (ref), u118 (ref), openPanel (copy)
        if not u718:IsA("ScreenGui") then
            return;
        end;

        u718:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 2629
            -- upvalues: u718 (copy), u121 (ref), u118 (ref), openPanel (ref)
            if not (u718.Enabled or (not u121 or u118)) then
                task.delay(0.15, function() -- Line: 2631
                    -- upvalues: u121 (ref), u118 (ref), openPanel (ref)
                    if u121 and not u118 then
                        openPanel();
                    end;
                end);
            end;
        end);
    end;

    local PetBattleHud = u89:FindFirstChild("PetBattleHud");

    if PetBattleHud and PetBattleHud:IsA("ScreenGui") then
        PetBattleHud:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 2629
            -- upvalues: PetBattleHud (copy), u121 (ref), u118 (ref), openPanel (copy)
            if not (PetBattleHud.Enabled or (not u121 or u118)) then
                task.delay(0.15, function() -- Line: 2631
                    -- upvalues: u121 (ref), u118 (ref), openPanel (ref)
                    if u121 and not u118 then
                        openPanel();
                    end;
                end);
            end;
        end);
    end;

    u89.ChildAdded:Connect(function(u719) -- Line: 2639
        -- upvalues: u121 (ref), u118 (ref), openPanel (copy)
        if u719.Name == "PetBattleHud" then
            if not u719:IsA("ScreenGui") then
                return;
            end;

            u719:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 2629
                -- upvalues: u719 (copy), u121 (ref), u118 (ref), openPanel (ref)
                if not (u719.Enabled or (not u121 or u118)) then
                    task.delay(0.15, function() -- Line: 2631
                        -- upvalues: u121 (ref), u118 (ref), openPanel (ref)
                        if u121 and not u118 then
                            openPanel();
                        end;
                    end);
                end;
            end);
        end;
    end);
    UserInputService.InputBegan:Connect(function(p720, p721) -- Line: 2643
        -- upvalues: u118 (ref), u119 (ref), UserInputService (ref), u134 (ref), u144 (ref), u91 (copy), u126 (ref), u140 (ref), u142 (ref), u122 (ref), u130 (ref), GameAudio (ref), ScrollingFrame2 (copy), requestRank (copy), u141 (copy)
        if not u118 or (u119 or (p721 or UserInputService:GetFocusedTextBox())) then
            return;
        end;

        local KeyCode = p720.KeyCode;

        if KeyCode ~= Enum.KeyCode.Escape and KeyCode ~= Enum.KeyCode.ButtonB then
            if u126 then
                return;
            end;

            if KeyCode == Enum.KeyCode.Return or KeyCode == Enum.KeyCode.KeypadEnter then
                if u140 then
                    u140();

                    return;
                end;
            elseif KeyCode == Enum.KeyCode.R then
                if u142 then
                    u142();

                    return;
                end;
            else
                local v722;

                if u122 and typeof(u122.run) == "table" then
                    v722 = u122.run;
                else
                    v722 = nil;
                end;

                if not (v722 or KeyCode ~= Enum.KeyCode.Tab and (KeyCode ~= Enum.KeyCode.Q and (KeyCode ~= Enum.KeyCode.E and (KeyCode ~= Enum.KeyCode.ButtonL1 and KeyCode ~= Enum.KeyCode.ButtonR1)))) then
                    local v723 = { "start", "track", "ranks", "journal" };
                    u130 = v723[((table.find(v723, u130) or 1) - 1 + ((KeyCode == Enum.KeyCode.Q or KeyCode == Enum.KeyCode.ButtonL1) and -1 or 1)) % #v723 + 1];
                    GameAudio.Play("BattleSelect");
                    ScrollingFrame2.CanvasPosition = Vector2.zero;

                    if u130 == "ranks" then
                        requestRank(false);
                    end;

                    u144();

                    return;
                end;

                local table_find_ret = table.find({
                    Enum.KeyCode.One,
                    Enum.KeyCode.Two,
                    Enum.KeyCode.Three,
                    Enum.KeyCode.Four
                }, KeyCode);

                if table_find_ret and u141[table_find_ret] then
                    u141[table_find_ret]();
                end;
            end;

            return;
        end;

        if not u134 then
            u91.Close();

            return;
        end;

        u134 = false;
        u144();
    end);
    task.spawn(function() -- Line: 2677
        -- upvalues: ReplicatedStorage (ref), u123 (ref), u124 (ref), u126 (ref), u122 (ref), toast (copy), u118 (ref), u121 (ref), u130 (ref), u107 (copy), requestRank (copy), u144 (ref), openPanel (copy), u119 (ref), closePanel (copy)
        local Rift = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Rift", 120);

        if not (Rift and Rift:IsA("RemoteEvent")) then
            return;
        end;

        Rift.OnClientEvent:Connect(function(p724, p725, p726) -- Line: 2681
            -- upvalues: u123 (ref), u124 (ref), u126 (ref), u122 (ref), toast (ref), u118 (ref), u121 (ref), u130 (ref), u107 (ref), requestRank (ref), u144 (ref), openPanel (ref), u119 (ref), closePanel (ref)
            if p724 == "State" and typeof(p725) == "table" then
                u123 = false;
                u124 = false;
                u126 = false;
                u122 = p725;

                if typeof(p725.message) == "string" and p725.message ~= "" then
                    toast(p725.message, p725.ok == true);
                end;

                local v727;

                if typeof(p725.run) == "table" then
                    v727 = p725.run;
                else
                    v727 = nil;
                end;

                if v727 and (v727.phase == "battle" and u118) then
                    u121 = true;
                end;

                if u118 then
                    if not (v727 or (u130 ~= "ranks" or u107.state ~= nil and os.clock() - u107.fetchedAt < 15)) then
                        requestRank(false);
                    end;

                    u144();
                end;
            elseif p724 == "RankState" and typeof(p725) == "table" then
                u107.asking = false;
                u107.failed = false;
                u107.fetchedAt = os.clock();
                u107.state = p725;
                u126 = false;

                if u118 then
                    u144();
                end;
            elseif p724 == "RankNotice" then
                u126 = false;
                local v728 = p725 == true;

                if typeof(p726) ~= "string" then
                    p726 = typeof(p725) ~= "string" and "" or p725;
                end;

                if p726 ~= "" then
                    local v729 = u107;
                    v729.noticeToken = v729.noticeToken + 1;
                    local noticeToken = u107.noticeToken;
                    u107.notice = {
                        ok = v728,
                        text = p726
                    };
                    toast(p726, v728);
                    task.delay(4, function() -- Line: 2717
                        -- upvalues: u107 (ref), noticeToken (copy), u118 (ref), u130 (ref), u144 (ref)
                        if u107.noticeToken == noticeToken then
                            u107.notice = nil;

                            if u118 and u130 == "ranks" then
                                u144();
                            end;
                        end;
                    end);
                end;

                if u118 then
                    u144();
                end;
            else
                if p724 == "Open" then
                    if typeof(p725) ~= "string" then
                        p725 = nil;
                    end;

                    openPanel(p725);

                    return;
                end;

                if p724 == "Hide" and (u118 and not u119) then
                    closePanel(false);
                end;
            end;
        end);
    end);

    return u91;
end;

return v1;