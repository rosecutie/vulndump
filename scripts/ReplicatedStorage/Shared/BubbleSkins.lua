-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local AssetImages = require(script.Parent.AssetImages);
local u1 = {
    DEFAULT = "classic",
    LIST = {
        {
            id = "classic",
            name = "Classic",
            line = "The standard teal bubble"
        },
        {
            id = "firefly",
            name = "Firefly",
            line = "Night sky, twinkling stars and fireflies",
            earn = "Buy it in the Store, under Cosmetics"
        },
        {
            id = "winter",
            name = "Winter",
            line = "Santa red, Christmas lights and snow",
            earn = "Finish Juniper\'s Winter Wish during WinterFest"
        },
        {
            id = "haunted",
            name = "Haunted",
            line = "Ectoplasm green, dripping goo, a spooky glow",
            earn = "Bust the Ghostking in Gloom Manor\'s story"
        },
        {
            id = "retro16",
            name = "Super 16-Bit",
            line = "A lilac 16-bit handheld: D-pad, candy buttons, a spinning coin",
            earn = "For Content Creators, given by the Firefly Team"
        },
        {
            id = "retropocket",
            name = "Pocket Classic",
            line = "A green-screen pocket handheld with chiptune notes",
            earn = "Buy it in the Store, under Cosmetics"
        },
        {
            id = "retroarcade",
            name = "Royal Arcade",
            line = "A crimson and gold arcade console with a crown",
            earn = "Buy it in the Store, under Cosmetics"
        },
        {
            id = "retrocrt",
            name = "Cyber CRT",
            line = "A neon CRT console with an antenna and a dancing alien",
            earn = "Buy it in the Store, under Cosmetics"
        },
        {
            id = "ember_hearth",
            name = "Ember Hearth",
            line = "Charred hearth timber frame with glowing ember corners",
            earn = "Redeem in Great Harvest Bonfire (/bonfire)"
        },
        {
            id = "gilded_harvest",
            name = "Gilded Harvest",
            line = "Ornate gold-filigree harvest frame with gilded amber glow",
            earn = "Redeem in Great Harvest Bonfire (/bonfire)"
        }
    }
};
local u2 = {};
local u3 = {};

for _, v in ipairs(u1.LIST) do
    u2[v.id] = true;

    if v.earn then
        u3[v.id] = true;
    end;
end;

function u1.Valid(p4) -- Line: 55
    -- upvalues: u2 (copy), u1 (copy)
    if typeof(p4) == "string" and u2[p4] then
        return p4;
    end;

    return u1.DEFAULT;
end;

function u1.Locked(p5: string) -- Line: 60
    -- upvalues: u3 (copy)
    return u3[p5] == true;
end;

local function listed(p6: any, p7: string) -- Line: 64
    if typeof(p6) ~= "string" then
        return false;
    end;

    for i in string.gmatch(p6, "[^,]+") do
        if i == p7 then
            return true;
        end;
    end;

    return false;
end;

function u1.Owns(p8: userdata, p9: string) -- Line: 74
    -- upvalues: u3 (copy), u2 (copy)
    if not u3[p9] then
        return u2[p9] == true;
    end;

    local Attribute = p8:GetAttribute("BubbleSkins");
    local v10;

    if typeof(Attribute) == "string" then
        v10 = false;

        for i in string.gmatch(Attribute, "[^,]+") do
            if i == p9 then
                v10 = true;
                break;
            end;
        end;
    else
        v10 = false;
    end;

    if not v10 then
        local Attribute2 = p8:GetAttribute("BubbleGrants");

        if typeof(Attribute2) == "string" then
            v10 = false;

            for i in string.gmatch(Attribute2, "[^,]+") do
                if i == p9 then
                    v10 = true;
                    break;
                end;
            end;
        else
            v10 = false;
        end;

        if not v10 then
            local Attribute3 = p8:GetAttribute("BubbleBought");

            if typeof(Attribute3) ~= "string" then
                return false;
            end;

            for i in string.gmatch(Attribute3, "[^,]+") do
                if i == p9 then
                    return true;
                end;
            end;

            v10 = false;
        end;
    end;

    return v10;
end;

function u1.CanUse(p11: userdata, p12: string) -- Line: 80
    -- upvalues: u1 (copy), u2 (copy)
    local v13 = u1.Owns(p11, p12);

    if not v13 then
        if u2[p12] == true then
            v13 = p11:GetAttribute("Emanator") == true;
        else
            v13 = false;
        end;
    end;

    return v13;
end;

function u1.Granted(p14: userdata, p15: string) -- Line: 85
    local Attribute = p14:GetAttribute("BubbleGrants");

    if typeof(Attribute) ~= "string" then
        return false;
    end;

    for i in string.gmatch(Attribute, "[^,]+") do
        if i == p15 then
            return true;
        end;
    end;

    return false;
end;

