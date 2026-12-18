-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local AssetImages = require(script.Parent.AssetImages);
local GraphicsSettings = require(script.Parent.GraphicsSettings);
local u1 = AssetImages.Get("supporter_titles.png");
local Vector2_new_ret = Vector2.new(14, 12);
local u2 = {
    { Vector2.new(0, 0), Vector2.new(14, 0) },
    { Vector2.new(28, 0), Vector2.new(42, 0) }
};
local u3 = { Vector2.new(59, 3), Vector2.new(73, 3) };
local Vector2_new_ret2 = Vector2.new(7, 6);
local Vector2_new_ret3 = Vector2.new(28, 16);
local Vector2_new_ret4 = Vector2.new(7, 2);
local Vector2_new_ret5 = Vector2.new(84, 0);
local Vector2_new_ret6 = Vector2.new(12, 12);
local Color3_fromRGB_ret = Color3.fromRGB(240, 241, 199);
local Color3_fromRGB_ret2 = Color3.fromRGB(174, 205, 199);
local Color3_fromRGB_ret3 = Color3.fromRGB(111, 156, 151);
local Color3_fromRGB_ret4 = Color3.fromRGB(22, 58, 64);
local Color3_fromRGB_ret5 = Color3.fromRGB(251, 252, 232);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_fromRGB_ret6 = Color3.fromRGB(4, 12, 20);
local u4 = ("SUPPORTER"):gsub(".", "%0 "):sub(1, -4);
local u5 = ("SUPER"):gsub(".", "%0 "):sub(1, -4);
local NumberSequence_new_ret = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.4, 1),
    NumberSequenceKeypoint.new(0.5, 0.1),
    NumberSequenceKeypoint.new(0.6, 1),
    NumberSequenceKeypoint.new(1, 1)
});
local u6 = {
    Color3.new(1, 1, 1),
    Color3.fromRGB(222, 246, 238),
    Color3.new(1, 1, 1),
    Color3.fromRGB(255, 252, 226)
};
local u7 = {};
local u8 = {
    ATTRIBUTE = "SupporterTitle",
    SUPPORTER = 1,
    SUPER = 2
};
local u9 = { 3, 4, 4, 3, 2, 1, 1, 2 };

for i = 0, 15 do
    local v10 = i / 16 * 2 * 3.141592653589793;
    u7[i + 1] = Vector2.new(math.sin(v10) ^ 3 * 16, -(math.cos(v10) * 13 - math.cos(2 * v10) * 5 - math.cos(3 * v10) * 2 - math.cos(4 * v10)));
    local _ = i;
end;

local function image(p11: userdata, p12: string, p13, p14: number) -- Line: 85
    -- upvalues: u1 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p12;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u1;
    ImageLabel.ImageRectSize = p13;
    ImageLabel.Size = UDim2.fromOffset(p13.X * 2, p13.Y * 2);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p14;
    ImageLabel.Parent = p11;

    return ImageLabel;
end;

local function glowImage(p15: userdata, p16: string, p17: number, p18, p19: number) -- Line: 99
    -- upvalues: u1 (copy), Vector2_new_ret5 (copy), Vector2_new_ret6 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p16;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u1;
    ImageLabel.ImageRectOffset = Vector2_new_ret5;
    ImageLabel.ImageRectSize = Vector2_new_ret6;
    ImageLabel.ImageColor3 = p18;
    ImageLabel.Size = UDim2.fromOffset(p17, p17);
    ImageLabel.ZIndex = p19;
    ImageLabel.Parent = p15;

    return ImageLabel;
end;

local function fly(p20: userdata, p21: number) -- Line: 116
    -- upvalues: glowImage (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy)
    local v22 = glowImage(p20, "FireflyGlow", 9, Color3_fromRGB_ret, p21);
    v22.Visible = false;
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(2, 2);
    Frame.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p21;
    Frame.Visible = false;
    Frame.Parent = p20;

    return {
        shown = false,
        glow = v22,
        core = Frame
    };
end;

local function placeFly(p23: table, p24, p25: number, p26: number?) -- Line: 130
    if not p23.shown then
        p23.shown = true;
        local core = p23.core;
        p23.glow.Visible = true;
        core.Visible = true;
    end;

    local core = p23.core;
    p23.glow.Position = p24;
    core.Position = p24;
    p23.glow.ImageTransparency = 1 - p25 * 0.75;
    p23.core.BackgroundTransparency = 1 - p25;

    if p26 then
        local core2 = p23.core;
        p23.glow.ZIndex = p26;
        core2.ZIndex = p26;
    end;
end;

local function hideFly(p27: table) -- Line: 141
    if not p27.shown then
        return;
    end;

    p27.shown = false;
    local core = p27.core;
    p27.glow.Visible = false;
    core.Visible = false;
