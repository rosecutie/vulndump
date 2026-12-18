-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local ItemTint = require(script_Parent.ItemTint);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PetSprites = require(script_Parent.PetSprites);
local PetStats = require(script_Parent.PetStats);
local u1 = {
    FONT = InventoryChrome.FONT,
    FONT_BODY = InventoryChrome.FONT_MEDIUM,
    WHITE = Color3.new(1, 1, 1),
    MUTED = Color3.fromRGB(190, 222, 234),
    DIM = Color3.fromRGB(130, 160, 174),
    FILL = Color3.fromRGB(30, 106, 138),
    CARD_FILL = Color3.fromRGB(42, 124, 156),
    WELL = Color3.fromRGB(18, 66, 88),
    BAR = Color3.fromRGB(96, 176, 206),
    BUTTON = Color3.fromRGB(71, 121, 146),
    GO = Color3.fromRGB(46, 138, 176),
    SHORT = Color3.fromRGB(255, 168, 156),
    UP = Color3.fromRGB(108, 232, 148),
    STAR = Color3.fromRGB(255, 216, 136),
    SHADE = Color3.fromRGB(10, 44, 60)
};
local u2 = AssetImages.Get("flytopian_pets.png");
local u3 = AssetImages.Get("pet_artifacts.png");
local u4 = AssetImages.Get("pet_icons.png");
local u5 = { "fire", "water", "earth", "air", "flare", "mender", "bulwark", "beacon", "hp", "atk", "def", "spd", "critRate", "critDmg", "elemDmg", "breakDmg", "effectHit", "effectRes", "energyRegen", "healBoost", "ice", "lightning", "nature", "quantum" };

function u1.Blank(p6: userdata, p7: string) -- Line: 52
    local Frame = Instance.new("Frame");
    Frame.Name = p7;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p6;

    return Frame;
end;

function u1.Solid(p8: userdata, p9: string, p10) -- Line: 61
    -- upvalues: u1 (copy)
    local v11 = u1.Blank(p8, p9);
    v11.BackgroundTransparency = 0;
    v11.BackgroundColor3 = p10;

    return v11;
end;

