-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local Workspace = game:GetService("Workspace");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent:WaitForChild("AssetImages"));
local GraphicsSettings = require(script_Parent:WaitForChild("GraphicsSettings"));
local v1 = {
    ATTRIBUTE = "BonfireTitle",
    LIFT = 14
};
local u2 = AssetImages.Get("bonfire_title_badges.png");
local u3 = AssetImages.Get("supporter_titles.png");
local Vector2_new_ret = Vector2.new(84, 0);
local Vector2_new_ret2 = Vector2.new(12, 12);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_new_ret = Color3.new(1, 1, 1);

local function makeFont(p4: string, p5: any) -- Line: 35
    -- upvalues: Font_new_ret (copy)
    local success, result = pcall(Font.fromName, p4, p5);

    return success and result and result or Font_new_ret;
end;

local u6 = {};
local v7 = {
    tier = 1,
    key = "ashkeeper",
    title = "Ashkeeper",
    ribbon = "ASHKEEPER",
    nameSize = 17,
    crestSide = 22,
    badgeIndex = 0,
    inkThickness = 2.2,
    haloThickness = 3.6,
    haloAlpha = 0.42,
    glintEvery = 3.4,
    glintTime = 0.56,
    flowTime = 2.6,
    flowLen = 82,
    waveAmp = 0.85,
    tiltDeg = 1,
    flareEvery = 0,
    hasCorona = false
};
local success, result = pcall(Font.fromName, "Sarpanch", Enum.FontWeight.Heavy);
local v8;

if success then
    v8 = result or Font_new_ret;
else
    v8 = Font_new_ret;
end;

v7.font = v8;
v7.inkColor = Color3.fromRGB(34, 12, 6);
v7.haloColor = Color3.fromRGB(255, 148, 46);
v7.ribbonBg = Color3.fromRGB(36, 18, 12);
v7.ribbonStroke = Color3.fromRGB(238, 142, 46);
v7.ribbonText = Color3.fromRGB(255, 224, 148);
v7.tops = {
    Color3.fromRGB(255, 246, 206),
    Color3.fromRGB(255, 212, 114),
    Color3.fromRGB(255, 234, 168),
    Color3.fromRGB(255, 196, 86)
};
v7.feet = {
    Color3.fromRGB(224, 88, 28),
    Color3.fromRGB(248, 134, 42),
    Color3.fromRGB(196, 62, 22),
    Color3.fromRGB(238, 108, 34)
};
v7.washColor = Color3.fromRGB(255, 126, 36);
v7.sparkColors = { Color3.fromRGB(255, 224, 122), Color3.fromRGB(255, 132, 42) };
v7.cometColors = {};
u6[1] = v7;
u6[2] = {
    tier = 2,
    key = "hearthlord",
    title = "Hearthlord",
    ribbon = "HEARTHLORD",
    nameSize = 18,
    crestSide = 24,
    badgeIndex = 1,
    inkThickness = 2.4,
    haloThickness = 4.2,
    haloAlpha = 0.34,
    glintEvery = 2.7,
    glintTime = 0.52,
    flowTime = 2.2,
    flowLen = 72,
    waveAmp = 1.3,
    tiltDeg = 1.6,
    flareEvery = 0,
    hasCorona = true,
    font = Font_new_ret,
    inkColor = Color3.fromRGB(38, 6, 8),
    haloColor = Color3.fromRGB(255, 174, 44),
    ribbonBg = Color3.fromRGB(54, 14, 14),
    ribbonStroke = Color3.fromRGB(255, 186, 56),
    ribbonText = Color3.fromRGB(255, 238, 174),
    tops = {
        Color3.fromRGB(255, 252, 218),
        Color3.fromRGB(255, 224, 98),
        Color3.fromRGB(255, 240, 152),
        Color3.fromRGB(255, 198, 68)
    },
    feet = {
        Color3.fromRGB(236, 58, 22),
        Color3.fromRGB(255, 126, 32),
        Color3.fromRGB(210, 38, 20),
        Color3.fromRGB(255, 154, 42)
    },
    washColor = Color3.fromRGB(255, 118, 28),
    sparkColors = { Color3.fromRGB(255, 236, 134), Color3.fromRGB(255, 114, 34) },
    cometColors = {
        { Color3.fromRGB(255, 250, 212), Color3.fromRGB(255, 188, 56), Color3.fromRGB(234, 62, 20) }
    }
};
u6[3] = {
    tier = 3,
    key = "sovereign",
    title = "Pyre Sovereign",
    ribbon = "PYRE SOVEREIGN",
    nameSize = 20,
    crestSide = 26,
    badgeIndex = 2,
    inkThickness = 2.5,
    haloThickness = 4.6,
    haloAlpha = 0.28,
    glintEvery = 2.3,
    glintTime = 0.48,
    flowTime = 1.9,
    flowLen = 64,
    waveAmp = 1.85,
    tiltDeg = 2.2,
    flareEvery = 4.6,
    hasCorona = true,
    font = Font_new_ret,
    inkColor = Color3.fromRGB(28, 4, 12),
    haloColor = Color3.fromRGB(255, 214, 82),
    ribbonBg = Color3.fromRGB(48, 10, 18),
    ribbonStroke = Color3.fromRGB(255, 218, 92),
    ribbonText = Color3.fromRGB(255, 248, 206),
    tops = {
        Color3.fromRGB(255, 254, 234),
        Color3.fromRGB(255, 228, 106),
        Color3.fromRGB(255, 244, 178),
        Color3.fromRGB(255, 212, 82)
    },
    feet = {
        Color3.fromRGB(244, 62, 32),
        Color3.fromRGB(255, 146, 36),
        Color3.fromRGB(214, 36, 48),
        Color3.fromRGB(255, 178, 52)
    },
    washColor = Color3.fromRGB(255, 152, 38),
    sparkColors = { Color3.fromRGB(255, 248, 186), Color3.fromRGB(255, 156, 38), Color3.fromRGB(246, 68, 36) },
    cometColors = {
        { Color3.fromRGB(255, 254, 230), Color3.fromRGB(255, 216, 78), Color3.fromRGB(244, 96, 26) },
        { Color3.fromRGB(255, 232, 162), Color3.fromRGB(255, 118, 36), Color3.fromRGB(196, 28, 36) }
    }
};

