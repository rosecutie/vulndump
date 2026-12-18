-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local Workspace = game:GetService("Workspace");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent:WaitForChild("AssetImages"));
local GraphicsSettings = require(script_Parent:WaitForChild("GraphicsSettings"));
local v1 = {
    ATTRIBUTE = "FireflyTitle",
    NAME = "Firefly · Complete Combustion",
    HENSHIN_SHEET = "firefly_henshin.png",
    HAIRCLIP_SHEET = "firefly_hairclip.png"
};
local u2 = AssetImages.Get(v1.HENSHIN_SHEET);
local u3 = AssetImages.Get(v1.HAIRCLIP_SHEET);
local u4 = AssetImages.Get("supporter_titles.png");
local Vector2_new_ret = Vector2.new(84, 0);
local Vector2_new_ret2 = Vector2.new(12, 12);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(10, 19, 30);
local Color3_fromRGB_ret2 = Color3.fromRGB(78, 238, 198);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 208, 96);
local Color3_fromRGB_ret4 = Color3.fromRGB(64, 232, 188);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 174, 58);
local u5 = {
    Color3.fromRGB(250, 255, 248),
    Color3.fromRGB(122, 252, 218),
    Color3.fromRGB(255, 242, 176),
    Color3.fromRGB(186, 255, 214)
};
local u6 = {
    Color3.fromRGB(28, 194, 168),
    Color3.fromRGB(164, 242, 98),
    Color3.fromRGB(255, 148, 38),
    Color3.fromRGB(48, 218, 178)
};
local u7 = {
    { Color3.fromRGB(238, 255, 249), Color3.fromRGB(92, 246, 208), Color3.fromRGB(20, 168, 148) },
    { Color3.fromRGB(255, 252, 224), Color3.fromRGB(255, 218, 98), Color3.fromRGB(246, 152, 36) },
    { Color3.fromRGB(255, 242, 198), Color3.fromRGB(255, 154, 48), Color3.fromRGB(236, 78, 24) }
};
local u8 = {
    Color3.fromRGB(130, 255, 224),
    Color3.fromRGB(255, 230, 118),
    Color3.fromRGB(255, 148, 42),
    Color3.fromRGB(244, 255, 248)
};

