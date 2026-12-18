-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.AssetImages);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local ItemTint = require(script.Parent.ItemTint);
local u1 = {};
u1.__index = u1;
local Vector2_new_ret = Vector2.new(480, 96);
local Vector2_new_ret2 = Vector2.new(32, 32);
local u2 = {
    Color3.fromRGB(200, 255, 255),
    Color3.fromRGB(200, 255, 200),
    Color3.fromRGB(200, 200, 255),
    Color3.fromRGB(255, 255, 200)
};
local Color3_new_ret = Color3.new(1, 1, 1);

local function image(p3: userdata, p4: string, p5: number) -- Line: 48
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p4;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p5;
    ImageLabel.Parent = p3;

    return ImageLabel;
end;

local function layerImage(p6: userdata, p7: any, p8: number, p9) -- Line: 59
    -- upvalues: AssetImages (copy), Color3_new_ret (copy)
    local image2 = p7.image;
    local v10 = p7.zIndex or p8;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = image2;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = v10;
    ImageLabel.Parent = p6;
    ImageLabel.Image = AssetImages.Get(p7.image);

    if p7.smooth then
        ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
    end;

    if p7.crop then
        local v11 = p7.rectScale or 1;
        ImageLabel.ImageRectOffset = Vector2.new(p7.cropX or 0, p7.cropY or 0) * v11;
        ImageLabel.ImageRectSize = Vector2.new(p7.w, p7.h) * v11;
    end;

    if not (p7.customTint and p9) then
        if p7.tint then
            p9 = Color3.fromRGB(unpack(p7.tint));
        else
            p9 = Color3_new_ret;
        end;
    end;

    ImageLabel.ImageColor3 = p9;
    ImageLabel.ImageTransparency = 1 - (p7.alpha or 1);

    return ImageLabel;
end;

local function setFlip(p12: userdata, p13: number, p14: number, p15: boolean) -- Line: 80
    local v16;

    if p15 then
        v16 = Vector2.new(p13, 0);
    else
        v16 = Vector2.zero;
    end;

    p12.ImageRectOffset = v16;
    local v17;

    if p15 then
        v17 = Vector2.new(-p13, p14);
    else
        v17 = Vector2.new(p13, p14);
    end;

    p12.ImageRectSize = v17;
end;

function u1.new(p18: userdata, p19: userdata?) -- Line: 85
    -- upvalues: u1 (copy)
    local v20 = {
        config = nil,
        particleScale = 1,
        snowCap = nil,
        lightweight = false,
        lastTime = nil,
        flash = nil,
        flashAmount = 0,
        snow = nil,
        customColor = nil,
        maw = nil,
        block = nil,
        warp = nil,
        root = p18,
        foregroundRoot = p19 or p18,
        layers = {},
        particles = {},
        partyShapes = {},
        clouds = {},
        viewport = Vector2.zero,
        rng = Random.new(1879)
    };

    return setmetatable(v20, u1);
end;

function u1.Clear(p21) -- Line: 95
    p21.root:ClearAllChildren();

    if p21.foregroundRoot ~= p21.root then
        p21.foregroundRoot:ClearAllChildren();
    end;

    table.clear(p21.layers);
    table.clear(p21.particles);
    table.clear(p21.partyShapes);
    table.clear(p21.clouds);
    p21.snow = nil;
    p21.maw = nil;
    p21.block = nil;
    p21.warp = nil;
    p21.flash = nil;
    p21.flashAmount = 0;
    p21.lastTime = nil;
    p21.viewport = Vector2.zero;
end;

function u1.Flash(p22) -- Line: 114
    -- upvalues: Color3_new_ret (copy)
    local flash = p22.flash;

    if not flash then
        flash = Instance.new("Frame");
        flash.Name = "WeatherTransition";
        flash.BackgroundColor3 = Color3_new_ret;
        flash.BorderSizePixel = 0;
        flash.Size = UDim2.fromScale(1, 1);
        flash.ZIndex = 70;
        flash.Parent = p22.root;
        p22.flash = flash;
    end;

    p22.flashAmount = 1;
    flash.BackgroundTransparency = 0;
    flash.Visible = true;
end;

local function digitalText(p23: number, p24: number) -- Line: 134
    local v25 = {};

    for i = 1, 12 do
        local v26 = (p23 * 17 + i * 13 + p24 * (i % 3 + 1)) % 36 + 1;
        local v27 = ("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"):sub(v26, v26);

        if i == 12 then
            v27 = "<font color=\"#D4FFE0\">" .. v27 .. "</font>";
        end;

        v25[i] = v27;
        local _ = i;
    end;

    return table.concat(v25, "\n");
end;

local function initCloud(p28: any, p29: any, p30: userdata, p31: number) -- Line: 145
    local v32 = p30:NextNumber(0.1, 1);
    p28.z = v32;
    p28.flip = p30:NextNumber() < 0.5;
    p28.x = p30:NextNumber(0, (p29.x1 - p29.x0) / v32) + p29.x0 / v32;
    p28.y = p30:NextNumber(0, (p29.y1 - p29.y0) * 0.5 / v32) + p29.y0 / v32;
    p28.speed = p30:NextNumber(-1, -0.05);
    local v33;

    if p31 == 1 then
        v33 = Color3.fromRGB(math.floor(55 * v32) + 200, math.floor(255 * v32), 0);
    else
        v33 = Color3.fromRGB(math.floor(159 * v32) + 96, math.floor(40 * v32) + 215, math.floor(13 * v32) + 242);
    end;

    p28.color = v33;
    p28.alpha = 1;
end;

local function initFlake(p34: any, p35: any, p36: number, p37: userdata) -- Line: 159
    local v38 = p37:NextInteger(0, 3);
    p34.phase = p37:NextNumber(0, 360);
    local v39 = (p35.x1 - p35.x0) / 32;
    local v40 = p37:NextInteger(0, 1);

    if p36 == -1 then
        p34.x = p37:NextNumber(p35.x0, p35.x1);
        p34.y = p37:NextNumber(p35.y0, p35.y1);
    else
        if v40 ~= 0 then
            p36 = v38;
        end;

        if p36 == 2 then
            local v41 = p35.x0 - v39;
            local v42 = p37:NextNumber(p35.y0, p35.y1);
            p34.x = v41;
            p34.y = v42;
        elseif p36 == 1 then
            local v43 = p37:NextNumber(p35.x0, p35.x1);
            local v44 = p35.y1 + v39;
            p34.x = v43;
            p34.y = v44;
        elseif p36 == 0 then
            local v45 = p37:NextNumber(p35.x0, p35.x1);
            local v46 = p35.y0 - v39;
            p34.x = v45;
            p34.y = v46;
        else
            local v47 = p35.x1 + v39;
            local v48 = p37:NextNumber(p35.y0, p35.y1);
            p34.x = v47;
            p34.y = v48;
        end;
    end;

    p34.vx = p37:NextNumber(-30, 30);
    p34.vy = p37:NextNumber(30, 50);
end;

local function updateFlake(p49: any, p50: any, p51: number, p52: userdata) -- Line: 184
    -- upvalues: initFlake (copy)
    p49.y = p49.y + p51 * p49.vy;
    local vx = p49.vx;
    p49.x = p49.x + vx * p51;
    p49.phase = p49.phase + p51 * 20 * vx * 0.5;
    local v53 = (p50.x1 - p50.x0) / 32;

    if p49.x < p50.x0 - v53 then
        initFlake(p49, p50, 3, p52);
    elseif p49.x > p50.x1 + v53 then
        initFlake(p49, p50, 2, p52);
    elseif p49.y > p50.y1 + v53 then
        initFlake(p49, p50, 0, p52);
    else
        if p49.y >= p50.y0 - v53 then
            p49.vx = p49.vx + p52:NextNumber(p51 * -20, p51 * 20);
            p49.vy = p49.vy + p52:NextNumber(p51 * -6, p51 * 12);

            return false;
        end;

        initFlake(p49, p50, 1, p52);
    end;

    return true;
end;

