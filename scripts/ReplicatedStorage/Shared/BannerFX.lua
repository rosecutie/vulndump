-- Decompiled with Potassium's decompiler.

local u1 = {
    ANIM_FPS = 15,
    WHITE = Color3.fromRGB(255, 255, 255),
    RARITY = table.freeze({
        [0] = Color3.fromRGB(88, 214, 255),
        [1] = Color3.fromRGB(202, 132, 255),
        [2] = Color3.fromRGB(255, 206, 56)
    })
};
local WHITE = u1.WHITE;

function u1.Snap(p2: number, p3: number?) -- Line: 44
    local v4 = p3 or 2;

    return math.floor(p2 / v4 + 0.5) * v4;
end;

function u1.RarityColor(p5: number) -- Line: 49
    -- upvalues: u1 (copy)
    return u1.RARITY[p5] or u1.RARITY[0];
end;

function u1.NewStage() -- Line: 53
    -- upvalues: u1 (copy)
    local u6 = nil;
    u6 = {
        t = 0,
        acc = 0,
        updaters = {},

        Add = function(p7: function) -- Line: 59, Name: Add
            -- upvalues: u6 (ref)
            table.insert(u6.updaters, p7);
        end,

        Step = function(p8: number) -- Line: 62, Name: Step
            -- upvalues: u6 (ref), u1 (ref)
            local v9 = u6;
            v9.t = v9.t + p8;
            local v10 = u6;
            v10.acc = v10.acc + p8;
            local v11 = 1 / u1.ANIM_FPS;
            local v12;

            if v11 <= u6.acc then
                local v13 = u6;
                v13.acc = v13.acc % v11;
                v12 = true;
            else
                v12 = false;
            end;

            local updaters = u6.updaters;

            for i = #updaters, 1, -1 do
                local success, result = pcall(updaters[i], u6.t, p8, v12);
                local v14;

                if success and not result then
                    v14 = i;
                else
                    table.remove(updaters, i);
                    v14 = i;
                end;
            end;
        end,

        Clear = function() -- Line: 77, Name: Clear
            -- upvalues: u6 (ref)
            table.clear(u6.updaters);
        end
    };

    return u6;
end;

function u1.Block(p15: userdata, p16: number, p17: number, p18: number, p19: number, p20, p21: number?, p22: number?) -- Line: 85
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.Position = UDim2.fromOffset(p16, p17);
    Frame.Size = UDim2.fromOffset(p18, p19);
    Frame.BackgroundColor3 = p20;
    Frame.BackgroundTransparency = p22 or 0;
    Frame.ZIndex = p21 or 1;
    Frame.Parent = p15;

    return Frame;
end;

local Block = u1.Block;

function u1.Circle(p23: userdata, p24, p25: number, p26, p27: number, p28: number?) -- Line: 98
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = p24;
    Frame.Size = UDim2.fromOffset(p25, p25);
    Frame.BackgroundColor3 = p26;
    Frame.BackgroundTransparency = p27;
    Frame.ZIndex = p28 or 1;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame;
    Frame.Parent = p23;

    return Frame;
end;

function u1.Glow(p29: userdata, p30, p31: number, p32, p33: number?) -- Line: 115
    -- upvalues: u1 (copy), WHITE (copy)
    return { u1.Circle(p29, p30, p31, p32, 0.88, p33), u1.Circle(p29, p30, math.floor(p31 * 0.62), p32, 0.76, p33), u1.Circle(p29, p30, math.floor(p31 * 0.32), p32:Lerp(WHITE, 0.5), 0.55, p33) };
end;

local u34 = { { 3, 0, 1, 1 }, { 2, 1, 3, 1 }, { 0, 2, 7, 1 }, { 1, 3, 5, 1 }, { 2, 4, 3, 1 }, { 1, 5, 2, 1 }, { 4, 5, 2, 1 }, { 1, 6, 1, 1 }, { 5, 6, 1, 1 } };
local u35 = { { 2, 0, 1, 1 }, { 1, 1, 3, 1 }, { 0, 2, 5, 1 }, { 1, 3, 3, 1 }, { 1, 4, 1, 1 }, { 3, 4, 1, 1 } };
local Color3_fromRGB_ret = Color3.fromRGB(8, 10, 24);