local function loopColor(p9: table, p10: number) -- Line: 96
    local v11 = p10 % 1 * #p9;
    local math_floor_ret = math.floor(v11);

    return p9[math_floor_ret + 1]:Lerp(p9[(math_floor_ret + 1) % #p9 + 1], v11 - math_floor_ret);
end;

local function rampColor(p12: table, p13: number) -- Line: 102
    local v14 = math.clamp(p13, 0, 1) * (#p12 - 1);
    local math_floor_ret = math.floor(v14);
    local math_min_ret = math.min(#p12 - 2, math_floor_ret);

    return p12[math_min_ret + 1]:Lerp(p12[math_min_ret + 2], v14 - math_min_ret);
end;

local function letterGradient(p15: number, p16: number, p17: number, p18: number) -- Line: 108
    -- upvalues: u5 (copy), u6 (copy), Color3_new_ret (copy)
    local v19 = p16 / 1.85 - p15 / 62;
    local v20 = u5;
    local v21 = v19 % 1 * #v20;
    local math_floor_ret = math.floor(v21);
    local v22 = v20[math_floor_ret + 1]:Lerp(v20[(math_floor_ret + 1) % #v20 + 1], v21 - math_floor_ret);
    local v23 = u6;
    local v24 = (v19 + 0.24) % 1 * #v23;
    local math_floor_ret2 = math.floor(v24);
    local v25 = v23[math_floor_ret2 + 1]:Lerp(v23[(math_floor_ret2 + 1) % #v23 + 1], v24 - math_floor_ret2);

    if p18 > 0 then
        v22 = v22:Lerp(Color3_new_ret, (math.min(1, p18 * 0.72)));
        v25 = v25:Lerp(Color3.fromRGB(255, 224, 118), (math.min(1, p18 * 0.65)));
    end;

    if p17 > 0 then
        v22 = v22:Lerp(Color3_new_ret, p17);
        v25 = v25:Lerp(Color3.fromRGB(214, 255, 238), p17 * 0.9);
    end;

    local v26 = v22:Lerp(v25, 0.48);

    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v22),
        ColorSequenceKeypoint.new(0.26, v22),
        ColorSequenceKeypoint.new(0.54, v26),
        ColorSequenceKeypoint.new(0.8, v25),
        ColorSequenceKeypoint.new(1, v25)
    });
end;

local function flareEnvelope(p27: number) -- Line: 130
    if p27 >= 0.22 then
        return p27 < 0.62 and 1 or (p27 >= 1.35 and 0 or 1 - (p27 - 0.62) / 0.7300000000000001);
    end;

    local v28 = p27 / 0.22;

    return v28 * v28 * (3 - v28 * 2);
end;

local function makeGlow(p29: userdata, p30, p31: number) -- Line: 142
    -- upvalues: u4 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u4;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = p30;
    ImageLabel.ZIndex = p31;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p29;

    return ImageLabel;
end;

local function makeDiamondSpark(p32: userdata, p33: number, p34, p35: number) -- Line: 156
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(p33, p33);
    Frame.BackgroundColor3 = p34;
    Frame.BorderSizePixel = 0;
    Frame.Rotation = 45;
    Frame.ZIndex = p35;
    Frame.Visible = false;
    Frame.Parent = p32;

    return Frame;
end;

local u36 = {};
local u37 = {};
local u38 = {};

local function measureGlyphs(u39: string, u40: userdata, u41: number, u42: string, p43: function) -- Line: 174
    -- upvalues: u36 (copy), u38 (copy), TextService (copy), u37 (copy)
    local v44 = u36[u39];

    if v44 then
        p43(v44);

        return;
    end;

    local v45 = u38[u39];

    if v45 then
        table.insert(v45, p43);

        return;
    end;

    u38[u39] = { p43 };
    task.spawn(function() -- Line: 186
        -- upvalues: u40 (copy), u41 (copy), TextService (ref), u42 (copy), u37 (ref), u38 (ref), u39 (copy), u36 (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Font = u40;
        GetTextBoundsParams.Size = u41;
        GetTextBoundsParams.Width = 4000;

        local function width(p46: string) -- Line: 191
            -- upvalues: GetTextBoundsParams (copy), TextService (ref)
            GetTextBoundsParams.Text = p46;
            local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

            if success and result then
                return result.X;
            end;

            return nil;
        end;

        local v47 = tostring(u40.Family) .. ":" .. tostring(u40.Weight.Value) .. ":" .. tostring(u41) .. ":";
        local v48 = "";
        local v49 = {};
        local v50 = false;

        for _, v in utf8.codes(u42) do
            local utf8_char_ret = utf8.char(v);
            v48 = v48 .. utf8_char_ret;

            if utf8_char_ret ~= " " then
                local v51 = v47 .. utf8_char_ret;
                local v52 = u37[v51];

                if not v52 then
                    GetTextBoundsParams.Text = utf8_char_ret;
                    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

                    if success and result then
                        v52 = result.X;
                    else
                        v52 = nil;
                    end;
                end;

                GetTextBoundsParams.Text = v48;
                local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
                local v53;

                if success and result then
                    v53 = result.X;
                else
                    v53 = nil;
                end;

                if not (v52 and v53) then
                    v50 = true;
                    break;
                end;

                u37[v51] = v52;
                local v54 = {
                    char = utf8_char_ret,
                    x = math.floor(v53 - v52 + 0.5),
                    w = math.ceil(v52)
                };
                table.insert(v49, v54);
            end;
        end;

        local v55 = u38[u39];
        u38[u39] = nil;

        if v50 or not v55 then
            return;
        end;

        u36[u39] = v49;

        for _, v in ipairs(v55) do
            v(v49);
        end;
    end);
end;

local u56 = {};
local u57 = nil;

local function buildHenshinCrest(p58: userdata, p59: number, p60: number) -- Line: 277
    -- upvalues: u4 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), u2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "FireflyHenshinCrest";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0, 0.5);
    Frame.Size = UDim2.fromOffset(p59, p59);
    Frame.ZIndex = p60;
    Frame.Visible = false;
    Frame.Parent = p58;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "CoronaOuter";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1.65, 1.65);
    ImageLabel.Image = u4;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = Color3_fromRGB_ret2;
    ImageLabel.ImageTransparency = 0.28;
    ImageLabel.ZIndex = p60;
    ImageLabel.Parent = Frame;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "CoronaInner";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel2.Size = UDim2.fromScale(1.25, 1.25);
    ImageLabel2.Image = u4;
    ImageLabel2.ImageRectOffset = Vector2_new_ret;
    ImageLabel2.ImageRectSize = Vector2_new_ret2;
    ImageLabel2.ImageColor3 = Color3_fromRGB_ret3;
    ImageLabel2.ImageTransparency = 0.36;
    ImageLabel2.ZIndex = p60 + 1;
    ImageLabel2.Parent = Frame;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "Device";
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel3.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel3.Size = UDim2.fromScale(1, 1);
    ImageLabel3.Image = u2;
    ImageLabel3.ImageRectOffset = Vector2.new(0, 0);
    ImageLabel3.ImageRectSize = Vector2.new(48, 48);
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel3.ZIndex = p60 + 2;
    ImageLabel3.Parent = Frame;

    return Frame, ImageLabel, ImageLabel2, ImageLabel3;
end;

local function buildHairClip(p61: userdata, p62: number, p63: number) -- Line: 331
    -- upvalues: u4 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), u3 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "FireflyHairClip";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(p62, p62);
    Frame.ZIndex = p63;
    Frame.Visible = false;
    Frame.Parent = p61;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "ClipHalo";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.45);
    ImageLabel.Size = UDim2.fromScale(1.38, 1.38);
    ImageLabel.Image = u4;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = Color3.fromRGB(132, 252, 224);
    ImageLabel.ImageTransparency = 0.44;
    ImageLabel.ZIndex = p63;
    ImageLabel.Parent = Frame;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Clip";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel2.Size = UDim2.fromScale(1, 1);
    ImageLabel2.Image = u3;
    ImageLabel2.ImageRectOffset = Vector2.new(0, 0);
    ImageLabel2.ImageRectSize = Vector2.new(48, 48);
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = p63 + 1;
    ImageLabel2.Parent = Frame;

    return Frame, ImageLabel, ImageLabel2;
end;

local function clearLetters(p64: table) -- Line: 371
    for _, v in ipairs(p64.letters) do
        if v.slot then
            v.slot:Destroy();
        else
            v.halo:Destroy();
            v.label:Destroy();
        end;
    end;

    table.clear(p64.letters);
end;

local function clearVfx(p65: table) -- Line: 383
    for _, v in ipairs(p65.streams) do
        v.frame:Destroy();
    end;

    table.clear(p65.streams);

    for _, v in ipairs(p65.sparks) do
        v.obj:Destroy();
    end;

    table.clear(p65.sparks);
end;

local function rebuildVfx(p66: table) -- Line: 390
    -- upvalues: clearVfx (copy), u8 (copy), u4 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), makeDiamondSpark (copy), u7 (copy)
    clearVfx(p66);
    local v67 = p66.frontLayer or (p66.container or p66.holder);
    local v68 = p66.mode == "preview" and 10 or 18;

    for i = 1, v68 do
        local v69 = i % 2 == 1;
        local v70 = u8[(i - 1) % #u8 + 1];
        local v71;

        if v69 then
            v71 = p66.mode == "preview" and 7 or i % 3 * 2 + 9;
        else
            v71 = i % 4 == 0 and 4.5 or 3.2;
        end;

        local v72;

        if v69 then
            local v73 = p66.baseZ + 5;
            v72 = Instance.new("ImageLabel");
            v72.AnchorPoint = Vector2.new(0.5, 0.5);
            v72.BackgroundTransparency = 1;
            v72.Image = u4;
            v72.ImageRectOffset = Vector2_new_ret;
            v72.ImageRectSize = Vector2_new_ret2;
            v72.ImageColor3 = v70;
            v72.ZIndex = v73;
            v72.Visible = false;
            v72.Parent = v67;
        else
            v72 = makeDiamondSpark(v67, v71, v70, p66.baseZ + 5);
        end;

        if v69 then
            v72.Size = UDim2.fromOffset(v71, v71);
        end;

        local sparks = p66.sparks;
        local v74 = {
            obj = v72,
            isOrb = v69,
            phase = (i - 1) / math.max(1, v68) * 3.141592653589793 * 2,
            speed = i % 4 * 0.24 + 0.68,
            baseSize = v71,
            drift = (i % 2 == 0 and 1 or -1) * (i % 3 * 2.5 + 4)
        };
        table.insert(sparks, v74);
        local _ = i;
    end;

    if p66.mode == "nameplate" and p66.content then
        local v75 = { 13, 13, 11 };

        for i, v in ipairs(u7) do
            local v76 = v75[i];
            local v77 = i;
            local v78 = v;

            for i2 = 0, v76 - 1 do
                local v79 = i2 / (v76 - 1);
                local math_round_ret = math.round(5 - v79 * 2.8);
                local math_max_ret = math.max(2, math_round_ret);
                local content = p66.content;
                local v80 = math.clamp(v79, 0, 1) * (#v78 - 1);
                local math_floor_ret = math.floor(v80);
                local math_min_ret = math.min(#v78 - 2, math_floor_ret);
                local v81 = makeDiamondSpark(content, math_max_ret, v78[math_min_ret + 1]:Lerp(v78[math_min_ret + 2], v80 - math_min_ret), 0);
                table.insert(p66.streams, {
                    frame = v81,
                    u = v79,
                    baseSize = math_max_ret,
                    streamIdx = v77
                });
                local _ = i2;
            end;
        end;
    end;
end;

local function positionHairClip(p82: table) -- Line: 429
    if p82.mode ~= "nameplate" or not p82.clipWrap then
        return;
    end;

    if p82.textRightX <= 0 then
        p82.clipWrap.Visible = false;

        return;
    end;

    p82.clipWrap.Position = UDim2.new(0, p82.textRightX + 4 + 13, 0.5, -2);
    p82.clipWrap.Visible = p82.worn;
end;

local function buildNameplateLetters(p83: table, p84: table) -- Line: 440
    -- upvalues: clearLetters (copy), Font_new_ret (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), letterGradient (copy)
    clearLetters(p83);
    local baseZ = p83.baseZ;
    local v85 = 0;

    for i, v in ipairs(p84) do
        v85 = math.max(v85, v.x + v.w);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "FFHalo" .. tostring(i);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.AnchorPoint = Vector2.new(0, 0.5);
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.Size = UDim2.fromOffset(0, 30);
        TextLabel.Position = UDim2.new(0, v.x, 0.5, 0);
        TextLabel.FontFace = Font_new_ret;
        TextLabel.TextSize = 20;
        TextLabel.Text = v.char;
        TextLabel.TextColor3 = Color3_fromRGB_ret2;
        TextLabel.ZIndex = baseZ + 1;
        TextLabel.Parent = p83.holder;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = Color3_fromRGB_ret2;
        UIStroke.Thickness = 4.2;
        UIStroke.Transparency = 0.24;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Parent = TextLabel;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "FFChar" .. tostring(i);
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.AnchorPoint = Vector2.new(0, 0.5);
        TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel2.Size = UDim2.fromOffset(0, 30);
        TextLabel2.Position = UDim2.new(0, v.x, 0.5, 0);
        TextLabel2.FontFace = Font_new_ret;
        TextLabel2.TextSize = 20;
        TextLabel2.Text = v.char;
        TextLabel2.TextColor3 = Color3_new_ret;
        TextLabel2.ZIndex = baseZ + 3;
        TextLabel2.Parent = p83.holder;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = Color3_fromRGB_ret;
        UIStroke2.Thickness = 2.2;
        UIStroke2.Transparency = 0.03;
        UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke2.Parent = TextLabel2;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 90;
        UIGradient.Color = letterGradient(v.x, 0, 0, 0);
        UIGradient.Parent = TextLabel2;
        table.insert(p83.letters, {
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

    p83.textRightX = v85;

    if p83.mode == "nameplate" then
        if not p83.clipWrap then
            return;
        end;

        if p83.textRightX <= 0 then
            p83.clipWrap.Visible = false;

            return;
        end;

        p83.clipWrap.Position = UDim2.new(0, p83.textRightX + 4 + 13, 0.5, -2);
        p83.clipWrap.Visible = p83.worn;
    end;
end;

local function buildPreviewLetters(p86: table, p87: string) -- Line: 510
    -- upvalues: clearLetters (copy), Font_new_ret (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), letterGradient (copy)
    clearLetters(p86);
    local lettersFolder = p86.lettersFolder;

    if not lettersFolder then
        return;
    end;

    local baseZ = p86.baseZ;
    local textSize = p86.textSize;
    local math_max_ret = math.max(textSize + 8, 28);
    lettersFolder.Size = UDim2.fromOffset(0, math_max_ret);
    local v88 = 0;
    local v89 = 0;

    for _, v in utf8.codes(p87) do
        v88 = v88 + 1;
        local utf8_char_ret = utf8.char(v);
        local Frame = Instance.new("Frame");
        Frame.Name = "Slot" .. tostring(v88);
        Frame.LayoutOrder = v88;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ClipsDescendants = false;
        Frame.ZIndex = baseZ + 1;
        Frame.Parent = lettersFolder;

        if utf8_char_ret == " " then
            local math_round_ret = math.round(textSize * 0.34);
            local math_max_ret2 = math.max(5, math_round_ret);
            Frame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret);
            v89 = v89 + math_max_ret2;
        else
            Frame.AutomaticSize = Enum.AutomaticSize.X;
            Frame.Size = UDim2.fromOffset(0, math_max_ret);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Sizer";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.AutomaticSize = Enum.AutomaticSize.X;
            TextLabel.Size = UDim2.fromOffset(0, math_max_ret);
            TextLabel.FontFace = Font_new_ret;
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
            TextLabel2.FontFace = Font_new_ret;
            TextLabel2.TextSize = textSize;
            TextLabel2.Text = utf8_char_ret;
            TextLabel2.TextColor3 = Color3_fromRGB_ret2;
            TextLabel2.ZIndex = baseZ + 1;
            TextLabel2.Parent = Frame;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_fromRGB_ret2;
            UIStroke.Thickness = 3.6;
            UIStroke.Transparency = 0.28;
            UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke.Parent = TextLabel2;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Char";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
            TextLabel3.Position = UDim2.new(0.5, 0, 0.5, 0);
            TextLabel3.Size = UDim2.new(1, 8, 1, 0);
            TextLabel3.FontFace = Font_new_ret;
            TextLabel3.TextSize = textSize;
            TextLabel3.Text = utf8_char_ret;
            TextLabel3.TextColor3 = Color3_new_ret;
            TextLabel3.ZIndex = baseZ + 2;
            TextLabel3.Parent = Frame;
            local UIStroke2 = Instance.new("UIStroke");
            UIStroke2.Color = Color3_fromRGB_ret;
            UIStroke2.Thickness = 2.1;
            UIStroke2.Transparency = 0.04;
            UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke2.Parent = TextLabel3;
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Rotation = 90;
            UIGradient.Color = letterGradient(v89, 0, 0, 0);
            UIGradient.Parent = TextLabel3;
            table.insert(p86.letters, {
                slot = Frame,
                halo = TextLabel2,
                haloStroke = UIStroke,
                label = TextLabel3,
                gradient = UIGradient,
                inkStroke = UIStroke2,
                x = v89,
                index = v88
            });
            v89 = v89 + math.round(textSize * 0.58);
        end;
    end;
end;

local function measureNameplateGeometry(p90: table) -- Line: 613
    if not (p90.content and p90.scale) then
        return nil;
    end;

    local AbsolutePosition = p90.content.AbsolutePosition;
    local math_max_ret = math.max(p90.scale.Scale, 0.01);
    local v91 = (p90.holder.AbsolutePosition - AbsolutePosition) / math_max_ret;
    local v92 = p90.holder.AbsoluteSize / math_max_ret;
    local v93 = not p90.padding and 0 or p90.padding.PaddingRight.Offset;
    local v94 = v91.X + math.max(0, (not p90.padding and 0 or p90.padding.PaddingLeft.Offset) - 34);
    local v95 = v91.X + v92.X - v93;
    local v96 = {
        ry = 16,
        cx = (v94 + v95) / 2,
        cy = v91.Y + v92.Y / 2,
        rx = math.max(46, (v95 - v94) / 2 + 16),
        left = v94,
        right = v95
    };
    p90.geometry = v96;

    return v96;
end;

local function stepPlate(p97: table, p98: number) -- Line: 639
    -- upvalues: GraphicsSettings (copy), Workspace (copy), GuiService (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), letterGradient (copy), Color3_new_ret (copy), measureNameplateGeometry (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy)
    if not p97.worn then
        return;
    end;

    local v99 = true;

    if p97.mode == "nameplate" then
        local gui = p97.gui;

        if not (gui and (gui.Parent and (gui.Enabled and not GraphicsSettings.CrowdLite(gui)))) then
            return;
        end;

        local CurrentCamera = Workspace.CurrentCamera;

        if CurrentCamera and (gui.Adornee and gui.Adornee:IsA("BasePart")) then
            local Magnitude = (gui.Adornee.Position - CurrentCamera.CFrame.Position).Magnitude;

            if Magnitude > 115 then
                return;
            end;

            v99 = Magnitude <= 72;
        end;

        if GraphicsSettings.Tier() == "Low" then
            v99 = false;
        end;
    end;

    local v100 = p98 - p97.born;
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v101;

    if ReducedMotionEnabled then
        v101 = 0;
    else
        local v102 = v100 % 3.6;

        if v102 < 0.22 then
            local v103 = v102 / 0.22;
            v101 = v103 * v103 * (3 - v103 * 2);
        else
            v101 = v102 < 0.62 and 1 or (v102 >= 1.35 and 0 or 1 - (v102 - 0.62) / 0.7300000000000001);
        end;
    end;

    local v104 = -9999;
    local math_max_ret = math.max(70, #p97.letters * (p97.textSize * 0.62));

    if not ReducedMotionEnabled then
        local v105 = v100 % 2.15;

        if v105 < 0.44 then
            v104 = v105 / 0.44 * (math_max_ret + 44) - 22;
        elseif v101 > 0.12 then
            local v106 = v100 % 3.6 / 0.72;

            if v106 <= 1 then
                v104 = v106 * (math_max_ret + 56) - 24;
            end;
        end;
    end;

    if p97.crestWrap and p97.crestImg then
        if ReducedMotionEnabled then
            p97.crestImg.ImageRectOffset = Vector2.new(48, 0);
            p97.crestImg.Size = UDim2.fromScale(1, 1);
            p97.crestWrap.Rotation = 0;

            if p97.coronaOuter then
                p97.coronaOuter.Rotation = 0;
                p97.coronaOuter.Size = UDim2.fromScale(1.5, 1.5);
                p97.coronaOuter.ImageTransparency = 0.32;
            end;

            if p97.coronaInner then
                p97.coronaInner.Rotation = 0;
                p97.coronaInner.Size = UDim2.fromScale(1.18, 1.18);
                p97.coronaInner.ImageTransparency = 0.4;
            end;
        else
            local v107 = math.floor(v100 * 7.2) % 4;
            p97.crestImg.ImageRectOffset = Vector2.new(v107 * 48, 0);
            local v108 = math.sin(v100 * 3.4) * 0.08 + 1 + v101 * 0.16;
            p97.crestImg.Size = UDim2.fromScale(v108, v108);
            p97.crestWrap.Rotation = math.sin(v100 * 2.1) * 4.5;

            if p97.coronaOuter then
                p97.coronaOuter.Rotation = v100 * (v101 * 110 + 54) % 360;
                local v109 = math.sin(v100 * 3) * 0.18 + 1.52 + v101 * 0.42;
                p97.coronaOuter.Size = UDim2.fromScale(v109, v109);
                p97.coronaOuter.ImageColor3 = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret3, v101 * 0.45 + 0.35);
                local coronaOuter = p97.coronaOuter;
                local v110 = 0.3 - v101 * 0.24 + math.sin(v100 * 3.6) * 0.12;
                coronaOuter.ImageTransparency = math.clamp(v110, 0.04, 0.7);
            end;

            if p97.coronaInner then
                p97.coronaInner.Rotation = -v100 * (v101 * 130 + 82) % 360;
                local v111 = math.cos(v100 * 3.8) * 0.14 + 1.18 + v101 * 0.34;
                p97.coronaInner.Size = UDim2.fromScale(v111, v111);
                local coronaInner = p97.coronaInner;
                local v112 = 0.38 - v101 * 0.28 + math.cos(v100 * 4.1) * 0.12;
                coronaInner.ImageTransparency = math.clamp(v112, 0.06, 0.75);
            end;
        end;
    end;

    if p97.clipWrap and p97.clipImg then
        if ReducedMotionEnabled then
            p97.clipImg.ImageRectOffset = Vector2.new(0, 0);
            p97.clipWrap.Rotation = -2;
            p97.clipImg.Size = UDim2.fromScale(1, 1);

            if p97.clipHalo then
                p97.clipHalo.ImageTransparency = 0.48;
            end;
        else
            local v113 = math.floor(v100 * 6) % 4;
            p97.clipImg.ImageRectOffset = Vector2.new(v113 * 48, 0);
            p97.clipWrap.Rotation = math.sin(v100 * 2.5) * 3.5 + -2 + v101 * 2.2;
            local v114 = math.sin(v100 * 2.8 + 1.1) * 0.05 + 1 + v101 * 0.1;
            p97.clipImg.Size = UDim2.fromScale(v114, v114);

            if p97.clipHalo then
                local v115 = math.sin(v100 * 3.2) * 0.14 + 1.32 + v101 * 0.28;
                p97.clipHalo.Size = UDim2.fromScale(v115, v115);
                local clipHalo = p97.clipHalo;
                local v116 = 0.46 - v101 * 0.26 + math.sin(v100 * 2.9) * 0.12;
                clipHalo.ImageTransparency = math.clamp(v116, 0.1, 0.78);
            end;
        end;
    end;

    local v117 = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret3, math.sin(v100 * 1.9) * 0.5 + 0.5);

    for _, v in ipairs(p97.letters) do
        local v118 = 0;

        if not ReducedMotionEnabled then
            local math_abs_ret = math.abs(v.x - v104);

            if math_abs_ret < 26 then
                v118 = (1 - math_abs_ret / 26) ^ 2;
            end;
        end;

        v.gradient.Color = letterGradient(v.x, ReducedMotionEnabled and 0 or v100, v118, v101);
        local v119;

        if v101 > 0.15 then
            v119 = v117:Lerp(Color3_new_ret, v101 * 0.55);
        else
            v119 = v117;
        end;

        v.haloStroke.Color = v119;
        v.halo.TextColor3 = v119;
        v.haloStroke.Transparency = math.clamp(0.24 - v118 * 0.2 - v101 * 0.18, 0.03, 0.65);
        local v120, v121;

        if ReducedMotionEnabled then
            v120 = 0;
            v121 = 0;
        else
            local v122 = v100 * 3.2 - v.index * 0.42;
            v120 = math.sin(v122) * 2 - v118 * 2.4 - v101 * 1.5;
            v121 = math.cos(v122 * 0.85) * 2.4 + v118 * (v.index % 2 == 0 and 2.2 or -2.2);
        end;

        if v.slot then
            v.label.Position = UDim2.new(0.5, 0, 0.5, v120);
            v.halo.Position = UDim2.new(0.5, 0, 0.5, v120);
            v.label.Rotation = v121;
            v.halo.Rotation = v121;
        else
            v.label.Position = UDim2.new(0, v.x, 0.5, v120);
            v.halo.Position = UDim2.new(0, v.x, 0.5, v120);
            v.label.Rotation = v121;
            v.halo.Rotation = v121;
        end;
    end;

    if p97.mode ~= "nameplate" then
        local container = p97.container;

        if container then
            local math_max_ret2 = math.max(90, container.AbsoluteSize.X);
            local math_max_ret3 = math.max(28, container.AbsoluteSize.Y);

            for _, v in ipairs(p97.sparks) do
                if ReducedMotionEnabled then
                    v.obj.Visible = false;
                else
                    local v123 = (v100 * v.speed * 0.42 + v.phase / 6.283185307179586) % 1;
                    local v124 = v.phase / 6.283185307179586 * math_max_ret2 + math.sin(v100 * 2.2 + v.phase) * 4;
                    local v125 = 1 - math.sin(v123 * 3.141592653589793) * 0.92;
                    local math_clamp_ret = math.clamp(v125, 0.06, 0.98);
                    v.obj.Visible = true;
                    v.obj.Position = UDim2.fromOffset(math.round(v124), (math.round(math_max_ret3 * 0.88 - v123 * (math_max_ret3 * 0.82))));

                    if v.isOrb then
                        v.obj.ImageTransparency = math_clamp_ret;
                    else
                        v.obj.BackgroundTransparency = math_clamp_ret;
                    end;
                end;
            end;
        end;

        return;
    end;

    local v126 = p97.geometry or measureNameplateGeometry(p97);

    if not v126 then
        return;
    end;

    local v127 = v126.right - v126.left;

    if p97.wash then
        p97.wash.Visible = v99;

        if v99 then
            p97.wash.Position = UDim2.fromOffset(v126.cx, v126.cy);
            p97.wash.Size = UDim2.fromOffset(v127 + 44 + v101 * 20, v101 * 14 + 36);
            p97.wash.ImageColor3 = Color3_fromRGB_ret4:Lerp(Color3_fromRGB_ret5, v101 * 0.45 + 0.35);
            local wash = p97.wash;
            local v128 = 0.7 - v101 * 0.32 - math.sin(v100 * 2.6) * 0.08;
            wash.ImageTransparency = math.clamp(v128, 0.24, 0.88);
        end;
    end;

    if p97.wingGlowL and p97.wingGlowR then
        local v129;

        if v99 then
            v129 = not ReducedMotionEnabled;
        else
            v129 = v99;
        end;

        p97.wingGlowL.Visible = v129;
        p97.wingGlowR.Visible = v129;

        if v129 then
            local v130 = v127 * 0.46 + 10 + v101 * 18;
            local v131 = v101 * 30 + 36 + math.sin(v100 * 3.1) * 5;
            local v132 = v101 * 14 + 18;
            local v133 = 0.78 - v101 * 0.46 - math.sin(v100 * 2.4) * 0.08;
            local math_clamp_ret = math.clamp(v133, 0.18, 0.92);
            p97.wingGlowL.Position = UDim2.fromOffset(math.round(v126.cx - v130), (math.round(v126.cy - 2)));
            p97.wingGlowL.Size = UDim2.fromOffset(math.round(v131), (math.round(v132)));
            p97.wingGlowL.Rotation = -14 - v101 * 8;
            p97.wingGlowL.ImageTransparency = math_clamp_ret;
            p97.wingGlowR.Position = UDim2.fromOffset(math.round(v126.cx + v130), (math.round(v126.cy - 2)));
            p97.wingGlowR.Size = UDim2.fromOffset(math.round(v131), (math.round(v132)));
            p97.wingGlowR.Rotation = v101 * 8 + 14;
            p97.wingGlowR.ImageTransparency = math_clamp_ret;
        end;
    end;

    for _, v in ipairs(p97.streams) do
        if v99 and not ReducedMotionEnabled then
            local v134, v135, v136;

            if v.streamIdx == 1 then
                local v137 = v100 * 2.85 - v.u * 1.25;
                v134 = v126.cx + math.cos(v137) * v126.rx;
                v135 = v126.cy + math.sin(v137) * v126.ry;
                v136 = math.sin(v137);
            elseif v.streamIdx == 2 then
                local v138 = v100 * 2.85 + 3.141592653589793 - v.u * 1.25;
                local v139 = math.cos(v138) * (v126.rx * 1.04);
                local v140 = math.sin(v138) * (v126.ry * 0.96);
                v134 = v126.cx + v139 * 0.97 - v140 * 0.22;
                v135 = v126.cy + v139 * 0.14 + v140 * 0.97;
                v136 = math.sin(v138);
            else
                local v141 = -v100 * 3.4 + 1.2 + v.u * 1.05;
                v134 = v126.cx + math.cos(v141) * (v126.rx * 0.92);
                v135 = v126.cy + math.sin(v141 * 2) * (v126.ry * 0.85);
                v136 = math.cos(v141 + 0.6);
            end;

            v.frame.Visible = true;
            v.frame.ZIndex = v136 < 0 and 0 or p97.baseZ + 6;
            v.frame.Position = UDim2.fromOffset(math.round(v134), (math.round(v135)));
            local math_max_ret2 = math.max(1.5, v.baseSize * (0.72 + 0.42 * ((v136 + 1) * 0.5) + v101 * 0.18));
            v.frame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret2);
            v.frame.BackgroundTransparency = math.clamp(v.u * 0.8 + (v136 < 0 and 0.22 or 0) - v101 * 0.12, 0, 0.95);
        else
            v.frame.Visible = false;
        end;
    end;

    for _, v in ipairs(p97.sparks) do
        if v99 and not ReducedMotionEnabled then
            local v142 = (v100 * v.speed * 0.42 + v.phase / 6.283185307179586) % 1;
            local v143 = v126.left + v.phase * 41.7 % math.max(24, v127) + math.sin(v100 * 2.6 + v.phase) * v.drift;
            local v144 = v126.cy + 14 - v142 * 38;
            local v145 = 1 - math.sin(v142 * 3.141592653589793) * (v101 * 0.06 + 0.94);
            local math_clamp_ret = math.clamp(v145, 0.04, 0.98);
            v.obj.Visible = true;
            v.obj.Position = UDim2.fromOffset(math.round(v143), (math.round(v144)));

            if v.isOrb then
                local obj = v.obj;
                local v146 = math.sin(v100 * 5.2 + v.phase) * 0.34 + 0.82;
                obj.Size = UDim2.fromOffset(math.round(v.baseSize * v146), (math.round(v.baseSize * v146)));
                obj.ImageTransparency = math_clamp_ret;
            else
                local obj = v.obj;
                obj.Rotation = math.sin(v100 * 3 + v.phase) * 28 + 45;
                obj.BackgroundTransparency = math_clamp_ret;
            end;
        else
            v.obj.Visible = false;
        end;
    end;
end;

local function ensureStepper() -- Line: 887
    -- upvalues: u57 (ref), RunService (copy), u56 (copy), stepPlate (copy)
    if u57 or not RunService:IsClient() then
        return;
    end;

    u57 = RunService.RenderStepped:Connect(function() -- Line: 889
        -- upvalues: u56 (ref), stepPlate (ref), u57 (ref)
        local os_clock_ret = os.clock();

        for i in pairs(u56) do
            if i.mode == "preview" and not (i.container and i.container.Parent) then
                u56[i] = nil;
            else
                stepPlate(i, os_clock_ret);
            end;
        end;

        if next(u56) == nil and u57 then
            u57:Disconnect();
            u57 = nil;
        end;
    end);
end;

function v1.new(p147: userdata, p148: userdata, p149: userdata, p150: userdata, p151: userdata, p152: userdata, p153: userdata, p154: function) -- Line: 905
    -- upvalues: Color3_fromRGB_ret4 (copy), u4 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), buildHenshinCrest (copy), buildHairClip (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "FireflyBack";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 0;
    Frame.Visible = false;
    Frame.Parent = p148;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "FireflyFront";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 8;
    Frame2.Visible = false;
    Frame2.Parent = p148;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u4;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = Color3_fromRGB_ret4;
    ImageLabel.ZIndex = 1;
    ImageLabel.Visible = false;
    ImageLabel.Parent = Frame;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = u4;
    ImageLabel2.ImageRectOffset = Vector2_new_ret;
    ImageLabel2.ImageRectSize = Vector2_new_ret2;
    ImageLabel2.ImageColor3 = Color3_fromRGB_ret2;
    ImageLabel2.ZIndex = 2;
    ImageLabel2.Visible = false;
    ImageLabel2.Parent = Frame;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Image = u4;
    ImageLabel3.ImageRectOffset = Vector2_new_ret;
    ImageLabel3.ImageRectSize = Vector2_new_ret2;
    ImageLabel3.ImageColor3 = Color3_fromRGB_ret3;
    ImageLabel3.ZIndex = 2;
    ImageLabel3.Visible = false;
    ImageLabel3.Parent = Frame;
    local v155, v156, v157, v158 = buildHenshinCrest(p151, 28, 3);
    v155.Position = UDim2.new(0, -34, 0.5, 0);
    local v159, v160, v161 = buildHairClip(p151, 26, 6);
    local FireflyPad = p151:FindFirstChild("FireflyPad");

    if not FireflyPad then
        FireflyPad = Instance.new("UIPadding");
        FireflyPad.Name = "FireflyPad";
        FireflyPad.Parent = p151;
    end;

    local u162 = {
        mode = "nameplate",
        textRightX = 0,
        worn = false,
        text = "",
        textSize = 20,
        baseZ = 2,
        geometry = nil,
        gui = p147,
        content = p148,
        scale = p149,
        holder = p151,
        name = p152,
        shadow = p153,
        padding = FireflyPad,
        onLayout = p154,
        crestWrap = v155,
        coronaOuter = v156,
        coronaInner = v157,
        crestImg = v158,
        clipWrap = v159,
        clipHalo = v160,
        clipImg = v161,
        backLayer = Frame,
        frontLayer = Frame2,
        wash = ImageLabel,
        wingGlowL = ImageLabel2,
        wingGlowR = ImageLabel3,
        letters = {},
        streams = {},
        sparks = {},
        born = os.clock()
    };

    local function remeasure() -- Line: 982
        -- upvalues: u162 (copy)
        u162.geometry = nil;
    end;

    p151:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    p150:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);

    return u162;
end;

function v1.Active(p163: table) -- Line: 988
    return p163.worn and #p163.letters > 0;
end;

function v1.Set(p164: table, p165: boolean) -- Line: 992
    -- upvalues: u56 (copy), clearLetters (copy), clearVfx (copy), Font_new_ret (copy), rebuildVfx (copy), u57 (ref), RunService (copy), stepPlate (copy)
    if p164.worn == p165 then
        return;
    end;

    p164.worn = p165;
    p164.geometry = nil;

    if not p165 then
        u56[p164] = nil;
        clearLetters(p164);
        clearVfx(p164);

        if p164.crestWrap then
            p164.crestWrap.Visible = false;
        end;

        if p164.clipWrap then
            p164.clipWrap.Visible = false;
        end;

        if p164.backLayer then
            p164.backLayer.Visible = false;
        end;

        if p164.frontLayer then
            p164.frontLayer.Visible = false;
        end;

        if p164.padding then
            p164.padding.PaddingLeft = UDim.new(0, 0);
            p164.padding.PaddingRight = UDim.new(0, 0);
        end;

        if p164.name then
            p164.name.FontFace = Font_new_ret;
            p164.name.TextSize = 15;
        end;

        if p164.shadow then
            p164.shadow.FontFace = Font_new_ret;
            p164.shadow.TextSize = 15;
        end;

        return;
    end;

    p164.born = os.clock();
    p164.textSize = 20;

    if p164.crestWrap then
        p164.crestWrap.Position = UDim2.new(0, -34, 0.5, 0);
        p164.crestWrap.Visible = true;
    end;

    if p164.backLayer then
        p164.backLayer.Visible = true;
    end;

    if p164.frontLayer then
        p164.frontLayer.Visible = true;
    end;

    if p164.padding then
        p164.padding.PaddingLeft = UDim.new(0, 46);
        p164.padding.PaddingRight = UDim.new(0, 12);
    end;

    if p164.name then
        p164.name.FontFace = Font_new_ret;
        p164.name.TextSize = 20;
    end;

    if p164.shadow then
        p164.shadow.FontFace = Font_new_ret;
        p164.shadow.TextSize = 20;
    end;

    rebuildVfx(p164);
    u56[p164] = true;

    if not u57 then
        if not RunService:IsClient() then
            return;
        end;

        u57 = RunService.RenderStepped:Connect(function() -- Line: 889
            -- upvalues: u56 (ref), stepPlate (ref), u57 (ref)
            local os_clock_ret = os.clock();

            for i in pairs(u56) do
                if i.mode == "preview" and not (i.container and i.container.Parent) then
                    u56[i] = nil;
                else
                    stepPlate(i, os_clock_ret);
                end;
            end;

            if next(u56) == nil and u57 then
                u57:Disconnect();
                u57 = nil;
            end;
        end);
    end;
end;

function v1.SetText(u166: table, u167: string) -- Line: 1046
    -- upvalues: measureGlyphs (copy), Font_new_ret (copy), buildNameplateLetters (copy)
    if not u166.worn then
        return;
    end;

    if u166.text == u167 and #u166.letters > 0 then
        return;
    end;

    u166.text = u167;
    u166.geometry = nil;
    measureGlyphs("firefly:" .. tostring(20) .. ":" .. u167, Font_new_ret, 20, u167, function(p168) -- Line: 1052
        -- upvalues: u166 (copy), u167 (copy), buildNameplateLetters (ref)
        if not u166.worn or u166.text ~= u167 then
            return;
        end;

        buildNameplateLetters(u166, p168);

        if u166.onLayout then
            u166.onLayout();
        end;
    end);
end;

function v1.AttachPreview(p169: userdata, p170: string, p171: number?, p172: number?, p173: boolean?, p174: boolean?) -- Line: 1060
    -- upvalues: buildHenshinCrest (copy), buildHairClip (copy), buildPreviewLetters (copy), rebuildVfx (copy), u56 (copy), u57 (ref), RunService (copy), stepPlate (copy)
    local v175 = p171 or 16;

    if typeof(p172) ~= "number" then
        p172 = (p169.ZIndex or 5) + 1;
    end;

    local v176 = p173 == true;
    local math_round_ret = math.round(v175 * 1.45);
    local math_max_ret = math.max(22, math_round_ret);
    local math_round_ret2 = math.round(v175 * 1.5);
    local math_max_ret2 = math.max(22, math_round_ret2);
    local Frame = Instance.new("Frame");
    Frame.Name = "FireflyTitlePreview";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ClipsDescendants = v176;
    Frame.ZIndex = p172;
    Frame.Parent = p169;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Row";
    Frame2.BackgroundTransparency = 1;
    Frame2.AnchorPoint = Vector2.new(v176 and 0 or 0.5, 0.5);
    Frame2.Position = UDim2.fromScale(v176 and 0 or 0.5, 0.5);
    Frame2.AutomaticSize = Enum.AutomaticSize.XY;
    Frame2.ZIndex = p172 + 1;
    Frame2.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    local v177;

    if v176 then
        v177 = Enum.HorizontalAlignment.Left;
    else
        v177 = Enum.HorizontalAlignment.Center;
    end;

    UIListLayout.HorizontalAlignment = v177;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 5);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame2;
    local v178, v179, v180, v181;

    if p174 == nil and true or p174 then
        v178, v179, v180, v181 = buildHenshinCrest(Frame2, math_max_ret, p172 + 1);
        v178.LayoutOrder = 1;
        v178.AnchorPoint = Vector2.new(0, 0);
        v178.Visible = true;
    else
        v180 = nil;
        v181 = nil;
        v178 = nil;
        v179 = nil;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Letters";
    Frame3.LayoutOrder = 2;
    Frame3.BackgroundTransparency = 1;
    Frame3.AutomaticSize = Enum.AutomaticSize.X;
    Frame3.Size = UDim2.fromOffset(0, v175 + 8);
    Frame3.ZIndex = p172 + 1;
    Frame3.Parent = Frame2;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Parent = Frame3;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "ClipSlot";
    Frame4.LayoutOrder = 3;
    Frame4.BackgroundTransparency = 1;
    Frame4.Size = UDim2.fromOffset(math_max_ret2, math_max_ret2);
    Frame4.ZIndex = p172 + 2;
    Frame4.Parent = Frame2;
    local v182, v183, v184 = buildHairClip(Frame4, math_max_ret2, p172 + 2);
    v182.Position = UDim2.new(0.5, 0, 0.5, -2);
    v182.Visible = true;
    local u185 = {
        mode = "preview",
        textRightX = 0,
        worn = true,
        geometry = nil,
        holder = Frame2,
        container = Frame,
        lettersFolder = Frame3,
        crestWrap = v178,
        coronaOuter = v179,
        coronaInner = v180,
        crestImg = v181,
        clipWrap = v182,
        clipHalo = v183,
        clipImg = v184,
        letters = {},
        streams = {},
        sparks = {},
        text = p170,
        textSize = v175,
        baseZ = p172 + 1,
        born = os.clock()
    };
    buildPreviewLetters(u185, p170);
    rebuildVfx(u185);
    u56[u185] = true;

    if not u57 and RunService:IsClient() then
        u57 = RunService.RenderStepped:Connect(function() -- Line: 889
            -- upvalues: u56 (ref), stepPlate (ref), u57 (ref)
            local os_clock_ret = os.clock();

            for i in pairs(u56) do
                if i.mode == "preview" and not (i.container and i.container.Parent) then
                    u56[i] = nil;
                else
                    stepPlate(i, os_clock_ret);
                end;
            end;

            if next(u56) == nil and u57 then
                u57:Disconnect();
                u57 = nil;
            end;
        end);
    end;

    Frame.Destroying:Once(function() -- Line: 1164
        -- upvalues: u56 (ref), u185 (copy)
        u56[u185] = nil;
        u185.worn = false;
    end);

    return u185;
end;

function v1.Destroy(p186: table) -- Line: 1172
    -- upvalues: u56 (copy), clearLetters (copy), clearVfx (copy)
    u56[p186] = nil;
    p186.worn = false;
    clearLetters(p186);
    clearVfx(p186);

    if p186.backLayer then
        p186.backLayer:Destroy();
    end;

    if p186.frontLayer then
        p186.frontLayer:Destroy();
    end;

    if p186.crestWrap then
        p186.crestWrap:Destroy();
    end;

    if p186.clipWrap then
        p186.clipWrap:Destroy();
    end;
end;

return v1;