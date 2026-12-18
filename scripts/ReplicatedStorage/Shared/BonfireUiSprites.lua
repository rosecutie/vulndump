-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.AssetImages);
local u1 = {};
local u2 = {
    panel = {
        x = 0,
        y = 72,
        size = 24,
        slice = Rect.new(6, 6, 18, 18)
    },
    well = {
        x = 24,
        y = 72,
        size = 16,
        slice = Rect.new(4, 4, 12, 12)
    },
    card = {
        x = 40,
        y = 72,
        size = 16,
        slice = Rect.new(4, 4, 12, 12)
    },
    ring = {
        x = 56,
        y = 72,
        size = 16,
        slice = Rect.new(4, 4, 12, 12)
    },
    bar = {
        x = 72,
        y = 72,
        size = 8,
        slice = Rect.new(2, 2, 6, 6)
    }
};
u1.ICON = table.freeze({
    flame = 0,
    gift = 1,
    trophy = 2,
    coin = 3,
    seed = 4,
    block = 5,
    lock = 6,
    check = 7,
    star = 8,
    search = 9
});
u1.INSET = table.freeze({
    panel = 10,
    well = 6,
    card = 6,
    ring = 0,
    bar = 0
});
u1.LOGO_FRAMES = 4;
u1.LOGO_SIZE = 48;

function u1.Image() -- Line: 33
    -- upvalues: AssetImages (copy)
    return AssetImages.Get("bonfire_ui.png");
end;

function u1.Frame(p3: string, p4: userdata, p5: string, p6, p7: string?) -- Line: 38
    -- upvalues: u2 (copy), AssetImages (copy)
    local v8 = u2[p3];
    local Instance_new_ret = Instance.new(p7 or "ImageLabel");
    Instance_new_ret.Name = p5;
    Instance_new_ret.BackgroundTransparency = 1;
    Instance_new_ret.BorderSizePixel = 0;
    Instance_new_ret.Image = AssetImages.Get("bonfire_ui.png");
    Instance_new_ret.ImageRectOffset = Vector2.new(v8.x, v8.y);
    Instance_new_ret.ImageRectSize = Vector2.new(v8.size, v8.size);
    Instance_new_ret.ScaleType = Enum.ScaleType.Slice;
    Instance_new_ret.SliceCenter = v8.slice;
    Instance_new_ret.SliceScale = 2;
    Instance_new_ret.ResampleMode = Enum.ResamplerMode.Pixelated;

    if p6 then
        Instance_new_ret.ImageColor3 = p6;
    end;

    if Instance_new_ret:IsA("ImageButton") then
        Instance_new_ret.AutoButtonColor = false;
    end;

    Instance_new_ret.Parent = p4;

    return Instance_new_ret;
end;

function u1.Icon(p9: userdata, p10: string, p11: number, p12: string?) -- Line: 59
    -- upvalues: u1 (copy), AssetImages (copy)
    local v13 = u1.ICON[p10] or 0;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p12 or "Icon_" .. p10;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("bonfire_ui.png");
    ImageLabel.ImageRectOffset = Vector2.new(v13 * 24, 48);
    ImageLabel.ImageRectSize = Vector2.new(24, 24);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p11, p11);
    ImageLabel.Parent = p9;

    return ImageLabel;
end;

function u1.Logo(p14: userdata, p15: number, p16: string?) -- Line: 74
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p16 or "Logo";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("bonfire_ui.png");
    ImageLabel.ImageRectOffset = Vector2.zero;
    ImageLabel.ImageRectSize = Vector2.new(48, 48);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p15, p15);
    ImageLabel.Parent = p14;

    return ImageLabel;
end;

function u1.SetLogoFrame(p17: userdata, p18: number) -- Line: 87
    p17.ImageRectOffset = Vector2.new(p18 % 4 * 48, 0);
end;

function u1.ColdCampfire(p19: userdata, p20: number) -- Line: 92
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "ColdCampfire";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("bonfire_ui.png");
    ImageLabel.ImageRectOffset = Vector2.new(192, 0);
    ImageLabel.ImageRectSize = Vector2.new(48, 48);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p20, p20);
    ImageLabel.Parent = p19;

    return ImageLabel;
end;

return u1;