function u1.Of(p16: userdata) -- Line: 92
    -- upvalues: Players (copy), RunService (copy), u1 (copy)
    if p16 == Players.LocalPlayer and RunService:IsClient() then
        local success, result = pcall(require, script.Parent.ClientSettings);

        if success then
            local v17 = u1.Valid(result.Get("bs"));

            if u1.CanUse(p16, v17) then
                return v17;
            end;

            return u1.DEFAULT;
        end;
    end;

    local Attribute = p16:GetAttribute("ClientSettings");
    local Valid = u1.Valid;
    local v18;

    if typeof(Attribute) == "string" then
        v18 = Attribute:match("^bs=([%w_]+)") or Attribute:match(";bs=([%w_]+)");
    else
        v18 = nil;
    end;

    local v19 = Valid(v18);

    if u1.CanUse(p16, v19) then
        return v19;
    end;

    return u1.DEFAULT;
end;

function u1.Pad(p20: string) -- Line: 106
    return (p20 == "ember_hearth" or p20 == "gilded_harvest") and 10 or (p20 == "firefly" and 16 or ((p20 == "winter" or p20:sub(1, 5) == "retro") and 20 or 0));
end;

function u1.Grow(p21: string) -- Line: 112
    return (p21 == "ember_hearth" or p21 == "gilded_harvest") and 6 or (p21 == "winter" and 8 or (p21:sub(1, 5) == "retro" and 14 or 0));
end;

function u1.BottomHang(p22: string) -- Line: 118
    return p22 == "firefly" and 6 or ((p22 == "haunted" or p22:sub(1, 5) == "retro") and 4 or ((p22 == "ember_hearth" or p22 == "gilded_harvest") and 3 or (p22 == "winter" and 2 or 0)));
end;

local function classic(p23: userdata) -- Line: 128
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "BubbleFrame";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = AssetImages.Get("gui_box.png");
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(8, 8, 21, 21);
    ImageLabel.Parent = p23;
    local Frame = Instance.new("Frame");
    Frame.Name = "ChatFill";
    Frame.Position = UDim2.fromOffset(7, 8);
    Frame.Size = UDim2.new(1, -17, 1, -18);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3.fromRGB(48, 138, 170);
    Frame.BackgroundTransparency = 0;
    Frame.Parent = ImageLabel;

    return {
        frame = ImageLabel,
        textHost = Frame,
        text = {
            strokeTransparency = 0.9,
            color = Color3.new(1, 1, 1),
            stroke = Color3.fromRGB(28, 65, 81)
        }
    };
end;

local u24 = { { 0.08, 0.22, 0 }, { 0.92, 0.28, 1 }, { 0.22, 0.84, 2 }, { 0.78, 0.86, 3 }, { 0.62, 0.12, 1 }, { 0.05, 0.74, 2 }, { 0.95, 0.76, 0 }, { 0.38, 0.1, 3 } };
local Color3_fromRGB_ret = Color3.fromRGB(255, 246, 208);
local Color3_fromRGB_ret2 = Color3.fromRGB(170, 179, 230);

