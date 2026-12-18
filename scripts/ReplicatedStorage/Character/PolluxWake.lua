-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.Parent.Shared.AssetImages);
local u1 = AssetImages.Get("pollux_dragon.png");
local u2 = AssetImages.Get("battle_particle_spark.png");
local Color3_fromRGB_ret = Color3.fromRGB(164, 91, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(68, 31, 137);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 135, 241);
local Color3_fromRGB_ret4 = Color3.fromRGB(117, 255, 250);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 250, 255);
local u3 = {};
u3.__index = u3;

local function particle(p4: userdata, p5: string, p6: number, p7: boolean?) -- Line: 23
    -- upvalues: u1 (copy), u2 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p5;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Visible = false;
    ImageLabel.ZIndex = p6;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    local v8;

    if p7 then
        v8 = u1;
    else
        v8 = u2;
    end;

    ImageLabel.Image = v8;
    local v9;

    if p7 then
        v9 = Vector2.new(64, 48);
    else
        v9 = Vector2.new(64, 64);
    end;

    ImageLabel.ImageRectSize = v9;
    local v10;

    if p7 then
        v10 = Vector2.new(0, 96);
    else
        v10 = Vector2.zero;
    end;

    ImageLabel.ImageRectOffset = v10;
    ImageLabel.Parent = p4;

    return ImageLabel;
end;

function u3.new(p11: userdata) -- Line: 38
    -- upvalues: particle (copy), u3 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "PolluxWake";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p11;
    local v12 = {};
    local v13 = {};
    local v14 = {};
    local v15 = {};
    local v16 = {};

    for i = 1, 5 do
        v12[i] = {
            born = (-1 / 0),
            image = particle(Frame, "Stardust", 7),
            at = Vector2.zero
        };
        local _ = i;
    end;

    for i = 1, 7 do
        v13[i] = particle(Frame, "VioletFire", 7, true);
        v14[i] = particle(Frame, "Corona", 7);
        v15[i] = particle(Frame, "Star", 8);
        local _ = i;
    end;

    for i = 1, 2 do
        local v17 = {};

        for i2 = 1, 5 do
            v17[i2] = particle(Frame, "Flash", 8);
            local _ = i2;
        end;

        v16[i] = {
            born = (-1 / 0),
            placing = false,
            stars = v17,
            at = Vector2.zero
        };
    end;

    return setmetatable({
        cursor = 1,
        last = (-1 / 0),
        stamp = 0,
        nextBurst = 1,
        casting = false,
        layer = Frame,
        dust = v12,
        flames = v13,
        sparks = v15,
        halos = v14,
        bursts = v16
    }, u3);
end;

local function draw(p18: userdata, p19, p20, p21: number, p22: number, p23: number, p24, p25: number) -- Line: 66
    p18.Position = UDim2.fromScale(0.5 + p20.X / p19.X, 0.5 + p20.Y / p19.Y);
    p18.Size = UDim2.fromScale(p21 / p19.X, p22 / p19.Y);
    p18.Rotation = p23;
    p18.ImageColor3 = p24;
    p18.ImageTransparency = math.clamp(p25, 0, 1);
    p18.Visible = true;
end;

local function clearCast(p26) -- Line: 76
    if not p26.casting then
        return;
    end;

    p26.casting = false;

    for _, v in p26.flames do
        v.Visible = false;
    end;

    for _, v in p26.halos do
        v.Visible = false;
    end;

    for _, v in p26.sparks do
        v.Visible = false;
    end;
end;

function u3.Hide(p27) -- Line: 84
    p27.layer.Visible = false;
    p27.last = (-1 / 0);
    p27.stamp = 0;

    for _, v in p27.dust do
        local image = v.image;
        v.born = (-1 / 0);
        image.Visible = false;
    end;

    for _, v in p27.bursts do
        v.born = (-1 / 0);

        for _, v2 in v.stars do
            v2.Visible = false;
        end;
    end;

    if not p27.casting then
        return;
    end;

    p27.casting = false;

    for _, v in p27.flames do
        v.Visible = false;
    end;

    for _, v in p27.halos do
        v.Visible = false;
    end;

    for _, v in p27.sparks do
        v.Visible = false;
    end;
