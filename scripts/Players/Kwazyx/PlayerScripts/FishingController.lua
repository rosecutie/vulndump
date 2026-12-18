-- Decompiled with Potassium's decompiler.

local ContextActionService = game:GetService("ContextActionService");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared.AssetImages);
local InventoryChrome = require(Shared.InventoryChrome);
local GameConsole = require(Shared.GameConsole);
local GameAudio = require(Shared.GameAudio);
local FishingPose = require(Shared.FishingPose);
local FishingFight = require(Shared.FishingFight);
local FisherLevels = require(Shared.FisherLevels);
local ItemAtlas = require(Shared.ItemAtlas);
local ItemIcon = require(Shared.ItemIcon);
local TileConfig = require(Shared.TileConfig);
local TileIndex = require(Shared.TileIndex);
local TileMath = require(Shared.TileMath);
local TutorialFocus = require(Shared.TutorialFocus);
local WorldNames = require(Shared.WorldNames);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Fishing = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Fishing");
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local u1 = TileConfig.TILE_SIZE_Y / 32;
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(8, 20, 28);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 202, 8);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 76, 66);
local Color3_fromRGB_ret4 = Color3.fromRGB(80, 150, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(201, 242, 101);
local u2 = {
    landed = 1.45,
    snap = 1.3,
    escape = 1.25,
    reel = 0.45
};

local function corner(p3: userdata, p4) -- Line: 91
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p4;
    UICorner.Parent = p3;
end;

local function stroke(p5: userdata, p6, p7: number, p8: number?) -- Line: 97
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p6;
    UIStroke.Thickness = p7;
    UIStroke.Transparency = p8 or 0;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = p5;

    return UIStroke;
end;

local function text(p9: userdata, p10: string, p11: string, p12: number, p13, p14: userdata?) -- Line: 107
    -- upvalues: FONT (copy), Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p10;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p14 or FONT;
    TextLabel.Text = p11;
    TextLabel.TextSize = p12;
    TextLabel.TextColor3 = p13;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 0.78;
    TextLabel.Parent = p9;

    return TextLabel;
end;

local function block(p15: userdata, p16: string, p17) -- Line: 121
    local Frame = Instance.new("Frame");
    Frame.Name = p16;
    Frame.BorderSizePixel = 0;

    if p17 then
        Frame.BackgroundColor3 = p17;
    else
        Frame.BackgroundTransparency = 1;
    end;

    Frame.Parent = p15;

    return Frame;
end;

local function tween(p18: userdata, p19: number, p20: table, p21: any, p22: any) -- Line: 130
    -- upvalues: TweenService (copy)
    local v23 = TweenService:Create(p18, TweenInfo.new(p19, p21 or Enum.EasingStyle.Quad, p22 or Enum.EasingDirection.Out), p20);
    v23:Play();

    return v23;
end;

local function anchorPart(p24: string, p25: vector) -- Line: 137
    local Part = Instance.new("Part");
    Part.Name = p24;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Position = p25;
    Part.Parent = workspace;

    return Part;
end;

local function worldPlaneZ() -- Line: 151
    -- upvalues: WorldNames (copy), LocalPlayer (copy)
    local v26 = WorldNames.Folder(LocalPlayer);

    if v26 then
        v26 = v26:GetAttribute("WorldPlaneZ");
    end;

    if typeof(v26) == "number" then
        return v26;
    end;

    return nil;
end;

local function detail() -- Line: 158
    -- upvalues: PlayerGui (copy)
    local Attribute = PlayerGui:GetAttribute("GraphicDetail");

    return typeof(Attribute) ~= "number" and 1 or math.clamp(Attribute, 0, 1);
end;

local function springStep(p27: number, p28: number, p29: number, p30: number, p31: number, p32: number) -- Line: 163
    local math_ceil_ret = math.ceil(p32 * 120);
    local math_max_ret = math.max(1, math_ceil_ret);
    local v33 = p32 / math_max_ret;

    for i = 1, math_max_ret do
        p28 = p28 + (p30 * p30 * (p29 - p27) - p31 * 2 * p30 * p28) * v33;
        p27 = p27 + p28 * v33;
        local _ = i;
    end;

    return p27, p28;
end;

local function waterline(p34: number, p35: number) -- Line: 176
    -- upvalues: WorldNames (copy), LocalPlayer (copy), TileIndex (copy), TileMath (copy), TILE_SIZE_X (copy)
    local v36 = WorldNames.Folder(LocalPlayer);

    if v36 then
        v36 = v36:GetAttribute("WorldPlaneZ");
    end;

    if typeof(v36) ~= "number" then
        v36 = nil;
    end;

    if not v36 then
        return nil, 0, 0, 0;
    end;

    local function wet(p37: number, p38: number) -- Line: 179
        -- upvalues: TileIndex (ref)
        local v39;

        if TileIndex.At("Water", p37, p38) == nil then
            v39 = false;
        else
            v39 = TileIndex.At("Foreground", p37, p38) == nil;
        end;

        return v39;
    end;

    local v40 = p35;
    local v41, v42, v43;

    while true do
        if p35 - v40 >= 12 then
            v41 = 0;
            v42 = 0;
            v43 = 0;
            break;
        end;

        local v44 = p35 + 1;
        local v45;

        if TileIndex.At("Water", p34, v44) == nil then
            v45 = false;
        else
            v45 = TileIndex.At("Foreground", p34, v44) == nil;
        end;

        if not v45 then
            v41 = 0;
            v42 = 0;
            v43 = 0;
            break;
        end;

        p35 = p35 + 1;
    end;

    while v41 < 2 do
        local v46 = p34 - v41 - 1;
        local v47;

        if TileIndex.At("Water", v46, p35) == nil then
            v47 = false;
        else
            v47 = TileIndex.At("Foreground", v46, p35) == nil;
        end;

        if not v47 then
            break;
        end;

        v41 = v41 + 1;
    end;

    while v42 < 2 do
        local v48 = p34 + v42 + 1;
        local v49;

        if TileIndex.At("Water", v48, p35) == nil then
            v49 = false;
        else
            v49 = TileIndex.At("Foreground", v48, p35) == nil;
        end;

        if not v49 then
            break;
        end;

        v42 = v42 + 1;
    end;

    while v43 < 2 do
        local v50 = p35 - v43 - 1;
        local v51;

        if TileIndex.At("Water", p34, v50) == nil then
            v51 = false;
        else
            v51 = TileIndex.At("Foreground", p34, v50) == nil;
        end;

        if not v51 then
            break;
        end;

        v43 = v43 + 1;
    end;

    return TileMath.GridToWorld(p34, p35, nil, v36) + Vector3.new(0, TILE_SIZE_X * 0.3125, 0.6), -0.5 - v41, v42 + 0.5, v43 + 0.8125;
end;

local Color3_fromRGB_ret6 = Color3.fromRGB(208, 240, 255);
local Color3_fromRGB_ret7 = Color3.fromRGB(235, 248, 255);
local u52 = {};

local function place(p53: userdata, p54: number, p55: number, p56: number, p57: number) -- Line: 212
    p53.Position = UDim2.fromScale(p54 / 7 + 0.5, 0.5 - p55 / 5);
    p53.Size = UDim2.fromScale(p56 / 7, p57 / 5);
end;

local function newSurface(p58: vector) -- Line: 217
    -- upvalues: TILE_SIZE_X (copy), u52 (copy)
    local Part = Instance.new("Part");
    Part.Name = "FishingWater";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Position = p58;
    Part.Parent = workspace;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "Water";
    BillboardGui.Size = UDim2.fromScale(7 * TILE_SIZE_X, 5 * TILE_SIZE_X);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.ClipsDescendants = false;
    BillboardGui.Adornee = Part;
    BillboardGui.Parent = Part;
    local v59 = {
        dieAt = nil,
        part = Part,
        gui = BillboardGui,
        drops = {},
        rings = {},
        spareDrops = {},
        spareRings = {}
    };
    table.insert(u52, v59);

    return v59;
end;

local function emit(p60: table, p61: number, p62: number, p63: number, p64: number, p65: number, p66: number) -- Line: 232
    -- upvalues: Color3_fromRGB_ret6 (copy)
    if #p60.drops >= 40 then
        return;
    end;

    local table_remove_ret = table.remove(p60.spareDrops);

    if not table_remove_ret then
        local gui = p60.gui;
        local v67 = Color3_fromRGB_ret6;
        table_remove_ret = Instance.new("Frame");
        table_remove_ret.Name = "Drop";
        table_remove_ret.BorderSizePixel = 0;

        if v67 then
            table_remove_ret.BackgroundColor3 = v67;
        else
            table_remove_ret.BackgroundTransparency = 1;
        end;

        table_remove_ret.Parent = gui;
        table_remove_ret.AnchorPoint = Vector2.new(0.5, 0.5);
        table_remove_ret.ZIndex = 5;
    end;

    table_remove_ret.Visible = true;
    table.insert(p60.drops, {
        age = 0,
        frame = table_remove_ret,
        x = p61,
        y = p62,
        vx = p63,
        vy = p64,
        life = p66,
        size = p65
    });
end;

local function burst(p68: table, p69: number, p70: number, p71: number, p72: number) -- Line: 247
    -- upvalues: PlayerGui (copy), emit (copy)
    local Attribute = PlayerGui:GetAttribute("GraphicDetail");
    local v73 = p70 * (typeof(Attribute) ~= "number" and 1 or math.clamp(Attribute, 0, 1));
    local math_floor_ret = math.floor(v73);

    if math.random() < v73 - math_floor_ret then
        math_floor_ret = math_floor_ret + 1;
    end;

    for i = 1, math_floor_ret do
        local v74 = (math.random() - 0.5) * p72;
        local v75 = p71 * (0.5 + math.random() * 0.6);
        emit(p68, p69 + (math.random() - 0.5) * 0.14, 0.02, math.sin(v74) * v75, math.cos(v74) * v75, math.random(2, 4) / 32, 0.45 + math.random() * 0.5);
        local _ = i;
    end;
end;

local function ripple(p76: table, p77: number, p78: number, p79: number, p80: number, p81: number?) -- Line: 260
    -- upvalues: Color3_fromRGB_ret7 (copy)
    local table_remove_ret = table.remove(p76.spareRings);

    if not table_remove_ret then
        local gui = p76.gui;
        local Frame = Instance.new("Frame");
        Frame.Name = "Ring";
        Frame.BorderSizePixel = 0;
        Frame.BackgroundTransparency = 1;
        Frame.Parent = gui;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.ZIndex = 3;
        local UDim_new_ret = UDim.new(0.5, 0);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim_new_ret;
        UICorner.Parent = Frame;
        table_remove_ret = {
            x = 0,
            age = 0,
            life = 1,
            from = 0,
            to = 0,
            frame = Frame
        };
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = Color3_fromRGB_ret7;
        UIStroke.Thickness = 2;
        UIStroke.Transparency = 0;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = Frame;
        table_remove_ret.line = UIStroke;
    end;

    table_remove_ret.x = p77;
    table_remove_ret.age = -(p81 or 0);
    table_remove_ret.life = p80;
    table_remove_ret.from = p78;
    table_remove_ret.to = p79;
    table_remove_ret.frame.Visible = false;
    table.insert(p76.rings, table_remove_ret);
end;

local function splashOn(p82: table, p83: number, p84: boolean) -- Line: 274
    -- upvalues: ripple (copy), burst (copy)
    ripple(p82, p83, 0.3, p84 and 1.8 or 1.2, 0.75);
    ripple(p82, p83, 0.2, p84 and 1.25 or 0.8, 0.75, 0.13);
    burst(p82, p83, p84 and 16 or 8, p84 and 4.4 or 3.2, p84 and 1.5 or 1.2);
end;

local function updateSurfaces(p85: number, p86: number) -- Line: 280
    -- upvalues: u52 (copy)
    for i = #u52, 1, -1 do
        local v87 = u52[i];
        local v88;

        if v87.dieAt and v87.dieAt <= p85 then
            v87.part:Destroy();
            table.remove(u52, i);
            v88 = i;
        else
            local drops = v87.drops;
            v88 = i;

            for i2 = #drops, 1, -1 do
                local v89 = drops[i2];
                v89.age = v89.age + p86;
                v89.vy = v89.vy - p86 * 9;
                v89.x = v89.x + v89.vx * p86;
                v89.y = v89.y + v89.vy * p86;
                local v90;

                if v89.age >= v89.life or v89.vy < 0 and v89.y < -0.03 then
                    v89.frame.Visible = false;
                    table.insert(v87.spareDrops, v89.frame);
                    drops[i2] = drops[#drops];
                    drops[#drops] = nil;
                    v90 = i2;
                else
                    local frame = v89.frame;
                    local size = v89.size;
                    local size2 = v89.size;
                    frame.Position = UDim2.fromScale(v89.x / 7 + 0.5, 0.5 - v89.y / 5);
                    frame.Size = UDim2.fromScale(size / 7, size2 / 5);
                    v89.frame.BackgroundTransparency = math.clamp((v89.age / v89.life - 0.55) / 0.45, 0, 1) * 0.85;
                    v90 = i2;
                end;
            end;

            local rings = v87.rings;

            for i2 = #rings, 1, -1 do
                local v91 = rings[i2];
                v91.age = v91.age + p86;
                local v92 = v91.age / v91.life;
                local v93;

                if v92 >= 1 then
                    v91.frame.Visible = false;
                    table.insert(v87.spareRings, v91);
                    rings[i2] = rings[#rings];
                    rings[#rings] = nil;
                    v93 = i2;
                elseif v92 >= 0 then
                    local v94 = v91.from + (v91.to - v91.from) * (1 - (1 - v92) * (1 - v92));
                    local frame = v91.frame;
                    frame.Position = UDim2.fromScale(v91.x / 7 + 0.5, 0.5);
                    frame.Size = UDim2.fromScale(v94 / 7, v94 * 0.22 / 5);
                    v91.line.Transparency = v92 * 0.85 + 0.15;
                    v91.frame.Visible = true;
                    v93 = i2;
                else
                    v93 = i2;
                end;
            end;
        end;
    end;
end;

local u95 = {
    wait = { 384, 0, 0.8 },
    calm = { 0, 0, 0.7 },
    darter = { 384, 0, 0.95 },
    strong = { 0, 32, 1.2 },
    monster = { 384, 32, 1.6 }
};
local Color3_fromRGB_ret8 = Color3.fromRGB(8, 36, 78);
local u96 = {};

local function setFishShape(p97: table, p98: string) -- Line: 362
    -- upvalues: u95 (copy)
    p97.fishShape = p98;
    local v99 = u95[p98];
    p97.fishSize = not v99 and 0 or v99[3];
    p97.fishFlip = 0;
end;

local function clearAlert(p100: table) -- Line: 369
    if p100.alert then
        p100.alert:Destroy();
        p100.alert = nil;
    end;
end;

local function removeBobber(p101: number) -- Line: 376
    -- upvalues: u96 (copy)
    local v102 = u96[p101];

    if not v102 then
        return;
    end;

    u96[p101] = nil;

    if v102.alert then
        v102.alert:Destroy();
        v102.alert = nil;
    end;

    v102.part:Destroy();
    v102.fish.Visible = false;
    v102.surface.dieAt = os.clock() + 1.1;
end;

local function buildFloat(p103: userdata, p104: string?) -- Line: 389
    -- upvalues: Shared (copy), TILE_SIZE_X (copy), Color3_fromRGB_ret7 (copy), Color3_new_ret (copy)
    local Floats = require(Shared.FishStoreConfig).Floats;
    local colors = Floats[1].colors;

    for _, v in Floats do
        if v.key == p104 then
            colors = v.colors;
            break;
        end;
    end;

    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "Float";
    BillboardGui.Size = UDim2.fromScale(TILE_SIZE_X * 0.36, TILE_SIZE_X * 0.62);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.ClipsDescendants = false;
    BillboardGui.Adornee = p103;
    local Color3_fromRGB_ret9 = Color3.fromRGB(34, 22, 22);
    local Frame = Instance.new("Frame");
    Frame.Name = "Ripple";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 1;
    Frame.Parent = BillboardGui;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.57);
    Frame.Size = UDim2.fromScale(1.2, 0.14);
    Frame.ZIndex = 3;
    Frame.Visible = false;
    local UDim_new_ret = UDim.new(0.5, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret7;
    UIStroke.Thickness = 1.6;
    UIStroke.Transparency = 0.35;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = Frame;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Art";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
    CanvasGroup.Position = UDim2.fromScale(0.5, 0.5);
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.ZIndex = 2;
    CanvasGroup.Parent = BillboardGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Stick";
    Frame2.BorderSizePixel = 0;

    if Color3_fromRGB_ret9 then
        Frame2.BackgroundColor3 = Color3_fromRGB_ret9;
    else
        Frame2.BackgroundTransparency = 1;
    end;

    Frame2.Parent = CanvasGroup;
    Frame2.AnchorPoint = Vector2.new(0.5, 0);
    Frame2.Position = UDim2.fromScale(0.5, 0.1);
    Frame2.Size = UDim2.fromScale(0.08, 0.3);
    local v105 = colors[1];
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Tip";
    Frame3.BorderSizePixel = 0;

    if v105 then
        Frame3.BackgroundColor3 = v105;
    else
        Frame3.BackgroundTransparency = 1;
    end;

    Frame3.Parent = CanvasGroup;
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.11);
    Frame3.Size = UDim2.fromScale(0.26, 0.15);
    Frame3.ZIndex = 2;
    local UDim_new_ret2 = UDim.new(0.5, 0);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2;
    UICorner2.Parent = Frame3;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_fromRGB_ret9;
    UIStroke2.Thickness = 1;
    UIStroke2.Transparency = 0;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = Frame3;
    local v106 = Color3_new_ret;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Body";
    Frame4.BorderSizePixel = 0;

    if v106 then
        Frame4.BackgroundColor3 = v106;
    else
        Frame4.BackgroundTransparency = 1;
    end;

    Frame4.Parent = CanvasGroup;
    Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame4.Position = UDim2.fromScale(0.5, 0.58);
    Frame4.Size = UDim2.fromScale(0.78, 0.43);
    local UDim_new_ret3 = UDim.new(0.5, 0);
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim_new_ret3;
    UICorner3.Parent = Frame4;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.Color = Color3_fromRGB_ret9;
    UIStroke3.Thickness = 1.5;
    UIStroke3.Transparency = 0;
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke3.Parent = Frame4;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, colors[2]),
        ColorSequenceKeypoint.new(0.42, colors[2]:Lerp(Color3_fromRGB_ret9, 0.25)),
        ColorSequenceKeypoint.new(0.43, Color3_fromRGB_ret9),
        ColorSequenceKeypoint.new(0.53, Color3_fromRGB_ret9),
        ColorSequenceKeypoint.new(0.54, colors[3]),
        ColorSequenceKeypoint.new(1, colors[3]:Lerp(Color3_fromRGB_ret9, 0.2))
    });
    UIGradient.Parent = Frame4;
    local v107 = Color3_new_ret;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Shine";
    Frame5.BorderSizePixel = 0;

    if v107 then
        Frame5.BackgroundColor3 = v107;
    else
        Frame5.BackgroundTransparency = 1;
    end;

    Frame5.Parent = CanvasGroup;
    Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame5.Position = UDim2.fromScale(0.34, 0.47);
    Frame5.Size = UDim2.fromScale(0.17, 0.08);
    Frame5.BackgroundTransparency = 0.3;
    Frame5.ZIndex = 2;
    local UDim_new_ret4 = UDim.new(0.5, 0);
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim_new_ret4;
    UICorner4.Parent = Frame5;
    BillboardGui.Parent = p103;

    return BillboardGui, CanvasGroup, Frame, UIStroke;
end;

local function addBobber(p108: number, p109: number, p110: number, p111: boolean, p112: boolean, p113: string?, p114: boolean, p115: string?) -- Line: 461
    -- upvalues: u96 (copy), waterline (copy), buildFloat (copy), newSurface (copy), AssetImages (copy), Color3_fromRGB_ret8 (copy), Shared (copy), Color3_fromRGB_ret2 (copy), u95 (copy)
    local v116 = u96[p108];

    if v116 then
        u96[p108] = nil;

        if v116.alert then
            v116.alert:Destroy();
            v116.alert = nil;
        end;

        v116.part:Destroy();
        v116.fish.Visible = false;
        v116.surface.dieAt = os.clock() + 1.1;
    end;

    local v117, v118, v119, v120 = waterline(p109, p110);

    if not v117 then
        return;
    end;

    local os_clock_ret = os.clock();
    local Part = Instance.new("Part");
    Part.Name = "FishingBobber";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Position = v117;
    Part.Parent = workspace;
    local v121, v122, v123, v124 = buildFloat(Part, p113);
    local v125 = newSurface(v117 - Vector3.new(0, 0, 0.3));
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Fish";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Image = AssetImages.Get("fish_page1.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ImageColor3 = Color3_fromRGB_ret8;
    ImageLabel.ImageTransparency = 1;
    ImageLabel.ZIndex = 1;
    ImageLabel.Parent = v125.gui;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "FishingRodTip";
    Attachment2.Axis = Vector3.new(0, -1, 0);
    Attachment2.Parent = Part;
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = Attachment2;
    Beam.Attachment1 = Attachment;
    local AURORA = require(Shared.FishStoreConfig).AURORA;
    local v126;

    if p115 == "aurora" then
        v126 = ColorSequence.new({
            ColorSequenceKeypoint.new(0, AURORA[1]),
            ColorSequenceKeypoint.new(0.35, AURORA[2]),
            ColorSequenceKeypoint.new(0.7, AURORA[3]),
            ColorSequenceKeypoint.new(1, AURORA[4])
        });
    elseif p114 then
        v126 = ColorSequence.new(Color3_fromRGB_ret2, Color3.fromRGB(132, 255, 236));
    else
        v126 = ColorSequence.new(Color3.fromRGB(240, 240, 240));
    end;

    Beam.Color = v126;
    Beam.Transparency = NumberSequence.new(0.15);
    Beam.Width0 = p114 and 0.08 or 0.05;
    Beam.Width1 = 0.05;
    Beam.FaceCamera = true;
    Beam.LightInfluence = 0;
    Beam.Segments = 14;
    Beam.CurveSize0 = 0;
    Beam.Enabled = false;
    Beam.Parent = Part;
    local v127 = math.random() < 0.5 and -1 or 1;
    u96[p108] = {
        userId = p108,
        x = p109,
        y = p110,
        water = v117,
        minX = v118,
        maxX = v119,
        depth = v120,
        part = Part,
        surface = v125,
        float = v121,
        art = v122,
        ripple = v123,
        rippleLine = v124,
        tip = Attachment2,
        lineEnd = Attachment,
        beam = Beam,
        curve = 0,
        fish = ImageLabel,
        fishX = v127 * 1.2,
        fishY = -0.6,
        fishDir = -v127,
        fishFlip = 0,
        fishShow = 0,
        fishShape = "wait",
        fishSize = u95.wait[3],
        alert = nil,
        phase = math.random() * 6,
        pose = {
            back = -7,
            face = nil,
            lift = 0,
            legs = nil,
            water = v117,
            crown = p114,
            arm = p111 and 0 or -30
        },
        state = p112 and "fight" or (p111 and "cast" or "wait"),
        since = os_clock_ret,
        released = false,
        from = v117,
        landedAt = p111 and (1 / 0) or os_clock_ret - 5,
        nibbleAt = (-1 / 0),
        biteUntil = 0,
        hookedAt = os_clock_ret - 1,
        ending = nil,
        offset = Vector3.new(0, 0, 0),
        drag = 0,
        arm = p111 and 0 or -30,
        armVel = 0,
        back = -7,
        backVel = 0,
        reel = 0,
        reelTarget = 0,
        strain = 0.5,
        zone = 0.5,
        progress = 0.3,
        tugAt = (-1 / 0),
        sprayDue = 0,
        foamAt = 0
    };
end;

local function endBobber(p128: number, p129: string) -- Line: 531
    -- upvalues: u96 (copy), Players (copy), u2 (copy), ripple (copy), burst (copy)
    local v130 = u96[p128];

    if not v130 then
        return;
    end;

    local PlayerByUserId = Players:GetPlayerByUserId(p128);

    if PlayerByUserId then
        PlayerByUserId = PlayerByUserId.Character;
    end;

    if not (PlayerByUserId and (PlayerByUserId.PrimaryPart and (v130.state ~= "cast" or v130.released))) then
        local v131 = u96[p128];

        if not v131 then
            return;
        end;

        u96[p128] = nil;

        if v131.alert then
            v131.alert:Destroy();
            v131.alert = nil;
        end;

        v131.part:Destroy();
        v131.fish.Visible = false;
        v131.surface.dieAt = os.clock() + 1.1;

        return;
    end;

    if v130.alert then
        v130.alert:Destroy();
        v130.alert = nil;
    end;

    local os_clock_ret = os.clock();
    local v132 = not u2[p129] and "reel" or p129;
    v130.state = "end";
    v130.since = os_clock_ret;
    v130.ending = v132;
    v130.from = v130.water + v130.offset;

    if p129 == "snap" or p129 == "escape" then
        ripple(v130.surface, v130.drag, 0.25, 1.1, 0.7);
        burst(v130.surface, v130.drag, 5, 2.6, 1.6);
    end;
end;

local function clearBobbers() -- Line: 549
    -- upvalues: u96 (copy), u52 (copy)
    for i in pairs(u96) do
        local v133 = u96[i];

        if v133 then
            u96[i] = nil;

            if v133.alert then
                v133.alert:Destroy();
                v133.alert = nil;
            end;

            v133.part:Destroy();
            v133.fish.Visible = false;
            v133.surface.dieAt = os.clock() + 1.1;
        end;
    end;

    for _, v in ipairs(u52) do
        v.part:Destroy();
    end;

    table.clear(u52);
end;

local function tug(p134: table, p135: number) -- Line: 556
    -- upvalues: ripple (copy), burst (copy)
    p134.tugAt = p135;
    ripple(p134.surface, p134.drag, 0.25, 1.3, 0.6);
    burst(p134.surface, p134.drag, 9, 3.8, 1.5);
end;

local function showAlert(u136: table, p137: userdata, p138: number, p139: boolean) -- Line: 563
    -- upvalues: TILE_SIZE_X (copy), Color3_fromRGB_ret2 (copy), FONT (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    if u136.alert then
        u136.alert:Destroy();
        u136.alert = nil;
    end;

    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "FishingAlert";
    local v140 = TILE_SIZE_X * (p139 and 0.75 or 0.55);
    BillboardGui.Size = UDim2.fromScale(v140, v140);
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, TILE_SIZE_X * 1.15, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Mark";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "!";
    TextLabel.TextSize = 60;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 0.78;
    TextLabel.Parent = BillboardGui;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.TextScaled = true;
    TextLabel.TextStrokeTransparency = 0.78;
    TextLabel.Rotation = -14;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = 0.2;
    UIScale.Parent = TextLabel;
    BillboardGui.Parent = p137;
    u136.alert = BillboardGui;
    TweenService:Create(UIScale, TweenInfo.new(0.22, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    TweenService:Create(TextLabel, TweenInfo.new(0.09, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Rotation = 14
    }):Play();
    task.delay(p138, function() -- Line: 584
        -- upvalues: u136 (copy), BillboardGui (copy)
        if u136.alert == BillboardGui then
            local v141 = u136;

            if v141.alert then
                v141.alert:Destroy();
                v141.alert = nil;
            end;
        end;
    end);
end;

local function poseTargets(p142: table, p143: number) -- Line: 593
    -- upvalues: u2 (copy)
    local v144 = p143 - p142.since;
    local state = p142.state;

    if state == "cast" then
        if v144 < 0.2 then
            return -152, 26, nil, 0, nil, 30, 0.7;
        end;

        if v144 < 0.36 then
            return -6, -38, 4, 0, nil, 44, 0.6;
        end;

        return -30, -7, nil, 0, nil, 22, 0.5;
    end;

    if state == "wait" then
        local math_max_ret = math.max(0, 1 - (p143 - p142.nibbleAt) / 0.4);

        return math.sin(p143 * 1.9 + p142.phase) * 2 + -30 + math_max_ret * 9, -7, math_max_ret > 0.35 and 13 or nil, 0, nil, 20, 0.55;
    end;

    if state == "bite" then
        return math.sin(p143 * 34) * 3 + -4, -52, 11, 0, nil, 34, 0.6;
    end;

    if state == "fight" then
        if p143 - p142.hookedAt < 0.18 then
            return -104, -72, 4, 0, nil, 46, 0.6;
        end;

        local reel = p142.reel;
        local strain = p142.strain;
        local math_max_ret = math.max(0, 1 - (p143 - p142.tugAt) / 0.4);

        return -24 - reel * 12 + reel * math.sin(p143 * 9) * 6 + math_max_ret * 16 + math.sin(p143 * 43) * (strain * 2.5 + 1), -62 - reel * 12 + reel * math.sin(p143 * 21) * 13, math_max_ret > 0.3 and 18 or (strain > 0.82 and 3 or (reel > 0.5 and 4 or 13)), 0, Vector2.new(reel > 0.5 and math.sin(p143 * 9) > 0.5 and 1 or 0, math_max_ret > 0.45 and 2 or 0), 30, 0.6;
    end;

    local v145 = p142.ending or "reel";

    if u2[v145] - 0.22 < v144 then
        return 0, -7, nil, 0, nil, 20, 0.8;
    end;

    if v145 ~= "landed" then
        if v145 == "snap" then
            if v144 < 0.2 then
                return -116, 24, 11, 0, nil, 46, 0.5;
            end;

            return -6, -7, 16, 0, nil, 14, 0.5;
        end;

        if v145 == "escape" then
            return -14, -7, v144 < 0.3 and 11 or 9, 0, nil, 14, 0.6;
        end;

        return -42, math.sin(p143 * 22) * 12 + -64, nil, 0, nil, 30, 0.7;
    end;

    if v144 < 0.22 then
        return -108, -70, 4, 0, nil, 46, 0.6;
    end;

    local math_sin_ret = math.sin((v144 - 0.22) * 3.141592653589793 / 0.34);
    local math_abs_ret = math.abs(math_sin_ret);

    return math.sin(v144 * 15) * 9 + -118, math.sin(v144 * 15 + 1.2) * 20 + -150, 15, math_abs_ret * 3, nil, 30, 0.6;
end;

local function updateBobber(p146: table, p147: number, p148: number, p149: table) -- Line: 633
    -- upvalues: Players (copy), TILE_SIZE_X (copy), FishingPose (copy), u1 (copy), GameAudio (copy), ripple (copy), burst (copy), u2 (copy), u96 (copy), LocalPlayer (copy), u95 (copy), Color3_new_ret (copy), PlayerGui (copy), emit (copy), poseTargets (copy), springStep (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p146.userId);

    if PlayerByUserId then
        PlayerByUserId = PlayerByUserId.Character;
    end;

    local v150;

    if PlayerByUserId then
        v150 = PlayerByUserId.PrimaryPart;
    else
        v150 = PlayerByUserId;
    end;

    local water = p146.water;
    local surface = p146.surface;
    local v151 = v150 and v150.Position.X < water.X and -1 or 1;
    local v152 = water + Vector3.new(v151 * TILE_SIZE_X, TILE_SIZE_X, 0);

    if v150 and PlayerByUserId then
        local v153 = FishingPose.tips[PlayerByUserId];

        if v153 then
            v152 = Vector3.new(v153.X, v153.Y, water.Z);
        else
            v152 = Vector3.new(v150.Position.X - v151 * 24 * u1, v150.Position.Y + 15 * u1, water.Z);
        end;
    end;

    if p146.state == "cast" then
        if v150 then
            local v154 = p147 - p146.since;

            if not p146.released and v154 >= 0.28 then
                local v155 = v152 - Vector3.new(0, TILE_SIZE_X * 0.2, 0);
                p146.released = true;
                p146.from = v155;
                GameAudio.Play("PunchMiss", v152);
            end;

            if v154 >= 0.7 then
                p146.state = "wait";
                p146.since = p147;
                p146.landedAt = p147;
                ripple(surface, 0, 0.3, 1.2, 0.75);
                ripple(surface, 0, 0.2, 0.8, 0.75, 0.13);
                burst(surface, 0, 8, 3.2, 1.2);
                GameAudio.Play("Splash", water);
            end;
        else
            p146.state = "wait";
            p146.since = p147;
            p146.landedAt = p147 - 5;
        end;
    elseif p146.state == "bite" and p146.biteUntil <= p147 then
        p146.state = "wait";
        p146.since = p147;
    elseif p146.state == "end" and p147 - p146.since >= u2[p146.ending or "reel"] then
        local userId = p146.userId;
        local v156 = u96[userId];

        if not v156 then
            return;
        end;

        u96[userId] = nil;

        if v156.alert then
            v156.alert:Destroy();
            v156.alert = nil;
        end;

        v156.part:Destroy();
        v156.fish.Visible = false;
        v156.surface.dieAt = os.clock() + 1.1;

        return;
    end;

    local state = p146.state;
    local v157 = p147 - p146.since;

    if state == "fight" and p146.userId ~= LocalPlayer.UserId then
        p146.reelTarget = math.noise(p147 * 0.6, p146.phase) > -0.15 and 1 or 0;
        local v158 = 0.5 + math.noise(p147 * 0.9, p146.phase + 5) * 0.9;
        p146.strain = math.clamp(v158, 0, 1);
        local v159 = 0.5 + math.noise(p147 * 0.35, p146.phase + 9) * 0.9;
        p146.zone = math.clamp(v159, 0, 1);

        if p146.fishShape ~= "junk" and math.random() < p148 * 0.45 then
            p146.tugAt = p147;
            ripple(p146.surface, p146.drag, 0.25, 1.3, 0.6);
            burst(p146.surface, p146.drag, 9, 3.8, 1.5);
        end;
    end;

    p146.reel = p146.reel + ((state ~= "fight" and 0 or p146.reelTarget) - p146.reel) * math.min(1, p148 * 9);
    local fishSize = p146.fishSize;
    local v160 = fishSize * 0.45;
    local v161 = p146.minX + v160;
    local v162 = p146.maxX - v160;

    if v162 < v161 then
        v162 = 0;
        v161 = 0;
    end;

    local v163 = -math.max(0.2, fishSize * 0.42 + 0.04);
    local math_min_ret = math.min(v163, -(p146.depth - fishSize * 0.25));
    local fishX = p146.fishX;
    local fishY = p146.fishY;
    local v164 = 2;
    local v165 = 0;
    local v166 = 0;
    local v167 = nil;

    if state == "wait" then
        v165 = p147 - p146.landedAt > 1 and 0.5 or 0;

        if p147 - p146.nibbleAt < 0.3 then
            v167 = p146.fishX < 0 and 1 or -1;
            fishX = -v167 * (v160 + 0.08);
            v164 = 14;
            fishY = -0.26;
        else
            fishX = math.sin(p147 * 0.45 + p146.phase) * 1.1;
            fishY = -(math.sin(p147 * 0.8 + p146.phase) * 0.12 + 0.55);
        end;

        v166 = math.sin(p147 * 3 + p146.phase) * 4;
    elseif state == "bite" then
        v167 = p146.fishX < 0 and 1 or -1;
        fishX = -v167 * v160 * 0.7;
        v166 = math.sin(p147 * 30) * 10;
        fishY = -0.26;
        v165 = 0.6;
        v164 = 16;
    elseif state == "fight" then
        fishX = -v151 * (p146.zone - 0.5) * 2 * 1.1 + v151 * p146.progress * 0.35 + math.noise(p147 * 1.7, p146.phase) * 0.25;
        fishY = -(0.42 + 0.16 * math.noise(p147 * 1.3, p146.phase + 3)) - fishSize * 0.08;
        v166 = math.sin(p147 * 17 + p146.phase) * 14;
        v165 = 0.62;
        v164 = 5;
    elseif state == "end" and (p146.ending == "snap" or p146.ending == "escape") then
        fishX = -v151 * 3;
        v165 = v157 < 0.35 and 0.5 or 0;
        v166 = math.sin(p147 * 20) * 8;
        fishY = -0.7;
        v164 = 4;
    end;

    local v168 = p146.fishShape == "junk" and 0 or v165;
    local math_clamp_ret = math.clamp(fishX, v161, v162);
    local math_clamp_ret2 = math.clamp(fishY, math_min_ret, v163);
    local v169 = (math_clamp_ret - p146.fishX) * math.min(1, p148 * v164);

    if v167 then
        p146.fishDir = v167;
    elseif math.abs(math_clamp_ret - p146.fishX) > 0.04 then
        p146.fishDir = v169 < 0 and -1 or 1;
    end;

    p146.fishX = p146.fishX + v169;
    p146.fishY = p146.fishY + (math_clamp_ret2 - p146.fishY) * math.min(1, p148 * v164);
    p146.fishShow = p146.fishShow + (v168 - p146.fishShow) * math.min(1, p148 * (state == "end" and 7 or 2.5));
    local fish = p146.fish;

    if p146.fishShow < 0.01 or fishSize <= 0 then
        fish.Visible = false;
    else
        if p146.fishFlip ~= p146.fishDir then
            p146.fishFlip = p146.fishDir;
            local v170 = u95[p146.fishShape];
            local v171 = p146.fishDir > 0;
            fish.ImageRectOffset = Vector2.new(v170[1] + (v171 and 0.1 or 31.9), v170[2] + 0.1);
            fish.ImageRectSize = Vector2.new(v171 and 31.8 or -31.8, 31.8);
        end;

        fish.Position = UDim2.fromScale(p146.fishX / 7 + 0.5, 0.5 - p146.fishY / 5);
        fish.Size = UDim2.fromScale(fishSize / 7, fishSize / 5);
        fish.Rotation = v166;
        fish.ImageTransparency = 1 - p146.fishShow;
        fish.Visible = true;
    end;

    local v172 = 0;
    local v173 = 1;
    local v174 = 0;
    local v175 = false;
    local v176;

    if state == "cast" then
        if p146.released then
            local math_clamp_ret3 = math.clamp((v157 - 0.28) / 0.42, 0, 1);
            local v177 = math.abs(water.X - p146.from.X) * 0.22;
            local math_clamp_ret4 = math.clamp(v177, TILE_SIZE_X * 0.5, TILE_SIZE_X * 1.5);
            v176 = p146.from:Lerp(water, math_clamp_ret3) + Vector3.new(0, math_clamp_ret4 * 4 * math_clamp_ret3 * (1 - math_clamp_ret3), 0) - water;
            v172 = math_clamp_ret3 * 420 * -v151;
        else
            v176 = v152 - Vector3.new(0, TILE_SIZE_X * 0.2, 0) - water;
        end;
    elseif state == "wait" then
        v175 = true;
        local v178 = math.sin(p147 * 2.2 + p146.phase) * 0.06;
        local v179 = p147 - p146.landedAt;

        if v179 < 1 then
            v178 = v178 - TILE_SIZE_X * 0.24 * math.exp(v179 * -5) * math.cos(v179 * 13);
        end;

        local v180 = p147 - p146.nibbleAt;

        if v180 < 0.4 then
            v178 = v178 - TILE_SIZE_X * 0.08 * math.sin(v180 / 0.4 * 3.141592653589793);
            v172 = math.sin(v180 * 30) * 9 * (1 - v180 / 0.4);
        end;

        v172 = v172 + math.sin(p147 * 1.3 + p146.phase) * 3;
        v176 = Vector3.new(0, v178, 0);
    elseif state == "bite" then
        local v181 = math.sin(p147 * 40) * 0.06;
        local v182 = -TILE_SIZE_X * 0.2 + math.sin(p147 * 25) * 0.05;
        v176 = Vector3.new(v181, v182, 0);
        v172 = math.sin(p147 * 31) * 10;
        v175 = true;
        v174 = 1;
    elseif state == "fight" then
        local math_max_ret = math.max(0, 1 - (p147 - p146.tugAt) / 0.4);
        p146.drag = p146.drag + (p146.fishX * 0.55 - p146.drag) * math.min(1, p148 * 6);
        local drag = p146.drag;
        local math_min_ret2 = math.min(0, p146.minX + 0.2);
        local math_max_ret2 = math.max(0, p146.maxX - 0.2);
        p146.drag = math.clamp(drag, math_min_ret2, math_max_ret2);
        local v183 = p146.drag * TILE_SIZE_X;
        local v184 = TILE_SIZE_X * (-0.1 + 0.07 * math.noise(p147 * 7, p146.phase + 9) - math_max_ret * 0.1);
        v176 = Vector3.new(v183, v184, 0);
        v172 = math.clamp((p146.fishX - p146.drag) * 40, -28, 28) + math.sin(p147 * 37) * 4;
        v175 = true;
        v174 = 0.45;
    else
        local v185 = p146.from - water;

        if p146.ending == "snap" then
            v174 = math.clamp(v157 / 1, 0, 1);
            local v186 = math.sin(p147 * 3) * 0.05 - TILE_SIZE_X * 0.3 * v174 * v174;
            v176 = v185 + Vector3.new(-v151 * 0.5 * v174, v186, 0);
            v172 = -v151 * 35 * v174;
            v173 = 1 - v174 * v174;
            v175 = v174 < 0.6;
        else
            local math_clamp_ret3 = math.clamp((v157 - (p146.ending == "escape" and 0.4 or 0)) / 0.3, 0, 1);
            v176 = (water + v185):Lerp(v152, math_clamp_ret3 * math_clamp_ret3) + Vector3.new(0, TILE_SIZE_X * 0.4 * 4 * math_clamp_ret3 * (1 - math_clamp_ret3), 0) - water;

            if math_clamp_ret3 == 0 then
                local v187 = math.sin(p147 * 2.6) * 0.07;
                v176 = v176 + Vector3.new(0, v187, 0);
            end;

            v172 = math_clamp_ret3 * 300 * v151;
            v173 = math_clamp_ret3 >= 1 and 0 or 1 - math_clamp_ret3 * 0.5;

            if math_clamp_ret3 == 0 then
                v175 = true;
            else
                v175 = false;
            end;
        end;
    end;

    p146.offset = v176;
    local v188 = 0.043399999999999966 * TILE_SIZE_X;
    p146.float.StudsOffsetWorldSpace = v176 + Vector3.new(0, v188, 0);
    p146.float.Size = UDim2.fromScale(TILE_SIZE_X * 0.36 * v173, TILE_SIZE_X * 0.62 * v173);
    p146.float.Enabled = v173 > 0.02;
    p146.art.Rotation = v172;
    p146.art.GroupTransparency = v174 * 0.3;
    p146.art.GroupColor3 = Color3_new_ret:Lerp(Color3.fromRGB(150, 196, 255), v174);
    p146.ripple.Visible = v175;

    if v175 then
        local v189 = (p147 * ((state == "fight" and true or state == "bite") and 2.6 or 0.7) + p146.phase) % 1;
        p146.ripple.Size = UDim2.fromScale(v189 * 1.1 + 1.1, v189 * 0.05 + 0.1);
        p146.rippleLine.Transparency = v189 * 0.8 + 0.2;
    end;

    if state == "fight" and p146.fishShape ~= "junk" then
        local sprayDue = p146.sprayDue;
        local v190 = p148 * (p146.strain * 11 + 5);
        local Attribute = PlayerGui:GetAttribute("GraphicDetail");
        p146.sprayDue = sprayDue + v190 * (typeof(Attribute) ~= "number" and 1 or math.clamp(Attribute, 0, 1));

        while p146.sprayDue >= 1 do
            p146.sprayDue = p146.sprayDue - 1;
            emit(surface, p146.drag + (math.random() - 0.5) * 0.3, 0.02, (math.random() - 0.5) * 2.2, 1.4 + math.random() * 2, math.random(2, 3) / 32, 0.35 + math.random() * 0.35);
        end;

        if p147 - p146.foamAt > 0.32 then
            p146.foamAt = p147;
            ripple(surface, p146.drag, 0.3, 0.95, 0.55);
        end;
    end;

    local v191;

    if v150 == nil or v173 <= 0.02 then
        v191 = false;
    else
        local v192;

        if state == "end" then
            v192 = p146.ending == "snap";
        else
            v192 = false;
        end;

        v191 = not v192;
    end;

    p146.beam.Enabled = v191;

    if v191 then
        local v193 = TILE_SIZE_X * 0.38;

        if state == "cast" then
            v193 = not p146.released and 0 or TILE_SIZE_X * 0.3;
        elseif state == "bite" then
            v193 = TILE_SIZE_X * 0.1;
        elseif state == "fight" then
            v193 = TILE_SIZE_X * 0.14 * (1 - p146.strain);
        elseif state == "end" then
            if p146.ending == "escape" and v157 < 0.4 then
                v193 = TILE_SIZE_X * 0.5;
            else
                v193 = TILE_SIZE_X * 0.1;
            end;
        end;

        p146.curve = p146.curve + (v193 - p146.curve) * math.min(1, p148 * 10);
        p146.beam.CurveSize0 = p146.curve;
        p146.tip.WorldPosition = v152;
        local v194 = TILE_SIZE_X * 0.62 * 0.4 * v173;
        local math_rad_ret = math.rad(v172);
        local lineEnd = p146.lineEnd;
        local v195 = math.sin(math_rad_ret) * v194;
        local v196 = v188 + math.cos(math_rad_ret) * v194;
        lineEnd.Position = v176 + Vector3.new(v195, v196, 0);
    end;

    if v150 and PlayerByUserId then
        p149[PlayerByUserId] = true;
        local v197, v198, v199, v200, v201, v202, v203 = poseTargets(p146, p147);
        local v204, v205 = springStep(p146.arm, p146.armVel, v197, v202, v203, p148);
        p146.arm = v204;
        p146.armVel = v205;
        local v206, v207 = springStep(p146.back, p146.backVel, v198, v202 * 0.8, 0.7, p148);
        p146.back = v206;
        p146.backVel = v207;
        local pose = p146.pose;
        pose.water = water;
        local back = p146.back;
        pose.arm = p146.arm;
        pose.back = back;
        pose.face = v199;
        pose.lift = v200;
        pose.legs = v201;
        FishingPose.lines[PlayerByUserId] = pose;
    end;
end;

local function updateBobbers(p208: number, p209: number) -- Line: 869
    -- upvalues: u96 (copy), updateBobber (copy), FishingPose (copy)
    local v210 = {};

    for _, v in pairs(u96) do
        updateBobber(v, p208, p209, v210);
    end;

    for i in pairs(FishingPose.lines) do
        if not v210[i] then
            FishingPose.lines[i] = nil;
            FishingPose.tips[i] = nil;
        end;
    end;
end;

local FONT2 = InventoryChrome.FONT;
local FONT_BODY = InventoryChrome.FONT_BODY;
local Font_new_ret = Font.new(InventoryChrome.COUNT_FONT.Family, Enum.FontWeight.Bold);
local Color3_fromRGB_ret9 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret10 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret11 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret12 = Color3.fromRGB(190, 222, 234);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Danger = InventoryChrome.ButtonColors.Danger;
local Color3_fromRGB_ret13 = Color3.fromRGB(120, 200, 255);
local Color3_fromRGB_ret14 = Color3.fromRGB(255, 170, 90);
local Color3_fromRGB_ret15 = Color3.fromRGB(206, 36, 30);
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "Fishing";
ScreenGui.ResetOnSpawn = false;
ScreenGui.DisplayOrder = 26;
ScreenGui.IgnoreGuiInset = true;
ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets;
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
ScreenGui.Parent = PlayerGui;
local UIScale = Instance.new("UIScale");
UIScale.Parent = ScreenGui;
ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 915, Name: rescale
    -- upvalues: ScreenGui (copy), UIScale (copy)
    local AbsoluteSize = ScreenGui.AbsoluteSize;
    local math_min_ret = math.min(AbsoluteSize.X / 900, AbsoluteSize.Y / 560);
    UIScale.Scale = math.clamp(math_min_ret, 0.72, 1.15);
end);
local AbsoluteSize = ScreenGui.AbsoluteSize;
local math_min_ret = math.min(AbsoluteSize.X / 900, AbsoluteSize.Y / 560);
UIScale.Scale = math.clamp(math_min_ret, 0.72, 1.15);

local function moving() -- Line: 923
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function box(p211: userdata, p212: string, p213, p214: number, p215: number) -- Line: 928
    -- upvalues: GameConsole (copy)
    local v216 = GameConsole.Box("ImageLabel", p211, p212, p213, p214);
    v216.ZIndex = p215;
    local ChatFill = v216:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = p215;
    end;

    return v216;
end;

local function inset(p217: userdata, p218: string, p219: number) -- Line: 937
    -- upvalues: Color3_fromRGB_ret11 (copy)
    local v220 = Color3_fromRGB_ret11;
    local Frame = Instance.new("Frame");
    Frame.Name = p218;
    Frame.BorderSizePixel = 0;

    if v220 then
        Frame.BackgroundColor3 = v220;
    else
        Frame.BackgroundTransparency = 1;
    end;

    Frame.Parent = p217;
    Frame.ZIndex = p219;
    local UDim_new_ret = UDim.new(0, 3);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame;

    return Frame;
end;

local function label(p221: userdata, p222: string, p223: string, p224: number, p225, p226: number, p227: boolean?) -- Line: 945
    -- upvalues: FONT_BODY (copy), FONT2 (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p222;
    TextLabel.BackgroundTransparency = 1;
    local v228;

    if p227 then
        v228 = FONT_BODY;
    else
        v228 = FONT2;
    end;

    TextLabel.FontFace = v228;
    TextLabel.Text = p223;
    TextLabel.TextSize = p224;
    TextLabel.TextColor3 = p225;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = p226;
    TextLabel.Parent = p221;

    if p227 then
        TextLabel.TextStrokeTransparency = 1;

        return TextLabel;
    end;

    InventoryChrome.Shadow(TextLabel);

    return TextLabel;
end;

local u229 = {};

local function fade(u230: userdata, u231: userdata, p232: boolean, p233: number, p234: number, u235: function?) -- Line: 972
    -- upvalues: u229 (copy), GuiService (copy), TweenService (copy)
    local v236 = u229[u230];

    if v236 then
        u229[u230] = nil;
        v236.tween:Cancel();
        u231.Parent = u230;
        v236.group:Destroy();
    end;

    local UDim2_new_ret = UDim2.new();
    local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
    u231.Position = UDim2_new_ret;
    u231.Size = UDim2_fromScale_ret;

    if GuiService.ReducedMotionEnabled then
        if u235 then
            u235();
        end;

        return;
    end;

    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Fade";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.Position = UDim2.fromOffset(-14, (not p232 and 0 or p234) - 14);
    CanvasGroup.Size = UDim2.new(1, 28, 1, 28);
    CanvasGroup.GroupTransparency = p232 and 1 or 0;
    CanvasGroup.ZIndex = u231.ZIndex;
    CanvasGroup.Parent = u230;
    u231.Position = UDim2.fromOffset(14, 14);
    u231.Size = UDim2.new(1, -28, 1, -28);
    u231.Parent = CanvasGroup;
    local v237;

    if p232 then
        v237 = TweenInfo.new(p233, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    else
        v237 = TweenInfo.new(p233, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    end;

    local v238 = TweenService:Create(CanvasGroup, v237, {
        GroupTransparency = p232 and 0 or 1,
        Position = UDim2.fromOffset(-14, (p232 and 0 or p234) - 14)
    });
    local u239 = {
        group = CanvasGroup,
        tween = v238
    };
    u229[u230] = u239;
    v238.Completed:Once(function(p240) -- Line: 1004
        -- upvalues: u229 (ref), u230 (copy), u239 (copy), u231 (copy), CanvasGroup (copy), u235 (copy)
        if u229[u230] ~= u239 then
            return;
        end;

        u229[u230] = nil;
        local UDim2_new_ret2 = UDim2.new();
        local UDim2_fromScale_ret2 = UDim2.fromScale(1, 1);
        u231.Position = UDim2_new_ret2;
        u231.Size = UDim2_fromScale_ret2;
        u231.Parent = u230;
        CanvasGroup:Destroy();

        if u235 and p240 == Enum.PlaybackState.Completed then
            u235();
        end;
    end);
    v238:Play();
end;

local function jolt(u241: userdata, p242: table, p243: number) -- Line: 1016
    -- upvalues: GuiService (copy)
    if GuiService.ReducedMotionEnabled then
        return;
    end;

    local Position = u241.Position;

    for i, v in ipairs(p242) do
        task.delay((i - 1) * p243, function() -- Line: 1020
            -- upvalues: u241 (copy), Position (copy), v (copy)
            u241.Position = UDim2.new(Position.X.Scale, v, Position.Y.Scale, Position.Y.Offset);
        end);
    end;
end;

local function keyName() -- Line: 1027
    -- upvalues: UserInputService (copy)
    return UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled and "A" or (UserInputService.KeyboardEnabled and "SPACE" or nil);
end;

local Frame = Instance.new("Frame");
Frame.Name = "Toast";
Frame.BorderSizePixel = 0;
Frame.BackgroundTransparency = 1;
Frame.Parent = ScreenGui;
Frame.AnchorPoint = Vector2.new(0.5, 1);
Frame.Position = UDim2.new(0.5, 0, 1, -258);
Frame.Size = UDim2.fromOffset(440, 46);
Frame.Visible = false;
Frame.ZIndex = 3;
local Frame2 = Instance.new("Frame");
Frame2.Name = "Body";
Frame2.BorderSizePixel = 0;
Frame2.BackgroundTransparency = 1;
Frame2.Parent = Frame;
Frame2.Size = UDim2.fromScale(1, 1);
Frame2.ZIndex = 3;
local v244 = GameConsole.Box("ImageLabel", Frame2, "Box", Color3_fromRGB_ret10, 0.1);
v244.ZIndex = 3;
local ChatFill = v244:FindFirstChild("ChatFill");

if ChatFill then
    ChatFill.ZIndex = 3;
end;

v244.Size = UDim2.fromScale(1, 1);
local TextLabel = Instance.new("TextLabel");
TextLabel.Name = "Text";
TextLabel.BackgroundTransparency = 1;
TextLabel.FontFace = FONT2;
TextLabel.Text = "";
TextLabel.TextSize = 17;
TextLabel.TextColor3 = Color3_new_ret;
TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel.ZIndex = 5;
TextLabel.Parent = Frame2;
InventoryChrome.Shadow(TextLabel);
TextLabel.Position = UDim2.fromOffset(12, 3);
TextLabel.Size = UDim2.new(1, -26, 1, -12);
TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
local u245 = 0;

local function showToast(p246: string, p247) -- Line: 1049
    -- upvalues: u245 (ref), TextLabel (copy), Color3_new_ret (copy), Frame (copy), fade (copy), Frame2 (copy)
    u245 = u245 + 1;
    local u248 = u245;
    TextLabel.Text = p246;
    TextLabel.TextColor3 = p247 or Color3_new_ret;
    Frame.Visible = true;
    fade(Frame, Frame2, true, 0.18, 8);
    task.delay(1.8, function() -- Line: 1056
        -- upvalues: u245 (ref), u248 (copy), fade (ref), Frame (ref), Frame2 (ref)
        if u245 ~= u248 then
            return;
        end;

        fade(Frame, Frame2, false, 0.25, 6, function() -- Line: 1058
            -- upvalues: u245 (ref), u248 (ref), Frame (ref)
            if u245 == u248 then
                Frame.Visible = false;
            end;
        end);
    end);
end;

local Frame3 = Instance.new("Frame");
Frame3.Name = "Cards";
Frame3.BorderSizePixel = 0;
Frame3.BackgroundTransparency = 1;
Frame3.Parent = ScreenGui;
Frame3.AnchorPoint = Vector2.new(0.5, 0);
Frame3.Position = UDim2.fromScale(0.5, 0.2);
Frame3.Size = UDim2.fromOffset(560, 0);
Frame3.AutomaticSize = Enum.AutomaticSize.Y;
local UIListLayout = Instance.new("UIListLayout");
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout.Padding = UDim.new(0, 10);
UIListLayout.Parent = Frame3;

local function placeStack() -- Line: 1078
    -- upvalues: PlayerGui (copy), Frame3 (copy), ScreenGui (copy), UIScale (copy)
    local GameConsole2 = PlayerGui:FindFirstChild("GameConsole", true);

    if not (GameConsole2 and (GameConsole2:IsA("GuiObject") and GameConsole2.Visible)) then
        Frame3.Position = UDim2.fromScale(0.5, 0.2);

        return;
    end;

    local v249 = GameConsole2.AbsolutePosition.Y + GameConsole2.AbsoluteSize.Y;

    for _, child in ipairs(GameConsole2:GetChildren()) do
        if child:IsA("GuiObject") and child.Visible then
            v249 = math.max(v249, child.AbsolutePosition.Y + child.AbsoluteSize.Y);
        end;
    end;

    Frame3.Position = UDim2.new(0.5, 0, 0, (v249 - ScreenGui.AbsolutePosition.Y) / UIScale.Scale + 10);
end;

local Frame4 = Instance.new("Frame");
Frame4.Name = "Coach";
Frame4.BorderSizePixel = 0;
Frame4.BackgroundTransparency = 1;
Frame4.Parent = ScreenGui;
Frame4.Active = false;
Frame4.Size = UDim2.fromOffset(440, 0);
Frame4.AutomaticSize = Enum.AutomaticSize.Y;
Frame4.Visible = false;
Frame4.ZIndex = 7;
local v250 = GameConsole.Box("ImageLabel", Frame4, "Box", Color3_fromRGB_ret10, 0.1);
v250.ZIndex = 7;
local ChatFill2 = v250:FindFirstChild("ChatFill");

if ChatFill2 then
    ChatFill2.ZIndex = 7;
end;

v250.Size = UDim2.fromScale(1, 1);
local Frame5 = Instance.new("Frame");
Frame5.Name = "Content";
Frame5.BorderSizePixel = 0;
Frame5.BackgroundTransparency = 1;
Frame5.Parent = Frame4;
Frame5.Size = UDim2.fromScale(1, 0);
Frame5.AutomaticSize = Enum.AutomaticSize.Y;
Frame5.ZIndex = 8;
local UIPadding = Instance.new("UIPadding");
local UDim_new_ret = UDim.new(0, 18);
local UDim_new_ret2 = UDim.new(0, 20);
UIPadding.PaddingLeft = UDim_new_ret;
UIPadding.PaddingRight = UDim_new_ret2;
local UDim_new_ret3 = UDim.new(0, 14);
local UDim_new_ret4 = UDim.new(0, 18);
UIPadding.PaddingTop = UDim_new_ret3;
UIPadding.PaddingBottom = UDim_new_ret4;
UIPadding.Parent = Frame5;
local UIListLayout2 = Instance.new("UIListLayout");
UIListLayout2.Padding = UDim.new(0, 4);
UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout2.Parent = Frame5;
local TextLabel2 = Instance.new("TextLabel");
TextLabel2.Name = "Tag";
TextLabel2.BackgroundTransparency = 1;
TextLabel2.FontFace = FONT2;
TextLabel2.Text = "Fishing tutorial";
TextLabel2.TextSize = 15;
TextLabel2.TextColor3 = Color3_fromRGB_ret2;
TextLabel2.TextStrokeTransparency = 1;
TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel2.Size = UDim2.new(1, 0, 0, 18);
TextLabel2.ZIndex = 8;
TextLabel2.Parent = Frame5;
local TextLabel3 = Instance.new("TextLabel");
TextLabel3.Name = "Text";
TextLabel3.LayoutOrder = 1;
TextLabel3.BackgroundTransparency = 1;
TextLabel3.FontFace = FONT_BODY;
TextLabel3.TextSize = 19;
TextLabel3.TextColor3 = Color3_new_ret;
TextLabel3.TextStrokeTransparency = 1;
TextLabel3.Size = UDim2.fromScale(1, 0);
TextLabel3.AutomaticSize = Enum.AutomaticSize.Y;
TextLabel3.TextWrapped = true;
TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel3.RichText = true;
TextLabel3.ZIndex = 8;
TextLabel3.Parent = Frame5;
local UIScale2 = Instance.new("UIScale");
UIScale2.Parent = Frame4;
local u251 = 0;

local function showCoach(p252: string, p253: number?) -- Line: 1149
    -- upvalues: u251 (ref), TextLabel3 (ref), GuiService (copy), UIScale2 (copy), TweenService (copy), Frame4 (copy), placeStack (copy)
    u251 = u251 + 1;
    local u254 = u251;

    if TextLabel3.Text ~= p252 then
        TextLabel3.Text = p252;

        if not GuiService.ReducedMotionEnabled then
            UIScale2.Scale = 0.96;
            TweenService:Create(UIScale2, TweenInfo.new(0.18, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end;
    end;

    Frame4.Visible = true;
    placeStack();

    if p253 then
        task.delay(p253, function() -- Line: 1163
            -- upvalues: u251 (ref), u254 (copy), Frame4 (ref)
            if u251 == u254 then
                Frame4.Visible = false;
            end;
        end);
    end;
end;

local function hideCoach() -- Line: 1168
    -- upvalues: u251 (ref), Frame4 (copy)
    u251 = u251 + 1;
    Frame4.Visible = false;
end;

local function gold(p255: string) -- Line: 1172
    return "<font color=\"#ffca08\">" .. p255 .. "</font>";
end;

local Frame6 = Instance.new("Frame");
Frame6.Name = "Line";
Frame6.BorderSizePixel = 0;
Frame6.BackgroundTransparency = 1;
Frame6.Parent = ScreenGui;
Frame6.AnchorPoint = Vector2.new(0.5, 1);
Frame6.Position = UDim2.new(0.5, 0, 1, -72);
Frame6.Size = UDim2.fromOffset(260, 180);
Frame6.Visible = false;
local Frame7 = Instance.new("Frame");
Frame7.Name = "Body";
Frame7.BorderSizePixel = 0;
Frame7.BackgroundTransparency = 1;
Frame7.Parent = Frame6;
Frame7.Size = UDim2.fromScale(1, 1);
local Frame8 = Instance.new("Frame");
Frame8.Name = "Shake";
Frame8.BorderSizePixel = 0;
Frame8.BackgroundTransparency = 1;
Frame8.Parent = Frame7;
Frame8.Size = UDim2.fromScale(1, 1);
local Frame9 = Instance.new("Frame");
Frame9.Name = "Glow";
Frame9.BorderSizePixel = 0;
Frame9.BackgroundTransparency = 1;
Frame9.Parent = Frame8;
Frame9.AnchorPoint = Vector2.new(0.5, 0);
Frame9.Position = UDim2.new(0.5, -1, 0, -5);
Frame9.Size = UDim2.fromOffset(144, 110);
Frame9.Visible = false;
local UIStroke = Instance.new("UIStroke");
UIStroke.Color = Color3_fromRGB_ret2;
UIStroke.Thickness = 3;
UIStroke.Transparency = 0;
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
UIStroke.Parent = Frame9;
local u256, u257 = GameConsole.PixelButton(Frame8, "Hook", Secondary);
u256.AnchorPoint = Vector2.new(0.5, 0);
u256.Position = UDim2.fromScale(0.5, 0);
u256.Size = UDim2.fromOffset(136, 104);
u256.ZIndex = 2;
u256.Selectable = false;
u257.Text = "HOOK";
u257.TextSize = 26;
u257.Position = UDim2.fromOffset(-1, 40);
u257.Size = UDim2.new(1, 0, 0, 28);
u257.ZIndex = 4;
local u258 = {};
local Frame10 = Instance.new("Frame");
Frame10.Name = "Glyph";
Frame10.BorderSizePixel = 0;
Frame10.BackgroundTransparency = 1;
Frame10.Parent = u256;
Frame10.AnchorPoint = Vector2.new(0.5, 0);
Frame10.Position = UDim2.new(0.5, -1, 0, 10);
Frame10.Size = UDim2.fromOffset(24, 28);
Frame10.ZIndex = 3;

local function bar(p259: number, p260: number, p261: number, p262: number) -- Line: 1223
    -- upvalues: Frame10 (copy), Color3_new_ret (copy), u258 (copy)
    local v263 = Color3_new_ret;
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "Bar";
    Frame11.BorderSizePixel = 0;

    if v263 then
        Frame11.BackgroundColor3 = v263;
    else
        Frame11.BackgroundTransparency = 1;
    end;

    Frame11.Parent = Frame10;
    Frame11.Position = UDim2.fromOffset(p259, p260);
    Frame11.Size = UDim2.fromOffset(p261, p262);
    Frame11.ZIndex = 3;
    table.insert(u258, Frame11);

    return Frame11;
end;

local Frame11 = Instance.new("Frame");
Frame11.Name = "Eye";
Frame11.BorderSizePixel = 0;
Frame11.BackgroundTransparency = 1;
Frame11.Parent = Frame10;
Frame11.Position = UDim2.fromOffset(16, 0);
Frame11.Size = UDim2.fromOffset(5, 5);
Frame11.ZIndex = 3;
local UDim_new_ret5 = UDim.new(0.5, 0);
local UICorner = Instance.new("UICorner");
UICorner.CornerRadius = UDim_new_ret5;
UICorner.Parent = Frame11;
local UIStroke2 = Instance.new("UIStroke");
UIStroke2.Color = Color3_new_ret;
UIStroke2.Thickness = 2;
UIStroke2.Transparency = 0;
UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
UIStroke2.Parent = Frame11;
table.insert(u258, UIStroke2);
local Frame12 = Instance.new("Frame");
Frame12.Name = "Bar";
Frame12.BorderSizePixel = 0;

if Color3_new_ret then
    Frame12.BackgroundColor3 = Color3_new_ret;
else
    Frame12.BackgroundTransparency = 1;
end;

Frame12.Parent = Frame10;
Frame12.Position = UDim2.fromOffset(17, 6);
Frame12.Size = UDim2.fromOffset(3, 12);
Frame12.ZIndex = 3;
table.insert(u258, Frame12);
local Frame13 = Instance.new("Frame");
Frame13.Name = "Bend";
Frame13.BorderSizePixel = 0;
Frame13.BackgroundTransparency = 1;
Frame13.Parent = Frame10;
Frame13.Position = UDim2.fromOffset(0, 18);
Frame13.Size = UDim2.fromOffset(24, 10);
Frame13.ClipsDescendants = true;
Frame13.ZIndex = 3;
local Frame14 = Instance.new("Frame");
Frame14.Name = "Ring";
Frame14.BorderSizePixel = 0;
Frame14.BackgroundTransparency = 1;
Frame14.Parent = Frame13;
Frame14.Position = UDim2.fromOffset(4, -6.5);
Frame14.Size = UDim2.fromOffset(13, 13);
Frame14.ZIndex = 3;
local UDim_new_ret6 = UDim.new(0.5, 0);
local UICorner2 = Instance.new("UICorner");
UICorner2.CornerRadius = UDim_new_ret6;
UICorner2.Parent = Frame14;
local UIStroke3 = Instance.new("UIStroke");
UIStroke3.Color = Color3_new_ret;
UIStroke3.Thickness = 3;
UIStroke3.Transparency = 0;
UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
UIStroke3.Parent = Frame14;
table.insert(u258, UIStroke3);
local Frame15 = Instance.new("Frame");
Frame15.Name = "Bar";
Frame15.BorderSizePixel = 0;

if Color3_new_ret then
    Frame15.BackgroundColor3 = Color3_new_ret;
else
    Frame15.BackgroundTransparency = 1;
end;

Frame15.Parent = Frame10;
Frame15.Position = UDim2.fromOffset(1, 12);
Frame15.Size = UDim2.fromOffset(3, 6);
Frame15.ZIndex = 3;
table.insert(u258, Frame15);
local Frame16 = Instance.new("Frame");
Frame16.Name = "Bar";
Frame16.BorderSizePixel = 0;

if Color3_new_ret then
    Frame16.BackgroundColor3 = Color3_new_ret;
else
    Frame16.BackgroundTransparency = 1;
end;

Frame16.Parent = Frame10;
Frame16.Position = UDim2.fromOffset(2.5, 13.5);
Frame16.Size = UDim2.fromOffset(5, 2.5);
Frame16.ZIndex = 3;
table.insert(u258, Frame16);
Frame16.Rotation = 40;
local Text = InventoryChrome.ButtonColors.Text;
local TextLabel4 = Instance.new("TextLabel");
TextLabel4.Name = "Sub";
TextLabel4.BackgroundTransparency = 1;
TextLabel4.FontFace = FONT_BODY;
TextLabel4.Text = "";
TextLabel4.TextSize = 12;
TextLabel4.TextColor3 = Text;
TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel4.ZIndex = 4;
TextLabel4.Parent = u256;
TextLabel4.TextStrokeTransparency = 1;
TextLabel4.Position = UDim2.fromOffset(0, 68);
TextLabel4.Size = UDim2.new(1, -2, 0, 16);
TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
local Frame17 = Instance.new("Frame");
Frame17.Name = "Timer";
Frame17.BorderSizePixel = 0;

if Color3_fromRGB_ret then
    Frame17.BackgroundColor3 = Color3_fromRGB_ret;
else
    Frame17.BackgroundTransparency = 1;
end;

Frame17.Parent = u256;
Frame17.AnchorPoint = Vector2.new(0.5, 0);
Frame17.Position = UDim2.new(0.5, -1, 0, 86);
Frame17.Size = UDim2.fromOffset(96, 6);
Frame17.BackgroundTransparency = 0.7;
Frame17.ZIndex = 3;
Frame17.Visible = false;
local Frame18 = Instance.new("Frame");
Frame18.Name = "Fill";
Frame18.BorderSizePixel = 0;

if Color3_fromRGB_ret2 then
    Frame18.BackgroundColor3 = Color3_fromRGB_ret2;
else
    Frame18.BackgroundTransparency = 1;
end;

Frame18.Parent = Frame17;
Frame18.Size = UDim2.fromScale(1, 1);
Frame18.ZIndex = 4;
local Frame19 = Instance.new("Frame");
Frame19.Name = "Row";
Frame19.BorderSizePixel = 0;
Frame19.BackgroundTransparency = 1;
Frame19.Parent = Frame8;
Frame19.Position = UDim2.fromOffset(0, 114);
Frame19.Size = UDim2.new(1, 0, 0, 62);
local UIListLayout3 = Instance.new("UIListLayout");
UIListLayout3.FillDirection = Enum.FillDirection.Horizontal;
UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center;
UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center;
UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout3.Padding = UDim.new(0, 8);
UIListLayout3.Parent = Frame19;
local Frame20 = Instance.new("Frame");
Frame20.Name = "Key";
Frame20.BorderSizePixel = 0;

if Color3_fromRGB_ret11 then
    Frame20.BackgroundColor3 = Color3_fromRGB_ret11;
else
    Frame20.BackgroundTransparency = 1;
end;

Frame20.Parent = Frame19;
Frame20.ZIndex = 3;
local UDim_new_ret7 = UDim.new(0, 3);
local UICorner3 = Instance.new("UICorner");
UICorner3.CornerRadius = UDim_new_ret7;
UICorner3.Parent = Frame20;
local u264 = Frame20;
u264.Size = UDim2.fromOffset(64, 26);
local TextLabel5 = Instance.new("TextLabel");
TextLabel5.Name = "Text";
TextLabel5.BackgroundTransparency = 1;
TextLabel5.FontFace = FONT2;
TextLabel5.Text = "";
TextLabel5.TextSize = 13;
TextLabel5.TextColor3 = Color3_fromRGB_ret12;
TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel5.ZIndex = 4;
TextLabel5.Parent = u264;
InventoryChrome.Shadow(TextLabel5);
local u265 = TextLabel5;
u265.Size = UDim2.fromScale(1, 1);
u265.TextXAlignment = Enum.TextXAlignment.Center;
local v266, v267 = GameConsole.PixelButton(Frame19, "Stop", Danger);
v266.LayoutOrder = 1;
v266.Size = UDim2.fromOffset(156, 62);
v266.ZIndex = 3;
v267.Text = "Stop fishing";
v267.TextSize = 17;
v267.ZIndex = 4;
local u268 = "";
local u269 = {
    dredge = false,
    cupEnd = 0,
    score = nil,
    second = -1,
    text = ""
};

local function setHookMode(p270: string) -- Line: 1300
    -- upvalues: u268 (ref), u256 (copy), InventoryChrome (copy), Secondary (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy), u258 (copy), u257 (copy), TextLabel4 (copy), Frame17 (copy), Frame8 (copy)
    if u268 == p270 then
        return;
    end;

    u268 = p270;
    local v271 = p270 == "bite";
    local v272;

    if v271 then
        v272 = InventoryChrome.ButtonColors.Primary;
    else
        v272 = Secondary;
    end;

    u256.ImageColor3 = v272;
    local v273;

    if v271 then
        v273 = Color3_fromRGB_ret2;
    else
        v273 = Color3_new_ret;
    end;

    for _, v in ipairs(u258) do
        if v:IsA("UIStroke") then
            v.Color = v273;
        elseif v:IsA("Frame") then
            v.BackgroundColor3 = v273;
        end;
    end;

    u257.Text = v271 and "HOOK!" or "HOOK";
    TextLabel4.TextStrokeTransparency = 1;
    Frame17.Visible = v271;

    if not v271 then
        Frame8.Position = UDim2.new();
    end;
end;

local function showHook(p274: boolean) -- Line: 1315
    -- upvalues: UserInputService (copy), u265 (ref), u264 (ref), setHookMode (copy), Frame8 (copy), Frame6 (copy), fade (copy), Frame7 (copy)
    if p274 then
        local v275 = UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled and "A" or (UserInputService.KeyboardEnabled and "SPACE" or nil);
        u265.Text = v275 or "";
        u264.Visible = v275 ~= nil;
        setHookMode("calm");
        Frame8.Position = UDim2.new();

        if not Frame6.Visible then
            Frame6.Visible = true;
            fade(Frame6, Frame7, true, 0.2, 14);
        end;
    elseif Frame6.Visible then
        fade(Frame6, Frame7, false, 0.14, 10, function() -- Line: 1327
            -- upvalues: Frame6 (ref)
            Frame6.Visible = false;
        end);
    end;
end;

local function shakeHook() -- Line: 1334
    -- upvalues: jolt (copy), Frame8 (copy)
    jolt(Frame8, { -8, 7, -5, 3, 0 }, 0.045);
end;

local TextButton = Instance.new("TextButton");
TextButton.Name = "HoldAnywhere";
TextButton.BackgroundTransparency = 1;
TextButton.Text = "";
TextButton.AutoButtonColor = false;
TextButton.Size = UDim2.fromScale(1, 1);
TextButton.Selectable = false;
TextButton.Visible = false;
TextButton.ZIndex = 1;
TextButton.Parent = ScreenGui;
local Frame21 = Instance.new("Frame");
Frame21.Name = "Reel";
Frame21.BorderSizePixel = 0;
Frame21.BackgroundTransparency = 1;
Frame21.Parent = ScreenGui;
Frame21.AnchorPoint = Vector2.new(0.5, 1);
Frame21.Position = UDim2.new(0.5, 0, 1, -16);
Frame21.Size = UDim2.fromOffset(560, 150);
Frame21.Visible = false;
Frame21.ZIndex = 2;
local Frame22 = Instance.new("Frame");
Frame22.Name = "Body";
Frame22.BorderSizePixel = 0;
Frame22.BackgroundTransparency = 1;
Frame22.Parent = Frame21;
Frame22.Size = UDim2.fromScale(1, 1);
Frame22.ZIndex = 2;
local v276 = GameConsole.Box("ImageLabel", Frame22, "Shell", Color3_fromRGB_ret9, 0.3);
v276.ZIndex = 2;
local ChatFill3 = v276:FindFirstChild("ChatFill");

if ChatFill3 then
    ChatFill3.ZIndex = 2;
end;

v276.Size = UDim2.fromScale(1, 1);
local v277 = GameConsole.Box("ImageLabel", Frame22, "Well", Color3_fromRGB_ret10, 0.1);
v277.ZIndex = 3;
local ChatFill4 = v277:FindFirstChild("ChatFill");

if ChatFill4 then
    ChatFill4.ZIndex = 3;
end;

v277.Position = UDim2.fromOffset(8, 6);
v277.Size = UDim2.new(1, -16, 1, -14);
local TextLabel6 = Instance.new("TextLabel");
TextLabel6.Name = "Hint";
TextLabel6.BackgroundTransparency = 1;
TextLabel6.FontFace = FONT2;
TextLabel6.Text = "";
TextLabel6.TextSize = 19;
TextLabel6.TextColor3 = Color3_new_ret;
TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel6.ZIndex = 6;
TextLabel6.Parent = v277;
InventoryChrome.Shadow(TextLabel6);
TextLabel6.Position = UDim2.fromOffset(18, 12);
TextLabel6.Size = UDim2.new(1, -200, 0, 24);
local TextLabel7 = Instance.new("TextLabel");
TextLabel7.Name = "Status";
TextLabel7.BackgroundTransparency = 1;
TextLabel7.FontFace = FONT2;
TextLabel7.Text = "";
TextLabel7.TextSize = 14;
TextLabel7.TextColor3 = Color3_fromRGB_ret5;
TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel7.ZIndex = 6;
TextLabel7.Parent = v277;
InventoryChrome.Shadow(TextLabel7);
TextLabel7.AnchorPoint = Vector2.new(1, 0);
TextLabel7.Position = UDim2.new(1, -20, 0, 15);
TextLabel7.Size = UDim2.fromOffset(170, 20);
TextLabel7.TextXAlignment = Enum.TextXAlignment.Right;
local u278 = block(v277, "TrackHolder");
u278.Position = UDim2.fromOffset(18, 42);
u278.Size = UDim2.new(1, -38, 0, 30);
u278.ZIndex = 4;
local v279 = inset(u278, "Tension", 4);
v279.Size = UDim2.fromScale(1, 1);
v279.ClipsDescendants = true;
local u280 = block(v279, "SlackEnd", Color3_fromRGB_ret4);
u280.Size = UDim2.fromScale(0.07, 1);
u280.ZIndex = 5;
local u281 = block(v279, "SnapEnd", Color3_fromRGB_ret3);
u281.AnchorPoint = Vector2.new(1, 0);
u281.Position = UDim2.fromScale(1, 0);
u281.Size = UDim2.fromScale(0.07, 1);
u281.ZIndex = 5;
local u282 = block(v279, "Zone", Color3_fromRGB_ret5);
u282.AnchorPoint = Vector2.new(0.5, 0);
u282.Size = UDim2.fromScale(0.3, 1);
u282.ZIndex = 6;
local u283 = {};

for i = 0, 1 do
    local v284 = block(u282, "Edge", Color3_fromRGB_ret5);
    v284.AnchorPoint = Vector2.new(i, 0);
    v284.Position = UDim2.fromScale(i, 0);
    v284.Size = UDim2.new(0, 2, 1, 0);
    v284.ZIndex = 7;
    table.insert(u283, v284);
    local _ = i;
end;

local ImageLabel = Instance.new("ImageLabel");
ImageLabel.Name = "Fish";
ImageLabel.BackgroundTransparency = 1;
ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
ImageLabel.Size = UDim2.fromOffset(30, 30);
ImageLabel.Image = AssetImages.Get("fish_page1.png");
ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel.ImageColor3 = Color3_fromRGB_ret8;
ImageLabel.ImageTransparency = 0.15;
ImageLabel.ZIndex = 8;
ImageLabel.Parent = u282;
local u285 = 0;
local u286 = 0.5;
local v287 = block(u278, "Rail");
v287.Size = UDim2.fromScale(1, 1);
v287.ZIndex = 9;
local u288 = block(v287, "Needle");
u288.AnchorPoint = Vector2.new(0.5, 0);
u288.Size = UDim2.new(0, 12, 1, 0);
u288.ZIndex = 9;
local u289 = block(u288, "Line", Color3_new_ret);
u289.AnchorPoint = Vector2.new(0.5, 0);
u289.Position = UDim2.fromScale(0.5, 0);
u289.Size = UDim2.new(0, 3, 1, 3);
u289.ZIndex = 9;
local v290 = block(u288, "Float", (Color3.fromRGB(34, 22, 22)));
v290.AnchorPoint = Vector2.new(0.5, 1);
v290.Position = UDim2.new(0.5, 0, 0, 3);
v290.Size = UDim2.fromOffset(12, 14);
v290.ZIndex = 10;
local v291 = block(v290, "Cap", Color3_fromRGB_ret15);
v291.Position = UDim2.fromOffset(1, 1);
v291.Size = UDim2.fromOffset(10, 6);
v291.ZIndex = 11;
local v292 = block(v290, "Belly", Color3_new_ret);
v292.Position = UDim2.fromOffset(1, 8);
v292.Size = UDim2.fromOffset(10, 5);
v292.ZIndex = 11;
local v293 = inset(v277, "Meter", 5);
v293.Position = UDim2.fromOffset(18, 82);
v293.Size = UDim2.new(1, -168, 0, 12);
v293.ClipsDescendants = true;
local u294 = block(v293, "Fill", Color3_fromRGB_ret5);
u294.ZIndex = 6;
u294.Size = UDim2.fromScale(0.3, 1);
local u295 = inset(v277, "Perfect", 5);
u295.AnchorPoint = Vector2.new(1, 0.5);
u295.Position = UDim2.new(1, -78, 0, 88);
u295.Size = UDim2.fromOffset(74, 22);
local u296 = label(u295, "Text", "PERFECT", 11, Color3_fromRGB_ret2, 6);
u296.Size = UDim2.fromScale(1, 1);
u296.TextXAlignment = Enum.TextXAlignment.Center;
local u297 = label(v277, "Percent", "", 17, Color3_new_ret, 6);
u297.FontFace = Font_new_ret;
u297.AnchorPoint = Vector2.new(1, 0.5);
u297.Position = UDim2.new(1, -20, 0, 88);
u297.Size = UDim2.fromOffset(52, 22);
u297.TextXAlignment = Enum.TextXAlignment.Right;
local u298 = inset(v277, "Hold", 5);
u298.Position = UDim2.fromOffset(18, 102);
u298.Size = UDim2.fromOffset(62, 22);
local u299 = label(u298, "Text", "", 12, InventoryChrome.ButtonColors.Text, 6);
u299.Size = UDim2.fromScale(1, 1);
u299.TextXAlignment = Enum.TextXAlignment.Center;
local u300 = label(v277, "HowTo", "", 14, Color3_fromRGB_ret12, 6, true);
u300.Position = UDim2.fromOffset(90, 102);
u300.Size = UDim2.new(1, -110, 0, 22);
local u301 = block(v277, "Flash", Color3_new_ret);
u301.Position = UDim2.fromOffset(7, 8);
u301.Size = UDim2.new(1, -17, 1, -18);
u301.BackgroundTransparency = 1;
u301.ZIndex = 12;
local u302 = nil;
local u303 = {};
local u304 = false;
local u305 = false;
local u306 = 0;
local u307 = 1;
local u308 = (-1 / 0);
local u309 = 0;

local function isHolding() -- Line: 1515
    -- upvalues: u303 (copy)
    return next(u303) ~= nil;
end;

local u310 = false;

local function setDockHidden(p311: boolean) -- Line: 1521
    -- upvalues: u310 (ref), PlayerGui (copy)
    if p311 == u310 then
        return;
    end;

    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    if FireflyTopia_HUD then
        FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
    end;

    if not (FireflyTopia_HUD and FireflyTopia_HUD:IsA("GuiObject")) then
        return;
    end;

    if p311 and not FireflyTopia_HUD.Visible then
        return;
    end;

    u310 = p311;
    local v312 = not p311 and PlayerGui:GetAttribute("StoreOpen") ~= true;
    FireflyTopia_HUD.Visible = v312;
end;

local function setReeling(p313: boolean) -- Line: 1531
    -- upvalues: PlayerGui (copy), TextButton (copy), u303 (copy), u310 (ref), Frame21 (copy), fade (copy), Frame22 (copy)
    PlayerGui:SetAttribute("FishingReel", p313 and true or nil);
    TextButton.Visible = p313;

    if not p313 then
        table.clear(u303);
    end;

    if p313 then
        if u310 ~= true then
            local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

            if FireflyTopia_HUD then
                FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
            end;

            if FireflyTopia_HUD and (FireflyTopia_HUD:IsA("GuiObject") and FireflyTopia_HUD.Visible) then
                u310 = true;
                FireflyTopia_HUD.Visible = false;
            end;
        end;

        if not Frame21.Visible then
            Frame21.Visible = true;
            fade(Frame21, Frame22, true, 0.22, 24);
        end;
    else
        if Frame21.Visible then
            fade(Frame21, Frame22, false, 0.18, 20, function() -- Line: 1542
                -- upvalues: Frame21 (ref), u310 (ref), PlayerGui (ref)
                Frame21.Visible = false;

                if u310 == false then
                    return;
                end;

                local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

                if FireflyTopia_HUD then
                    FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
                end;

                if FireflyTopia_HUD then
                    if not FireflyTopia_HUD:IsA("GuiObject") then
                        return;
                    end;

                    u310 = false;
                    FireflyTopia_HUD.Visible = PlayerGui:GetAttribute("StoreOpen") ~= true;
                end;
            end);

            return;
        end;

        if u310 == false then
            return;
        end;

        local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

        if FireflyTopia_HUD then
            FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
        end;

        if FireflyTopia_HUD then
            if not FireflyTopia_HUD:IsA("GuiObject") then
                return;
            end;

            u310 = false;
            FireflyTopia_HUD.Visible = PlayerGui:GetAttribute("StoreOpen") ~= true;
        end;
    end;
end;

local function showOutcome(p314: string, p315) -- Line: 1552
    -- upvalues: TextLabel6 (copy), TextLabel7 (copy), GuiService (copy), u301 (copy), TweenService (copy)
    TextLabel6.Text = p314;
    TextLabel6.TextColor3 = p315;
    TextLabel7.Text = "";

    if not GuiService.ReducedMotionEnabled then
        u301.BackgroundTransparency = 0.55;
        TweenService:Create(u301, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
    end;
end;

local function finishFight(p316: boolean, p317: string?) -- Line: 1562
    -- upvalues: u302 (ref), Fishing (copy), u294 (ref), u297 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret5 (copy), TextLabel6 (copy), TextLabel7 (copy), GuiService (copy), u301 (copy), TweenService (copy), u281 (copy), Color3_fromRGB_ret3 (copy), GameAudio (copy), u280 (copy), Color3_fromRGB_ret4 (copy), showCoach (copy), u251 (ref), Frame4 (copy), PlayerGui (copy), TextButton (copy), u303 (copy), Frame21 (copy), fade (copy), Frame22 (copy), u310 (ref)
    local u318 = u302;

    if not u318 or u318.done then
        return;
    end;

    u318.done = true;
    local v319;

    if p316 then
        v319 = u318.perfect;
    else
        v319 = p316;
    end;

    Fishing:FireServer("Result", u318.token, p316, v319, p317, u318.sim.step, u318.toggles);

    if p316 then
        u294.Size = UDim2.fromScale(1, 1);
        u297.Text = "100%";
        local v320;

        if u318.perfect then
            v320 = Color3_fromRGB_ret2;
        else
            v320 = Color3_fromRGB_ret5;
        end;

        TextLabel6.Text = u318.perfect and "PERFECT CATCH" or "LANDED";
        TextLabel6.TextColor3 = v320;
        TextLabel7.Text = "";

        if not GuiService.ReducedMotionEnabled then
            u301.BackgroundTransparency = 0.55;
            TweenService:Create(u301, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
        end;
    elseif p317 == "snap" then
        u281.BackgroundTransparency = 0.1;
        TextLabel6.Text = "LINE SNAPPED";
        TextLabel6.TextColor3 = Color3_fromRGB_ret3;
        TextLabel7.Text = "";

        if not GuiService.ReducedMotionEnabled then
            u301.BackgroundTransparency = 0.55;
            TweenService:Create(u301, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
        end;

        GameAudio.Play("PunchLocked");
    else
        u280.BackgroundTransparency = 0.1;
        TextLabel6.Text = "IT GOT AWAY";
        TextLabel6.TextColor3 = Color3_fromRGB_ret4;
        TextLabel7.Text = "";

        if not GuiService.ReducedMotionEnabled then
            u301.BackgroundTransparency = 0.55;
            TweenService:Create(u301, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
        end;
    end;

    if u318.tutorial and not p316 then
        showCoach(p317 == "snap" and "The line snapped: the float sat in the <font color=\"#ffca08\">red</font> end too long. Let go sooner! Cast again and try once more." or "It slipped away. Keep the float <font color=\"#ffca08\">on the fish</font> so the meter fills. Cast again, you\'ve got this!", 9);
    elseif u318.tutorial then
        u251 = u251 + 1;
        Frame4.Visible = false;
    end;

    task.delay(0.8, function() -- Line: 1586
        -- upvalues: u302 (ref), u318 (copy), PlayerGui (ref), TextButton (ref), u303 (ref), Frame21 (ref), fade (ref), Frame22 (ref), u310 (ref)
        if u302 == u318 then
            u302 = nil;
            PlayerGui:SetAttribute("FishingReel", nil);
            TextButton.Visible = false;
            table.clear(u303);

            if Frame21.Visible then
                fade(Frame21, Frame22, false, 0.18, 20, function() -- Line: 1542
                    -- upvalues: Frame21 (ref), u310 (ref), PlayerGui (ref)
                    Frame21.Visible = false;

                    if u310 == false then
                        return;
                    end;

                    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

                    if FireflyTopia_HUD then
                        FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
                    end;

                    if FireflyTopia_HUD then
                        if not FireflyTopia_HUD:IsA("GuiObject") then
                            return;
                        end;

                        u310 = false;
                        FireflyTopia_HUD.Visible = PlayerGui:GetAttribute("StoreOpen") ~= true;
                    end;
                end);

                return;
            end;

            if u310 == false then
                return;
            end;

            local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

            if FireflyTopia_HUD then
                FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
            end;

            if FireflyTopia_HUD then
                if not FireflyTopia_HUD:IsA("GuiObject") then
                    return;
                end;

                u310 = false;
                FireflyTopia_HUD.Visible = PlayerGui:GetAttribute("StoreOpen") ~= true;
            end;
        end;
    end);
end;

local function startFight(p321: number, p322: table) -- Line: 1594
    -- upvalues: u304 (ref), Frame6 (copy), fade (copy), Frame7 (copy), u306 (ref), FishingFight (copy), u302 (ref), TextLabel6 (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), UserInputService (copy), u299 (copy), u300 (copy), u282 (copy), u95 (copy), ImageLabel (copy), u285 (ref), u286 (ref), u280 (copy), u281 (copy), u295 (copy), u296 (copy), Color3_fromRGB_ret2 (copy), u301 (copy), u278 (copy), PlayerGui (copy), TextButton (copy), u310 (ref), Frame21 (copy), Frame22 (copy), GameAudio (copy), u251 (ref), TextLabel3 (ref), GuiService (copy), UIScale2 (copy), TweenService (copy), Frame4 (copy), placeStack (copy)
    u304 = false;

    if Frame6.Visible then
        fade(Frame6, Frame7, false, 0.14, 10, function() -- Line: 1327
            -- upvalues: Frame6 (ref)
            Frame6.Visible = false;
        end);
    end;

    u306 = 0;
    local v323 = FishingFight.new(p322);
    u302 = {
        carry = 0,
        held = false,
        perfect = true,
        done = false,
        coached = nil,
        token = p321,
        params = p322,
        sim = v323,
        toggles = {},
        tension = v323.tension,
        zone = v323.zone,
        progress = v323.progress,
        tutorial = p322.tutorial == true,
        paused = p322.tutorial == true
    };
    local v324 = p322.tier == "monster";
    TextLabel6.Text = tostring(p322.hint or "Fish on!");
    local v325;

    if v324 then
        v325 = Color3_fromRGB_ret3;
    else
        v325 = Color3_new_ret;
    end;

    TextLabel6.TextColor3 = v325;
    local v326 = UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled and "A" or (UserInputService.KeyboardEnabled and "SPACE" or nil);
    u299.Text = v326 or "HOLD";
    u300.Text = v326 and "hold to reel, let go for slack" or "anywhere to reel, let go for slack";
    u282.Size = UDim2.fromScale((p322.zone or 0.17) * 2, 1);
    local v327 = u95[tostring(p322.tier)];
    ImageLabel.Visible = v327 ~= nil;
    u285 = 0;
    u286 = v323.zone;

    if v327 then
        local math_round_ret = math.round(v327[3] * 12 + 20);
        ImageLabel.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
    end;

    u280.BackgroundTransparency = 0.8;
    u281.BackgroundTransparency = 0.8;
    u295.BackgroundTransparency = 0;
    u296.TextTransparency = 0;
    u296.TextColor3 = Color3_fromRGB_ret2;
    u301.BackgroundTransparency = 1;
    u278.Position = UDim2.fromOffset(18, 42);
    PlayerGui:SetAttribute("FishingReel", true);
    TextButton.Visible = true;

    if u310 ~= true then
        local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

        if FireflyTopia_HUD then
            FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
        end;

        if FireflyTopia_HUD and (FireflyTopia_HUD:IsA("GuiObject") and FireflyTopia_HUD.Visible) then
            u310 = true;
            FireflyTopia_HUD.Visible = false;
        end;
    end;

    if not Frame21.Visible then
        Frame21.Visible = true;
        fade(Frame21, Frame22, true, 0.22, 24);
    end;

    GameAudio.Play("Splash");

    if p322.tutorial then
        local v328 = v326 == nil and "Hold the screen" or (v326 == "A" and "Hold A" or "Hold Space or click");
        local v329 = ("<font color=\"#ffca08\">" .. v328 .. "</font>") .. " to reel: the float moves right. " .. "<font color=\"#ffca08\">Let go</font>" .. " and it drifts back left.\n" .. "Keep the float " .. "<font color=\"#ffca08\">on the fish</font>" .. " (the green band) to fill the meter. Too far right and the line snaps!\n" .. ("<font color=\"#ffca08\">" .. v328 .. "</font>") .. " to start.";
        u251 = u251 + 1;

        if TextLabel3.Text ~= v329 then
            TextLabel3.Text = v329;

            if not GuiService.ReducedMotionEnabled then
                UIScale2.Scale = 0.96;
                TweenService:Create(UIScale2, TweenInfo.new(0.18, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play();
            end;
        end;

        Frame4.Visible = true;
        placeStack();
    end;
end;

local function drawFight(p330: table, p331: number, p332: number, p333: boolean) -- Line: 1636
    -- upvalues: u282 (copy), u283 (copy), ImageLabel (copy), u286 (ref), u285 (ref), u95 (copy), GuiService (copy), u288 (ref), u289 (ref), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_new_ret (copy), u294 (ref), Color3_fromRGB_ret5 (copy), u297 (copy), u295 (copy), u296 (copy), Color3_fromRGB_ret12 (copy), u280 (copy), u281 (copy), TextLabel7 (copy), u303 (copy), u298 (copy), InventoryChrome (copy), Color3_fromRGB_ret11 (copy), u96 (copy), LocalPlayer (copy)
    local v334 = p330.params.zone or 0.17;
    u282.Position = UDim2.fromScale(p330.zone, 0);
    u282.BackgroundTransparency = p333 and 0.45 or 0.7;

    for _, v in ipairs(u283) do
        v.BackgroundTransparency = p333 and 0 or 0.35;
    end;

    if ImageLabel.Visible then
        local v335 = p330.zone - u286;
        u286 = p330.zone;
        local v336;

        if math.abs(v335) < 0.0004 then
            v336 = u285;
        else
            v336 = v335 > 0 and 1 or -1;
        end;

        local v337 = v336 == 0 and 1 or v336;

        if v337 ~= u285 then
            u285 = v337;
            local v338 = u95[tostring(p330.params.tier)];

            if v338 then
                local v339 = v337 > 0;
                ImageLabel.ImageRectOffset = Vector2.new(v338[1] + (v339 and 0.1 or 31.9), v338[2] + 0.1);
                ImageLabel.ImageRectSize = Vector2.new(v339 and 31.8 or -31.8, 31.8);
            end;
        end;

        ImageLabel.Rotation = (GuiService.ReducedMotionEnabled or p330.done) and 0 or math.sin(p331 * 9) * 5;
    end;

    u288.Position = UDim2.fromScale(p330.tension, 0);
    local v340 = p330.tension > 0.88;
    local v341 = p330.tension < 0.12;
    local v342;

    if v340 then
        v342 = Color3_fromRGB_ret3;
    elseif v341 then
        v342 = Color3_fromRGB_ret4;
    else
        v342 = Color3_new_ret;
    end;

    u289.BackgroundColor3 = v342;
    local math_clamp_ret = math.clamp(p330.progress, 0, 1);
    u294.Size = UDim2.fromScale(math_clamp_ret, 1);
    local v343;

    if p333 then
        v343 = Color3_fromRGB_ret5;
    else
        v343 = Color3.fromRGB(150, 176, 96);
    end;

    u294.BackgroundColor3 = v343;
    u297.Text = math.floor(math_clamp_ret * 100 + 0.5) .. "%";

    if not p330.perfect then
        u295.BackgroundTransparency = 0.6;
        u296.TextTransparency = 0.55;
        u296.TextColor3 = Color3_fromRGB_ret12;
    end;

    local v344 = math.floor(p331 * 8) % 2 == 0;
    u280.BackgroundTransparency = v341 and (v344 and 0.25 or 0.55) or 0.8;
    u281.BackgroundTransparency = v340 and (v344 and 0.25 or 0.55) or 0.8;

    if p333 then
        TextLabel7.Text = "REELING IN";
        TextLabel7.TextColor3 = Color3_fromRGB_ret5;
    elseif p330.tension > p330.zone + v334 then
        TextLabel7.Text = v340 and "LET GO!" or "TOO TIGHT";
        TextLabel7.TextColor3 = Color3_fromRGB_ret3;
    else
        TextLabel7.Text = v341 and "HOLD TO REEL!" or "TOO SLACK";
        TextLabel7.TextColor3 = Color3_fromRGB_ret4;
    end;

    local v345 = next(u303) ~= nil;
    u298.Position = UDim2.fromOffset(18, v345 and 104 or 102);
    local v346;

    if v345 then
        v346 = InventoryChrome.ButtonColors.Primary;
    else
        v346 = Color3_fromRGB_ret11;
    end;

    u298.BackgroundColor3 = v346;
    local v347 = u96[LocalPlayer.UserId];

    if v347 and v347.state == "fight" then
        local tension = p330.tension;
        local zone = p330.zone;
        v347.reelTarget = v345 and 1 or 0;
        v347.strain = tension;
        v347.zone = zone;
        v347.progress = math_clamp_ret;
    end;
end;

local function stepFight(p348: number, p349: number) -- Line: 1694
    -- upvalues: u302 (ref), u303 (copy), drawFight (copy), FishingFight (copy), jolt (copy), u278 (copy), GameAudio (copy), u96 (copy), LocalPlayer (copy), ripple (copy), burst (copy), u251 (ref), TextLabel3 (ref), GuiService (copy), UIScale2 (copy), TweenService (copy), Frame4 (copy), placeStack (copy), finishFight (copy)
    local v350 = u302;

    if not v350 or v350.done then
        return;
    end;

    local params = v350.params;

    if v350.paused then
        if next(u303) == nil then
            drawFight(v350, p349, p348, FishingFight.InZone(v350.sim));

            return;
        end;

        v350.paused = false;
    end;

    local v351 = params.zone or 0.17;
    local sim = v350.sim;
    local v352 = next(u303) ~= nil;
    v350.carry = math.min(v350.carry + p348, 0.25);
    local v353 = 0;

    while v350.carry >= FishingFight.STEP and not sim.result do
        v350.carry = v350.carry - FishingFight.STEP;

        if v352 ~= v350.held then
            v350.held = v352;
            table.insert(v350.toggles, sim.step);
        end;

        FishingFight.Step(sim, v352);

        if sim.surged ~= 0 then
            v353 = sim.surged;
        end;
    end;

    local v354 = tonumber(v350.params.perfectSlack) or 0;
    local zone = sim.zone;
    local progress = sim.progress;
    local v355 = sim.perfect or sim.outside <= v354;
    v350.tension = sim.tension;
    v350.zone = zone;
    v350.progress = progress;
    v350.perfect = v355;

    if v353 ~= 0 then
        local v356 = v353 > 0;
        jolt(u278, v356 and { 21, 15, 20, 18 } or { 16, 19, 18 }, 0.04);

        if v356 then
            GameAudio.Play("Splash");
        end;

        local v357 = u96[LocalPlayer.UserId];

        if v357 and (v357.state == "fight" and v356) then
            v357.tugAt = p349;
            ripple(v357.surface, v357.drag, 0.25, 1.3, 0.6);
            burst(v357.surface, v357.drag, 9, 3.8, 1.5);
        end;
    end;

    drawFight(v350, p349, p348, (FishingFight.InZone(sim)));

    if v350.tutorial then
        local v358 = v350.tension > 0.86 and "danger" or (v350.tension > v350.zone + v351 and "right" or (v350.tension < v350.zone - v351 and "left" or "in"));

        if v358 ~= v350.coached then
            v350.coached = v358;
            local v359 = ({
                danger = "<font color=\"#ffca08\">Let go!</font> The line is about to snap!",
                right = "Too tight. <font color=\"#ffca08\">Let go</font> a little to drift back onto the fish.",
                left = "<font color=\"#ffca08\">Hold</font> to reel the float back onto the fish!",
                ["in"] = "Nice! Stay <font color=\"#ffca08\">on the fish</font>: the meter is filling up."
            })[v358];
            u251 = u251 + 1;

            if TextLabel3.Text ~= v359 then
                TextLabel3.Text = v359;

                if not GuiService.ReducedMotionEnabled then
                    UIScale2.Scale = 0.96;
                    TweenService:Create(UIScale2, TweenInfo.new(0.18, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Scale = 1
                    }):Play();
                end;
            end;

            Frame4.Visible = true;
            placeStack();
        end;
    end;

    if sim.result == "landed" then
        finishFight(true, nil);

        return;
    end;

    if sim.result then
        finishFight(false, sim.result);
    end;
end;

local function press(p360) -- Line: 1763
    -- upvalues: u302 (ref), u303 (copy), u304 (ref), u309 (ref), Fishing (copy), GameConsole (copy), u256 (copy)
    if u302 and not u302.done then
        u303[p360] = true;

        return;
    end;

    if not u304 then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - u309 < 0.25 then
        return;
    end;

    u309 = os_clock_ret;
    Fishing:FireServer("Hook");

    if typeof(p360) == "EnumItem" then
        GameConsole.Pop(u256, 0.9);
    end;
end;

local function release(p361) -- Line: 1777
    -- upvalues: u303 (copy)
    u303[p361] = nil;
end;

local function actionHandler(p362: string, p363: any, p364: userdata) -- Line: 1781
    -- upvalues: u304 (ref), u302 (ref), PlayerGui (copy), UserInputService (copy), press (copy), u303 (copy)
    if not (u304 or u302) then
        return Enum.ContextActionResult.Pass;
    end;

    if PlayerGui:GetAttribute("DialogOpen") == true or UserInputService:GetFocusedTextBox() then
        return Enum.ContextActionResult.Pass;
    end;

    if p363 == Enum.UserInputState.Begin then
        press(p364.KeyCode);
    elseif p363 == Enum.UserInputState.End or p363 == Enum.UserInputState.Cancel then
        u303[p364.KeyCode] = nil;
    end;

    return Enum.ContextActionResult.Sink;
end;

local u365 = false;

local function bindAction(p366: boolean) -- Line: 1795
    -- upvalues: u365 (ref), ContextActionService (copy), actionHandler (copy)
    if p366 == u365 then
        return;
    end;

    u365 = p366;

    if p366 then
        ContextActionService:BindActionAtPriority("FishingAction", actionHandler, false, Enum.ContextActionPriority.High.Value + 20, Enum.KeyCode.Space, Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonR2);

        return;
    end;

    ContextActionService:UnbindAction("FishingAction");
end;

local function pointer(p367: userdata) -- Line: 1807
    return p367.UserInputType == Enum.UserInputType.Touch and true or p367.UserInputType == Enum.UserInputType.MouseButton1;
end;

local function pointerKey(p368: userdata) -- Line: 1811
    return p368.UserInputType == Enum.UserInputType.MouseButton1 and "mouse" or p368;
end;

u256.InputBegan:Connect(function(p369) -- Line: 1814
    -- upvalues: press (copy)
    if p369.UserInputType == Enum.UserInputType.Touch and true or p369.UserInputType == Enum.UserInputType.MouseButton1 then
        press(p369.UserInputType == Enum.UserInputType.MouseButton1 and "mouse" or p369);
    end;
end);
TextButton.InputBegan:Connect(function(p370) -- Line: 1815
    -- upvalues: press (copy)
    if p370.UserInputType == Enum.UserInputType.Touch and true or p370.UserInputType == Enum.UserInputType.MouseButton1 then
        press(p370.UserInputType == Enum.UserInputType.MouseButton1 and "mouse" or p370);
    end;
end);
UserInputService.InputEnded:Connect(function(p371) -- Line: 1817
    -- upvalues: u303 (copy)
    if p371.UserInputType == Enum.UserInputType.Touch and true or p371.UserInputType == Enum.UserInputType.MouseButton1 then
        u303[p371.UserInputType == Enum.UserInputType.MouseButton1 and "mouse" or p371] = nil;
    end;
end);
v266.Activated:Connect(function() -- Line: 1820
    -- upvalues: u304 (ref), Fishing (copy)
    if u304 then
        Fishing:FireServer("Stop");
    end;
end);
local u372 = require(Shared.RodGauge).mount(LocalPlayer);

local function setLineOut(p373: boolean) -- Line: 1825
    -- upvalues: u304 (ref), u372 (copy), Frame9 (copy), showHook (copy), u306 (ref), bindAction (copy), u302 (ref)
    u304 = p373;
    u372.SetActive(p373);

    if not p373 then
        Frame9.Visible = false;
    end;

    showHook(p373);
    u306 = 0;
    bindAction(p373 or u302 ~= nil);
end;

local function chip(p374: userdata, p375: string, p376, p377: number) -- Line: 1841
    -- upvalues: Color3_fromRGB_ret11 (copy), FONT2 (copy), InventoryChrome (copy)
    local v378 = Color3_fromRGB_ret11;
    local Frame23 = Instance.new("Frame");
    Frame23.Name = "Chip";
    Frame23.BorderSizePixel = 0;

    if v378 then
        Frame23.BackgroundColor3 = v378;
    else
        Frame23.BackgroundTransparency = 1;
    end;

    Frame23.Parent = p374;
    Frame23.ZIndex = 7;
    local UDim_new_ret8 = UDim.new(0, 3);
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim_new_ret8;
    UICorner4.Parent = Frame23;
    Frame23.LayoutOrder = p377;
    Frame23.Size = UDim2.fromOffset(0, 22);
    Frame23.AutomaticSize = Enum.AutomaticSize.X;
    local UIPadding2 = Instance.new("UIPadding");
    local UDim_new_ret9 = UDim.new(0, 8);
    local UDim_new_ret10 = UDim.new(0, 9);
    UIPadding2.PaddingLeft = UDim_new_ret9;
    UIPadding2.PaddingRight = UDim_new_ret10;
    UIPadding2.Parent = Frame23;
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Text";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT2;
    TextLabel8.Text = p375;
    TextLabel8.TextSize = 12;
    TextLabel8.TextColor3 = p376;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel8.ZIndex = 8;
    TextLabel8.Parent = Frame23;
    InventoryChrome.Shadow(TextLabel8);
    TextLabel8.Size = UDim2.fromScale(0, 1);
    TextLabel8.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel8.TextTruncate = Enum.TextTruncate.None;

    return Frame23;
end;

local function xpWell(p379: userdata, p380: number, p381: table) -- Line: 1859
    -- upvalues: FisherLevels (copy), ItemAtlas (copy), Color3_fromRGB_ret10 (copy), GameConsole (copy), Color3_fromRGB_ret5 (copy), FONT2 (copy), InventoryChrome (copy), Color3_new_ret (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret12 (copy), FONT_BODY (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), GameAudio (copy)
    local v382 = tonumber(p381.gain) or 0;
    local u383 = tonumber(p381.level) or 1;
    local v384 = tonumber(p381.into) or 0;
    local v385 = tonumber(p381.need) or 0;
    local u386 = tonumber(p381.up) or 0;
    local FromXP = FisherLevels.FromXP;
    local v387 = FisherLevels.StartOf(u383) + v384 - v382;
    local v388, v389, v390 = FromXP((math.max(0, v387)));
    local v391 = {};

    if p381.daily == true then
        table.insert(v391, "x2 Daily Bite");
    end;

    if p381.capped == true then
        table.insert(v391, "halved today");
    end;

    if p381.species == true then
        table.insert(v391, "new species");
    end;

    local v392 = tonumber(p381.streak) or 0;

    if v392 >= 2 then
        local string_format = string.format;
        local v393 = (FisherLevels.StreakMultiplier(v392) - 1) * 100;
        local math_round_ret = math.round(v393);
        table.insert(v391, string_format("streak +%d%%", math_round_ret));
    end;

    if typeof(p381.double) == "number" then
        table.insert(v391, string.format("double catch +%d lb", p381.double));
    end;

    if typeof(p381.bottle) == "number" and ItemAtlas[p381.bottle] then
        table.insert(v391, "bottle: " .. ItemAtlas[p381.bottle].name);
    end;

    if p381.reviver == true then
        table.insert(v391, "bonus: Fish Reviver!");
    end;

    local rod = p381.rod;
    local v394;

    if typeof(rod) == "table" and (typeof(rod.id) == "number" and (typeof(rod.left) == "number" and typeof(rod.max) == "number")) then
        local v395 = ItemAtlas[rod.id];
        local v396 = not v395 and "rod" or v395.name;

        if rod.left <= 0 then
            v394 = string.format("Your %s is worn out! Repair it in /fishing.", v396);
        else
            v394 = string.format("%s: %d / %d durability", v396, rod.left, rod.max);
        end;
    else
        v394 = nil;
    end;

    local v397 = (#v391 > 0 and 20 or 0) + 50 + (v394 and 20 or 0) + 12;
    local u398 = GameConsole.Box("ImageLabel", p379, "XP", Color3_fromRGB_ret10, 0.1);
    u398.ZIndex = 4;
    local ChatFill5 = u398:FindFirstChild("ChatFill");

    if ChatFill5 then
        ChatFill5.ZIndex = 4;
    end;

    u398.Position = UDim2.fromOffset(8, p380);
    u398.Size = UDim2.new(1, -16, 0, v397);
    local string_format_ret = string.format("+%d Fishing XP", v382);
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Gain";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT2;
    TextLabel8.Text = string_format_ret;
    TextLabel8.TextSize = 16;
    TextLabel8.TextColor3 = Color3_fromRGB_ret5;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel8.ZIndex = 6;
    TextLabel8.Parent = u398;
    InventoryChrome.Shadow(TextLabel8);
    TextLabel8.Position = UDim2.fromOffset(18, 12);

    if p381.cupPoints then
        TextLabel8.Text = string.format("+%d Fishing XP   /   +%d Cup pts", v382, p381.cupPoints);
    end;

    TextLabel8.Size = UDim2.new(1, -120, 0, 20);
    local TextLabel9 = Instance.new("TextLabel");
    TextLabel9.Name = "Level";
    TextLabel9.BackgroundTransparency = 1;
    TextLabel9.FontFace = FONT2;
    TextLabel9.Text = "Lv " .. v388;
    TextLabel9.TextSize = 16;
    TextLabel9.TextColor3 = Color3_new_ret;
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel9.ZIndex = 6;
    TextLabel9.Parent = u398;
    InventoryChrome.Shadow(TextLabel9);
    TextLabel9.AnchorPoint = Vector2.new(1, 0);
    TextLabel9.Position = UDim2.new(1, -20, 0, 12);
    TextLabel9.Size = UDim2.fromOffset(90, 20);
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Right;
    local v399 = Color3_fromRGB_ret11;
    local Frame23 = Instance.new("Frame");
    Frame23.Name = "XPTrack";
    Frame23.BorderSizePixel = 0;

    if v399 then
        Frame23.BackgroundColor3 = v399;
    else
        Frame23.BackgroundTransparency = 1;
    end;

    Frame23.Parent = u398;
    Frame23.ZIndex = 5;
    local UDim_new_ret8 = UDim.new(0, 3);
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim_new_ret8;
    UICorner4.Parent = Frame23;
    Frame23.Position = UDim2.fromOffset(18, 36);
    Frame23.Size = UDim2.new(1, -38, 0, 10);
    Frame23.ClipsDescendants = true;
    local v400 = Color3_fromRGB_ret5;
    local Frame24 = Instance.new("Frame");
    Frame24.Name = "XPFill";
    Frame24.BorderSizePixel = 0;

    if v400 then
        Frame24.BackgroundColor3 = v400;
    else
        Frame24.BackgroundTransparency = 1;
    end;

    Frame24.Parent = Frame23;
    Frame24.Size = UDim2.fromScale(v390 <= 0 and 1 or v389 / v390, 1);
    Frame24.ZIndex = 6;
    local v401 = 52;

    if #v391 > 0 then
        local table_concat_ret = table.concat(v391, ", ");
        local TextLabel10 = Instance.new("TextLabel");
        TextLabel10.Name = "Tags";
        TextLabel10.BackgroundTransparency = 1;
        TextLabel10.FontFace = FONT_BODY;
        TextLabel10.Text = table_concat_ret;
        TextLabel10.TextSize = 14;
        TextLabel10.TextColor3 = Color3_fromRGB_ret12;
        TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel10.ZIndex = 6;
        TextLabel10.Parent = u398;
        TextLabel10.TextStrokeTransparency = 1;
        TextLabel10.Position = UDim2.fromOffset(18, v401);
        TextLabel10.Size = UDim2.new(1, -38, 0, 18);
        v401 = v401 + 20;
    end;

    if v394 then
        local TextLabel10 = Instance.new("TextLabel");
        TextLabel10.Name = "RodWear";
        TextLabel10.BackgroundTransparency = 1;
        TextLabel10.FontFace = FONT_BODY;
        TextLabel10.Text = v394;
        TextLabel10.TextSize = 14;
        TextLabel10.TextColor3 = Color3_fromRGB_ret2;
        TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel10.ZIndex = 6;
        TextLabel10.Parent = u398;
        TextLabel10.TextStrokeTransparency = 1;
        TextLabel10.Position = UDim2.fromOffset(18, v401);
        TextLabel10.Size = UDim2.new(1, -38, 0, 18);
    end;

    local u402 = v385 <= 0 and 1 or v384 / v385;
    task.delay(0.35, function() -- Line: 1926
        -- upvalues: u398 (copy), u386 (copy), Frame24 (copy), u402 (copy), TweenService (ref), TextLabel9 (copy), u383 (copy), Color3_fromRGB_ret2 (ref), TextLabel8 (copy), GameAudio (ref)
        if not u398.Parent then
            return;
        end;

        if u386 <= 0 then
            local v403 = {
                Size = UDim2.fromScale(u402, 1)
            };
            TweenService:Create(Frame24, TweenInfo.new(0.5, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v403):Play();

            return;
        end;

        local v404 = {
            Size = UDim2.fromScale(1, 1)
        };
        local v405 = TweenService:Create(Frame24, TweenInfo.new(0.35, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v404);
        v405:Play();
        v405.Completed:Wait();

        if not u398.Parent then
            return;
        end;

        TextLabel9.Text = "Lv " .. u383;
        TextLabel9.TextColor3 = Color3_fromRGB_ret2;
        TextLabel8.Text = string.format("Fishing Level %d!", u383);
        TextLabel8.TextColor3 = Color3_fromRGB_ret2;
        GameAudio.Play("Achievement");
        Frame24.Size = UDim2.fromScale(0, 1);
        local v406 = {
            Size = UDim2.fromScale(u402, 1)
        };
        TweenService:Create(Frame24, TweenInfo.new(0.45, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v406):Play();
    end);

    if u386 > 0 then
        return v397, 1.4;
    end;

    return v397, 0;
end;

local function flop(u407: userdata) -- Line: 1947
    -- upvalues: GuiService (copy), TweenService (copy)
    if GuiService.ReducedMotionEnabled then
        return;
    end;

    for _, v in ipairs({ { -7, 12, 0 }, { 0, -8, 0.09 }, { -3, 6, 0.18 }, { 0, 0, 0.26 } }) do
        task.delay(v[3], function() -- Line: 1951
            -- upvalues: u407 (copy), v (copy), TweenService (ref)
            if u407.Parent then
                local v408 = {
                    Position = UDim2.fromOffset(10, 10 + v[1]),
                    Rotation = v[2]
                };
                TweenService:Create(u407, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v408):Play();
            end;
        end);
    end;
end;

local function reveal(p409: number, u410: number, p411: boolean, p412: boolean, p413: string?, p414: table?) -- Line: 1957
    -- upvalues: ItemAtlas (copy), Frame3 (copy), Color3_fromRGB_ret9 (copy), GameConsole (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret2 (copy), ItemIcon (copy), Color3_fromRGB_ret10 (copy), Color3_new_ret (copy), FONT2 (copy), InventoryChrome (copy), Font_new_ret (copy), Shared (copy), Color3_fromRGB_ret12 (copy), FONT_BODY (copy), chip (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret14 (copy), xpWell (copy), placeStack (copy), fade (copy), flop (copy), GuiService (copy), TweenService (copy), GameAudio (copy)
    local v415 = ItemAtlas[p409];

    if not v415 then
        return;
    end;

    local Frame23 = Instance.new("Frame");
    Frame23.Name = "Catch";
    Frame23.BorderSizePixel = 0;
    Frame23.BackgroundTransparency = 1;
    Frame23.Parent = Frame3;
    Frame23.LayoutOrder = 1;
    Frame23.ZIndex = 3;
    local Frame24 = Instance.new("Frame");
    Frame24.Name = "Body";
    Frame24.BorderSizePixel = 0;
    Frame24.BackgroundTransparency = 1;
    Frame24.Parent = Frame23;
    Frame24.Size = UDim2.fromScale(1, 1);
    Frame24.ZIndex = 3;
    local v416 = GameConsole.Box("ImageLabel", Frame24, "Shell", Color3_fromRGB_ret9, 0.3);
    v416.ZIndex = 3;
    local ChatFill5 = v416:FindFirstChild("ChatFill");

    if ChatFill5 then
        ChatFill5.ZIndex = 3;
    end;

    v416.Size = UDim2.fromScale(1, 1);
    local v417 = p414 and (tonumber(p414.streak) or 0) or 0;
    local v418;

    if p414 == nil then
        v418 = false;
    else
        v418 = p414.trophy == true;
    end;

    local v419 = Color3_fromRGB_ret11;
    local Frame25 = Instance.new("Frame");
    Frame25.Name = "Slot";
    Frame25.BorderSizePixel = 0;

    if v419 then
        Frame25.BackgroundColor3 = v419;
    else
        Frame25.BackgroundTransparency = 1;
    end;

    Frame25.Parent = Frame24;
    Frame25.ZIndex = 4;
    local UDim_new_ret8 = UDim.new(0, 3);
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim_new_ret8;
    UICorner4.Parent = Frame25;
    Frame25.Position = UDim2.fromOffset(14, 12);
    Frame25.Size = UDim2.fromOffset(92, 92);

    if p412 or v418 then
        local UIStroke4 = Instance.new("UIStroke");
        UIStroke4.Color = Color3_fromRGB_ret2;
        UIStroke4.Thickness = 2;
        UIStroke4.Transparency = 0;
        UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke4.Parent = Frame25;
    end;

    local Frame26 = Instance.new("Frame");
    Frame26.Name = "Icon";
    Frame26.BorderSizePixel = 0;
    Frame26.BackgroundTransparency = 1;
    Frame26.Parent = Frame25;
    Frame26.Position = UDim2.fromOffset(10, 10);
    Frame26.Size = UDim2.fromOffset(72, 72);
    Frame26.ZIndex = 5;
    ItemIcon.Draw(Frame26, v415, UDim2.fromScale(1, 1));

    for _, descendant in ipairs(Frame26:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = 5;
        end;
    end;

    local v420 = GameConsole.Box("ImageLabel", Frame24, "Info", Color3_fromRGB_ret10, 0.1);
    v420.ZIndex = 4;
    local ChatFill6 = v420:FindFirstChild("ChatFill");

    if ChatFill6 then
        ChatFill6.ZIndex = 4;
    end;

    v420.Position = UDim2.fromOffset(110, 8);
    v420.Size = UDim2.new(1, -118, 0, 100);
    local name = v415.name;
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Name";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT2;
    TextLabel8.Text = name;
    TextLabel8.TextSize = 21;
    TextLabel8.TextColor3 = Color3_new_ret;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel8.ZIndex = 6;
    TextLabel8.Parent = v420;
    InventoryChrome.Shadow(TextLabel8);
    TextLabel8.Position = UDim2.fromOffset(16, 12);
    TextLabel8.Size = UDim2.new(1, -34, 0, 24);
    local u421 = nil;

    if p411 then
        local string_format_ret = string.format("%d lb", u410);
        u421 = Instance.new("TextLabel");
        u421.Name = "Weight";
        u421.BackgroundTransparency = 1;
        u421.FontFace = FONT2;
        u421.Text = string_format_ret;
        u421.TextSize = 26;
        u421.TextColor3 = Color3_new_ret;
        u421.TextXAlignment = Enum.TextXAlignment.Left;
        u421.TextTruncate = Enum.TextTruncate.AtEnd;
        u421.ZIndex = 6;
        u421.Parent = v420;
        InventoryChrome.Shadow(u421);
        u421.FontFace = Font_new_ret;
        u421.Position = UDim2.fromOffset(16, 38);
        u421.Size = UDim2.fromOffset(130, 30);
        local v422 = require(Shared.FishPrices).Value(p409, u410);

        if v422 > 0 then
            local string_format_ret2 = string.format("%d gems or %d tokens", v422, v422);
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "Worth";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_BODY;
            TextLabel9.Text = string_format_ret2;
            TextLabel9.TextSize = 14;
            TextLabel9.TextColor3 = Color3_fromRGB_ret12;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel9.ZIndex = 6;
            TextLabel9.Parent = v420;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.AnchorPoint = Vector2.new(1, 0);
            TextLabel9.Position = UDim2.new(1, -20, 0, 46);
            TextLabel9.Size = UDim2.new(1, -128, 0, 18);
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Right;
        end;
    else
        local TextLabel9 = Instance.new("TextLabel");
        TextLabel9.Name = "Note";
        TextLabel9.BackgroundTransparency = 1;
        TextLabel9.FontFace = FONT_BODY;
        TextLabel9.Text = "Not a fish this time";
        TextLabel9.TextSize = 14;
        TextLabel9.TextColor3 = Color3_fromRGB_ret12;
        TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel9.ZIndex = 6;
        TextLabel9.Parent = v420;
        TextLabel9.TextStrokeTransparency = 1;
        TextLabel9.Position = UDim2.fromOffset(16, 44);
        TextLabel9.Size = UDim2.new(1, -34, 0, 18);
    end;

    local v423 = {};
    local Frame27 = Instance.new("Frame");
    Frame27.Name = "Chips";
    Frame27.BorderSizePixel = 0;
    Frame27.BackgroundTransparency = 1;
    Frame27.Parent = v420;
    Frame27.Position = UDim2.fromOffset(16, 70);
    Frame27.Size = UDim2.new(1, -34, 0, 22);
    Frame27.ZIndex = 6;
    local UIListLayout4 = Instance.new("UIListLayout");
    UIListLayout4.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout4.Padding = UDim.new(0, 6);
    UIListLayout4.Parent = Frame27;

    if p412 then
        local v424 = chip(Frame27, v417 < 2 and "PERFECT" or string.format("PERFECT x%d", v417), Color3_fromRGB_ret2, 1);
        table.insert(v423, v424);
    end;

    if p413 == "best" then
        local v425 = chip(Frame27, "NEW RECORD", Color3_fromRGB_ret5, 2);
        table.insert(v423, v425);
    end;

    if p413 == "first" then
        local v426 = chip(Frame27, "FIRST CATCH", Color3_fromRGB_ret13, 3);
        table.insert(v423, v426);
    end;

    if v418 and #v423 < 3 then
        local v427 = chip(Frame27, "TROPHY SIZE", Color3_fromRGB_ret14, 4);
        table.insert(v423, v427);
    end;

    local v428, v429;

    if p414 then
        local v430;
        v430, v428 = xpWell(Frame24, 112, p414);
        v429 = 112 + v430 + 8;
    else
        v429 = 112;
        v428 = 0;
    end;

    Frame23.Size = UDim2.fromOffset(440, v429);
    placeStack();
    fade(Frame23, Frame24, true, 0.22, -10);
    flop(Frame26);

    if u421 and (not GuiService.ReducedMotionEnabled and u410 > 1) then
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 0;
        NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 2049
            -- upvalues: u421 (copy), NumberValue (copy)
            u421.Text = string.format("%d lb", (math.floor(NumberValue.Value + 0.5)));
        end);
        u421.Text = "0 lb";
        task.delay(0.12, function() -- Line: 2053
            -- upvalues: NumberValue (copy), u410 (copy), TweenService (ref)
            local v431 = {
                Value = u410
            };
            local v432 = TweenService:Create(NumberValue, TweenInfo.new(0.45, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v431);
            v432:Play();
            v432.Completed:Once(function() -- Line: 2055
                -- upvalues: NumberValue (ref)
                NumberValue:Destroy();
            end);
        end);
    end;

    for i, v in ipairs(v423) do
        if not GuiService.ReducedMotionEnabled then
            v.Visible = false;
            task.delay((i - 1) * 0.07 + 0.22, function() -- Line: 2061
                -- upvalues: v (copy), GameConsole (ref)
                if not v.Parent then
                    return;
                end;

                v.Visible = true;
                GameConsole.Pop(v, 1.35);
            end);
        end;
    end;

    if p412 or (p413 == "best" or v418) then
        GameAudio.Play("SpliceSuccess");
    end;

    task.delay(v428 + 3, function() -- Line: 2069
        -- upvalues: Frame23 (copy), fade (ref), Frame24 (copy)
        if not Frame23.Parent then
            return;
        end;

        fade(Frame23, Frame24, false, 0.2, -8, function() -- Line: 2071
            -- upvalues: Frame23 (ref)
            Frame23:Destroy();
        end);
    end);
end;

Fishing.OnClientEvent:Connect(function(p433, u434, u435, p436, p437, p438, p439, p440, p441) -- Line: 2079
    -- upvalues: addBobber (copy), endBobber (copy), u96 (copy), ripple (copy), LocalPlayer (copy), u308 (ref), GameAudio (copy), u305 (ref), u304 (ref), u251 (ref), TextLabel3 (ref), GuiService (copy), UIScale2 (copy), TweenService (copy), Frame4 (copy), placeStack (copy), Players (copy), showAlert (copy), u306 (ref), u307 (ref), u95 (copy), burst (copy), splashOn (copy), waterline (copy), newSurface (copy), u269 (copy), u372 (copy), UserInputService (copy), u265 (ref), u264 (ref), setHookMode (copy), Frame8 (copy), Frame6 (copy), fade (copy), Frame7 (copy), u365 (ref), ContextActionService (copy), actionHandler (copy), showToast (copy), Color3_fromRGB_ret2 (copy), startFight (copy), jolt (copy), Color3_fromRGB_ret4 (copy), reveal (copy), showCoach (copy), Frame9 (copy), bindAction (copy), u302 (ref), PlayerGui (copy), TextButton (copy), u303 (copy), Frame21 (copy), Frame22 (copy), u310 (ref)
    if p433 ~= "Line" then
        if p433 == "Nibble" then
            local v442;

            if typeof(u434) == "number" then
                v442 = u96[u434];
            else
                v442 = false;
            end;

            if v442 and v442.state == "wait" then
                v442.nibbleAt = os.clock();
                ripple(v442.surface, 0, 0.3, 0.8, 0.5);

                if u434 == LocalPlayer.UserId then
                    u308 = os.clock();
                    GameAudio.Play("InventorySelect");

                    if u305 and u304 then
                        local v443 = "See that little twitch? That\'s just a <font color=\"#ffca08\">nibble</font>. Don\'t hook yet - wait for the big splash!";
                        u251 = u251 + 1;

                        if TextLabel3.Text ~= v443 then
                            TextLabel3.Text = v443;

                            if not GuiService.ReducedMotionEnabled then
                                UIScale2.Scale = 0.96;
                                TweenService:Create(UIScale2, TweenInfo.new(0.18, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Scale = 1
                                }):Play();
                            end;
                        end;

                        Frame4.Visible = true;
                        placeStack();

                        return;
                    end;
                end;
            end;
        elseif p433 == "Bite" then
            local v444;

            if typeof(u434) == "number" then
                v444 = u96[u434];
            else
                v444 = false;
            end;

            local v445 = typeof(u435) ~= "number" and 1 or u435;
            local v446 = u434 == LocalPlayer.UserId;

            if v444 and v444.state ~= "end" then
                local os_clock_ret = os.clock();
                local v447 = os.clock() + v445;
                v444.state = "bite";
                v444.since = os_clock_ret;
                v444.biteUntil = v447;

                if v444.landedAt == (1 / 0) then
                    v444.landedAt = os.clock();
                end;

                local PlayerByUserId = Players:GetPlayerByUserId(u434);
                local v448 = PlayerByUserId and PlayerByUserId.Character and PlayerByUserId.Character.PrimaryPart;

                if v448 and (not v446 or u304) then
                    showAlert(v444, v448, v445, v446);
                end;
            end;

            if v446 and u304 then
                u306 = os.clock() + v445;
                u307 = v445;

                if u305 then
                    local v449 = "<font color=\"#ffca08\">NOW!</font> A fish is biting - press <font color=\"#ffca08\">HOOK</font>!";
                    u251 = u251 + 1;

                    if TextLabel3.Text ~= v449 then
                        TextLabel3.Text = v449;

                        if not GuiService.ReducedMotionEnabled then
                            UIScale2.Scale = 0.96;
                            TweenService:Create(UIScale2, TweenInfo.new(0.18, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Scale = 1
                            }):Play();
                        end;
                    end;

                    Frame4.Visible = true;
                    placeStack();

                    return;
                end;
            end;
        elseif p433 == "Hooked" then
            local v450;

            if typeof(u434) == "number" then
                v450 = u96[u434];
            else
                v450 = false;
            end;

            if v450 and v450.state ~= "end" then
                if v450.alert then
                    v450.alert:Destroy();
                    v450.alert = nil;
                end;

                local os_clock_ret = os.clock();
                local os_clock_ret2 = os.clock();
                v450.state = "fight";
                v450.since = os_clock_ret;
                v450.hookedAt = os_clock_ret2;
                v450.biteUntil = 0;

                if v450.landedAt == (1 / 0) then
                    v450.landedAt = os.clock();
                end;

                local v451 = (typeof(u435) ~= "string" or u435 ~= "junk" and not u95[u435]) and "darter" or u435;
                v450.fishShape = v451;
                local v452 = u95[v451];
                v450.fishSize = not v452 and 0 or v452[3];
                v450.fishFlip = 0;
                v450.reel = 0;
                v450.reelTarget = 0;
                v450.strain = 0.5;
                v450.zone = 0.5;
                v450.progress = 0.3;
                v450.tugAt = os.clock();
                ripple(v450.surface, v450.drag, 0.25, 1.3, 0.6);
                burst(v450.surface, v450.drag, 9, 3.8, 1.5);

                return;
            end;
        elseif p433 == "Splash" then
            if typeof(u434) == "number" and typeof(u435) == "number" then
                for _, v in pairs(u96) do
                    if v.x == u434 and v.y == u435 then
                        splashOn(v.surface, v.drag, p436 == true);

                        return;
                    end;
                end;

                local v453 = waterline(u434, u435);

                if v453 then
                    local v454 = newSurface(v453);
                    v454.dieAt = os.clock() + 1.4;
                    splashOn(v454, 0, p436 == true);

                    return;
                end;
            end;
        elseif p433 == "Cast" then
            u305 = p436 == true;
            u269.dredge = typeof(p437) == "number";
            u269.cupEnd = typeof(p438) ~= "number" and 0 or os.clock() + p438;
            u269.score = p439;
            u269.second = -1;
            u304 = true;
            u372.SetActive(true);
            local v455 = UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled and "A" or (UserInputService.KeyboardEnabled and "SPACE" or nil);
            u265.Text = v455 or "";
            u264.Visible = v455 ~= nil;
            setHookMode("calm");
            Frame8.Position = UDim2.new();

            if not Frame6.Visible then
                Frame6.Visible = true;
                fade(Frame6, Frame7, true, 0.2, 14);
            end;

            u306 = 0;

            if u365 ~= true then
                u365 = true;
                ContextActionService:BindActionAtPriority("FishingAction", actionHandler, false, Enum.ContextActionPriority.High.Value + 20, Enum.KeyCode.Space, Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonR2);
            end;

            if typeof(p437) == "number" then
                showToast(p437 <= 0 and "Last Dredge Bait. Next cast uses regular bait." or string.format("Dredge Bait  /  %d left", p437), Color3_fromRGB_ret2);
            end;

            if u305 then
                local v456 = UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled and "A" or (UserInputService.KeyboardEnabled and "SPACE" or nil);
                local v457 = "Your line is in the water! Watch the " .. "<font color=\"#ffca08\">bobber</font>" .. ". When it dives with a splash and a " .. "<font color=\"#ffca08\">!</font>" .. " pops over your head, press " .. "<font color=\"#ffca08\">HOOK</font>" .. " fast." .. (not v456 and "" or " (or " .. (v456 == "A" and "(A)" or "[Space]") .. ")");
                u251 = u251 + 1;

                if TextLabel3.Text ~= v457 then
                    TextLabel3.Text = v457;

                    if not GuiService.ReducedMotionEnabled then
                        UIScale2.Scale = 0.96;
                        TweenService:Create(UIScale2, TweenInfo.new(0.18, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Scale = 1
                        }):Play();
                    end;
                end;

                Frame4.Visible = true;
                placeStack();

                return;
            end;
        elseif p433 == "Fight" then
            if typeof(u434) == "number" and typeof(u435) == "table" then
                startFight(u434, u435);

                if u365 == true then
                    return;
                end;

                u365 = true;
                ContextActionService:BindActionAtPriority("FishingAction", actionHandler, false, Enum.ContextActionPriority.High.Value + 20, Enum.KeyCode.Space, Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonR2);

                return;
            end;
        elseif p433 == "Spooked" then
            jolt(Frame8, { -8, 7, -5, 3, 0 }, 0.045);
            showToast("Too early! It swam off...", Color3_fromRGB_ret4);

            if u305 then
                local v458 = "Too early - that was only a nibble. Wait for the <font color=\"#ffca08\">big splash</font> and the <font color=\"#ffca08\">!</font>.";
                u251 = u251 + 1;

                if TextLabel3.Text ~= v458 then
                    TextLabel3.Text = v458;

                    if not GuiService.ReducedMotionEnabled then
                        UIScale2.Scale = 0.96;
                        TweenService:Create(UIScale2, TweenInfo.new(0.18, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Scale = 1
                        }):Play();
                    end;
                end;

                Frame4.Visible = true;
                placeStack();

                return;
            end;
        elseif p433 == "Missed" then
            u306 = 0;
            jolt(Frame8, { -8, 7, -5, 3, 0 }, 0.045);
            showToast("Too slow! It got away...", Color3_fromRGB_ret4);

            if u305 then
                local v459 = "A bit slow! Keep your finger ready - another fish will bite soon. Press <font color=\"#ffca08\">HOOK</font> the moment it splashes.";
                u251 = u251 + 1;

                if TextLabel3.Text ~= v459 then
                    TextLabel3.Text = v459;

                    if not GuiService.ReducedMotionEnabled then
                        UIScale2.Scale = 0.96;
                        TweenService:Create(UIScale2, TweenInfo.new(0.18, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Scale = 1
                        }):Play();
                    end;
                end;

                Frame4.Visible = true;
                placeStack();

                return;
            end;
        else
            if p433 == "Parts" then
                task.delay(0.8, function() -- Line: 2177
                    -- upvalues: showToast (ref), u434 (copy), u435 (copy), Color3_fromRGB_ret2 (ref), GameAudio (ref)
                    showToast(string.format("+%d Reel Part%s  /  %d total", u434, u434 == 1 and "" or "s", u435), Color3_fromRGB_ret2);
                    GameAudio.Play("SpliceSuccess");
                end);

                return;
            end;

            if p433 == "Caught" then
                if typeof(u434) == "number" and typeof(u435) == "number" then
                    local task_delay = task.delay;

                    if typeof(p438) ~= "string" then
                        p438 = nil;
                    end;

                    if typeof(p440) ~= "table" then
                        p440 = nil;
                    end;

                    task_delay(0.8, reveal, u434, u435, p436 == true, p437 == true, p438, p440);
                end;

                if p439 == true then
                    u305 = false;
                    task.delay(1.6, function() -- Line: 2189
                        -- upvalues: showCoach (ref)
                        showCoach(
                            "You caught your first fish! Fish are weighed in <font color=\"#ffca08\">lb</font> - the number in your backpack is its weight. Better bait and rods bring bigger fish, and a <font color=\"#ffca08\">PERFECT</font> fight adds 15% lb. Use <font color=\"#ffca08\">/fishstore</font> for Fish Tokens or <font color=\"#ffca08\">SELL</font> in your backpack for gems.",
                            12
                        );
                    end);

                    return;
                end;
            elseif p433 == "End" then
                u304 = false;
                u372.SetActive(false);
                Frame9.Visible = false;

                if Frame6.Visible then
                    fade(Frame6, Frame7, false, 0.14, 10, function() -- Line: 1327
                        -- upvalues: Frame6 (ref)
                        Frame6.Visible = false;
                    end);
                end;

                u306 = 0;
                bindAction(u302 ~= nil);

                if u305 and (typeof(u434) == "string" and (u434 ~= "snap" and u434 ~= "escape")) then
                    u251 = u251 + 1;
                    Frame4.Visible = false;
                end;

                if u302 and not u302.done then
                    u302.done = true;
                    u302 = nil;
                    PlayerGui:SetAttribute("FishingReel", nil);
                    TextButton.Visible = false;
                    table.clear(u303);

                    if Frame21.Visible then
                        fade(Frame21, Frame22, false, 0.18, 20, function() -- Line: 1542
                            -- upvalues: Frame21 (ref), u310 (ref), PlayerGui (ref)
                            Frame21.Visible = false;

                            if u310 == false then
                                return;
                            end;

                            local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

                            if FireflyTopia_HUD then
                                FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
                            end;

                            if FireflyTopia_HUD then
                                if not FireflyTopia_HUD:IsA("GuiObject") then
                                    return;
                                end;

                                u310 = false;
                                FireflyTopia_HUD.Visible = PlayerGui:GetAttribute("StoreOpen") ~= true;
                            end;
                        end);
                    elseif u310 ~= false then
                        local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

                        if FireflyTopia_HUD then
                            FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
                        end;

                        if FireflyTopia_HUD and FireflyTopia_HUD:IsA("GuiObject") then
                            u310 = false;
                            FireflyTopia_HUD.Visible = PlayerGui:GetAttribute("StoreOpen") ~= true;
                        end;
                    end;
                end;

                if not u302 and u365 ~= false then
                    u365 = false;
                    ContextActionService:UnbindAction("FishingAction");
                end;

                if typeof(u434) == "string" and (u434 ~= "snap" and u434 ~= "escape") then
                    showToast(u434);
                end;
            end;
        end;

        return;
    end;

    if typeof(u434) ~= "number" then
        return;
    end;

    if typeof(u435) ~= "number" or typeof(p436) ~= "number" then
        endBobber(u434, typeof(p437) ~= "string" and "reel" or p437);

        return;
    end;

    if typeof(p441) ~= "string" then
        p441 = nil;
    end;

    addBobber(u434, u435, p436, p437 == true, p438 == true, p439, p440 == true, p441);
end);
local u460 = nil;
local os_clock_ret = os.clock();
RunService.RenderStepped:Connect(function() -- Line: 2215
    -- upvalues: Frame4 (copy), Frame6 (copy), Frame21 (copy), Frame3 (copy), TutorialFocus (copy), u305 (ref), u302 (ref), os_clock_ret (ref), WorldNames (copy), LocalPlayer (copy), u460 (ref), clearBobbers (copy), PlayerGui (copy), TextButton (copy), u303 (copy), fade (copy), Frame22 (copy), u310 (ref), u304 (ref), u372 (copy), Frame9 (copy), Frame7 (copy), u306 (ref), bindAction (copy), u365 (ref), ContextActionService (copy), Fishing (copy), stepFight (copy), updateBobbers (copy), updateSurfaces (copy), placeStack (copy), setHookMode (copy), u307 (ref), Frame18 (copy), Frame8 (copy), GuiService (copy), TextLabel4 (copy), u308 (ref), u269 (copy), UIStroke (copy)
    if Frame4.Visible then
        local v461 = {};

        for _, v in ipairs({ Frame6, Frame21, Frame3 }) do
            local v462 = TutorialFocus.RectOf(v, 10);

            if v462 then
                table.insert(v461, v462);
            end;
        end;

        TutorialFocus.Place(Frame4, v461);
    end;

    if Frame4.Visible and (u305 or u302 ~= nil and u302.tutorial) then
        if not TutorialFocus.Holding("fishing") then
            TutorialFocus.Hold("fishing");
        end;
    else
        TutorialFocus.Release("fishing");
    end;

    local os_clock_ret2 = os.clock();
    local math_min_ret2 = math.min(os_clock_ret2 - os_clock_ret, 0.05);
    os_clock_ret = os_clock_ret2;
    local u463 = WorldNames.Folder(LocalPlayer);

    if u463 ~= u460 then
        u460 = u463;
        clearBobbers();

        if u302 then
            u302 = nil;
            PlayerGui:SetAttribute("FishingReel", nil);
            TextButton.Visible = false;
            table.clear(u303);

            if Frame21.Visible then
                fade(Frame21, Frame22, false, 0.18, 20, function() -- Line: 1542
                    -- upvalues: Frame21 (ref), u310 (ref), PlayerGui (ref)
                    Frame21.Visible = false;

                    if u310 == false then
                        return;
                    end;

                    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

                    if FireflyTopia_HUD then
                        FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
                    end;

                    if FireflyTopia_HUD then
                        if not FireflyTopia_HUD:IsA("GuiObject") then
                            return;
                        end;

                        u310 = false;
                        FireflyTopia_HUD.Visible = PlayerGui:GetAttribute("StoreOpen") ~= true;
                    end;
                end);
            elseif u310 ~= false then
                local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

                if FireflyTopia_HUD then
                    FireflyTopia_HUD = FireflyTopia_HUD:FindFirstChild("InventoryDock");
                end;

                if FireflyTopia_HUD and FireflyTopia_HUD:IsA("GuiObject") then
                    u310 = false;
                    FireflyTopia_HUD.Visible = PlayerGui:GetAttribute("StoreOpen") ~= true;
                end;
            end;
        end;

        u304 = false;
        u372.SetActive(false);
        Frame9.Visible = false;

        if Frame6.Visible then
            fade(Frame6, Frame7, false, 0.14, 10, function() -- Line: 1327
                -- upvalues: Frame6 (ref)
                Frame6.Visible = false;
            end);
        end;

        u306 = 0;
        bindAction(u302 ~= nil);

        if u365 ~= false then
            u365 = false;
            ContextActionService:UnbindAction("FishingAction");
        end;

        if u463 then
            task.delay(0.5, function() -- Line: 2244
                -- upvalues: u460 (ref), u463 (copy), Fishing (ref)
                if u460 == u463 then
                    Fishing:FireServer("Sync");
                end;
            end);
        end;
    end;

    if u302 then
        stepFight(math_min_ret2, os_clock_ret2);
    end;

    updateBobbers(os_clock_ret2, math_min_ret2);
    updateSurfaces(os_clock_ret2, math_min_ret2);

    if #Frame3:GetChildren() > 1 and (Frame4.Visible or Frame3:FindFirstChild("Catch")) then
        placeStack();
    end;

    if not (u302 or (u304 or u365 == false)) then
        u365 = false;
        ContextActionService:UnbindAction("FishingAction");
    end;

    if u304 then
        local v464 = os_clock_ret2 < u306;
        setHookMode(v464 and "bite" or "calm");

        if v464 then
            local math_clamp_ret = math.clamp((u306 - os_clock_ret2) / u307, 0, 1);
            Frame18.Size = UDim2.fromScale(math_clamp_ret, 1);
            local v465;

            if GuiService.ReducedMotionEnabled then
                v465 = UDim2.new();
            else
                local UDim2_fromOffset = UDim2.fromOffset;
                local v466 = math.sin(os_clock_ret2 * 40) * 2;
                v465 = UDim2_fromOffset(math.round(v466), 0);
            end;

            Frame8.Position = v465;
            TextLabel4.Text = "now!";
        else
            local v467 = os_clock_ret2 - u308;

            if v467 < 0.8 then
                TextLabel4.Text = "just a nibble";

                if v467 < 0.25 and not GuiService.ReducedMotionEnabled then
                    local UDim2_fromOffset = UDim2.fromOffset;
                    local v468 = math.sin(v467 / 0.25 * 3.141592653589793) * 3;
                    Frame8.Position = UDim2_fromOffset(0, (math.round(v468)));
                elseif v467 < 0.3 then
                    Frame8.Position = UDim2.new();
                end;
            else
                local math_ceil_ret = math.ceil(u269.cupEnd - os_clock_ret2);
                local math_max_ret = math.max(0, math_ceil_ret);

                if u269.second ~= math_max_ret then
                    u269.second = math_max_ret;
                    u269.text = u269.dredge and "Reel Parts only" or (math_max_ret == 0 and "waiting for a bite" or (not u269.score and "Join via /fishcup" or string.format("Cup %d  /  %02d:%02d", u269.score, math_max_ret // 60, math_max_ret % 60)));
                end;

                TextLabel4.Text = u269.text;
            end;
        end;

        Frame9.Visible = u305 and not v464;

        if Frame9.Visible then
            UIStroke.Transparency = math.floor(os_clock_ret2 * 2.5) % 2 == 0 and 0 or 0.6;
        end;
    end;
end);
GuiService.MenuOpened:Connect(function() -- Line: 2292
    -- upvalues: u303 (copy)
    table.clear(u303);
end);