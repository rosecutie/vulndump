-- Decompiled with Potassium's decompiler.

local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local HatLevels = require(Shared.HatLevels);
local Kinematics2D = require(Shared.Kinematics2D);
local TileConfig = require(Shared.TileConfig);
local v1 = {};
local u2 = Kinematics2D.ROOT_OFFSET / (TileConfig.TILE_SIZE_Y / 32);
local u3 = AssetImages.Get("zz_ice_cake.png");
local u4 = AssetImages.Get("maestro_hat.png");
local u5 = AssetImages.Get("maestro_bits.png");
local u6 = {
    Color3.fromRGB(52, 83, 173),
    Color3.fromRGB(92, 184, 249),
    Color3.fromRGB(168, 235, 255),
    Color3.fromRGB(241, 255, 255)
};
local u7 = {
    Color3.fromRGB(15, 11, 30),
    Color3.fromRGB(47, 37, 69),
    Color3.fromRGB(235, 157, 49),
    Color3.fromRGB(255, 241, 150)
};

local function block(p8: userdata, p9: string, p10: number) -- Line: 35
    local Frame = Instance.new("Frame");
    Frame.Name = p9;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p10;
    Frame.Parent = p8;

    return Frame;
end;

function v1.new(p11: userdata, p12: number) -- Line: 44
    local Frame = Instance.new("Frame");
    Frame.Name = "WinterFx";
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 6;
    Frame.Parent = p11;
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);

    return {
        lastStep = nil,
        nextChip = 1,
        slab = nil,
        crumble = nil,
        duo = false,
        airborne = false,
        layer = Frame,
        labels = {},
        shards = {},
        chips = {},
        trickAt = p12 + 4
    };
end;

function v1.Hide(p13: table, p14: number) -- Line: 54
    p13.layer.Visible = false;
    p13.slab = nil;
    p13.crumble = nil;
    p13.lastStep = nil;

    for _, v in p13.shards do
        v.body.Visible = false;
    end;

    for _, v in p13.chips do
        v.label.Visible = false;
    end;

    p13.trickAt = p14 + 4;
    p13.airborne = false;
end;

local function place(p15: userdata, p16, p17: number, p18: number, p19) -- Line: 63
    p15.Position = UDim2.fromScale(0.5 + p16.X / p19.X, 0.5 + p16.Y / p19.Y);
    p15.Size = UDim2.fromScale(p17 / p19.X, p18 / p19.Y);
end;

local function show(p20: table, p21, p22: string, p23: string, p24, p25: number, p26: number, p27: number, p28: number, p29: number, p30: number, p31: number) -- Line: 68
    local v32 = p20.labels[p22];

    if not v32 then
        v32 = Instance.new("ImageLabel");
        v32.Name = p22;
        v32.BackgroundTransparency = 1;
        v32.ResampleMode = Enum.ResamplerMode.Pixelated;
        v32.AnchorPoint = Vector2.new(0.5, 0.5);
        v32.ZIndex = p30;
        v32.Parent = p20.layer;
        p20.labels[p22] = v32;
    end;

    v32.Image = p23;
    v32.ImageRectOffset = Vector2.new(p25, p26);
    v32.ImageRectSize = Vector2.new(p27, p28);
    v32.ImageTransparency = p31;
    v32.Visible = true;
    local v33 = math.abs(p27) * p29;
    v32.Position = UDim2.fromScale(0.5 + p24.X / p21.X, 0.5 + p24.Y / p21.Y);
    v32.Size = UDim2.fromScale(v33 / p21.X, p28 * p29 / p21.Y);

    return v32;
end;

