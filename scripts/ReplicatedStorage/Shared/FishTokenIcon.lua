-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.AssetImages);

return {
    Mount = function(p1: userdata, p2: number) -- Line: 5, Name: Mount
        -- upvalues: AssetImages (copy)
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "FishToken";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromOffset(p2, p2);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Image = AssetImages.Get("zzz_y_fish_token.png");
        ImageLabel.Parent = p1;

        return ImageLabel;
    end
};