end;

function u3.Destroy(p28) -- Line: 95
    p28.layer:Destroy();
end;

local function trail(p29: any, p30: number, p31, p32, p33, p34: boolean) -- Line: 99
    -- upvalues: draw (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy)
    if (p34 and 0.069 or 0.49) <= p30 - p29.last then
        local v35 = p29.dust[p29.cursor];
        v35.at = p33;
        v35.born = p30;
        p29.cursor = p29.cursor % #p29.dust + 1;
        p29.last = p30;
    end;

    for i, v in p29.dust do
        local v36 = (p30 - v.born) / 0.36;

        if v36 >= 1 then
            if v.image.Visible then
                v.image.Visible = false;
            end;
        else
            local Vector2_new_ret = Vector2.new(math.sin(5 * i) * 4 * v36, 9 * v36 * v36 - 3 * v36);
            local v37 = (i % 2 == 0 and 9 or 6) * (1 - 0.62 * v36);
            local v38;

            if i % 2 == 0 then
                v38 = Color3_fromRGB_ret;
            else
                v38 = Color3_fromRGB_ret3;
            end;

            draw(v.image, p31, v.at - p32 + Vector2_new_ret, v37, v37, 40 * v36, v38, 0.06 + 0.94 * v36 * v36);
        end;
    end;
end;

