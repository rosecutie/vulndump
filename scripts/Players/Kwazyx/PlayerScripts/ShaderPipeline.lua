-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage.Shared;
local AssetImages = require(Shared.AssetImages);
local DropVisual = require(Shared.DropVisual);
local GemDrops = require(Shared.GemDrops);
local GraphicsSettings = require(Shared.GraphicsSettings);
local InventoryConfig = require(Shared.InventoryConfig);
local ItemAtlas = require(Shared.ItemAtlas);
local ItemIcon = require(Shared.ItemIcon);
local ItemTint = require(Shared.ItemTint);
local ShaderMaterials = require(Shared.ShaderMaterials);
local TileConfig = require(Shared.TileConfig);
local TileIndex = require(Shared.TileIndex);
local TileMath = require(Shared.TileMath);
local TileOpacityData = require(Shared.TileOpacityData);
local TileSprites = require(Shared.TileSprites);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;
local u1 = TILE_SIZE_Y / 32;
local World = TileConfig.World;
local MinX = World.MinX;
local u2 = World.MinX + World.Width - 1;
local MinY = World.MinY;
local u3 = World.MinY + World.Height - 1;
local SurfaceRow = World.SurfaceRow;
local u4 = false;
local u5 = nil;
local u6 = nil;
local u7 = {};
local u8 = nil;
local u9 = nil;
local u10 = {};
local u11 = {};
local u12 = {};
local u13 = {};
local u14 = {};
local u15 = 1;
local u16 = 0;
local u17 = 1;
local u18 = 0;
local u19 = -1;
local u20 = -1;
local u21 = true;
local u22 = 0;

local function makeAnchor(p23: string, p24: userdata) -- Line: 135
    -- upvalues: TILE_SIZE_X (copy), TILE_SIZE_Y (copy)
    local Part = Instance.new("Part");
    Part.Name = p23;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(TILE_SIZE_X, TILE_SIZE_Y, 0.02);
    Part.Parent = p24;

    return Part;
end;

local function makeSurfaceGui(p25: userdata, p26: string, p27, p28: number, p29: number) -- Line: 149
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = p26;
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = p27;
    SurfaceGui.LightInfluence = p28;
    SurfaceGui.Brightness = p29;
    SurfaceGui.ClipsDescendants = true;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = p25;

    return SurfaceGui;
end;

local function currentWeatherId() -- Line: 164
    -- upvalues: TileIndex (copy)
    local v30 = TileIndex.World();
    local v31;

    if v30 then
        v31 = v30:GetAttribute("WeatherId");
    else
        v31 = nil;
    end;

    return typeof(v31) ~= "number" and 0 or v31;
end;

local function isSolidForeground(p32) -- Line: 170
    -- upvalues: ItemAtlas (copy), TileConfig (copy), TileOpacityData (copy)
    if not (p32 and (p32.alive and p32.id)) then
        return false;
    end;

    local v33 = ItemAtlas[p32.id];

    if not v33 or v33.seed then
        return false;
    end;

    local v34 = v33.collisionType or 0;

    if v34 == TileConfig.CollisionType.SOLID or v34 == TileConfig.CollisionType.PLATFORM then
        return true;
    end;

    local v35 = TileOpacityData[p32.id];
    local v36;

    if v35 == nil then
        v36 = false;
    else
        v36 = v35 >= 2;
    end;

    return v36;
end;

local function setVerticalFade(p37: userdata, p38: number) -- Line: 184
    local math_clamp_ret = math.clamp(1 - p38, 0.15, 0.98);
    local math_clamp_ret2 = math.clamp(1 - p38 * 0.45, 0.35, 0.99);
    p37.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, math_clamp_ret),
        NumberSequenceKeypoint.new(0.42, math_clamp_ret2),
        NumberSequenceKeypoint.new(0.88, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
end;

local function buildAtmosphere() -- Line: 199
    -- upvalues: PlayerGui (copy), u6 (ref), u7 (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ShaderAtmosphere";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = -10;
    ScreenGui.Parent = PlayerGui;
    u6 = ScreenGui;
    table.clear(u7);
    local v39 = {
        {
            name = "Top",
            rot = 90,
            pos = UDim2.fromScale(0, 0),
            size = UDim2.fromScale(1, 0.1)
        },
        {
            name = "Bottom",
            rot = 270,
            pos = UDim2.fromScale(0, 0.89),
            size = UDim2.fromScale(1, 0.11)
        },
        {
            name = "Left",
            rot = 0,
            pos = UDim2.fromScale(0, 0),
            size = UDim2.fromScale(0.06, 1)
        },
        {
            name = "Right",
            rot = 180,
            pos = UDim2.fromScale(0.94, 0),
            size = UDim2.fromScale(0.06, 1)
        }
    };

    for _, v in ipairs(v39) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Vignette" .. v.name;
        Frame.Position = v.pos;
        Frame.Size = v.size;
        Frame.BorderSizePixel = 0;
        Frame.BackgroundColor3 = Color3.fromRGB(6, 10, 20);
        Frame.BackgroundTransparency = 0.9;
        Frame.Visible = false;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = v.rot;
        UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.6, 0.8), NumberSequenceKeypoint.new(1, 1) });
        UIGradient.Parent = Frame;
        Frame.Parent = ScreenGui;
        table.insert(u7, Frame);
    end;
end;

local function updateAtmosphere(p40) -- Line: 237
    -- upvalues: u7 (copy)
    local v41 = p40.vignetteAlpha > 0.01;
    local math_clamp_ret = math.clamp(1 - p40.vignetteAlpha, 0.72, 0.98);

    for _, v in ipairs(u7) do
        v.Visible = v41;

        if v41 then
            v.BackgroundColor3 = p40.vignetteColor;
            v.BackgroundTransparency = math_clamp_ret;
        end;
    end;
end;

