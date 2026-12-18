-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local AssetImages = require(script.Parent.AssetImages);
local GraphicsSettings = require(script.Parent.GraphicsSettings);
local u1 = {};
local u2 = AssetImages.Get("supreme_fire.png");
local u3 = AssetImages.Get("supporter_titles.png");
local Vector2_new_ret = Vector2.new(84, 0);
local Vector2_new_ret2 = Vector2.new(12, 12);
local Vector2_new_ret3 = Vector2.new(11, 16);
local Vector2_new_ret4 = Vector2.new(13, 18);
local Vector2_new_ret5 = Vector2.new(1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(251, 252, 232);
local Color3_fromRGB_ret2 = Color3.fromRGB(240, 241, 199);
local Color3_fromRGB_ret3 = Color3.fromRGB(174, 205, 199);
local Color3_fromRGB_ret4 = Color3.fromRGB(111, 156, 151);
local Color3_fromRGB_ret5 = Color3.fromRGB(66, 138, 145);
local Color3_fromRGB_ret6 = Color3.fromRGB(45, 98, 106);
local Color3_fromRGB_ret7 = Color3.fromRGB(22, 58, 64);
local Color3_new_ret = Color3.new(1, 1, 1);
local u4 = {
    Color3_fromRGB_ret,
    Color3_fromRGB_ret2,
    Color3_fromRGB_ret3,
    Color3_fromRGB_ret4,
    Color3_fromRGB_ret5,
    Color3_fromRGB_ret6
};
local u5 = {
    Color3_fromRGB_ret,
    Color3_fromRGB_ret2,
    Color3_fromRGB_ret3,
    Color3_fromRGB_ret2
};
local u6 = {
    Color3_fromRGB_ret5,
    Color3_fromRGB_ret4,
    Color3_fromRGB_ret5,
    Color3_fromRGB_ret6
};
local u7 = {
    Color3_fromRGB_ret,
    Color3_fromRGB_ret2,
    Color3_fromRGB_ret3,
    Color3_fromRGB_ret5
};
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);

local function flareIntegral(p8: number) -- Line: 80
    local v9 = math.min(p8, 0.3) / 0.3;
    local v10 = (v9 ^ 3 - v9 ^ 4 / 2) * 0.3;

    if p8 > 0.3 then
        v10 = v10 + (math.min(p8, 0.75) - 0.3);
    end;

    if p8 > 0.75 then
        local v11 = math.min(p8, 1.5) - 0.75;
        v10 = v10 + (v11 - v11 * v11 / 1.5);
    end;

    return v10;
end;

local u12 = 0.15 + 0.45 + 0.375;

local function flare(p13: number) -- Line: 92
    if p13 >= 0.3 then
        return p13 < 0.75 and 1 or (p13 >= 1.5 and 0 or 1 - (p13 - 0.75) / 0.75);
    end;

    local v14 = p13 / 0.3;

    return v14 * v14 * (3 - v14 * 2);
end;

