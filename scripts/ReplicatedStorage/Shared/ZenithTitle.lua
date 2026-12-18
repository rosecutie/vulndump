-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local AssetImages = require(script.Parent.AssetImages);
local ClientSettings = require(script.Parent.ClientSettings);
local GraphicsSettings = require(script.Parent.GraphicsSettings);
local u1 = {
    ATTRIBUTE = "ZenithTitle",
    NAME = "Zenith"
};
local u2 = AssetImages.Get("supporter_titles.png");
local Vector2_new_ret = Vector2.new(84, 0);
local Vector2_new_ret2 = Vector2.new(12, 12);
local Color3_fromRGB_ret = Color3.fromRGB(251, 252, 232);
local Color3_fromRGB_ret2 = Color3.fromRGB(240, 241, 199);
local Color3_fromRGB_ret3 = Color3.fromRGB(174, 205, 199);
local Color3_fromRGB_ret4 = Color3.fromRGB(66, 138, 145);

local function smooth(p3: number) -- Line: 40
    local math_clamp_ret = math.clamp(p3, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function envelope(p4: number, p5: number, p6: number, p7: number) -- Line: 45
    if p4 < p5 then
        local math_clamp_ret = math.clamp(p4 / p5, 0, 1);

        return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    end;

    if p4 < p6 then
        return 1;
    end;

    if p4 >= p7 then
        return 0;
    end;

    local math_clamp_ret = math.clamp((p4 - p6) / (p7 - p6), 0, 1);

    return 1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function hash(p8: number, p9: number) -- Line: 52
    local v10 = math.sin(p8 * 12.9898 + p9 * 78.233) * 43758.5453;

    return v10 - math.floor(v10);
end;

local function square(p11: userdata, p12: number, p13, p14: number) -- Line: 57
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(p12, p12);
    Frame.BackgroundColor3 = p13;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p14;
    Frame.Visible = false;
    Frame.Parent = p11;

    return Frame;
end;

local function glow(p15: userdata, p16, p17: number) -- Line: 68
    -- upvalues: u2 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u2;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = p16;
    ImageLabel.ZIndex = p17;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p15;

    return ImageLabel;
end;

local function layer(p18: userdata, p19: string, p20: number) -- Line: 81
    local Frame = Instance.new("Frame");
    Frame.Name = p19;
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p20;
    Frame.Visible = false;
    Frame.Parent = p18;

    return Frame;
end;

local function at(p21: userdata, p22: number, p23: number) -- Line: 91
    p21.Position = UDim2.fromOffset(math.round(p22), (math.round(p23)));
end;

local function show(p24: userdata, p25: number) -- Line: 94
    p24.Visible = p25 < 0.99;

    if p24:IsA("ImageLabel") then
        p24.ImageTransparency = p25;

        return;
    end;

    p24.BackgroundTransparency = p25;
end;

local function hideList(p26: table) -- Line: 102
    for _, v in ipairs(p26) do
        v.Visible = false;
    end;
end;

local u27 = {};
local u28 = 0;

function u1.new(p29: userdata, p30: userdata, p31: userdata, p32: userdata, p33: userdata, p34: userdata?, p35: userdata?) -- Line: 134
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), u2 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "ZenithBack";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 0;
    Frame.Visible = false;
    Frame.Parent = p30;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "ZenithFront";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 6;
    Frame2.Visible = false;
    Frame2.Parent = p30;
    local v36 = {};
    local v37 = {};
    local v38 = {};

    for i = 1, 32 do
        local Frame3 = Instance.new("Frame");
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Size = UDim2.fromOffset(2, 2);
        Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 3;
        Frame3.Visible = false;
        Frame3.Parent = Frame2;
        v36[i] = Frame3;
        local _ = i;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Size = UDim2.fromOffset(1, 1);
    Frame3.BackgroundColor3 = Color3_fromRGB_ret;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 2;
    Frame3.Visible = false;
    Frame3.Parent = Frame;
    Frame3.AnchorPoint = Vector2.new(0.5, 1);
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.35, 0.1), NumberSequenceKeypoint.new(1, 0.85) });
    UIGradient.Parent = Frame3;

    for i = 1, 10 do
        local Frame4 = Instance.new("Frame");
        Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame4.Size = UDim2.fromOffset(2, 2);
        Frame4.BackgroundColor3 = Color3_fromRGB_ret;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 4;
        Frame4.Visible = false;
        Frame4.Parent = Frame2;
        v37[i] = Frame4;
        local _ = i;
    end;

    for i = 1, 6 do
        local Frame4 = Instance.new("Frame");
        Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame4.Size = UDim2.fromOffset(1, 1);
        Frame4.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 3;
        Frame4.Visible = false;
        Frame4.Parent = Frame2;
        v38[i] = Frame4;
        local _ = i;
    end;

    local u39 = {
        worn = false,
        still = false,
        full = false,
        geometry = nil,
        gui = p29,
        content = p30,
        scale = p31,
        holder = p33,
        back = Frame,
        front = Frame2,
        born = os.clock()
    };
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u2;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = Color3_fromRGB_ret4;
    ImageLabel.ZIndex = 1;
    ImageLabel.Visible = false;
    ImageLabel.Parent = Frame;
    u39.wash = ImageLabel;
    u39.dots = v36;
    u39.pillar = Frame3;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = u2;
    ImageLabel2.ImageRectOffset = Vector2_new_ret;
    ImageLabel2.ImageRectSize = Vector2_new_ret2;
    ImageLabel2.ImageColor3 = Color3_fromRGB_ret2;
    ImageLabel2.ZIndex = 1;
    ImageLabel2.Visible = false;
    ImageLabel2.Parent = Frame;
    u39.pillarGlow = ImageLabel2;
    u39.sparks = v37;
    u39.motes = v38;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Image = u2;
    ImageLabel3.ImageRectOffset = Vector2_new_ret;
    ImageLabel3.ImageRectSize = Vector2_new_ret2;
    ImageLabel3.ImageColor3 = Color3_fromRGB_ret;
    ImageLabel3.ZIndex = 5;
    ImageLabel3.Visible = false;
    ImageLabel3.Parent = Frame2;
    u39.sweep = ImageLabel3;

    local function remeasure() -- Line: 156
        -- upvalues: u39 (copy)
        u39.geometry = nil;
    end;

    p33:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    p32:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);

    return u39;
