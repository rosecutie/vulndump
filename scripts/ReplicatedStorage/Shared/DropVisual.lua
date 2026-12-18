-- Decompiled with Potassium's decompiler.

local GemDrops = require(script.Parent.GemDrops);
local InventoryConfig = require(script.Parent.InventoryConfig);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local ItemTint = require(script.Parent.ItemTint);
local u1 = {
    FRAME_PIXELS = 20,
    ICON_PIXELS = 16,
    SHADOW_OFFSET = Vector2.new(-4, 4)
};
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
local Color3_fromRGB_ret = Color3.fromRGB(4, 12, 20);

local function framed(p2: number) -- Line: 36
    -- upvalues: ItemAtlas (copy), GemDrops (copy)
    local v3 = ItemAtlas[p2];
    local v4;

    if p2 == GemDrops.ITEM_ID or (p2 == 611 or v3 == nil) then
        v4 = false;
    else
        v4 = v3.seed == nil;
    end;

    return v4;
end;

function u1.Pixels(p5: number) -- Line: 42
    -- upvalues: ItemAtlas (copy), GemDrops (copy), u1 (copy)
    local v6 = ItemAtlas[p5];
    local v7;

    if p5 == GemDrops.ITEM_ID or (p5 == 611 or v6 == nil) then
        v7 = false;
    else
        v7 = v6.seed == nil;
    end;

    if v7 then
        return u1.FRAME_PIXELS;
    end;

    return u1.ICON_PIXELS;
end;

local function iconArt(p8: number, p9: number) -- Line: 46
    -- upvalues: GemDrops (copy), ItemAtlas (copy)
    if p8 == GemDrops.ITEM_ID then
        return GemDrops.Art(p9);
    end;

    local v10 = ItemAtlas[p8];

    return p8 == 611 and v10 and {
        name = v10.name,
        sheet = v10.sheet,
        x = v10.x,
        y = v10.y,
        kind = v10.kind,
        rarity = v10.rarity
    } or v10;
end;

function u1.CountShown(p11: number, p12: number) -- Line: 57
    -- upvalues: GemDrops (copy)
    if p11 ~= GemDrops.ITEM_ID then
        return p12 > 1;
    end;

    local v13;

    if p12 > 1 then
        v13 = not GemDrops.IsPiece(p12);
    else
        v13 = false;
    end;

    return v13;
end;

local function centered(p14: userdata, p15: number) -- Line: 63
    p14.AnchorPoint = Vector2.new(0.5, 0.5);
    p14.Position = UDim2.fromScale(0.5, 0.5);
    p14.Size = UDim2.fromScale(p15, p15);
end;