local function ramp(p15: table, p16: number) -- Line: 104
    local v17 = math.clamp(p16, 0, 1) * (#p15 - 1);
    local math_floor_ret = math.floor(v17);
    local math_min_ret = math.min(#p15 - 2, math_floor_ret);

    return p15[math_min_ret + 1]:Lerp(p15[math_min_ret + 2], v17 - math_min_ret);
end;

local function loop(p18: table, p19: number) -- Line: 111
    local v20 = p19 % 1 * #p18;
    local math_floor_ret = math.floor(v20);

    return p18[math_floor_ret + 1]:Lerp(p18[(math_floor_ret + 1) % #p18 + 1], v20 - math_floor_ret);
end;

local function letterColors(p21: number, p22: number, p23: number, p24: number) -- Line: 119
    -- upvalues: u5 (copy), u6 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy)
    local v25 = p22 / 2.4 - p21 / 70;
    local v26 = u5;
    local v27 = v25 % 1 * #v26;
    local math_floor_ret = math.floor(v27);
    local v28 = v26[math_floor_ret + 1]:Lerp(v26[(math_floor_ret + 1) % #v26 + 1], v27 - math_floor_ret);
    local v29 = u6;
    local v30 = (v25 + 0.25) % 1 * #v29;
    local math_floor_ret2 = math.floor(v30);
    local v31 = v29[math_floor_ret2 + 1]:Lerp(v29[(math_floor_ret2 + 1) % #v29 + 1], v30 - math_floor_ret2);
    local v32 = v31:Lerp(Color3_fromRGB_ret3, 0.25);

    if p23 > 0 then
        v28 = v28:Lerp(Color3_fromRGB_ret, (math.min(1, p23)));
        v31 = v31:Lerp(Color3_fromRGB_ret3, (math.min(1, p23 * 0.6)));
    end;

    if p24 > 0 then
        v28 = v28:Lerp(Color3_new_ret, p24);
        v31 = v31:Lerp(Color3_fromRGB_ret2, p24 * 0.8);
    end;

    local v33 = v28:Lerp(Color3_fromRGB_ret3, 0.6);

    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, v28),
        ColorSequenceKeypoint.new(0.3, v28),
        ColorSequenceKeypoint.new(0.5, v33),
        ColorSequenceKeypoint.new(0.72, v31),
        ColorSequenceKeypoint.new(1, v31)
    }), v32;
end;

local function smooth(p34: number) -- Line: 141
    return p34 * p34 * (3 - p34 * 2);
end;

local function blink(p35: number, p36: number, p37: number) -- Line: 143
    local v38 = (p35 + p37) % p36 / p36;

    if v38 < 0.1 then
        return v38 / 0.1;
    end;

    return v38 < 0.45 and 1 or (v38 >= 0.7 and 0.15 or 1 - (v38 - 0.45) / 0.25);
end;

local function square(p39: userdata, p40: number, p41, p42: number) -- Line: 151
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(p40, p40);
    Frame.BackgroundColor3 = p41;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p42;
    Frame.Visible = false;
    Frame.Parent = p39;

    return Frame;
end;

local function glow(p43: userdata, p44, p45: number) -- Line: 163
    -- upvalues: u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u3;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = p44;
    ImageLabel.ZIndex = p45;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p43;

    return ImageLabel;
end;

local function flameImage(p46: userdata, p47: number) -- Line: 177
    -- upvalues: u2 (copy), Vector2_new_ret3 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 1);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u2;
    ImageLabel.ImageRectSize = Vector2_new_ret3;
    ImageLabel.Size = UDim2.fromOffset(Vector2_new_ret3.X * 2, Vector2_new_ret3.Y * 2);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p47;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p46;

    return ImageLabel;
end;

local u48 = {};
local u49 = {};
local u50 = {};

local function measure(u51: string, p52: function) -- Line: 197
    -- upvalues: u48 (copy), u50 (copy), Font_new_ret (copy), TextService (copy), u49 (copy)
    local v53 = u48[u51];

    if v53 then
        p52(v53);

        return;
    end;

    local v54 = u50[u51];

    if v54 then
        table.insert(v54, p52);

        return;
    end;

    u50[u51] = { p52 };
    task.spawn(function() -- Line: 209
        -- upvalues: Font_new_ret (ref), TextService (ref), u51 (copy), u49 (ref), u50 (ref), u48 (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Font = Font_new_ret;
        GetTextBoundsParams.Size = 15;
        GetTextBoundsParams.Width = 4000;

        local function width(p55: string) -- Line: 214
            -- upvalues: GetTextBoundsParams (copy), TextService (ref)
            GetTextBoundsParams.Text = p55;
            local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

            if success then
                return result.X;
            end;

            return nil;
        end;

        local v56 = "";
        local v57 = {};
        local v58 = false;

        for _, v in utf8.codes(u51) do
            local utf8_char_ret = utf8.char(v);
            v56 = v56 .. utf8_char_ret;

            if utf8_char_ret ~= " " then
                local v59 = u49[utf8_char_ret];

                if not v59 then
                    GetTextBoundsParams.Text = utf8_char_ret;
                    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

                    if success then
                        v59 = result.X;
                    else
                        v59 = nil;
                    end;
                end;

                GetTextBoundsParams.Text = v56;
                local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
                local v60;

                if success then
                    v60 = result.X;
                else
                    v60 = nil;
                end;

                if not (v59 and v60) then
                    v58 = true;
                    break;
                end;

                u49[utf8_char_ret] = v59;
                local v61 = {
                    char = utf8_char_ret,
                    x = math.floor(v60 - v59 + 0.5)
                };
                table.insert(v57, v61);
            end;
        end;

        local v62 = u50[u51];
        u50[u51] = nil;

        if v58 then
            return;
        end;

        u48[u51] = v57;

        for _, v in ipairs(v62) do
            v(v57);
        end;
    end);
end;

local u63 = {};
local u64 = 0;

function u1.new(p65: userdata, p66: userdata, p67: userdata, p68: userdata, p69: userdata, p70: function) -- Line: 288
    -- upvalues: Color3_fromRGB_ret5 (copy), u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), u4 (copy), Color3_fromRGB_ret2 (copy), flameImage (copy), Color3_fromRGB_ret (copy)
    local UIPadding = Instance.new("UIPadding");
    UIPadding.Parent = p69;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u3;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = Color3_fromRGB_ret5;
    ImageLabel.ZIndex = 0;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p66;
    local v71 = {};
    local v72 = {};
    local v73 = {};

    for i = 1, 2 do
        local v74 = i;
        local v75 = {};

        for i2 = 0, 30 do
            local v76 = i2 / 30;
            local math_round_ret = math.round(4.5 - v76 * 2.5);
            local math_max_ret = math.max(2, math_round_ret);
            local v77 = {};
            local v78 = u4;
            local v79 = math.clamp(v76 * 1.05, 0, 1) * (#v78 - 1);
            local math_floor_ret = math.floor(v79);
            local math_min_ret = math.min(#v78 - 2, math_floor_ret);
            local v80 = v78[math_min_ret + 1]:Lerp(v78[math_min_ret + 2], v79 - math_min_ret);
            local Frame = Instance.new("Frame");
            Frame.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
            Frame.BackgroundColor3 = v80;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 0;
            Frame.Visible = false;
            Frame.Parent = p66;
            v77.frame = Frame;
            v77.u = v76;
            v77.size = math_max_ret;
            table.insert(v75, v77);
            local _ = i2;
        end;

        v71[v74] = v75;
        local v81 = {};

        for i2 = 1, 8 do
            local v82 = u4;
            local v83 = math.clamp(i2 / 30 + 0.15, 0, 1) * (#v82 - 1);
            local math_floor_ret = math.floor(v83);
            local math_min_ret = math.min(#v82 - 2, math_floor_ret);
            local v84 = v82[math_min_ret + 1]:Lerp(v82[math_min_ret + 2], v83 - math_min_ret);
            local Frame = Instance.new("Frame");
            Frame.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame.Size = UDim2.fromOffset(1, 1);
            Frame.BackgroundColor3 = v84;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 0;
            Frame.Visible = false;
            Frame.Parent = p66;
            Frame.AnchorPoint = Vector2.new(0.5, 1);
            table.insert(v81, {
                frame = Frame,
                segment = i2 * 2 - 1
            });
            local _ = i2;
        end;

        v73[v74] = v81;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = u3;
        ImageLabel2.ImageRectOffset = Vector2_new_ret;
        ImageLabel2.ImageRectSize = Vector2_new_ret2;
        ImageLabel2.ImageColor3 = Color3_fromRGB_ret2;
        ImageLabel2.ZIndex = 0;
        ImageLabel2.Visible = false;
        ImageLabel2.Parent = p66;
        v72[v74] = ImageLabel2;
        v72[v74].Size = UDim2.fromOffset(16, 14);
    end;

    local v85 = {};

    for i = 1, 6 do
        v85[i] = flameImage(p66, 0);
        local _ = i;
    end;

    local v86 = {};

    for i = 1, 22 do
        local v87 = {
            born = (-1 / 0),
            life = 1,
            x = 0,
            y = 0,
            vx = 0,
            vy = 0,
            up = 0
        };
        local Frame = Instance.new("Frame");
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Size = UDim2.fromOffset(2, 2);
        Frame.BackgroundColor3 = Color3_fromRGB_ret;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 6;
        Frame.Visible = false;
        Frame.Parent = p66;
        v87.frame = Frame;
        v86[i] = v87;
        local _ = i;
    end;

    local v88 = {};

    for i = 1, 10 do
        local Frame = Instance.new("Frame");
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Size = UDim2.fromOffset(2, 2);
        Frame.BackgroundColor3 = Color3_fromRGB_ret;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 0;
        Frame.Visible = false;
        Frame.Parent = p66;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = u3;
        ImageLabel2.ImageRectOffset = Vector2_new_ret;
        ImageLabel2.ImageRectSize = Vector2_new_ret2;
        ImageLabel2.ImageColor3 = Color3_fromRGB_ret5;
        ImageLabel2.ZIndex = 0;
        ImageLabel2.Visible = false;
        ImageLabel2.Parent = p66;
        ImageLabel2.Size = UDim2.fromOffset(9, 9);
        v88[i] = {
            born = (-1 / 0),
            life = 1,
            x = 0,
            y = 0,
            drift = 0,
            rise = 0,
            phase = 0,
            glow = ImageLabel2,
            core = Frame
        };
        local _ = i;
    end;

    local v89 = {};

    for i = 1, 36 do
        local Frame = Instance.new("Frame");
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Size = UDim2.fromOffset(2, 2);
        Frame.BackgroundColor3 = Color3_fromRGB_ret;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 6;
        Frame.Visible = false;
        Frame.Parent = p66;
        v89[i] = Frame;
        local _ = i;
    end;

    local u90 = {
        worn = false,
        still = false,
        full = false,
        text = "",
        color = nil,
        letters = nil,
        geometry = nil,
        nextSpark = 0,
        nextEmber = 0,
        burstCycle = -1,
        emberSide = 1,
        gui = p65,
        content = p66,
        scale = p67,
        holder = p69,
        padding = UIPadding,
        onLayout = p70,
        born = os.clock(),
        aura = ImageLabel,
        heads = v72,
        segments = v71,
        licks = v73,
        flames = v85,
        sparks = v86,
        embers = v88,
        shock = v89
    };

    local function remeasure() -- Line: 341
        -- upvalues: u90 (copy)
        u90.geometry = nil;
    end;

    p69:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    p68:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    p66:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);

    return u90;
end;

function u1.Active(p91: table) -- Line: 349
    return p91.worn and p91.letters ~= nil;
end;

local function clearLetters(p92: table) -- Line: 353
    local letters = p92.letters;

    if not letters then
        return;
    end;

    for _, v in ipairs(letters) do
        v.label:Destroy();
        v.halo:Destroy();
    end;

    p92.letters = nil;
end;

local function buildLetters(u93: table, p94: table) -- Line: 363
    -- upvalues: clearLetters (copy), Font_new_ret (copy), Color3_fromRGB_ret5 (copy), Color3_new_ret (copy), letterColors (copy), Color3_fromRGB_ret7 (copy)
    clearLetters(u93);
    local v95 = {};

    for _, v in ipairs(p94) do
        local function label(p96: number) -- Line: 367
            -- upvalues: v (copy), Font_new_ret (ref), u93 (copy)
            local TextLabel = Instance.new("TextLabel");
            TextLabel.BackgroundTransparency = 1;
            TextLabel.AutomaticSize = Enum.AutomaticSize.X;
            TextLabel.Size = UDim2.fromOffset(0, 24);
            TextLabel.Position = UDim2.fromOffset(v.x, 0);
            TextLabel.FontFace = Font_new_ret;
            TextLabel.TextSize = 15;
            TextLabel.Text = v.char;
            TextLabel.ZIndex = p96;
            TextLabel.Parent = u93.holder;

            return TextLabel;
        end;

        local v97 = u93.color or Color3_fromRGB_ret5;
        local v98 = label(1);
        v98.TextColor3 = v97;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Thickness = 3;
        UIStroke.Color = v97;
        UIStroke.Transparency = 0.5;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Parent = v98;
        local v99 = label(3);
        v99.TextColor3 = Color3_new_ret;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 90;
        UIGradient.Color = letterColors(v.x, 0, 0, 0);
        UIGradient.Parent = v99;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Thickness = 1;
        UIStroke2.Color = Color3_fromRGB_ret7;
        UIStroke2.Transparency = 0.18;
        UIStroke2.Parent = v99;
        table.insert(v95, {
            label = v99,
            gradient = UIGradient,
            halo = v98,
            haloStroke = UIStroke,
            x = v.x
        });
    end;

    u93.letters = v95;
end;

function u1.SetText(u100: table, u101: string, p102) -- Line: 409
    -- upvalues: Color3_fromRGB_ret5 (copy), clearLetters (copy), measure (copy), buildLetters (copy)
    u100.color = p102;

    if u101 == u100.text and u100.letters then
        for _, v in ipairs(u100.letters) do
            v.halo.TextColor3 = p102 or Color3_fromRGB_ret5;
            v.haloStroke.Color = p102 or Color3_fromRGB_ret5;
        end;

        return;
    end;

    u100.text = u101;

    if not u100.worn then
        return;
    end;

    if u101 == "" then
        clearLetters(u100);

        return;
    end;

    measure(u101, function(p103) -- Line: 424
        -- upvalues: u100 (copy), u101 (copy), buildLetters (ref)
        if u100.text ~= u101 or not u100.worn then
            return;
        end;

        buildLetters(u100, p103);
        u100.onLayout();
    end);
end;

local function hideShock(p104: table) -- Line: 431
    for _, v in ipairs(p104.shock) do
        v.Visible = false;
    end;
end;

local function hideFx(p105: table) -- Line: 435
    p105.aura.Visible = false;

    for _, v in ipairs(p105.shock) do
        v.Visible = false;
    end;

    for i = 1, 2 do
        p105.heads[i].Visible = false;

        for _, v in ipairs(p105.segments[i]) do
            v.frame.Visible = false;
        end;

        for _, v in ipairs(p105.licks[i]) do
            v.frame.Visible = false;
        end;
    end;

    for _, v in ipairs(p105.flames) do
        v.Visible = false;
    end;

    for _, v in ipairs(p105.sparks) do
        v.frame.Visible = false;
        v.born = (-1 / 0);
    end;

    for _, v in ipairs(p105.embers) do
        local core = v.core;
        v.glow.Visible = false;
        core.Visible = false;
        v.born = (-1 / 0);
    end;
end;

local function hideParticles(p106: table) -- Line: 454
    for _, v in ipairs(p106.shock) do
        v.Visible = false;
    end;

    for _, v in ipairs(p106.sparks) do
        v.frame.Visible = false;
        v.born = (-1 / 0);
    end;

    for _, v in ipairs(p106.embers) do
        local core = v.core;
        v.glow.Visible = false;
        core.Visible = false;
        v.born = (-1 / 0);
    end;
end;

local function hold(p107: table) -- Line: 467
    -- upvalues: hideFx (copy), letterColors (copy)
    p107.still = true;
    hideFx(p107);
    local letters = p107.letters;

    if letters then
        for _, v in ipairs(letters) do
            local label = v.label;
            local halo = v.halo;
            local UDim2_fromOffset_ret = UDim2.fromOffset(v.x, 0);
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(v.x, 0);
            label.Position = UDim2_fromOffset_ret;
            halo.Position = UDim2_fromOffset_ret2;
            local halo2 = v.halo;
            v.label.Rotation = 0;
            halo2.Rotation = 0;
            v.gradient.Color = letterColors(v.x, 0, 0, 0);
            v.haloStroke.Transparency = 0.5;
        end;
    end;
end;

function u1.SetWorn(p108: table, p109: boolean) -- Line: 481
    -- upvalues: u63 (copy), u1 (copy), hideFx (copy), clearLetters (copy)
    if p108.worn == p109 then
        return;
    end;

    p108.worn = p109;
    u63[p108] = p109 and true or nil;
    p108.padding.PaddingLeft = UDim.new(0, p109 and 18 or 0);
    p108.padding.PaddingRight = UDim.new(0, p109 and 18 or 0);
    p108.geometry = nil;

    if not p109 then
        hideFx(p108);
        clearLetters(p108);
        p108.onLayout();

        return;
    end;

    p108.born = os.clock();
    p108.still = false;
    local text = p108.text;
    p108.text = "";
    u1.SetText(p108, text, p108.color);
end;

function u1.Destroy(p110: table) -- Line: 501
    -- upvalues: u63 (copy)
    u63[p110] = nil;
    p110.worn = false;
end;

local function measureGeometry(p111: table) -- Line: 508
    local AbsolutePosition = p111.content.AbsolutePosition;
    local math_max_ret = math.max(p111.scale.Scale, 0.01);
    local v112 = (p111.holder.AbsolutePosition - AbsolutePosition) / math_max_ret;
    local v113 = p111.holder.AbsoluteSize / math_max_ret;
    local v114 = {
        cx = v112.X + v113.X / 2,
        cy = v112.Y + v113.Y / 2 + 1,
        rx = v113.X / 2,
        textLeft = v112.X + 18,
        textRight = v112.X + v113.X - 18
    };
    p111.geometry = v114;

    return v114;
end;

function u1.Step(u115: number) -- Line: 522
    -- upvalues: u63 (copy), u64 (ref), GraphicsSettings (copy), GuiService (copy), hold (copy), hideParticles (copy), measureGeometry (copy), u12 (copy), Vector2_new_ret4 (copy), Vector2_new_ret5 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret5 (copy), u7 (copy), letterColors (copy)
    if next(u63) == nil or u115 < u64 then
        return;
    end;

    u64 = u115 + GraphicsSettings.AnimationInterval();
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v116 = GraphicsSettings.ParticleRate();
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i in pairs(u63) do
        local gui = i.gui;

        if gui.Parent then
            if gui.Enabled and not GraphicsSettings.CrowdLite(gui) then
                local Adornee = gui.Adornee;
                local v117, v118, u119, v120, v121, v122, v123, v124, u125, v126, v127, v128, v129, v130, v131, v132, v133, v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145, v146, v147, v148, v149, v150, v151, v152, v153, v154, v155, v156, v157, v158, v159, v160, v161, v162, v163, v164, v165, v166, v167, v168, v169, v170, v171, v172, v173, v174, v175, v176, v177, v178, v179, v180, v181, v182, v183, v184, v185, v186, v187, v188, v189, v190, v191, v192, v193, v194, v195, v196, v197, v198, v199, v200, v201, v202, v203, v204, v205, v206, v207, v208, v209, v210, v211, v212, v213, v214, v215, v216, v217, v218, v219, v220, v221, v222, v223, v224, v225, v226, v227, v228, v229, v230, v231, v232, v233, v234, v235, v236, v237, v238, v239, v240, v241, v242, v243, v244, v245, v246, v247, v248, v249;

                if workspace_CurrentCamera and (Adornee and Adornee:IsA("BasePart")) then
                    v117 = (Adornee.Position - workspace_CurrentCamera.CFrame.Position).Magnitude;

                    if gui.MaxDistance >= v117 then
                        if ReducedMotionEnabled then
                            if not i.still then
                                hold(i);
                            end;
                        else
                            i.still = false;

                            if v117 <= 60 then
                                v118 = v116 > 0.05;
                            else
                                v118 = false;
                            end;

                            if i.full and not v118 then
                                hideParticles(i);
                            end;

                            i.full = v118;
                            u119 = i.geometry or measureGeometry(i);
                            v120 = u115 - i.born;
                            v121 = math.floor(v120 / 5.2);
                            v122 = v120 - v121 * 5.2;

                            if v122 < 0.3 then
                                v123 = v122 / 0.3;
                                v124 = v123 * v123 * (3 - v123 * 2);
                            else
                                v124 = v122 < 0.75 and 1 or (v122 >= 1.5 and 0 or 1 - (v122 - 0.75) / 0.75);
                            end;

                            u125 = u119.rx;
                            v126 = 12;

                            v127 = function(p250: number, p251: number) -- Line: 557, Name: onRing
                                -- upvalues: u125 (copy), u119 (copy)
                                local v252 = math.cos(p250) * (u125 + p251);
                                local v253 = math.sin(p250) * (p251 * 0.5 + 12);

                                return u119.cx + v252 * 0.9928086358538663 - v253 * -0.11971220728891936, u119.cy + v252 * -0.11971220728891936 + v253 * 0.9928086358538663;
                            end;

                            v128 = i.aura;
                            v128.Visible = true;
                            v128.Position = UDim2.fromOffset(u119.cx, u119.cy);
                            v128.Size = UDim2.fromOffset(2 * u125 + 14, 42);
                            v128.ImageTransparency = 0.72 - v124 * 0.26;
                            v129 = 2.1;
                            v130 = v121 * u12;
                            v131 = math.min(v122, 0.3) / 0.3;
                            v132 = (v131 ^ 3 - v131 ^ 4 / 2) * 0.3;

                            if v122 > 0.3 then
                                v132 = v132 + (math.min(v122, 0.75) - 0.3);
                            end;

                            if v122 > 0.75 then
                                v133 = math.min(v122, 1.5) - 0.75;
                                v132 = v132 + (v133 - v133 * v133 / 1.5);
                            end;

                            v134 = v129 * (v120 + (v130 + v132) * 1.6);
                            v135 = v124 * 0.9000000000000001 + 1.8;
                            v136 = i;

                            for i2 = 1, 2 do
                                v137 = v134 + (i2 - 1) * 3.141592653589793;
                                v138 = v136.segments[i2];
                                v139 = i2;

                                for i3, v in ipairs(v138) do
                                    v140 = v137 - v.u * v135;
                                    v141 = math.sin(v140) > 0;
                                    v142 = math.noise(v140 * 3 + u115 * 9, v139 * 7.3) * 1.5 * v.u * 2;
                                    v143 = math.cos(v140) * (u125 + v142);
                                    v144 = math.sin(v140) * (v142 * 0.5 + 12);
                                    v145 = u119.cx + v143 * 0.9928086358538663 - v144 * -0.11971220728891936;
                                    v146 = u119.cy + v143 * -0.11971220728891936 + v144 * 0.9928086358538663;
                                    v147 = v.frame;
                                    v147.Visible = true;
                                    v147.Position = UDim2.fromOffset(math.round(v145), (math.round(v146)));
                                    v147.ZIndex = v141 and 6 or 0;
                                    v147.BackgroundTransparency = 1 - (1 - v.u * v.u) * (v141 and 1 or 0.6);
                                end;

                                for i3, v in ipairs(v136.licks[v139]) do
                                    v148 = v138[v.segment + 1];

                                    if v118 then
                                        v149 = (math.noise(i3 * 1.7, u115 * 14 + v139 * 3) + 0.5) * 5 * (1 - v148.u * 0.8);
                                        v150 = math.round(v149);
                                    else
                                        v150 = 0;
                                    end;

                                    if v150 < 1 then
                                        v.frame.Visible = false;
                                    else
                                        v151 = v.frame;
                                        v151.Visible = true;
                                        v151.Size = UDim2.fromOffset(1, v150);
                                        v151.Position = UDim2.new(0, v148.frame.Position.X.Offset, 0, v148.frame.Position.Y.Offset - math.floor(v148.size / 2));
                                        v151.ZIndex = v148.frame.ZIndex;
                                        v151.BackgroundTransparency = v148.frame.BackgroundTransparency + 0.15;
                                    end;
                                end;

                                v152 = math.cos(v137) * (u125 + 0);
                                v153 = math.sin(v137) * 12;
                                v154 = u119.cx + v152 * 0.9928086358538663 - v153 * -0.11971220728891936;
                                v155 = u119.cy + v152 * -0.11971220728891936 + v153 * 0.9928086358538663;
                                v156 = math.sin(v137) > 0;
                                v157 = v136.heads[v139];
                                v157.Visible = true;
                                v157.Position = UDim2.fromOffset(math.round(v154), (math.round(v155)));
                                v157.ZIndex = v156 and 6 or 0;
                                v157.ImageTransparency = 1 - (v124 * 0.3 + 0.6) * (v156 and 1 or 0.6);

                                if v118 and (v139 == 1 and v136.nextSpark <= u115) then
                                    v136.nextSpark = u115 + 0.06 / v116;

                                    for i3 = 0, 1 do
                                        v158 = v134 + i3 * 3.141592653589793;
                                        v159 = math.cos(v158) * (u125 + 0);
                                        v160 = math.sin(v158) * 12;
                                        v161 = u119.cx + v159 * 0.9928086358538663 - v160 * -0.11971220728891936;
                                        v162 = u119.cy + v159 * -0.11971220728891936 + v160 * 0.9928086358538663;
                                        v163 = i3;

                                        for i4, v in ipairs(v136.sparks) do
                                            if u115 - v.born >= v.life then
                                                v164 = math.random() * 2 - 1;
                                                v165 = 0.35 + math.random() * 0.35;
                                                v.born = u115;
                                                v.life = v165;
                                                v.x = v161;
                                                v.y = v162;
                                                v.vx = -math.sin(v158) * 14 + v164 * 6;
                                                v.vy = math.cos(v158) * (12 / u125) * 6;
                                                v.up = 10 + math.random() * 16;
                                                break;
                                            end;
                                        end;
                                    end;
                                end;
                            end;

                            v166 = v136.flames;

                            v167 = function(p254: number) -- Line: 632
                                -- upvalues: u115 (copy)
                                return math.floor(u115 * 12 + p254) % 8;
                            end;

                            v168 = u119.cy + 5;

                            for i2, v in ipairs({
                                {
                                    3,
                                    0,
                                    u119.textLeft - 13,
                                    v168,
                                    0
                                },
                                {
                                    4,
                                    3,
                                    u119.textRight + 13,
                                    v168,
                                    0
                                },
                                {
                                    0,
                                    5,
                                    u119.textLeft - 8,
                                    v168 + 6,
                                    0
                                },
                                {
                                    0,
                                    2,
                                    u119.textRight + 8,
                                    v168 + 6,
                                    0
                                },
                                {
                                    3,
                                    6,
                                    u119.textLeft - 21,
                                    v168 - 6,
                                    1
                                },
                                {
                                    4,
                                    1,
                                    u119.textRight + 21,
                                    v168 - 6,
                                    1
                                }
                            }) do
                                v169 = v166[i2];
                                v170 = v[5] == 1;

                                if v170 and v124 <= 0.2 then
                                    v169.Visible = false;
                                else
                                    v169.Visible = true;
                                    v169.ImageRectOffset = Vector2.new(math.floor(u115 * 12 + v[2]) % 8 * Vector2_new_ret4.X, v[1] * Vector2_new_ret4.Y) + Vector2_new_ret5;
                                    v169.Position = UDim2.fromOffset(math.round(v[3]), (math.round(v[4])));
                                    v169.ImageTransparency = not v170 and 0 or 1 - v124;
                                end;
                            end;

                            if v118 and (v122 >= 0.3 and v136.burstCycle ~= v121) then
                                v136.burstCycle = v121;
                                v171 = 0;

                                for i2, v in ipairs(v136.sparks) do
                                    if v171 >= 14 then
                                        break;
                                    end;

                                    if u115 - v.born >= v.life then
                                        v172 = v171 / 14 * 2 * 3.141592653589793 + math.random() * 0.2;
                                        v173 = 30 + math.random() * 18;
                                        v174 = 0.5 + math.random() * 0.3;
                                        v.born = u115;
                                        v.life = v174;
                                        v175 = u119.cx + math.cos(v172) * u125 * 0.6;
                                        v176 = u119.cy + math.sin(v172) * 12 * 0.6;
                                        v.x = v175;
                                        v.y = v176;
                                        v177 = math.cos(v172) * v173 * 1.4;
                                        v178 = math.sin(v172) * v173 * 0.6;
                                        v.vx = v177;
                                        v.vy = v178;
                                        v.up = 6;
                                        v171 = v171 + 1;
                                    end;
                                end;

                                v136.nextEmber = u115;

                                for i2 = 1, 6 do
                                    v179 = i2;

                                    for i3, v in ipairs(v136.embers) do
                                        if u115 - v.born >= v.life then
                                            v136.emberSide = -v136.emberSide;
                                            v180 = 1.2 + math.random() * 0.6;
                                            v.born = u115;
                                            v.life = v180;

                                            if v136.emberSide < 0 then
                                                v181 = u119.textLeft - 12;
                                            else
                                                v181 = u119.textRight + 12;
                                            end;

                                            v.x = v181;
                                            v.y = u119.cy - 7;
                                            v.drift = v136.emberSide * (4 + math.random() * 10);
                                            v182 = 28 + math.random() * 16;
                                            v183 = math.random() * 6.28;
                                            v.rise = v182;
                                            v.phase = v183;
                                            break;
                                        end;
                                    end;
                                end;
                            end;

                            v184 = (v122 - 0.3) / 0.6;

                            if v118 and (v184 >= 0 and v184 <= 1) then
                                v185 = 1 - (1 - v184) ^ 3;
                                v186 = u125 * (0.9 + v185 * 0.7);
                                v187 = v126 * (0.9 + v185 * 1.1);
                                v188 = v184 < 0.3 and 2 or 1;
                                v189 = { Color3_fromRGB_ret, Color3_fromRGB_ret3, Color3_fromRGB_ret5 };
                                v190 = math.clamp(v184, 0, 1) * (#v189 - 1);
                                v191 = #v189 - 2;
                                v192 = math.floor(v190);
                                v193 = math.min(v191, v192);
                                v194 = v189[v193 + 1]:Lerp(v189[v193 + 2], v190 - v193);

                                for i2, v in ipairs(v136.shock) do
                                    v195 = i2 / 36 * 2 * 3.141592653589793;
                                    v196 = math.cos(v195) * v186;
                                    v197 = math.sin(v195) * v187;
                                    v.Visible = true;
                                    v.Position = UDim2.fromOffset(math.round(u119.cx + v196 * 0.9928086358538663 - v197 * -0.11971220728891936), (math.round(u119.cy + v196 * -0.11971220728891936 + v197 * 0.9928086358538663)));
                                    v.Size = UDim2.fromOffset(v188, v188);
                                    v.BackgroundColor3 = v194;
                                    v.BackgroundTransparency = 0.1 + v184 * 0.9;
                                end;
                            elseif v136.shock[1].Visible then
                                for i2, v in ipairs(v136.shock) do
                                    v.Visible = false;
                                end;
                            end;

                            if v118 then
                                if v136.nextEmber <= u115 then
                                    v136.nextEmber = u115 + 0.2 / v116;

                                    for i2, v in ipairs(v136.embers) do
                                        if u115 - v.born >= v.life then
                                            v136.emberSide = -v136.emberSide;
                                            v198 = 1 + math.random() * 0.6;
                                            v.born = u115;
                                            v.life = v198;

                                            if v136.emberSide < 0 then
                                                v199 = u119.textLeft - 12;
                                            else
                                                v199 = u119.textRight + 12;
                                            end;

                                            v.x = v199;
                                            v.y = u119.cy - 7;
                                            v.drift = v136.emberSide * (2 + math.random() * 6);
                                            v200 = 18 + math.random() * 12;
                                            v201 = math.random() * 6.28;
                                            v.rise = v200;
                                            v.phase = v201;
                                            break;
                                        end;
                                    end;
                                end;

                                for i2, v in ipairs(v136.embers) do
                                    v202 = u115 - v.born;

                                    if v.life <= v202 then
                                        if v.core.Visible then
                                            v203 = v.glow;
                                            v204 = v.core;
                                            v203.Visible = false;
                                            v204.Visible = false;
                                        end;
                                    else
                                        v205 = v202 / v.life;
                                        v206 = UDim2.fromOffset;
                                        v207 = v.x + v.drift * v205 + math.sin(v.phase + v202 * 5) * 2;
                                        v208 = v206(math.round(v207), (math.round(v.y - v.rise * v205)));
                                        v209 = (v205 >= 0.1 and 1 or v205 / 0.1) * (1 - v205);
                                        v210 = (u115 + v.phase) % 0.8 / 0.8;

                                        if v210 < 0.1 then
                                            v211 = v210 / 0.1;
                                        else
                                            v211 = v210 < 0.45 and 1 or (v210 >= 0.7 and 0.15 or 1 - (v210 - 0.45) / 0.25);
                                        end;

                                        v212 = v209 * v211;
                                        v213 = v.glow;
                                        v214 = v.core;
                                        v213.Visible = true;
                                        v214.Visible = true;
                                        v215 = v.glow;
                                        v216 = v.core;
                                        v215.Position = v208;
                                        v216.Position = v208;
                                        v.glow.ImageTransparency = 1 - 0.75 * v212;
                                        v.core.BackgroundTransparency = 1 - v212;
                                    end;
                                end;

                                for i2, v in ipairs(v136.sparks) do
                                    v217 = u115 - v.born;

                                    if v.life <= v217 then
                                        if v.frame.Visible then
                                            v.frame.Visible = false;
                                        end;
                                    else
                                        v218 = v217 / v.life;
                                        v219 = v.frame;
                                        v219.Visible = true;
                                        v219.Position = UDim2.fromOffset(math.round(v.x + v.vx * v218), (math.round(v.y + v.vy * v218 - v.up * v218 * (1 - v218 * 0.3))));
                                        v220 = v218 < 0.4 and 2 or 1;
                                        v219.Size = UDim2.fromOffset(v220, v220);
                                        v221 = u7;
                                        v222 = math.clamp(v218, 0, 1) * (#v221 - 1);
                                        v223 = #v221 - 2;
                                        v224 = math.floor(v222);
                                        v225 = math.min(v223, v224);
                                        v219.BackgroundColor3 = v221[v225 + 1]:Lerp(v221[v225 + 2], v222 - v225);
                                        v219.BackgroundTransparency = v218;
                                    end;
                                end;
                            end;

                            v226 = v136.letters;

                            if v226 then
                                v227 = u119.textRight - u119.textLeft;
                                v228 = (v122 - 0.18) / 0.6;
                                v229 = (v228 < 0 or v228 > 1) and (-1 / 0) or v228 * v227;
                                v230 = v120 % 2.6 / 0.55;
                                v231 = v230 > 1 and (-1 / 0) or -10 + (v227 + 20) * (v230 * v230 * (3 - v230 * 2));

                                for i2, v in ipairs(v226) do
                                    v232 = v.x + 4;
                                    v233 = 1 - math.abs(v229 - v232) / 12;
                                    v234 = math.max(0, v233);
                                    v235 = 1 - math.abs(v231 - v232) / 9;
                                    v236 = math.max(0, v235);
                                    v237 = (math.noise(i2 * 3.1, u115 * 7) + 0.5) * 0.25;
                                    v238 = math.sin(u115 * 6.1 + i2 * 1.9) * 0.55 - v234 * 3;
                                    v239 = math.round(v238);
                                    v240 = math.sin(u115 * 3.7 + i2 * 1.3) * 2.5 + v234 * 5;
                                    v241 = UDim2.fromOffset(v.x, v239);
                                    v242 = v.label;
                                    v243 = v.halo;
                                    v242.Position = v241;
                                    v243.Position = v241;
                                    v244 = v.label;
                                    v245 = v.halo;
                                    v244.Rotation = v240;
                                    v245.Rotation = v240;
                                    v246, v247 = letterColors(v.x, u115, v237 + v124 * 0.35, (math.max(v234, v236 * 0.85)));
                                    v.gradient.Color = v246;

                                    if not v136.color then
                                        v248 = v.halo;
                                        v249 = v.haloStroke;
                                        v248.TextColor3 = v247;
                                        v249.Color = v247;
                                    end;

                                    v.haloStroke.Transparency = 0.5 - v124 * 0.25 - v234 * 0.15 - v236 * 0.15;
                                end;
                            end;
                        end;
                    end;
                else
                    v117 = 0;

                    if ReducedMotionEnabled then
                        if not i.still then
                            hold(i);
                        end;
                    else
                        i.still = false;

                        if v117 <= 60 then
                            v118 = v116 > 0.05;
                        else
                            v118 = false;
                        end;

                        if i.full and not v118 then
                            hideParticles(i);
                        end;

                        i.full = v118;
                        u119 = i.geometry or measureGeometry(i);
                        v120 = u115 - i.born;
                        v121 = math.floor(v120 / 5.2);
                        v122 = v120 - v121 * 5.2;

                        if v122 < 0.3 then
                            v123 = v122 / 0.3;
                            v124 = v123 * v123 * (3 - v123 * 2);
                        else
                            v124 = v122 < 0.75 and 1 or (v122 >= 1.5 and 0 or 1 - (v122 - 0.75) / 0.75);
                        end;

                        u125 = u119.rx;
                        v126 = 12;

                        v127 = function(p250: number, p251: number) -- Line: 557, Name: onRing
                            -- upvalues: u125 (copy), u119 (copy)
                            local v252 = math.cos(p250) * (u125 + p251);
                            local v253 = math.sin(p250) * (p251 * 0.5 + 12);

                            return u119.cx + v252 * 0.9928086358538663 - v253 * -0.11971220728891936, u119.cy + v252 * -0.11971220728891936 + v253 * 0.9928086358538663;
                        end;

                        v128 = i.aura;
                        v128.Visible = true;
                        v128.Position = UDim2.fromOffset(u119.cx, u119.cy);
                        v128.Size = UDim2.fromOffset(2 * u125 + 14, 42);
                        v128.ImageTransparency = 0.72 - v124 * 0.26;
                        v129 = 2.1;
                        v130 = v121 * u12;
                        v131 = math.min(v122, 0.3) / 0.3;
                        v132 = (v131 ^ 3 - v131 ^ 4 / 2) * 0.3;

                        if v122 > 0.3 then
                            v132 = v132 + (math.min(v122, 0.75) - 0.3);
                        end;

                        if v122 > 0.75 then
                            v133 = math.min(v122, 1.5) - 0.75;
                            v132 = v132 + (v133 - v133 * v133 / 1.5);
                        end;

                        v134 = v129 * (v120 + (v130 + v132) * 1.6);
                        v135 = v124 * 0.9000000000000001 + 1.8;
                        v136 = i;

                        for i2 = 1, 2 do
                            v137 = v134 + (i2 - 1) * 3.141592653589793;
                            v138 = v136.segments[i2];
                            v139 = i2;

                            for i3, v in ipairs(v138) do
                                v140 = v137 - v.u * v135;
                                v141 = math.sin(v140) > 0;
                                v142 = math.noise(v140 * 3 + u115 * 9, v139 * 7.3) * 1.5 * v.u * 2;
                                v143 = math.cos(v140) * (u125 + v142);
                                v144 = math.sin(v140) * (v142 * 0.5 + 12);
                                v145 = u119.cx + v143 * 0.9928086358538663 - v144 * -0.11971220728891936;
                                v146 = u119.cy + v143 * -0.11971220728891936 + v144 * 0.9928086358538663;
                                v147 = v.frame;
                                v147.Visible = true;
                                v147.Position = UDim2.fromOffset(math.round(v145), (math.round(v146)));
                                v147.ZIndex = v141 and 6 or 0;
                                v147.BackgroundTransparency = 1 - (1 - v.u * v.u) * (v141 and 1 or 0.6);
                            end;

                            for i3, v in ipairs(v136.licks[v139]) do
                                v148 = v138[v.segment + 1];

                                if v118 then
                                    v149 = (math.noise(i3 * 1.7, u115 * 14 + v139 * 3) + 0.5) * 5 * (1 - v148.u * 0.8);
                                    v150 = math.round(v149);
                                else
                                    v150 = 0;
                                end;

                                if v150 < 1 then
                                    v.frame.Visible = false;
                                else
                                    v151 = v.frame;
                                    v151.Visible = true;
                                    v151.Size = UDim2.fromOffset(1, v150);
                                    v151.Position = UDim2.new(0, v148.frame.Position.X.Offset, 0, v148.frame.Position.Y.Offset - math.floor(v148.size / 2));
                                    v151.ZIndex = v148.frame.ZIndex;
                                    v151.BackgroundTransparency = v148.frame.BackgroundTransparency + 0.15;
                                end;
                            end;

                            v152 = math.cos(v137) * (u125 + 0);
                            v153 = math.sin(v137) * 12;
                            v154 = u119.cx + v152 * 0.9928086358538663 - v153 * -0.11971220728891936;
                            v155 = u119.cy + v152 * -0.11971220728891936 + v153 * 0.9928086358538663;
                            v156 = math.sin(v137) > 0;
                            v157 = v136.heads[v139];
                            v157.Visible = true;
                            v157.Position = UDim2.fromOffset(math.round(v154), (math.round(v155)));
                            v157.ZIndex = v156 and 6 or 0;
                            v157.ImageTransparency = 1 - (v124 * 0.3 + 0.6) * (v156 and 1 or 0.6);

                            if v118 and (v139 == 1 and v136.nextSpark <= u115) then
                                v136.nextSpark = u115 + 0.06 / v116;

                                for i3 = 0, 1 do
                                    v158 = v134 + i3 * 3.141592653589793;
                                    v159 = math.cos(v158) * (u125 + 0);
                                    v160 = math.sin(v158) * 12;
                                    v161 = u119.cx + v159 * 0.9928086358538663 - v160 * -0.11971220728891936;
                                    v162 = u119.cy + v159 * -0.11971220728891936 + v160 * 0.9928086358538663;
                                    v163 = i3;

                                    for i4, v in ipairs(v136.sparks) do
                                        if u115 - v.born >= v.life then
                                            v164 = math.random() * 2 - 1;
                                            v165 = 0.35 + math.random() * 0.35;
                                            v.born = u115;
                                            v.life = v165;
                                            v.x = v161;
                                            v.y = v162;
                                            v.vx = -math.sin(v158) * 14 + v164 * 6;
                                            v.vy = math.cos(v158) * (12 / u125) * 6;
                                            v.up = 10 + math.random() * 16;
                                            break;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        v166 = v136.flames;

                        v167 = function(p254: number) -- Line: 632
                            -- upvalues: u115 (copy)
                            return math.floor(u115 * 12 + p254) % 8;
                        end;

                        v168 = u119.cy + 5;

                        for i2, v in ipairs({
                            {
                                3,
                                0,
                                u119.textLeft - 13,
                                v168,
                                0
                            },
                            {
                                4,
                                3,
                                u119.textRight + 13,
                                v168,
                                0
                            },
                            {
                                0,
                                5,
                                u119.textLeft - 8,
                                v168 + 6,
                                0
                            },
                            {
                                0,
                                2,
                                u119.textRight + 8,
                                v168 + 6,
                                0
                            },
                            {
                                3,
                                6,
                                u119.textLeft - 21,
                                v168 - 6,
                                1
                            },
                            {
                                4,
                                1,
                                u119.textRight + 21,
                                v168 - 6,
                                1
                            }
                        }) do
                            v169 = v166[i2];
                            v170 = v[5] == 1;

                            if v170 and v124 <= 0.2 then
                                v169.Visible = false;
                            else
                                v169.Visible = true;
                                v169.ImageRectOffset = Vector2.new(math.floor(u115 * 12 + v[2]) % 8 * Vector2_new_ret4.X, v[1] * Vector2_new_ret4.Y) + Vector2_new_ret5;
                                v169.Position = UDim2.fromOffset(math.round(v[3]), (math.round(v[4])));
                                v169.ImageTransparency = not v170 and 0 or 1 - v124;
                            end;
                        end;

                        if v118 and (v122 >= 0.3 and v136.burstCycle ~= v121) then
                            v136.burstCycle = v121;
                            v171 = 0;

                            for i2, v in ipairs(v136.sparks) do
                                if v171 >= 14 then
                                    break;
                                end;

                                if u115 - v.born >= v.life then
                                    v172 = v171 / 14 * 2 * 3.141592653589793 + math.random() * 0.2;
                                    v173 = 30 + math.random() * 18;
                                    v174 = 0.5 + math.random() * 0.3;
                                    v.born = u115;
                                    v.life = v174;
                                    v175 = u119.cx + math.cos(v172) * u125 * 0.6;
                                    v176 = u119.cy + math.sin(v172) * 12 * 0.6;
                                    v.x = v175;
                                    v.y = v176;
                                    v177 = math.cos(v172) * v173 * 1.4;
                                    v178 = math.sin(v172) * v173 * 0.6;
                                    v.vx = v177;
                                    v.vy = v178;
                                    v.up = 6;
                                    v171 = v171 + 1;
                                end;
                            end;

                            v136.nextEmber = u115;

                            for i2 = 1, 6 do
                                v179 = i2;

                                for i3, v in ipairs(v136.embers) do
                                    if u115 - v.born >= v.life then
                                        v136.emberSide = -v136.emberSide;
                                        v180 = 1.2 + math.random() * 0.6;
                                        v.born = u115;
                                        v.life = v180;

                                        if v136.emberSide < 0 then
                                            v181 = u119.textLeft - 12;
                                        else
                                            v181 = u119.textRight + 12;
                                        end;

                                        v.x = v181;
                                        v.y = u119.cy - 7;
                                        v.drift = v136.emberSide * (4 + math.random() * 10);
                                        v182 = 28 + math.random() * 16;
                                        v183 = math.random() * 6.28;
                                        v.rise = v182;
                                        v.phase = v183;
                                        break;
                                    end;
                                end;
                            end;
                        end;

                        v184 = (v122 - 0.3) / 0.6;

                        if v118 and (v184 >= 0 and v184 <= 1) then
                            v185 = 1 - (1 - v184) ^ 3;
                            v186 = u125 * (0.9 + v185 * 0.7);
                            v187 = v126 * (0.9 + v185 * 1.1);
                            v188 = v184 < 0.3 and 2 or 1;
                            v189 = { Color3_fromRGB_ret, Color3_fromRGB_ret3, Color3_fromRGB_ret5 };
                            v190 = math.clamp(v184, 0, 1) * (#v189 - 1);
                            v191 = #v189 - 2;
                            v192 = math.floor(v190);
                            v193 = math.min(v191, v192);
                            v194 = v189[v193 + 1]:Lerp(v189[v193 + 2], v190 - v193);

                            for i2, v in ipairs(v136.shock) do
                                v195 = i2 / 36 * 2 * 3.141592653589793;
                                v196 = math.cos(v195) * v186;
                                v197 = math.sin(v195) * v187;
                                v.Visible = true;
                                v.Position = UDim2.fromOffset(math.round(u119.cx + v196 * 0.9928086358538663 - v197 * -0.11971220728891936), (math.round(u119.cy + v196 * -0.11971220728891936 + v197 * 0.9928086358538663)));
                                v.Size = UDim2.fromOffset(v188, v188);
                                v.BackgroundColor3 = v194;
                                v.BackgroundTransparency = 0.1 + v184 * 0.9;
                            end;
                        elseif v136.shock[1].Visible then
                            for i2, v in ipairs(v136.shock) do
                                v.Visible = false;
                            end;
                        end;

                        if v118 then
                            if v136.nextEmber <= u115 then
                                v136.nextEmber = u115 + 0.2 / v116;

                                for i2, v in ipairs(v136.embers) do
                                    if u115 - v.born >= v.life then
                                        v136.emberSide = -v136.emberSide;
                                        v198 = 1 + math.random() * 0.6;
                                        v.born = u115;
                                        v.life = v198;

                                        if v136.emberSide < 0 then
                                            v199 = u119.textLeft - 12;
                                        else
                                            v199 = u119.textRight + 12;
                                        end;

                                        v.x = v199;
                                        v.y = u119.cy - 7;
                                        v.drift = v136.emberSide * (2 + math.random() * 6);
                                        v200 = 18 + math.random() * 12;
                                        v201 = math.random() * 6.28;
                                        v.rise = v200;
                                        v.phase = v201;
                                        break;
                                    end;
                                end;
                            end;

                            for i2, v in ipairs(v136.embers) do
                                v202 = u115 - v.born;

                                if v.life <= v202 then
                                    if v.core.Visible then
                                        v203 = v.glow;
                                        v204 = v.core;
                                        v203.Visible = false;
                                        v204.Visible = false;
                                    end;
                                else
                                    v205 = v202 / v.life;
                                    v206 = UDim2.fromOffset;
                                    v207 = v.x + v.drift * v205 + math.sin(v.phase + v202 * 5) * 2;
                                    v208 = v206(math.round(v207), (math.round(v.y - v.rise * v205)));
                                    v209 = (v205 >= 0.1 and 1 or v205 / 0.1) * (1 - v205);
                                    v210 = (u115 + v.phase) % 0.8 / 0.8;

                                    if v210 < 0.1 then
                                        v211 = v210 / 0.1;
                                    else
                                        v211 = v210 < 0.45 and 1 or (v210 >= 0.7 and 0.15 or 1 - (v210 - 0.45) / 0.25);
                                    end;

                                    v212 = v209 * v211;
                                    v213 = v.glow;
                                    v214 = v.core;
                                    v213.Visible = true;
                                    v214.Visible = true;
                                    v215 = v.glow;
                                    v216 = v.core;
                                    v215.Position = v208;
                                    v216.Position = v208;
                                    v.glow.ImageTransparency = 1 - 0.75 * v212;
                                    v.core.BackgroundTransparency = 1 - v212;
                                end;
                            end;

                            for i2, v in ipairs(v136.sparks) do
                                v217 = u115 - v.born;

                                if v.life <= v217 then
                                    if v.frame.Visible then
                                        v.frame.Visible = false;
                                    end;
                                else
                                    v218 = v217 / v.life;
                                    v219 = v.frame;
                                    v219.Visible = true;
                                    v219.Position = UDim2.fromOffset(math.round(v.x + v.vx * v218), (math.round(v.y + v.vy * v218 - v.up * v218 * (1 - v218 * 0.3))));
                                    v220 = v218 < 0.4 and 2 or 1;
                                    v219.Size = UDim2.fromOffset(v220, v220);
                                    v221 = u7;
                                    v222 = math.clamp(v218, 0, 1) * (#v221 - 1);
                                    v223 = #v221 - 2;
                                    v224 = math.floor(v222);
                                    v225 = math.min(v223, v224);
                                    v219.BackgroundColor3 = v221[v225 + 1]:Lerp(v221[v225 + 2], v222 - v225);
                                    v219.BackgroundTransparency = v218;
                                end;
                            end;
                        end;

                        v226 = v136.letters;

                        if v226 then
                            v227 = u119.textRight - u119.textLeft;
                            v228 = (v122 - 0.18) / 0.6;
                            v229 = (v228 < 0 or v228 > 1) and (-1 / 0) or v228 * v227;
                            v230 = v120 % 2.6 / 0.55;
                            v231 = v230 > 1 and (-1 / 0) or -10 + (v227 + 20) * (v230 * v230 * (3 - v230 * 2));

                            for i2, v in ipairs(v226) do
                                v232 = v.x + 4;
                                v233 = 1 - math.abs(v229 - v232) / 12;
                                v234 = math.max(0, v233);
                                v235 = 1 - math.abs(v231 - v232) / 9;
                                v236 = math.max(0, v235);
                                v237 = (math.noise(i2 * 3.1, u115 * 7) + 0.5) * 0.25;
                                v238 = math.sin(u115 * 6.1 + i2 * 1.9) * 0.55 - v234 * 3;
                                v239 = math.round(v238);
                                v240 = math.sin(u115 * 3.7 + i2 * 1.3) * 2.5 + v234 * 5;
                                v241 = UDim2.fromOffset(v.x, v239);
                                v242 = v.label;
                                v243 = v.halo;
                                v242.Position = v241;
                                v243.Position = v241;
                                v244 = v.label;
                                v245 = v.halo;
                                v244.Rotation = v240;
                                v245.Rotation = v240;
                                v246, v247 = letterColors(v.x, u115, v237 + v124 * 0.35, (math.max(v234, v236 * 0.85)));
                                v.gradient.Color = v246;

                                if not v136.color then
                                    v248 = v.halo;
                                    v249 = v.haloStroke;
                                    v248.TextColor3 = v247;
                                    v249.Color = v247;
                                end;

                                v.haloStroke.Transparency = 0.5 - v124 * 0.25 - v234 * 0.15 - v236 * 0.15;
                            end;
                        end;
                    end;
                end;
            end;
        else
            u63[i] = nil;
        end;
    end;
end;

if RunService:IsClient() and RunService:IsRunning() then
    RunService.RenderStepped:Connect(function() -- Line: 787
        -- upvalues: u1 (copy)
        u1.Step(os.clock());
    end);
end;

return u1;