end;

function u1.Crest(p40: userdata, p41: number) -- Line: 164
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "ZenithCrest";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(p41, p41);

    local function part(p42: number, p43: number, p44: number, p45: number, p46, p47: number, p48: number) -- Line: 169
        -- upvalues: Frame (copy)
        local Frame2 = Instance.new("Frame");
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Position = UDim2.fromScale(p42, p43);
        Frame2.Size = UDim2.fromScale(p44, p45);
        Frame2.BackgroundColor3 = p46;
        Frame2.BackgroundTransparency = p47;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = p48;
        Frame2.Parent = Frame;

        return Frame2;
    end;

    local function round(p49: userdata) -- Line: 181
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(1, 0);
        UICorner.Parent = p49;
    end;

    local v50 = part(0.5, 0.42, 0.86, 0.34, Color3_fromRGB_ret2, 1, 2);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = v50;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = math.max(1, p41 / 14);
    UIStroke.Color = Color3_fromRGB_ret2;
    UIStroke.Parent = v50;
    local v51 = part(0.5, 0.62, 0.1, 0.62, Color3_fromRGB_ret, 0.1, 1);
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) });
    UIGradient.Parent = v51;
    local v52 = part(0.5, 0.42, 0.16, 0.16, Color3_fromRGB_ret, 0, 3);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(1, 0);
    UICorner2.Parent = v52;
    Frame.Parent = p40;

    return Frame;
end;

local function hideParticles(p53: table) -- Line: 204
    for _, v in ipairs(p53.sparks) do
        v.Visible = false;
    end;

    for _, v in ipairs(p53.motes) do
        v.Visible = false;
    end;

    local pillarGlow = p53.pillarGlow;
    local sweep = p53.sweep;
    p53.pillar.Visible = false;
    pillarGlow.Visible = false;
    sweep.Visible = false;
end;

function u1.SetWorn(p54: table, p55: boolean) -- Line: 210
    -- upvalues: u27 (copy)
    if p54.worn == p55 then
        return;
    end;

    p54.worn = p55;
    u27[p54] = p55 and true or nil;
    local front = p54.front;
    p54.back.Visible = p55;
    front.Visible = p55;
    p54.geometry = nil;

    if p55 then
        p54.born = os.clock();
        p54.still = false;
    end;