end;

local function blink(p28: number, p29: number, p30: number) -- Line: 148
    local v31 = (p28 + p30) % p29 / p29;

    if v31 < 0.1 then
        return v31 / 0.1;
    end;

    return v31 < 0.45 and 1 or (v31 >= 0.7 and 0.08 or 1 - (v31 - 0.45) / 0.25);
end;

local function textLayer(p32: userdata, p33: string, p34: string, p35: number, p36: number, p37: number) -- Line: 157
    -- upvalues: Font_new_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p33;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromOffset(0, p37);
    TextLabel.ZIndex = p36;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = p35;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.Text = p34;
    TextLabel.Parent = p32;

    return TextLabel;
end;

local function row(p38: userdata, p39: string, p40: number) -- Line: 172
    local Frame = Instance.new("Frame");
    Frame.Name = p39;
    Frame.LayoutOrder = p40;
    Frame.BackgroundTransparency = 1;
    Frame.AutomaticSize = Enum.AutomaticSize.X;
    Frame.Size = UDim2.fromOffset(0, 24);
    Frame.Parent = p38;

    return Frame;
end;

local u41 = {};
local u42 = 0;

function u8.new(p43: userdata, p44: userdata, p45: userdata, p46: userdata) -- Line: 221
    -- upvalues: Vector2_new_ret (copy), glowImage (copy), Color3_fromRGB_ret2 (copy), Vector2_new_ret3 (copy), u1 (copy), Vector2_new_ret2 (copy), textLayer (copy), u5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), NumberSequence_new_ret (copy), u4 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "SupporterBadge";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(Vector2_new_ret.X * 2, Vector2_new_ret.Y * 2);
    Frame.Visible = false;
    local v47 = glowImage(Frame, "Halo", 34, Color3_fromRGB_ret2, 1);
    v47.ImageTransparency = 0.72;
    local v48 = Vector2_new_ret3;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Wings";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u1;
    ImageLabel.ImageRectSize = v48;
    ImageLabel.Size = UDim2.fromOffset(v48.X * 2, v48.Y * 2);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 2;
    ImageLabel.Parent = Frame;
    ImageLabel.Visible = false;
    local v49 = Vector2_new_ret;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Heart";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = u1;
    ImageLabel2.ImageRectSize = v49;
    ImageLabel2.Size = UDim2.fromOffset(v49.X * 2, v49.Y * 2);
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = 3;
    ImageLabel2.Parent = Frame;
    local v50 = Vector2_new_ret2;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "Rise";
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Image = u1;
    ImageLabel3.ImageRectSize = v50;
    ImageLabel3.Size = UDim2.fromOffset(v50.X * 2, v50.Y * 2);
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel3.ZIndex = 4;
    ImageLabel3.Parent = Frame;
    ImageLabel3.Visible = false;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "SupporterWord";
    Frame2.BackgroundTransparency = 1;
    Frame2.AutomaticSize = Enum.AutomaticSize.X;
    Frame2.Size = UDim2.fromOffset(0, 24);
    Frame2.Visible = false;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, -2);
    UIListLayout.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Super";
    Frame3.LayoutOrder = 1;
    Frame3.BackgroundTransparency = 1;
    Frame3.AutomaticSize = Enum.AutomaticSize.X;
    Frame3.Size = UDim2.fromOffset(0, 24);
    Frame3.Parent = Frame2;
    Frame3.Size = UDim2.fromOffset(0, 10);
    Frame3.Visible = false;
    local v51 = textLayer(Frame3, "Shadow", u5, 8, 1, 10);
    v51.Position = UDim2.fromOffset(1, 1);
    v51.TextColor3 = Color3_fromRGB_ret6;
    v51.TextTransparency = 0.6;
    local v52 = textLayer(Frame3, "Text", u5, 8, 2, 10);
    v52.TextColor3 = Color3_fromRGB_ret;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 1;
    UIStroke.Color = Color3_fromRGB_ret4;
    UIStroke.Transparency = 0.48;
    UIStroke.Parent = v52;
    local v53 = textLayer(Frame3, "Shine", u5, 8, 3, 10);
    v53.TextColor3 = Color3_fromRGB_ret5;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 18;
    UIGradient.Transparency = NumberSequence_new_ret;
    UIGradient.Offset = Vector2.new(-1, 0);
    UIGradient.Parent = v53;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Main";
    Frame4.LayoutOrder = 2;
    Frame4.BackgroundTransparency = 1;
    Frame4.AutomaticSize = Enum.AutomaticSize.X;
    Frame4.Size = UDim2.fromOffset(0, 24);
    Frame4.Parent = Frame2;
    local v54 = textLayer(Frame4, "Halo", u4, 11, 1, 24);
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Thickness = 2;
    UIStroke2.Color = Color3_fromRGB_ret2;
    UIStroke2.Transparency = 0.85;
    UIStroke2.Parent = v54;
    local v55 = textLayer(Frame4, "Shadow", u4, 11, 2, 24);
    v55.TextColor3 = Color3_fromRGB_ret6;
    v55.TextTransparency = 0.6;
    local v56 = textLayer(Frame4, "Text", u4, 11, 3, 24);
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Rotation = 90;
    UIGradient2.Parent = v56;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.Thickness = 1;
    UIStroke3.Color = Color3_fromRGB_ret4;
    UIStroke3.Transparency = 0.42;
    UIStroke3.Parent = v56;
    local v57 = textLayer(Frame4, "Shine", u4, 11, 4, 24);
    v57.TextColor3 = Color3_fromRGB_ret5;
    local UIGradient3 = Instance.new("UIGradient");
    UIGradient3.Rotation = 18;
    UIGradient3.Transparency = NumberSequence_new_ret;
    UIGradient3.Offset = Vector2.new(-1, 0);
    UIGradient3.Parent = v57;
    local u58 = {
        tier = 0,
        still = false,
        heartFrame = 0,
        wingFrame = 0,
        rowWidth = nil,
        sweeping = false,
        full = false,
        badge = Frame,
        word = Frame2,
        gui = p43,
        content = p44,
        scale = p45,
        plateRow = p46,
        born = os.clock(),
        halo = v47,
        heart = ImageLabel2,
        wings = ImageLabel,
        mini = ImageLabel3,
        superRow = Frame3,
        mainRow = Frame4,
        mainLabels = {
            v54,
            v55,
            v56,
            v57
        },
        smallLabels = { v51, v52, v53 },
        mainText = UIGradient2,
        smallText = v52,
        haloStroke = UIStroke2,
        shine = UIGradient3,
        smallShine = UIGradient,
        near = {},
        swarm = {},
        burst = {}
    };
    p46:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 313
        -- upvalues: u58 (copy)
        u58.rowWidth = nil;
    end);

    return u58;
