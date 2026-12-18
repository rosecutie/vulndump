-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local AssetImages = require(script.Parent.AssetImages);
local AdventureTitleAtlas = require(script.Parent.AdventureTitleAtlas);
local RankTitleAtlas = require(script.Parent.RankTitleAtlas);
local RiftRankConfig = require(script.Parent.RiftRankConfig);
local HarvestBonfireConfig = require(script.Parent.HarvestBonfireConfig);
local GraphicsSettings = require(script.Parent.GraphicsSettings);
local TitledName = require(script.Parent.TitledName);
local u1 = {};
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_new_ret = Color3.new(1, 1, 1);
local NumberSequence_new_ret = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.43, 1),
    NumberSequenceKeypoint.new(0.5, 0.05),
    NumberSequenceKeypoint.new(0.57, 1),
    NumberSequenceKeypoint.new(1, 1)
});

local function style(p2: string, p3: string, p4: number, p5: string) -- Line: 31
    -- upvalues: RankTitleAtlas (copy), AdventureTitleAtlas (copy), AssetImages (copy)
    local v6 = {};

    for i in p5:gmatch("%x+") do
        table.insert(v6, Color3.fromHex(i));
    end;

    local v7 = RankTitleAtlas[p2] ~= nil;

    return {
        id = p2,
        title = string.upper(p3),
        span = p4,
        ink = v6[1],
        tag = v6[6],
        strips = RankTitleAtlas[p2] or AdventureTitleAtlas[p2],
        continuous = v7 or (p2 == "watch" and true or p2 == "maze"),
        image = AssetImages.Get((v7 and "zzzz_titles_rank_" or "zzzz_title_") .. p2 .. ".png"),
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v6[2]),
            ColorSequenceKeypoint.new(0.39, v6[3]),
            ColorSequenceKeypoint.new(0.63, v6[4]),
            ColorSequenceKeypoint.new(1, v6[5])
        })
    };
end;

local u8 = {
    wolf1 = style("maze", TitledName.WOLF[1].name, 80, "04232e ffffd9 b5ffe0 4fefbc 26ba9e a1ffda"),
    wolf2 = style("pack_leader", TitledName.WOLF[2].name, 111, "10142c fffff4 d1eeff 88a7df 5876bb ffe09a"),
    wolf3 = style("swift", TitledName.WOLF[3].name, 80, "101838 ffffff d4ffff 82e8ff 4399ed a8f6ff"),
    oldTimer = style("watch", "Old Timer", 80, "2a1019 fffff1 fff0bb ffd579 c37b3e ffe4a9"),
    badTime = style("soul", "Bad Time Survivor", 109, "070d29 f4ffff abf3ff 599aff 4064e7 70eeff"),
    rift1 = style("rift", RiftRankConfig.RANK_TITLES[1].name, 80, "09172e f6fffe 8effe3 36dcd9 4291ea 92ffea"),
    rift2 = style("astral", RiftRankConfig.RANK_TITLES[2].name, 105, "210e3b fffbd9 ffcc84 ed94ee a27bf9 ffd393"),
    bonfire1 = style("ash", HarvestBonfireConfig.TITLES[1].name, 80, "230f20 f8f2ef c8b9c5 f57657 b02f3b ffa881"),
    bonfire2 = style("hearth", HarvestBonfireConfig.TITLES[2].name, 80, "300d21 fffcd0 ffd861 ff922f f44423 ffdf87")
};

function u1.Key(p9: userdata) -- Line: 59
    -- upvalues: TitledName (copy)
    if p9:GetAttribute("BadTimeTitle") == true then
        return "badTime";
    end;

    if p9:GetAttribute("TopianTitle") == "Old Timer" then
        return "oldTimer";
    end;

    local Attribute = p9:GetAttribute("WolfTitle");

    if typeof(Attribute) == "number" and TitledName.WOLF[Attribute] then
        return "wolf" .. Attribute;
    end;

    return nil;
end;

local function offset(p10: any, p11: number) -- Line: 67
    local v12 = p10.map[p11];

    return Vector2.new(p10.ox + v12 % p10.cols * (p10.w + 2), p10.oy + math.floor(v12 / p10.cols) * (p10.h + 2));
end;

