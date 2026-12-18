-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local Workspace = game:GetService("Workspace");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent:WaitForChild("AssetImages"));
local GraphicsSettings = require(script_Parent:WaitForChild("GraphicsSettings"));
local RiftRankConfig = require(script_Parent:WaitForChild("RiftRankConfig"));
local v1 = {
    ATTRIBUTE = RiftRankConfig.ATTR_TITLE,
    LIFT = 14
};
local u2 = AssetImages.Get(RiftRankConfig.RANK_BADGES_SHEET);
local u3 = AssetImages.Get("supporter_titles.png");
local Vector2_new_ret = Vector2.new(84, 0);
local Vector2_new_ret2 = Vector2.new(12, 12);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_new_ret = Color3.new(1, 1, 1);
local u4 = {
    {
        tier = 1,
        key = "rift1",
        title = "Rift Walker",
        ribbon = nil,
        nameSize = 17,
        crestSide = 22,
        emblem = 2,
        inkThickness = 2.2,
        haloThickness = 3.6,
        haloAlpha = 0.42,
        glintEvery = 3.4,
        glintTime = 0.56,
        flowTime = 2.8,
        flowLen = 84,
        waveAmp = 0.65,
        tiltDeg = 0.85,
        flareEvery = 0,
        hasCorona = false,
        font = Font_new_ret,
        inkColor = Color3.fromRGB(10, 20, 40),
        haloColor = Color3.fromRGB(111, 234, 210),
        ribbonBg = Color3.fromRGB(12, 34, 48),
        ribbonStroke = Color3.fromRGB(111, 234, 210),
        ribbonText = Color3.fromRGB(204, 248, 255),
        tops = {
            Color3.fromRGB(232, 252, 255),
            Color3.fromRGB(148, 245, 228),
            Color3.fromRGB(196, 238, 255),
            Color3.fromRGB(128, 232, 255)
        },
        feet = {
            Color3.fromRGB(64, 186, 216),
            Color3.fromRGB(92, 168, 246),
            Color3.fromRGB(54, 198, 186),
            Color3.fromRGB(84, 196, 240)
        },
        washColor = Color3.fromRGB(108, 224, 236),
        sparkColors = { Color3.fromRGB(214, 248, 255), Color3.fromRGB(111, 234, 210) },
        cometColors = {}
    },
    {
        tier = 2,
        key = "rift2",
        title = "Astral Tactician",
        ribbon = nil,
        nameSize = 18,
        crestSide = 24,
        emblem = 4,
        inkThickness = 2.4,
        haloThickness = 4.1,
        haloAlpha = 0.34,
        glintEvery = 2.8,
        glintTime = 0.52,
        flowTime = 2.3,
        flowLen = 74,
        waveAmp = 1.2,
        tiltDeg = 1.5,
        flareEvery = 0,
        hasCorona = true,
        font = Font_new_ret,
        inkColor = Color3.fromRGB(26, 10, 44),
        haloColor = Color3.fromRGB(210, 152, 255),
        ribbonBg = Color3.fromRGB(36, 18, 56),
        ribbonStroke = Color3.fromRGB(255, 194, 104),
        ribbonText = Color3.fromRGB(255, 236, 184),
        tops = {
            Color3.fromRGB(255, 246, 216),
            Color3.fromRGB(255, 206, 128),
            Color3.fromRGB(234, 208, 255),
            Color3.fromRGB(255, 224, 156)
        },
        feet = {
            Color3.fromRGB(255, 142, 92),
            Color3.fromRGB(178, 118, 255),
            Color3.fromRGB(246, 118, 134),
            Color3.fromRGB(152, 132, 255)
        },
        washColor = Color3.fromRGB(216, 144, 255),
        sparkColors = { Color3.fromRGB(255, 224, 132), Color3.fromRGB(204, 158, 255), Color3.fromRGB(255, 154, 139) },
        cometColors = {}
    },
    {
        tier = 3,
        key = "rift3",
        title = "Celestial Sovereign",
        ribbon = "CELESTIAL SOVEREIGN",
        nameSize = 20,
        crestSide = 26,
        emblem = 6,
        inkThickness = 2.5,
        haloThickness = 4.6,
        haloAlpha = 0.28,
        glintEvery = 2.4,
        glintTime = 0.48,
        flowTime = 1.95,
        flowLen = 66,
        waveAmp = 1.75,
        tiltDeg = 2.1,
        flareEvery = 4.8,
        hasCorona = true,
        font = Font_new_ret,
        inkColor = Color3.fromRGB(20, 8, 38),
        haloColor = Color3.fromRGB(255, 216, 112),
        ribbonBg = Color3.fromRGB(24, 18, 52),
        ribbonStroke = Color3.fromRGB(255, 216, 112),
        ribbonText = Color3.fromRGB(255, 246, 206),
        tops = {
            Color3.fromRGB(255, 254, 232),
            Color3.fromRGB(255, 222, 112),
            Color3.fromRGB(174, 242, 255),
            Color3.fromRGB(234, 206, 255)
        },
        feet = {
            Color3.fromRGB(255, 182, 64),
            Color3.fromRGB(116, 204, 255),
            Color3.fromRGB(196, 134, 255),
            Color3.fromRGB(255, 206, 94)
        },
        washColor = Color3.fromRGB(255, 210, 102),
        sparkColors = { Color3.fromRGB(255, 232, 128), Color3.fromRGB(132, 230, 255), Color3.fromRGB(210, 158, 255) },
        cometColors = {
            { Color3.fromRGB(255, 254, 232), Color3.fromRGB(255, 216, 102), Color3.fromRGB(255, 154, 68) },
            { Color3.fromRGB(234, 248, 255), Color3.fromRGB(132, 222, 255), Color3.fromRGB(172, 116, 255) }
        }
    }
};