local function drawIcon(p16: userdata, p17: number, p18: number, p19: number) -- Line: 70
    -- upvalues: u1 (copy), ItemIcon (copy), iconArt (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    local v20 = u1.ICON_PIXELS / p19;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromScale(v20, v20);
    ItemIcon.Draw(Frame, iconArt(p17, p18), UDim2.fromScale(1, 1), true, 1, false, "drop");
    local SeedOverlay = Frame:FindFirstChild("SeedOverlay");

    if SeedOverlay and SeedOverlay:IsA("ImageLabel") then
        SeedOverlay.ImageTransparency = 0.4;
    end;

    Frame.Parent = p16;

    return Frame;
end;

local function drawFrame(p21: userdata, p22: number) -- Line: 82
    -- upvalues: ItemAtlas (copy), InventoryConfig (copy), ItemIcon (copy), u1 (copy)
    local _, _, v23 = InventoryConfig.Category(ItemAtlas[p22]);
    local v24 = ItemIcon.Sprite(p21, "pickup_box.png", Vector2.new(v23 * u1.FRAME_PIXELS, 0), u1.FRAME_PIXELS, UDim2.fromScale(1, 1));
    v24.Name = "PickupFrame";
    v24.AnchorPoint = Vector2.new(0.5, 0.5);
    v24.Position = UDim2.fromScale(0.5, 0.5);
    v24.Size = UDim2.fromScale(1, 1);

    return v24;
end;

local function buildArt(p25: userdata, p26: number, p27: number) -- Line: 93
    -- upvalues: u1 (copy), drawIcon (copy), ItemAtlas (copy), GemDrops (copy), drawFrame (copy)
    local v28 = u1.Pixels(p26);
    local Frame = Instance.new("Frame");
    Frame.Name = "Art";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 1;
    drawIcon(Frame, p26, p27, v28).ZIndex = 2;
    local v29 = ItemAtlas[p26];
    local v30;

    if p26 == GemDrops.ITEM_ID or (p26 == 611 or v29 == nil) then
        v30 = false;
    else
        v30 = v29.seed == nil;
    end;

    if v30 then
        drawFrame(Frame, p26).ZIndex = 3;
    end;

    Frame.Parent = p25;
end;

function u1.ShadowLayers(p31: number, p32: number) -- Line: 109
    -- upvalues: ItemIcon (copy), iconArt (copy), u1 (copy), ItemAtlas (copy), GemDrops (copy), drawFrame (copy), ItemTint (copy)
    local Frame = Instance.new("Frame");
    ItemIcon.Draw(Frame, iconArt(p31, p32), UDim2.fromScale(1, 1), true, 1, true);
    local v33 = {};

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("ImageLabel") and (child.Name ~= "SeedOverlay" and child.Name ~= "ItemOverlay") then
            table.insert(v33, {
                image = child,
                pixels = u1.ICON_PIXELS
            });
        end;
    end;

    local v34 = ItemAtlas[p31];
    local v35;

    if p31 == GemDrops.ITEM_ID or (p31 == 611 or v34 == nil) then
        v35 = false;
    else
        v35 = v34.seed == nil;
    end;

    if v35 then
        local v36 = {
            image = drawFrame(Frame, p31),
            pixels = u1.FRAME_PIXELS
        };
        table.insert(v33, v36);
    end;

    for _, v in ipairs(v33) do
        ItemTint.ClearAnim(v.image, true);
        v.image.ImageColor3 = Color3.new(0, 0, 0);
        v.image.ImageTransparency = 0.4980392156862745;
        v.image.Parent = nil;
    end;

    Frame:Destroy();

    return v33;
end;

local function countLabel(p37: userdata, p38: string, p39: number, p40, p41: number, p42: number, p43: number, p44: number) -- Line: 129
    -- upvalues: Font_new_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p38;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AnchorPoint = Vector2.new(1, 0);
    TextLabel.Position = UDim2.fromScale((p42 + 7) / p39 + 0.5, p43 / p39 + 0.5);
    TextLabel.Size = UDim2.fromScale(2, 7.2 / p39);
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextScaled = true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextColor3 = p40;
    TextLabel.TextTransparency = p41;
    TextLabel.ZIndex = p44;
    TextLabel.Visible = false;
    TextLabel.Parent = p37;

    return TextLabel;
end;

function u1.Build(p45: userdata, p46: number, p47: number) -- Line: 150
    -- upvalues: u1 (copy), buildArt (copy), countLabel (copy), Color3_fromRGB_ret (copy)
    local v48 = u1.Pixels(p46);
    p45.ClipsDescendants = false;
    buildArt(p45, p46, p47);
    countLabel(p45, "StackCountShadow", v48, Color3_fromRGB_ret, 0.58, 1, 1, 2);
    countLabel(p45, "StackCount", v48, Color3.new(1, 1, 1), 0, 0, 0, 3);
    u1.SetCount(p45, p46, p47);
end;

function u1.SetCount(p49: userdata, p50: number, p51: number) -- Line: 161
    -- upvalues: GemDrops (copy), buildArt (copy)
    local v52;

    if p50 == GemDrops.ITEM_ID then
        if p51 > 1 then
            v52 = not GemDrops.IsPiece(p51);
        else
            v52 = false;
        end;
    else
        v52 = p51 > 1;
    end;

    for _, v in ipairs({ "StackCount", "StackCountShadow" }) do
        local v53 = p49:FindFirstChild(v);

        if v53 and v53:IsA("TextLabel") then
            v53.Text = tostring(p51);
            v53.Visible = v52;
        end;
    end;

    if p50 ~= GemDrops.ITEM_ID then
        return;
    end;

    local Art = p49:FindFirstChild("Art");
    local v54;

    if Art then
        v54 = Art:FindFirstChild("Icon");
    else
        v54 = Art;
    end;

    if v54 then
        v54 = v54:FindFirstChild("ItemIcon");
    end;

    local v55 = GemDrops.Art(p51);

    if v54 and (v54:IsA("ImageLabel") and math.floor(v54.ImageRectOffset.X) == v55.x) then
        return;
    end;

    if Art then
        Art:Destroy();
    end;

    buildArt(p49, p50, p51);
end;

return u1;