local function sprite(p13: userdata, p14: string, p15: string, p16: any) -- Line: 73
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p14;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = p15;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ImageRectSize = Vector2.new(p16.w, p16.h);
    local v17 = p16.map[1];
    ImageLabel.ImageRectOffset = Vector2.new(p16.ox + v17 % p16.cols * (p16.w + 2), p16.oy + math.floor(v17 / p16.cols) * (p16.h + 2));
    ImageLabel.Size = UDim2.fromOffset(p16.w, p16.h);
    ImageLabel.Position = UDim2.new(0, 20 + p16.x, 0.5, 3 + p16.y);
    ImageLabel.Parent = p13;

    return ImageLabel;
end;

function u1.Icon(p18: userdata, p19: string, p20: boolean, p21: number) -- Line: 88
    -- upvalues: u8 (copy), sprite (copy)
    local v22 = u8[p19];
    local v23 = v22.strips[1];
    local v24 = sprite(p18, "Icon", v22.image, v23);
    local math_min_ret = math.min(1, 40 / v23.w, (p21 - 2) / v23.h);
    v24.Size = UDim2.fromOffset(math.round(v23.w * math_min_ret), (math.round(v23.h * math_min_ret)));
    v24.Position = UDim2.fromOffset(math.round(28 + v23.x * math_min_ret), (math.round(p21 / 2 + (v23.y + 2) * math_min_ret)));
    v24.ImageTransparency = p20 and 0 or 0.55;
    v24.ZIndex = 7;
end;

local u25 = {};

local function label(p26: userdata, p27: string, p28: number, p29: number, p30) -- Line: 108
    -- upvalues: Font_new_ret (copy), Color3_new_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p27;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = p28;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.Text = "";
    TextLabel.Size = UDim2.fromOffset(0, p28 + 3);
    TextLabel.Position = UDim2.new(0, 0, 0.5, p29);
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.ZIndex = 2;

    if p30 then
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = p30;
        UIStroke.Thickness = p28 == 25 and 1.9 or 1.3;
        UIStroke.Parent = TextLabel;
    end;

    TextLabel.Parent = p26;

    return TextLabel;
end;

local function build(u31: userdata?, p32: userdata, p33: userdata?, u34: userdata, u35: table) -- Line: 132
    -- upvalues: label (copy), NumberSequence_new_ret (copy), sprite (copy), u25 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "AdventureTitle";
    Frame.BackgroundTransparency = 1;
    Frame.LayoutOrder = 1;
    Frame.Size = UDim2.fromOffset(u35.span + 44, 40);
    Frame.Parent = p32;
    local strips = u35.strips;
    local u36 = label(Frame, "Username", 25, 0, u35.ink);
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = u35.gradient;
    UIGradient.Parent = u36;
    local u37 = label(Frame, "Title", 15, 17, u35.ink);
    u37.TextColor3 = u35.tag;
    u37.Text = u35.title;
    local v38 = label(p32, "AdventureIds", 15, 0, u35.ink);
    v38.LayoutOrder = 3;
    v38.RichText = true;
    local u39 = label(Frame, "Glint", 25, 0, nil);
    u39.Visible = false;
    u39.ZIndex = 3;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Transparency = NumberSequence_new_ret;
    UIGradient2.Parent = u39;
    local u40 = {
        last = 1,
        extra = 0,
        gui = u31,
        slot = Frame,
        holder = p33,
        def = u35,
        name = u36,
        tag = u37,
        ids = v38,
        gradient = UIGradient,
        shine = u39,
        sweep = UIGradient2,
        born = os.clock(),
        crest = sprite(Frame, "Crest", u35.image, strips[1]),
        action = sprite(Frame, "Action", u35.image, strips[2])
    };

    if u35.id == "rift" then
        local v41 = {};

        for _, v in ipairs({ "2bdede", "9559e7" }) do
            local v42 = label(Frame, "Echo", 25, 0, Color3.fromHex(v));
            v42.ZIndex = 1;
            v42.Visible = false;
            table.insert(v41, v42);
        end;

        u40.echoes = v41;
    elseif u35.id == "hearth" then
        u39.TextColor3 = Color3.fromHex("fff884");
        UIGradient2.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.3, 1),
            NumberSequenceKeypoint.new(0.5, 0.25),
            NumberSequenceKeypoint.new(0.7, 1),
            NumberSequenceKeypoint.new(1, 1)
        });
    end;

    local function fit() -- Line: 180
        -- upvalues: u31 (copy), u34 (copy), Frame (copy), u35 (copy), u36 (copy), u37 (copy), u39 (copy), u40 (copy), strips (copy)
        local v43;

        if u31 then
            v43 = u34.Scale;
        else
            v43 = Frame.AbsoluteSize.Y / 40;
        end;

        if v43 <= 0 then
            return;
        end;

        local span = u35.span;
        local v44 = math.max(u36.AbsoluteSize.X, u37.AbsoluteSize.X) / v43;
        local math_ceil_ret = math.ceil(v44);
        local math_max_ret = math.max(span, math_ceil_ret);
        Frame.Size = UDim2.fromOffset(math_max_ret + 44, 40);
        u36.Position = UDim2.new(0, math.floor(math_max_ret / 2) + 44, 0.5, 0);
        u39.Position = u36.Position;
        u37.Position = UDim2.new(0, math.floor(math_max_ret / 2) + 44, 0.5, 17);
        u40.extra = math_max_ret - u35.span;
        u40.action.Position = UDim2.new(0, 40, 0.5, 3 + strips[2].y);

        if u35.continuous then
            u40.action.Size = UDim2.fromOffset(strips[2].w + u40.extra, strips[2].h);
        end;

        u40.last = 0;
    end;

    u36:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit);
    u37:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit);
    fit();

    if p33 then
        p33.Visible = false;
    end;

    u25[u40] = true;

    return u40;