local function loopColor(p5: table, p6: number) -- Line: 199
    local v7 = p6 % 1 * #p5;
    local math_floor_ret = math.floor(v7);

    return p5[math_floor_ret + 1]:Lerp(p5[(math_floor_ret + 1) % #p5 + 1], v7 - math_floor_ret);
end;

local function rampColor(p8: table, p9: number) -- Line: 205
    local v10 = math.clamp(p9, 0, 1) * (#p8 - 1);
    local math_floor_ret = math.floor(v10);
    local math_min_ret = math.min(#p8 - 2, math_floor_ret);

    return p8[math_min_ret + 1]:Lerp(p8[math_min_ret + 2], v10 - math_min_ret);
end;

local function letterGradient(p11: table, p12: number, p13: number, p14: number, p15: number) -- Line: 211
    -- upvalues: Color3_new_ret (copy)
    local v16 = p13 / p11.flowTime - p12 / p11.flowLen;
    local tops = p11.tops;
    local v17 = v16 % 1 * #tops;
    local math_floor_ret = math.floor(v17);
    local v18 = tops[math_floor_ret + 1]:Lerp(tops[(math_floor_ret + 1) % #tops + 1], v17 - math_floor_ret);
    local feet = p11.feet;
    local v19 = (v16 + 0.25) % 1 * #feet;
    local math_floor_ret2 = math.floor(v19);
    local v20 = feet[math_floor_ret2 + 1]:Lerp(feet[(math_floor_ret2 + 1) % #feet + 1], v19 - math_floor_ret2);

    if p15 > 0 then
        v18 = v18:Lerp(Color3_new_ret, (math.min(1, p15 * 0.65)));
        v20 = v20:Lerp(Color3.fromRGB(255, 232, 148), (math.min(1, p15 * 0.55)));
    end;

    if p14 > 0 then
        v18 = v18:Lerp(Color3_new_ret, p14);
        v20 = v20:Lerp(Color3.fromRGB(236, 250, 255), p14 * 0.85);
    end;

    local v21 = v18:Lerp(v20, 0.46);

    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v18),
        ColorSequenceKeypoint.new(0.28, v18),
        ColorSequenceKeypoint.new(0.54, v21),
        ColorSequenceKeypoint.new(0.78, v20),
        ColorSequenceKeypoint.new(1, v20)
    });
end;

local function flareEnvelope(p22: number) -- Line: 233
    if p22 >= 0.28 then
        return p22 < 0.72 and 1 or (p22 >= 1.45 and 0 or 1 - (p22 - 0.72) / 0.73);
    end;

    local v23 = p22 / 0.28;

    return v23 * v23 * (3 - v23 * 2);
end;

local function makeGlow(p24: userdata, p25, p26: number) -- Line: 245
    -- upvalues: u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u3;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = p25;
    ImageLabel.ZIndex = p26;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p24;

    return ImageLabel;
end;

local function makeStarDot(p27: userdata, p28: number, p29, p30: number) -- Line: 259
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(p28, p28);
    Frame.BackgroundColor3 = p29;
    Frame.BorderSizePixel = 0;
    Frame.Rotation = 45;
    Frame.ZIndex = p30;
    Frame.Visible = false;
    Frame.Parent = p27;

    return Frame;
end;

local u31 = {};
local u32 = {};
local u33 = {};

local function measureGlyphs(u34: string, u35: userdata, u36: number, u37: string, p38: function) -- Line: 277
    -- upvalues: u31 (copy), u33 (copy), TextService (copy), u32 (copy)
    local v39 = u31[u34];

    if v39 then
        p38(v39);

        return;
    end;

    local v40 = u33[u34];

    if v40 then
        table.insert(v40, p38);

        return;
    end;

    u33[u34] = { p38 };
    task.spawn(function() -- Line: 289
        -- upvalues: u35 (copy), u36 (copy), TextService (ref), u37 (copy), u32 (ref), u33 (ref), u34 (copy), u31 (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Font = u35;
        GetTextBoundsParams.Size = u36;
        GetTextBoundsParams.Width = 4000;

        local function width(p41: string) -- Line: 294
            -- upvalues: GetTextBoundsParams (copy), TextService (ref)
            GetTextBoundsParams.Text = p41;
            local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

            if success and result then
                return result.X;
            end;

            return nil;
        end;

        local v42 = tostring(u35.Family) .. ":" .. tostring(u35.Weight.Value) .. ":" .. tostring(u36) .. ":";
        local v43 = "";
        local v44 = {};
        local v45 = false;

        for _, v in utf8.codes(u37) do
            local utf8_char_ret = utf8.char(v);
            v43 = v43 .. utf8_char_ret;

            if utf8_char_ret ~= " " then
                local v46 = v42 .. utf8_char_ret;
                local v47 = u32[v46];

                if not v47 then
                    GetTextBoundsParams.Text = utf8_char_ret;
                    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

                    if success and result then
                        v47 = result.X;
                    else
                        v47 = nil;
                    end;
                end;

                GetTextBoundsParams.Text = v43;
                local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
                local v48;

                if success and result then
                    v48 = result.X;
                else
                    v48 = nil;
                end;

                if not (v47 and v48) then
                    v45 = true;
                    break;
                end;

                u32[v46] = v47;
                local v49 = {
                    char = utf8_char_ret,
                    x = math.floor(v48 - v47 + 0.5)
                };
                table.insert(v44, v49);
            end;
        end;

        local v50 = u33[u34];
        u33[u34] = nil;

        if v45 or not v50 then
            return;
        end;

        u31[u34] = v44;

        for _, v in ipairs(v50) do
            v(v44);
        end;
    end);
end;

local u51 = {};
local u52 = nil;

local function buildCrest(p53: userdata, p54: number, p55: number) -- Line: 380
    -- upvalues: u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), u2 (copy), RiftRankConfig (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "RiftCrest";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0, 0.5);
    Frame.Size = UDim2.fromOffset(p54, p54);
    Frame.ZIndex = p55;
    Frame.Visible = false;
    Frame.Parent = p53;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Corona";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1.45, 1.45);
    ImageLabel.Image = u3;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = Color3.fromRGB(255, 216, 112);
    ImageLabel.ImageTransparency = 0.25;
    ImageLabel.ZIndex = p55;
    ImageLabel.Visible = false;
    ImageLabel.Parent = Frame;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Badge";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel2.Size = UDim2.fromScale(1, 1);
    ImageLabel2.Image = u2;
    local v56, v57 = RiftRankConfig.BadgeRect(2);
    ImageLabel2.ImageRectOffset = v56;
    ImageLabel2.ImageRectSize = v57;
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = p55 + 1;
    ImageLabel2.Parent = Frame;

    return Frame, ImageLabel, ImageLabel2;
end;

local function buildRibbon(p58: userdata, p59: number) -- Line: 422
    -- upvalues: Font_new_ret2 (copy), Color3_new_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "RiftRibbon";
    Frame.AnchorPoint = Vector2.new(0.5, 0);
    Frame.Position = UDim2.new(0.5, 0, 0.5, 13);
    Frame.AutomaticSize = Enum.AutomaticSize.X;
    Frame.Size = UDim2.fromOffset(0, 13);
    Frame.BackgroundColor3 = Color3.fromRGB(24, 18, 52);
    Frame.BackgroundTransparency = 0.12;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p59;
    Frame.Visible = false;
    Frame.Parent = p58;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 1.2;
    UIStroke.Color = Color3.fromRGB(255, 216, 112);
    UIStroke.Transparency = 0.2;
    UIStroke.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 6);
    UIPadding.PaddingRight = UDim.new(0, 6);
    UIPadding.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.new(0, 0, 1, 0);
    TextLabel.FontFace = Font_new_ret2;
    TextLabel.TextSize = 9;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.Text = "CELESTIAL SOVEREIGN";
    TextLabel.ZIndex = p59 + 1;
    TextLabel.Parent = Frame;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3.fromRGB(14, 8, 28);
    UIStroke2.Thickness = 1.1;
    UIStroke2.Transparency = 0.14;
    UIStroke2.Parent = TextLabel;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 250, 224)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 216, 112)), ColorSequenceKeypoint.new(1, Color3.fromRGB(196, 158, 255)) });
    UIGradient.Parent = TextLabel;

    return Frame, UIStroke, TextLabel, UIGradient;