local function cast(p39: any, p40, p41, p42, p43: number, p44: boolean) -- Line: 120
    -- upvalues: draw (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    p39.casting = true;
    local v45 = p42 - p41;
    local math_max_ret = math.max(1, v45.Magnitude);
    local v46 = Vector2.new(-v45.Y, v45.X) / math_max_ret;
    local math_clamp_ret = math.clamp((p43 - 0.025) / 0.105, 0, 1);
    local math_clamp_ret2 = math.clamp((p43 - 0.157) / 0.113, 0, 1);
    local v47 = math_clamp_ret - math_clamp_ret2;
    local math_min_ret = math.min(1, v47 * 2.3);
    local math_ceil_ret = math.ceil(math_max_ret / 30);
    local math_clamp_ret3 = math.clamp(math_ceil_ret, 3, #p39.flames);
    local v48 = p41 + v45 * math_clamp_ret2;

    for i, v in p39.flames do
        local v49 = p39.sparks[i];
        local v50 = p39.halos[i];

        if math_clamp_ret3 < i then
            v.Visible = false;
            v49.Visible = false;
            v50.Visible = false;
        else
            local v51 = math_clamp_ret2 + i / math_clamp_ret3 * v47;
            local math_sin_ret = math.sin(9 * v51 - p43 * 35);
            local v52 = math.sin(3.141592653589793 * v51) * math.min(1, math_max_ret / 65);
            local v53;

            if p44 then
                v53 = Vector2.new(0, -18);
            else
                v53 = v46 * (math_sin_ret * 4);
            end;

            local v54 = p41 + v45 * v51 + v52 * v53;
            local v55 = v54 - v48;

            if p44 then
                v.Visible = false;
            else
                local math_atan2_ret = math.atan2(v55.Y, v55.X);
                local math_deg_ret = math.deg(math_atan2_ret);
                local math_min_ret2 = math.min(92, 7 + 1.4 * v55.Magnitude);
                draw(v, p40, v48:Lerp(v54, 0.49), math_min_ret2, (13 + 8 * v51 + math_sin_ret * 2.5) * math_min_ret, math_deg_ret, Color3_fromRGB_ret5, 1 - math_min_ret * 0.93);
            end;

            local v56 = i == math_clamp_ret3;
            local v57 = (v56 and 20 or (p44 and 14 or 5)) * (math_sin_ret * 0.12 + 0.88);
            local v58;

            if v56 then
                v58 = Color3_fromRGB_ret5;
            elseif p44 then
                v58 = Color3_fromRGB_ret4;
            elseif i % 2 == 0 then
                v58 = Color3_fromRGB_ret3;
            else
                v58 = Color3_fromRGB_ret;
            end;

            local v59 = v54 + v46 * (v56 and 0 or math_sin_ret * (p44 and 4 or 8));

            if p44 then
                draw(v50, p40, v59, v57 + 7, v57 + 7, math_sin_ret * 28, Color3_fromRGB_ret2, 1 - math_min_ret * 0.9);
            else
                v50.Visible = false;
            end;

            draw(v49, p40, v59, v57, v57, math_sin_ret * 28, v58, 1 - math_min_ret);
            v48 = v54;
        end;
    end;
end;

local function flash(p60: table, p61: number, p62, p63, p64: boolean) -- Line: 165
    -- upvalues: draw (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy)
    local v65 = (p61 - p60.born) / 0.26;

    if v65 < 0 or p60.born == (-1 / 0) then
        return;
    end;

    if v65 >= 1 then
        for _, v in p60.stars do
            v.Visible = false;
        end;

        p60.born = (-1 / 0);

        return;
    end;

    local v66 = p60.at - p63;
    local v67 = 1 - (1 - v65) ^ 3;
    local v68;

    if p60.placing then
        v68 = 24 - v67 * 12;
    else
        v68 = v67 * 17 + 6;
    end;

    for i, v in p60.stars do
        if i == 1 then
            local v69 = (p64 and 12 or 29) * (1 - v67 * 0.64);
            local v70;

            if p60.placing then
                v70 = Color3_fromRGB_ret4;
            else
                v70 = Color3_fromRGB_ret5;
            end;

            draw(v, p62, v66, v69, v69, 0, v70, v65);
        elseif p64 then
            v.Visible = false;
        else
            local v71 = (i - 2) * 3.141592653589793 / 2 + (p60.placing and 0.7853981633974483 or v67 * 0.55 + 0.2);
            local v72 = v66 + Vector2.new(math.cos(v71), (math.sin(v71))) * v68;
            local v73 = (1 - v65 * 0.6) * 12;
            local v74;

            if p60.placing then
                v74 = Color3_fromRGB_ret4;
            elseif i % 2 == 0 then
                v74 = Color3_fromRGB_ret;
            else
                v74 = Color3_fromRGB_ret3;
            end;

            draw(v, p62, v72, v73, v73, 0, v74, v65 * v65);
        end;
    end;
end;

function u3.Step(p75: any, p76: number, p77, p78, p79, p80, p81: boolean, p82: boolean, p83: number, p84, p85: boolean) -- Line: 191
    -- upvalues: trail (copy), cast (copy), flash (copy)
    p75.layer.Visible = true;

    if p82 then
        if p75.last > (-1 / 0) then
            p75.last = (-1 / 0);

            for _, v in p75.dust do
                local image = v.image;
                v.born = (-1 / 0);
                image.Visible = false;
            end;
        end;
    else
        trail(p75, p76, p77, p78, p80, p81);
    end;

    local v86 = p76 - p83;

    if p84 and (p83 > 0 and (p84 - p78).Magnitude < 420) then
        if p83 ~= p75.stamp then
            p75.stamp = p83;
            local v87 = p75.bursts[p75.nextBurst];

            for _, v in v87.stars do
                v.Visible = false;
            end;

            v87.at = p84;
            v87.born = p83 + 0.13;
            v87.placing = p85;
            p75.nextBurst = p75.nextBurst % #p75.bursts + 1;
        end;

        if p82 or (v86 < 0.025 or v86 >= 0.27) then
            if p75.casting then
                p75.casting = false;

                for _, v in p75.flames do
                    v.Visible = false;
                end;

                for _, v in p75.halos do
                    v.Visible = false;
                end;

                for _, v in p75.sparks do
                    v.Visible = false;
                end;
            end;
        else
            cast(p75, p77, p79 - p78, p84 - p78, v86, p85);
        end;
    elseif p75.casting then
        p75.casting = false;

        for _, v in p75.flames do
            v.Visible = false;
        end;

        for _, v in p75.halos do
            v.Visible = false;
        end;

        for _, v in p75.sparks do
            v.Visible = false;
        end;
    end;

    for _, v in p75.bursts do
        flash(v, p76, p77, p78, p82);
    end;
end;

return u3;