end;

function u1.Destroy(p45: table) -- Line: 204
    -- upvalues: u25 (copy)
    u25[p45] = nil;
    p45.slot:Destroy();
    p45.ids:Destroy();

    if p45.holder then
        p45.holder.Visible = true;
    end;
end;

local function setText(p46: table, p47: string) -- Line: 211
    p46.name.Text = p47;
    p46.shine.Text = p47;

    if p46.echoes then
        for _, v in ipairs(p46.echoes) do
            v.Text = p47;
        end;
    end;
end;

function u1.Set(p48: table?, p49: userdata, p50: userdata, p51: userdata, p52: userdata, p53: string?, p54: string, p55, p56: string) -- Line: 219
    -- upvalues: u8 (copy), u1 (copy), build (copy), Color3_new_ret (copy)
    local v57;

    if p53 then
        v57 = u8[p53];
    else
        v57 = nil;
    end;

    if p48 and p48.def ~= v57 then
        u1.Destroy(p48);
        p48 = nil;
    end;

    if not v57 then
        return nil;
    end;

    local v58 = p48 or build(p49, p50, p51, p52, v57);
    v58.name.Text = p54;
    v58.shine.Text = p54;

    if v58.echoes then
        for _, v in ipairs(v58.echoes) do
            v.Text = p54;
        end;
    end;

    if v58.gradient.Enabled ~= (p55 == nil) then
        v58.last = 0;
    end;

    v58.name.TextColor3 = p55 or Color3_new_ret;
    v58.gradient.Enabled = p55 == nil;
    v58.ids.Text = p56;
    v58.ids.Visible = p56 ~= "";

    if p55 then
        v58.shine.Visible = false;
    end;

    return v58;
end;