end;

local function clearLetters(p60: table) -- Line: 477
    for _, v in ipairs(p60.letters) do
        if v.slot then
            v.slot:Destroy();
        else
            v.halo:Destroy();
            v.label:Destroy();
        end;
    end;

    table.clear(p60.letters);
end;

local function clearVfx(p61: table) -- Line: 489
    for _, v in ipairs(p61.comets) do
        v.frame:Destroy();
    end;

    table.clear(p61.comets);

    for _, v in ipairs(p61.sparks) do
        v.frame:Destroy();
    end;

    table.clear(p61.sparks);
end;

local function rebuildVfx(p62: table, p63: table) -- Line: 496
    -- upvalues: clearVfx (copy), makeStarDot (copy)
    clearVfx(p62);
    local v64 = p62.frontLayer or (p62.container or p62.holder);
    local v65;

    if p62.mode == "preview" then
        v65 = p63.tier == 3 and 7 or (p63.tier == 2 and 5 or 4);
    else
        v65 = p63.tier == 3 and 12 or (p63.tier == 2 and 8 or 6);
    end;

    for i = 1, v65 do
        local v66;

        if p63.tier == 3 then
            v66 = i % 2 == 0 and 3 or 4;
        else
            v66 = i % 2 == 0 and 2.5 or 3.5;
        end;

        local v67 = makeStarDot(v64, v66, p63.sparkColors[(i - 1) % #p63.sparkColors + 1], p62.baseZ + 4);
        local sparks = p62.sparks;
        local v68 = {
            frame = v67,
            phase = (i - 1) / math.max(1, v65) * 3.141592653589793 * 2,
            speed = i % 3 * 0.26 + 0.8 + (p63.tier - 1) * 0.22,
            baseSize = v66
        };
        table.insert(sparks, v68);
        local _ = i;
    end;

    if p62.mode == "nameplate" and (p62.content and #p63.cometColors > 0) then
        for i, v in ipairs(p63.cometColors) do
            local v69 = i;
            local v70 = v;

            for i2 = 0, 11 do
                local v71 = i2 / 11;
                local math_round_ret = math.round(4.6 - v71 * 2.6);
                local math_max_ret = math.max(2, math_round_ret);
                local content = p62.content;
                local v72 = math.clamp(v71, 0, 1) * (#v70 - 1);
                local math_floor_ret = math.floor(v72);
                local math_min_ret = math.min(#v70 - 2, math_floor_ret);
                local v73 = makeStarDot(content, math_max_ret, v70[math_min_ret + 1]:Lerp(v70[math_min_ret + 2], v72 - math_min_ret), 0);
                table.insert(p62.comets, {
                    frame = v73,
                    u = v71,
                    baseSize = math_max_ret,
                    cometIndex = v69
                });
                local _ = i2;
            end;
        end;
    end;

    if p62.wash then
        p62.wash.ImageColor3 = p63.washColor;
    end;
end;

local function buildNameplateLetters(p74: table, p75: table, p76: table) -- Line: 528
    -- upvalues: clearLetters (copy), Color3_new_ret (copy), letterGradient (copy)
    clearLetters(p74);
    local baseZ = p74.baseZ;
    local math_max_ret = math.max(24, p75.nameSize + 8);
    local v77 = p74.roleColor or p75.haloColor;

    for i, v in ipairs(p76) do
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "RHalo" .. tostring(i);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.AnchorPoint = Vector2.new(0, 0.5);
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.Size = UDim2.fromOffset(0, math_max_ret);
        TextLabel.Position = UDim2.new(0, v.x, 0.5, 0);
        TextLabel.FontFace = p75.font;
        TextLabel.TextSize = p75.nameSize;
        TextLabel.Text = v.char;
        TextLabel.TextColor3 = v77;
        TextLabel.ZIndex = baseZ + 1;
        TextLabel.Parent = p74.holder;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = v77;
        UIStroke.Thickness = p75.haloThickness;
        UIStroke.Transparency = p75.haloAlpha;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Parent = TextLabel;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "RChar" .. tostring(i);
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.AnchorPoint = Vector2.new(0, 0.5);
        TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel2.Size = UDim2.fromOffset(0, math_max_ret);
        TextLabel2.Position = UDim2.new(0, v.x, 0.5, 0);
        TextLabel2.FontFace = p75.font;
        TextLabel2.TextSize = p75.nameSize;
        TextLabel2.Text = v.char;
        TextLabel2.TextColor3 = Color3_new_ret;
        TextLabel2.ZIndex = baseZ + 3;
        TextLabel2.Parent = p74.holder;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = p75.inkColor;
        UIStroke2.Thickness = p75.inkThickness;
        UIStroke2.Transparency = 0.04;
        UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke2.Parent = TextLabel2;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 90;
        UIGradient.Color = letterGradient(p75, v.x, 0, 0, 0);
        UIGradient.Parent = TextLabel2;
        table.insert(p74.letters, {
            slot = nil,
            halo = TextLabel,
            haloStroke = UIStroke,
            label = TextLabel2,
            gradient = UIGradient,
            inkStroke = UIStroke2,
            x = v.x,
            index = i
        });
    end;
end;

local function buildPreviewLetters(p78: table, p79: table, p80: string) -- Line: 594
    -- upvalues: clearLetters (copy), Color3_new_ret (copy), letterGradient (copy)
    clearLetters(p78);
    local lettersFolder = p78.lettersFolder;

    if not lettersFolder then
        return;
    end;

    local baseZ = p78.baseZ;
    local textSize = p78.textSize;
    local math_max_ret = math.max(textSize + 8, p78.crestWrap.Size.Y.Offset + 4);
    lettersFolder.Size = UDim2.fromOffset(0, math_max_ret);
    local v81 = 0;
    local v82 = 0;

    for _, v in utf8.codes(p80) do
        v81 = v81 + 1;
        local utf8_char_ret = utf8.char(v);
        local Frame = Instance.new("Frame");
        Frame.Name = "Slot" .. tostring(v81);
        Frame.LayoutOrder = v81;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ClipsDescendants = false;
        Frame.ZIndex = baseZ + 1;
        Frame.Parent = lettersFolder;

        if utf8_char_ret == " " then
            local math_round_ret = math.round(textSize * 0.34);
            local math_max_ret2 = math.max(5, math_round_ret);
            Frame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret);
            v82 = v82 + math_max_ret2;
        else
            Frame.AutomaticSize = Enum.AutomaticSize.X;
            Frame.Size = UDim2.fromOffset(0, math_max_ret);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Sizer";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.AutomaticSize = Enum.AutomaticSize.X;
            TextLabel.Size = UDim2.fromOffset(0, math_max_ret);
            TextLabel.FontFace = p79.font;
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
            TextLabel2.FontFace = p79.font;
            TextLabel2.TextSize = textSize;
            TextLabel2.Text = utf8_char_ret;
            TextLabel2.TextColor3 = p79.haloColor;
            TextLabel2.ZIndex = baseZ + 1;
            TextLabel2.Parent = Frame;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = p79.haloColor;
            UIStroke.Thickness = p79.haloThickness * 0.85;
            UIStroke.Transparency = p79.haloAlpha;
            UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke.Parent = TextLabel2;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Char";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
            TextLabel3.Position = UDim2.new(0.5, 0, 0.5, 0);
            TextLabel3.Size = UDim2.new(1, 8, 1, 0);
            TextLabel3.FontFace = p79.font;
            TextLabel3.TextSize = textSize;
            TextLabel3.Text = utf8_char_ret;
            TextLabel3.TextColor3 = Color3_new_ret;
            TextLabel3.ZIndex = baseZ + 2;
            TextLabel3.Parent = Frame;
            local UIStroke2 = Instance.new("UIStroke");
            UIStroke2.Color = p79.inkColor;
            UIStroke2.Thickness = p79.inkThickness;
            UIStroke2.Transparency = 0.04;
            UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke2.Parent = TextLabel3;
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Rotation = 90;
            UIGradient.Color = letterGradient(p79, v82, 0, 0, 0);
            UIGradient.Parent = TextLabel3;
            table.insert(p78.letters, {
                slot = Frame,
                halo = TextLabel2,
                haloStroke = UIStroke,
                label = TextLabel3,
                gradient = UIGradient,
                inkStroke = UIStroke2,
                x = v82,
                index = v81
            });
            v82 = v82 + math.round(textSize * 0.58);
        end;
    end;
end;

local function measureNameplateGeometry(p83: table) -- Line: 697
    -- upvalues: u4 (copy)
    if not (p83.content and p83.scale) then
        return nil;
    end;

    local AbsolutePosition = p83.content.AbsolutePosition;
    local math_max_ret = math.max(p83.scale.Scale, 0.01);
    local v84 = (p83.holder.AbsolutePosition - AbsolutePosition) / math_max_ret;
    local v85 = p83.holder.AbsoluteSize / math_max_ret;
    local v86 = not p83.padding and 0 or p83.padding.PaddingRight.Offset;
    local v87 = u4[p83.tier];
    local v88 = v84.X + math.max(0, (not p83.padding and 0 or p83.padding.PaddingLeft.Offset) - (not v87 and 0 or v87.crestSide + 5));
    local v89 = v84.X + v85.X - v86;
    local v90 = {
        cx = (v88 + v89) / 2,
        cy = v84.Y + v85.Y / 2,
        rx = math.max(38, (v89 - v88) / 2 + 12),
        ry = v87 and v87.tier == 3 and 15 or 11,
        left = v88,
        right = v89
    };
    p83.geometry = v90;

    return v90;
end;

local function stepPlate(p91: table, p92: number) -- Line: 724
    -- upvalues: u4 (copy), GraphicsSettings (copy), Workspace (copy), GuiService (copy), letterGradient (copy), Color3_new_ret (copy), measureNameplateGeometry (copy)
    local v93 = u4[p91.tier];

    if not (v93 and p91.worn) then
        return;
    end;

    local v94 = true;

    if p91.mode == "nameplate" then
        local gui = p91.gui;

        if not (gui and (gui.Parent and (gui.Enabled and not GraphicsSettings.CrowdLite(gui)))) then
            return;
        end;

        local CurrentCamera = Workspace.CurrentCamera;

        if CurrentCamera and (gui.Adornee and gui.Adornee:IsA("BasePart")) then
            local Magnitude = (gui.Adornee.Position - CurrentCamera.CFrame.Position).Magnitude;

            if Magnitude > 115 then
                return;
            end;

            v94 = Magnitude <= 68;
        end;

        if GraphicsSettings.Tier() == "Low" then
            v94 = false;
        end;
    end;

    local v95 = p92 - p91.born;
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v96;

    if v93.flareEvery > 0 and not ReducedMotionEnabled then
        local v97 = v95 % v93.flareEvery;

        if v97 < 0.28 then
            local v98 = v97 / 0.28;
            v96 = v98 * v98 * (3 - v98 * 2);
        else
            v96 = v97 < 0.72 and 1 or (v97 >= 1.45 and 0 or 1 - (v97 - 0.72) / 0.73);
        end;
    else
        v96 = 0;
    end;

    local v99 = -9999;
    local math_max_ret = math.max(60, #p91.letters * (p91.textSize * 0.6));

    if not ReducedMotionEnabled then
        local v100 = v95 % v93.glintEvery;

        if v100 < v93.glintTime then
            v99 = v100 / v93.glintTime * (math_max_ret + 40) - 20;
        elseif v96 > 0.15 then
            local v101 = v95 % v93.flareEvery / 0.85;

            if v101 <= 1 then
                v99 = v101 * (math_max_ret + 50) - 20;
            end;
        end;
    end;

    if ReducedMotionEnabled then
        p91.crestWrap.Rotation = 0;
        p91.badge.Size = UDim2.fromScale(1, 1);

        if p91.corona.Visible then
            p91.corona.Rotation = 0;
            p91.corona.Size = UDim2.fromScale(1.38, 1.38);
            p91.corona.ImageTransparency = 0.32;
        end;
    else
        local v102 = math.sin(v95 * (v93.tier == 3 and 3 or (v93.tier == 2 and 2.3 or 1.8))) * 0.07 + 1 + v96 * 0.14;
        p91.badge.Size = UDim2.fromScale(v102, v102);
        p91.crestWrap.Rotation = math.sin(v95 * 1.9) * (v93.tier == 3 and 4.8 or (v93.tier == 2 and 3 or 1.8));

        if p91.corona.Visible then
            p91.corona.Rotation = v95 * (v96 * 95 + 42) % 360;
            local v103 = math.sin(v95 * 2.8) * 0.14 + 1.34 + v96 * 0.32;
            p91.corona.Size = UDim2.fromScale(v103, v103);
            local corona = p91.corona;
            local v104 = 0.32 - v96 * 0.22 + math.sin(v95 * 3.1) * 0.14;
            corona.ImageTransparency = math.clamp(v104, 0.05, 0.72);
        end;
    end;

    local v105 = p91.roleColor or v93.haloColor;

    for _, v in ipairs(p91.letters) do
        local v106 = 0;

        if not ReducedMotionEnabled then
            local math_abs_ret = math.abs(v.x - v99);

            if math_abs_ret < 24 then
                v106 = (1 - math_abs_ret / 24) ^ 2;
            end;
        end;

        v.gradient.Color = letterGradient(v93, v.x, ReducedMotionEnabled and 0 or v95, v106, v96);
        local haloStroke = v.haloStroke;
        local v107;

        if v96 > 0.2 then
            v107 = v105:Lerp(Color3_new_ret, v96 * 0.45);
        else
            v107 = v105;
        end;

        haloStroke.Color = v107;
        v.haloStroke.Transparency = math.clamp(v93.haloAlpha - v106 * 0.25 - v96 * 0.22, 0.06, 0.8);
        local v108, v109;

        if ReducedMotionEnabled then
            v108 = 0;
            v109 = 0;
        else
            local v110 = v95 * (v93.tier == 3 and 2.9 or (v93.tier == 2 and 2.3 or 1.9)) - v.index * 0.4;
            v108 = math.sin(v110) * v93.waveAmp - v106 * (v93.tier == 3 and 2 or 1.1) - v96 * 1.2;
            v109 = math.cos(v110 * 0.82) * v93.tiltDeg;
        end;

        if v.slot then
            v.label.Position = UDim2.new(0.5, 0, 0.5, v108);
            v.halo.Position = UDim2.new(0.5, 0, 0.5, v108);
            v.label.Rotation = v109;
            v.halo.Rotation = v109;
        else
            v.label.Position = UDim2.new(0, v.x, 0.5, v108);
            v.halo.Position = UDim2.new(0, v.x, 0.5, v108);
            v.label.Rotation = v109;
            v.halo.Rotation = v109;
        end;
    end;

    if p91.ribbon and (p91.ribbon.Visible and (p91.ribbonGrad and not ReducedMotionEnabled)) then
        p91.ribbonGrad.Offset = Vector2.new(math.sin(v95 * 2.1) * 0.35, 0);
    end;

    if p91.mode ~= "nameplate" then
        local container = p91.container;

        if container then
            local math_max_ret2 = math.max(80, container.AbsoluteSize.X);
            local math_max_ret3 = math.max(28, container.AbsoluteSize.Y);

            for _, v in ipairs(p91.sparks) do
                if ReducedMotionEnabled then
                    v.frame.Visible = false;
                else
                    local v111 = (v95 * v.speed * 0.4 + v.phase / 6.283185307179586) % 1;
                    local v112 = v.phase / 6.283185307179586 * math_max_ret2 + math.sin(v95 * 2.1 + v.phase) * 4;
                    v.frame.Visible = true;
                    v.frame.Position = UDim2.fromOffset(math.round(v112), (math.round(math_max_ret3 * 0.85 - v111 * (math_max_ret3 * 0.8))));
                    local frame = v.frame;
                    local v113 = 1 - math.sin(v111 * 3.141592653589793) * 0.92;
                    frame.BackgroundTransparency = math.clamp(v113, 0.05, 0.98);
                end;
            end;
        end;

        return;
    end;

    local v114 = p91.geometry or measureNameplateGeometry(p91);

    if not v114 then
        return;
    end;

    if p91.wash then
        p91.wash.Visible = v94;

        if v94 then
            p91.wash.Position = UDim2.fromOffset(v114.cx, v114.cy);
            p91.wash.Size = UDim2.fromOffset(v114.right - v114.left + 34, v96 * 8 + 34);
            local wash = p91.wash;
            local v115 = 0.76 - v96 * 0.24 - math.sin(v95 * 2.4) * 0.06;
            wash.ImageTransparency = math.clamp(v115, 0.36, 0.9);
        end;
    end;

    for _, v in ipairs(p91.comets) do
        if v94 and not ReducedMotionEnabled then
            local v116 = v95 * 2.5 + (v.cometIndex - 1) * 3.141592653589793 - v.u * 1.15;
            local v117 = v114.cx + math.cos(v116) * v114.rx;
            local v118 = v114.cy + math.sin(v116) * v114.ry;
            local math_sin_ret = math.sin(v116);
            v.frame.Visible = true;
            v.frame.ZIndex = math_sin_ret < 0 and 0 or p91.baseZ + 5;
            v.frame.Position = UDim2.fromOffset(math.round(v117), (math.round(v118)));
            local math_max_ret2 = math.max(1.5, v.baseSize * ((math_sin_ret + 1) * 0.5 * 0.38 + 0.72));
            v.frame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret2);
            v.frame.BackgroundTransparency = math.clamp(v.u * 0.82 + (math_sin_ret < 0 and 0.22 or 0), 0, 0.95);
        else
            v.frame.Visible = false;
        end;
    end;

    for _, v in ipairs(p91.sparks) do
        if v94 and not ReducedMotionEnabled then
            local v119 = (v95 * v.speed * 0.4 + v.phase / 6.283185307179586) % 1;
            local v120 = v114.left + v.phase * 37.3 % math.max(18, v114.right - v114.left) + math.sin(v95 * 2.3 + v.phase) * 5;
            local v121 = v114.cy + 10 - v119 * 30;
            v.frame.Visible = true;
            v.frame.Position = UDim2.fromOffset(math.round(v120), (math.round(v121)));
            local frame = v.frame;
            local v122 = 1 - math.sin(v119 * 3.141592653589793) * 0.92;
            frame.BackgroundTransparency = math.clamp(v122, 0.05, 0.98);
        else
            v.frame.Visible = false;
        end;
    end;
end;

local function ensureStepper() -- Line: 882
    -- upvalues: u52 (ref), RunService (copy), u51 (copy), stepPlate (copy)
    if u52 or not RunService:IsClient() then
        return;
    end;

    u52 = RunService.RenderStepped:Connect(function() -- Line: 884
        -- upvalues: u51 (ref), stepPlate (ref), u52 (ref)
        local os_clock_ret = os.clock();

        for i in pairs(u51) do
            if i.mode == "preview" and not (i.container and i.container.Parent) then
                u51[i] = nil;
            else
                stepPlate(i, os_clock_ret);
            end;
        end;

        if next(u51) == nil and u52 then
            u52:Disconnect();
            u52 = nil;
        end;
    end);
end;

local function applyCrestStyle(p123: table, p124: table) -- Line: 900
    -- upvalues: RiftRankConfig (copy)
    p123.crestWrap.Size = UDim2.fromOffset(p124.crestSide, p124.crestSide);
    local v125, v126 = RiftRankConfig.BadgeRect(p124.emblem);
    p123.badge.ImageRectOffset = v125;
    p123.badge.ImageRectSize = v126;
    p123.corona.Visible = p124.hasCorona;
    p123.corona.ImageColor3 = p124.haloColor;
end;

local function applyRibbonStyle(p127: table, p128: table) -- Line: 909
    if not (p127.ribbon and (p127.ribbonStroke and (p127.ribbonLabel and p127.ribbonGrad))) then
        return;
    end;

    if p128.ribbon then
        p127.ribbon.BackgroundColor3 = p128.ribbonBg;
        p127.ribbonStroke.Color = p128.ribbonStroke;
        p127.ribbonLabel.Text = p128.ribbon;
        p127.ribbonGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p128.tops[1]), ColorSequenceKeypoint.new(0.55, p128.haloColor), ColorSequenceKeypoint.new(1, p128.feet[3] or p128.ribbonText) });
    end;
end;

function v1.new(p129: userdata, p130: userdata, p131: userdata, p132: userdata, p133: userdata, p134: userdata, p135: userdata, p136: function) -- Line: 923
    -- upvalues: u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), buildCrest (copy), buildRibbon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "RiftBack";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 0;
    Frame.Visible = false;
    Frame.Parent = p130;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "RiftFront";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 7;
    Frame2.Visible = false;
    Frame2.Parent = p130;
    local Color3_fromRGB_ret = Color3.fromRGB(111, 234, 210);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u3;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = Color3_fromRGB_ret;
    ImageLabel.ZIndex = 1;
    ImageLabel.Visible = false;
    ImageLabel.Parent = Frame;
    local v137, v138, v139 = buildCrest(p133, 24, 3);
    v137.Position = UDim2.new(0, -29, 0.5, 0);
    local v140, v141, v142, v143 = buildRibbon(p130, 6);
    local RiftPad = p133:FindFirstChild("RiftPad");

    if not RiftPad then
        RiftPad = Instance.new("UIPadding");
        RiftPad.Name = "RiftPad";
        RiftPad.Parent = p133;
    end;

    local u144 = {
        mode = "nameplate",
        tier = 0,
        worn = false,
        text = "",
        roleColor = nil,
        textSize = 18,
        baseZ = 2,
        geometry = nil,
        gui = p129,
        content = p130,
        scale = p131,
        holder = p133,
        name = p134,
        shadow = p135,
        padding = RiftPad,
        onLayout = p136,
        crestWrap = v137,
        corona = v138,
        badge = v139,
        ribbon = v140,
        ribbonStroke = v141,
        ribbonLabel = v142,
        ribbonGrad = v143,
        backLayer = Frame,
        frontLayer = Frame2,
        wash = ImageLabel,
        letters = {},
        comets = {},
        sparks = {},
        born = os.clock()
    };

    local function remeasure() -- Line: 996
        -- upvalues: u144 (copy)
        u144.geometry = nil;
    end;

    p133:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    p132:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);

    return u144;