local function loopColor(p9: table, p10: number) -- Line: 204
    local v11 = p10 % 1 * #p9;
    local math_floor_ret = math.floor(v11);

    return p9[math_floor_ret + 1]:Lerp(p9[(math_floor_ret + 1) % #p9 + 1], v11 - math_floor_ret);
end;

local function rampColor(p12: table, p13: number) -- Line: 210
    local v14 = math.clamp(p13, 0, 1) * (#p12 - 1);
    local math_floor_ret = math.floor(v14);
    local math_min_ret = math.min(#p12 - 2, math_floor_ret);

    return p12[math_min_ret + 1]:Lerp(p12[math_min_ret + 2], v14 - math_min_ret);
end;

local function letterGradient(p15: table, p16: number, p17: number, p18: number, p19: number) -- Line: 216
    -- upvalues: Color3_new_ret (copy)
    local v20 = p17 / p15.flowTime - p16 / p15.flowLen;
    local tops = p15.tops;
    local v21 = v20 % 1 * #tops;
    local math_floor_ret = math.floor(v21);
    local v22 = tops[math_floor_ret + 1]:Lerp(tops[(math_floor_ret + 1) % #tops + 1], v21 - math_floor_ret);
    local feet = p15.feet;
    local v23 = (v20 + 0.25) % 1 * #feet;
    local math_floor_ret2 = math.floor(v23);
    local v24 = feet[math_floor_ret2 + 1]:Lerp(feet[(math_floor_ret2 + 1) % #feet + 1], v23 - math_floor_ret2);

    if p19 > 0 then
        v22 = v22:Lerp(Color3_new_ret, (math.min(1, p19 * 0.65)));
        v24 = v24:Lerp(Color3.fromRGB(255, 232, 134), (math.min(1, p19 * 0.55)));
    end;

    if p18 > 0 then
        v22 = v22:Lerp(Color3_new_ret, p18);
        v24 = v24:Lerp(Color3.fromRGB(255, 248, 218), p18 * 0.85);
    end;

    local v25 = v22:Lerp(v24, 0.46);

    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v22),
        ColorSequenceKeypoint.new(0.28, v22),
        ColorSequenceKeypoint.new(0.54, v25),
        ColorSequenceKeypoint.new(0.78, v24),
        ColorSequenceKeypoint.new(1, v24)
    });
end;

local function flareEnvelope(p26: number) -- Line: 238
    if p26 >= 0.28 then
        return p26 < 0.72 and 1 or (p26 >= 1.45 and 0 or 1 - (p26 - 0.72) / 0.73);
    end;

    local v27 = p26 / 0.28;

    return v27 * v27 * (3 - v27 * 2);
end;

local function makeGlow(p28: userdata, p29, p30: number) -- Line: 250
    -- upvalues: u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u3;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = p29;
    ImageLabel.ZIndex = p30;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p28;

    return ImageLabel;
end;

local function makeDot(p31: userdata, p32: number, p33, p34: number) -- Line: 264
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(p32, p32);
    Frame.BackgroundColor3 = p33;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p34;
    Frame.Visible = false;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame;
    Frame.Parent = p31;

    return Frame;
end;

local u35 = {};
local u36 = {};
local u37 = {};

local function measureGlyphs(u38: string, u39: userdata, u40: number, u41: string, p42: function) -- Line: 284
    -- upvalues: u35 (copy), u37 (copy), TextService (copy), u36 (copy)
    local v43 = u35[u38];

    if v43 then
        p42(v43);

        return;
    end;

    local v44 = u37[u38];

    if v44 then
        table.insert(v44, p42);

        return;
    end;

    u37[u38] = { p42 };
    task.spawn(function() -- Line: 296
        -- upvalues: u39 (copy), u40 (copy), TextService (ref), u41 (copy), u36 (ref), u37 (ref), u38 (copy), u35 (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Font = u39;
        GetTextBoundsParams.Size = u40;
        GetTextBoundsParams.Width = 4000;

        local function width(p45: string) -- Line: 301
            -- upvalues: GetTextBoundsParams (copy), TextService (ref)
            GetTextBoundsParams.Text = p45;
            local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

            if success2 and result2 then
                return result2.X;
            end;

            return nil;
        end;

        local v46 = tostring(u39.Family) .. ":" .. tostring(u39.Weight.Value) .. ":" .. tostring(u40) .. ":";
        local v47 = "";
        local v48 = {};
        local v49 = false;

        for _, v in utf8.codes(u41) do
            local utf8_char_ret = utf8.char(v);
            v47 = v47 .. utf8_char_ret;

            if utf8_char_ret ~= " " then
                local v50 = v46 .. utf8_char_ret;
                local v51 = u36[v50];

                if not v51 then
                    GetTextBoundsParams.Text = utf8_char_ret;
                    local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

                    if success2 and result2 then
                        v51 = result2.X;
                    else
                        v51 = nil;
                    end;
                end;

                GetTextBoundsParams.Text = v47;
                local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
                local v52;

                if success2 and result2 then
                    v52 = result2.X;
                else
                    v52 = nil;
                end;

                if not (v51 and v52) then
                    v49 = true;
                    break;
                end;

                u36[v50] = v51;
                local v53 = {
                    char = utf8_char_ret,
                    x = math.floor(v52 - v51 + 0.5)
                };
                table.insert(v48, v53);
            end;
        end;

        local v54 = u37[u38];
        u37[u38] = nil;

        if v49 or not v54 then
            return;
        end;

        u35[u38] = v48;

        for _, v in ipairs(v54) do
            v(v48);
        end;
    end);
end;

local u55 = {};
local u56 = nil;

local function buildCrest(p57: userdata, p58: number, p59: number) -- Line: 389
    -- upvalues: u2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "BonfireCrest";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0, 0.5);
    Frame.Size = UDim2.fromOffset(p58, p58);
    Frame.ZIndex = p59;
    Frame.Visible = false;
    Frame.Parent = p57;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Corona";
    Frame2.BackgroundTransparency = 1;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromScale(1.22, 1.22);
    Frame2.ZIndex = p59;
    Frame2.Visible = false;
    Frame2.Parent = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame2;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 1.8;
    UIStroke.Color = Color3.fromRGB(255, 206, 78);
    UIStroke.Transparency = 0.22;
    UIStroke.Parent = Frame2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Badge";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = u2;
    ImageLabel.ImageRectSize = Vector2.new(48, 48);
    ImageLabel.ImageRectOffset = Vector2.zero;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel.ZIndex = p59 + 1;
    ImageLabel.Parent = Frame;

    return Frame, Frame2, UIStroke, ImageLabel;
end;

local function buildRibbon(p60: userdata, p61: number) -- Line: 433
    -- upvalues: Font_new_ret2 (copy), Color3_new_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "BonfireRibbon";
    Frame.AnchorPoint = Vector2.new(0.5, 0);
    Frame.Position = UDim2.new(0.5, 0, 0.5, 13);
    Frame.AutomaticSize = Enum.AutomaticSize.X;
    Frame.Size = UDim2.fromOffset(0, 13);
    Frame.BackgroundColor3 = Color3.fromRGB(48, 12, 14);
    Frame.BackgroundTransparency = 0.14;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p61;
    Frame.Visible = false;
    Frame.Parent = p60;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 1.2;
    UIStroke.Color = Color3.fromRGB(255, 186, 56);
    UIStroke.Transparency = 0.22;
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
    TextLabel.Text = "HEARTHLORD";
    TextLabel.ZIndex = p61 + 1;
    TextLabel.Parent = Frame;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3.fromRGB(24, 6, 8);
    UIStroke2.Thickness = 1.1;
    UIStroke2.Transparency = 0.15;
    UIStroke2.Parent = TextLabel;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3.fromRGB(255, 248, 206), Color3.fromRGB(255, 168, 48));
    UIGradient.Parent = TextLabel;

    return Frame, UIStroke, TextLabel, UIGradient;
end;

local function clearLetters(p62: table) -- Line: 488
    for _, v in ipairs(p62.letters) do
        if v.slot then
            v.slot:Destroy();
        else
            v.halo:Destroy();
            v.label:Destroy();
        end;
    end;

    table.clear(p62.letters);
end;

local function clearVfx(p63: table) -- Line: 500
    for _, v in ipairs(p63.comets) do
        v.frame:Destroy();
    end;

    table.clear(p63.comets);

    for _, v in ipairs(p63.sparks) do
        v.frame:Destroy();
    end;

    table.clear(p63.sparks);
end;

local function rebuildVfx(p64: table, p65: table) -- Line: 507
    -- upvalues: clearVfx (copy), makeDot (copy)
    clearVfx(p64);
    local v66 = p64.frontLayer or (p64.container or p64.holder);
    local v67;

    if p64.mode == "preview" then
        v67 = p65.tier == 3 and 7 or (p65.tier == 2 and 5 or 4);
    else
        v67 = p65.tier == 3 and 12 or (p65.tier == 2 and 8 or 6);
    end;

    for i = 1, v67 do
        local v68;

        if p65.tier == 3 then
            v68 = i % 2 == 0 and 3 or 4;
        else
            v68 = i % 2 == 0 and 2.5 or 3.5;
        end;

        local v69 = makeDot(v66, v68, p65.sparkColors[(i - 1) % #p65.sparkColors + 1], p64.baseZ + 4);
        local sparks = p64.sparks;
        local v70 = {
            frame = v69,
            phase = (i - 1) / math.max(1, v67) * 3.141592653589793 * 2,
            speed = i % 3 * 0.28 + 0.85 + (p65.tier - 1) * 0.22,
            baseSize = v68
        };
        table.insert(sparks, v70);
        local _ = i;
    end;

    if p64.mode == "nameplate" and (p64.content and #p65.cometColors > 0) then
        for i, v in ipairs(p65.cometColors) do
            local v71 = i;
            local v72 = v;

            for i2 = 0, 11 do
                local v73 = i2 / 11;
                local math_round_ret = math.round(4.6 - v73 * 2.6);
                local math_max_ret = math.max(2, math_round_ret);
                local content = p64.content;
                local v74 = math.clamp(v73, 0, 1) * (#v72 - 1);
                local math_floor_ret = math.floor(v74);
                local math_min_ret = math.min(#v72 - 2, math_floor_ret);
                local v75 = makeDot(content, math_max_ret, v72[math_min_ret + 1]:Lerp(v72[math_min_ret + 2], v74 - math_min_ret), 0);
                table.insert(p64.comets, {
                    frame = v75,
                    u = v73,
                    baseSize = math_max_ret,
                    cometIndex = v71
                });
                local _ = i2;
            end;
        end;
    end;

    if p64.wash then
        p64.wash.ImageColor3 = p65.washColor;
    end;
end;

local function buildNameplateLetters(p76: table, p77: table, p78: table) -- Line: 538
    -- upvalues: clearLetters (copy), Color3_new_ret (copy), letterGradient (copy)
    clearLetters(p76);
    local baseZ = p76.baseZ;
    local math_max_ret = math.max(24, p77.nameSize + 8);
    local v79 = p76.roleColor or p77.haloColor;

    for i, v in ipairs(p78) do
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "BHalo" .. tostring(i);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.AnchorPoint = Vector2.new(0, 0.5);
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.Size = UDim2.fromOffset(0, math_max_ret);
        TextLabel.Position = UDim2.new(0, v.x, 0.5, 0);
        TextLabel.FontFace = p77.font;
        TextLabel.TextSize = p77.nameSize;
        TextLabel.Text = v.char;
        TextLabel.TextColor3 = v79;
        TextLabel.ZIndex = baseZ + 1;
        TextLabel.Parent = p76.holder;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = v79;
        UIStroke.Thickness = p77.haloThickness;
        UIStroke.Transparency = p77.haloAlpha;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Parent = TextLabel;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "BChar" .. tostring(i);
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.AnchorPoint = Vector2.new(0, 0.5);
        TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel2.Size = UDim2.fromOffset(0, math_max_ret);
        TextLabel2.Position = UDim2.new(0, v.x, 0.5, 0);
        TextLabel2.FontFace = p77.font;
        TextLabel2.TextSize = p77.nameSize;
        TextLabel2.Text = v.char;
        TextLabel2.TextColor3 = Color3_new_ret;
        TextLabel2.ZIndex = baseZ + 3;
        TextLabel2.Parent = p76.holder;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = p77.inkColor;
        UIStroke2.Thickness = p77.inkThickness;
        UIStroke2.Transparency = 0.04;
        UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke2.Parent = TextLabel2;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 90;
        UIGradient.Color = letterGradient(p77, v.x, 0, 0, 0);
        UIGradient.Parent = TextLabel2;
        table.insert(p76.letters, {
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

local function buildPreviewLetters(p80: table, p81: table, p82: string) -- Line: 604
    -- upvalues: clearLetters (copy), Color3_new_ret (copy), letterGradient (copy)
    clearLetters(p80);
    local lettersFolder = p80.lettersFolder;

    if not lettersFolder then
        return;
    end;

    local baseZ = p80.baseZ;
    local textSize = p80.textSize;
    local math_max_ret = math.max(textSize + 8, p80.crestWrap.Size.Y.Offset + 4);
    lettersFolder.Size = UDim2.fromOffset(0, math_max_ret);
    local v83 = 0;
    local v84 = 0;

    for _, v in utf8.codes(p82) do
        v83 = v83 + 1;
        local utf8_char_ret = utf8.char(v);
        local Frame = Instance.new("Frame");
        Frame.Name = "Slot" .. tostring(v83);
        Frame.LayoutOrder = v83;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ClipsDescendants = false;
        Frame.ZIndex = baseZ + 1;
        Frame.Parent = lettersFolder;

        if utf8_char_ret == " " then
            local math_round_ret = math.round(textSize * 0.34);
            local math_max_ret2 = math.max(5, math_round_ret);
            Frame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret);
            v84 = v84 + math_max_ret2;
        else
            Frame.AutomaticSize = Enum.AutomaticSize.X;
            Frame.Size = UDim2.fromOffset(0, math_max_ret);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Sizer";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.AutomaticSize = Enum.AutomaticSize.X;
            TextLabel.Size = UDim2.fromOffset(0, math_max_ret);
            TextLabel.FontFace = p81.font;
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
            TextLabel2.FontFace = p81.font;
            TextLabel2.TextSize = textSize;
            TextLabel2.Text = utf8_char_ret;
            TextLabel2.TextColor3 = p81.haloColor;
            TextLabel2.ZIndex = baseZ + 1;
            TextLabel2.Parent = Frame;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = p81.haloColor;
            UIStroke.Thickness = p81.haloThickness * 0.85;
            UIStroke.Transparency = p81.haloAlpha;
            UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke.Parent = TextLabel2;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Char";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
            TextLabel3.Position = UDim2.new(0.5, 0, 0.5, 0);
            TextLabel3.Size = UDim2.new(1, 8, 1, 0);
            TextLabel3.FontFace = p81.font;
            TextLabel3.TextSize = textSize;
            TextLabel3.Text = utf8_char_ret;
            TextLabel3.TextColor3 = Color3_new_ret;
            TextLabel3.ZIndex = baseZ + 2;
            TextLabel3.Parent = Frame;
            local UIStroke2 = Instance.new("UIStroke");
            UIStroke2.Color = p81.inkColor;
            UIStroke2.Thickness = p81.inkThickness;
            UIStroke2.Transparency = 0.04;
            UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke2.Parent = TextLabel3;
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Rotation = 90;
            UIGradient.Color = letterGradient(p81, v84, 0, 0, 0);
            UIGradient.Parent = TextLabel3;
            table.insert(p80.letters, {
                slot = Frame,
                halo = TextLabel2,
                haloStroke = UIStroke,
                label = TextLabel3,
                gradient = UIGradient,
                inkStroke = UIStroke2,
                x = v84,
                index = v83
            });
            v84 = v84 + math.round(textSize * 0.58);
        end;
    end;
end;

local function measureNameplateGeometry(p85: table) -- Line: 707
    -- upvalues: u6 (copy)
    if not (p85.content and p85.scale) then
        return nil;
    end;

    local AbsolutePosition = p85.content.AbsolutePosition;
    local math_max_ret = math.max(p85.scale.Scale, 0.01);
    local v86 = (p85.holder.AbsolutePosition - AbsolutePosition) / math_max_ret;
    local v87 = p85.holder.AbsoluteSize / math_max_ret;
    local v88 = not p85.padding and 0 or p85.padding.PaddingRight.Offset;
    local v89 = u6[p85.tier];
    local v90 = v86.X + math.max(0, (not p85.padding and 0 or p85.padding.PaddingLeft.Offset) - (not v89 and 0 or v89.crestSide + 5));
    local v91 = v86.X + v87.X - v88;
    local v92 = {
        cx = (v90 + v91) / 2,
        cy = v86.Y + v87.Y / 2,
        rx = math.max(38, (v91 - v90) / 2 + 12),
        ry = v89 and v89.tier == 3 and 15 or 11,
        left = v90,
        right = v91
    };
    p85.geometry = v92;

    return v92;
end;

local function stepPlate(p93: table, p94: number) -- Line: 730
    -- upvalues: u6 (copy), GraphicsSettings (copy), Workspace (copy), GuiService (copy), letterGradient (copy), Color3_new_ret (copy), measureNameplateGeometry (copy)
    local v95 = u6[p93.tier];

    if not (v95 and p93.worn) then
        return;
    end;

    local v96 = true;

    if p93.mode == "nameplate" then
        local gui = p93.gui;

        if not (gui and (gui.Parent and (gui.Enabled and not GraphicsSettings.CrowdLite(gui)))) then
            return;
        end;

        local CurrentCamera = Workspace.CurrentCamera;

        if CurrentCamera and (gui.Adornee and gui.Adornee:IsA("BasePart")) then
            local Magnitude = (gui.Adornee.Position - CurrentCamera.CFrame.Position).Magnitude;

            if Magnitude > 115 then
                return;
            end;

            v96 = Magnitude <= 68;
        end;

        if GraphicsSettings.Tier() == "Low" then
            v96 = false;
        end;
    end;

    local v97 = p94 - p93.born;
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v98;

    if v95.flareEvery > 0 and not ReducedMotionEnabled then
        local v99 = v97 % v95.flareEvery;

        if v99 < 0.28 then
            local v100 = v99 / 0.28;
            v98 = v100 * v100 * (3 - v100 * 2);
        else
            v98 = v99 < 0.72 and 1 or (v99 >= 1.45 and 0 or 1 - (v99 - 0.72) / 0.73);
        end;
    else
        v98 = 0;
    end;

    local v101 = -9999;
    local math_max_ret = math.max(60, #p93.letters * (p93.textSize * 0.6));

    if not ReducedMotionEnabled then
        local v102 = v97 % v95.glintEvery;

        if v102 < v95.glintTime then
            v101 = v102 / v95.glintTime * (math_max_ret + 40) - 20;
        elseif v98 > 0.15 then
            local v103 = v97 % v95.flareEvery / 0.85;

            if v103 <= 1 then
                v101 = v103 * (math_max_ret + 50) - 20;
            end;
        end;
    end;

    if ReducedMotionEnabled then
        p93.crestWrap.Rotation = 0;
        p93.badge.Size = UDim2.fromScale(1, 1);

        if p93.corona.Visible then
            p93.corona.Rotation = 0;
            p93.corona.Size = UDim2.fromScale(1.2, 1.2);
        end;
    else
        local v104 = math.sin(v97 * (v95.tier == 3 and 3.2 or 2.4)) * 0.08 + 1 + v98 * 0.14;
        p93.badge.Size = UDim2.fromScale(v104, v104);
        p93.crestWrap.Rotation = math.sin(v97 * 2) * (v95.tier == 3 and 5 or 3.2);

        if p93.corona.Visible then
            p93.corona.Rotation = v97 * (v98 * 120 + 54) % 360;
            local v105 = math.sin(v97 * 3.1) * 0.12 + 1.18 + v98 * 0.28;
            p93.corona.Size = UDim2.fromScale(v105, v105);
            local coronaStroke = p93.coronaStroke;
            local v106 = 0.2 - v98 * 0.18 + math.sin(v97 * 3.4) * 0.15;
            coronaStroke.Transparency = math.clamp(v106, 0, 0.7);
        end;
    end;

    local v107 = p93.roleColor or v95.haloColor;

    for _, v in ipairs(p93.letters) do
        local v108 = 0;

        if not ReducedMotionEnabled then
            local math_abs_ret = math.abs(v.x - v101);

            if math_abs_ret < 24 then
                v108 = (1 - math_abs_ret / 24) ^ 2;
            end;
        end;

        v.gradient.Color = letterGradient(v95, v.x, ReducedMotionEnabled and 0 or v97, v108, v98);
        local haloStroke = v.haloStroke;
        local v109;

        if v98 > 0.2 then
            v109 = v107:Lerp(Color3_new_ret, v98 * 0.45);
        else
            v109 = v107;
        end;

        haloStroke.Color = v109;
        v.haloStroke.Transparency = math.clamp(v95.haloAlpha - v108 * 0.25 - v98 * 0.22, 0.06, 0.8);
        local v110, v111;

        if ReducedMotionEnabled then
            v110 = 0;
            v111 = 0;
        else
            local v112 = v97 * (v95.tier == 3 and 3 or (v95.tier == 2 and 2.4 or 2)) - v.index * 0.4;
            v110 = math.sin(v112) * v95.waveAmp - v108 * (v95.tier == 3 and 2 or 1.1) - v98 * 1.3;
            v111 = math.cos(v112 * 0.82) * v95.tiltDeg;
        end;

        if v.slot then
            v.label.Position = UDim2.new(0.5, 0, 0.5, v110);
            v.halo.Position = UDim2.new(0.5, 0, 0.5, v110);
            v.label.Rotation = v111;
            v.halo.Rotation = v111;
        else
            v.label.Position = UDim2.new(0, v.x, 0.5, v110);
            v.halo.Position = UDim2.new(0, v.x, 0.5, v110);
            v.label.Rotation = v111;
            v.halo.Rotation = v111;
        end;
    end;

    if p93.ribbonGrad and not ReducedMotionEnabled then
        local v113 = math.sin(v97 * 2.2) * 0.35;
        p93.ribbonGrad.Offset = Vector2.new(v113, 0);
    end;

    if p93.mode ~= "nameplate" then
        local container = p93.container;

        if container then
            local math_max_ret2 = math.max(80, container.AbsoluteSize.X);
            local math_max_ret3 = math.max(28, container.AbsoluteSize.Y);

            for _, v in ipairs(p93.sparks) do
                if ReducedMotionEnabled then
                    v.frame.Visible = false;
                else
                    local v114 = (v97 * v.speed * 0.42 + v.phase / 6.283185307179586) % 1;
                    local v115 = v.phase / 6.283185307179586 * math_max_ret2 + math.sin(v97 * 2.2 + v.phase) * 4;
                    v.frame.Visible = true;
                    v.frame.Position = UDim2.fromOffset(math.round(v115), (math.round(math_max_ret3 * 0.85 - v114 * (math_max_ret3 * 0.8))));
                    local frame = v.frame;
                    local v116 = 1 - math.sin(v114 * 3.141592653589793) * 0.92;
                    frame.BackgroundTransparency = math.clamp(v116, 0.05, 0.98);
                end;
            end;
        end;

        return;
    end;

    local v117 = p93.geometry or measureNameplateGeometry(p93);

    if not v117 then
        return;
    end;

    if p93.wash then
        p93.wash.Visible = v96;

        if v96 then
            p93.wash.Position = UDim2.fromOffset(v117.cx, v117.cy);
            p93.wash.Size = UDim2.fromOffset(v117.right - v117.left + 34, v98 * 8 + 34);
            local wash = p93.wash;
            local v118 = 0.76 - v98 * 0.24 - math.sin(v97 * 2.6) * 0.06;
            wash.ImageTransparency = math.clamp(v118, 0.36, 0.9);
        end;
    end;

    for _, v in ipairs(p93.comets) do
        if v96 and not ReducedMotionEnabled then
            local v119 = v97 * (v95.tier == 3 and 2.6 or 2.1) + (v.cometIndex - 1) * 3.141592653589793 - v.u * 1.15;
            local v120 = v117.cx + math.cos(v119) * v117.rx;
            local v121 = v117.cy + math.sin(v119) * v117.ry;
            local math_sin_ret = math.sin(v119);
            v.frame.Visible = true;
            v.frame.ZIndex = math_sin_ret < 0 and 0 or p93.baseZ + 5;
            v.frame.Position = UDim2.fromOffset(math.round(v120), (math.round(v121)));
            local math_max_ret2 = math.max(1.5, v.baseSize * ((math_sin_ret + 1) * 0.5 * 0.38 + 0.72));
            v.frame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret2);
            v.frame.BackgroundTransparency = math.clamp(v.u * 0.82 + (math_sin_ret < 0 and 0.22 or 0), 0, 0.95);
        else
            v.frame.Visible = false;
        end;
    end;

    for _, v in ipairs(p93.sparks) do
        if v96 and not ReducedMotionEnabled then
            local v122 = (v97 * v.speed * 0.42 + v.phase / 6.283185307179586) % 1;
            local v123 = v117.left + v.phase * 37.3 % math.max(18, v117.right - v117.left) + math.sin(v97 * 2.5 + v.phase) * 5;
            local v124 = v117.cy + 10 - v122 * 30;
            v.frame.Visible = true;
            v.frame.Position = UDim2.fromOffset(math.round(v123), (math.round(v124)));
            local frame = v.frame;
            local v125 = 1 - math.sin(v122 * 3.141592653589793) * 0.92;
            frame.BackgroundTransparency = math.clamp(v125, 0.05, 0.98);
        else
            v.frame.Visible = false;
        end;
    end;
end;

local function ensureStepper() -- Line: 888
    -- upvalues: u56 (ref), RunService (copy), u55 (copy), stepPlate (copy)
    if u56 or not RunService:IsClient() then
        return;
    end;

    u56 = RunService.RenderStepped:Connect(function() -- Line: 890
        -- upvalues: u55 (ref), stepPlate (ref), u56 (ref)
        local os_clock_ret = os.clock();

        for i in pairs(u55) do
            if i.mode == "preview" and not (i.container and i.container.Parent) then
                u55[i] = nil;
            else
                stepPlate(i, os_clock_ret);
            end;
        end;

        if next(u55) == nil and u56 then
            u56:Disconnect();
            u56 = nil;
        end;
    end);
end;

local function applyCrestStyle(p126: table, p127: table) -- Line: 906
    p126.crestWrap.Size = UDim2.fromOffset(p127.crestSide, p127.crestSide);
    p126.badge.ImageRectOffset = Vector2.new(p127.badgeIndex * 48, 0);
    p126.corona.Visible = p127.hasCorona;
    p126.coronaStroke.Color = p127.haloColor;
end;

local function applyRibbonStyle(p128: table, p129: table) -- Line: 913
    if not (p128.ribbon and (p128.ribbonStroke and (p128.ribbonLabel and p128.ribbonGrad))) then
        return;
    end;

    p128.ribbon.BackgroundColor3 = p129.ribbonBg;
    p128.ribbonStroke.Color = p129.ribbonStroke;
    p128.ribbonLabel.Text = p129.ribbon;
    p128.ribbonGrad.Color = ColorSequence.new(p129.tops[1], p129.feet[2] or p129.ribbonText);
end;

function v1.new(p130: userdata, p131: userdata, p132: userdata, p133: userdata, p134: userdata, p135: userdata, p136: userdata, p137: function) -- Line: 921
    -- upvalues: u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), buildCrest (copy), buildRibbon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "BonfireBack";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 0;
    Frame.Visible = false;
    Frame.Parent = p131;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "BonfireFront";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 7;
    Frame2.Visible = false;
    Frame2.Parent = p131;
    local Color3_fromRGB_ret = Color3.fromRGB(255, 128, 36);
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
    local v138, v139, v140, v141 = buildCrest(p134, 24, 3);
    v138.Position = UDim2.new(0, -29, 0.5, 0);
    local v142, v143, v144, v145 = buildRibbon(p131, 6);
    local BonfirePad = p134:FindFirstChild("BonfirePad");

    if not BonfirePad then
        BonfirePad = Instance.new("UIPadding");
        BonfirePad.Name = "BonfirePad";
        BonfirePad.Parent = p134;
    end;

    local u146 = {
        mode = "nameplate",
        tier = 0,
        worn = false,
        text = "",
        roleColor = nil,
        textSize = 18,
        baseZ = 2,
        geometry = nil,
        gui = p130,
        content = p131,
        scale = p132,
        holder = p134,
        name = p135,
        shadow = p136,
        padding = BonfirePad,
        onLayout = p137,
        crestWrap = v138,
        corona = v139,
        coronaStroke = v140,
        badge = v141,
        ribbon = v142,
        ribbonStroke = v143,
        ribbonLabel = v144,
        ribbonGrad = v145,
        backLayer = Frame,
        frontLayer = Frame2,
        wash = ImageLabel,
        letters = {},
        comets = {},
        sparks = {},
        born = os.clock()
    };

    local function remeasure() -- Line: 995
        -- upvalues: u146 (copy)
        u146.geometry = nil;
    end;

    p134:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    p133:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);

    return u146;
end;

function v1.Active(p147: table) -- Line: 1001
    local worn = p147.worn;

    if worn then
        if p147.tier > 0 then
            worn = #p147.letters > 0;
        else
            worn = false;
        end;
    end;

    return worn;
end;

function v1.PlaceRibbon(p148: table, p149: boolean, p150: boolean) -- Line: 1005
    if not p148.ribbon then
        return;
    end;

    p148.ribbon.Position = UDim2.new(0.5, 0, 0.5, (p149 and 14 or 0) + 13 + (p150 and 14 or 0));
end;

function v1.Set(p151: table, p152: number) -- Line: 1011
    -- upvalues: u55 (copy), clearLetters (copy), clearVfx (copy), Font_new_ret (copy), u6 (copy), applyRibbonStyle (copy), rebuildVfx (copy), u56 (ref), RunService (copy), stepPlate (copy)
    local v153 = p152 ~= 1 and (p152 ~= 2 and p152 ~= 3) and 0 or p152;

    if p151.tier == v153 and p151.worn == (v153 > 0) then
        return;
    end;

    p151.tier = v153;
    p151.worn = v153 > 0;
    p151.geometry = nil;

    if not p151.worn then
        u55[p151] = nil;
        clearLetters(p151);
        clearVfx(p151);
        p151.crestWrap.Visible = false;

        if p151.ribbon then
            p151.ribbon.Visible = false;
        end;

        if p151.backLayer then
            p151.backLayer.Visible = false;
        end;

        if p151.frontLayer then
            p151.frontLayer.Visible = false;
        end;

        if p151.padding then
            p151.padding.PaddingLeft = UDim.new(0, 0);
            p151.padding.PaddingRight = UDim.new(0, 0);
        end;

        if p151.name then
            p151.name.FontFace = Font_new_ret;
            p151.name.TextSize = 15;
        end;

        if p151.shadow then
            p151.shadow.FontFace = Font_new_ret;
            p151.shadow.TextSize = 15;
        end;

        return;
    end;

    local v154 = u6[v153];
    p151.born = os.clock();
    p151.textSize = v154.nameSize;
    p151.crestWrap.Size = UDim2.fromOffset(v154.crestSide, v154.crestSide);
    p151.badge.ImageRectOffset = Vector2.new(v154.badgeIndex * 48, 0);
    p151.corona.Visible = v154.hasCorona;
    p151.coronaStroke.Color = v154.haloColor;
    applyRibbonStyle(p151, v154);
    p151.crestWrap.Position = UDim2.new(0, -(v154.crestSide + 5), 0.5, 0);
    p151.crestWrap.Visible = true;

    if p151.ribbon then
        p151.ribbon.Visible = true;
    end;

    if p151.backLayer then
        p151.backLayer.Visible = true;
    end;

    if p151.frontLayer then
        p151.frontLayer.Visible = true;
    end;

    if p151.padding then
        p151.padding.PaddingLeft = UDim.new(0, v154.crestSide + 5 + 12);
        p151.padding.PaddingRight = UDim.new(0, 12);
    end;

    if p151.name then
        p151.name.FontFace = v154.font;
        p151.name.TextSize = v154.nameSize;
    end;

    if p151.shadow then
        p151.shadow.FontFace = v154.font;
        p151.shadow.TextSize = v154.nameSize;
    end;

    rebuildVfx(p151, v154);
    u55[p151] = true;

    if not u56 then
        if not RunService:IsClient() then
            return;
        end;

        u56 = RunService.RenderStepped:Connect(function() -- Line: 890
            -- upvalues: u55 (ref), stepPlate (ref), u56 (ref)
            local os_clock_ret = os.clock();

            for i in pairs(u55) do
                if i.mode == "preview" and not (i.container and i.container.Parent) then
                    u55[i] = nil;
                else
                    stepPlate(i, os_clock_ret);
                end;
            end;

            if next(u55) == nil and u56 then
                u56:Disconnect();
                u56 = nil;
            end;
        end);
    end;
end;

function v1.SetText(u155: table, u156: string, p157) -- Line: 1068
    -- upvalues: u6 (copy), measureGlyphs (copy), buildNameplateLetters (copy)
    if not u155.worn or u155.tier == 0 then
        return;
    end;

    local u158 = u6[u155.tier];

    if not u158 then
        return;
    end;

    if u155.text == u156 and (u155.roleColor == p157 and #u155.letters > 0) then
        return;
    end;

    u155.text = u156;
    u155.roleColor = p157;
    u155.geometry = nil;
    local v159 = tostring(u158.tier) .. ":" .. tostring(u158.nameSize) .. ":" .. u156;
    local tier = u155.tier;
    measureGlyphs(v159, u158.font, u158.nameSize, u156, function(p160) -- Line: 1078
        -- upvalues: u155 (copy), tier (copy), u156 (copy), buildNameplateLetters (ref), u158 (copy)
        if not (u155.worn and (u155.tier == tier and u155.text == u156)) then
            return;
        end;

        buildNameplateLetters(u155, u158, p160);

        if u155.onLayout then
            u155.onLayout();
        end;
    end);
end;

function v1.AttachPreview(p161: userdata, p162: number, p163: string, p164: number?, p165: boolean?, p166: boolean?) -- Line: 1086
    -- upvalues: u6 (copy), buildCrest (copy), buildRibbon (copy), applyRibbonStyle (copy), buildPreviewLetters (copy), rebuildVfx (copy), u55 (copy), u56 (ref), RunService (copy), stepPlate (copy)
    local v167 = u6[p162];

    if not v167 then
        return nil;
    end;

    local v168 = p164 or (p162 == 3 and 18 or 16);
    local math_round_ret = math.round(v168 * 1.35);
    local math_max_ret = math.max(20, math_round_ret);
    local v169 = (p161.ZIndex or 5) + 1;
    local v170 = p166 == true;
    local Frame = Instance.new("Frame");
    Frame.Name = "BonfireTitlePreview";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ClipsDescendants = v170;
    Frame.ZIndex = v169;
    Frame.Parent = p161;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Stack";
    Frame2.BackgroundTransparency = 1;
    Frame2.AnchorPoint = Vector2.new(v170 and 0 or 0.5, 0.5);
    Frame2.Position = UDim2.fromScale(v170 and 0 or 0.5, 0.5);
    Frame2.AutomaticSize = Enum.AutomaticSize.XY;
    Frame2.ZIndex = v169 + 1;
    Frame2.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    local v171;

    if v170 then
        v171 = Enum.HorizontalAlignment.Left;
    else
        v171 = Enum.HorizontalAlignment.Center;
    end;

    UIListLayout.HorizontalAlignment = v171;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 4);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Row";
    Frame3.LayoutOrder = 1;
    Frame3.BackgroundTransparency = 1;
    Frame3.AutomaticSize = Enum.AutomaticSize.XY;
    Frame3.ZIndex = v169 + 1;
    Frame3.Parent = Frame2;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
    local v172;

    if v170 then
        v172 = Enum.HorizontalAlignment.Left;
    else
        v172 = Enum.HorizontalAlignment.Center;
    end;

    UIListLayout2.HorizontalAlignment = v172;
    UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout2.Padding = UDim.new(0, 6);
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Parent = Frame3;
    local v173, v174, v175, v176 = buildCrest(Frame3, math_max_ret, v169 + 1);
    v173.LayoutOrder = 1;
    v173.AnchorPoint = Vector2.new(0, 0);
    v173.Visible = true;
    v176.ImageRectOffset = Vector2.new(v167.badgeIndex * 48, 0);
    v174.Visible = v167.hasCorona;
    v175.Color = v167.haloColor;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Letters";
    Frame4.LayoutOrder = 2;
    Frame4.BackgroundTransparency = 1;
    Frame4.AutomaticSize = Enum.AutomaticSize.X;
    Frame4.Size = UDim2.fromOffset(0, v168 + 8);
    Frame4.ZIndex = v169 + 1;
    Frame4.Parent = Frame3;
    local UIListLayout3 = Instance.new("UIListLayout");
    UIListLayout3.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout3.Parent = Frame4;
    local v177, v178, v179, v180;

    if p165 == false then
        v177 = nil;
        v178 = nil;
        v179 = nil;
        v180 = nil;
    else
        v177, v178, v179, v180 = buildRibbon(Frame2, v169 + 2);
        v177.LayoutOrder = 2;
        v177.AnchorPoint = Vector2.new(0, 0);
        v177.Position = UDim2.new();
        v177.Visible = true;
    end;

    local u181 = {
        mode = "preview",
        worn = true,
        roleColor = nil,
        geometry = nil,
        holder = Frame3,
        container = Frame,
        lettersFolder = Frame4,
        crestWrap = v173,
        corona = v174,
        coronaStroke = v175,
        badge = v176,
        ribbon = v177,
        ribbonStroke = v178,
        ribbonLabel = v179,
        ribbonGrad = v180,
        letters = {},
        comets = {},
        sparks = {},
        tier = p162,
        text = p163,
        textSize = v168,
        baseZ = v169 + 1,
        born = os.clock()
    };

    if v177 then
        applyRibbonStyle(u181, v167);
    end;

    buildPreviewLetters(u181, v167, p163);
    rebuildVfx(u181, v167);
    u55[u181] = true;

    if not u56 and RunService:IsClient() then
        u56 = RunService.RenderStepped:Connect(function() -- Line: 890
            -- upvalues: u55 (ref), stepPlate (ref), u56 (ref)
            local os_clock_ret = os.clock();

            for i in pairs(u55) do
                if i.mode == "preview" and not (i.container and i.container.Parent) then
                    u55[i] = nil;
                else
                    stepPlate(i, os_clock_ret);
                end;
            end;

            if next(u55) == nil and u56 then
                u56:Disconnect();
                u56 = nil;
            end;
        end);
    end;

    Frame.Destroying:Once(function() -- Line: 1200
        -- upvalues: u55 (ref), u181 (copy)
        u55[u181] = nil;
        u181.worn = false;
    end);

    return u181;
end;

function v1.Destroy(p182: table) -- Line: 1208
    -- upvalues: u55 (copy), clearLetters (copy), clearVfx (copy)
    u55[p182] = nil;
    p182.worn = false;
    clearLetters(p182);
    clearVfx(p182);

    if p182.backLayer then
        p182.backLayer:Destroy();
    end;

    if p182.frontLayer then
        p182.frontLayer:Destroy();
    end;

    if p182.ribbon then
        p182.ribbon:Destroy();
    end;

    p182.crestWrap:Destroy();
end;

return v1;