local function firefly(p25: userdata) -- Line: 158
    -- upvalues: u24 (copy), Color3_fromRGB_ret2 (copy), AssetImages (copy), Color3_fromRGB_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "BubbleFrame";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p25;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "ChatFill";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.Position = UDim2.fromOffset(4, 4);
    Frame2.Size = UDim2.new(1, -8, 1, -8);
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 6);
    UICorner.Parent = Frame2;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3.fromRGB(18, 22, 58), Color3.fromRGB(32, 70, 92));
    UIGradient.Parent = Frame2;
    local u26 = {};

    for i, v in ipairs(u24) do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Star" .. i;
        Frame3.BorderSizePixel = 0;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.fromScale(v[1], v[2]);
        Frame3.Size = UDim2.fromOffset(2, 2);
        Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame3.ZIndex = 2;
        Frame3.Parent = Frame2;
        u26[i] = Frame3;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Rim";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = AssetImages.Get("bubble_firefly_frame2.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(6, 6, 10, 10);
    ImageLabel.SliceScale = 2;
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = Frame;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "TextHost";
    Frame3.BackgroundTransparency = 1;
    Frame3.Position = UDim2.fromOffset(7, 8);
    Frame3.Size = UDim2.new(1, -17, 1, -18);
    Frame3.ZIndex = 4;
    Frame3.Parent = Frame;
    local u27 = {};

    for i = 1, 2 do
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Firefly" .. i;
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = AssetImages.Get("bubble_firefly_bug.png");
        ImageLabel2.ImageRectSize = Vector2.new(11, 11);
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Size = UDim2.fromOffset(22, 22);
        ImageLabel2.ZIndex = 5;
        ImageLabel2.Parent = Frame;
        u27[i] = ImageLabel2;
        local _ = i;
    end;

    local u28 = { 2, 1, 0, 1 };
    local u29 = { 0, 1, 2, 1 };

    local function paint(p30: number) -- Line: 235
        -- upvalues: u26 (copy), u24 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), u27 (copy), u28 (copy), u29 (copy)
        for i, v in ipairs(u26) do
            local v31 = (p30 + u24[i][3]) % 4;
            local v32;

            if v31 == 0 then
                v32 = Color3_fromRGB_ret;
            else
                v32 = Color3_fromRGB_ret2;
            end;

            v.BackgroundColor3 = v32;
            v.Size = UDim2.fromOffset(v31 == 0 and 4 or 2, v31 == 0 and 4 or 2);
            v.Visible = v31 ~= 2;
        end;

        local v33 = p30 / 8 * 3.141592653589793 * 2;
        local v34 = u27[1];
        local v35 = u27[2];
        v34.ImageRectOffset = Vector2.new((u28[p30 % 4 + 1] * 2 + p30 % 2) * 11, 0);
        v35.ImageRectOffset = Vector2.new((u29[p30 % 4 + 1] * 2 + (p30 + 1) % 2) * 11, 0);
        local UDim2_new = UDim2.new;
        local v36 = math.cos(v33) * 4;
        local v37 = math.round(v36) * 2 // 2 + -2;
        local v38 = math.sin(v33 * 2) * 3;
        v34.Position = UDim2_new(1, v37, 0, math.round(v38) * 2 // 2 + -6);
        local UDim2_new2 = UDim2.new;
        local v39 = math.sin(v33) * 3;
        local v40 = math.round(v39) * 2 // 2 + -8;
        local v41 = math.cos(v33) * 4;
        v35.Position = UDim2_new2(0, v40, 1, math.round(v41) * 2 // 2 + -6);
    end;

    paint(0);
    task.spawn(function() -- Line: 250
        -- upvalues: Frame (copy), paint (copy)
        local v42 = 0;

        while Frame.Parent do
            task.wait(0.16);
            v42 = (v42 + 1) % 8;

            if not Frame.Parent then
                break;
            end;

            paint(v42);
        end;
    end);

    return {
        frame = Frame,
        textHost = Frame3,
        text = {
            strokeTransparency = 0.25,
            color = Color3.fromRGB(255, 243, 196),
            stroke = Color3.fromRGB(11, 13, 36)
        }
    };
end;

local u43 = { { 0.1, 0 }, { 0.3, 6 }, { 0.55, 12 }, { 0.8, 2 }, { 0.95, 9 }, { 0.45, 4 }, { 0.7, 14 } };

local function winter(p44: userdata) -- Line: 269
    -- upvalues: AssetImages (copy), u43 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "BubbleFrame";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p44;

    local function image(p45: string, p46: string, p47: number) -- Line: 276
        -- upvalues: AssetImages (ref), Frame (copy)
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = p45;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get(p46);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = p47;
        ImageLabel.Parent = Frame;

        return ImageLabel;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Snow";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("bubble_winter_snow.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 1;
    ImageLabel.Parent = Frame;
    ImageLabel.ScaleType = Enum.ScaleType.Tile;
    ImageLabel.TileSize = UDim2.fromOffset(48, 14);
    ImageLabel.Position = UDim2.fromOffset(8, -11);
    ImageLabel.Size = UDim2.new(1, -16, 0, 14);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "ChatFill";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.Position = UDim2.fromOffset(4, 4);
    Frame2.Size = UDim2.new(1, -8, 1, -8);
    Frame2.ZIndex = 2;
    Frame2.Parent = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 6);
    UICorner.Parent = Frame2;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3.fromRGB(214, 52, 64), Color3.fromRGB(140, 24, 40));
    UIGradient.Parent = Frame2;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Rim";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = AssetImages.Get("bubble_winter_frame.png");
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = 3;
    ImageLabel2.Parent = Frame;
    ImageLabel2.Size = UDim2.fromScale(1, 1);
    ImageLabel2.ScaleType = Enum.ScaleType.Slice;
    ImageLabel2.SliceCenter = Rect.new(6, 6, 10, 10);
    ImageLabel2.SliceScale = 2;
    local v48 = {
        {
            name = "Top",
            rot = 180,
            long = "x",
            pos = UDim2.new(0.5, 0, 0, -3),
            size = UDim2.new(1, -12, 0, 22)
        },
        {
            name = "Bottom",
            rot = 0,
            long = "x",
            pos = UDim2.new(0.5, 0, 1, 2),
            size = UDim2.new(1, -12, 0, 22)
        },
        {
            name = "Left",
            rot = 90,
            long = "y",
            pos = UDim2.new(0, -3, 0.5, 0)
        },
        {
            name = "Right",
            rot = -90,
            long = "y",
            pos = UDim2.new(1, 2, 0.5, 0)
        }
    };
    local u49 = {};
    local u50 = {};
    local u51 = {};

    for _, v in ipairs(v48) do
        local v52 = v;

        for _, v2 in ipairs({ { "Wire", "bubble_winter_wire.png", 4 }, { "LitA", "bubble_winter_lit_a.png", 5 }, { "LitB", "bubble_winter_lit_b.png", 5 } }) do
            local v53 = v52.name .. v2[1];
            local v54 = v2[2];
            local v55 = v2[3];
            local ImageLabel3 = Instance.new("ImageLabel");
            ImageLabel3.Name = v53;
            ImageLabel3.BackgroundTransparency = 1;
            ImageLabel3.Image = AssetImages.Get(v54);
            ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel3.ZIndex = v55;
            ImageLabel3.Parent = Frame;
            ImageLabel3.ScaleType = Enum.ScaleType.Tile;
            ImageLabel3.TileSize = UDim2.fromOffset(64, 22);
            ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel3.Position = v52.pos;
            ImageLabel3.Rotation = v52.rot;

            if v52.size then
                ImageLabel3.Size = v52.size;
            else
                table.insert(u51, ImageLabel3);
            end;

            if v2[1] == "LitA" then
                table.insert(u49, ImageLabel3);
            elseif v2[1] == "LitB" then
                table.insert(u50, ImageLabel3);
            end;
        end;
    end;

    local function fitVertical() -- Line: 343
        -- upvalues: Frame (copy), u51 (copy)
        local v56 = Frame;
        local v57 = 1;

        while v56 and v56:IsA("GuiObject") do
            local v58 = v56:FindFirstChildOfClass("UIScale");

            if v58 then
                v57 = v57 * v58.Scale;
            end;

            v56 = v56.Parent;
        end;

        local v59 = math.round(Frame.AbsoluteSize.Y / (v57 <= 0.05 and 1 or v57)) - 12;
        local math_max_ret = math.max(0, v59);

        for _, v in ipairs(u51) do
            v.Size = UDim2.fromOffset(math_max_ret, 22);
        end;
    end;

    fitVertical();
    Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitVertical);
    local u60 = Frame;
    local u61 = {};

    while Frame and Frame:IsA("GuiObject") do
        local v62 = Frame:FindFirstChildOfClass("UIScale");

        if v62 then
            local PropertyChangedSignal = v62:GetPropertyChangedSignal("Scale");
            table.insert(u61, PropertyChangedSignal:Connect(fitVertical));
        end;

        Frame = Frame.Parent;
    end;

    u60.Destroying:Once(function() -- Line: 370
        -- upvalues: u61 (copy)
        for _, v in ipairs(u61) do
            v:Disconnect();
        end;

        table.clear(u61);
    end);

    for i, v in ipairs({ -5, -13 }) do
        local ImageLabel3 = Instance.new("ImageLabel");
        ImageLabel3.Name = "Bow" .. i;
        ImageLabel3.BackgroundTransparency = 1;
        ImageLabel3.Image = AssetImages.Get("bubble_winter_bow.png");
        ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel3.ZIndex = 6;
        ImageLabel3.Parent = u60;
        ImageLabel3.Size = UDim2.fromOffset(18, 12);
        local v63;

        if i == 1 then
            v63 = UDim2.fromOffset(v, -4);
        else
            v63 = UDim2.new(1, v, 0, -4);
        end;

        ImageLabel3.Position = v63;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "TextHost";
    Frame3.BackgroundTransparency = 1;
    Frame3.Position = UDim2.fromOffset(8, 8);
    Frame3.Size = UDim2.new(1, -16, 1, -16);
    Frame3.ZIndex = 7;
    Frame3.Parent = u60;
    local u64 = {};

    for i = 1, #u43 do
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Flake" .. i;
        Frame4.BorderSizePixel = 0;
        Frame4.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame4.Size = UDim2.fromOffset(i % 2 == 0 and 3 or 2, i % 2 == 0 and 3 or 2);
        Frame4.ZIndex = 8;
        Frame4.Parent = u60;
        u64[i] = Frame4;
        local _ = i;
    end;

    local function u70(p65: number) -- Line: 403
        -- upvalues: u49 (copy), u50 (copy), u64 (copy), u43 (ref)
        local v66 = p65 // 4 % 2 == 0;

        for _, v in ipairs(u49) do
            v.Visible = v66;
        end;

        for _, v in ipairs(u50) do
            v.Visible = not v66;
        end;

        for i, v in ipairs(u64) do
            local v67 = u43[i];
            local v68 = (p65 + v67[2]) % 16 / 16;
            local v69 = math.sin((p65 + v67[2]) * 0.4) * 2;
            local math_round_ret = math.round(v69);
            v.Position = UDim2.new(v67[1], math_round_ret + -10 + math.round(20 * (0.5 - v67[1])), v68, math.round(24 * v68) + -16);
        end;
    end;

    u70(0);
    task.spawn(function() -- Line: 415
        -- upvalues: u60 (copy), u70 (copy)
        local v71 = 0;

        while u60.Parent do
            task.wait(0.11);
            v71 = (v71 + 1) % 128;

            if not u60.Parent then
                break;
            end;

            u70(v71);
        end;
    end);

    return {
        frame = u60,
        textHost = Frame3,
        text = {
            strokeTransparency = 0.2,
            color = Color3.fromRGB(255, 243, 214),
            stroke = Color3.fromRGB(74, 10, 21)
        }
    };