end;

function u1.SetName(p56: table, p57, p58: boolean) -- Line: 224
end;

function u1.BubbleLift(p59: userdata) -- Line: 229
    -- upvalues: ClientSettings (copy), u1 (copy)
    return ClientSettings.Get("dt") == true and 0 or (p59:GetAttribute(u1.ATTRIBUTE) == true and (p59:GetAttribute("LegendTitle") == true and 32 or 24) or 0);
end;

function u1.Destroy(p60: table) -- Line: 235
    -- upvalues: u27 (copy)
    u27[p60] = nil;
    p60.worn = false;
end;

local function measureGeometry(p61: table) -- Line: 243
    local AbsolutePosition = p61.content.AbsolutePosition;
    local math_max_ret = math.max(p61.scale.Scale, 0.01);
    local v62 = (p61.holder.AbsolutePosition - AbsolutePosition) / math_max_ret;
    local v63 = p61.holder.AbsoluteSize / math_max_ret;
    local v64 = p61.holder:FindFirstChildOfClass("UIPadding");
    local v65, v66;

    if v64 then
        v65 = v64.PaddingLeft.Offset;
        v66 = v64.PaddingRight.Offset;
    else
        v65 = 0;
        v66 = 0;
    end;

    local v67 = v62.X + v65;
    local v68 = v62.X + v63.X - v66;
    local v69 = {
        cx = (v67 + v68) / 2,
        top = v62.Y + 7 - 3,
        mid = v62.Y + v63.Y / 2,
        width = math.clamp(v68 - v67, 40, 140),
        nameLeft = v67,
        nameRight = v68
    };
    p61.geometry = v69;

    return v69;
end;