function u1.PixelStar(p36: userdata, p37: number, p38, p39: number?, p40: boolean?, p41: boolean?) -- Line: 135
    -- upvalues: u35 (copy), u34 (copy), Block (copy), Color3_fromRGB_ret (copy)
    local v42 = p40 and 5 or 7;
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(v42 * p37 + (not p41 and 0 or p37), v42 * p37 + (not p41 and 0 or p37));
    Frame.ZIndex = p39 or 1;
    local v43;

    if p40 then
        v43 = u35;
    else
        v43 = u34;
    end;

    if p41 then
        for _, v in ipairs(v43) do
            Block(Frame, (v[1] + 1) * p37, (v[2] + 1) * p37, v[3] * p37, v[4] * p37, Color3_fromRGB_ret, (p39 or 1) + 1, 0.25);
        end;
    end;

    for _, v in ipairs(v43) do
        Block(Frame, v[1] * p37, v[2] * p37, v[3] * p37, v[4] * p37, p38, (p39 or 1) + 2);
    end;

    Frame.Parent = p36;

    return Frame;
end;

function u1.StarRow(p44: userdata, p45: number, p46: number, p47, p48: number, p49: number?, p50: boolean?, p51: boolean?, p52: boolean?) -- Line: 155
    -- upvalues: u1 (copy)
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.new(1, 0, 0, (p50 and 5 or 7) * p46 + (not p51 and 0 or p46));
    Frame.ZIndex = p49 or 1;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    local v53;

    if p52 then
        v53 = Enum.HorizontalAlignment.Left;
    else
        v53 = Enum.HorizontalAlignment.Center;
    end;

    UIListLayout.HorizontalAlignment = v53;
    UIListLayout.Padding = UDim.new(0, p48);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame;
    local v54 = {};

    for i = 1, p45 do
        local v55 = u1.PixelStar(Frame, p46, p47, p49, p50, p51);
        v55.LayoutOrder = i;
        v54[i] = v55;
        local _ = i;
    end;

    Frame.Parent = p44;

    return Frame, v54;
end;