end;

local Color3_fromRGB_ret3 = Color3.fromRGB(120, 230, 170);
local u72 = { { 0.18, 0 }, { 0.42, 5 }, { 0.66, 2 }, { 0.86, 8 } };

local function haunted(p73: userdata) -- Line: 434
    -- upvalues: AssetImages (copy), Color3_fromRGB_ret3 (copy), u72 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "BubbleFrame";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p73;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Rim";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = AssetImages.Get("gui_box.png");
    ImageLabel.ImageColor3 = Color3_fromRGB_ret3;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(8, 8, 21, 21);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 2;
    ImageLabel.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "ChatFill";
    Frame2.Position = UDim2.fromOffset(7, 8);
    Frame2.Size = UDim2.new(1, -17, 1, -18);
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3.fromRGB(46, 24, 70), Color3.fromRGB(16, 52, 52));
    UIGradient.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "TextHost";
    Frame3.BackgroundTransparency = 1;
    Frame3.Position = UDim2.fromOffset(7, 8);
    Frame3.Size = UDim2.new(1, -17, 1, -18);
    Frame3.ZIndex = 3;
    Frame3.Parent = Frame;
    local u74 = {};

    for i in ipairs(u72) do
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Drip" .. i;
        Frame4.BorderSizePixel = 0;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame4.AnchorPoint = Vector2.new(0.5, 0);
        Frame4.ZIndex = 2;
        Frame4.Parent = Frame;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(1, 0);
        UICorner.Parent = Frame4;
        u74[i] = Frame4;
    end;

    local function u78(p75: number) -- Line: 490
        -- upvalues: u74 (copy), u72 (ref)
        for i, v in ipairs(u74) do
            local v76 = u72[i];
            local v77 = (p75 + v76[2]) % 12;

            if v77 < 9 then
                v.Size = UDim2.fromOffset(4, math.round(7 * (v77 / 9)) + 3);
                v.Position = UDim2.new(v76[1], 0, 1, -11);
            else
                v.Size = UDim2.fromOffset(4, 4);
                v.Position = UDim2.new(v76[1], 0, 1, -2 + (v77 - 9) * 5);
            end;
        end;
    end;

    u78(0);
    task.spawn(function() -- Line: 506
        -- upvalues: Frame (copy), u78 (copy)
        local v79 = 0;

        while Frame.Parent do
            task.wait(0.12);
            v79 = (v79 + 1) % 96;

            if not Frame.Parent then
                break;
            end;

            u78(v79);
        end;
    end);

    return {
        frame = Frame,
        textHost = Frame3,
        text = {
            strokeTransparency = 0.2,
            color = Color3.fromRGB(214, 255, 232),
            stroke = Color3.fromRGB(14, 40, 30)
        }
    };