function u1.Label(p12: userdata, p13: string, p14: string, p15, p16: number, p17: boolean?) -- Line: 70
    -- upvalues: u1 (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p13;
    TextLabel.BackgroundTransparency = 1;
    local v18;

    if p17 then
        v18 = u1.FONT_BODY;
    else
        v18 = u1.FONT;
    end;

    TextLabel.FontFace = v18;
    TextLabel.Text = p14;
    TextLabel.TextColor3 = p15;
    TextLabel.TextSize = p16;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 5;
    TextLabel.Parent = p12;

    if not p17 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

function u1.Wrapped(p19: userdata, p20: string, p21: string, p22, p23: number) -- Line: 86
    -- upvalues: u1 (copy)
    local v24 = u1.Label(p19, p20, p21, p22, p23, true);
    v24.TextWrapped = true;
    v24.TextTruncate = Enum.TextTruncate.None;
    v24.TextYAlignment = Enum.TextYAlignment.Top;

    return v24;
end;

function u1.Box(p25: userdata, p26: string, p27, p28: boolean?) -- Line: 94
    -- upvalues: GameConsole (copy)
    local v29 = GameConsole.Box(p28 and "ImageButton" or "ImageLabel", p25, p26, p27, 0);
    v29.ZIndex = 3;
    local ChatFill = v29:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 3;
    end;

    if p28 then
        v29.Selectable = true;
        GameConsole.Pressable(v29);
    end;

    return v29;
end;

function u1.Button(p30: userdata, p31: string, p32: string, p33, p34: number) -- Line: 106
    -- upvalues: GameConsole (copy)
    local v35, v36 = GameConsole.PixelButton(p30, p31, p33);
    v35.Selectable = true;
    v35.ZIndex = 4;
    v36.ZIndex = 6;
    v36.Text = p32;
    v36.TextSize = p34;
    v36.TextTruncate = Enum.TextTruncate.AtEnd;

    return v35, v36;
end;

function u1.Icon(p37: userdata, p38: number, p39: number) -- Line: 117
    -- upvalues: u1 (copy), ItemAtlas (copy), ItemIcon (copy)
    local v40 = u1.Blank(p37, "Icon");
    v40.Size = UDim2.fromOffset(p39, p39);
    v40.ZIndex = 5;
    local v41 = ItemAtlas[p38];

    if v41 then
        ItemIcon.Draw(v40, v41, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(v40:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = math.max(0, child.ZIndex - 1) + 5;
        end;
    end;

    return v40;
end;

function u1.PetSprite(p42: userdata, p43: number, p44: number) -- Line: 131
    -- upvalues: PetSprites (copy), u1 (copy), AssetImages (copy), u2 (copy), ItemTint (copy)
    local v45 = PetSprites[p43];

    if not v45 or v45.legendary then
        return u1.Icon(p42, p43, p44), nil;
    end;

    local big = v45.big;
    local v46 = u1.Blank(p42, "Pet");
    v46.Size = UDim2.fromOffset(p44, p44);
    v46.ZIndex = 5;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Sprite";
    ImageLabel.BackgroundTransparency = 1;
    local v47;

    if big then
        v47 = AssetImages.Get(big.sheet);
    else
        v47 = u2;
    end;

    ImageLabel.Image = v47;
    local v48;

    if big then
        v48 = Vector2.new(big.idle.x, big.idle.y);
    else
        v48 = Vector2.new(v45.x, v45.y);
    end;

    ImageLabel.ImageRectOffset = v48;
    local v49 = big and (big.cellSize or 64) or 32;
    ImageLabel.ImageRectSize = Vector2.new(v49, v49);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = 6;

    if v45.rainbow then
        ItemTint.TrackRainbow(ImageLabel, 2);
    elseif v45.tint then
        ImageLabel.ImageColor3 = v45.tint;
    end;

    ImageLabel.Parent = v46;

    return v46, {
        label = ImageLabel,
        holder = v46,
        spec = v45,
        phase = p43 % 7 * 0.9
    };
end;

function u1.AnimatePets(p50: table) -- Line: 159
    -- upvalues: GuiService (copy)
    local os_clock_ret = os.clock();
    local v51 = not GuiService.ReducedMotionEnabled;

    for _, v in ipairs(p50) do
        local spec = v.spec;
        local big = spec.big;

        if big then
            local v52 = math.floor(os_clock_ret * 8 + v.phase) % big.idle.frames;
            v.label.ImageRectOffset = Vector2.new(big.idle.x + v52 * (big.cellSize or 64), big.idle.y);
        else
            local v53 = 0;
            local v54;

            if spec.flying then
                v54 = math.floor(os_clock_ret * 8 + v.phase) % 3;
            else
                v54 = spec.chew and (math.floor(os_clock_ret * 2 + v.phase) % 4 == 0 and 4 or 0) or v53;
            end;

            v.label.ImageRectOffset = Vector2.new(spec.x + v54 * 32, spec.y);

            if spec.flying and v51 then
                local v55 = math.sin(os_clock_ret * 3 + v.phase) * v.holder.AbsoluteSize.Y * 0.04;
                v.label.Position = UDim2.fromOffset(0, (math.round(v55)));
            end;
        end;
    end;
end;

function u1.IconRect(p56: string) -- Line: 187
    -- upvalues: u5 (copy), u4 (copy)
    local v57 = table.find(u5, p56) or table.find(u5, string.lower(p56));

    if v57 then
        return u4, Vector2.new((v57 - 1) % 8 * 16, (v57 - 1) // 8 * 16), Vector2.new(16, 16);
    end;

    return nil, nil, nil;
end;

function u1.ApplyIcon(p58: userdata, p59: string) -- Line: 193
    -- upvalues: u1 (copy)
    local v60, v61, v62 = u1.IconRect(p59);

    if not (v60 and (v61 and v62)) then
        return false;
    end;

    p58.Image = v60;
    p58.ImageRectOffset = v61;
    p58.ImageRectSize = v62;
    p58.ResampleMode = Enum.ResamplerMode.Pixelated;

    return true;
end;

function u1.PetIcon(p63: userdata, p64: string, p65: number) -- Line: 203
    -- upvalues: u1 (copy)
    local v66, v67, v68 = u1.IconRect(p64);

    if not (v66 and (v67 and v68)) then
        return nil;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = v66;
    ImageLabel.ImageRectOffset = v67;
    ImageLabel.ImageRectSize = v68;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p65, p65);
    ImageLabel.ZIndex = 6;
    ImageLabel.Parent = p63;

    return ImageLabel;
end;

function u1.ElementChip(p69: userdata, p70: string, p71: number) -- Line: 221
    -- upvalues: PetBattleConfig (copy), u1 (copy)
    local v72 = PetBattleConfig.ELEMENTS[p70];
    local v73;

    if v72 then
        v73 = v72.color;
    else
        v73 = u1.BAR;
    end;

    local v74 = u1.Solid(p69, "Element", v73);
    v74.ZIndex = 5;
    local math_max_ret = math.max(20, p71 + 6);
    v74.Size = UDim2.fromOffset(math.round(#p70 * p71 * 0.62 + 12) + 18, math_max_ret);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = v74;
    local v75 = u1.PetIcon(v74, p70, 16);
    local v76;

    if v72 then
        v76 = v72.ink;
    else
        v76 = u1.WHITE;
    end;

    local v77 = u1.Label(v74, "Text", p70, v76, p71, true);
    v77.ZIndex = 6;
    v77.TextXAlignment = Enum.TextXAlignment.Center;

    if v75 then
        v75.Position = UDim2.new(0, 4, 0.5, -8);
        v77.Position = UDim2.fromOffset(18, 0);
        v77.Size = UDim2.new(1, -18, 1, 0);

        return v74;
    end;

    v74.Size = UDim2.fromOffset(math.round(#p70 * p71 * 0.62 + 16), math_max_ret);
    v77.Position = UDim2.fromOffset(0, 0);
    v77.Size = UDim2.fromScale(1, 1);

    return v74;
end;

function u1.ArtifactSprite(p78: userdata, p79: table, p80: number) -- Line: 247
    -- upvalues: PetStats (copy), u3 (copy)
    local v81 = (table.find(PetStats.SET_ORDER, p79.setId) or 1) - 1;
    local v82 = (table.find(PetStats.SLOTS, p79.slot) or 1) - 1;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Artifact";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u3;
    ImageLabel.ImageRectOffset = Vector2.new(v82 * 32, v81 * 32);
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p80, p80);
    ImageLabel.ZIndex = 5;
    ImageLabel.Parent = p78;

    return ImageLabel;
end;

return u1;