end;

local function setHeart(p59: table, p60: boolean) -- Line: 317
    -- upvalues: u2 (copy)
    local v61 = p60 and 2 or 1;

    if p59.heartFrame == v61 then
        return;
    end;

    p59.heartFrame = v61;
    p59.heart.ImageRectOffset = u2[p59.tier][v61];
end;

local function setWings(p62: table, p63: number) -- Line: 324
    -- upvalues: Vector2_new_ret3 (copy)
    if p62.wingFrame == p63 then
        return;
    end;

    p62.wingFrame = p63;
    p62.wings.ImageRectOffset = Vector2.new((p63 - 1) * Vector2_new_ret3.X, 12);
end;

local function hideParticles(p64: table) -- Line: 330
    p64.mini.Visible = false;

    for _, v in ipairs(p64.near) do
        if v.shown then
            v.shown = false;
            local core = v.core;
            v.glow.Visible = false;
            core.Visible = false;
        end;
    end;

    for _, v in ipairs(p64.swarm) do
        if v.shown then
            v.shown = false;
            local core = v.core;
            v.glow.Visible = false;
            core.Visible = false;
        end;
    end;

    for _, v in ipairs(p64.burst) do
        if v.shown then
            v.shown = false;
            local core = v.core;
            v.glow.Visible = false;
            core.Visible = false;
        end;
    end;
end;

local function resetShine(p65: table) -- Line: 337
    p65.sweeping = false;
    p65.shine.Offset = Vector2.new(-1, 0);
    p65.smallShine.Offset = Vector2.new(-1, 0);
end;

local function hold(p66: table) -- Line: 344
    -- upvalues: u2 (copy), Vector2_new_ret3 (copy), hideParticles (copy)
    p66.still = true;

    if p66.tier > 0 and p66.heartFrame ~= 1 then
        p66.heartFrame = 1;
        p66.heart.ImageRectOffset = u2[p66.tier][1];
    end;

    if p66.wingFrame ~= 2 then
        p66.wingFrame = 2;
        p66.wings.ImageRectOffset = Vector2.new(1 * Vector2_new_ret3.X, 12);
    end;

    p66.wings.ImageColor3 = Color3.new(1, 1, 1);
    p66.halo.ImageTransparency = 0.72;
    p66.haloStroke.Transparency = 0.85;
    p66.sweeping = false;
    p66.shine.Offset = Vector2.new(-1, 0);
    p66.smallShine.Offset = Vector2.new(-1, 0);
    hideParticles(p66);
end;