end;

local function every(p80: number) -- Line: 529
    return p80 % 2;
end;

local function half(p81: number) -- Line: 530
    return p81 // 2 % 2;
end;

local u86 = {
    retro16 = {
        frame = "bubble_retro16_frame.png",
        atlas = "bubble_retro16_atlas.png",
        strokeT = 0.2,
        parts = {
            dpad = {
                y = 0,
                w = 11,
                h = 11,
                n = 5
            },
            buttons = {
                y = 12,
                w = 13,
                h = 13,
                n = 5
            },
            led = {
                y = 26,
                w = 9,
                h = 7,
                n = 2
            },
            coin = {
                y = 34,
                w = 9,
                h = 9,
                n = 4
            },
            heart = {
                y = 44,
                w = 9,
                h = 8,
                n = 1
            },
            sparkle = {
                y = 53,
                w = 7,
                h = 7,
                n = 1
            }
        },
        top = Color3.fromHex("1c1944"),
        bottom = Color3.fromHex("302a72"),
        stars = Color3.fromHex("ffe99e"),
        text = Color3.fromHex("fff8e4"),
        stroke = Color3.fromHex("120e29"),
        accents = {
            {
                part = "coin",
                bob = 1,
                at = { 1, -14, 0, -17 },

                frame = function(p82) -- Line: 542, Name: frame
                    return p82 % 4;
                end
            },
            {
                part = "heart",
                bob = 2,
                at = { 0, 26, 0, -16 },

                frame = function() -- Line: 543, Name: frame
                    return 0;
                end
            },
            {
                part = "sparkle",
                bob = -1,
                at = { 0, -10, 1, -8 },

                frame = function() -- Line: 544, Name: frame
                    return 0;
                end,

                show = function(p83) -- Line: 545, Name: show
                    return p83 % 4 < 3;
                end
            }
        }
    },
    retropocket = {
        frame = "bubble_retropocket_frame.png",
        atlas = "bubble_retropocket_atlas.png",
        strokeT = 0.1,
        parts = {
            dpad = {
                y = 0,
                w = 11,
                h = 11,
                n = 5
            },
            buttons = {
                y = 12,
                w = 13,
                h = 11,
                n = 3
            },
            led = {
                y = 24,
                w = 9,
                h = 7,
                n = 2
            },
            cart = {
                y = 32,
                w = 9,
                h = 10,
                n = 1
            },
            note = {
                y = 43,
                w = 10,
                h = 9,
                n = 2
            },
            battery = {
                y = 53,
                w = 7,
                h = 9,
                n = 2
            }
        },
        top = Color3.fromHex("b0ce56"),
        bottom = Color3.fromHex("8aae3a"),
        text = Color3.fromHex("0f3812"),
        stroke = Color3.fromHex("c5e272"),
        accents = {
            {
                part = "cart",
                bob = 1,
                at = { 1, -15, 0, -18 },

                frame = function() -- Line: 558, Name: frame
                    return 0;
                end
            },
            {
                part = "note",
                bob = 2,
                at = { 0, 26, 0, -17 },
                frame = half
            },
            {
                part = "battery",
                bob = -1,
                at = { 0, -8, 1, -10 },
                frame = half
            }
        }
    },
    retroarcade = {
        frame = "bubble_retroarcade_frame.png",
        atlas = "bubble_retroarcade_atlas.png",
        strokeT = 0.2,
        parts = {
            dpad = {
                y = 0,
                w = 11,
                h = 11,
                n = 5
            },
            buttons = {
                y = 12,
                w = 13,
                h = 11,
                n = 3
            },
            led = {
                y = 24,
                w = 9,
                h = 7,
                n = 2
            },
            crown = {
                y = 32,
                w = 11,
                h = 9,
                n = 2
            },
            gem = {
                y = 42,
                w = 9,
                h = 9,
                n = 2
            },
            flame = {
                y = 52,
                w = 7,
                h = 8,
                n = 2
            }
        },
        top = Color3.fromHex("24142a"),
        bottom = Color3.fromHex("160c1c"),
        text = Color3.fromHex("fff2c9"),
        stroke = Color3.fromHex("240914"),
        accents = {
            {
                part = "crown",
                bob = 1,
                at = { 1, -20, 0, -17 },
                frame = half
            },
            {
                part = "gem",
                bob = 2,
                at = { 0, 26, 0, -16 },
                frame = every
            },
            {
                part = "flame",
                bob = 0,
                at = { 1, -28, 1, -6 },
                frame = every
            }
        }
    },
    retrocrt = {
        frame = "bubble_retrocrt_frame.png",
        anim = "bubble_retrocrt_frame_anim.png",
        atlas = "bubble_retrocrt_atlas.png",
        beam = true,
        strokeT = 0.2,
        parts = {
            dpad = {
                y = 0,
                w = 11,
                h = 11,
                n = 5
            },
            buttons = {
                y = 12,
                w = 13,
                h = 13,
                n = 5
            },
            led = {
                y = 26,
                w = 9,
                h = 7,
                n = 2
            },
            antenna = {
                y = 34,
                w = 13,
                h = 9,
                n = 2
            },
            alien = {
                y = 44,
                w = 11,
                h = 8,
                n = 2
            },
            eq = {
                y = 53,
                w = 10,
                h = 8,
                n = 4
            },
            bolt = {
                y = 62,
                w = 7,
                h = 9,
                n = 2
            }
        },
        top = Color3.fromHex("0c1228"),
        bottom = Color3.fromHex("160e2e"),
        stars = Color3.fromHex("7af9ff"),
        text = Color3.fromHex("ffffff"),
        stroke = Color3.fromHex("072238"),
        accents = {
            {
                part = "antenna",
                bob = 0,
                at = { 1, -34, 0, -16 },

                frame = function(p84) -- Line: 589, Name: frame
                    return p84 % 2 == 0 and 1 or 0;
                end
            },
            {
                part = "alien",
                bob = 1,
                at = { 0, 25, 0, -16 },
                frame = half
            },
            {
                part = "eq",
                bob = 0,
                at = { 1, -32, 1, -6 },

                frame = function(p85) -- Line: 591, Name: frame
                    return p85 % 4;
                end
            },
            {
                part = "bolt",
                bob = 2,
                at = { 0, -9, 1, -10 },
                frame = every
            }
        }
    }
};
local u87 = { { 0.08, 0.24, 0 }, { 0.92, 0.28, 2 }, { 0.15, 0.8, 1 }, { 0.86, 0.78, 3 } };