local function initWarpStar(p54: any, p55: userdata, p56: boolean, p57: number, p58: number) -- Line: 210
    -- upvalues: u2 (copy)
    p54.x = p55:NextNumber(-8, p57 + 8) + (p56 and 0 or p57 + 100);
    p54.y = p55:NextNumber(-8, p58 + 8);
    p54.rotation = p55:NextNumber(0, 360);
    p54.size = p55:NextNumber(0.2, 2);
    p55:NextInteger(200, 255);
    local label = p54.label;
    label.ImageColor3 = u2[p55:NextInteger(1, 4)];
    local v59 = p55:NextInteger(0, 6);
    label.ImageRectOffset = Vector2.new(v59 % 4 * 16, v59 // 4 * 16);
    p54.spin = p55:NextNumber(-360, 360);
end;

local function initWolf(p60: any, p61: userdata) -- Line: 223
    p60.state = 0;
    p60.wait = p61:NextNumber(0, 5);
    p60.x = p61:NextNumber(0, 1024);
    p60.y = p61:NextNumber(256, 1024);
    p60.scale = p61:NextNumber(0.5, 1);
    p60.flip = p60.x < 512;
    p60.alpha = 0;
end;

function u1.addTile(p62, p63) -- Line: 233
    -- upvalues: layerImage (copy)
    local spec = p63.spec;
    local v64;

    if spec.foreground then
        v64 = p62.foregroundRoot;
    else
        v64 = p62.root;
    end;

    local labels = p63.labels;
    local v65 = layerImage(v64, spec, p63.depth, p62.customColor);
    table.insert(labels, v65);
    local attach = spec.attach;

    if attach then
        local v66 = layerImage(v64, attach, p63.depth + 1);
        v66.AnchorPoint = Vector2.new(0.5, 0.5);
        table.insert(p63.attached, v66);
    end;
end;

function u1.buildStars(p67: table, p68: any, p69: userdata) -- Line: 245
    -- upvalues: u2 (copy), AssetImages (copy)
    local spec = p68.spec;
    local rng = p67.rng;
    local v70 = {};
    local v71 = spec.count or 200;

    if p67.lightweight then
        v71 = math.min(v71, 36);
    end;

    for i = 1, v71 do
        local v72 = {
            x = rng:NextNumber(),
            y = rng:NextNumber(),
            rotation = rng:NextNumber(0, 360),
            size = rng:NextNumber(0.2, 2)
        };
        rng:NextInteger(200, 255);
        local palette = spec.palette;

        if palette == "pastel" then
            v72.color = u2[rng:NextInteger(1, 4)];
            v72.alphaMode = "size";
        elseif palette == "cyan" then
            v72.color = Color3.fromRGB(0, 200, 255);
            v72.alphaMode = "opaque";
        else
            local v73 = palette == "green";
            local v74 = rng:NextInteger(0, 127);
            local v75;

            if v73 then
                v75 = rng:NextInteger(200, 254);
            else
                v75 = rng:NextInteger(128, 254);
            end;

            local v76;

            if v73 then
                v76 = rng:NextInteger(0, 127);
            else
                v76 = rng:NextInteger(200, 254);
            end;

            v72.color = Color3.fromRGB(v74, v75, v76);
            v72.alphaMode = "half";
        end;

        v72.frame = rng:NextInteger(0, 6);
        v72.spin = rng:NextNumber(-30, 30);
        local v77;

        if v72.frame > 0 or spec.allFrames then
            local v78 = spec.zIndex or p68.depth;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Star";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.BorderSizePixel = 0;
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.ZIndex = v78;
            ImageLabel.Parent = p69;
            ImageLabel.Image = AssetImages.Get(spec.image);
            ImageLabel.ImageRectOffset = Vector2.new(v72.frame % 4 * 16, v72.frame // 4 * 16);
            ImageLabel.ImageRectSize = Vector2.new(16, 16);
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.ImageColor3 = v72.color;
            v72.label = ImageLabel;
            table.insert(v70, v72);
            v77 = i;
        else
            v77 = i;
        end;
    end;

    p68.stars = v70;
end;

function u1.buildWolves(p79: table, p80: any, p81: userdata) -- Line: 286
    -- upvalues: initWolf (copy), layerImage (copy)
    local spec = p80.spec;
    local v82 = {};

    for i = 1, spec.count or 3 do
        local v83 = {};
        initWolf(v83, p79.rng);
        local v84 = layerImage(p81, spec, p80.depth);
        v84.AnchorPoint = Vector2.new(0.5, 0.5);
        v84.Visible = false;
        v83.label = v84;
        v82[i] = v83;
        local _ = i;
    end;

    p80.wolves = v82;
end;

function u1.buildScatter(p85: table, p86: any, p87: userdata) -- Line: 301
    local spec = p86.spec;
    local rng = p85.rng;
    local v88 = {};

    for i = 1, spec.count do
        local v89 = {
            yOffset = rng:NextNumber(spec.jitterY[1], spec.jitterY[2]),
            jitter = rng:NextNumber(spec.jitterX[1], spec.jitterX[2])
        };
        local v90;

        if spec.flip == true then
            v90 = rng:NextInteger(0, 1) == 1;
        else
            v90 = false;
        end;

        v89.flip = v90;
        v89.scale = rng:NextNumber(spec.scaleRange[1], spec.scaleRange[2]);
        v88[i] = v89;
        local _ = i;
    end;

    p86.items = v88;
    p86.pool = {};
    p86.poolFlip = {};
    p86.parent = p87;
end;

function u1.buildSnow(p91) -- Line: 319
    p91.snow = {
        timer = 0,
        size = 0,
        flakes = {},
        labels = {}
    };
end;

function u1.buildWarp(p92) -- Line: 325
    -- upvalues: AssetImages (copy)
    local v93 = {};

    for i = 1, p92.lightweight and 70 or 200 do
        local root = p92.root;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "WarpStar";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.BorderSizePixel = 0;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = 40;
        ImageLabel.Parent = root;
        ImageLabel.Image = AssetImages.Get("stars.png");
        ImageLabel.ImageRectSize = Vector2.new(16, 16);
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Visible = false;
        v93[i] = {
            placed = false,
            label = ImageLabel
        };
        local _ = i;
    end;

    p92.warp = {
        stars = v93
    };
end;

function u1.updateWarp(p94: table, p95: number, p96: number, p97: number, p98: number) -- Line: 340
    -- upvalues: initWarpStar (copy)
    local stars = p94.warp.stars;
    local v99 = #stars * math.clamp(p94.particleScale or 1, 0, 1);
    local math_ceil_ret = math.ceil(v99);
    local rng = p94.rng;

    for i, v in ipairs(stars) do
        local label = v.label;

        if math_ceil_ret < i then
            if label.Visible then
                label.Visible = false;
            end;
        else
            if not v.placed then
                initWarpStar(v, rng, true, p95, p96);
                v.placed = true;
            end;

            v.rotation = (v.rotation + v.spin * p98) % 360;
            v.x = v.x - 10 * v.size * p97 * 60 * p98;

            if v.x < -100 then
                initWarpStar(v, rng, false, p95, p96);
            end;

            local v100 = v.size * p97;
            label.Position = UDim2.fromOffset(v.x, v.y);
            label.Size = UDim2.fromOffset(16 * v100, 16 * v100);
            local math_floor_ret = math.floor(v100 * 255);
            label.ImageTransparency = 1 - math.min(255, math_floor_ret) / 255;
            label.Rotation = v.rotation;

            if not label.Visible then
                label.Visible = true;
            end;
        end;
    end;
end;

function u1.snowLabel(p101) -- Line: 366
    -- upvalues: AssetImages (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy)
    local foregroundRoot = p101.foregroundRoot;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Snowflake";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 80;
    ImageLabel.Parent = foregroundRoot;
    ImageLabel.Image = AssetImages.Get("particles.png") or "";
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Visible = false;

    return ImageLabel;
end;

function u1.Set(p102: table, p103: any, p104: number?, p105: number?, p106: boolean?, p107: boolean?, p108: table?) -- Line: 376
    -- upvalues: ItemAtlas (copy), layerImage (copy), digitalText (copy), AssetImages (copy), ItemIcon (copy), ItemTint (copy)
    p102:Clear();
    local v109 = p108 or {};
    p102.rng = Random.new(v109.seed or 1879);
    p102.customColor = v109.color;
    p102.config = p103;
    p102.gravity = p105 or 50;
    p102.spin = p106 == true;

    if p103.itemSky then
        local v110 = ItemAtlas[(p104 or 2) + 1];

        if v110 then
            v110 = v110.seed;
        end;

        local v111;

        if v110 then
            v111 = v110.baseColor;
        else
            v111 = Color3.fromRGB(90, 164, 242);
        end;

        local v112;

        if v110 then
            v112 = v110.overlayColor;
        else
            v112 = v111;
        end;

        if p107 then
            v111 = Color3.new(1 - v111.R, 1 - v111.G, 1 - v111.B);
            v112 = Color3.new(1 - v112.R, 1 - v112.G, 1 - v112.B);
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "ItemSky";
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame.BorderSizePixel = 0;
        Frame.Parent = p102.root;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Color = ColorSequence.new(v111, v112);
        UIGradient.Rotation = 90;
        UIGradient.Parent = Frame;
    end;

    for i, v in ipairs(p103.layers) do
        local v113 = {
            activeCount = 0,
            spec = v,
            labels = {},
            attached = {},
            depth = (i + 1) * 2
        };
        local v114;

        if v.foreground then
            v114 = p102.foregroundRoot;
        else
            v114 = p102.root;
        end;

        local kind = v.kind;

        if kind == "clouds" then
            local v115 = p102.clouds[v.image];

            if not v115 then
                v115 = {
                    clouds = nil,
                    rect = nil,
                    spec = v,
                    bands = {}
                };
                p102.clouds[v.image] = v115;
            end;

            table.insert(v115.bands, {
                min = v.band[1],
                max = v.band[2],
                depth = v.zIndex or v113.depth
            });
        elseif kind == "nightstars" then
            p102:buildStars(v113, v114);
        elseif kind == "wolfheads" then
            p102:buildWolves(v113, v114);
        elseif kind == "scatter" then
            if not p102.lightweight then
                p102:buildScatter(v113, v114);
            end;
        elseif kind == "tile" then
            p102:addTile(v113);
            p102:addTile(v113);
            p102:addTile(v113);
            v113.activeCount = 3;
        else
            local v116 = kind == "cloud" and (v.count or 6) or 1;
            local v117 = v;

            for i2 = 1, v116 do
                v113.labels[i2] = layerImage(v114, v117, v113.depth, p102.customColor);
                local _ = i2;
            end;

            v113.activeCount = v116;
        end;

        table.insert(p102.layers, v113);
    end;

    local effect = p103.effect;

    if effect == "snow" then
        p102:buildSnow();
    elseif effect == "maw" then
        p102.maw = {
            spawnClock = 0,
            count = 0,
            shadows = {},
            tentacles = {},
            free = {}
        };
    elseif effect == "warp" then
        p102:buildWarp();
    elseif effect and effect ~= "party" then
        local v118 = effect == "rain" and 70 or (effect == "dreamMeteors" and 18 or ((effect == "amphoreusMotes" or effect == "elysianPetals") and 22 or (effect == "goldenLeaves" and 20 or 24)));

        if p102.lightweight then
            local math_floor_ret = math.floor(v118 * 0.35);
            v118 = math.max(8, math_floor_ret);
        end;

        for i = 1, v118 do
            local v119;

            if effect == "digital" or (effect == "item" or (effect == "dreamMeteors" or (effect == "amphoreusMotes" or (effect == "elysianPetals" or effect == "goldenLeaves")))) then
                v119 = p102.root;
            else
                v119 = p102.foregroundRoot;
            end;

            local v120, v121;

            if effect == "digital" then
                v120 = Instance.new("TextLabel");
                v120.Name = "DigitalRainColumn";
                v120.BackgroundTransparency = 1;
                v120.BorderSizePixel = 0;
                v120.Font = Enum.Font.Code;
                local v122;

                if p103.digitalColor then
                    v122 = Color3.fromRGB(unpack(p103.digitalColor));
                else
                    v122 = Color3.fromRGB(52, 255, 102);
                end;

                v120.TextColor3 = v122;
                v120.TextTransparency = p102.rng:NextNumber(0.05, 0.5);
                v120.TextXAlignment = Enum.TextXAlignment.Center;
                v120.TextYAlignment = Enum.TextYAlignment.Top;
                v120.RichText = true;
                v120.Text = digitalText(i, 0);
                v120.Parent = v119;
                v121 = i;
            elseif effect == "rain" or (effect == "meteor" or effect == "leaf" and not p103.particleImages) then
                v120 = Instance.new("Frame");
                v120.Name = effect;
                v120.BorderSizePixel = 0;
                local v123;

                if effect == "rain" then
                    v123 = Color3.fromRGB(160, 192, 215);
                elseif effect == "leaf" then
                    if i % 2 == 0 then
                        v123 = Color3.fromRGB(238, 177, 49);
                    else
                        v123 = Color3.fromRGB(159, 184, 55);
                    end;
                else
                    v123 = Color3.fromRGB(239, 249, 255);
                end;

                v120.BackgroundColor3 = v123;
                v120.BackgroundTransparency = effect == "rain" and 0.5 or 0.2;
                v120.Parent = v119;
                v121 = i;
            else
                local v124 = p103.particleZIndex or 80;
                v120 = Instance.new("ImageLabel");
                v120.Name = effect;
                v120.BackgroundTransparency = 1;
                v120.BorderSizePixel = 0;
                v120.ResampleMode = Enum.ResamplerMode.Pixelated;
                v120.ZIndex = v124;
                v120.Parent = v119;
                local particleImages = p103.particleImages;

                if p103.particleSheet then
                    local v125 = p103.particleCell or 16;
                    local v126 = p103.particleW or v125;
                    local v127 = p103.particleH or v125;
                    local v128 = (i - 1) % (p103.particleCols or 4);
                    v120.Image = AssetImages.Get(p103.particleSheet);
                    v120.ImageRectOffset = Vector2.new(v128 * v126, 0);
                    v120.ImageRectSize = Vector2.new(v126, v127);
                    v120.AnchorPoint = Vector2.new(0.5, 0.5);
                    v121 = i;
                elseif particleImages then
                    v120.Image = AssetImages.Get(particleImages[(i - 1) % #particleImages + 1]);
                    v121 = i;
                elseif effect == "item" then
                    local v129 = ItemAtlas[p103.itemId or (p104 or 2)];

                    if v129 then
                        if v129.seed then
                            ItemIcon.Draw(v120, v129, UDim2.fromScale(1, 1));
                            v121 = i;

                            for _, child in v120:GetChildren() do
                                if child:IsA("ImageLabel") then
                                    child.ZIndex = child.ZIndex + 80;
                                end;
                            end;
                        else
                            local v130 = AssetImages.Get(v129.iconSheet or v129.sheet);
                            local v131 = Vector2.new(v129.x, v129.y) + (v129.iconOffset or Vector2.zero);
                            v120.Image = v130;
                            v120.ImageRectOffset = v131;
                            v120.ImageRectSize = Vector2.new(32, 32);
                            local v132 = ItemTint.Resolve(v129, "icon");

                            if v132 then
                                if v132.rainbow then
                                    ItemTint.TrackRainbow(v120, v132.rainbowRate);
                                elseif v132.base then
                                    v120.ImageColor3 = v132.base;
                                end;

                                if v132.hasOverlay then
                                    local ImageLabel = Instance.new("ImageLabel");
                                    ImageLabel.Name = "ItemOverlay";
                                    ImageLabel.BackgroundTransparency = 1;
                                    ImageLabel.BorderSizePixel = 0;
                                    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
                                    ImageLabel.ZIndex = 81;
                                    ImageLabel.Parent = v120;
                                    ImageLabel.Size = UDim2.fromScale(1, 1);
                                    ImageLabel.Image = v130;
                                    ImageLabel.ImageRectOffset = v131 + Vector2.new(32, 0);
                                    ImageLabel.ImageRectSize = Vector2.new(32, 32);

                                    if v132.overlay then
                                        ImageLabel.ImageColor3 = v132.overlay;
                                        v121 = i;
                                    else
                                        v121 = i;
                                    end;
                                else
                                    v121 = i;
                                end;
                            else
                                v121 = i;
                            end;
                        end;
                    else
                        v121 = i;
                    end;
                else
                    v121 = i;
                end;
            end;

            v120.ZIndex = 80;
            local particles = p102.particles;
            local v133 = {
                glyphStep = -1,
                label = v120,
                x = p102.rng:NextNumber(),
                y = p102.rng:NextNumber(),
                speed = p102.rng:NextNumber(0.65, 1.5),
                phase = p102.rng:NextNumber(0, 6.283185307179586),
                scale = p102.rng:NextNumber(0.6, 1.2)
            };
            table.insert(particles, v133);
        end;
    end;

    if p103.party then
        for i = 1, 8 do
            local Frame = Instance.new("Frame");
            Frame.Name = "PartyOutline";
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame.ZIndex = 2;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Thickness = 2;
            UIStroke.Transparency = 0.35;
            UIStroke.Parent = Frame;
            Frame.Parent = p102.root;
            table.insert(p102.partyShapes, {
                label = Frame,
                stroke = UIStroke
            });
            local _ = i;
        end;
    end;

    local v134 = p103.block and ItemAtlas[p104 or 14];

    if v134 then
        local Frame = Instance.new("Frame");
        Frame.Name = "BackgroundBlock";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 2;
        Frame.Parent = p102.root;
        p102.block = {
            rainbowAt = 0,
            cell = 0,
            cols = 0,
            rows = 0,
            grid = Frame,
            art = v134,
            tintSpec = ItemTint.Resolve(v134, "tile"),
            labels = {}
        };
    end;

    if v109.transition then
        p102:Flash();
    end;
end;

function u1.updateClouds(p135: table, p136: any, p137: number, p138: number, p139: table?, p140: number) -- Line: 574
    -- upvalues: initCloud (copy), layerImage (copy), Color3_new_ret (copy), setFlip (copy)
    local spec = p136.spec;
    local v141 = spec.tintType or 0;

    if not p136.clouds then
        local v142, v143;

        if p139 then
            v142 = {
                x0 = 0,
                y0 = 0,
                x1 = p139.worldWidth,
                y1 = p139.worldHeight
            };
            v143 = spec.count or 50;
        else
            v142 = {
                x0 = 0,
                y0 = 0,
                x1 = p137,
                y1 = p138 * 1.25
            };

            if v141 == 1 then
                v143 = 0;
            else
                v143 = 20;
            end;
        end;

        p136.rect = v142;
        p136.clouds = {};

        for i = 1, v143 do
            local v144 = {};
            initCloud(v144, v142, p135.rng, v141);
            v144.label = layerImage(p135.root, spec, p136.bands[1].depth);
            v144.label.Visible = false;
            p136.clouds[i] = v144;
            local _ = i;
        end;
    end;

    local rect = p136.rect;
    local v145 = rect.x1 - rect.x0;
    local v146 = p135.particleScale or 1;
    local v147 = not p139 and 0 or p139.left;
    local v148 = not p139 and 0 or p139.top;
    local v149 = p140 * 50;

    for _, v in ipairs(p136.clouds) do
        v.x = v.x + v.speed * v149;
        local z = v.z;

        if v.x < (rect.x0 - 197 * z) / z or v.x > (rect.x0 + v145 * 1.4) / z then
            initCloud(v, rect, p135.rng, v141);
            z = v.z;
            v.x = (rect.x0 + v145 * 1.2) / z;
        end;

        local v150 = v;
        local v151 = nil;

        for _, v2 in ipairs(p136.bands) do
            if v2.min <= z and z < v2.max then
                v151 = v2;
                break;
            end;
        end;

        if v151 and v146 > 0.8 then
            local v152 = math.floor(z * 255) / 255;
            v150.color = Color3_new_ret;
            v150.alpha = v152;
        end;

        local v153 = spec.w * z;
        local v154 = spec.h * z;
        local v155 = z * v150.x - v147;
        local v156 = z * v150.y - v148;
        local label = v150.label;
        local v157;

        if v151 == nil or (v146 <= 0.4 or (v155 >= p137 or (v156 >= p138 or v155 + v153 <= 0))) then
            v157 = false;
        else
            v157 = v156 + v154 > 0;
        end;

        if label.Visible ~= v157 then
            label.Visible = v157;
        end;

        if v157 and v151 then
            if label.ZIndex ~= v151.depth then
                label.ZIndex = v151.depth;
            end;

            label.Position = UDim2.fromOffset(v155, v156);
            label.Size = UDim2.fromOffset(v153, v154);

            if v150.drawnColor ~= v150.color then
                label.ImageColor3 = v150.color;
                v150.drawnColor = v150.color;
            end;

            if v150.drawnAlpha ~= v150.alpha then
                label.ImageTransparency = 1 - v150.alpha;
                v150.drawnAlpha = v150.alpha;
            end;

            if v150.drawnFlip ~= v150.flip then
                setFlip(label, spec.w, spec.h, v150.flip);
                v150.drawnFlip = v150.flip;
            end;
        end;
    end;
end;

function u1.updateSnow(p158: table, p159: number, p160: number, p161: number, p162: table?, p163: number) -- Line: 643
    -- upvalues: updateFlake (copy)
    local snow = p158.snow;
    local v164 = not p162 and 1 or p162.zoom;

    if p162 then
        p161 = p162.left;
    end;

    local v165 = not p162 and 0 or p162.top;
    local v166 = {
        x0 = p161,
        y0 = v165,
        x1 = p161 + p159 / v164,
        y1 = v165 + p160 / v164
    };
    local rng = p158.rng;
    local flakes = snow.flakes;
    local math_floor_ret = math.floor(p158.snowCap or 250);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 250);

    for i = #flakes + 1, math_clamp_ret do
        local v167 = {};
        rng:NextInteger(0, 3);
        v167.phase = rng:NextNumber(0, 360);
        local _ = (v166.x1 - v166.x0) / 32;
        rng:NextInteger(0, 1);
        v167.x = rng:NextNumber(v166.x0, v166.x1);
        v167.y = rng:NextNumber(v166.y0, v166.y1);
        v167.vx = rng:NextNumber(-30, 30);
        v167.vy = rng:NextNumber(30, 50);
        flakes[i] = v167;
        local _ = i;
    end;

    if snow.timer > 0 then
        snow.timer = snow.timer - p163;

        if snow.timer <= 0 then
            snow.timer = 0;

            for i = 1, math_clamp_ret do
                local v168 = flakes[i];
                rng:NextInteger(0, 3);
                v168.phase = rng:NextNumber(0, 360);
                local _ = (v166.x1 - v166.x0) / 32;
                rng:NextInteger(0, 1);
                v168.x = rng:NextNumber(v166.x0, v166.x1);
                v168.y = rng:NextNumber(v166.y0, v166.y1);
                v168.vx = rng:NextNumber(-30, 30);
                v168.vy = rng:NextNumber(30, 50);
                local _ = i;
            end;
        end;
    end;

    local v169 = 0;

    for i = 1, math_clamp_ret do
        local v170;

        if updateFlake(flakes[i], v166, p163, rng) then
            v169 = v169 + 1;
            v170 = i;
        else
            v170 = i;
        end;
    end;

    if math_clamp_ret * 62 / 250 < v169 then
        snow.timer = math.max(p163, 0.001);
    end;

    local v171 = math.clamp(p158.particleScale or 1, 0, 1) * 250 * math.min(2 / v164, 1);
    local math_floor_ret2 = math.floor(v171);
    local math_min_ret = math.min(math_clamp_ret, math_floor_ret2);
    local labels = snow.labels;

    for i = #labels + 1, math_min_ret do
        labels[i] = p158:snowLabel();
        local _ = i;
    end;

    local v172 = 9.6 * v164;
    local v173 = snow.size ~= v172;
    snow.size = v172;
    local UDim2_fromOffset_ret = UDim2.fromOffset(v172, v172);

    for i, v in ipairs(labels) do
        if math_min_ret < i then
            if v.Visible then
                v.Visible = false;
            end;
        else
            local v174 = flakes[i];

            if v.Visible then
                if v173 then
                    v.Size = UDim2_fromOffset_ret;
                end;
            else
                v.Visible = true;
                v.Size = UDim2_fromOffset_ret;
            end;

            v.Position = UDim2.fromOffset((v174.x - p161) * v164, (v174.y - v165) * v164);
            v.Rotation = v174.phase;
        end;
    end;
end;

local Vector2_new_ret3 = Vector2.new(256, 96);
local Vector2_new_ret4 = Vector2.new(352, 96);
local Vector2_new_ret5 = Vector2.new(32, 32);

function u1.mawLabel(p175: table, p176) -- Line: 717
    -- upvalues: AssetImages (copy), Vector2_new_ret5 (copy)
    local table_remove_ret = table.remove(p175.maw.free);

    if not table_remove_ret then
        local root = p175.root;
        table_remove_ret = Instance.new("ImageLabel");
        table_remove_ret.Name = "MawParticle";
        table_remove_ret.BackgroundTransparency = 1;
        table_remove_ret.BorderSizePixel = 0;
        table_remove_ret.ResampleMode = Enum.ResamplerMode.Pixelated;
        table_remove_ret.ZIndex = 30;
        table_remove_ret.Parent = root;
        table_remove_ret.Image = AssetImages.Get("particles.png");
        table_remove_ret.ImageRectSize = Vector2_new_ret5;
        table_remove_ret.AnchorPoint = Vector2.new(0.5, 0.5);
        table_remove_ret.ResampleMode = Enum.ResamplerMode.Default;
    end;

    table_remove_ret.ImageRectOffset = p176;
    table_remove_ret.Visible = true;

    return table_remove_ret;
end;

function u1.releaseMaw(p177: table, p178: userdata) -- Line: 732
    p178.Visible = false;
    table.insert(p177.maw.free, p178);
end;

function u1.updateMaw(p179: table, p180: table?, p181: number) -- Line: 737
    -- upvalues: Vector2_new_ret3 (copy), Vector2_new_ret4 (copy)
    local maw = p179.maw;
    local rng = p179.rng;
    local v182 = not p180 and 3200 or p180.worldWidth;
    local v183 = v182 / 2;
    local v184 = (not p180 and 1920 or p180.worldHeight) / 4;
    local math_clamp_ret = math.clamp(p179.particleScale or 1, 0, 1);
    maw.spawnClock = maw.spawnClock + p181;

    while maw.spawnClock > 0.05 do
        maw.spawnClock = maw.spawnClock - 0.05;
        maw.count = maw.count + 1;

        if rng:NextNumber() <= math_clamp_ret then
            local shadows = maw.shadows;
            local v185 = {
                age = 0,
                arrived = nil,
                angle = rng:NextNumber(0, 360),
                radius = rng:NextNumber() * v182 / 2,
                label = p179:mawLabel(Vector2_new_ret3)
            };
            table.insert(shadows, v185);
        end;

        if maw.count >= 5 then
            maw.count = maw.count - 5;

            if math_clamp_ret > 0.25 then
                local tentacles = maw.tentacles;
                local v186 = {
                    age = 0,
                    angle = rng:NextNumber(0, 360),
                    spin = rng:NextNumber(-360, 360),
                    life = rng:NextNumber(0.25, 1) * 2,
                    label = p179:mawLabel(Vector2_new_ret4)
                };
                table.insert(tentacles, v186);
            end;
        end;
    end;

    local u187 = not p180 and 1 or p180.zoom;
    local u188 = not p180 and 0 or p180.left;
    local u189 = not p180 and 0 or p180.top;

    local function place(p190: userdata, p191: number, p192: number, p193: number, p194: number, p195: number) -- Line: 764
        -- upvalues: u187 (copy), u188 (copy), u189 (copy)
        local v196 = p193 * 32 * u187;
        p190.Position = UDim2.fromOffset((p191 - u188) * u187, (p192 - u189) * u187);
        p190.Size = UDim2.fromOffset(v196, v196);
        p190.Rotation = p194;
        p190.ImageTransparency = 1 - p195;
    end;

    for i = #maw.shadows, 1, -1 do
        local v197 = maw.shadows[i];
        v197.age = v197.age + p181;
        local age = v197.age;
        local v198 = v197.angle + 15.1 * age * age;
        local arrived = v197.arrived;

        if not arrived and v197.radius - 320 * age <= 0 then
            v197.arrived = age;
            arrived = age;
        end;

        local v199;

        if arrived then
            local v200 = age - arrived;
            local v201 = 0.5 - 0.25 * v200;

            if v201 <= 0 then
                p179:releaseMaw(v197.label);
                table.remove(maw.shadows, i);
                v199 = i;
            else
                local label = v197.label;
                local v202 = (2 * (0.01 + arrived / 3) + 0.667 * v200) * 32 * u187;
                label.Position = UDim2.fromOffset((v183 - u188) * u187, (v184 - u189) * u187);
                label.Size = UDim2.fromOffset(v202, v202);
                label.Rotation = v198;
                label.ImageTransparency = 1 - v201;
                v199 = i;
            end;
        else
            local v203 = v197.radius - 320 * age;
            local math_rad_ret = math.rad(v198);
            local label = v197.label;
            local v204 = v183 + v203 * math.cos(math_rad_ret);
            local v205 = v184 + v203 * math.sin(math_rad_ret);
            local v206 = (0.01 + age / 3) * 32 * u187;
            label.Position = UDim2.fromOffset((v204 - u188) * u187, (v205 - u189) * u187);
            label.Size = UDim2.fromOffset(v206, v206);
            label.Rotation = v198;
            label.ImageTransparency = 0;
            v199 = i;
        end;
    end;

    for i = #maw.tentacles, 1, -1 do
        local v207 = maw.tentacles[i];
        v207.age = v207.age + p181;
        local age = v207.age;
        local v208;

        if v207.life <= age then
            p179:releaseMaw(v207.label);
            table.remove(maw.tentacles, i);
            v208 = i;
        else
            local v209 = math.min(age, v207.life - age) * 3 + 0.1;
            local v210 = v207.angle + v207.spin * age;
            local v211 = v209 * 16;
            local math_rad_ret = math.rad(v210);
            local label = v207.label;
            local v212 = v183 + v211 * math.sin(math_rad_ret);
            local v213 = v184 - v211 * math.cos(math_rad_ret);
            local v214 = v209 * 32 * u187;
            label.Position = UDim2.fromOffset((v212 - u188) * u187, (v213 - u189) * u187);
            label.Size = UDim2.fromOffset(v214, v214);
            label.Rotation = v210;
            label.ImageTransparency = 0;
            v208 = i;
        end;
    end;
end;

function u1.updateBlock(p215: table, p216: number, p217: number, p218: table?) -- Line: 818
    -- upvalues: AssetImages (copy), ItemTint (copy)
    local block = p215.block;
    local v219 = not p218 and 1 or p218.zoom;
    local v220 = 32 * v219;

    if v220 <= 0 then
        return;
    end;

    local v221 = p216 * 0.2;
    local v222 = p217 * 0.2;
    local v223 = math.ceil((p216 + v221 * 2) / v220) + 1;
    local v224 = math.ceil((p217 + v222 * 2) / v220) + 1;
    local math_max_ret = math.max(1, 5000 // v223);
    local math_min_ret = math.min(v224, math_max_ret);
    local tintSpec = block.tintSpec;

    if math.abs(v220 - block.cell) > 0.001 or (v223 ~= block.cols or math_min_ret ~= block.rows) then
        block.cell = v220;
        block.cols = v223;
        block.rows = math_min_ret;
        block.rainbowAt = 0;
        local art = block.art;
        local labels = block.labels;
        local v225 = AssetImages.Get(art.sheet);
        local v226;

        if tintSpec and tintSpec.rainbow then
            v226 = ItemTint.RainbowColor(os.clock(), tintSpec.rainbowRate);
        else
            v226 = nil;
        end;

        local UDim2_fromOffset_ret = UDim2.fromOffset(math.ceil(v220) + 1, math.ceil(v220) + 1);
        local v227 = v223 * math_min_ret;

        for i = 1, v227 do
            local v228 = labels[i];

            if not v228 then
                local grid = block.grid;
                v228 = Instance.new("ImageLabel");
                v228.Name = "Cell";
                v228.BackgroundTransparency = 1;
                v228.BorderSizePixel = 0;
                v228.ResampleMode = Enum.ResamplerMode.Pixelated;
                v228.ZIndex = 2;
                v228.Parent = grid;
                v228.Image = v225;
                v228.ImageRectOffset = Vector2.new(art.x, art.y);
                v228.ImageRectSize = Vector2.new(32, 32);

                if tintSpec then
                    if v226 then
                        v228.ImageColor3 = v226;
                    elseif tintSpec.base then
                        v228.ImageColor3 = tintSpec.base;
                    end;

                    if tintSpec.hasOverlay then
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Name = "ItemOverlay";
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.BorderSizePixel = 0;
                        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
                        ImageLabel.ZIndex = 3;
                        ImageLabel.Parent = v228;
                        ImageLabel.Size = UDim2.fromScale(1, 1);
                        ImageLabel.Image = v225;
                        ImageLabel.ImageRectOffset = Vector2.new(art.x + 32, art.y);
                        ImageLabel.ImageRectSize = Vector2.new(32, 32);

                        if tintSpec.overlay then
                            ImageLabel.ImageColor3 = tintSpec.overlay;
                        end;
                    end;
                end;

                labels[i] = v228;
            end;

            v228.Position = UDim2.fromOffset((i - 1) % v223 * v220, (i - 1) // v223 * v220);
            v228.Size = UDim2_fromOffset_ret;
            local v229;

            if v228.Visible then
                v229 = i;
            else
                v228.Visible = true;
                v229 = i;
            end;
        end;

        for i = v227 + 1, #labels do
            labels[i].Visible = false;
            local _ = i;
        end;

        block.grid.Size = UDim2.fromOffset(v223 * v220, math_min_ret * v220);
    end;

    if tintSpec and tintSpec.rainbow then
        local os_clock_ret = os.clock();

        if os_clock_ret - (block.rainbowAt or 0) >= 0.03333333333333333 then
            block.rainbowAt = os_clock_ret;
            local v230 = ItemTint.RainbowColor(os_clock_ret, tintSpec.rainbowRate);

            for i = 1, math.min(block.cols * block.rows, #block.labels) do
                block.labels[i].ImageColor3 = v230;
                local _ = i;
            end;
        end;
    end;

    local v231 = not p218 and 0 or p218.left;
    local v232 = not p218 and 0 or p218.top;
    local v233 = (math.floor((v231 - v221 / v219) / 32) * 32 - v231) * v219;
    local v234 = (math.floor((v232 - v222 / v219) / 32) * 32 - v232) * v219;
    block.grid.Position = UDim2.fromOffset(v233, v234);
end;

local function pulseTransparency(p235: any, p236: number) -- Line: 891
    local v237 = (p236 + (p235.alphaPhase or 0)) % p235.alphaPeriod / p235.alphaPeriod;
    local v238;

    if p235.alphaHold then
        if v237 < 0.3333333333333333 or v237 >= 0.8333333333333334 then
            v238 = 1;
        elseif v237 < 0.5 then
            v238 = 1 - (v237 - 0.3333333333333333) * 6;
        else
            v238 = v237 < 0.6666666666666666 and 0 or (v237 - 0.6666666666666666) * 6;
        end;
    else
        v238 = math.cos(6.283185307179586 * v237) * 0.5 + 0.5;
    end;

    return 1 - (p235.alpha or 1) * v238;
end;

function u1.Update(p239: table, p240, p241: number, p242: number, p243: table?) -- Line: 910
    -- upvalues: initWolf (copy), setFlip (copy), layerImage (copy), pulseTransparency (copy), digitalText (copy)
    local config = p239.config;

    if not config then
        return;
    end;

    local X = p240.X;
    local Y = p240.Y;

    if X <= 0 or Y <= 0 then
        return;
    end;

    local v244 = not p239.lastTime and 0 or math.clamp(p242 - p239.lastTime, 0, 0.1);
    p239.lastTime = p242;
    local math_min_ret = math.min(X, Y * 1.6666666666666667);
    local v245 = math_min_ret / 512;
    local v246 = p239.viewport ~= p240;
    p239.viewport = p240;
    local flash = p239.flash;

    if flash then
        local math_floor_ret = math.floor(p239.flashAmount * 255);

        if math_floor_ret > 0 then
            flash.BackgroundTransparency = 1 - math_floor_ret / 255;
            p239.flashAmount = p239.flashAmount - v244;
        elseif flash.Visible then
            flash.Visible = false;
        end;
    end;

    for _, v in ipairs(p239.layers) do
        local spec = v.spec;
        local labels = v.labels;
        local kind = spec.kind;

        if kind ~= "clouds" then
            if kind == "fill" then
                local math_ceil_ret = math.ceil(X * 0.22);
                labels[1].Size = UDim2.fromOffset(X + math_ceil_ret * 2, Y * (spec.heightRatio or 1));
                labels[1].Position = UDim2.fromOffset(-math_ceil_ret, Y * (spec.yRatio or 0) + (spec.offsetPixels or 0));
            elseif kind == "cloud" then
                for i, v2 in ipairs(labels) do
                    local v247 = v245 * (spec.scale or 0.32) * (0.7 + i % 3 * 0.15);
                    local v248 = spec.w * v247;
                    local v249 = (i * 0.271 + p242 * (spec.drift or 0.004) - p241 * (spec.parallax or 0.1) / X) % 1;
                    v2.Size = UDim2.fromOffset(v248, spec.h * v247);
                    v2.Position = UDim2.fromOffset(v249 * (X + v248) - v248, Y * (spec.y or 0.08) + i % 3 * Y * 0.12);
                end;
            elseif kind == "nightstars" then
                local v250 = math_min_ret / 1024;

                for _, v2 in ipairs(v.stars) do
                    v2.rotation = (v2.rotation + v244 * v2.spin) % 360;
                    local label = v2.label;

                    if v246 then
                        local v251 = v2.size * v250;
                        local math_floor_ret = math.floor(v251 * 255);
                        local math_min_ret2 = math.min(255, math_floor_ret);

                        if v2.alphaMode == "opaque" then
                            math_min_ret2 = 255;
                        elseif v2.alphaMode == "half" then
                            math_min_ret2 = math_min_ret2 // 2;
                        end;

                        label.Position = UDim2.fromOffset(-8 + v2.x * (X + 16), -8 + v2.y * (Y + 16));
                        label.Size = UDim2.fromOffset(16 * v251, 16 * v251);
                        label.ImageTransparency = 1 - math_min_ret2 / 255;
                    end;

                    label.Rotation = v2.rotation;
                end;
            elseif kind == "wolfheads" then
                local v252 = X / 1024;

                for _, v2 in ipairs(v.wolves) do
                    if v2.state == 0 then
                        v2.wait = v2.wait - v244;

                        if v2.wait <= 0 then
                            v2.state = 1;
                            v2.wait = 3;
                        end;
                    elseif v2.state == 1 then
                        v2.alpha = v2.alpha + v244 / 3;
                        v2.y = v2.y - v244 * 7;

                        if v2.alpha >= 1 then
                            v2.alpha = 1;
                            v2.state = 2;
                        end;
                    else
                        v2.alpha = v2.alpha - v244 * 0.25;
                        v2.y = v2.y + v244 * 5;

                        if v2.alpha <= 0 then
                            initWolf(v2, p239.rng);
                        end;
                    end;

                    local label = v2.label;
                    local v253 = v2.alpha > 0;

                    if label.Visible ~= v253 then
                        label.Visible = v253;
                    end;

                    if v253 then
                        label.Position = UDim2.fromOffset(v2.x * v252, v2.y * Y / 1024);
                        local v254 = math_min_ret / 1024 * v2.scale;
                        label.Size = UDim2.fromOffset(spec.w * v254, spec.h * v254);
                        label.ImageTransparency = 1 - math.floor(v2.alpha * 255) / 255;

                        if v2.drawnFlip ~= v2.flip then
                            setFlip(label, spec.w, spec.h, v2.flip);
                            v2.drawnFlip = v2.flip;
                        end;
                    end;
                end;
            elseif kind == "scatter" then
                if v.items then
                    local v255 = math_min_ret / spec.unit;
                    local v256;

                    if p243 then
                        v256 = p243.left;
                    else
                        v256 = p241;
                    end;

                    local v257 = spec.originX - v256 * (spec.parallaxWorld + spec.parallaxWidth * X / 1024);
                    local v258 = spec.spacing * v255;
                    local v259 = (spec.w * spec.scaleRange[2] + math.max(-spec.jitterX[1], spec.jitterX[2])) * v255;
                    local math_floor_ret = math.floor((-v257 - v259) / v258);
                    local math_ceil_ret = math.ceil((X - v257 - spec.jitterX[1] * v255) / v258);
                    local items = v.items;
                    local pool = v.pool;
                    local poolFlip = v.poolFlip;
                    local v260 = v;
                    local v261 = 0;

                    for i = math_floor_ret, math_ceil_ret do
                        local v262 = items[i % #items + 1];
                        local v263 = spec.w * v262.scale * v255;
                        local v264 = spec.h * v262.scale * v255;
                        local v265 = v257 + (i * spec.spacing + v262.jitter) * v255;
                        local v266;

                        if v265 < X and v265 + v263 > 0 then
                            v261 = v261 + 1;
                            local v267 = pool[v261];

                            if not v267 then
                                v267 = layerImage(v260.parent, spec, v260.depth);
                                v267.AnchorPoint = Vector2.new(0, 1);
                                pool[v261] = v267;
                            end;

                            if not v267.Visible then
                                v267.Visible = true;
                            end;

                            v267.Position = UDim2.fromOffset(v265, Y + v262.yOffset);
                            v267.Size = UDim2.fromOffset(v263, v264);

                            if poolFlip[v261] == v262.flip then
                                v266 = i;
                            else
                                setFlip(v267, spec.w, spec.h, v262.flip);
                                poolFlip[v261] = v262.flip;
                                v266 = i;
                            end;
                        else
                            v266 = i;
                        end;
                    end;

                    for i = v261 + 1, #pool do
                        local v268;

                        if pool[i].Visible then
                            pool[i].Visible = false;
                            v268 = i;
                        else
                            v268 = i;
                        end;
                    end;
                end;
            else
                local v269;

                if spec.sizing == "height" then
                    v269 = Y / (spec.reference or 540);
                elseif spec.sizing == "cover" then
                    v269 = math.max(X, Y) / (spec.reference or 512);
                else
                    v269 = v245;
                end;

                local v270 = spec.fixedScale or v269 * (spec.scale or 1);

                if spec.pulseAmp then
                    local v271 = 6.283185307179586 * p242 / (spec.pulsePeriod or 1);
                    local pulseAmp = spec.pulseAmp;
                    local v272;

                    if spec.pulseCos then
                        v272 = math.cos(v271);
                    else
                        v272 = math.sin(v271);
                    end;

                    v270 = v270 + pulseAmp * v272;
                end;

                local v273 = spec.w * v270;
                local v274 = spec.h * v270 * (spec.scaleY or 1);
                local v275 = Y * (spec.y or 1) + (spec.offsetY or 0) * v270 + (spec.offsetPixels or 0);

                if spec.bobAmp then
                    local v276 = 6.283185307179586 * p242 / (spec.bobPeriod or 1);
                    local v277 = spec.bobAmp * v270;
                    local v278;

                    if spec.bobCos then
                        v278 = math.cos(v276);
                    else
                        v278 = math.sin(v276);
                    end;

                    v275 = v275 + v277 * v278;
                end;

                local v279 = X * (spec.x or 0) + (spec.offsetX or 0) * v270 - p241 * (spec.parallax or 0) + p242 * (spec.drift or 0) * v270;

                if kind == "tile" then
                    local math_ceil_ret = math.ceil(X * 0.22);
                    local v280;

                    if v246 then
                        local v281 = (X + math_ceil_ret * 2) / math.max(v273, 1);
                        local v282 = math.ceil(v281) + 2;
                        local math_clamp_ret = math.clamp(v282, 4, 22);
                        v280 = v;

                        while #labels < math_clamp_ret do
                            p239:addTile(v280);
                        end;

                        v280.activeCount = math_clamp_ret;

                        for i, v2 in ipairs(labels) do
                            v2.Visible = i <= math_clamp_ret;
                        end;

                        for i, v2 in ipairs(v280.attached) do
                            v2.Visible = i <= math_clamp_ret;
                        end;
                    else
                        v280 = v;
                    end;

                    local v283 = v279 % v273 - v273;

                    while -math_ceil_ret < v283 do
                        v283 = v283 - v273;
                    end;

                    local v284 = v275 - v274;
                    local attach = spec.attach;
                    local v285, v286;

                    if attach then
                        local v287 = v270 * (attach.scale or 1);
                        v285 = UDim2.fromOffset(attach.w * v287, attach.h * v287);
                        v286 = (attach.rotation or 0) + (attach.sway or 0) * math.sin(6.283185307179586 * p242 / (attach.period or 1));
                    else
                        v286 = nil;
                        v285 = nil;
                    end;

                    local v288;

                    if spec.alphaPeriod then
                        v288 = pulseTransparency(spec, p242);
                    else
                        v288 = nil;
                    end;

                    for i, v2 in ipairs(labels) do
                        if v280.activeCount >= i then
                            if v288 then
                                v2.ImageTransparency = v288;
                            end;

                            local math_floor_ret = math.floor(v283 + (i - 1) * v273);
                            v2.Position = UDim2.fromOffset(math_floor_ret, (math.floor(v284)));
                            v2.Size = UDim2.fromOffset(math.ceil(v273) + 1, math.ceil(v274) + 1);

                            if attach then
                                local v289 = v280.attached[i];
                                v289.Position = UDim2.fromOffset(math_floor_ret + attach.x * v270, v284 + v274 + attach.y * v270);
                                v289.Size = v285;
                                v289.Rotation = v286;
                            end;
                        end;
                    end;
                elseif kind == "stars" then
                    local v290 = labels[1];
                    v290.ScaleType = Enum.ScaleType.Tile;
                    v290.TileSize = UDim2.fromOffset(v273, v274);
                    v290.Size = UDim2.fromOffset(X + v273, Y + v274);
                    v290.Position = UDim2.fromOffset(v279 % v273 - v273, -v274 * 0.5);
                else
                    local v291 = labels[1];
                    v291.AnchorPoint = Vector2.new(spec.anchorX or 0, spec.anchorY or 0);
                    v291.Position = UDim2.fromOffset(v279, v275);
                    v291.Size = UDim2.fromOffset(v273, v274);
                    local v292 = (spec.baseRotation or 0) + p242 * (spec.rotation or 0);

                    if spec.sway then
                        v292 = v292 + spec.sway * math.sin(6.283185307179586 * p242 / (spec.swayPeriod or 1));
                    end;

                    v291.Rotation = v292;

                    if spec.alphaPeriod then
                        v291.ImageTransparency = pulseTransparency(spec, p242);
                    end;
                end;
            end;
        end;
    end;

    for _, v in pairs(p239.clouds) do
        p239:updateClouds(v, X, Y, p243, v244);
    end;

    if p239.snow then
        p239:updateSnow(X, Y, p241, p243, v244);
    end;

    if p239.maw then
        p239:updateMaw(p243, v244);
    end;

    if p239.block then
        p239:updateBlock(X, Y, p243);
    end;

    if p239.warp then
        p239:updateWarp(X, Y, math_min_ret / 1024, v244);
    end;

    if config.party then
        p239.root.BackgroundColor3 = Color3.fromHSV(p242 * 0.04 % 1, 0.68, 0.75);

        for i, v in ipairs(p239.partyShapes) do
            local v293 = math.min(X, Y) * (0.12 + i * 0.055);
            v.label.Size = UDim2.fromOffset(v293, v293);
            v.label.Position = UDim2.fromOffset(X * ((i * 0.173 + math.sin(p242 * 0.1 + i) * 0.1) % 1), Y * ((i * 0.271 + p242 * 0.012) % 1));
            v.label.Rotation = i * 31 + p242 * (i % 2 == 0 and 8 or -8);
            v.stroke.Color = Color3.fromHSV((i / 8 + p242 * 0.03) % 1, 0.7, 1);
        end;
    end;

    local effect = config.effect;

    if effect == "snow" or effect == "maw" then
        return;
    end;

    local v294;

    if effect == "digital" then
        v294 = #p239.particles;
    else
        local v295 = #p239.particles * math.clamp(p239.particleScale or 1, 0, 1);
        v294 = math.ceil(v295);
    end;

    for i, v in ipairs(p239.particles) do
        local label = v.label;

        if v294 < i then
            if label.Visible then
                label.Visible = false;
            end;
        else
            if not label.Visible then
                label.Visible = true;
            end;

            local speed = v.speed;
            local math_min_ret2 = math.min(X / 45, Y / 22);
            local v296 = math.max(3, math_min_ret2) * v.scale;
            local x = v.x;
            local y = v.y;
            local v297, v298;

            if effect == "digital" then
                local v299 = math.clamp(Y / 40, 10, 22) * v.scale;
                label.TextSize = v299;
                local v300 = v299 * 14;
                label.Size = UDim2.fromOffset(v299 * 1.4, v300);
                v297 = (i - 0.5) / #p239.particles;
                v298 = ((v.y * (Y + v300) + p242 * v299 * 3 * speed) % (Y + v300) - v300) / Y;
                local math_floor_ret = math.floor(p242 * 7 * speed);

                if math_floor_ret ~= v.glyphStep then
                    v.glyphStep = math_floor_ret;
                    label.Text = digitalText(i, math_floor_ret);
                end;
            elseif effect == "rain" then
                v297 = (x - p242 * 0.13 * speed) % 1.1 - 0.05;
                v298 = (y + p242 * 0.85 * speed) % 1.2 - 0.1;
                label.Size = UDim2.fromOffset(1.5, v296 * 1.6);
                label.Rotation = 12;
            elseif effect == "meteor" then
                v297 = (x - p242 * 0.18 * speed) % 1.3 - 0.15;
                v298 = (y + p242 * 0.21 * speed) % 1.3 - 0.15;
                label.Size = UDim2.fromOffset(2, v296 * 3);
                label.Rotation = 42;
            elseif effect == "balloon" or effect == "heart" then
                v297 = x + math.sin(p242 * 0.5 + v.phase) * 0.025;
                v298 = 1.1 - (y + p242 * 0.035 * speed) % 1.2;
                label.Size = UDim2.fromOffset(v296 * 2, v296 * 2);
            elseif effect == "abyssEmbers" then
                v297 = (x + math.sin(p242 * 0.65 + v.phase) * 0.022) % 1;
                v298 = 1.08 - (y + p242 * 0.042 * speed) % 1.16;
                local math_clamp_ret = math.clamp(v296 * 1.15, 10, 26);
                label.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);

                if label:IsA("ImageLabel") then
                    label.ImageTransparency = (1 - (math.sin(p242 * 2.4 * speed + v.phase) * 0.5 + 0.5)) * 0.48 + 0.16;
                end;
            elseif effect == "dreamMeteors" then
                local v301 = (v.y + p242 * 0.19 * speed) % 1.25;
                local v302 = 0.082 * (Y / math.max(X, 1));
                v297 = (v.x - v301 * v302) % 1.16 - 0.08;
                v298 = v301 - 0.16;
                local math_clamp_ret = math.clamp(v296 * 0.95, 14, 34);
                label.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret * 4);

                if label:IsA("ImageLabel") then
                    local v303;

                    if v301 < 0.12 then
                        v303 = v301 / 0.12;
                    else
                        v303 = v301 <= 0.72 and 1 or math.max(0, (1 - v301) / 0.28);
                    end;

                    local v304 = v303 * (math.sin(p242 * 5.2 + v.phase) * 0.12 + 0.88);
                    label.ImageTransparency = 1 - math.clamp(v304, 0, 1);
                end;
            elseif effect == "amphoreusMotes" then
                local v305 = math.sin(p242 * 0.75 * speed + v.phase) * 0.032;
                v297 = (v.x + v305) % 1;
                v298 = 0.92 - (v.y + p242 * 0.036 * speed) % 0.96;
                local math_clamp_ret = math.clamp(v296 * 1.15, 11, 28);
                label.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);

                if label:IsA("ImageLabel") then
                    label.ImageTransparency = (1 - (math.sin(p242 * 2.6 * speed + v.phase) * 0.5 + 0.5)) * 0.55 + 0.12;
                end;
            elseif effect == "elysianPetals" then
                v297 = (v.x - p242 * 0.034 * speed + math.sin(p242 * 1.15 + v.phase) * 0.032) % 1.14 - 0.07;
                v298 = (v.y + p242 * 0.052 * speed) % 1.16 - 0.08;
                local math_clamp_ret = math.clamp(v296 * 1.1, 12, 26);
                label.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);

                if i % 4 == 3 then
                    label.Rotation = 0;

                    if label:IsA("ImageLabel") then
                        label.ImageTransparency = (1 - (math.sin(p242 * 3.4 * speed + v.phase) * 0.5 + 0.5)) * 0.55 + 0.08;
                    end;
                else
                    label.Rotation = math.sin(p242 * 1.6 * speed + v.phase) * 34 + i * 23 % 45;

                    if label:IsA("ImageLabel") then
                        label.ImageTransparency = 0.08;
                    end;
                end;
            elseif effect == "goldenLeaves" then
                v297 = (v.x - p242 * 0.022 * speed + math.sin(p242 * 0.95 + v.phase) * 0.036) % 1.12 - 0.06;
                v298 = (v.y + p242 * 0.042 * speed) % 1.14 - 0.07;
                local math_clamp_ret = math.clamp(v296 * 1.05, 11, 24);
                label.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);

                if i % 4 == 3 or i % 4 == 0 then
                    label.Rotation = 0;

                    if label:IsA("ImageLabel") then
                        label.ImageTransparency = (1 - (math.sin(p242 * 3.1 * speed + v.phase) * 0.5 + 0.5)) * 0.55 + 0.1;
                    end;
                else
                    label.Rotation = math.sin(p242 * 1.4 * speed + v.phase) * 38 + i * 19 % 40;

                    if label:IsA("ImageLabel") then
                        label.ImageTransparency = 0.06;
                    end;
                end;
            else
                local v306 = effect ~= "item" and 0.07 or p239.gravity / 500;
                v297 = (x + math.sin(p242 * 0.4 + v.phase) * 0.025) % 1;
                v298 = (y + p242 * v306 * speed) % 1.2 - 0.1;

                if effect == "leaf" and not config.particleImages then
                    v296 = math.clamp(Y / 130, 3, 6) * v.scale;
                end;

                label.Size = UDim2.fromOffset(v296, v296);
                label.Rotation = not p239.spin and effect ~= "leaf" and 0 or p242 * 30 * speed + i * 37;
            end;

            label.Position = UDim2.fromOffset(v297 * X, v298 * Y);
        end;
    end;
end;

return u1;