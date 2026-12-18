-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {
    EVENT = "winterfest",
    WEATHER = 11,
    TITLE_WEATHER = 20,
    DIRT_SHEET = "tiles_page1.png",
    DIRT_ORIGIN = Vector2.new(256, 640),
    DIRT_SIZE = Vector2.new(256, 192),
    DIRT_WINTER = "dirt_winter.png",
    GARBAGE_CELL = Vector2.new(480, 800)
};

function u1.IsOn() -- Line: 37
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    local Attribute = ReplicatedStorage:GetAttribute("SeasonalEvents");

    if typeof(Attribute) ~= "string" then
        return false;
    end;

    for i in string.gmatch(Attribute, "[^,]+") do
        if i == u1.EVENT then
            return true;
        end;
    end;

    return false;
end;

function u1.Logo() -- Line: 47
    -- upvalues: u1 (copy)
    return u1.IsOn() and "fireflytopialogo-winter.png" or "fireflytopialogo-transparent.png";
end;

function u1.LogoGlint() -- Line: 51
    -- upvalues: u1 (copy)
    return u1.IsOn() and "fireflytopialogo-winter-glint.png" or "fireflytopialogo-glint.png";
end;

function u1.Changed(u2: function) -- Line: 56
    -- upvalues: u1 (copy), ReplicatedStorage (copy)
    local u3 = u1.IsOn();

    return ReplicatedStorage:GetAttributeChangedSignal("SeasonalEvents"):Connect(function() -- Line: 58
        -- upvalues: u1 (ref), u3 (ref), u2 (copy)
        local v4 = u1.IsOn();

        if v4 ~= u3 then
            u3 = v4;
            u2(v4);
        end;
    end);
end;

function u1.Weather(p5: number, p6: userdata) -- Line: 69
    -- upvalues: u1 (copy)
    if p5 ~= 0 or not u1.IsOn() then
        return p5;
    end;

    if p6:GetAttribute("WeatherMachineKey") ~= nil then
        return p5;
    end;

    if string.sub(p6.Name, 1, 14) == "STARLIGHTRIFT_" or (string.sub(p6.Name, 1, 13) == "FIREFLYDINER_" or (string.sub(p6.Name, 1, 11) == "GLOOMATTIC_" or string.match(p6.Name, "^TUTORIAL%d?_") ~= nil)) then
        return p5;
    end;

    return u1.WEATHER;
end;

local AssetImages = require(script.Parent.AssetImages);
u1.CAP_NAME = "WinterSnowCap";
u1.CAP_RISE = 5;

local function pixel(p7: userdata, p8: string, p9: string, p10: number) -- Line: 87
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p8;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(p9);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p10;
    ImageLabel.Parent = p7;

    return ImageLabel;
end;

function u1.SnowCap(p11: userdata, p12: number, p13: number, p14: number?, p15: number?) -- Line: 100
    -- upvalues: u1 (copy), AssetImages (copy)
    local v16 = p15 or 3;
    local Frame = Instance.new("Frame");
    Frame.Name = u1.CAP_NAME;
    Frame.BackgroundTransparency = 1;
    Frame.Active = false;
    Frame.Position = UDim2.new(0, p12 * -2, 0, -p13);
    Frame.Size = UDim2.new(1, p12 * 4 - (p14 or 0), 0, p12 * 16);
    Frame.ZIndex = v16;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Left";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("snowcap_left.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = v16;
    ImageLabel.Parent = Frame;
    ImageLabel.Size = UDim2.fromOffset(p12 * 10, p12 * 16);
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Right";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = AssetImages.Get("snowcap_right.png");
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = v16;
    ImageLabel2.Parent = Frame;
    ImageLabel2.AnchorPoint = Vector2.new(1, 0);
    ImageLabel2.Position = UDim2.fromScale(1, 0);
    ImageLabel2.Size = ImageLabel.Size;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Middle";
    Frame2.BackgroundTransparency = 1;
    Frame2.ClipsDescendants = true;
    Frame2.Position = UDim2.fromOffset(p12 * 10, 0);
    Frame2.Size = UDim2.new(1, p12 * -20, 1, 0);
    Frame2.ZIndex = v16;
    Frame2.Parent = Frame;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "Strip";
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Image = AssetImages.Get("snowcap_mid.png");
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel3.ZIndex = v16;
    ImageLabel3.Parent = Frame2;
    ImageLabel3.ScaleType = Enum.ScaleType.Tile;
    ImageLabel3.TileSize = UDim2.fromOffset(p12 * 64, p12 * 16);
    ImageLabel3.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p11;

    return Frame;
end;