local function retro(p88: userdata, u89: table) -- Line: 599
    -- upvalues: u87 (copy), AssetImages (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "BubbleFrame";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p88;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "ChatFill";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.Position = UDim2.fromOffset(6, 6);
    Frame2.Size = UDim2.new(1, -12, 1, -12);
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(u89.top, u89.bottom);
    UIGradient.Parent = Frame2;
    local u90 = {};

    if u89.stars then
        for i, v in ipairs(u87) do
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Star" .. i;
            Frame3.BorderSizePixel = 0;
            Frame3.BackgroundColor3 = u89.stars;
            Frame3.Position = UDim2.fromScale(v[1], v[2]);
            Frame3.Size = UDim2.fromOffset(2, 2);
            Frame3.ZIndex = 2;
            Frame3.Parent = Frame2;
            u90[i] = Frame3;
        end;
    end;

    local u91;

    if u89.beam then
        u91 = Instance.new("Frame");
        u91.Name = "Beam";
        u91.BorderSizePixel = 0;
        u91.BackgroundColor3 = Color3.fromRGB(90, 245, 255);
        u91.BackgroundTransparency = 0.85;
        u91.Size = UDim2.new(1, 0, 0, 2);
        u91.ZIndex = 2;
        u91.Parent = Frame2;
    else
        u91 = nil;
    end;

    local function _(p92: string, p93: string, p94: number) -- Line: 646
        -- upvalues: AssetImages (ref), Frame (copy)
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = p92;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get(p93);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = p94;
        ImageLabel.Parent = Frame;

        return ImageLabel;
    end;

    local frame = u89.frame;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Rim";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(frame);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = Frame;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(7, 7, 13, 13);
    ImageLabel.SliceScale = 2;
    local u95;

    if u89.anim then
        local anim = u89.anim;
        u95 = Instance.new("ImageLabel");
        u95.Name = "RimGlow";
        u95.BackgroundTransparency = 1;
        u95.Image = AssetImages.Get(anim);
        u95.ResampleMode = Enum.ResamplerMode.Pixelated;
        u95.ZIndex = 4;
        u95.Parent = Frame;
        u95.Size = UDim2.fromScale(1, 1);
        u95.ImageRectSize = Vector2.new(20, 20);
        u95.ScaleType = Enum.ScaleType.Slice;
        u95.SliceCenter = Rect.new(7, 7, 13, 13);
        u95.SliceScale = 2;
    else
        u95 = nil;
    end;

    local function piece(p96: string, p97: number) -- Line: 673
        -- upvalues: u89 (copy), AssetImages (ref), Frame (copy)
        local u98 = u89.parts[p96];
        local atlas = u89.atlas;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = p96;
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = AssetImages.Get(atlas);
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.ZIndex = p97;
        ImageLabel2.Parent = Frame;
        ImageLabel2.ImageRectSize = Vector2.new(u98.w, u98.h);
        ImageLabel2.Size = UDim2.fromOffset(u98.w * 2, u98.h * 2);
        ImageLabel2.ImageRectOffset = Vector2.new(0 % u98.n * u98.w, u98.y);

        return ImageLabel2, function(p99: number) -- Line: 678, Name: set
            -- upvalues: ImageLabel2 (copy), u98 (copy)
            ImageLabel2.ImageRectOffset = Vector2.new(p99 % u98.n * u98.w, u98.y);
        end;
    end;

    local v100, u101 = piece("dpad", 5);
    v100.AnchorPoint = Vector2.new(0, 0.5);
    v100.Position = UDim2.new(0, -14, 0.5, 0);
    local v102, u103 = piece("buttons", 5);
    v102.AnchorPoint = Vector2.new(0, 0.5);
    v102.Position = UDim2.new(1, -11, 0.5, 0);
    local u104 = u89.parts.buttons.n - 1;
    local v105, u106 = piece("led", 5);
    v105.Position = UDim2.fromOffset(8, -5);
    local u107 = {};

    for _, v in ipairs(u89.accents) do
        local v108, v109 = piece(v.part, 6);
        table.insert(u107, {
            spec = v,
            label = v108,
            set = v109
        });
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "TextHost";
    Frame3.BackgroundTransparency = 1;
    Frame3.Position = UDim2.fromOffset(12, 8);
    Frame3.Size = UDim2.new(1, -24, 1, -16);
    Frame3.ZIndex = 7;
    Frame3.Parent = Frame;

    local function u116(p110: number) -- Line: 709
        -- upvalues: u101 (copy), u103 (copy), u104 (copy), u106 (copy), u95 (ref), u90 (copy), u87 (ref), u91 (ref), u107 (copy)
        u101(p110 % 2 ~= 0 and 0 or p110 // 2 % 4 + 1);
        u103(p110 % 2 ~= 1 and 0 or p110 // 2 % u104 + 1);
        u106(p110 % 4 < 2 and 1 or 0);

        if u95 then
            u95.ImageRectOffset = Vector2.new(p110 % 4 * 20, 0);
        end;

        for i, v in ipairs(u90) do
            v.Visible = (p110 + u87[i][3]) % 4 == 0;
        end;

        if u91 then
            u91.Position = UDim2.new(0, 0, p110 * 4 % 40 / 40, 0);
        end;

        local v111 = p110 / 8 * 3.141592653589793 * 2;
        local v112 = { 0 };
        local v113 = math.sin(v111) * 2;
        v112[1] = math.round(v113);
        local v114 = math.cos(v111) * 2;
        v112[2] = math.round(v114);
        local v115 = math.sin(v111) * 2;
        v112[-1] = -math.round(v115);

        for _, v in ipairs(u107) do
            local at = v.spec.at;
            v.set(v.spec.frame(p110));
            v.label.Position = UDim2.new(at[1], at[2], at[3], at[4] + (v112[v.spec.bob] or 0));
            v.label.Visible = not v.spec.show and true or v.spec.show(p110);
        end;
    end;

    u116(0);
    task.spawn(function() -- Line: 727
        -- upvalues: Frame (copy), u116 (copy)
        local v117 = 0;

        while Frame.Parent do
            task.wait(0.19);
            v117 = (v117 + 1) % 8;

            if not Frame.Parent then
                break;
            end;

            u116(v117);
        end;
    end);

    return {
        frame = Frame,
        textHost = Frame3,
        text = {
            color = u89.text,
            stroke = u89.stroke,
            strokeTransparency = u89.strokeT
        }
    };
end;

local function hearthBubble(p118: userdata, p119: boolean) -- Line: 740
    -- upvalues: AssetImages (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "BubbleFrame";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p118;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.BorderSizePixel = 0;
    Frame2.Position = UDim2.fromOffset(3, 3);
    Frame2.Size = UDim2.new(1, -6, 1, -6);
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 5);
    UICorner.Parent = Frame2;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;

    if p119 then
        UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(82, 34, 28)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(54, 22, 20)), ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 16, 14)) });
    else
        UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(56, 30, 22)), ColorSequenceKeypoint.new(0.6, Color3.fromRGB(36, 20, 16)), ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 14, 12)) });
    end;

    UIGradient.Parent = Frame2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Border";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = AssetImages.Get(p119 and "bubble_gilded_frame.png" or "bubble_ember_frame.png");
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(7, 7, 13, 13);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = Frame;
    local v120 = {};
    local v121 = {
        x = 0,
        ox = -3,
        y = 0,
        oy = -3,
        phase = 0
    };
    local v122;

    if p119 then
        v122 = Color3.fromRGB(255, 232, 130);
    else
        v122 = Color3.fromRGB(255, 168, 56);
    end;

    v121.col = v122;
    local v123 = {
        x = 1,
        ox = 1,
        y = 0,
        oy = -2,
        phase = 2
    };
    local v124;

    if p119 then
        v124 = Color3.fromRGB(255, 198, 72);
    else
        v124 = Color3.fromRGB(255, 118, 42);
    end;

    v123.col = v124;
    local v125 = {
        x = 0,
        ox = -2,
        y = 1,
        oy = 1,
        phase = 4
    };
    local v126;

    if p119 then
        v126 = Color3.fromRGB(255, 212, 92);
    else
        v126 = Color3.fromRGB(255, 142, 48);
    end;

    v125.col = v126;
    local v127 = {
        x = 1,
        ox = 2,
        y = 1,
        oy = -1,
        phase = 1
    };
    local v128;

    if p119 then
        v128 = Color3.fromRGB(255, 242, 170);
    else
        v128 = Color3.fromRGB(255, 196, 86);
    end;

    v127.col = v128;
    v120[1], v120[2], v120[3], v120[4] = v121, v123, v125, v127;
    local u129 = {};

    for i, v in ipairs(v120) do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Ember" .. i;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2.fromOffset(3, 3);
        Frame3.Position = UDim2.new(v.x, v.ox, v.y, v.oy);
        Frame3.BackgroundColor3 = v.col;
        Frame3.ZIndex = 5;
        Frame3.Parent = Frame;
        table.insert(u129, {
            dot = Frame3,
            baseY = v.oy,
            phase = v.phase
        });
    end;

    task.spawn(function() -- Line: 807
        -- upvalues: Frame (copy), u129 (copy)
        local GuiService = game:GetService("GuiService");
        local v130 = 0;

        while Frame.Parent do
            task.wait(0.24);

            if not Frame.Parent then
                break;
            end;

            if GuiService.ReducedMotionEnabled then
                for _, v in ipairs(u129) do
                    v.dot.Visible = true;
                end;
            else
                v130 = (v130 + 1) % 6;

                for _, v in ipairs(u129) do
                    local v131 = (v130 + v.phase) % 6;
                    v.dot.Visible = v131 < 4;
                    local Position = v.dot.Position;
                    v.dot.Position = UDim2.new(Position.X.Scale, Position.X.Offset, Position.Y.Scale, v.baseY - v131 % 3);
                end;
            end;
        end;
    end);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "TextHost";
    Frame3.BackgroundTransparency = 1;
    Frame3.Position = UDim2.fromOffset(9, 6);
    Frame3.Size = UDim2.new(1, -18, 1, -12);
    Frame3.ZIndex = 4;
    Frame3.Parent = Frame;
    local v132 = {
        frame = Frame,
        textHost = Frame3
    };
    local v133 = {
        strokeTransparency = 0.2
    };
    local v134;

    if p119 then
        v134 = Color3.fromRGB(255, 244, 206);
    else
        v134 = Color3.fromRGB(255, 236, 214);
    end;

    v133.color = v134;
    v133.stroke = Color3.fromRGB(32, 14, 10);
    v132.text = v133;

    return v132;
end;

function u1.Build(p135: string, p136: userdata) -- Line: 847
    -- upvalues: firefly (copy), winter (copy), haunted (copy), hearthBubble (copy), u86 (copy), retro (copy), classic (copy)
    if p135 == "firefly" then
        return firefly(p136);
    end;

    if p135 == "winter" then
        return winter(p136);
    end;

    if p135 == "haunted" then
        return haunted(p136);
    end;

    if p135 == "ember_hearth" then
        return hearthBubble(p136, false);
    end;

    if p135 == "gilded_harvest" then
        return hearthBubble(p136, true);
    end;

    local v137 = u86[p135];

    if v137 then
        return retro(p136, v137);
    end;

    return classic(p136);
end;

return u1;