local function floorFx(p34: table, p35, p36, p37, p38: number, p39: boolean) -- Line: 92
    -- upvalues: u7 (copy), u6 (copy)
    local v40;

    if p34.duo then
        v40 = u7;
    else
        v40 = u6;
    end;

    if p39 then
        p34.slab = p36 + p37;
        p34.crumble = nil;
        local v41 = p36 + p37;
        local lastStep = p34.lastStep;

        if lastStep and (lastStep - v41).Magnitude <= 40 then
            if math.abs(lastStep.X - v41.X) >= 12 then
                local nextChip = p34.nextChip;
                local v42 = p34.chips[nextChip];

                if not v42 then
                    local layer = p34.layer;
                    local Frame = Instance.new("Frame");
                    Frame.Name = "IceChip";
                    Frame.BorderSizePixel = 0;
                    Frame.ZIndex = 5;
                    Frame.Parent = layer;
                    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
                    v42 = {
                        at = lastStep,
                        born = p38,
                        label = Frame
                    };
                    p34.chips[nextChip] = v42;
                end;

                v42.at = lastStep + Vector2.new(math.sign(lastStep.X - v41.X) * 9, 3);
                local label = v42.label;
                v42.born = p38;
                label.Visible = true;
                local v43;

                if nextChip % 2 == 0 then
                    v43 = v40[2];
                else
                    v43 = v40[3];
                end;

                v42.label.BackgroundColor3 = v43;
                p34.nextChip = nextChip % 6 + 1;
                p34.lastStep = v41;
            end;
        else
            p34.lastStep = v41;
        end;
    elseif p34.slab and not p34.crumble then
        p34.crumble = p38;
        p34.lastStep = nil;
    end;

    for i, v in p34.chips do
        if v.label.Visible then
            local math_clamp_ret = math.clamp((p38 - v.born) / 0.29, 0, 1);
            v.label.Visible = math_clamp_ret < 1;
            v.label.Rotation = (i % 2 == 0 and 120 or -120) * math_clamp_ret;
            local label = v.label;
            local v44 = v.at - p36 + Vector2.new(0, math_clamp_ret * 32 * math_clamp_ret);
            label.Position = UDim2.fromScale(0.5 + v44.X / p35.X, 0.5 + v44.Y / p35.Y);
            label.Size = UDim2.fromScale((1 - math_clamp_ret) * 8 / p35.X, (1 - math_clamp_ret) * 4 / p35.Y);
        end;
    end;

    local slab = p34.slab;

    if not slab then
        return;
    end;

    local v45 = not p34.crumble and 0 or (p38 - p34.crumble) / 0.42;

    if v45 < 1 then
        for i = 1, 5 do
            local v46 = i - 3;
            local v47 = v46 == 0 and 9 or (i % 2 == 0 and 6 or 4);
            local v48 = p34.shards[i];

            if not v48 then
                local layer = p34.layer;
                local Frame = Instance.new("Frame");
                Frame.Name = "IceFacet";
                Frame.BorderSizePixel = 0;
                Frame.ZIndex = 5;
                Frame.Parent = layer;
                Frame.AnchorPoint = Vector2.new(0.5, 0);
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "Inset";
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 6;
                Frame2.Parent = Frame;
                Frame2.Size = UDim2.fromScale(1, 0.72);
                local Frame3 = Instance.new("Frame");
                Frame3.Name = "Edge";
                Frame3.BorderSizePixel = 0;
                Frame3.ZIndex = 7;
                Frame3.Parent = Frame;
                Frame3.Size = UDim2.fromScale(1, 2 / v47);
                local Frame4 = Instance.new("Frame");
                Frame4.Name = "Gleam";
                Frame4.BorderSizePixel = 0;
                Frame4.ZIndex = 8;
                Frame4.Parent = Frame;
                Frame4.Size = UDim2.fromScale(0.7, 1 / v47);
                v48 = {
                    body = Frame,
                    inset = Frame2,
                    edge = Frame3,
                    glint = Frame4
                };
                p34.shards[i] = v48;
            end;

            local v49 = v45 * 1.35 - (2 - math.abs(v46)) * 0.14;
            local math_clamp_ret = math.clamp(v49, 0, 1);
            v48.body.Visible = math_clamp_ret < 1;
            v48.body.Rotation = v46 * 40 * math_clamp_ret;
            local inset = v48.inset;
            local v50 = v40[2];
            v48.body.BackgroundColor3 = v40[1];
            inset.BackgroundColor3 = v50;
            local glint = v48.glint;
            local v51 = v40[4];
            v48.edge.BackgroundColor3 = v40[3];
            glint.BackgroundColor3 = v51;
            v48.glint.Position = UDim2.fromScale(i % 2 == 0 and 0.3 or 0, 0);
            local Vector2_new_ret = Vector2.new(v46 * (math_clamp_ret * 6 + 7), math_clamp_ret * 30 * math_clamp_ret - math_clamp_ret * 5);
            local body = v48.body;
            local v52 = slab - p36 + Vector2_new_ret;
            body.Position = UDim2.fromScale(0.5 + v52.X / p35.X, 0.5 + v52.Y / p35.Y);
            body.Size = UDim2.fromScale((1 - math_clamp_ret) * 7 / p35.X, v47 * (1 - math_clamp_ret) / p35.Y);
            local _ = i;
        end;

        return;
    end;

    p34.slab = nil;

    for _, v in p34.shards do
        v.body.Visible = false;
    end;