function u8.SetTier(p67: table, p68: number?) -- Line: 357
    -- upvalues: u41 (copy), hold (copy), u8 (copy), Vector2_new_ret3 (copy), Vector2_new_ret (copy), Vector2_new_ret4 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u3 (copy), fly (copy), Color3_fromRGB_ret3 (copy)
    local v69 = p68 == 1 and 1 or (p68 == 2 and 2 or 0);

    if v69 == p67.tier then
        return;
    end;

    local v70 = p67.tier < v69;
    p67.tier = v69;
    p67.heartFrame = 0;
    p67.badge.Visible = v69 > 0;
    p67.word.Visible = v69 > 0;
    u41[p67] = v69 > 0 and true or nil;

    if v69 == 0 then
        hold(p67);

        return;
    end;

    local v71 = v69 == u8.SUPER;
    local v72;

    if v71 then
        v72 = Vector2_new_ret3;
    else
        v72 = Vector2_new_ret;
    end;

    p67.badge.Size = UDim2.fromOffset(v72.X * 2, v72.Y * 2);
    p67.wings.Visible = v71;
    local heart = p67.heart;
    local v73;

    if v71 then
        v73 = UDim2.fromOffset(Vector2_new_ret4.X * 2, Vector2_new_ret4.Y * 2);
    else
        v73 = UDim2.new();
    end;

    heart.Position = v73;
    local v74;

    if v71 then
        v74 = (Vector2_new_ret4 + Vector2_new_ret / 2) * 2;
    else
        v74 = Vector2_new_ret / 2 * 2;
    end;

    p67.halo.Position = UDim2.fromOffset(v74.X, v74.Y);
    p67.halo.Size = UDim2.fromOffset(v71 and 40 or 34, v71 and 40 or 34);
    local v75;

    if v71 then
        v75 = Color3_fromRGB_ret;
    else
        v75 = Color3_fromRGB_ret2;
    end;

    p67.halo.ImageColor3 = v75;
    p67.mini.ImageRectOffset = u3[v69];

    if v71 or #p67.near ~= 0 then
        if v71 and #p67.burst == 0 then
            for i = 1, 16 do
                p67.burst[i] = fly(p67.badge, 5);
                local _ = i;
            end;

            for i = 1, 5 do
                p67.swarm[i] = fly(p67.content, 0);
                local _ = i;
            end;
        end;
    else
        p67.near[1] = fly(p67.badge, 5);
        p67.near[2] = fly(p67.badge, 5);
    end;

    p67.superRow.Visible = v71;
    p67.mainRow.Size = UDim2.fromOffset(0, v71 and 14 or 24);

    for _, v in ipairs(p67.mainLabels) do
        v.Size = UDim2.fromOffset(0, v71 and 14 or 24);
        local v76 = v.Name == "Shadow";
        v.Position = UDim2.fromOffset(v76 and 1 or 0, (v71 and 0 or 1) + (v76 and 1 or 0));
    end;

    local mainText = p67.mainText;
    local v77;

    if v71 then
        v77 = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret2);
    else
        v77 = ColorSequence.new(Color3_fromRGB_ret2, Color3_fromRGB_ret3);
    end;

    mainText.Color = v77;
    local v78;

    if v71 then
        v78 = Color3_fromRGB_ret;
    else
        v78 = Color3_fromRGB_ret2;
    end;

    p67.haloStroke.Color = v78;
    hold(p67);
    p67.still = false;

    if v70 then
        p67.born = os.clock();
    end;
end;

function u8.Destroy(p79: table) -- Line: 405
    -- upvalues: u41 (copy)
    u41[p79] = nil;

    for _, v in ipairs(p79.swarm) do
        v.glow:Destroy();
        v.core:Destroy();
    end;
end;

local function smooth(p80: number) -- Line: 413
    return p80 * p80 * (3 - p80 * 2);
end;