function u1.Snowfall(p17: userdata, p18: number, p19: number?, p20: number?) -- Line: 134
    -- upvalues: AssetImages (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "WinterSnowfall";
    Frame.BackgroundTransparency = 1;
    Frame.Active = false;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p19 or 1;
    Frame.Parent = p17;
    local Random_new_ret = Random.new(p20 or 1127);
    local u21 = {};

    for i = 1, p18 do
        local v22 = Random_new_ret:NextNumber() < 0.3;
        local v23 = (v22 and 3 or 2) * 7;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Flake";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get("snowflake.png");
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = p19 or 1;
        ImageLabel.Parent = Frame;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(v23, v23);
        local v24;

        if v22 then
            v24 = Random_new_ret:NextNumber(0, 0.15);
        else
            v24 = Random_new_ret:NextNumber(0.2, 0.45);
        end;

        ImageLabel.ImageTransparency = v24;
        local v25 = {
            label = ImageLabel,
            x = Random_new_ret:NextNumber(0, 1),
            y = Random_new_ret:NextNumber(0, 1),
            speed = (v22 and 0.075 or 0.045) * Random_new_ret:NextNumber(0.8, 1.25),
            sway = Random_new_ret:NextNumber(0.006, 0.018),
            phase = Random_new_ret:NextNumber(0, 6.283185307179586)
        };
        table.insert(u21, v25);
        local _ = i;
    end;

    return function(p26: number, p27: number?) -- Line: 161
        -- upvalues: u21 (copy)
        local v28 = p27 or 1;

        for _, v in ipairs(u21) do
            local v29 = (v.y + p26 * v.speed) % 1.1 - 0.05;
            local v30 = v.x + math.sin(p26 * 0.8 + v.phase) * v.sway;
            v.label.Position = UDim2.fromScale(0.5 + (v30 - 0.5) * v28, 0.55 + (v29 - 0.55) * v28);
        end;
    end;
end;

u1.PART2_TAG = "WINTERFEST PART 2 · AURORA EVE";
local u31 = {
    {
        y = 0.14,
        h = 0.11,
        amp = 0.035,
        freq = 5.5,
        speed = 0.35,
        colors = { Color3.fromRGB(90, 255, 190), Color3.fromRGB(80, 200, 255), Color3.fromRGB(190, 120, 255) }
    },
    {
        y = 0.25,
        h = 0.07,
        amp = 0.025,
        freq = 7,
        speed = -0.28,
        colors = { Color3.fromRGB(120, 230, 255), Color3.fromRGB(110, 255, 170), Color3.fromRGB(255, 140, 220) }
    }
};

local function auroraColor(p32: table, p33: number) -- Line: 187
    if p33 < 0.5 then
        return p32[1]:Lerp(p32[2], p33 * 2);
    end;

    return p32[2]:Lerp(p32[3], (p33 - 0.5) * 2);
end;

function u1.Aurora(p34: userdata, p35: number?) -- Line: 192
    -- upvalues: u31 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "WinterAurora";
    Frame.BackgroundTransparency = 1;
    Frame.Active = false;
    Frame.ClipsDescendants = true;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p35 or 1;
    Frame.Parent = p34;
    local u36 = {};

    for i, v in ipairs(u31) do
        local v37 = v;
        local v38 = i;

        for i2 = 1, 22 do
            local v39 = (i2 - 0.5) / 22;
            local v40 = math.sin(3.141592653589793 * v39) ^ 0.8;
            local _ = i2;

            for _, v2 in ipairs({ {
                    h = 1,
                    a = 0.22
                }, {
                    h = 0.4,
                    a = 0.5
                } }) do
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "Aurora";
                Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame2.Size = UDim2.new(0.045454545454545456, 1, v37.h * v2.h, 0);
                local colors = v37.colors;
                local v41;

                if v39 < 0.5 then
                    v41 = colors[1]:Lerp(colors[2], v39 * 2);
                else
                    v41 = colors[2]:Lerp(colors[3], (v39 - 0.5) * 2);
                end;

                Frame2.BackgroundColor3 = v41;
                Frame2.BackgroundTransparency = 1 - v2.a * v40;
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = p35 or 1;
                Frame2.Parent = Frame;
                table.insert(u36, {
                    f = Frame2,
                    x = v39,
                    ribbon = v38
                });
            end;
        end;
    end;

    local function step(p42: number) -- Line: 222
        -- upvalues: u36 (copy), u31 (ref)
        for _, v in ipairs(u36) do
            local v43 = u31[v.ribbon];
            local v44 = v43.y + v43.amp * math.sin(v.x * v43.freq + p42 * v43.speed + v.ribbon * 2);
            v.f.Position = UDim2.fromScale(v.x, v44);
        end;
    end;

    step(0);

    return step;
end;

function u1.NewYearText(p45: number) -- Line: 235
    -- upvalues: u1 (copy)
    if not u1.IsOn() then
        return nil;
    end;

    local os_date_ret = os.date("!*t", p45);
    local v46;

    if os_date_ret.month >= 11 then
        v46 = os_date_ret.year + 1;
    else
        v46 = os_date_ret.year;
    end;

    local v47 = DateTime.fromUniversalTime(v46, 1, 1).UnixTimestamp - p45;

    if v47 <= 0 then
        return "Happy New Year!";
    end;

    local v48 = v47 // 86400;
    local v49 = v47 % 86400 // 3600;

    if v48 > 0 then
        return string.format("New Year in %dd %dh", v48, v49);
    end;

    return string.format("New Year in %dh %02dm", v49, v47 % 3600 // 60);
end;

function u1.DirtOffset(p50) -- Line: 247
    -- upvalues: u1 (copy)
    local DIRT_ORIGIN = u1.DIRT_ORIGIN;
    local DIRT_SIZE = u1.DIRT_SIZE;
    local v51 = p50.X - DIRT_ORIGIN.X;
    local v52 = p50.Y - DIRT_ORIGIN.Y;

    if v51 < 0 or (v52 < 0 or (DIRT_SIZE.X <= v51 or DIRT_SIZE.Y <= v52)) then
        return nil;
    end;

    if p50 == u1.GARBAGE_CELL then
        return nil;
    end;

    return Vector2.new(v51, v52);
end;

return u1;