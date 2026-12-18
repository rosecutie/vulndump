-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
game:GetService("Players");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local Workspace = game:GetService("Workspace");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent:WaitForChild("AssetImages"));
local GraphicsSettings = require(script_Parent:WaitForChild("GraphicsSettings"));
local u1 = {
    ATTRIBUTE = "DungeonTitle"
};
local u2 = AssetImages.Get("dungeon_rank_badges.png");
local u3 = AssetImages.Get("supporter_titles.png");
local Vector2_new_ret = Vector2.new(84, 0);
local Vector2_new_ret2 = Vector2.new(12, 12);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_new_ret = Color3.new(1, 1, 1);

local function makeFont(p4: string, p5: any) -- Line: 36
    -- upvalues: Font_new_ret (copy)
    local success, result = pcall(Font.fromName, p4, p5);

    return success and result and result or Font_new_ret;
end;

local u6 = {};
local v7 = {
    tier = 1,
    key = "ember",
    title = "Ember Delver",
    nameSize = 18,
    crestSide = 22,
    badgeIndex = 1,
    inkThickness = 2.2,
    haloThickness = 3.8,
    haloAlpha = 0.42,
    glintEvery = 3.2,
    glintTime = 0.55,
    flowTime = 2.6,
    flowLen = 78,
    waveAmp = 0.9,
    tiltDeg = 1.2,
    flareEvery = 0
};
local success, result = pcall(Font.fromName, "Sarpanch", Enum.FontWeight.Heavy);
local v8;

if success then
    v8 = result or Font_new_ret;
else
    v8 = Font_new_ret;
end;

v7.font = v8;
v7.inkColor = Color3.fromRGB(36, 8, 4);
v7.haloColor = Color3.fromRGB(255, 134, 42);
v7.tops = {
    Color3.fromRGB(255, 248, 206),
    Color3.fromRGB(255, 214, 112),
    Color3.fromRGB(255, 236, 168),
    Color3.fromRGB(255, 194, 82)
};
v7.feet = {
    Color3.fromRGB(232, 74, 24),
    Color3.fromRGB(255, 128, 38),
    Color3.fromRGB(204, 52, 18),
    Color3.fromRGB(246, 102, 28)
};
v7.washColor = Color3.fromRGB(255, 110, 32);
v7.sparkColors = { Color3.fromRGB(255, 224, 118), Color3.fromRGB(255, 118, 38) };
v7.cometColors = {};
u6[1] = v7;
local v9 = {
    tier = 2,
    key = "starfire",
    title = "Starfire Vanguard",
    nameSize = 18,
    crestSide = 22,
    badgeIndex = 4,
    inkThickness = 2.2,
    haloThickness = 4,
    haloAlpha = 0.38,
    glintEvery = 2.8,
    glintTime = 0.52,
    flowTime = 2.4,
    flowLen = 74,
    waveAmp = 1.35,
    tiltDeg = 1.7,
    flareEvery = 0
};
local success2, result2 = pcall(Font.fromName, "Merriweather", Enum.FontWeight.Heavy);
local v10;

if success2 then
    v10 = result2 or Font_new_ret;
else
    v10 = Font_new_ret;
end;

v9.font = v10;
v9.inkColor = Color3.fromRGB(18, 8, 42);
v9.haloColor = Color3.fromRGB(162, 116, 255);
v9.tops = {
    Color3.fromRGB(248, 240, 255),
    Color3.fromRGB(204, 238, 255),
    Color3.fromRGB(234, 210, 255),
    Color3.fromRGB(186, 246, 255)
};
v9.feet = {
    Color3.fromRGB(132, 82, 245),
    Color3.fromRGB(84, 182, 255),
    Color3.fromRGB(168, 98, 255),
    Color3.fromRGB(108, 132, 255)
};
v9.washColor = Color3.fromRGB(142, 92, 255);
v9.sparkColors = { Color3.fromRGB(228, 194, 255), Color3.fromRGB(128, 236, 255) };
v9.cometColors = {
    { Color3.fromRGB(246, 240, 255), Color3.fromRGB(154, 232, 255), Color3.fromRGB(146, 94, 255) }
};
u6[2] = v9;
u6[3] = {
    tier = 3,
    key = "eclipse",
    title = "Eclipse Champion",
    nameSize = 20,
    crestSide = 24,
    badgeIndex = 5,
    inkThickness = 2.4,
    haloThickness = 4.4,
    haloAlpha = 0.32,
    glintEvery = 2.5,
    glintTime = 0.5,
    flowTime = 2.1,
    flowLen = 68,
    waveAmp = 1.9,
    tiltDeg = 2.4,
    flareEvery = 4.8,
    font = Font_new_ret,
    inkColor = Color3.fromRGB(22, 5, 34),
    haloColor = Color3.fromRGB(255, 206, 78),
    tops = {
        Color3.fromRGB(255, 252, 224),
        Color3.fromRGB(255, 224, 102),
        Color3.fromRGB(248, 214, 255),
        Color3.fromRGB(255, 238, 148)
    },
    feet = {
        Color3.fromRGB(255, 166, 46),
        Color3.fromRGB(196, 86, 255),
        Color3.fromRGB(255, 198, 68),
        Color3.fromRGB(148, 56, 236)
    },
    washColor = Color3.fromRGB(255, 184, 56),
    sparkColors = { Color3.fromRGB(255, 228, 108), Color3.fromRGB(214, 126, 255) },
    cometColors = {
        { Color3.fromRGB(255, 252, 224), Color3.fromRGB(255, 214, 78), Color3.fromRGB(255, 134, 42) },
        { Color3.fromRGB(250, 234, 255), Color3.fromRGB(214, 122, 255), Color3.fromRGB(122, 44, 214) }
    }
};
u6[4] = {
    tier = 4,
    key = "sovereign",
    title = "Eclipse Sovereign",
    nameSize = 21,
    crestSide = 26,
    badgeIndex = 5,
    inkThickness = 2.6,
    haloThickness = 4.4,
    haloAlpha = 0.4,
    glintEvery = 6,
    glintTime = 0.5,
    flowTime = 2,
    flowLen = 66,
    waveAmp = 2,
    tiltDeg = 2.4,
    flareEvery = 6,
    font = Font_new_ret,
    inkColor = Color3.fromRGB(14, 4, 20),
    haloColor = Color3.fromRGB(255, 150, 70),
    tops = {
        Color3.fromRGB(255, 246, 200),
        Color3.fromRGB(255, 222, 96),
        Color3.fromRGB(255, 238, 150),
        Color3.fromRGB(255, 206, 72)
    },
    feet = {
        Color3.fromRGB(222, 34, 66),
        Color3.fromRGB(250, 92, 48),
        Color3.fromRGB(186, 22, 70),
        Color3.fromRGB(238, 60, 84)
    },
    washColor = Color3.fromRGB(255, 120, 70),
    sparkColors = { Color3.fromRGB(255, 212, 90), Color3.fromRGB(232, 52, 84), Color3.fromRGB(255, 255, 255) },
    cometColors = {
        { Color3.fromRGB(255, 252, 224), Color3.fromRGB(255, 212, 90), Color3.fromRGB(255, 140, 50) },
        { Color3.fromRGB(255, 214, 222), Color3.fromRGB(232, 52, 84), Color3.fromRGB(130, 14, 50) },
        { Color3.fromRGB(255, 255, 255), Color3.fromRGB(226, 232, 255), Color3.fromRGB(150, 160, 220) }
    }
};