end;

local function age(p53: userdata, p54: string, p55: number) -- Line: 161
    local Attribute = p53:GetAttribute(p54);

    return typeof(Attribute) ~= "number" and (1 / 0) or math.max(0, p55 - Attribute);
end;

local function flag(p56: userdata, p57: string, p58: string) -- Line: 166
    local Attribute = p56:GetAttribute(p57);

    if typeof(Attribute) == "boolean" then
        return Attribute;
    end;

    return p56:GetAttribute(p58) == true;
end;

function v1.Update(p59: table, p60: userdata, p61: number, p62, p63, p64) -- Line: 173
    -- upvalues: HatLevels (copy), u2 (copy), floorFx (copy), show (copy), u5 (copy), u3 (copy)
    p59.layer.Visible = true;

    for _, v in p59.labels do
        v.Visible = false;
    end;

    local v65 = HatLevels.Worn(p60);

    if v65 ~= p59.duo then
        p59.trickAt = p61 + 4;
    end;

    p59.duo = v65;
    local Attribute = p60:GetAttribute("WinterLocalPlatform");

    if typeof(Attribute) ~= "boolean" then
        Attribute = p60:GetAttribute("WinterPlatform") == true;
    end;

    local Attribute2 = p60:GetAttribute("WinterLocalHover");

    if typeof(Attribute2) ~= "boolean" then
        Attribute2 = p60:GetAttribute("WinterHover") == true;
    end;

    local Attribute3 = p60:GetAttribute("WinterLaunchAt");
    local v66 = typeof(Attribute3) ~= "number" and (1 / 0) or math.max(0, p61 - Attribute3);
    local Attribute4 = p60:GetAttribute("WinterRescueAt");
    local v67 = typeof(Attribute4) ~= "number" and (1 / 0) or math.max(0, p61 - Attribute4);
    local Attribute5 = p60:GetAttribute("WinterShellAt");
    local v68 = typeof(Attribute5) ~= "number" and (1 / 0) or math.max(0, p61 - Attribute5);
    local v69 = p64 + Vector2.new(0, u2);
    p59.airborne = Attribute or (Attribute2 or (v66 < 0.5 and true or v67 < 0.75));
    floorFx(p59, p62, p63, v69, p61, Attribute);

    if Attribute2 or Attribute then
        for i = 1, 3 do
            local v70 = (p61 * 1.75 + i / 3) % 1;
            local v71 = v69 + Vector2.new((i - 2) * 14 + math.sin(v70 * 3.141592653589793 * 2) * 3, v70 * 17 + 3);
            local v72;

            if v65 then
                show(p59, p62, "Trail" .. i, u5, v71, math.floor(v70 * 4) * 24, 24, 24, 24, 0.56, 8, v70);
                v72 = i;
            else
                show(p59, p62, "Trail" .. i, u3, v71, 448, 64, 8, 8, 1, 8, v70);
                v72 = i;
            end;
        end;
    end;

    local v73 = math.min(v66, v67) / 0.52;

    if v73 < 1 then
        show(p59, p62, "SnowBounce", u3, v69 + Vector2.new(0, v73 * 15), math.floor(v73 * 4) * 64 + 256, 320, 64, 64, v67 < v66 and 1.08 or 0.72, 7, v73 * v73);
    end;

    if v68 < 1 then
        show(p59, p62, "ShellRing", u3, Vector2.zero, 384, 64, 64, 64, v68 * 0.28 + 1.02, 62, v68 * v68);
        show(p59, p62, "SugarShell", u3, Vector2.new(0, 3), 384, 128, 64, 64, 0.74, 63, v68 * 0.64 + 0.36);
    end;