function u1.Preview(u59: userdata, p60: string, p61: string, u62: boolean?, p63: boolean?) -- Line: 240
    -- upvalues: u8 (copy), build (copy), u25 (copy)
    local v64 = u8[p60];

    if not v64 then
        return false;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "RankPreview";
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 7;
    Frame.AnchorPoint = Vector2.new(u62 and 0 or 0.5, 0.5);
    Frame.Position = UDim2.fromScale(Frame.AnchorPoint.X, 0.5);
    Frame.Parent = u59;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame;
    local u65 = build(nil, Frame, nil, UIScale, v64);
    u65.ids.Visible = false;
    u65.tag.Visible = not u62;
    u65.slot.ZIndex = 7;
    u65.slot.Position = UDim2.fromOffset(5, 20);

    for _, child in ipairs(u65.slot:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = child.ZIndex + 6;
        end;
    end;

    if p63 == false then
        u65.crest.ImageTransparency = 0.42;
    end;

    u65.name.Text = p61;
    u65.shine.Text = p61;

    if u65.echoes then
        for _, v in ipairs(u65.echoes) do
            v.Text = p61;
        end;
    end;

    local function resize() -- Line: 263
        -- upvalues: u65 (copy), u62 (copy), Frame (copy), u59 (copy), UIScale (copy)
        local v66 = u65.slot.Size.X.Offset + 24;
        local v67 = u62 and 58 or 68;
        Frame.Size = UDim2.fromOffset(v66, v67);
        local AbsoluteSize = u59.AbsoluteSize;
        local math_min_ret = math.min(AbsoluteSize.X / v66, AbsoluteSize.Y / v67);
        UIScale.Scale = math.clamp(math_min_ret, 0.01, 1);
    end;

    local u68 = u59:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    u65.slot:GetPropertyChangedSignal("Size"):Connect(resize);
    Frame.Destroying:Connect(function() -- Line: 272
        -- upvalues: u68 (copy), u25 (ref), u65 (copy)
        u68:Disconnect();
        u25[u65] = nil;
    end);
    local v69 = u65.slot.Size.X.Offset + 24;
    local v70 = u62 and 58 or 68;
    Frame.Size = UDim2.fromOffset(v69, v70);
    local AbsoluteSize = u59.AbsoluteSize;
    local math_min_ret = math.min(AbsoluteSize.X / v69, AbsoluteSize.Y / v70);
    UIScale.Scale = math.clamp(math_min_ret, 0.01, 1);

    return true;
end;

local function ease(p71: number, p72: number, p73: number) -- Line: 280
    local v74 = 3.141592653589793 * math.clamp((p71 - p72) / (p73 - p72), 0, 1);

    return 0.5 - math.cos(v74) * 0.5;
end;

local function pulse(p75: table, p76: table, p77: number, p78: number, p79: number, p80: number) -- Line: 285
    local v81 = {};

    for i = 1, 120 do
        local v82 = (i - 1) / 20;
        local v83 = 3.141592653589793 * math.clamp((v82 - p77) / (p78 - p77), 0, 1);
        local v84 = 0.5 - math.cos(v83) * 0.5;
        local v85 = 3.141592653589793 * math.clamp((v82 - p79) / (p80 - p79), 0, 1);
        local v86 = v84 - (0.5 - math.cos(v85) * 0.5);
        local v87 = {};

        for i2, v in ipairs(p75.gradient.Keypoints) do
            table.insert(v87, ColorSequenceKeypoint.new(v.Time, v.Value:Lerp(p76[i2], v86)));
        end;

        local v88;

        if v86 == 0 then
            v88 = p75.gradient;
        else
            v88 = ColorSequence.new(v87);
        end;

        v81[i] = v88;
    end;

    return v81;
end;

local Color3_fromHex_ret = Color3.fromHex("e6ffff");
local u89 = {
    rift = pulse(u8.rift1, {
        Color3_fromHex_ret,
        Color3_fromHex_ret,
        Color3_fromHex_ret,
        Color3_fromHex_ret
    }, 3.9, 4.18, 4.18, 4.6),
    ash = pulse(u8.bonfire1, {
        Color3.fromHex("ffffd1"),
        Color3.fromHex("ffb94c"),
        Color3.fromHex("ff8129"),
        Color3.fromHex("f43415")
    }, 1.86, 2.42, 3.18, 4.82)
};

local function draw(p90: table, p91: number) -- Line: 307
    -- upvalues: u89 (copy), RankTitleAtlas (copy)
    if p90.last == p91 then
        return;
    end;

    p90.last = p91;
    local id = p90.def.id;
    local strips = p90.def.strips;
    local v92 = strips[1];
    local v93 = v92.map[p91];
    p90.crest.ImageRectOffset = Vector2.new(v92.ox + v93 % v92.cols * (v92.w + 2), v92.oy + math.floor(v93 / v92.cols) * (v92.h + 2));
    local v94 = strips[2];
    local v95 = v94.map[p91];
    p90.action.ImageRectOffset = Vector2.new(v94.ox + v95 % v94.cols * (v94.w + 2), v94.oy + math.floor(v95 / v94.cols) * (v94.h + 2));
    local v96 = p91 - 1;

    if p90.extra > 0 and not p90.def.continuous then
        local v97;

        if id == "swift" then
            v97 = (math.min(v96, 128 - v96) - 43) / 21;
        elseif id == "soul" then
            v97 = math.min(v96 - 25, 91 - v96) / 10;
        else
            v97 = (v96 - 61) / 29;
        end;

        local math_clamp_ret = math.clamp(v97, 0, 1);
        p90.action.Position = UDim2.new(0, math.round(p90.extra * math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)) + 40, 0.5, 3 + strips[2].y);
    end;

    local v98 = v96 / 20;

    if p90.echoes then
        local v99 = 3.141592653589793 * math.clamp((v98 - 1.78) / 0.8499999999999999, 0, 1);
        local v100 = 0.5 - math.cos(v99) * 0.5;
        local v101 = 3.141592653589793 * math.clamp((v98 - 3.72) / 0.48, 0, 1);
        local v102 = (v100 - (0.5 - math.cos(v101) * 0.5)) * 2;
        local math_round_ret = math.round(v102);

        for i, v in ipairs(p90.echoes) do
            v.Visible = p90.gradient.Enabled and math_round_ret > 0;

            if v.Visible then
                local v103;

                if i == 1 then
                    v103 = -math_round_ret;
                else
                    v103 = math_round_ret;
                end;

                v.Position = p90.name.Position + UDim2.fromOffset(v103, 0);
            end;
        end;
    end;

    local v104 = u89[id];

    if v104 then
        p90.gradient.Color = v104[p91];
    end;

    local v105;

    if id == "rift" then
        v105 = (v98 - 4.03) * 1.45;
    elseif id == "astral" then
        v105 = (v98 - 2.75) * 0.98;
    elseif id == "ash" then
        v105 = (v98 - 2.13) * 1.35;
    elseif id == "hearth" then
        v105 = (v98 - 1.35) / 2.9;
    else
        v105 = (v96 - 82) / 18;
    end;

    local Enabled = p90.gradient.Enabled;

    if Enabled then
        if v105 >= 0 then
            Enabled = v105 <= 1;
        else
            Enabled = false;
        end;
    end;

    p90.shine.Visible = Enabled;

    if p90.shine.Visible then
        local v106;

        if RankTitleAtlas[id] then
            v106 = v105 - 0.5;
        else
            v106 = v105 * 2 - 1;
        end;

        p90.sweep.Offset = Vector2.new(v106, 0);
    end;