local function loopColor(p11: table, p12: number) -- Line: 227
    local v13 = p12 % 1 * #p11;
    local math_floor_ret = math.floor(v13);

    return p11[math_floor_ret + 1]:Lerp(p11[(math_floor_ret + 1) % #p11 + 1], v13 - math_floor_ret);
end;

local function rampColor(p14: table, p15: number) -- Line: 233
    local v16 = math.clamp(p15, 0, 1) * (#p14 - 1);
    local math_floor_ret = math.floor(v16);
    local math_min_ret = math.min(#p14 - 2, math_floor_ret);

    return p14[math_min_ret + 1]:Lerp(p14[math_min_ret + 2], v16 - math_min_ret);
end;

local function letterGradient(p17: table, p18: number, p19: number, p20: number, p21: number) -- Line: 239
    -- upvalues: Color3_new_ret (copy)
    local v22 = p19 / p17.flowTime - p18 / p17.flowLen;
    local tops = p17.tops;
    local v23 = v22 % 1 * #tops;
    local math_floor_ret = math.floor(v23);
    local v24 = tops[math_floor_ret + 1]:Lerp(tops[(math_floor_ret + 1) % #tops + 1], v23 - math_floor_ret);
    local feet = p17.feet;
    local v25 = (v22 + 0.25) % 1 * #feet;
    local math_floor_ret2 = math.floor(v25);
    local v26 = feet[math_floor_ret2 + 1]:Lerp(feet[(math_floor_ret2 + 1) % #feet + 1], v25 - math_floor_ret2);

    if p21 > 0 then
        v24 = v24:Lerp(Color3_new_ret, (math.min(1, p21 * 0.65)));
        v26 = v26:Lerp(Color3.fromRGB(255, 224, 118), (math.min(1, p21 * 0.55)));
    end;

    if p20 > 0 then
        v24 = v24:Lerp(Color3_new_ret, p20);
        v26 = v26:Lerp(Color3.fromRGB(255, 248, 218), p20 * 0.85);
    end;

    local v27 = v24:Lerp(v26, 0.45);

    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v24),
        ColorSequenceKeypoint.new(0.28, v24),
        ColorSequenceKeypoint.new(0.52, v27),
        ColorSequenceKeypoint.new(0.76, v26),
        ColorSequenceKeypoint.new(1, v26)
    });
end;

local function flareEnvelope(p28: number) -- Line: 261
    if p28 >= 0.28 then
        return p28 < 0.72 and 1 or (p28 >= 1.45 and 0 or 1 - (p28 - 0.72) / 0.73);
    end;

    local v29 = p28 / 0.28;

    return v29 * v29 * (3 - v29 * 2);
end;

local function makeGlow(p30: userdata, p31, p32: number) -- Line: 273
    -- upvalues: u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u3;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = p31;
    ImageLabel.ZIndex = p32;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p30;

    return ImageLabel;
end;

local function makeDot(p33: userdata, p34: number, p35, p36: number) -- Line: 287
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(p34, p34);
    Frame.BackgroundColor3 = p35;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p36;
    Frame.Visible = false;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame;
    Frame.Parent = p33;

    return Frame;
end;

local u37 = {};
local u38 = {};
local u39 = {};

local function measureGlyphs(u40: string, u41: userdata, u42: number, u43: string, p44: function) -- Line: 308
    -- upvalues: u37 (copy), u39 (copy), TextService (copy), u38 (copy)
    local v45 = u37[u40];

    if v45 then
        p44(v45);

        return;
    end;

    local v46 = u39[u40];

    if v46 then
        table.insert(v46, p44);

        return;
    end;

    u39[u40] = { p44 };
    task.spawn(function() -- Line: 320
        -- upvalues: u41 (copy), u42 (copy), TextService (ref), u43 (copy), u38 (ref), u39 (ref), u40 (copy), u37 (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Font = u41;
        GetTextBoundsParams.Size = u42;
        GetTextBoundsParams.Width = 4000;

        local function width(p47: string) -- Line: 325
            -- upvalues: GetTextBoundsParams (copy), TextService (ref)
            GetTextBoundsParams.Text = p47;
            local success3, result3 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

            if success3 and result3 then
                return result3.X;
            end;

            return nil;
        end;

        local v48 = tostring(u41.Family) .. ":" .. tostring(u41.Weight.Value) .. ":" .. tostring(u42) .. ":";
        local v49 = "";
        local v50 = {};
        local v51 = false;

        for _, v in utf8.codes(u43) do
            local utf8_char_ret = utf8.char(v);
            v49 = v49 .. utf8_char_ret;

            if utf8_char_ret ~= " " then
                local v52 = v48 .. utf8_char_ret;
                local v53 = u38[v52];

                if not v53 then
                    GetTextBoundsParams.Text = utf8_char_ret;
                    local success3, result3 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

                    if success3 and result3 then
                        v53 = result3.X;
                    else
                        v53 = nil;
                    end;
                end;

                GetTextBoundsParams.Text = v49;
                local success3, result3 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
                local v54;

                if success3 and result3 then
                    v54 = result3.X;
                else
                    v54 = nil;
                end;

                if not (v53 and v54) then
                    v51 = true;
                    break;
                end;

                u38[v52] = v53;
                local v55 = {
                    char = utf8_char_ret,
                    x = math.floor(v54 - v53 + 0.5)
                };
                table.insert(v50, v55);
            end;
        end;

        local v56 = u39[u40];
        u39[u40] = nil;

        if v51 or not v56 then
            return;
        end;

        u37[u40] = v50;

        for _, v in ipairs(v56) do
            v(v50);
        end;
    end);
end;

local u57 = {};
local u58 = nil;

local function buildCrest(p59: userdata, p60: number, p61: number) -- Line: 447
    -- upvalues: u2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "DungeonCrest";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0, 0.5);
    Frame.Size = UDim2.fromOffset(p60, p60);
    Frame.ZIndex = p61;
    Frame.Visible = false;
    Frame.Parent = p59;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Corona";
    Frame2.BackgroundTransparency = 1;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromScale(1.22, 1.22);
    Frame2.ZIndex = p61;
    Frame2.Visible = false;
    Frame2.Parent = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame2;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 1.8;
    UIStroke.Color = Color3.fromRGB(255, 212, 86);
    UIStroke.Transparency = 0.2;
    UIStroke.Parent = Frame2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Badge";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = u2;
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ImageRectOffset = Vector2.new(32, 0);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p61 + 1;
    ImageLabel.Parent = Frame;

    return Frame, Frame2, UIStroke, ImageLabel;
end;

local Color3_fromRGB_ret = Color3.fromRGB(255, 212, 90);
local Color3_fromRGB_ret2 = Color3.fromRGB(232, 52, 84);
local Color3_fromRGB_ret3 = Color3.fromRGB(14, 4, 20);

local function sovSquare(p62: userdata, p63: number, p64: number, p65, p66: number) -- Line: 495
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(p63, p64);
    Frame.BackgroundColor3 = p65;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p66;
    Frame.Parent = p62;

    return Frame;
end;

local function buildSovereign(p67: userdata, p68: number) -- Line: 508
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Sovereign";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p68;
    Frame.Visible = false;
    Frame.Parent = p67;
    local v69 = {};

    for i = 1, 8 do
        local v70;

        if i % 2 == 1 then
            v70 = Color3_fromRGB_ret;
        else
            v70 = Color3_fromRGB_ret2;
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Size = UDim2.fromOffset(3, i % 2 == 1 and 7 or 5);
        Frame2.BackgroundColor3 = v70;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = p68;
        Frame2.Parent = Frame;
        Frame2.Name = "Ray" .. i;
        table.insert(v69, Frame2);
        local _ = i;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Crown";
    Frame2.BackgroundTransparency = 1;
    Frame2.AnchorPoint = Vector2.new(0.5, 1);
    Frame2.Size = UDim2.fromOffset(15, 10);
    Frame2.ZIndex = p68 + 3;
    Frame2.Parent = Frame;
    local Frame3 = Instance.new("Frame");
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Size = UDim2.fromOffset(15, 5);
    Frame3.BackgroundColor3 = Color3_fromRGB_ret;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = p68 + 4;
    Frame3.Parent = Frame2;
    Frame3.Position = UDim2.new(0.5, 0, 1, -2);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret3;
    UIStroke.Thickness = 1;
    UIStroke.Parent = Frame3;

    for i = -1, 1 do
        local Frame4 = Instance.new("Frame");
        Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame4.Size = UDim2.fromOffset(i == 0 and 5 or 4, i == 0 and 5 or 4);
        Frame4.BackgroundColor3 = Color3_fromRGB_ret;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = p68 + 3;
        Frame4.Parent = Frame2;
        Frame4.Rotation = 45;
        Frame4.Position = UDim2.new(0.5, i * 5, 0, i == 0 and 2 or 4);
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = Color3_fromRGB_ret3;
        UIStroke2.Thickness = 1;
        UIStroke2.Parent = Frame4;
        local _ = i;
    end;

    local Frame4 = Instance.new("Frame");
    Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame4.Size = UDim2.fromOffset(3, 2);
    Frame4.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = p68 + 5;
    Frame4.Parent = Frame2;
    Frame4.Position = UDim2.new(0.5, 0, 1, -2);
    local Frame5 = Instance.new("Frame");
    Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame5.Size = UDim2.fromOffset(20, 20);
    Frame5.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = p68 + 3;
    Frame5.Parent = Frame;
    Frame5.Name = "Moon";
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame5;
    Frame5.Visible = false;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "DiamondRing";
    Frame6.BackgroundTransparency = 1;
    Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame6.Position = UDim2.new(1, -4, 0, 4);
    Frame6.Size = UDim2.fromOffset(2, 2);
    Frame6.ZIndex = p68 + 6;
    Frame6.Visible = false;
    Frame6.Parent = Frame;
    local Frame7 = Instance.new("Frame");
    Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame7.Size = UDim2.fromOffset(14, 2);
    Frame7.BackgroundColor3 = Color3_new_ret;
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = p68 + 6;
    Frame7.Parent = Frame6;
    Frame7.Name = "H";
    Frame7.Position = UDim2.fromScale(0.5, 0.5);
    local Frame8 = Instance.new("Frame");
    Frame8.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame8.Size = UDim2.fromOffset(2, 14);
    Frame8.BackgroundColor3 = Color3_new_ret;
    Frame8.BorderSizePixel = 0;
    Frame8.ZIndex = p68 + 6;
    Frame8.Parent = Frame6;
    Frame8.Name = "V";
    Frame8.Position = UDim2.fromScale(0.5, 0.5);
    local Frame9 = Instance.new("Frame");
    Frame9.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame9.Size = UDim2.fromOffset(5, 5);
    Frame9.BackgroundColor3 = Color3_new_ret;
    Frame9.BorderSizePixel = 0;
    Frame9.ZIndex = p68 + 6;
    Frame9.Parent = Frame6;
    Frame9.Name = "Core";
    Frame9.Position = UDim2.fromScale(0.5, 0.5);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(1, 0);
    UICorner2.Parent = Frame9;
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "Shockwave";
    Frame10.BackgroundTransparency = 1;
    Frame10.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame10.Size = UDim2.fromOffset(10, 10);
    Frame10.ZIndex = p68 - 1;
    Frame10.Visible = false;
    Frame10.Parent = Frame;
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim.new(1, 0);
    UICorner3.Parent = Frame10;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_fromRGB_ret;
    UIStroke2.Thickness = 2;
    UIStroke2.Parent = Frame10;

    return {
        root = Frame,
        rays = v69,
        crown = Frame2,
        moon = Frame5,
        star = Frame6,
        ring = Frame10,
        ringStroke = UIStroke2
    };
end;

local function ensureSovereign(p71: table, p72: boolean) -- Line: 599
    -- upvalues: buildSovereign (copy)
    if p72 and not p71.sov then
        p71.sov = buildSovereign(p71.crestWrap, p71.crestWrap.ZIndex);
    end;

    if p71.sov then
        p71.sov.root.Visible = p72;
    end;
end;

local function stepSovereign(p73: table, p74: number, p75: number, p76: number, p77: number, p78: number, p79: boolean) -- Line: 610
    -- upvalues: Color3_fromRGB_ret (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy)
    local v80 = p74 / 2;
    local v81 = p79 and 0 or p76 * 0.9;

    for i, v in ipairs(p73.rays) do
        local v82 = v81 + (i - 1) * 3.141592653589793 / 4;
        local v83 = (i % 2 == 1 and 7 or 5) + p78 * 5;
        local v84 = v80 + 1 + v83 / 2;
        v.Size = UDim2.fromOffset(3, (math.round(v83)));
        local UDim2_new = UDim2.new;
        local v85 = math.cos(v82) * v84;
        local math_round_ret = math.round(v85);
        local v86 = math.sin(v82) * v84;
        v.Position = UDim2_new(0.5, math_round_ret, 0.5, (math.round(v86)));
        v.Rotation = math.deg(v82) + 90;
        local v87;

        if i % 2 == 1 then
            v87 = Color3_fromRGB_ret:Lerp(Color3_new_ret, p78 * 0.7);
        else
            v87 = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret, p78 * 0.5 + 0.35);
        end;

        v.BackgroundColor3 = v87;
    end;

    local v88 = p79 and 0 or math.sin(p76 * 2.6) - p78 * 1.5;
    p73.crown.Position = UDim2.new(0.5, 0, 0, (math.round(-v80 - 1 + v88)));

    if p79 then
        p73.moon.Visible = false;
        p73.star.Visible = false;
        p73.ring.Visible = false;

        return;
    end;

    local v89 = p76 % p77;
    local v90 = p77 - 1.6;

    if v90 < v89 then
        p73.moon.Visible = true;
        p73.moon.BackgroundTransparency = 0;
        p73.moon.Position = UDim2.new(0.5, math.round((v89 - v90) / 1.6 * 14 + -14), 0.5, 0);
    elseif v89 < 0.35 then
        local v91 = v89 / 0.35;
        p73.moon.Visible = true;
        p73.moon.BackgroundTransparency = v91;
        p73.moon.Position = UDim2.new(0.5, math.round(v91 * 16), 0.5, 0);
    else
        p73.moon.Visible = false;
    end;

    p73.star.Visible = p78 > 0.02;

    if p78 > 0.02 then
        local v92 = p78 * 0.9 + 0.35;

        for _, child in ipairs(p73.star:GetChildren()) do
            if child:IsA("Frame") then
                if child.Name == "H" then
                    child.Size = UDim2.fromOffset(math.round(v92 * 14), 2);
                elseif child.Name == "V" then
                    child.Size = UDim2.fromOffset(2, (math.round(v92 * 14)));
                else
                    child.Size = UDim2.fromOffset(math.round(p78 * 2 + 3), (math.round(p78 * 2 + 3)));
                end;
            end;
        end;
    end;

    local v93 = v89 - 0.15;

    if v93 < 0 or v93 >= 0.9 then
        p73.ring.Visible = false;

        return;
    end;

    local v94 = v93 / 0.9;
    local v95 = p75 + p74;
    p73.ring.Visible = true;
    p73.ring.Size = UDim2.fromOffset(math.round(v94 * v95 * 1.1 + 12), (math.round(v94 * 26 + 10)));
    p73.ring.Position = UDim2.new(0.5, math.round(v94 * v95 * 0.45), 0.5, 0);
    p73.ringStroke.Transparency = v94;
end;

local function clearLetters(p96: table) -- Line: 672
    for _, v in ipairs(p96.letters) do
        if v.slot then
            v.slot:Destroy();
        else
            v.halo:Destroy();
            v.label:Destroy();
        end;
    end;

    table.clear(p96.letters);
    table.clear(p96.letterSlots);
end;

local function clearVfx(p97: table) -- Line: 685
    for _, v in ipairs(p97.comets) do
        v.frame:Destroy();
    end;

    table.clear(p97.comets);

    for _, v in ipairs(p97.sparks) do
        v.frame:Destroy();
    end;

    table.clear(p97.sparks);
end;

local function rebuildVfx(p98: table, p99: table) -- Line: 692
    -- upvalues: clearVfx (copy), makeDot (copy)
    clearVfx(p98);
    local v100 = p98.frontLayer or (p98.container or p98.holder);
    local v101;

    if p98.mode == "preview" then
        v101 = p99.tier == 4 and 7 or (p99.tier == 3 and 6 or (p99.tier == 2 and 5 or 4));
    else
        v101 = p99.tier == 4 and 12 or (p99.tier == 3 and 10 or (p99.tier == 2 and 6 or 8));
    end;

    for i = 1, v101 do
        local v102;

        if p99.tier >= 3 then
            v102 = i % 2 == 0 and 3 or 4;
        else
            v102 = i % 2 == 0 and 2.5 or 3.5;
        end;

        local v103 = makeDot(v100, v102, p99.sparkColors[(i - 1) % #p99.sparkColors + 1], p98.baseZ + 4);
        local sparks = p98.sparks;
        local v104 = {
            vx = 0,
            vy = 0,
            burstBorn = -100,
            frame = v103,
            phase = (i - 1) / math.max(1, v101) * 3.141592653589793 * 2
        };
        local v105;

        if p99.tier == 1 then
            v105 = i % 3 * 0.16 + 0.65;
        elseif p99.tier == 2 then
            v105 = i % 2 * 0.35 + 1.5;
        else
            v105 = i % 3 * 0.3 + 2;
        end;

        v104.speed = v105;
        v104.baseSize = v102;
        table.insert(sparks, v104);
        local _ = i;
    end;

    if p98.mode == "nameplate" and (p98.content and #p99.cometColors > 0) then
        for i, v in ipairs(p99.cometColors) do
            local v106 = i;
            local v107 = v;

            for i2 = 0, 11 do
                local v108 = i2 / 11;
                local math_round_ret = math.round(4.8 - v108 * 2.8);
                local math_max_ret = math.max(2, math_round_ret);
                local content = p98.content;
                local v109 = math.clamp(v108, 0, 1) * (#v107 - 1);
                local math_floor_ret = math.floor(v109);
                local math_min_ret = math.min(#v107 - 2, math_floor_ret);
                local v110 = makeDot(content, math_max_ret, v107[math_min_ret + 1]:Lerp(v107[math_min_ret + 2], v109 - math_min_ret), 0);
                table.insert(p98.comets, {
                    frame = v110,
                    u = v108,
                    baseSize = math_max_ret,
                    cometIndex = v106
                });
                local _ = i2;
            end;
        end;
    end;

    if p98.wash then
        p98.wash.ImageColor3 = p99.washColor;
    end;
end;

local function buildNameplateLetters(p111: table, p112: table, p113: table) -- Line: 734
    -- upvalues: clearLetters (copy), Color3_new_ret (copy), letterGradient (copy)
    clearLetters(p111);
    local baseZ = p111.baseZ;
    local math_max_ret = math.max(24, p112.nameSize + 8);
    local v114 = p111.roleColor or p112.haloColor;

    for i, v in ipairs(p113) do
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "DHalo" .. tostring(i);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.AnchorPoint = Vector2.new(0, 0.5);
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.Size = UDim2.fromOffset(0, math_max_ret);
        TextLabel.Position = UDim2.new(0, v.x, 0.5, 0);
        TextLabel.FontFace = p112.font;
        TextLabel.TextSize = p112.nameSize;
        TextLabel.Text = v.char;
        TextLabel.TextColor3 = v114;
        TextLabel.ZIndex = baseZ + 1;
        TextLabel.Parent = p111.holder;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = v114;
        UIStroke.Thickness = p112.haloThickness;
        UIStroke.Transparency = p112.haloAlpha;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Parent = TextLabel;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "DChar" .. tostring(i);
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.AnchorPoint = Vector2.new(0, 0.5);
        TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel2.Size = UDim2.fromOffset(0, math_max_ret);
        TextLabel2.Position = UDim2.new(0, v.x, 0.5, 0);
        TextLabel2.FontFace = p112.font;
        TextLabel2.TextSize = p112.nameSize;
        TextLabel2.Text = v.char;
        TextLabel2.TextColor3 = Color3_new_ret;
        TextLabel2.ZIndex = baseZ + 3;
        TextLabel2.Parent = p111.holder;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = p112.inkColor;
        UIStroke2.Thickness = p112.inkThickness;
        UIStroke2.Transparency = 0.04;
        UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke2.Parent = TextLabel2;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 90;
        UIGradient.Color = letterGradient(p112, v.x, 0, 0, 0);
        UIGradient.Parent = TextLabel2;
        local v115 = {
            slot = nil,
            halo = TextLabel,
            haloStroke = UIStroke,
            label = TextLabel2,
            gradient = UIGradient,
            inkStroke = UIStroke2,
            x = v.x,
            index = i
        };
        table.insert(p111.letters, v115);
        table.insert(p111.letterSlots, v115);
    end;
end;

local function buildPreviewLetters(p116: table, p117: table, p118: string) -- Line: 802
    -- upvalues: clearLetters (copy), Color3_new_ret (copy), letterGradient (copy)
    clearLetters(p116);
    local lettersFolder = p116.lettersFolder;

    if not lettersFolder then
        return;
    end;

    local baseZ = p116.baseZ;
    local textSize = p116.textSize;
    local math_max_ret = math.max(textSize + 8, p116.crestWrap.Size.Y.Offset + 4);
    lettersFolder.Size = UDim2.fromOffset(0, math_max_ret);
    local v119 = 0;
    local v120 = 0;

    for _, v in utf8.codes(p118) do
        v119 = v119 + 1;
        local utf8_char_ret = utf8.char(v);
        local Frame = Instance.new("Frame");
        Frame.Name = "Slot" .. tostring(v119);
        Frame.LayoutOrder = v119;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ClipsDescendants = false;
        Frame.ZIndex = baseZ + 1;
        Frame.Parent = lettersFolder;

        if utf8_char_ret == " " then
            local math_round_ret = math.round(textSize * 0.34);
            local math_max_ret2 = math.max(5, math_round_ret);
            Frame.AutomaticSize = Enum.AutomaticSize.None;
            Frame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret);
            v120 = v120 + math_max_ret2;
        else
            Frame.AutomaticSize = Enum.AutomaticSize.X;
            Frame.Size = UDim2.fromOffset(0, math_max_ret);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Sizer";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.AutomaticSize = Enum.AutomaticSize.X;
            TextLabel.Size = UDim2.fromOffset(0, math_max_ret);
            TextLabel.FontFace = p117.font;
            TextLabel.TextSize = textSize;
            TextLabel.Text = utf8_char_ret;
            TextLabel.TextTransparency = 1;
            TextLabel.ZIndex = baseZ;
            TextLabel.Parent = Frame;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Halo";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
            TextLabel2.Position = UDim2.new(0.5, 0, 0.5, 0);
            TextLabel2.Size = UDim2.new(1, 8, 1, 0);
            TextLabel2.FontFace = p117.font;
            TextLabel2.TextSize = textSize;
            TextLabel2.Text = utf8_char_ret;
            TextLabel2.TextColor3 = p117.haloColor;
            TextLabel2.ZIndex = baseZ + 1;
            TextLabel2.Parent = Frame;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = p117.haloColor;
            UIStroke.Thickness = p117.haloThickness * 0.85;
            UIStroke.Transparency = p117.haloAlpha;
            UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke.Parent = TextLabel2;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Char";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
            TextLabel3.Position = UDim2.new(0.5, 0, 0.5, 0);
            TextLabel3.Size = UDim2.new(1, 8, 1, 0);
            TextLabel3.FontFace = p117.font;
            TextLabel3.TextSize = textSize;
            TextLabel3.Text = utf8_char_ret;
            TextLabel3.TextColor3 = Color3_new_ret;
            TextLabel3.ZIndex = baseZ + 2;
            TextLabel3.Parent = Frame;
            local UIStroke2 = Instance.new("UIStroke");
            UIStroke2.Color = p117.inkColor;
            UIStroke2.Thickness = p117.inkThickness;
            UIStroke2.Transparency = 0.04;
            UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke2.Parent = TextLabel3;
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Rotation = 90;
            UIGradient.Color = letterGradient(p117, v120, 0, 0, 0);
            UIGradient.Parent = TextLabel3;
            local v121 = {
                slot = Frame,
                halo = TextLabel2,
                haloStroke = UIStroke,
                label = TextLabel3,
                gradient = UIGradient,
                inkStroke = UIStroke2,
                x = v120,
                index = v119
            };
            table.insert(p116.letters, v121);
            table.insert(p116.letterSlots, v121);
            v120 = v120 + math.round(textSize * 0.58);
        end;
    end;
end;

local function measureNameplateGeometry(p122: table) -- Line: 908
    -- upvalues: u6 (copy)
    if not (p122.content and p122.scale) then
        return nil;
    end;

    local AbsolutePosition = p122.content.AbsolutePosition;
    local math_max_ret = math.max(p122.scale.Scale, 0.01);
    local v123 = (p122.holder.AbsolutePosition - AbsolutePosition) / math_max_ret;
    local v124 = p122.holder.AbsoluteSize / math_max_ret;
    local v125 = not p122.padding and 0 or p122.padding.PaddingRight.Offset;
    local v126 = u6[p122.tier];
    local v127 = v123.X + math.max(0, (not p122.padding and 0 or p122.padding.PaddingLeft.Offset) - (not v126 and 0 or v126.crestSide + 5));
    local v128 = v123.X + v124.X - v125;
    local v129 = {
        cx = (v127 + v128) / 2,
        cy = v123.Y + v124.Y / 2,
        rx = math.max(38, (v128 - v127) / 2 + 12),
        ry = v126 and v126.tier >= 3 and (v126.tier == 4 and 15 or 14) or 11,
        left = v127,
        right = v128
    };
    p122.geometry = v129;

    return v129;
end;

local function stepPlate(p130: table, p131: number) -- Line: 935
    -- upvalues: u6 (copy), GraphicsSettings (copy), Workspace (copy), GuiService (copy), stepSovereign (copy), letterGradient (copy), Color3_new_ret (copy), measureNameplateGeometry (copy)
    local v132 = u6[p130.tier];

    if not (v132 and p130.worn) then
        return;
    end;

    local v133 = true;

    if p130.mode == "nameplate" then
        local gui = p130.gui;

        if not (gui and (gui.Parent and (gui.Enabled and not GraphicsSettings.CrowdLite(gui)))) then
            return;
        end;

        local CurrentCamera = Workspace.CurrentCamera;

        if CurrentCamera and (gui.Adornee and gui.Adornee:IsA("BasePart")) then
            local Magnitude = (gui.Adornee.Position - CurrentCamera.CFrame.Position).Magnitude;

            if Magnitude > 115 then
                return;
            end;

            v133 = Magnitude <= 68;
        end;

        local success3, result3 = pcall(function() -- Line: 949
            -- upvalues: GraphicsSettings (ref)
            return GraphicsSettings.Tier() == "Low";
        end);

        if success3 and result3 then
            v133 = false;
        end;
    end;

    local v134 = p131 - p130.born;
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v135, v136;

    if v132.flareEvery > 0 and not ReducedMotionEnabled then
        v135 = math.floor(v134 / v132.flareEvery);
        local v137 = v134 % v132.flareEvery;

        if v137 < 0.28 then
            local v138 = v137 / 0.28;
            v136 = v138 * v138 * (3 - v138 * 2);
        elseif v137 < 0.72 then
            v136 = 1;
        elseif v137 < 1.45 then
            v136 = 1 - (v137 - 0.72) / 0.73;
        else
            v136 = 0;
        end;
    else
        v136 = 0;
        v135 = 0;
    end;

    local v139 = -9999;
    local math_max_ret = math.max(60, #p130.letters * (p130.textSize * 0.6));

    if not ReducedMotionEnabled then
        local v140 = v134 % v132.glintEvery;

        if v140 < v132.glintTime then
            v139 = v140 / v132.glintTime * (math_max_ret + 40) - 20;
        elseif v136 > 0.15 then
            local v141 = v134 % v132.flareEvery / 0.85;

            if v141 <= 1 then
                v139 = v141 * (math_max_ret + 50) - 20;
            end;
        end;
    end;

    if ReducedMotionEnabled then
        p130.crestWrap.Rotation = 0;
        p130.badge.Size = UDim2.fromScale(1, 1);

        if p130.corona.Visible then
            p130.corona.Rotation = 0;
            p130.corona.Size = UDim2.fromScale(1.2, 1.2);
        end;
    else
        local v142 = math.sin(v134 * (v132.tier >= 3 and 3.1 or 2.3)) * 0.07 + 1 + v136 * 0.14;
        p130.badge.Size = UDim2.fromScale(v142, v142);
        p130.crestWrap.Rotation = math.sin(v134 * 1.9) * (v132.tier >= 3 and 5.5 or 3.5);

        if p130.corona.Visible then
            p130.corona.Rotation = v134 * (v136 * 110 + 48) % 360;
            local v143 = math.sin(v134 * 3) * 0.12 + 1.18 + v136 * 0.28;
            p130.corona.Size = UDim2.fromScale(v143, v143);
            local coronaStroke = p130.coronaStroke;
            local v144 = 0.22 - v136 * 0.2 + math.sin(v134 * 3.4) * 0.15;
            coronaStroke.Transparency = math.clamp(v144, 0, 0.7);
        end;
    end;

    if p130.sov and v132.tier == 4 then
        stepSovereign(p130.sov, p130.crestWrap.Size.X.Offset, math_max_ret, v134, v132.flareEvery, v136, ReducedMotionEnabled);
    end;

    local v145 = p130.roleColor or v132.haloColor;

    for _, v in ipairs(p130.letters) do
        local v146 = 0;

        if not ReducedMotionEnabled then
            local math_abs_ret = math.abs(v.x - v139);

            if math_abs_ret < 24 then
                v146 = (1 - math_abs_ret / 24) ^ 2;
            end;
        end;

        v.gradient.Color = letterGradient(v132, v.x, ReducedMotionEnabled and 0 or v134, v146, v136);
        local haloStroke = v.haloStroke;
        local v147;

        if v136 > 0.2 then
            v147 = v145:Lerp(Color3_new_ret, v136 * 0.45);
        else
            v147 = v145;
        end;

        haloStroke.Color = v147;
        v.haloStroke.Transparency = math.clamp(v132.haloAlpha - v146 * 0.25 - v136 * 0.22, 0.06, 0.8);
        local v148, v149;

        if ReducedMotionEnabled then
            v148 = 0;
            v149 = 0;
        else
            local v150;

            if v132.tier >= 3 then
                v150 = v132.tier == 4 and 3.2 or 3;
            else
                v150 = v132.tier == 2 and 2.3 or 2.2;
            end;

            local v151 = v134 * v150 - v.index * 0.42;
            v148 = math.sin(v151) * v132.waveAmp - v146 * (v132.tier >= 3 and 2.2 or 1.2) - v136 * 1.4;
            v149 = math.cos(v151 * 0.82) * v132.tiltDeg;
        end;

        if v.slot then
            v.label.Position = UDim2.new(0.5, 0, 0.5, v148);
            v.halo.Position = UDim2.new(0.5, 0, 0.5, v148);
            v.label.Rotation = v149;
            v.halo.Rotation = v149;
        else
            v.label.Position = UDim2.new(0, v.x, 0.5, v148);
            v.halo.Position = UDim2.new(0, v.x, 0.5, v148);
            v.label.Rotation = v149;
            v.halo.Rotation = v149;
        end;
    end;

    if p130.mode ~= "nameplate" then
        if ReducedMotionEnabled then
            for _, v in ipairs(p130.sparks) do
                v.frame.Visible = false;
            end;

            return;
        end;

        local v152 = v132.crestSide + 5 + math_max_ret * 0.52;
        local v153 = (p130.textSize + 10) * 0.5;
        local math_max_ret2 = math.max(46, math_max_ret * 0.55);

        for _, v in ipairs(p130.sparks) do
            v.frame.Visible = true;

            if v132.tier == 1 then
                local v154 = (v134 * v.speed + v.phase / 6.283185307179586) % 1;
                local v155 = v152 + (v.phase - 3.141592653589793) / 3.141592653589793 * (math_max_ret2 * 0.85) + math.sin(v134 * 3.1 + v.phase) * 6;
                local math_max_ret3 = math.max(1.5, v.baseSize * (1 - v154 * 0.6));
                v.frame.Position = UDim2.fromOffset(v155, v153 + 9 - v154 * 20);
                v.frame.Size = UDim2.fromOffset(math_max_ret3, math_max_ret3);
                local v156;

                if v154 < 0.18 then
                    v156 = 1 - v154 / 0.18;
                else
                    v156 = (v154 - 0.18) / 0.82;
                end;

                v.frame.BackgroundTransparency = v156;
                v.frame.ZIndex = p130.baseZ + 4;
            else
                local v157 = v134 * v.speed + v.phase;
                local v158 = v152 + math.cos(v157) * math_max_ret2;
                local v159 = v153 + math.sin(v157 * (v132.tier == 2 and 2 or 1)) * 10;
                local math_sin_ret = math.sin(v157);
                local v160 = v.baseSize * ((math_sin_ret * 0.5 + 0.5) * 0.45 + 0.75);
                v.frame.Position = UDim2.fromOffset(v158, v159);
                v.frame.Size = UDim2.fromOffset(v160, v160);
                v.frame.BackgroundTransparency = math_sin_ret >= 0 and 0.1 or 0.5;
                local v161;

                if math_sin_ret >= 0 then
                    v161 = p130.baseZ + 4;
                else
                    v161 = p130.baseZ;
                end;

                v.frame.ZIndex = v161;
            end;
        end;

        return;
    end;

    local v162 = p130.geometry or measureNameplateGeometry(p130);

    if not v162 then
        return;
    end;

    if p130.wash then
        p130.wash.Visible = true;
        local v163;

        if ReducedMotionEnabled then
            v163 = 0.72;
        else
            local v164 = 0.68 - v136 * 0.34 - math.sin(v134 * 2.2) * 0.08;
            v163 = math.clamp(v164, 0.24, 0.85);
        end;

        p130.wash.ImageTransparency = v163;
        p130.wash.Position = UDim2.fromOffset(math.round(v162.cx), (math.round(v162.cy)));
        p130.wash.Size = UDim2.fromOffset(math.round(v162.rx * (v136 * 0.45 + 2.35)), (math.round(v136 * 16 + 30)));
    end;

    if ReducedMotionEnabled or not v133 then
        for _, v in ipairs(p130.comets) do
            v.frame.Visible = false;
        end;

        for _, v in ipairs(p130.sparks) do
            v.frame.Visible = false;
        end;

        return;
    end;

    if v132.tier >= 3 and (p130.lastBurstCycle < v135 and v136 > 0.45) then
        p130.lastBurstCycle = v135;

        for i, v in ipairs(p130.sparks) do
            local v165 = i / #p130.sparks * 3.141592653589793 * 2 + v135 % 3 * 0.4;
            v.burstBorn = p131;
            v.vx = math.cos(v165) * (i % 3 * 12 + 32);
            v.vy = math.sin(v165) * (i % 2 * 8 + 16) - 6;
        end;
    end;

    local v166 = v134 * (v132.tier >= 3 and (v132.tier == 4 and 2.2 or 2.35) or 1.75) + v136 * 0.9;
    local v167 = v132.tier < 3 and 1.35 or v136 * 0.65 + 1.45;
    local v168 = 6.283185307179586 / math.max(1, #v132.cometColors);

    for _, v in ipairs(p130.comets) do
        local v169 = v166 + (v.cometIndex - 1) * v168 - v.u * v167;
        local v170 = math.cos(v169) * v162.rx;
        local v171 = math.sin(v169) * v162.ry;
        local math_sin_ret = math.sin(v169);
        v.frame.Visible = true;
        v.frame.Position = UDim2.fromOffset(math.round(v162.cx + (v170 * 0.9902159962126371 - v171 * -0.1395431146442365)), (math.round(v162.cy + (v170 * -0.1395431146442365 + v171 * 0.9902159962126371))));
        local v172 = v.baseSize * ((math_sin_ret * 0.5 + 0.5) * 0.35 + 0.8) * (v136 * 0.25 + 1);
        v.frame.Size = UDim2.fromOffset(v172, v172);
        v.frame.BackgroundTransparency = math.clamp(v.u * 0.82 + (math_sin_ret < 0 and 0.22 or 0), 0.04, 0.94);
        v.frame.ZIndex = math_sin_ret >= 0 and 6 or 0;
    end;

    for i, v in ipairs(p130.sparks) do
        v.frame.Visible = true;

        if v132.tier == 1 then
            local v173 = (v134 * v.speed + v.phase / 6.283185307179586) % 1;
            local v174 = v162.cx + ((i - 0.5) / #p130.sparks * 2 - 1) * (v162.rx * 0.85) + math.sin(v134 * 3.4 + v.phase) * 6;
            local v175 = v162.cy + 8 - v173 * 24;
            local math_max_ret2 = math.max(1.5, v.baseSize * (1 - v173 * 0.6));
            v.frame.Position = UDim2.fromOffset(v174, v175);
            v.frame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret2);
            local v176;

            if v173 < 0.16 then
                v176 = 1 - v173 / 0.16;
            else
                v176 = (v173 - 0.16) / 0.84;
            end;

            v.frame.BackgroundTransparency = v176;
            v.frame.ZIndex = 6;
        elseif v132.tier == 2 then
            local v177 = v134 * v.speed + v.phase;
            local v178 = v162.cx + math.cos(v177) * (v162.rx * 0.95);
            local v179 = v162.cy + math.sin(v177 * 2) * 11;
            local v180 = math.sin(v134 * 5.4 + v.phase * 2) * 0.5 + 0.5;
            local v181 = v.baseSize * (v180 * 0.65 + 0.65);
            v.frame.Position = UDim2.fromOffset(v178, v179);
            v.frame.Size = UDim2.fromOffset(v181, v181);
            v.frame.BackgroundTransparency = (1 - v180) * 0.68 + 0.12;
            v.frame.ZIndex = math.sin(v177) >= 0 and 6 or 0;
        else
            local v182 = p131 - v.burstBorn;

            if v182 >= 0 and v182 < 0.85 then
                local v183 = v182 / 0.85;
                local v184 = v162.cx + v.vx * v182;
                local v185 = v162.cy + v.vy * v182 - v182 * 10 * v182;
                local math_max_ret2 = math.max(1.5, v.baseSize * (1.2 - v183 * 0.8));
                v.frame.Position = UDim2.fromOffset(v184, v185);
                v.frame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret2);
                v.frame.BackgroundTransparency = v183;
                v.frame.ZIndex = 7;
            else
                local v186 = v134 * v.speed + v.phase;
                local v187 = v162.cx + math.cos(v186) * (v162.rx * 1.05);
                local v188 = v162.cy + math.sin(v186) * 14;
                local math_sin_ret = math.sin(v186);
                local v189 = v.baseSize * ((math_sin_ret * 0.5 + 0.5) * 0.45 + 0.7);
                v.frame.Position = UDim2.fromOffset(v187, v188);
                v.frame.Size = UDim2.fromOffset(v189, v189);
                v.frame.BackgroundTransparency = math_sin_ret >= 0 and 0.12 or 0.55;
                v.frame.ZIndex = math_sin_ret >= 0 and 7 or 0;
            end;
        end;
    end;
end;

local function ensureStepper() -- Line: 1170
    -- upvalues: u58 (ref), RunService (copy), u57 (copy), stepPlate (copy)
    if u58 then
        return;
    end;

    u58 = RunService.RenderStepped:Connect(function() -- Line: 1172
        -- upvalues: u57 (ref), stepPlate (ref), u58 (ref)
        local os_clock_ret = os.clock();
        local v190 = false;

        for i in pairs(u57) do
            local v191;

            if i.mode == "nameplate" then
                if i.gui == nil then
                    v191 = false;
                else
                    v191 = i.gui.Parent ~= nil;
                end;
            elseif i.tag == nil then
                v191 = false;
            else
                v191 = i.tag.Parent ~= nil;
            end;

            if v191 then
                v190 = true;

                if i.worn then
                    stepPlate(i, os_clock_ret);
                end;
            else
                u57[i] = nil;
            end;
        end;

        if not v190 and u58 then
            u58:Disconnect();
            u58 = nil;
        end;
    end);
end;

local function applyNameplateTypography(p192: table, p193: table?) -- Line: 1194
    -- upvalues: buildSovereign (copy), Font_new_ret (copy)
    if p192.mode ~= "nameplate" then
        return;
    end;

    if p193 then
        if p192.name then
            p192.name.FontFace = p193.font;
            p192.name.TextSize = p193.nameSize;
        end;

        if p192.shadow then
            p192.shadow.FontFace = p193.font;
            p192.shadow.TextSize = p193.nameSize;
        end;

        if p192.padding then
            p192.padding.PaddingLeft = UDim.new(0, p193.crestSide + 5 + 12);
            p192.padding.PaddingRight = UDim.new(0, 12);
        end;

        p192.crestWrap.Size = UDim2.fromOffset(p193.crestSide, p193.crestSide);
        p192.crestWrap.Position = UDim2.new(0, -(p193.crestSide + 5), 0.5, 0);
        p192.crestWrap.Visible = true;
        p192.badge.ImageRectOffset = Vector2.new(p193.badgeIndex * 32, 0);
        p192.corona.Visible = p193.tier == 3;
        local v194 = p193.tier == 4;

        if v194 and not p192.sov then
            p192.sov = buildSovereign(p192.crestWrap, p192.crestWrap.ZIndex);
        end;

        if p192.sov then
            p192.sov.root.Visible = v194;
        end;
    else
        if p192.name then
            p192.name.FontFace = Font_new_ret;
            p192.name.TextSize = 15;
        end;

        if p192.shadow then
            p192.shadow.FontFace = Font_new_ret;
            p192.shadow.TextSize = 15;
        end;

        if p192.padding then
            p192.padding.PaddingLeft = UDim.new(0, 0);
            p192.padding.PaddingRight = UDim.new(0, 0);
        end;

        p192.crestWrap.Visible = false;
        p192.corona.Visible = false;

        if p192.sov then
            p192.sov.root.Visible = false;
        end;
    end;
end;

function u1.new(p195: userdata, p196: userdata, p197: userdata, p198: userdata, p199: userdata, p200: userdata, p201: userdata, p202: function) -- Line: 1235
    -- upvalues: u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), buildCrest (copy)
    local UIPadding = Instance.new("UIPadding");
    UIPadding.Name = "DungeonTitlePad";
    UIPadding.Parent = p199;
    local Frame = Instance.new("Frame");
    Frame.Name = "DungeonTitleBack";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 0;
    Frame.Visible = false;
    Frame.Parent = p196;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "DungeonTitleFront";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 6;
    Frame2.Visible = false;
    Frame2.Parent = p196;
    local Color3_fromRGB_ret4 = Color3.fromRGB(255, 184, 56);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u3;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = Color3_fromRGB_ret4;
    ImageLabel.ZIndex = 0;
    ImageLabel.Visible = false;
    ImageLabel.Parent = Frame;
    local v203, v204, v205, v206 = buildCrest(p199, 22, 3);
    local u207 = {
        mode = "nameplate",
        gui = p195,
        content = p196,
        scale = p197,
        holder = p199,
        name = p200,
        shadow = p201,
        padding = UIPadding,
        onLayout = p202,
        tag = nil,
        container = nil,
        lettersFolder = nil,
        crestWrap = v203,
        corona = v204,
        coronaStroke = v205,
        badge = v206,
        backLayer = Frame,
        frontLayer = Frame2,
        wash = ImageLabel,
        letters = {},
        letterSlots = {},
        comets = {},
        sparks = {},
        sov = nil,
        tier = 0,
        worn = false,
        text = "",
        roleColor = nil,
        textSize = 18,
        baseZ = 2,
        born = os.clock(),
        lastBurstCycle = -1,
        geometry = nil
    };

    local function remeasure() -- Line: 1304
        -- upvalues: u207 (copy)
        u207.geometry = nil;
    end;

    p199:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    p198:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    p196:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);

    return u207;
end;

function u1.Active(p208: table) -- Line: 1314
    return p208.worn and #p208.letters > 0;
end;

function u1.Set(u209: table, p210: number) -- Line: 1318
    -- upvalues: u6 (copy), u1 (copy), u57 (copy), clearLetters (copy), clearVfx (copy), Font_new_ret (copy), applyNameplateTypography (copy), rebuildVfx (copy), measureGlyphs (copy), buildNameplateLetters (copy), u58 (ref), RunService (copy), stepPlate (copy)
    local u211 = u6[p210];

    if u211 ~= nil then
        local v212 = u209.tier ~= u211.tier;
        u209.worn = true;
        u209.tier = u211.tier;
        u209.textSize = u211.nameSize;

        if u209.backLayer then
            u209.backLayer.Visible = true;
        end;

        if u209.frontLayer then
            u209.frontLayer.Visible = true;
        end;

        applyNameplateTypography(u209, u211);

        if v212 then
            u209.born = os.clock();
            u209.lastBurstCycle = -1;
            u209.geometry = nil;
            clearLetters(u209);
            rebuildVfx(u209, u211);

            if u209.text ~= "" then
                local text = u209.text;
                local tier = u211.tier;
                measureGlyphs(tostring(tier) .. ":" .. tostring(u211.nameSize) .. ":" .. text, u211.font, u211.nameSize, text, function(p213) -- Line: 1355
                    -- upvalues: u209 (copy), tier (copy), text (copy), buildNameplateLetters (ref), u211 (copy)
                    if not (u209.worn and (u209.tier == tier and u209.text == text)) then
                        return;
                    end;

                    buildNameplateLetters(u209, u211, p213);
                    u209.geometry = nil;

                    if u209.onLayout then
                        u209.onLayout();
                    end;
                end);
            end;
        end;

        u57[u209] = true;

        if u58 then
            return;
        end;

        u58 = RunService.RenderStepped:Connect(function() -- Line: 1172
            -- upvalues: u57 (ref), stepPlate (ref), u58 (ref)
            local os_clock_ret = os.clock();
            local v214 = false;

            for i in pairs(u57) do
                local v215;

                if i.mode == "nameplate" then
                    if i.gui == nil then
                        v215 = false;
                    else
                        v215 = i.gui.Parent ~= nil;
                    end;
                elseif i.tag == nil then
                    v215 = false;
                else
                    v215 = i.tag.Parent ~= nil;
                end;

                if v215 then
                    v214 = true;

                    if i.worn then
                        stepPlate(i, os_clock_ret);
                    end;
                else
                    u57[i] = nil;
                end;
            end;

            if not v214 and u58 then
                u58:Disconnect();
                u58 = nil;
            end;
        end);

        return;
    end;

    local v216 = u1.Active(u209);
    u209.worn = false;
    u209.tier = 0;
    u57[u209] = nil;
    clearLetters(u209);
    clearVfx(u209);

    if u209.backLayer then
        u209.backLayer.Visible = false;
    end;

    if u209.frontLayer then
        u209.frontLayer.Visible = false;
    end;

    if u209.wash then
        u209.wash.Visible = false;
    end;

    if u209.mode == "nameplate" then
        if u209.name then
            u209.name.FontFace = Font_new_ret;
            u209.name.TextSize = 15;
        end;

        if u209.shadow then
            u209.shadow.FontFace = Font_new_ret;
            u209.shadow.TextSize = 15;
        end;

        if u209.padding then
            u209.padding.PaddingLeft = UDim.new(0, 0);
            u209.padding.PaddingRight = UDim.new(0, 0);
        end;

        u209.crestWrap.Visible = false;
        u209.corona.Visible = false;

        if u209.sov then
            u209.sov.root.Visible = false;
        end;
    end;

    if v216 and u209.onLayout then
        u209.onLayout();
    end;
end;

function u1.SetText(u217: table, u218: string, p219) -- Line: 1367
    -- upvalues: u6 (copy), measureGlyphs (copy), buildNameplateLetters (copy)
    if u217.mode ~= "nameplate" then
        return;
    end;

    local u220 = u6[u217.tier];
    u217.roleColor = p219;

    if u218 == u217.text and #u217.letters > 0 then
        return;
    end;

    u217.text = u218;

    if not (u217.worn and u220) then
        return;
    end;

    local tier = u220.tier;
    measureGlyphs(tostring(tier) .. ":" .. tostring(u220.nameSize) .. ":" .. u218, u220.font, u220.nameSize, u218, function(p221) -- Line: 1378
        -- upvalues: u217 (copy), tier (copy), u218 (copy), buildNameplateLetters (ref), u220 (copy)
        if not (u217.worn and (u217.tier == tier and u217.text == u218)) then
            return;
        end;

        buildNameplateLetters(u217, u220, p221);
        u217.geometry = nil;

        if u217.onLayout then
            u217.onLayout();
        end;
    end);
end;

function u1.Destroy(p222: table) -- Line: 1386
    -- upvalues: u57 (copy), clearLetters (copy), clearVfx (copy), Font_new_ret (copy)
    u57[p222] = nil;
    p222.worn = false;
    clearLetters(p222);
    clearVfx(p222);

    if p222.mode == "nameplate" then
        if p222.mode == "nameplate" then
            if p222.name then
                p222.name.FontFace = Font_new_ret;
                p222.name.TextSize = 15;
            end;

            if p222.shadow then
                p222.shadow.FontFace = Font_new_ret;
                p222.shadow.TextSize = 15;
            end;

            if p222.padding then
                p222.padding.PaddingLeft = UDim.new(0, 0);
                p222.padding.PaddingRight = UDim.new(0, 0);
            end;

            p222.crestWrap.Visible = false;
            p222.corona.Visible = false;

            if p222.sov then
                p222.sov.root.Visible = false;
            end;
        end;

        p222.crestWrap:Destroy();

        if p222.padding then
            p222.padding:Destroy();
        end;

        if p222.backLayer then
            p222.backLayer:Destroy();
        end;

        if p222.frontLayer then
            p222.frontLayer:Destroy();
        end;
    elseif p222.tag then
        p222.tag:Destroy();
    end;
end;

function u1.AttachPreview(p223: userdata, p224: number, p225: string?, p226: number?, p227: number?) -- Line: 1403
    -- upvalues: u6 (copy), buildCrest (copy), buildPreviewLetters (copy), rebuildVfx (copy), buildSovereign (copy), u57 (copy), u58 (ref), RunService (copy), stepPlate (copy)
    local v228 = u6[p224];

    if not v228 then
        return nil;
    end;

    local v229 = p227 or 12;
    local v230 = p226 or 16;
    local math_round_ret = math.round(v230 * 1.25);
    local math_max_ret = math.max(18, math_round_ret);
    local math_max_ret2 = math.max(math_max_ret + 8, v230 + 12);

    if typeof(p225) ~= "string" or p225 == "" then
        p225 = v228.title;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "DungeonTitleTag";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ClipsDescendants = false;
    Frame.Size = UDim2.new(1, 0, 0, math_max_ret2);
    Frame.ZIndex = v229;
    Frame.Parent = p223;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Container";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ClipsDescendants = false;
    Frame2.AutomaticSize = Enum.AutomaticSize.X;
    Frame2.AnchorPoint = Vector2.new(0, 0.5);
    Frame2.Position = UDim2.new(0, 2, 0.5, 0);
    Frame2.Size = UDim2.fromOffset(0, math_max_ret2);
    Frame2.ZIndex = v229 + 1;
    Frame2.Parent = Frame;
    local v231, v232, v233, v234 = buildCrest(Frame2, math_max_ret, v229 + 2);
    v231.Visible = true;
    v231.Position = UDim2.new(0, 2, 0.5, 0);
    v234.ImageRectOffset = Vector2.new(v228.badgeIndex * 32, 0);
    v232.Visible = v228.tier == 3;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Letters";
    Frame3.BackgroundTransparency = 1;
    Frame3.ClipsDescendants = false;
    Frame3.AnchorPoint = Vector2.new(0, 0.5);
    Frame3.AutomaticSize = Enum.AutomaticSize.X;
    Frame3.Position = UDim2.new(0, math_max_ret + 2 + 5, 0.5, 0);
    Frame3.Size = UDim2.fromOffset(0, math_max_ret2);
    Frame3.ZIndex = v229 + 1;
    Frame3.Parent = Frame2;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 0);
    UIListLayout.Parent = Frame3;
    local u235 = {
        mode = "preview",
        gui = nil,
        content = nil,
        scale = nil,
        holder = Frame3,
        name = nil,
        shadow = nil,
        padding = nil,
        onLayout = nil,
        tag = Frame,
        container = Frame2,
        lettersFolder = Frame3,
        crestWrap = v231,
        corona = v232,
        coronaStroke = v233,
        badge = v234,
        backLayer = nil,
        frontLayer = nil,
        wash = nil,
        letters = {},
        letterSlots = {},
        comets = {},
        sparks = {},
        sov = nil,
        tier = v228.tier,
        worn = true,
        text = p225,
        roleColor = nil,
        textSize = v230,
        baseZ = v229,
        born = os.clock(),
        lastBurstCycle = -1,
        geometry = nil
    };
    buildPreviewLetters(u235, v228, p225);
    rebuildVfx(u235, v228);
    local v236 = v228.tier == 4;

    if v236 and not u235.sov then
        u235.sov = buildSovereign(u235.crestWrap, u235.crestWrap.ZIndex);
    end;

    if u235.sov then
        u235.sov.root.Visible = v236;
    end;

    Frame.AncestryChanged:Connect(function() -- Line: 1504
        -- upvalues: Frame (copy), u57 (ref), u235 (copy)
        if not Frame.Parent then
            u57[u235] = nil;
        end;
    end);
    u57[u235] = true;

    if u58 then
        return u235;
    end;

    u58 = RunService.RenderStepped:Connect(function() -- Line: 1172
        -- upvalues: u57 (ref), stepPlate (ref), u58 (ref)
        local os_clock_ret = os.clock();
        local v237 = false;

        for i in pairs(u57) do
            local v238;

            if i.mode == "nameplate" then
                if i.gui == nil then
                    v238 = false;
                else
                    v238 = i.gui.Parent ~= nil;
                end;
            elseif i.tag == nil then
                v238 = false;
            else
                v238 = i.tag.Parent ~= nil;
            end;

            if v238 then
                v237 = true;

                if i.worn then
                    stepPlate(i, os_clock_ret);
                end;
            else
                u57[i] = nil;
            end;
        end;

        if not v237 and u58 then
            u58:Disconnect();
            u58 = nil;
        end;
    end);

    return u235;
end;

function u1.StyleFor(p239: number) -- Line: 1515
    -- upvalues: u6 (copy)
    return u6[p239];
end;

return u1;