local function getLightSlot(p42: number, p43: userdata) -- Line: 253
    -- upvalues: u10 (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy)
    local v44 = u10[p42];

    if v44 then
        return v44;
    end;

    local Part = Instance.new("Part");
    Part.Name = "ShaderLight";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(TILE_SIZE_X, TILE_SIZE_Y, 0.02);
    Part.Parent = p43;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    local PointLight = Instance.new("PointLight");
    PointLight.Shadows = false;
    PointLight.Enabled = false;
    PointLight.Parent = Part;
    local v45 = {
        baseBrightness = 1,
        pulse = nil,
        flicker = nil,
        used = false,
        part = Part,
        light = PointLight,
        seed = p42 * 1.73
    };
    u10[p42] = v45;

    return v45;
end;

local function getHaloSlot(p46: number, p47: userdata) -- Line: 267
    -- upvalues: u11 (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy)
    local v48 = u11[p46];

    if v48 then
        return v48;
    end;

    local Part = Instance.new("Part");
    Part.Name = "ShaderHalo";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(TILE_SIZE_X, TILE_SIZE_Y, 0.02);
    Part.Parent = p47;
    local Vector2_new_ret = Vector2.new(64, 64);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "HaloGui";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2_new_ret;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.Brightness = 1.95;
    SurfaceGui.ClipsDescendants = true;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = Part;
    local v49 = {};

    for i, v in ipairs({ 1, 0.8, 0.62, 0.44, 0.28 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Ring" .. i;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromScale(0.5, 0.5);
        Frame.Size = UDim2.fromScale(v, v);
        Frame.BorderSizePixel = 0;
        Frame.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame.BackgroundTransparency = 0.85;
        Frame.ZIndex = i;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(1, 0);
        UICorner.Parent = Frame;
        Frame.Parent = SurfaceGui;
        table.insert(v49, Frame);
    end;

    local v50 = {
        baseAlpha = 0.55,
        pulse = nil,
        flicker = nil,
        used = false,
        part = Part,
        gui = SurfaceGui,
        rings = v49,
        seed = p46 * 2.17
    };
    u11[p46] = v50;

    return v50;
end;

local function getSurfaceSlot(p51: number, p52: userdata) -- Line: 297
    -- upvalues: u12 (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy)
    local v53 = u12[p51];

    if v53 then
        return v53;
    end;

    local Part = Instance.new("Part");
    Part.Name = "ShaderSurface";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(TILE_SIZE_X, TILE_SIZE_Y, 0.02);
    Part.Parent = p52;
    local Vector2_new_ret = Vector2.new(32, 32);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "SurfaceFx";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2_new_ret;
    SurfaceGui.LightInfluence = 0.1;
    SurfaceGui.Brightness = 1.15;
    SurfaceGui.ClipsDescendants = true;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = Part;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "MirrorTile";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel.ZIndex = 1;
    ImageLabel.Visible = false;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(0.6, 0.72), NumberSequenceKeypoint.new(1, 1) });
    UIGradient.Parent = ImageLabel;
    ImageLabel.Parent = SurfaceGui;
    local Frame = Instance.new("Frame");
    Frame.Name = "SkySheen";
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 0.45);
    Frame.BackgroundColor3 = Color3.fromRGB(220, 245, 255);
    Frame.BackgroundTransparency = 0.65;
    Frame.ZIndex = 2;
    Frame.Visible = false;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Rotation = 90;
    UIGradient2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.45, 0.62), NumberSequenceKeypoint.new(1, 1) });
    UIGradient2.Parent = Frame;
    Frame.Parent = SurfaceGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "GlassSheen";
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.BackgroundColor3 = Color3.fromRGB(235, 250, 255);
    Frame2.BackgroundTransparency = 0.72;
    Frame2.ZIndex = 3;
    Frame2.Visible = false;
    local UIGradient3 = Instance.new("UIGradient");
    UIGradient3.Rotation = 38;
    UIGradient3.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.3, 0.88),
        NumberSequenceKeypoint.new(0.45, 0.25),
        NumberSequenceKeypoint.new(0.56, 0.88),
        NumberSequenceKeypoint.new(0.73, 0.6),
        NumberSequenceKeypoint.new(0.84, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient3.Parent = Frame2;
    Frame2.Parent = SurfaceGui;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "TopRim";
    Frame3.BorderSizePixel = 0;
    Frame3.Size = UDim2.new(1, 0, 0, 2);
    Frame3.BackgroundColor3 = Color3.fromRGB(228, 246, 255);
    Frame3.BackgroundTransparency = 0.34;
    Frame3.ZIndex = 4;
    Frame3.Visible = false;
    Frame3.Parent = SurfaceGui;
    local v54 = {
        used = false,
        part = Part,
        gui = SurfaceGui,
        mirror = ImageLabel,
        mirrorGrad = UIGradient,
        skySheen = Frame,
        skyGrad = UIGradient2,
        diagSheen = Frame2,
        topRim = Frame3
    };
    u12[p51] = v54;

    return v54;
end;

local function getDropReflectSlot(p55: number, p56: userdata) -- Line: 385
    -- upvalues: u14 (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy), setVerticalFade (copy)
    local v57 = u14[p55];

    if v57 then
        return v57;
    end;

    local Part = Instance.new("Part");
    Part.Name = "DropReflect";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(TILE_SIZE_X, TILE_SIZE_Y, 0.02);
    Part.Parent = p56;
    Part.Size = Vector3.new(TILE_SIZE_X * 0.95, TILE_SIZE_Y * 0.95, 0.02);
    local Vector2_new_ret = Vector2.new(40, 40);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "DropReflectGui";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2_new_ret;
    SurfaceGui.LightInfluence = 0.15;
    SurfaceGui.Brightness = 1;
    SurfaceGui.ClipsDescendants = true;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = Part;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Canvas";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.GroupTransparency = 0;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    setVerticalFade(UIGradient, 0.55);
    UIGradient.Parent = CanvasGroup;
    CanvasGroup.Parent = SurfaceGui;
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(22, 22);
    Frame.BackgroundTransparency = 1;
    Frame.Parent = CanvasGroup;
    local v58 = {
        itemId = -1,
        count = -1,
        used = false,
        part = Part,
        gui = SurfaceGui,
        canvas = CanvasGroup,
        grad = UIGradient,
        iconHolder = Frame
    };
    u14[p55] = v58;

    return v58;
end;

local function flipImageVertically(p59: userdata) -- Line: 422
    local ImageRectOffset = p59.ImageRectOffset;
    local ImageRectSize = p59.ImageRectSize;

    if ImageRectSize.Y > 0 then
        p59.ImageRectOffset = Vector2.new(ImageRectOffset.X, ImageRectOffset.Y + ImageRectSize.Y);
        p59.ImageRectSize = Vector2.new(ImageRectSize.X, -ImageRectSize.Y);
    end;

    p59.ResampleMode = Enum.ResamplerMode.Default;
end;

local function populateDropMirror(p60: table, p61: number, p62: number) -- Line: 432
    -- upvalues: DropVisual (copy), GemDrops (copy), ItemAtlas (copy), ItemIcon (copy), flipImageVertically (copy), InventoryConfig (copy)
    if p60.itemId == p61 and p60.count == p62 then
        return;
    end;

    p60.itemId = p61;
    p60.count = p62;
    p60.iconHolder:ClearAllChildren();
    local v63 = DropVisual.Pixels(p61);
    local v64;

    if p61 == GemDrops.ITEM_ID then
        v64 = GemDrops.Art(p62);
    else
        v64 = ItemAtlas[p61];
    end;

    if not v64 then
        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Art";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    local v65 = DropVisual.ICON_PIXELS / v63;
    Frame.Size = UDim2.fromScale(v65, v65);
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 1;
    ItemIcon.Draw(Frame, v64, UDim2.fromScale(1, 1), true);

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("ImageLabel") then
            flipImageVertically(child);
        end;
    end;

    Frame.Parent = p60.iconHolder;
    local v66 = ItemAtlas[p61];

    if p61 ~= GemDrops.ITEM_ID and (p61 ~= 611 and (v66 and not v66.seed)) then
        local _, _, v67 = InventoryConfig.Category(v66);
        local v68 = ItemIcon.Sprite(p60.iconHolder, "pickup_box.png", Vector2.new(v67 * DropVisual.FRAME_PIXELS, 0), DropVisual.FRAME_PIXELS, UDim2.fromScale(1, 1));
        v68.AnchorPoint = Vector2.new(0.5, 0.5);
        v68.Position = UDim2.fromScale(0.5, 0.5);
        v68.ZIndex = 2;
        flipImageVertically(v68);
    end;
end;

local function findReflectiveBelow(p69: number, p70: number, p71: boolean, p72: number) -- Line: 478
    -- upvalues: TileIndex (copy), ShaderMaterials (copy), isSolidForeground (copy)
    for i = 0, p72 do
        local v73 = p70 - i;
        local v74 = TileIndex.At("Water", p69, v73);

        if v74 and v74.alive then
            return v73, ShaderMaterials.SurfaceFor(v74.id, true, false, p71), true;
        end;

        local v75 = TileIndex.At("Foreground", p69, v73);
        local v76;

        if v75 and (v75.alive and v75.id) then
            local v77 = isSolidForeground(v75);
            local v78 = ShaderMaterials.SurfaceFor(v75.id, false, v77, p71);

            if v78 then
                return v73, v78, false;
            end;

            v76 = i;
        else
            v76 = i;
        end;
    end;

    return nil, nil, false;
end;

local function scanVisibleCells(p79: any, p80: number, p81: number, p82: number, p83: number, p84: number, p85: number, p86: any) -- Line: 497
    -- upvalues: u5 (ref), TileIndex (copy), ShaderMaterials (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy), isSolidForeground (copy), ItemAtlas (copy), getSurfaceSlot (copy), TileSprites (copy), AssetImages (copy), ItemTint (copy), setVerticalFade (copy), u12 (copy), getLightSlot (copy), u10 (copy), getHaloSlot (copy), u11 (copy)
    local v87 = u5;

    if not v87 then
        return;
    end;

    local planeZ = p79.planeZ;
    local v88 = 0;
    local v89 = {};

    for i = p80, p81 do
        local v90 = i;

        for i2 = p82, p83 do
            local v91 = TileIndex.At("Foreground", v90, i2);
            local v92 = TileIndex.At("Background", v90, i2);
            local v93 = TileIndex.At("Water", v90, i2);
            local v94;

            if v91 == nil then
                v94 = false;
            else
                v94 = v91.alive and v91.id ~= nil;
            end;

            local v95;

            if v92 == nil then
                v95 = false;
            else
                v95 = v92.alive and v92.id ~= nil;
            end;

            local v96;

            if v93 == nil then
                v96 = false;
            else
                v96 = v93.alive;
            end;

            local v97;

            if v94 then
                local v98 = ShaderMaterials.Emissive(v91.id);
                v97 = not v98 and v91:GetAttribute("HasFire") == true and {
                    range = 13,
                    brightness = 1.85,
                    glowAlpha = 0.5,
                    glowScale = 2.3,
                    flicker = true,
                    color = Color3.fromRGB(255, 140, 42)
                } or v98;
            else
                v97 = nil;
            end;

            if not v97 and v95 then
                v97 = ShaderMaterials.Emissive(v92.id);
            end;

            if v97 then
                local v99 = v90 * TILE_SIZE_X - p84;
                local v100 = i2 * TILE_SIZE_Y - p85;
                table.insert(v89, {
                    x = v90,
                    y = i2,
                    distSq = v99 * v99 + v100 * v100,
                    spec = v97
                });
            end;

            local v101;

            if v88 < 220 then
                local v102 = isSolidForeground(v91);
                local v103 = TileIndex.At("Foreground", v90, i2 + 1);
                local v104 = isSolidForeground(v103);
                local v105 = TileIndex.At("Water", v90, i2 + 1);
                local v106 = not v104;

                if v106 then
                    if v105 then
                        v105 = v105.alive;
                    end;

                    v106 = not v105;
                end;

                local v107 = nil;
                local v108 = false;

                if v96 then
                    local v109;

                    if v93 then
                        v109 = v93.id;
                    else
                        v109 = nil;
                    end;

                    v107 = ShaderMaterials.SurfaceFor(v109, true, false, p86.wet);
                    v108 = true;
                elseif v94 then
                    local v110 = ShaderMaterials.TileSurface(v91.id);

                    if v110 then
                        v107 = v110;
                    elseif v102 and v106 then
                        v107 = ShaderMaterials.SurfaceFor(v91.id, false, true, p86.wet);
                    end;
                end;

                if v107 then
                    if not (v103 and (v103.alive and v103.id)) then
                        v103 = nil;
                    end;

                    local v111;

                    if v103 and v103.id then
                        v111 = ItemAtlas[v103.id];
                    else
                        v111 = nil;
                    end;

                    local v112;

                    if v103 and v103.id then
                        v112 = ShaderMaterials.Emissive(v103.id) ~= nil;
                    else
                        v112 = false;
                    end;

                    local v113;

                    if v111 == nil then
                        v113 = false;
                    else
                        v113 = not v111.seed and (v108 or (v107.sheen or p86.wet or (not v104 or v112)));
                    end;

                    local v114;

                    if v106 then
                        v114 = v108 or (v107.sheen or p86.wet);
                    else
                        v114 = v106;
                    end;

                    local sheen = v107.sheen;

                    if v113 or (v114 or sheen) then
                        v88 = v88 + 1;
                        local v115 = getSurfaceSlot(v88, v87);
                        v115.used = true;
                        v115.part.Position = Vector3.new(v90 * TILE_SIZE_X, i2 * TILE_SIZE_Y, planeZ + (v108 and 0.172 or 0.068) - 0.01);
                        v115.gui.Enabled = true;

                        if v113 and (v111 and v103) then
                            local v116 = TileSprites.Get(v103);
                            local v117 = nil;

                            if v116 then
                                if not v116:IsA("ImageLabel") then
                                    v116 = v116:FindFirstChild("ImageLabel");

                                    if v116 then
                                        if not v116:IsA("ImageLabel") then
                                            v116 = v117;
                                        end;
                                    else
                                        v116 = v117;
                                    end;
                                end;
                            else
                                v116 = v117;
                            end;

                            v115.mirror.Visible = true;

                            if v116 and v116.Image ~= "" then
                                v115.mirror.Image = v116.Image;
                                local ImageRectOffset = v116.ImageRectOffset;
                                local ImageRectSize = v116.ImageRectSize;

                                if ImageRectSize.Y == 0 then
                                    v115.mirror.Rotation = 180;
                                    v115.mirror.ImageRectOffset = ImageRectOffset;
                                    v115.mirror.ImageRectSize = ImageRectSize;
                                else
                                    v115.mirror.Rotation = 0;
                                    v115.mirror.ImageRectOffset = Vector2.new(ImageRectOffset.X, ImageRectOffset.Y + ImageRectSize.Y);
                                    v115.mirror.ImageRectSize = Vector2.new(ImageRectSize.X, -ImageRectSize.Y);
                                end;

                                v115.mirror.ImageColor3 = v116.ImageColor3:Lerp(v107.tint, 0.25);
                            else
                                v115.mirror.Rotation = 0;
                                v115.mirror.Image = AssetImages.Get(v111.sheet);
                                v115.mirror.ImageRectOffset = Vector2.new(v111.x, v111.y + 32);
                                v115.mirror.ImageRectSize = Vector2.new(32, -32);
                                local v118 = ItemTint.Resolve(v111, "tile");

                                if v118 and (v118.rainbow or v118.base) then
                                    local v119;

                                    if v118.rainbow then
                                        v119 = ItemTint.RainbowColor(os.clock(), 1, v103.x, v103.y);
                                    else
                                        v119 = v118.base;
                                    end;

                                    v115.mirror.ImageColor3 = v119:Lerp(v107.tint, 0.25);
                                else
                                    v115.mirror.ImageColor3 = v107.tint:Lerp(Color3.new(1, 1, 1), 0.3);
                                end;
                            end;

                            local math_clamp_ret = math.clamp(v107.reflectivity * 0.72, 0.22, 0.62);
                            v115.mirror.ImageTransparency = 0;
                            setVerticalFade(v115.mirrorGrad, math_clamp_ret);
                        else
                            v115.mirror.Visible = false;
                        end;

                        if v114 then
                            v115.skySheen.Visible = true;
                            local skySheen = v115.skySheen;
                            local v120;

                            if v108 or v107.sheen then
                                v120 = Color3.fromRGB(230, 248, 255):Lerp(v107.tint, 0.35);
                            else
                                v120 = p86.skyReflectColor;
                            end;

                            skySheen.BackgroundColor3 = v120;
                            v115.skySheen.BackgroundTransparency = math.clamp(1 - ((v108 or v107.sheen) and 0.48 or (p86.wet and 0.26 or 0.12)), 0.45, 0.9);
                        else
                            v115.skySheen.Visible = false;
                        end;

                        v115.diagSheen.Visible = sheen;
                        v115.topRim.Visible = sheen and v106;

                        if v115.topRim.Visible then
                            v115.topRim.BackgroundColor3 = v107.tint:Lerp(Color3.new(1, 1, 1), 0.65);
                            v101 = i2;
                        else
                            v101 = i2;
                        end;
                    else
                        v101 = i2;
                    end;
                else
                    v101 = i2;
                end;
            else
                v101 = i2;
            end;
        end;
    end;

    for i = v88 + 1, #u12 do
        local v121 = u12[i];
        local v122;

        if v121.used then
            v121.used = false;
            v121.gui.Enabled = false;
            v122 = i;
        else
            v122 = i;
        end;
    end;

    table.sort(v89, function(p123, p124) -- Line: 668
        return p123.distSq < p124.distSq;
    end);
    local math_min_ret = math.min(#v89, 26);

    for i = 1, math_min_ret do
        local v125 = v89[i];
        local spec = v125.spec;
        local v126 = i;
        local v127 = 0;

        for i2 = 1, math_min_ret do
            local v128;

            if i2 == v126 then
                v128 = i2;
            else
                local v129 = v89[i2];
                local v130 = v125.x - v129.x;
                local v131 = v125.y - v129.y;

                if v130 * v130 + v131 * v131 <= 5 then
                    v127 = v127 + 1;
                    v128 = i2;
                else
                    v128 = i2;
                end;
            end;
        end;

        local v132 = spec.brightness / (v127 * 0.52 + 1);
        local v133 = getLightSlot(v126, v87);
        v133.used = true;
        v133.part.Position = Vector3.new(v125.x * TILE_SIZE_X, v125.y * TILE_SIZE_Y, planeZ + 2.6);
        v133.light.Color = spec.color;
        v133.light.Range = spec.range;
        v133.light.Brightness = v132;
        v133.light.Enabled = true;
        v133.baseBrightness = v132;
        v133.pulse = spec.pulse;
        v133.flicker = spec.flicker;
    end;

    for i = math_min_ret + 1, #u10 do
        local v134 = u10[i];
        local v135;

        if v134.used then
            v134.used = false;
            v134.light.Enabled = false;
            v135 = i;
        else
            v135 = i;
        end;
    end;

    local math_min_ret2 = math.min(#v89, 44);

    for i = 1, math_min_ret2 do
        local v136 = v89[i];
        local spec = v136.spec;
        local v137 = i;
        local v138 = 0;

        for i2 = 1, math_min_ret2 do
            local v139;

            if i2 == v137 then
                v139 = i2;
            else
                local v140 = v89[i2];
                local v141 = v136.x - v140.x;
                local v142 = v136.y - v140.y;

                if v141 * v141 + v142 * v142 <= 2 then
                    v138 = v138 + 1;
                    v139 = i2;
                else
                    v139 = i2;
                end;
            end;
        end;

        local v143 = getHaloSlot(v137, v87);
        v143.used = true;
        local v144 = TILE_SIZE_X * spec.glowScale;
        v143.part.Size = Vector3.new(v144, v144, 0.02);
        v143.part.Position = Vector3.new(v136.x * TILE_SIZE_X, v136.y * TILE_SIZE_Y, planeZ + 0.036 - 0.01);
        v143.baseAlpha = math.clamp(spec.glowAlpha + v138 * 0.045, 0.72, 0.94);
        v143.pulse = spec.pulse;
        v143.flicker = spec.flicker;
        local v145 = spec.color:Lerp(Color3.new(1, 1, 1), 0.16);
        v143.rings[1].BackgroundColor3 = spec.color;
        v143.rings[2].BackgroundColor3 = spec.color;
        v143.rings[3].BackgroundColor3 = spec.color;
        v143.rings[4].BackgroundColor3 = v145;
        v143.rings[5].BackgroundColor3 = v145;
        v143.rings[1].BackgroundTransparency = math.clamp(v143.baseAlpha + 0.22, 0.92, 0.99);
        v143.rings[2].BackgroundTransparency = math.clamp(v143.baseAlpha + 0.16, 0.88, 0.98);
        v143.rings[3].BackgroundTransparency = math.clamp(v143.baseAlpha + 0.1, 0.82, 0.97);
        v143.rings[4].BackgroundTransparency = math.clamp(v143.baseAlpha + 0.05, 0.77, 0.96);
        v143.rings[5].BackgroundTransparency = v143.baseAlpha;
        v143.gui.Enabled = true;
    end;

    for i = math_min_ret2 + 1, #u11 do
        local v146 = u11[i];
        local v147;

        if v146.used then
            v146.used = false;
            v146.gui.Enabled = false;
            v147 = i;
        else
            v147 = i;
        end;
    end;
end;

local function getAvatarReflect(p148: userdata, p149: userdata) -- Line: 748
    -- upvalues: u13 (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy), setVerticalFade (copy)
    local v150 = u13[p148];

    if v150 then
        return v150;
    end;

    local v151 = "AvatarReflect_" .. p148.Name;
    local Part = Instance.new("Part");
    Part.Name = v151;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(TILE_SIZE_X, TILE_SIZE_Y, 0.02);
    Part.Parent = p149;
    Part.Size = Vector3.new(TILE_SIZE_X * 3, TILE_SIZE_Y * 1.6, 0.02);
    local Vector2_new_ret = Vector2.new(128, 84);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "AvatarReflectGui";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2_new_ret;
    SurfaceGui.LightInfluence = 0.15;
    SurfaceGui.Brightness = 1;
    SurfaceGui.ClipsDescendants = true;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = Part;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Mirror";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.GroupTransparency = 0;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    setVerticalFade(UIGradient, 0.45);
    UIGradient.Parent = CanvasGroup;
    CanvasGroup.Parent = SurfaceGui;
    local v152 = {
        part = Part,
        gui = SurfaceGui,
        canvas = CanvasGroup,
        grad = UIGradient,
        labels = {}
    };
    u13[p148] = v152;

    return v152;
end;

local function updateAvatarReflections(p153: any, p154: number, p155: number, p156: number, p157: number, p158: any, p159: number) -- Line: 770
    -- upvalues: u5 (ref), Players (copy), TileMath (copy), u1 (copy), TILE_SIZE_Y (copy), findReflectiveBelow (copy), getAvatarReflect (copy), TILE_SIZE_X (copy), setVerticalFade (copy), u13 (copy)
    local v160 = u5;

    if not v160 then
        return;
    end;

    local planeZ = p153.planeZ;
    local v161 = {};

    for _, v in ipairs(Players:GetPlayers()) do
        local Character = v.Character;

        if Character and Character:GetAttribute("WorldName") == p153.Name then
            local TopianVisualRoot = Character:FindFirstChild("TopianVisualRoot");

            if TopianVisualRoot and TopianVisualRoot:IsA("BasePart") then
                local TopianRig = TopianVisualRoot:FindFirstChild("TopianRig");

                if TopianRig and (TopianRig:IsA("BillboardGui") and TopianRig.Enabled) then
                    local Position = TopianVisualRoot.Position;
                    local v162, v163 = TileMath.WorldToGrid(Position);

                    if v162 >= p154 - 1 and (p155 + 1 >= v162 and (v163 >= p156 - 1 and p157 + 2 >= v163)) then
                        local v164 = Position.Y - 15 * u1;
                        local v165, v166, v167 = findReflectiveBelow(v162, math.floor(v164 / TILE_SIZE_Y + 0.5), p158.wet, 2);

                        if v165 and v166 then
                            local v168 = (v165 + 0.5) * TILE_SIZE_Y;
                            local v169 = v164 - v168;

                            if v169 >= -0.6 and TILE_SIZE_Y * 2 >= v169 then
                                v161[v] = true;
                                local v170 = getAvatarReflect(v, v160);
                                local v171 = math.max(0, v169) / (TILE_SIZE_Y * 2);
                                local v172 = 1 - math.clamp(v171, 0, 1);
                                local math_clamp_ret = math.clamp(v166.reflectivity * 0.92 * v172, 0, 0.72);

                                if math_clamp_ret < 0.05 then
                                    v170.gui.Enabled = false;
                                else
                                    local Scale = TopianRig.Size.X.Scale;

                                    if Scale <= 0 then
                                        v170.gui.Enabled = false;
                                    else
                                        local v173 = TILE_SIZE_X * 3;
                                        local v174 = TILE_SIZE_Y * 1.65;
                                        local v175 = not v166.wave and 0 or math.sin(p159 * 4.5 + Position.X * 1.4) * 0.05;
                                        v170.part.Size = Vector3.new(v173, v174, 0.02);
                                        v170.part.Position = Vector3.new(Position.X + v175, v168 - v174 * 0.5, planeZ + (v167 and 0.176 or 0.098) - 0.01);
                                        v170.canvas.GroupTransparency = 0;
                                        v170.canvas.GroupColor3 = v166.tint:Lerp(Color3.new(1, 1, 1), 0.45);
                                        setVerticalFade(v170.grad, math_clamp_ret);
                                        local StudsOffsetWorldSpace = TopianRig.StudsOffsetWorldSpace;
                                        local v176 = Position.X + StudsOffsetWorldSpace.X;
                                        local v177 = Position.Y + StudsOffsetWorldSpace.Y;
                                        local v178 = {};

                                        for _, child in ipairs(TopianRig:GetChildren()) do
                                            if child:IsA("ImageLabel") and (child.Visible and child.Image ~= "") then
                                                local Name = child.Name;
                                                v178[Name] = true;
                                                local v179 = v170.labels[Name];

                                                if not v179 then
                                                    v179 = Instance.new("ImageLabel");
                                                    v179.Name = Name;
                                                    v179.BackgroundTransparency = 1;
                                                    v179.ResampleMode = Enum.ResamplerMode.Default;
                                                    v179.Parent = v170.canvas;
                                                    v170.labels[Name] = v179;
                                                end;

                                                local v180 = child.Size.X.Scale * Scale;
                                                local v181 = child.Size.Y.Scale * Scale;
                                                local v182 = (v176 + (child.Position.X.Scale - child.AnchorPoint.X * child.Size.X.Scale - 0.5) * Scale + v180 * 0.5 - (Position.X + v175)) / v173 + 0.5;
                                                local v183 = (v168 - (2 * v168 - (v177 - ((child.Position.Y.Scale - child.AnchorPoint.Y * child.Size.Y.Scale - 0.5) * Scale + v181 * 0.5)))) / v174;
                                                v179.AnchorPoint = Vector2.new(0.5, 0.5);
                                                v179.Position = UDim2.fromScale(v182, v183);
                                                v179.Size = UDim2.fromScale(v180 / v173, v181 / v174);
                                                v179.Rotation = -child.Rotation;
                                                v179.ZIndex = child.ZIndex;
                                                v179.Image = child.Image;
                                                v179.ImageColor3 = child.ImageColor3;
                                                v179.ImageTransparency = child.ImageTransparency;
                                                local ImageRectOffset = child.ImageRectOffset;
                                                local ImageRectSize = child.ImageRectSize;
                                                v179.ImageRectOffset = Vector2.new(ImageRectOffset.X, ImageRectOffset.Y + ImageRectSize.Y);
                                                v179.ImageRectSize = Vector2.new(ImageRectSize.X, -ImageRectSize.Y);
                                                v179.Visible = true;
                                            end;
                                        end;

                                        for i, v2 in pairs(v170.labels) do
                                            if not v178[i] and v2.Visible then
                                                v2.Visible = false;
                                            end;
                                        end;

                                        v170.gui.Enabled = true;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    for i, v in pairs(u13) do
        if not v161[i] then
            if i.Parent then
                v.gui.Enabled = false;
            else
                v.part:Destroy();
                u13[i] = nil;
            end;
        end;
    end;
end;

local function updateDropReflections(p184: any, p185: number, p186: number, p187: number, p188: number, p189: any, p190: number) -- Line: 894
    -- upvalues: u5 (ref), GraphicsSettings (copy), u1 (copy), TileMath (copy), findReflectiveBelow (copy), TileIndex (copy), ShaderMaterials (copy), isSolidForeground (copy), TILE_SIZE_Y (copy), getDropReflectSlot (copy), populateDropMirror (copy), TILE_SIZE_X (copy), setVerticalFade (copy), u14 (copy)
    local v191 = u5;

    if not v191 then
        return;
    end;

    local planeZ = p184.planeZ;
    local v192;

    if GraphicsSettings.DropBob() then
        local v193 = (math.sin(p190 / 1.3 * 3.141592653589793 * 2) + 1) * 3 / 2;
        v192 = math.round(v193) * u1;
    else
        v192 = 0;
    end;

    local v194 = 0;

    for _, v in pairs(p184.piles) do
        if v194 >= 36 then
            break;
        end;

        if v.alive and v.kind ~= "magplant" then
            local Position = v.Position;
            local v195, v196 = TileMath.WorldToGrid(Position);

            if v195 >= p185 and (p186 >= v195 and (v196 >= p187 and p188 >= v196)) then
                local Attribute = v:GetAttribute("ItemId");

                if typeof(Attribute) == "number" then
                    local Attribute2 = v:GetAttribute("Count");
                    local v197 = (v.kind ~= "pile" or typeof(Attribute2) ~= "number") and 1 or Attribute2;
                    local v198, v199, v200 = findReflectiveBelow(v195, v196 - 1, p189.wet, 1);

                    if not (v198 and v199) then
                        local wet = p189.wet;

                        for i = 0, 0 do
                            v198 = v196 - i;
                            local v201 = TileIndex.At("Water", v195, v198);

                            if v201 and v201.alive then
                                v199 = ShaderMaterials.SurfaceFor(v201.id, true, false, wet);
                                v200 = true;
                                break;
                            end;

                            local v202 = TileIndex.At("Foreground", v195, v198);
                            local v203;

                            if v202 and (v202.alive and v202.id) then
                                local v204 = isSolidForeground(v202);
                                v199 = ShaderMaterials.SurfaceFor(v202.id, false, v204, wet);

                                if v199 then
                                    v200 = false;
                                    break;
                                end;

                                v203 = i;
                            else
                                v203 = i;
                            end;
                        end;

                        v198 = nil;
                        v199 = nil;
                        v200 = false;
                    end;

                    if v198 and v199 then
                        local v205 = (v198 + 0.5) * TILE_SIZE_Y;
                        local v206 = Position.Y - v192;
                        local v207 = v206 - v205;

                        if v207 >= -0.2 and (TILE_SIZE_Y * 1.45 >= v207 and (v200 or (v199.sheen or (p189.wet or TILE_SIZE_Y * 0.95 >= v207)))) then
                            v194 = v194 + 1;
                            local v208 = getDropReflectSlot(v194, v191);
                            v208.used = true;
                            populateDropMirror(v208, Attribute, v197);
                            local v209 = math.max(0, v207) / (TILE_SIZE_Y * 1.45);
                            local v210 = 1 - math.clamp(v209, 0, 1);
                            local math_clamp_ret = math.clamp(v199.reflectivity * 0.95 * v210, 0.14, 0.72);
                            local v211 = TILE_SIZE_Y * 0.95;
                            local v212 = not v199.wave and 0 or math.sin(p190 * 4.5 + Position.X * 2) * 0.04;
                            v208.part.Size = Vector3.new(TILE_SIZE_X * 0.95, v211, 0.02);
                            v208.part.Position = Vector3.new(Position.X + v212, v205 - v211 * 0.5, planeZ + (v200 and 0.177 or 0.106) - 0.01);
                            v208.iconHolder.Position = UDim2.fromScale(0.5, (v205 - (2 * v205 - v206)) / v211);
                            v208.canvas.GroupTransparency = 0;
                            v208.canvas.GroupColor3 = v199.tint:Lerp(Color3.new(1, 1, 1), 0.45);
                            setVerticalFade(v208.grad, math_clamp_ret);
                            v208.gui.Enabled = true;
                        end;
                    end;
                end;
            end;
        end;
    end;

    for i = v194 + 1, #u14 do
        local v213 = u14[i];
        local v214;

        if v213.used then
            v213.used = false;
            v213.gui.Enabled = false;
            v214 = i;
        else
            v214 = i;
        end;
    end;
end;

local u215 = false;

local function animateLights(p216: number, p217: any, p218: any) -- Line: 972
    -- upvalues: u10 (copy), u11 (copy), u8 (ref), u9 (ref), LocalPlayer (copy), TileMath (copy), SurfaceRow (copy)
    for i = 1, #u10 do
        local v219 = u10[i];
        local v220;

        if v219.used then
            if v219.flicker then
                local v221 = math.sin(p216 * 11.3 + v219.seed) * 0.14 * math.cos(p216 * 7.1 + v219.seed * 0.7) + 0.88;
                v219.light.Brightness = v219.baseBrightness * v221;
                v220 = i;
            elseif v219.pulse then
                local v222 = math.sin(p216 * v219.pulse * 3.141592653589793 * 2 + v219.seed) * 0.16 + 0.86;
                v219.light.Brightness = v219.baseBrightness * v222;
                v220 = i;
            else
                v220 = i;
            end;
        else
            v220 = i;
        end;
    end;

    for i = 1, #u11 do
        local v223 = u11[i];
        local v224;

        if v223.used then
            local v225 = 1;

            if v223.flicker then
                v225 = math.sin(p216 * 10.5 + v223.seed) * 0.12 + 0.9;
            elseif v223.pulse then
                v225 = math.sin(p216 * v223.pulse * 3.141592653589793 * 2 + v223.seed) * 0.14 + 0.88;
            end;

            if v225 == 1 then
                v224 = i;
            else
                local math_clamp_ret = math.clamp(v223.baseAlpha / v225, 0.68, 0.96);
                v223.rings[5].BackgroundTransparency = math_clamp_ret;
                v223.rings[4].BackgroundTransparency = math.clamp(math_clamp_ret + 0.05, 0.74, 0.97);
                v223.rings[3].BackgroundTransparency = math.clamp(math_clamp_ret + 0.1, 0.8, 0.98);
                v224 = i;
            end;
        else
            v224 = i;
        end;
    end;

    if u8 and u9 then
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("TopianVisualRoot") or Character:FindFirstChild("HumanoidRootPart");
        end;

        if Character and Character:IsA("BasePart") then
            local Position = Character.Position;
            local _, v226 = TileMath.WorldToGrid(Position);
            local v227 = v226 >= SurfaceRow - 1 and 1 or math.min(0.45, (SurfaceRow - v226) * 0.03) + 1;
            u8.Position = Vector3.new(Position.X, Position.Y + 0.2, p217.planeZ + 3.4);
            u9.Color = p218.playerLightColor;
            u9.Range = p218.playerLightRange * (v227 > 1 and 1.15 or 1);
            u9.Brightness = p218.playerLightBrightness * v227;
            u9.Enabled = true;

            return;
        end;

        u9.Enabled = false;
    end;
end;

local function onRenderStep() -- Line: 1020
    -- upvalues: u4 (ref), TileIndex (copy), u6 (ref), u9 (ref), ShaderMaterials (copy), TileMath (copy), MinX (copy), u2 (copy), MinY (copy), u3 (copy), u15 (ref), u16 (ref), u17 (ref), u18 (ref), u19 (ref), u20 (ref), u21 (ref), u22 (ref), scanVisibleCells (copy), animateLights (copy), updateAtmosphere (copy), updateAvatarReflections (copy), updateDropReflections (copy)
    if not u4 then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v228 = TileIndex.Current();

    if not (workspace_CurrentCamera and (v228 and workspace_CurrentCamera.ViewportSize.Y > 0)) then
        if u6 then
            u6.Enabled = false;
        end;

        if u9 then
            u9.Enabled = false;
        end;

        return;
    end;

    if u6 and not u6.Enabled then
        u6.Enabled = true;
    end;

    local os_clock_ret = os.clock();
    local v229 = TileIndex.World();
    local v230;

    if v229 then
        v230 = v229:GetAttribute("WeatherId");
    else
        v230 = nil;
    end;

    local v231 = typeof(v230) ~= "number" and 0 or v230;
    local v232 = ShaderMaterials.WeatherProfile(v231);
    local Position = workspace_CurrentCamera.CFrame.Position;
    local v233 = Position.Z - v228.planeZ;
    local math_rad_ret = math.rad(workspace_CurrentCamera.FieldOfView * 0.5);
    local v234 = v233 * math.tan(math_rad_ret);
    local math_max_ret = math.max(1, v234);
    local v235 = math_max_ret * workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y;
    local v236, v237 = TileMath.WorldToGrid(Position - Vector3.new(v235, math_max_ret, 0));
    local v238, v239 = TileMath.WorldToGrid(Position + Vector3.new(v235, math_max_ret, 0));
    local math_max_ret2 = math.max(v236 - 1, MinX);
    local math_min_ret = math.min(v238 + 1, u2);
    local math_max_ret3 = math.max(v237 - 1, MinY);
    local math_min_ret2 = math.min(v239 + 1, u3);

    if (math_max_ret2 ~= u15 or (math_min_ret ~= u16 or math_max_ret3 ~= u17)) and true or math_min_ret2 ~= u18 or (v231 ~= u19 and true or v228.id ~= u20 or u21 and os_clock_ret - u22 >= 0.08) then
        u15 = math_max_ret2;
        u16 = math_min_ret;
        u17 = math_max_ret3;
        u18 = math_min_ret2;
        u19 = v231;
        u20 = v228.id;
        u21 = false;
        u22 = os_clock_ret;
        scanVisibleCells(v228, math_max_ret2, math_min_ret, math_max_ret3, math_min_ret2, Position.X, Position.Y, v232);
    end;

    animateLights(os_clock_ret, v228, v232);
    updateAtmosphere(v232);
    updateAvatarReflections(v228, math_max_ret2, math_min_ret, math_max_ret3, math_min_ret2, v232, os_clock_ret);
    updateDropReflections(v228, math_max_ret2, math_min_ret, math_max_ret3, math_min_ret2, v232, os_clock_ret);
end;

local function teardown() -- Line: 1062
    -- upvalues: u4 (ref), u215 (ref), RunService (copy), u5 (ref), u6 (ref), u7 (copy), u10 (copy), u11 (copy), u12 (copy), u13 (copy), u14 (copy), u8 (ref), u9 (ref), u20 (ref), u19 (ref)
    u4 = false;

    if u215 then
        RunService:UnbindFromRenderStep("FireflyShaderPipeline");
        u215 = false;
    end;

    if u5 then
        u5:Destroy();
        u5 = nil;
    end;

    if u6 then
        u6:Destroy();
        u6 = nil;
    end;

    table.clear(u7);
    table.clear(u10);
    table.clear(u11);
    table.clear(u12);
    table.clear(u13);
    table.clear(u14);
    u8 = nil;
    u9 = nil;
    u20 = -1;
    u19 = -1;
end;

local function startup() -- Line: 1088
    -- upvalues: u4 (ref), u5 (ref), TILE_SIZE_X (copy), TILE_SIZE_Y (copy), u8 (ref), u9 (ref), buildAtmosphere (copy), u21 (ref), u20 (ref), u215 (ref), RunService (copy), onRenderStep (copy)
    if u4 then
        return;
    end;

    u4 = true;
    local Folder = Instance.new("Folder");
    Folder.Name = "FireflyShaders";
    Folder.Parent = workspace;
    u5 = Folder;
    local Part = Instance.new("Part");
    Part.Name = "PlayerShaderLight";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(TILE_SIZE_X, TILE_SIZE_Y, 0.02);
    Part.Parent = Folder;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    local PointLight = Instance.new("PointLight");
    PointLight.Shadows = false;
    PointLight.Enabled = false;
    PointLight.Parent = Part;
    u8 = Part;
    u9 = PointLight;
    buildAtmosphere();
    u21 = true;
    u20 = -1;

    if not u215 then
        RunService:BindToRenderStep("FireflyShaderPipeline", Enum.RenderPriority.Camera.Value + 4, onRenderStep);
        u215 = true;
    end;
end;

local function markDirty() -- Line: 1123
    -- upvalues: u4 (ref), u21 (ref)
    if u4 then
        u21 = true;
    end;
end;

local u240 = TileIndex.Added(markDirty);
local u241 = TileIndex.Removed(markDirty);
local u242 = TileIndex.Changed(markDirty);
local u243 = TileIndex.WorldChanged(function() -- Line: 1130
    -- upvalues: u20 (ref), u21 (ref)
    u20 = -1;
    u21 = true;
end);
local u244 = GraphicsSettings.Changed:Connect(function() -- Line: 1115, Name: syncState
    -- upvalues: GraphicsSettings (copy), startup (copy), teardown (copy)
    if GraphicsSettings.Shaders() then
        startup();

        return;
    end;

    teardown();
end);

if GraphicsSettings.Shaders() then
    startup();
else
    teardown();
end;

script.Destroying:Connect(function() -- Line: 1138
    -- upvalues: teardown (copy), u240 (copy), u241 (copy), u242 (copy), u243 (copy), u244 (copy)
    teardown();
    u240();
    u241();
    u242();
    u243();
    u244:Disconnect();
end);