end;

function v1.Active(p145: table) -- Line: 1002
    local worn = p145.worn;

    if worn then
        if p145.tier > 0 then
            worn = #p145.letters > 0;
        else
            worn = false;
        end;
    end;

    return worn;
end;

function v1.HasRibbon(p146: table) -- Line: 1006
    -- upvalues: u4 (copy)
    local v147 = u4[p146.tier];
    local worn = p146.worn;

    if worn then
        if v147 == nil then
            worn = false;
        else
            worn = v147.ribbon ~= nil;
        end;
    end;

    return worn;
end;

function v1.PlaceRibbon(p148: table, p149: boolean, p150: boolean, p151: boolean?) -- Line: 1011
    if not p148.ribbon then
        return;
    end;

    p148.ribbon.Position = UDim2.new(0.5, 0, 0.5, (p149 and 14 or 0) + 13 + (p150 and 14 or 0) + (p151 and 14 or 0));
end;

function v1.Set(p152: table, p153: number) -- Line: 1017
    -- upvalues: u51 (copy), clearLetters (copy), clearVfx (copy), Font_new_ret (copy), u4 (copy), RiftRankConfig (copy), applyRibbonStyle (copy), rebuildVfx (copy), u52 (ref), RunService (copy), stepPlate (copy)
    local v154 = p153 ~= 1 and (p153 ~= 2 and p153 ~= 3) and 0 or p153;

    if p152.tier == v154 and p152.worn == (v154 > 0) then
        return;
    end;

    p152.tier = v154;
    p152.worn = v154 > 0;
    p152.geometry = nil;

    if not p152.worn then
        u51[p152] = nil;
        clearLetters(p152);
        clearVfx(p152);
        p152.crestWrap.Visible = false;

        if p152.ribbon then
            p152.ribbon.Visible = false;
        end;

        if p152.backLayer then
            p152.backLayer.Visible = false;
        end;

        if p152.frontLayer then
            p152.frontLayer.Visible = false;
        end;

        if p152.padding then
            p152.padding.PaddingLeft = UDim.new(0, 0);
            p152.padding.PaddingRight = UDim.new(0, 0);
        end;

        if p152.name then
            p152.name.FontFace = Font_new_ret;
            p152.name.TextSize = 15;
        end;

        if p152.shadow then
            p152.shadow.FontFace = Font_new_ret;
            p152.shadow.TextSize = 15;
        end;

        return;
    end;

    local v155 = u4[v154];
    p152.born = os.clock();
    p152.textSize = v155.nameSize;
    p152.crestWrap.Size = UDim2.fromOffset(v155.crestSide, v155.crestSide);
    local v156, v157 = RiftRankConfig.BadgeRect(v155.emblem);
    p152.badge.ImageRectOffset = v156;
    p152.badge.ImageRectSize = v157;
    p152.corona.Visible = v155.hasCorona;
    p152.corona.ImageColor3 = v155.haloColor;
    applyRibbonStyle(p152, v155);
    p152.crestWrap.Position = UDim2.new(0, -(v155.crestSide + 5), 0.5, 0);
    p152.crestWrap.Visible = true;

    if p152.ribbon then
        p152.ribbon.Visible = v155.ribbon ~= nil;
    end;

    if p152.backLayer then
        p152.backLayer.Visible = true;
    end;

    if p152.frontLayer then
        p152.frontLayer.Visible = true;
    end;

    if p152.padding then
        p152.padding.PaddingLeft = UDim.new(0, v155.crestSide + 5 + 12);
        p152.padding.PaddingRight = UDim.new(0, 12);
    end;

    if p152.name then
        p152.name.FontFace = v155.font;
        p152.name.TextSize = v155.nameSize;
    end;

    if p152.shadow then
        p152.shadow.FontFace = v155.font;
        p152.shadow.TextSize = v155.nameSize;
    end;

    rebuildVfx(p152, v155);
    u51[p152] = true;

    if not u52 then
        if not RunService:IsClient() then
            return;
        end;

        u52 = RunService.RenderStepped:Connect(function() -- Line: 884
            -- upvalues: u51 (ref), stepPlate (ref), u52 (ref)
            local os_clock_ret = os.clock();

            for i in pairs(u51) do
                if i.mode == "preview" and not (i.container and i.container.Parent) then
                    u51[i] = nil;
                else
                    stepPlate(i, os_clock_ret);
                end;
            end;

            if next(u51) == nil and u52 then
                u52:Disconnect();
                u52 = nil;
            end;
        end);
    end;