local function stepPlate(p70: table, p71: table, p72: number, p73: number, p74: boolean, p75: number, p76: boolean) -- Line: 259
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local v77;

    if p74 then
        v77 = 0;
    elseif p73 < 0.25 then
        local math_clamp_ret = math.clamp(p73 / 0.25, 0, 1);
        v77 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    elseif p73 < 0.7 then
        v77 = 1;
    elseif p73 < 1.6 then
        local math_clamp_ret = math.clamp((p73 - 0.7) / 0.9000000000000001, 0, 1);
        v77 = 1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    else
        v77 = 0;
    end;

    local v78;

    if p74 then
        v78 = 0;
    else
        local v79 = 1 - math.abs(p73 - 0.12) / 0.12;
        v78 = math.max(0, v79);
    end;

    local v80 = p74 and 0 or math.sin(p72 * 6.283185307179586 / 3) * 1.2;
    local cx = p71.cx;
    local v81 = p71.top - 13 + v80;
    local v82 = p71.width * 0.45 * (1 - v78 * 0.12 + v77 * 0.14);
    local v83 = (v77 * 0.3 + 1) * 4.5;
    local wash = p70.wash;
    wash.Position = UDim2.fromOffset(math.round(cx), (math.round(v81)));
    wash.Size = UDim2.fromOffset(v82 * 2 + 18, v83 * 2 + 16);
    local v84 = 0.86 - v77 * 0.24;
    wash.Visible = v84 < 0.99;

    if wash:IsA("ImageLabel") then
        wash.ImageTransparency = v84;
    else
        wash.BackgroundTransparency = v84;
    end;

    local v85 = p74 and 0.6 or p72 * 1.7;

    for i, v in ipairs(p70.dots) do
        local v86 = (i - 1) / 32 * 6.283185307179586;
        local v87 = 1 - math.abs((v86 - v85 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) / 1.6;
        local math_max_ret = math.max(0, v87);
        local v88 = math.sin(v86) < 0;
        local v89 = cx + math.cos(v86) * v82;
        local v90 = v81 + math.sin(v86) * v83;
        v.Position = UDim2.fromOffset(math.round(v89), (math.round(v90)));
        v.BackgroundColor3 = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret, (math.max(math_max_ret, v77)));
        local v91 = math.max(math_max_ret, v77 * 0.8) * 0.7 + 0.3;
        local math_clamp_ret = math.clamp(1 - v91 * (v88 and 0.55 or 1), 0, 1);
        v.Visible = math_clamp_ret < 0.99;

        if v:IsA("ImageLabel") then
            v.ImageTransparency = math_clamp_ret;
        else
            v.BackgroundTransparency = math_clamp_ret;
        end;
    end;

    if not p76 then
        return;
    end;

    local v92 = (p73 - 0.08) / 1.1;

    if v92 >= 0 and v92 <= 1 then
        local v93 = p71.mid - (v81 - 26);
        local math_clamp_ret = math.clamp(v92 / 0.3, 0, 1);
        p70.pillar.Position = UDim2.fromOffset(math.round(cx), (math.round(p71.mid)));
        local pillar = p70.pillar;
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret = math.round(v93 * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)));
        pillar.Size = UDim2_fromOffset(3, (math.max(1, math_round_ret)));
        local pillar2 = p70.pillar;
        local math_clamp_ret2 = math.clamp((v92 - 0.5) / 0.5, 0, 1);
        local v94 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * 0.85 + 0.15;
        pillar2.Visible = v94 < 0.99;

        if pillar2:IsA("ImageLabel") then
            pillar2.ImageTransparency = v94;
        else
            pillar2.BackgroundTransparency = v94;
        end;

        p70.pillarGlow.Position = UDim2.fromOffset(math.round(cx), (math.round(v81)));
        p70.pillarGlow.Size = UDim2.fromOffset(22, 22);
        local pillarGlow = p70.pillarGlow;
        local v95 = v92 * 0.65 + 0.35;
        pillarGlow.Visible = v95 < 0.99;

        if pillarGlow:IsA("ImageLabel") then
            pillarGlow.ImageTransparency = v95;
        else
            pillarGlow.BackgroundTransparency = v95;
        end;
    else
        local pillarGlow = p70.pillarGlow;
        p70.pillar.Visible = false;
        pillarGlow.Visible = false;
    end;

    for i, v in ipairs(p70.sparks) do
        local v96 = math.sin(i * 12.9898 + 78.233) * 43758.5453;
        local v97 = (v96 - math.floor(v96)) * 0.35 + 0.6;
        local v98 = (p73 - 0.25) / v97;

        if v98 < 0 or (v98 > 1 or math.ceil(p75 * 10) < i) then
            v.Visible = false;
        else
            local v99 = math.sin(i * 12.9898 + 156.466) * 43758.5453;
            local v100 = (i - 1) / 10 * 6.283185307179586 + (v99 - math.floor(v99)) * 0.4;
            local v101 = math.sin(i * 12.9898 + 234.699) * 43758.5453;
            local v102 = ((v101 - math.floor(v101)) * 14 + 8) * (1 - (1 - v98) ^ 2);
            local v103 = cx + math.cos(v100) * (v82 + v102);
            local v104 = v81 + math.sin(v100) * (v83 + v102 * 0.5) - v98 * 4;
            v.Position = UDim2.fromOffset(math.round(v103), (math.round(v104)));
            local v105 = v98 < 0.4 and 2 or 1;
            v.Size = UDim2.fromOffset(v105, v105);
            v.Visible = v98 < 0.99;

            if v:IsA("ImageLabel") then
                v.ImageTransparency = v98;
            else
                v.BackgroundTransparency = v98;
            end;
        end;
    end;

    for i, v in ipairs(p70.motes) do
        if math.ceil(p75 * 6) < i then
            v.Visible = false;
        else
            local v106 = (p72 * 0.22 + i / 6) % 1;
            local v107 = cx + ((i - 0.5) / 6 - 0.5) * v82 * 1.6 + math.sin(p72 * 2 + i) * 2;
            local v108 = p71.top + 6 - v106 * 34;
            v.Position = UDim2.fromOffset(math.round(v107), (math.round(v108)));
            local v109 = 1 - math.sin(3.141592653589793 * v106) * 0.8;
            v.Visible = v109 < 0.99;

            if v:IsA("ImageLabel") then
                v.ImageTransparency = v109;
            else
                v.BackgroundTransparency = v109;
            end;
        end;
    end;

    local v110 = (p73 - 0.6) / 0.7;

    if v110 < 0 or v110 > 1 then
        p70.sweep.Visible = false;

        return;
    end;

    local mid = p71.mid;
    p70.sweep.Position = UDim2.fromOffset(math.round(p71.nameLeft - 8 + v110 * (p71.nameRight - p71.nameLeft + 16)), (math.round(mid)));
    p70.sweep.Size = UDim2.fromOffset(14, 24);
    local sweep = p70.sweep;
    local v111 = 1 - math.sin(3.141592653589793 * v110) * 0.5;
    sweep.Visible = v111 < 0.99;

    if sweep:IsA("ImageLabel") then
        sweep.ImageTransparency = v111;

        return;
    end;

    sweep.BackgroundTransparency = v111;