function u8.Step(p81: number) -- Line: 415
    -- upvalues: u41 (copy), u42 (ref), GraphicsSettings (copy), GuiService (copy), hold (copy), u8 (copy), hideParticles (copy), u2 (copy), Vector2_new_ret4 (copy), Vector2_new_ret (copy), u9 (copy), Vector2_new_ret3 (copy), u6 (copy), Vector2_new_ret2 (copy), u7 (copy)
    if next(u41) == nil or p81 < u42 then
        return;
    end;

    u42 = p81 + GraphicsSettings.AnimationInterval();
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v82 = GraphicsSettings.ParticleRate();
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i in pairs(u41) do
        local gui = i.gui;

        if gui.Parent then
            if gui.Enabled and not GraphicsSettings.CrowdLite(gui) then
                local Adornee = gui.Adornee;
                local v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145, v146, v147, v148, v149, v150, v151, v152, v153, v154, v155, v156, v157, v158, v159, v160, v161, v162;

                if workspace_CurrentCamera and (Adornee and Adornee:IsA("BasePart")) then
                    v83 = (Adornee.Position - workspace_CurrentCamera.CFrame.Position).Magnitude;

                    if gui.MaxDistance >= v83 then
                        if ReducedMotionEnabled then
                            if not i.still then
                                hold(i);
                            end;
                        else
                            i.still = false;
                            v84 = i.tier == u8.SUPER;

                            if v83 <= 60 then
                                v85 = v82 > 0.05;
                            else
                                v85 = false;
                            end;

                            if i.full and not v85 then
                                hideParticles(i);
                            end;

                            i.full = v85;
                            v86 = p81 - i.born;
                            v87 = math.floor(v86 / 2.6);
                            v88 = v86 - v87 * 2.6;

                            if v84 then
                                v89 = v87 % 2 == 0;
                            else
                                v89 = v84;
                            end;

                            if v88 < 0.1 then
                                v90 = true;
                            elseif v88 >= 0.22 then
                                v90 = v88 < 0.3;
                            else
                                v90 = false;
                            end;

                            v91 = v90 and 2 or 1;

                            if i.heartFrame ~= v91 then
                                i.heartFrame = v91;
                                i.heart.ImageRectOffset = u2[i.tier][v91];
                            end;

                            v92 = math.max(0, 1 - v88 / 0.4);
                            i.halo.ImageTransparency = 0.72 - v92 * 0.32;
                            i.haloStroke.Transparency = 0.85 - v92 * 0.25;
                            v93 = i.badge.Size;

                            if v84 then
                                v94 = (Vector2_new_ret4 + Vector2_new_ret / 2) * 2;
                            else
                                v94 = Vector2_new_ret / 2 * 2;
                            end;

                            v95 = v93.X.Offset / 2;

                            if v84 then
                                v96 = v88 - 0.02;

                                if v89 and (v96 >= 0 and v96 < #u9 * 0.06) then
                                    v97 = u9[math.floor(v96 / 0.06) + 1];
                                else
                                    v97 = math.floor(p81 / 0.09) % 2 + 2;
                                end;

                                if i.wingFrame ~= v97 then
                                    i.wingFrame = v97;
                                    i.wings.ImageRectOffset = Vector2.new((v97 - 1) * Vector2_new_ret3.X, 12);
                                end;

                                v98 = p81 / 6 % 1 * #u6;
                                v99 = math.floor(v98);
                                i.wings.ImageColor3 = u6[v99 + 1]:Lerp(u6[(v99 + 1) % #u6 + 1], v98 - v99);
                                v100 = (v88 - 0.4) / 0.8;

                                if v89 and (v100 >= 0 and v100 <= 1) then
                                    i.sweeping = true;
                                    v101 = Vector2.new(v100 * v100 * (3 - v100 * 2) * 1.3 + -0.65, 0);
                                    v102 = i.shine;
                                    v103 = i.smallShine;
                                    v102.Offset = v101;
                                    v103.Offset = v101;
                                elseif i.sweeping then
                                    i.sweeping = false;
                                    i.shine.Offset = Vector2.new(-1, 0);
                                    i.smallShine.Offset = Vector2.new(-1, 0);
                                end;
                            end;

                            if v88 < 1.1 and not v89 then
                                v104 = v88 / 1.1;
                                i.mini.Visible = true;
                                v105 = i.mini;
                                v106 = UDim2.fromOffset;
                                v107 = v95 - Vector2_new_ret2.X * 2 / 2 + math.sin(v104 * 6) * 2;
                                v105.Position = v106(math.round(v107), (math.round(v94.Y - 14 - v104 * 20)));
                                v108 = i.mini;

                                if v104 < 0.12 then
                                    v109 = 1 - v104 / 0.12;
                                else
                                    v109 = v104 < 0.6 and 0 or (v104 - 0.6) / 0.4;
                                end;

                                v108.ImageTransparency = v109;
                            elseif i.mini.Visible then
                                i.mini.Visible = false;
                            end;

                            if v85 then
                                if v84 then
                                    v110 = i.rowWidth;

                                    if not v110 then
                                        v110 = i.plateRow.AbsoluteSize.X / math.max(i.scale.Scale, 0.01);
                                        i.rowWidth = v110;
                                    end;

                                    v111 = math.round(5 * v82);
                                    v112 = math.clamp(v111, 2, 5);
                                    v113 = i;

                                    for i2, v in ipairs(i.swarm) do
                                        if v112 < i2 then
                                            if v.shown then
                                                v.shown = false;
                                                v114 = v.glow;
                                                v115 = v.core;
                                                v114.Visible = false;
                                                v115.Visible = false;
                                            end;
                                        else
                                            v116 = p81 * 0.9 + (i2 - 1) * 1.2566370614359172;
                                            v117 = math.sin(v116) > 0;
                                            v118 = UDim2.new;
                                            v119 = math.cos(v116) * (v110 / 2 + 8);
                                            v120 = math.round(v119);
                                            v121 = math.sin(v116) * 7 + -1 + math.sin(v116 * 2 + i2) * 1.5;
                                            v122 = v118(0.5, v120, 0.5, (math.round(v121)));
                                            v123 = (p81 + i2 * 0.41) % 1.9 / 1.9;

                                            if v123 < 0.1 then
                                                v124 = v123 / 0.1;
                                            else
                                                v124 = v123 < 0.45 and 1 or (v123 >= 0.7 and 0.08 or 1 - (v123 - 0.45) / 0.25);
                                            end;

                                            v125 = v124 * (v117 and 1 or 0.55);
                                            v126 = v117 and 6 or 0;

                                            if not v.shown then
                                                v.shown = true;
                                                v127 = v.glow;
                                                v128 = v.core;
                                                v127.Visible = true;
                                                v128.Visible = true;
                                            end;

                                            v129 = v.glow;
                                            v130 = v.core;
                                            v129.Position = v122;
                                            v130.Position = v122;
                                            v.glow.ImageTransparency = 1 - v125 * 0.75;
                                            v.core.BackgroundTransparency = 1 - v125;

                                            if v126 then
                                                v131 = v.glow;
                                                v132 = v.core;
                                                v131.ZIndex = v126;
                                                v132.ZIndex = v126;
                                            end;
                                        end;
                                    end;

                                    if v89 and v88 < 1.192 then
                                        for i2, v in ipairs(v113.burst) do
                                            v133 = v88 - (i2 - 1) * 0.012;

                                            if v133 < 0 or v133 > 1 then
                                                if v.shown then
                                                    v.shown = false;
                                                    v134 = v.glow;
                                                    v135 = v.core;
                                                    v134.Visible = false;
                                                    v135.Visible = false;
                                                end;
                                            else
                                                v136 = v133 / 1;
                                                v137 = 1 - (1 - math.min(1, v136 / 0.42)) ^ 3;
                                                v138 = u7[i2];
                                                v139 = v95 + v138.X * 1.15;
                                                v140 = -24 + v138.Y * 1.15 + 4;
                                                v141 = UDim2.fromOffset;
                                                v142 = math.round(v95 + (v139 - v95) * v137);
                                                v143 = v94.Y + (v140 - v94.Y) * v137 + math.max(0, v136 - 0.42) * 6;
                                                v144 = v141(v142, (math.round(v143)));
                                                v145 = v136 < 0.62 and 1 or 1 - (v136 - 0.62) / 0.38;

                                                if not v.shown then
                                                    v.shown = true;
                                                    v146 = v.glow;
                                                    v147 = v.core;
                                                    v146.Visible = true;
                                                    v147.Visible = true;
                                                end;

                                                v148 = v.glow;
                                                v149 = v.core;
                                                v148.Position = v144;
                                                v149.Position = v144;
                                                v.glow.ImageTransparency = 1 - v145 * 0.75;
                                                v.core.BackgroundTransparency = 1 - v145;
                                            end;
                                        end;
                                    else
                                        for i2, v in ipairs(v113.burst) do
                                            if v.shown then
                                                v.shown = false;
                                                v150 = v.glow;
                                                v151 = v.core;
                                                v150.Visible = false;
                                                v151.Visible = false;
                                            end;
                                        end;
                                    end;
                                else
                                    for i2, v in ipairs(i.near) do
                                        v152 = UDim2.fromOffset;
                                        v153 = v95 + math.sin(p81 * 1.3 + i2 * 2.4) * 15;
                                        v154 = math.round(v153);
                                        v155 = v94.Y - 2 + math.sin(p81 * 2.1 + i2 * 1.1) * 8;
                                        v156 = v152(v154, (math.round(v155)));
                                        v157 = (p81 + i2 * 0.8) % 1.7 / 1.7;

                                        if v157 < 0.1 then
                                            v158 = v157 / 0.1;
                                        else
                                            v158 = v157 < 0.45 and 1 or (v157 >= 0.7 and 0.08 or 1 - (v157 - 0.45) / 0.25);
                                        end;

                                        if not v.shown then
                                            v.shown = true;
                                            v159 = v.glow;
                                            v160 = v.core;
                                            v159.Visible = true;
                                            v160.Visible = true;
                                        end;

                                        v161 = v.glow;
                                        v162 = v.core;
                                        v161.Position = v156;
                                        v162.Position = v156;
                                        v.glow.ImageTransparency = 1 - v158 * 0.75;
                                        v.core.BackgroundTransparency = 1 - v158;
                                    end;
                                end;
                            end;
                        end;
                    end;
                else
                    v83 = 0;

                    if ReducedMotionEnabled then
                        if not i.still then
                            hold(i);
                        end;
                    else
                        i.still = false;
                        v84 = i.tier == u8.SUPER;

                        if v83 <= 60 then
                            v85 = v82 > 0.05;
                        else
                            v85 = false;
                        end;

                        if i.full and not v85 then
                            hideParticles(i);
                        end;

                        i.full = v85;
                        v86 = p81 - i.born;
                        v87 = math.floor(v86 / 2.6);
                        v88 = v86 - v87 * 2.6;

                        if v84 then
                            v89 = v87 % 2 == 0;
                        else
                            v89 = v84;
                        end;

                        if v88 < 0.1 then
                            v90 = true;
                        elseif v88 >= 0.22 then
                            v90 = v88 < 0.3;
                        else
                            v90 = false;
                        end;

                        v91 = v90 and 2 or 1;

                        if i.heartFrame ~= v91 then
                            i.heartFrame = v91;
                            i.heart.ImageRectOffset = u2[i.tier][v91];
                        end;

                        v92 = math.max(0, 1 - v88 / 0.4);
                        i.halo.ImageTransparency = 0.72 - v92 * 0.32;
                        i.haloStroke.Transparency = 0.85 - v92 * 0.25;
                        v93 = i.badge.Size;

                        if v84 then
                            v94 = (Vector2_new_ret4 + Vector2_new_ret / 2) * 2;
                        else
                            v94 = Vector2_new_ret / 2 * 2;
                        end;

                        v95 = v93.X.Offset / 2;

                        if v84 then
                            v96 = v88 - 0.02;

                            if v89 and (v96 >= 0 and v96 < #u9 * 0.06) then
                                v97 = u9[math.floor(v96 / 0.06) + 1];
                            else
                                v97 = math.floor(p81 / 0.09) % 2 + 2;
                            end;

                            if i.wingFrame ~= v97 then
                                i.wingFrame = v97;
                                i.wings.ImageRectOffset = Vector2.new((v97 - 1) * Vector2_new_ret3.X, 12);
                            end;

                            v98 = p81 / 6 % 1 * #u6;
                            v99 = math.floor(v98);
                            i.wings.ImageColor3 = u6[v99 + 1]:Lerp(u6[(v99 + 1) % #u6 + 1], v98 - v99);
                            v100 = (v88 - 0.4) / 0.8;

                            if v89 and (v100 >= 0 and v100 <= 1) then
                                i.sweeping = true;
                                v101 = Vector2.new(v100 * v100 * (3 - v100 * 2) * 1.3 + -0.65, 0);
                                v102 = i.shine;
                                v103 = i.smallShine;
                                v102.Offset = v101;
                                v103.Offset = v101;
                            elseif i.sweeping then
                                i.sweeping = false;
                                i.shine.Offset = Vector2.new(-1, 0);
                                i.smallShine.Offset = Vector2.new(-1, 0);
                            end;
                        end;

                        if v88 < 1.1 and not v89 then
                            v104 = v88 / 1.1;
                            i.mini.Visible = true;
                            v105 = i.mini;
                            v106 = UDim2.fromOffset;
                            v107 = v95 - Vector2_new_ret2.X * 2 / 2 + math.sin(v104 * 6) * 2;
                            v105.Position = v106(math.round(v107), (math.round(v94.Y - 14 - v104 * 20)));
                            v108 = i.mini;

                            if v104 < 0.12 then
                                v109 = 1 - v104 / 0.12;
                            else
                                v109 = v104 < 0.6 and 0 or (v104 - 0.6) / 0.4;
                            end;

                            v108.ImageTransparency = v109;
                        elseif i.mini.Visible then
                            i.mini.Visible = false;
                        end;

                        if v85 then
                            if v84 then
                                v110 = i.rowWidth;

                                if not v110 then
                                    v110 = i.plateRow.AbsoluteSize.X / math.max(i.scale.Scale, 0.01);
                                    i.rowWidth = v110;
                                end;

                                v111 = math.round(5 * v82);
                                v112 = math.clamp(v111, 2, 5);
                                v113 = i;

                                for i2, v in ipairs(i.swarm) do
                                    if v112 < i2 then
                                        if v.shown then
                                            v.shown = false;
                                            v114 = v.glow;
                                            v115 = v.core;
                                            v114.Visible = false;
                                            v115.Visible = false;
                                        end;
                                    else
                                        v116 = p81 * 0.9 + (i2 - 1) * 1.2566370614359172;
                                        v117 = math.sin(v116) > 0;
                                        v118 = UDim2.new;
                                        v119 = math.cos(v116) * (v110 / 2 + 8);
                                        v120 = math.round(v119);
                                        v121 = math.sin(v116) * 7 + -1 + math.sin(v116 * 2 + i2) * 1.5;
                                        v122 = v118(0.5, v120, 0.5, (math.round(v121)));
                                        v123 = (p81 + i2 * 0.41) % 1.9 / 1.9;

                                        if v123 < 0.1 then
                                            v124 = v123 / 0.1;
                                        else
                                            v124 = v123 < 0.45 and 1 or (v123 >= 0.7 and 0.08 or 1 - (v123 - 0.45) / 0.25);
                                        end;

                                        v125 = v124 * (v117 and 1 or 0.55);
                                        v126 = v117 and 6 or 0;

                                        if not v.shown then
                                            v.shown = true;
                                            v127 = v.glow;
                                            v128 = v.core;
                                            v127.Visible = true;
                                            v128.Visible = true;
                                        end;

                                        v129 = v.glow;
                                        v130 = v.core;
                                        v129.Position = v122;
                                        v130.Position = v122;
                                        v.glow.ImageTransparency = 1 - v125 * 0.75;
                                        v.core.BackgroundTransparency = 1 - v125;

                                        if v126 then
                                            v131 = v.glow;
                                            v132 = v.core;
                                            v131.ZIndex = v126;
                                            v132.ZIndex = v126;
                                        end;
                                    end;
                                end;

                                if v89 and v88 < 1.192 then
                                    for i2, v in ipairs(v113.burst) do
                                        v133 = v88 - (i2 - 1) * 0.012;

                                        if v133 < 0 or v133 > 1 then
                                            if v.shown then
                                                v.shown = false;
                                                v134 = v.glow;
                                                v135 = v.core;
                                                v134.Visible = false;
                                                v135.Visible = false;
                                            end;
                                        else
                                            v136 = v133 / 1;
                                            v137 = 1 - (1 - math.min(1, v136 / 0.42)) ^ 3;
                                            v138 = u7[i2];
                                            v139 = v95 + v138.X * 1.15;
                                            v140 = -24 + v138.Y * 1.15 + 4;
                                            v141 = UDim2.fromOffset;
                                            v142 = math.round(v95 + (v139 - v95) * v137);
                                            v143 = v94.Y + (v140 - v94.Y) * v137 + math.max(0, v136 - 0.42) * 6;
                                            v144 = v141(v142, (math.round(v143)));
                                            v145 = v136 < 0.62 and 1 or 1 - (v136 - 0.62) / 0.38;

                                            if not v.shown then
                                                v.shown = true;
                                                v146 = v.glow;
                                                v147 = v.core;
                                                v146.Visible = true;
                                                v147.Visible = true;
                                            end;

                                            v148 = v.glow;
                                            v149 = v.core;
                                            v148.Position = v144;
                                            v149.Position = v144;
                                            v.glow.ImageTransparency = 1 - v145 * 0.75;
                                            v.core.BackgroundTransparency = 1 - v145;
                                        end;
                                    end;
                                else
                                    for i2, v in ipairs(v113.burst) do
                                        if v.shown then
                                            v.shown = false;
                                            v150 = v.glow;
                                            v151 = v.core;
                                            v150.Visible = false;
                                            v151.Visible = false;
                                        end;
                                    end;
                                end;
                            else
                                for i2, v in ipairs(i.near) do
                                    v152 = UDim2.fromOffset;
                                    v153 = v95 + math.sin(p81 * 1.3 + i2 * 2.4) * 15;
                                    v154 = math.round(v153);
                                    v155 = v94.Y - 2 + math.sin(p81 * 2.1 + i2 * 1.1) * 8;
                                    v156 = v152(v154, (math.round(v155)));
                                    v157 = (p81 + i2 * 0.8) % 1.7 / 1.7;

                                    if v157 < 0.1 then
                                        v158 = v157 / 0.1;
                                    else
                                        v158 = v157 < 0.45 and 1 or (v157 >= 0.7 and 0.08 or 1 - (v157 - 0.45) / 0.25);
                                    end;

                                    if not v.shown then
                                        v.shown = true;
                                        v159 = v.glow;
                                        v160 = v.core;
                                        v159.Visible = true;
                                        v160.Visible = true;
                                    end;

                                    v161 = v.glow;
                                    v162 = v.core;
                                    v161.Position = v156;
                                    v162.Position = v156;
                                    v.glow.ImageTransparency = 1 - v158 * 0.75;
                                    v.core.BackgroundTransparency = 1 - v158;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        else
            u41[i] = nil;
        end;
    end;
end;

if RunService:IsClient() and RunService:IsRunning() then
    RunService.RenderStepped:Connect(function() -- Line: 546
        -- upvalues: u8 (copy)
        u8.Step(os.clock());
    end);
end;

return u8;