end;

function v1.Pose(p74: table, p75: userdata, p76: number, p77, p78, p79: number, p80: number, p81: boolean, p82: number, p83: number) -- Line: 211
    -- upvalues: show (copy), u5 (copy), u4 (copy)
    local v84 = 1;
    local v85 = 0;
    local Attribute = p75:GetAttribute("HatStarfallUntil");
    local duo = p74.duo;

    if duo then
        if typeof(Attribute) == "number" then
            duo = p76 < Attribute;
        else
            duo = false;
        end;
    end;

    if not p81 or (p74.airborne or duo) then
        p74.trickAt = p76 + 4;
    end;

    local v86 = p76 - p74.trickAt;

    if duo then
        local v87 = p76 % 0.8 / 0.4;
        v85 = math.sin(v87 * 3.141592653589793) * 14;
        local Vector2_new = Vector2.new;
        local math_sin_ret = math.sin(v87 * 3.141592653589793);
        p78 = p78 + Vector2_new(v85 * 0.3, math.abs(math_sin_ret) * -10);
        p82 = v87 < 1 and 0 or 64;
        p83 = 320;
    elseif p74.airborne then
        local v88 = p76 * 8;
        p78 = p78 + Vector2.new(0, math.sin(v88) * 3 + -5);
        p82 = math.cos(v88) > 0 and 384 or 448;
        p83 = 192;
    elseif p74.duo and v86 >= 0 then
        if v86 >= 1.5 then
            p74.trickAt = p76 + 8;
        else
            local math_min_ret = math.min(1, v86 / 0.55, (1.5 - v86) / 0.65);
            local v89 = Vector2.new(-p79, -23) * p80;
            p78 = p78:Lerp(v89, math_min_ret) - Vector2.new(0, math_min_ret * 102 * (1 - math_min_ret));
            v84 = math.clamp((1 - math_min_ret) * 3.5, 0, 1);
            show(p74, p77, "HatPop", u5, v89 - Vector2.new(0, 14), math.floor(v86 * 10) % 4 * 24, 0, 24, 24, math_min_ret, 64, 1 - math_min_ret);
            p82 = 448;
            p83 = 192;
        end;
    end;

    if p74.duo and v84 > 0 then
        local v90 = math.floor(p76 * 8) % 8;
        local v91 = 0;
        local v92;

        if p83 == 0 or p83 == 192 and p82 < 384 then
            local math_min_ret = math.min(1, p82 / (p83 == 0 and 384 or 256));
            v92 = math_min_ret * 14 * (1 - math_min_ret);
        else
            v92 = p83 == 320 and (p82 == 0 and 1 or 3) or v91;
        end;

        show(p74, p77, "MiniMaestro", u4, p78 + Vector2.new(v85 * 0.27 - p79, -17 - v92) * v84, (v90 % 4 + (p79 < 0 and 1 or 0)) * 66, v90 // 4 * 58, p79 * 66, 58, v84 * 0.32, 11, 0).Rotation = v85 - p79 * 6;
    end;

    return p78, p82, p83, v84, v85;
end;

return v1;