end;

function u1.Step(p112: number) -- Line: 335
    -- upvalues: u27 (copy), u28 (ref), GraphicsSettings (copy), GuiService (copy), measureGeometry (copy), stepPlate (copy)
    if next(u27) == nil or p112 < u28 then
        return;
    end;

    u28 = p112 + GraphicsSettings.AnimationInterval();
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v113 = GraphicsSettings.ParticleRate();
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i in pairs(u27) do
        local gui = i.gui;

        if gui.Parent then
            if gui.Enabled and not GraphicsSettings.CrowdLite(gui) then
                local Adornee = gui.Adornee;
                local v114, v115, v116, v117, v118, v119, v120, v121;

                if workspace_CurrentCamera and (Adornee and Adornee:IsA("BasePart")) then
                    v114 = (Adornee.Position - workspace_CurrentCamera.CFrame.Position).Magnitude;

                    if gui.MaxDistance >= v114 then
                        if not (ReducedMotionEnabled and (i.still and i.geometry)) then
                            i.still = ReducedMotionEnabled;
                            v115 = not ReducedMotionEnabled;

                            if v115 then
                                if v114 <= 60 then
                                    v115 = v113 > 0.05;
                                else
                                    v115 = false;
                                end;
                            end;

                            if i.full and not v115 then
                                v116 = i;

                                for i2, v in ipairs(i.sparks) do
                                    v.Visible = false;
                                end;

                                for i2, v in ipairs(v116.motes) do
                                    v.Visible = false;
                                end;

                                v117 = v116.pillar;
                                v118 = v116.pillarGlow;
                                v119 = v116.sweep;
                                v117.Visible = false;
                                v118.Visible = false;
                                v119.Visible = false;
                            else
                                v116 = i;
                            end;

                            v116.full = v115;
                            v120 = v116.geometry or measureGeometry(v116);
                            v121 = ReducedMotionEnabled and 4.5 or p112 - v116.born;
                            stepPlate(v116, v120, v121, v121 % 6, ReducedMotionEnabled, v113, v115);
                        end;
                    end;
                else
                    v114 = 0;

                    if not (ReducedMotionEnabled and (i.still and i.geometry)) then
                        i.still = ReducedMotionEnabled;
                        v115 = not ReducedMotionEnabled;

                        if v115 then
                            if v114 <= 60 then
                                v115 = v113 > 0.05;
                            else
                                v115 = false;
                            end;
                        end;

                        if i.full and not v115 then
                            v116 = i;

                            for i2, v in ipairs(i.sparks) do
                                v.Visible = false;
                            end;

                            for i2, v in ipairs(v116.motes) do
                                v.Visible = false;
                            end;

                            v117 = v116.pillar;
                            v118 = v116.pillarGlow;
                            v119 = v116.sweep;
                            v117.Visible = false;
                            v118.Visible = false;
                            v119.Visible = false;
                        else
                            v116 = i;
                        end;

                        v116.full = v115;
                        v120 = v116.geometry or measureGeometry(v116);
                        v121 = ReducedMotionEnabled and 4.5 or p112 - v116.born;
                        stepPlate(v116, v120, v121, v121 % 6, ReducedMotionEnabled, v113, v115);
                    end;
                end;
            end;
        else
            u27[i] = nil;
        end;
    end;
end;

if RunService:IsClient() and RunService:IsRunning() then
    RunService.RenderStepped:Connect(function() -- Line: 368
        -- upvalues: u1 (copy)
        u1.Step(os.clock());
    end);
end;

return u1;