end;

if RunService:IsClient() and RunService:IsRunning() then
    RunService.RenderStepped:Connect(function() -- Line: 345
        -- upvalues: u25 (copy), GuiService (copy), draw (copy), GraphicsSettings (copy)
        if not next(u25) then
            return;
        end;

        local os_clock_ret = os.clock();
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;

        for i in pairs(u25) do
            local gui = i.gui;

            if i.slot.Parent then
                if gui then
                    if gui.Parent then
                        if gui.Enabled then
                            local Adornee = gui.Adornee;

                            if workspace_CurrentCamera and (Adornee and Adornee:IsA("BasePart")) then
                                if (Adornee.Position - workspace_CurrentCamera.CFrame.Position).Magnitude <= gui.MaxDistance then
                                    local _, v107 = workspace_CurrentCamera:WorldToViewportPoint(Adornee.Position + gui.StudsOffsetWorldSpace);

                                    if v107 then
                                        draw(i, (ReducedMotionEnabled or GraphicsSettings.CrowdLite(gui)) and 1 or math.floor((os_clock_ret - i.born) * 20) % 120 + 1);
                                    end;
                                end;
                            else
                                draw(i, (ReducedMotionEnabled or GraphicsSettings.CrowdLite(gui)) and 1 or math.floor((os_clock_ret - i.born) * 20) % 120 + 1);
                            end;
                        end;
                    else
                        u25[i] = nil;
                    end;
                elseif i.slot:IsDescendantOf(game) then
                    draw(i, ReducedMotionEnabled and 1 or math.floor((os_clock_ret - i.born) * 20) % 120 + 1);
                end;
            else
                u25[i] = nil;
            end;
        end;
    end);
end;

return u1;