function u1.Starfield(p56: table, p57: userdata, p58: number, p59: userdata, p60: number?) -- Line: 183
    -- upvalues: WHITE (copy), Block (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Starfield";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p60 or 1;
    Frame.Parent = p57;
    local u61 = {};

    for i = 1, p58 do
        local v62 = p59:NextInteger(1, 2) * 2;
        local v63;

        if p59:NextNumber() < 0.3 then
            v63 = Color3.fromRGB(160, 210, 255);
        else
            v63 = WHITE;
        end;

        local v64 = Block(Frame, 0, 0, v62, v62, v63, (p60 or 1) + 1, 0.5);
        v64.AnchorPoint = Vector2.new(0.5, 0.5);
        v64.Position = UDim2.fromScale(p59:NextNumber(0.02, 0.98), p59:NextNumber(0.02, 0.98));
        local v65 = {
            f = v64,
            phase = p59:NextNumber(0, 6.283185307179586),
            speed = p59:NextNumber(1.2, 3.2)
        };
        table.insert(u61, v65);
        local _ = i;
    end;

    p56.Add(function(p66: number, p67: number, p68: boolean) -- Line: 200
        -- upvalues: Frame (copy), u61 (copy)
        if not Frame.Parent then
            return true;
        end;

        if not p68 then
            return nil;
        end;

        for _, v in ipairs(u61) do
            local v69 = (math.sin(p66 * v.speed + v.phase) * 0.5 + 0.5) * 3;
            local math_floor_ret = math.floor(v69);
            v.f.BackgroundTransparency = (3 - math.min(math_floor_ret, 3)) * 0.22 + 0.2;
        end;

        return nil;
    end);

    return Frame;
end;

function u1.Fireflies(p70: table, p71: userdata, p72: number, u73: userdata, p74: number?) -- Line: 214
    -- upvalues: Block (copy), WHITE (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Fireflies";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p74 or 1;
    Frame.Parent = p71;
    local Color3_fromRGB_ret2 = Color3.fromRGB(214, 255, 140);
    local Color3_fromRGB_ret3 = Color3.fromRGB(255, 226, 120);
    local u75 = {};

    for i = 1, p72 do
        local v76 = u73:NextInteger(1, 2) * 2;
        local v77;

        if u73:NextNumber() < 0.75 then
            v77 = Color3_fromRGB_ret2;
        else
            v77 = Color3_fromRGB_ret3;
        end;

        local v78 = Block(Frame, 0, 0, v76 * 3, v76 * 3, v77, (p74 or 1) + 1, 0.82);
        v78.AnchorPoint = Vector2.new(0.5, 0.5);
        local v79 = Block(Frame, 0, 0, v76, v76, v77:Lerp(WHITE, 0.35), (p74 or 1) + 2, 0);
        v79.AnchorPoint = Vector2.new(0.5, 0.5);
        local v80 = {
            core = v79,
            halo = v78,
            x = u73:NextNumber(0.03, 0.97),
            y = u73:NextNumber(0.1, 1.05),
            rise = u73:NextNumber(0.012, 0.035),
            sway = u73:NextNumber(0.006, 0.02),
            phase = u73:NextNumber(0, 6.283185307179586),
            blink = u73:NextNumber(1.1, 2.6)
        };
        table.insert(u75, v80);
        local _ = i;
    end;

    p70.Add(function(p81: number, p82: number, p83: boolean) -- Line: 236
        -- upvalues: Frame (copy), u75 (copy), u73 (copy)
        if not Frame.Parent then
            return true;
        end;

        for _, v in ipairs(u75) do
            v.y = v.y - v.rise * p82;

            if v.y < -0.05 then
                v.y = 1.05;
                v.x = u73:NextNumber(0.03, 0.97);
            end;

            local UDim2_fromScale_ret = UDim2.fromScale(v.x + math.sin(p81 * 0.9 + v.phase) * v.sway, v.y);
            v.core.Position = UDim2_fromScale_ret;
            v.halo.Position = UDim2_fromScale_ret;

            if p83 then
                local v84 = math.sin(p81 * v.blink + v.phase) * 0.5 + 0.5;
                v.core.BackgroundTransparency = 0.6 - v84 * 0.6;
                v.halo.BackgroundTransparency = 0.95 - v84 * 0.15;
            end;
        end;

        return nil;
    end);

    return Frame;
end;

function u1.Rays(p85: table, p86: userdata, p87, u88: number, p89, u90: number, p91: number?) -- Line: 261
    -- upvalues: WHITE (copy), u1 (copy)
    local u92 = p91 or 1;
    local u93 = u88 * 2;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Rays";
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
    CanvasGroup.Position = p87;
    CanvasGroup.Size = UDim2.fromOffset(u93, u93);
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.ZIndex = u92;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = CanvasGroup;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = 1;
    UIScale.Parent = CanvasGroup;
    local NumberSequence_new_ret = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.32, 0.72),
        NumberSequenceKeypoint.new(0.5, 0.05),
        NumberSequenceKeypoint.new(0.68, 0.72),
        NumberSequenceKeypoint.new(1, 1)
    });

    local function layer(p94: number, p95: number, p96, p97: number, p98: number) -- Line: 285
        -- upvalues: u93 (copy), u92 (copy), u88 (copy), WHITE (ref), NumberSequence_new_ret (copy), CanvasGroup (copy)
        local Frame = Instance.new("Frame");
        Frame.BackgroundTransparency = 1;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromScale(0.5, 0.5);
        Frame.Size = UDim2.fromOffset(u93, u93);
        Frame.Rotation = p97;
        Frame.ZIndex = u92;

        for i = 1, p94 do
            local Frame2 = Instance.new("Frame");
            Frame2.BorderSizePixel = 0;
            Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame2.Position = UDim2.fromScale(0.5, 0.5);
            local v99;

            if i % 2 == 0 then
                v99 = p95;
            else
                v99 = p95 * 0.45;
            end;

            local math_floor_ret = math.floor(u88 * v99);
            local math_max_ret = math.max(2, math_floor_ret);
            Frame2.Size = UDim2.fromOffset(u93, math_max_ret);
            Frame2.Rotation = (i - 1) * 180 / p94;
            Frame2.BackgroundColor3 = WHITE;
            Frame2.BackgroundTransparency = p98;
            Frame2.ZIndex = u92;
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Transparency = NumberSequence_new_ret;
            UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p96), ColorSequenceKeypoint.new(0.5, p96:Lerp(WHITE, 0.6)), ColorSequenceKeypoint.new(1, p96) });
            UIGradient.Parent = Frame2;
            Frame2.Parent = Frame;
            local _ = i;
        end;

        Frame.Parent = CanvasGroup;

        return Frame;
    end;

    local u100 = layer(u90, 0.16, p89, 0, 0.35);
    local u101 = layer(math.max(2, u90 // 2), 0.06, p89:Lerp(WHITE, 0.5), 90 / u90, 0.2);
    u1.Glow(CanvasGroup, UDim2.fromScale(0.5, 0.5), math.floor(u88 * 0.8), p89, u92 + 1);
    CanvasGroup.Parent = p86;
    p85.Add(function(p102: number, p103: number, p104: boolean) -- Line: 324
        -- upvalues: CanvasGroup (copy), u100 (copy), u101 (copy), u90 (copy)
        if not CanvasGroup.Parent then
            return true;
        end;

        u100.Rotation = p102 * 9 % 360;
        u101.Rotation = (90 / u90 - p102 * 14) % 360;

        return nil;
    end);

    return {
        mask = CanvasGroup,
        scale = UIScale,

        Destroy = function() -- Line: 334, Name: Destroy
            -- upvalues: CanvasGroup (copy)
            CanvasGroup:Destroy();
        end
    };
end;

return table.freeze(u1);