end;

function v1.SetText(u158: table, u159: string, p160) -- Line: 1074
    -- upvalues: u4 (copy), measureGlyphs (copy), buildNameplateLetters (copy)
    if not u158.worn or u158.tier == 0 then
        return;
    end;

    local u161 = u4[u158.tier];

    if not u161 then
        return;
    end;

    if u158.text == u159 and (u158.roleColor == p160 and #u158.letters > 0) then
        return;
    end;

    u158.text = u159;
    u158.roleColor = p160;
    u158.geometry = nil;
    local v162 = "rift:" .. tostring(u161.tier) .. ":" .. tostring(u161.nameSize) .. ":" .. u159;
    local tier = u158.tier;
    measureGlyphs(v162, u161.font, u161.nameSize, u159, function(p163) -- Line: 1084
        -- upvalues: u158 (copy), tier (copy), u159 (copy), buildNameplateLetters (ref), u161 (copy)
        if not (u158.worn and (u158.tier == tier and u158.text == u159)) then
            return;
        end;

        buildNameplateLetters(u158, u161, p163);

        if u158.onLayout then
            u158.onLayout();
        end;
    end);
end;

function v1.AttachPreview(p164: userdata, p165: number, p166: string, p167: number?, p168: number?, p169: boolean?, p170: boolean?) -- Line: 1092
    -- upvalues: u4 (copy), buildCrest (copy), RiftRankConfig (copy), buildRibbon (copy), applyRibbonStyle (copy), buildPreviewLetters (copy), rebuildVfx (copy), u51 (copy), u52 (ref), RunService (copy), stepPlate (copy)
    local v171 = u4[p165];

    if not v171 then
        return nil;
    end;

    local v172 = p167 or (p165 == 3 and 18 or 16);
    local math_round_ret = math.round(v172 * 1.35);
    local math_max_ret = math.max(20, math_round_ret);

    if typeof(p168) ~= "number" then
        p168 = (p164.ZIndex or 5) + 1;
    end;

    local v173 = p169 == true;

    if p170 == nil then
        p170 = v171.ribbon ~= nil;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "RiftTitlePreview";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ClipsDescendants = v173;
    Frame.ZIndex = p168;
    Frame.Parent = p164;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Stack";
    Frame2.BackgroundTransparency = 1;
    Frame2.AnchorPoint = Vector2.new(v173 and 0 or 0.5, 0.5);
    Frame2.Position = UDim2.fromScale(v173 and 0 or 0.5, 0.5);
    Frame2.AutomaticSize = Enum.AutomaticSize.XY;
    Frame2.ZIndex = p168 + 1;
    Frame2.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    local v174;

    if v173 then
        v174 = Enum.HorizontalAlignment.Left;
    else
        v174 = Enum.HorizontalAlignment.Center;
    end;

    UIListLayout.HorizontalAlignment = v174;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 3);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Row";
    Frame3.LayoutOrder = 1;
    Frame3.BackgroundTransparency = 1;
    Frame3.AutomaticSize = Enum.AutomaticSize.XY;
    Frame3.ZIndex = p168 + 1;
    Frame3.Parent = Frame2;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
    local v175;

    if v173 then
        v175 = Enum.HorizontalAlignment.Left;
    else
        v175 = Enum.HorizontalAlignment.Center;
    end;

    UIListLayout2.HorizontalAlignment = v175;
    UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout2.Padding = UDim.new(0, 6);
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Parent = Frame3;
    local v176, v177, v178 = buildCrest(Frame3, math_max_ret, p168 + 1);
    v176.LayoutOrder = 1;
    v176.AnchorPoint = Vector2.new(0, 0);
    v176.Visible = true;
    local v179, v180 = RiftRankConfig.BadgeRect(v171.emblem);
    v178.ImageRectOffset = v179;
    v178.ImageRectSize = v180;
    v177.Visible = v171.hasCorona;
    v177.ImageColor3 = v171.haloColor;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Letters";
    Frame4.LayoutOrder = 2;
    Frame4.BackgroundTransparency = 1;
    Frame4.AutomaticSize = Enum.AutomaticSize.X;
    Frame4.Size = UDim2.fromOffset(0, v172 + 8);
    Frame4.ZIndex = p168 + 1;
    Frame4.Parent = Frame3;
    local UIListLayout3 = Instance.new("UIListLayout");
    UIListLayout3.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout3.Parent = Frame4;
    local v181, v182, v183, v184;

    if p170 and v171.ribbon then
        v181, v182, v183, v184 = buildRibbon(Frame2, p168 + 2);
        v181.LayoutOrder = 2;
        v181.AnchorPoint = Vector2.new(0, 0);
        v181.Position = UDim2.new();
        v181.Visible = true;
    else
        v183 = nil;
        v184 = nil;
        v181 = nil;
        v182 = nil;
    end;

    local u185 = {
        mode = "preview",
        worn = true,
        roleColor = nil,
        geometry = nil,
        holder = Frame3,
        container = Frame,
        lettersFolder = Frame4,
        crestWrap = v176,
        corona = v177,
        badge = v178,
        ribbon = v181,
        ribbonStroke = v182,
        ribbonLabel = v183,
        ribbonGrad = v184,
        letters = {},
        comets = {},
        sparks = {},
        tier = p165,
        text = p166,
        textSize = v172,
        baseZ = p168 + 1,
        born = os.clock()
    };

    if v181 then
        applyRibbonStyle(u185, v171);
    end;

    buildPreviewLetters(u185, v171, p166);
    rebuildVfx(u185, v171);
    u51[u185] = true;

    if not u52 and RunService:IsClient() then
        u52 = RunService.RenderStepped:Connect(function() -- Line: 884
            -- upvalues: u51 (ref), stepPlate (ref), u52 (ref)
            local os_clock_ret = os.clock();

            for i in pairs(u51) do
                if i.mode == "preview" and not (i.container and i.container.Parent) then
                    u51[i] = nil;
                else
                    stepPlate(i, os_clock_ret);
                end;
            end;

            if next(u51) == nil and u52 then
                u52:Disconnect();
                u52 = nil;
            end;
        end);
    end;

    Frame.Destroying:Once(function() -- Line: 1216
        -- upvalues: u51 (ref), u185 (copy)
        u51[u185] = nil;
        u185.worn = false;
    end);

    return u185;
end;

function v1.Destroy(p186: table) -- Line: 1224
    -- upvalues: u51 (copy), clearLetters (copy), clearVfx (copy)
    u51[p186] = nil;
    p186.worn = false;
    clearLetters(p186);
    clearVfx(p186);

    if p186.backLayer then
        p186.backLayer:Destroy();
    end;

    if p186.frontLayer then
        p186.frontLayer:Destroy();
    end;

    if p186.ribbon then
        p186.ribbon:Destroy();
    end;

    p186.crestWrap:Destroy();
end;

return v1;