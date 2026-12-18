-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local ItemAtlas = require(ReplicatedStorage.Shared.ItemAtlas);
local ItemIcon = require(ReplicatedStorage.Shared.ItemIcon);
local ItemTint = require(ReplicatedStorage.Shared.ItemTint);
local BountifulIds = require(ReplicatedStorage.Shared.BountifulIds);
local TileConfig = require(ReplicatedStorage.Shared.TileConfig);
local TileIndex = require(ReplicatedStorage.Shared.TileIndex);
local TileSprites = require(ReplicatedStorage.Shared.TileSprites);
local TileMath = require(ReplicatedStorage.Shared.TileMath);
local Fade = require(ReplicatedStorage.Shared.Fade);
local AssetImages = require(ReplicatedStorage.Shared.AssetImages);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local u1 = { { 6, 0 }, { 18, 0 }, { 0, 10 }, { 11, 10 }, { 22, 10 } };
local u2 = {};
local u3 = {};
local u4 = nil;

local function bloomOf(p5) -- Line: 48
    local Attribute = p5:GetAttribute("PlantedAt");
    local Attribute2 = p5:GetAttribute("GrowTime");

    if typeof(Attribute) ~= "number" or (typeof(Attribute2) ~= "number" or Attribute2 <= 0) then
        return 1;
    end;

    local v6 = (workspace:GetServerTimeNow() - Attribute) / Attribute2;

    return math.clamp(v6, 0, 1);
end;

local function clearFruit(p7: userdata) -- Line: 55
    local TreeFruit = p7:FindFirstChild("TreeFruit");

    if TreeFruit then
        TreeFruit:Destroy();
    end;
end;

local function drawFruit(p8: userdata, p9: any) -- Line: 60
    -- upvalues: ItemAtlas (copy), ItemTint (copy), u1 (copy), ItemIcon (copy)
    local TreeFruit = p8:FindFirstChild("TreeFruit");

    if TreeFruit then
        TreeFruit:Destroy();
    end;

    local Attribute = p9:GetAttribute("ItemId");
    local Attribute2 = p9:GetAttribute("Fruit");

    if typeof(Attribute) ~= "number" or (typeof(Attribute2) ~= "number" or Attribute2 <= 0) then
        return;
    end;

    local v10 = ItemAtlas[Attribute - 1];

    if not v10 then
        return;
    end;

    local v11 = v10.iconSheet or v10.sheet;
    local v12;

    if v10.iconOffset then
        v12 = Vector2.new(v10.x, v10.y) + v10.iconOffset;
    elseif v10.spreadType == 2 then
        v12 = Vector2.new(v10.x, v10.y) + Vector2.new(4, 1) * 32;
    else
        v12 = Vector2.new(v10.x, v10.y);
    end;

    local v13 = ItemTint.Resolve(v10, "drop");
    local Frame = Instance.new("Frame");
    Frame.Name = "TreeFruit";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 3;
    Frame.Parent = p8;

    for i = 1, math.min(Attribute2, #u1) do
        local v14 = u1[i];
        local v15 = ItemIcon.Sprite(Frame, v11, v12, 32, UDim2.fromOffset(10, 10));
        v15.Name = "Fruit" .. i;
        v15.Position = UDim2.fromOffset(v14[1], v14[2]);
        v15.ZIndex = 3;
        local v16;

        if v13 then
            if v13.rainbow then
                ItemTint.TrackRainbow(v15, v13.rainbowRate);
            elseif v13.base then
                v15.ImageColor3 = v13.base;
            end;

            if v13.hasOverlay then
                local v17 = ItemIcon.Sprite(Frame, v11, v12 + Vector2.new(32, 0), 32, UDim2.fromOffset(10, 10));
                v17.Name = "FruitOverlay" .. i;
                v17.Position = UDim2.fromOffset(v14[1], v14[2]);
                v17.ZIndex = 4;
                v17.ImageColor3 = v13.overlay or ItemTint.WHITE;
                v16 = i;
            else
                v16 = i;
            end;
        else
            v16 = i;
        end;
    end;
end;

local function update(p18: table) -- Line: 104
    -- upvalues: TileSprites (copy), bloomOf (copy), drawFruit (copy), u4 (ref)
    local tile = p18.tile;
    local v19 = TileSprites.Get(tile);
    local v20;

    if v19 then
        v20 = v19:FindFirstChild("Sprout");
    else
        v20 = v19;
    end;

    if not (v19 and (v20 and v20:IsA("Frame"))) then
        return;
    end;

    local v21 = bloomOf(tile);
    local v22 = v21 >= 1;
    local math_round_ret = math.round((v22 and 1 or v21 * 0.75 + 0.25) * 38);
    local math_max_ret = math.max(1, math_round_ret);

    if math_max_ret ~= p18.size then
        p18.size = math_max_ret;
        v20.AnchorPoint = Vector2.new(0.5, 1);
        v20.Position = UDim2.new(0.5, 1, 1, 0);
        v20.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
    end;

    if v22 ~= p18.ripe then
        p18.ripe = v22;

        if v22 then
            drawFruit(v19, tile);
        else
            local TreeFruit = v19:FindFirstChild("TreeFruit");

            if TreeFruit then
                TreeFruit:Destroy();
            end;
        end;

        u4(tile);
    end;
end;

local function isBountifulSoil(p23) -- Line: 127
    -- upvalues: BountifulIds (copy)
    local v24;

    if typeof(p23) == "number" then
        v24 = p23 == BountifulIds.FERTILE_SOIL and true or (BountifulIds.IsRoots(p23) or BountifulIds.IsMatureRoots(p23));
    else
        v24 = false;
    end;

    return v24;
end;

local function rootTint(p25: number?) -- Line: 132
    -- upvalues: ItemAtlas (copy)
    local v26;

    if p25 then
        v26 = ItemAtlas[p25];
    else
        v26 = nil;
    end;

    if v26 and v26.seed then
        return v26.seed.overlayColor;
    end;

    return Color3.new(1, 1, 1);
end;

local function rootOverlay(p27) -- Line: 137
    -- upvalues: BountifulIds (copy), ItemAtlas (copy), TileIndex (copy), TileConfig (copy), bloomOf (copy)
    local id = p27.id;

    if typeof(id) ~= "number" then
        return nil, nil;
    end;

    if BountifulIds.IsMatureRoots(id) then
        local v28 = 28;
        local v29 = BountifulIds.SeedOf(id);
        local v30;

        if v29 then
            v30 = ItemAtlas[v29];
        else
            v30 = nil;
        end;

        if v30 and v30.seed then
            return v28, v30.seed.overlayColor;
        end;

        return v28, Color3.new(1, 1, 1);
    end;

    if not BountifulIds.IsRoots(id) then
        if id == BountifulIds.FERTILE_SOIL then
            local v31 = TileIndex.At(TileConfig.Layers.FOREGROUND, p27.x, p27.y + 1);

            if v31 and (v31.alive and (typeof(v31.id) == "number" and (BountifulIds.IsSeed(v31.id) and bloomOf(v31) >= 1))) then
                local v32 = 24;
                local id2 = v31.id;
                local v33;

                if id2 then
                    v33 = ItemAtlas[id2];
                else
                    v33 = nil;
                end;

                if v33 and v33.seed then
                    return v32, v33.seed.overlayColor;
                end;

                return v32, Color3.new(1, 1, 1);
            end;
        end;

        return nil, nil;
    end;

    local Attribute = p27:GetAttribute("root_level");
    local v34;

    if typeof(Attribute) == "number" then
        local math_floor_ret = math.floor(Attribute);
        v34 = math.clamp(math_floor_ret, 0, 3);
    else
        v34 = 0;
    end;

    local v35 = BountifulIds.SeedOf(id);
    local v36 = TileIndex.At(TileConfig.Layers.FOREGROUND, p27.x, p27.y + 1);

    if not (v36 and (v36.alive and v36.id == v35)) then
        return v34 + 24, Color3.new(1, 1, 1);
    end;

    local v37 = bloomOf(v36) >= 1;
    local math_min_ret = math.min(v34 + 24 + (v37 and 1 or 0), 28);
    local v38;

    if v35 then
        v38 = ItemAtlas[v35];
    else
        v38 = nil;
    end;

    if v38 and v38.seed then
        return math_min_ret, v38.seed.overlayColor;
    end;

    return math_min_ret, Color3.new(1, 1, 1);
end;

local function updateRoot(p39) -- Line: 164
    -- upvalues: TileConfig (copy), BountifulIds (copy), u3 (copy), rootOverlay (copy), TileSprites (copy), ItemIcon (copy)
    if p39.alive and p39.layer == TileConfig.Layers.FOREGROUND then
        local id = p39.id;
        local v40;

        if typeof(id) == "number" then
            v40 = id == BountifulIds.FERTILE_SOIL and true or (BountifulIds.IsRoots(id) or BountifulIds.IsMatureRoots(id));
        else
            v40 = false;
        end;

        if v40 then
            local v41, v42 = rootOverlay(p39);

            if not v41 then
                if not u3[p39] then
                    return;
                end;

                u3[p39] = nil;
                local v43 = TileSprites.Get(p39);

                if v43 then
                    v43 = v43:FindFirstChild("BountifulRoot");
                end;

                if v43 then
                    v43:Destroy();
                end;

                return;
            end;

            local v44 = TileSprites.Get(p39);

            if not v44 then
                return;
            end;

            u3[p39] = true;
            local ImageLabel = v44:FindFirstChild("ImageLabel");
            local v45 = not (ImageLabel and ImageLabel:IsA("GuiObject")) and 3 or math.max(3, ImageLabel.ZIndex + 1);
            local Vector2_new_ret = Vector2.new(v41 * 32, 64);
            local BountifulRoot = v44:FindFirstChild("BountifulRoot");

            if BountifulRoot and BountifulRoot:IsA("ImageLabel") then
                BountifulRoot.ImageRectOffset = Vector2_new_ret + Vector2.new(0.1, 0.1);
                BountifulRoot.ImageRectSize = Vector2.new(31.8, 31.8);
            else
                if BountifulRoot then
                    BountifulRoot:Destroy();
                end;

                BountifulRoot = ItemIcon.Sprite(v44, "tiles_page14.png", Vector2_new_ret, 32, UDim2.fromScale(1, 1));
                BountifulRoot.Name = "BountifulRoot";
            end;

            BountifulRoot.ZIndex = v45;
            BountifulRoot.ImageColor3 = v42;

            return;
        end;
    end;

    u3[p39] = nil;
end;

u4 = function(p46) -- Line: 197
    -- upvalues: TileConfig (copy), TileIndex (copy), BountifulIds (copy), updateRoot (copy)
    if p46.layer ~= TileConfig.Layers.FOREGROUND then
        return;
    end;

    local v47 = TileIndex.At(TileConfig.Layers.FOREGROUND, p46.x, p46.y - 1);

    if v47 then
        local id = v47.id;
        local v48;

        if typeof(id) == "number" then
            v48 = id == BountifulIds.FERTILE_SOIL and true or (BountifulIds.IsRoots(id) or BountifulIds.IsMatureRoots(id));
        else
            v48 = false;
        end;

        if v48 then
            updateRoot(v47);
        end;
    end;
end;

local function track(p49) -- Line: 205
    -- upvalues: BountifulIds (copy), updateRoot (copy), TileConfig (copy), u4 (ref), u2 (copy), update (copy)
    local id = p49.id;
    local v50;

    if typeof(id) == "number" then
        v50 = id == BountifulIds.FERTILE_SOIL and true or (BountifulIds.IsRoots(id) or BountifulIds.IsMatureRoots(id));
    else
        v50 = false;
    end;

    if v50 then
        updateRoot(p49);
    elseif p49.layer == TileConfig.Layers.FOREGROUND and (typeof(p49.id) == "number" and BountifulIds.IsSeed(p49.id)) then
        u4(p49);
    end;

    if u2[p49] or p49:GetAttribute("PlantedAt") == nil then
        return;
    end;

    local v51 = {
        size = -1,
        ripe = false,
        tile = p49
    };
    u2[p49] = v51;
    update(v51);
end;

local function onChanged(p52: any, p53: string) -- Line: 217
    -- upvalues: updateRoot (copy), u2 (copy), update (copy), track (copy), u4 (ref)
    if p53 == "root_level" then
        updateRoot(p52);

        return;
    end;

    if p53 ~= "PlantedAt" and p53 ~= "GrowTime" then
        if p53 == "Fruit" then
            local v54 = u2[p52];

            if not v54 then
                return;
            end;

            v54.ripe = false;
            v54.size = -1;
            update(v54);
        end;

        return;
    end;

    local v55 = u2[p52];

    if v55 then
        v55.size = -1;
        v55.ripe = false;
        update(v55);
    else
        track(p52);
    end;

    u4(p52);
end;

local function follow(p56) -- Line: 245
    -- upvalues: u2 (copy), u3 (copy), TileIndex (copy), track (copy)
    table.clear(u2);
    table.clear(u3);

    if not p56 then
        return;
    end;

    TileIndex.ForEach(function(p57) -- Line: 249
        -- upvalues: track (ref)
        if p57.id then
            track(p57);
        end;
    end, p56);
end;

TileSprites.OnBuilt(function(p58) -- Line: 256
    -- upvalues: BountifulIds (copy), updateRoot (copy), u2 (copy), update (copy)
    local id = p58.id;
    local v59;

    if typeof(id) == "number" then
        v59 = id == BountifulIds.FERTILE_SOIL and true or (BountifulIds.IsRoots(id) or BountifulIds.IsMatureRoots(id));
    else
        v59 = false;
    end;

    if v59 then
        updateRoot(p58);
    end;

    local v60 = u2[p58];

    if not v60 then
        return;
    end;

    v60.size = -1;
    v60.ripe = false;
    update(v60);
end);
local v61 = TileIndex.Current();
table.clear(u2);
table.clear(u3);

if v61 then
    TileIndex.ForEach(function(p62) -- Line: 249
        -- upvalues: track (copy)
        if p62.id then
            track(p62);
        end;
    end, v61);
end;

TileIndex.WorldChanged(function(p63) -- Line: 268
    -- upvalues: u2 (copy), u3 (copy), TileIndex (copy), track (copy)
    table.clear(u2);
    table.clear(u3);

    if not p63 then
        return;
    end;

    TileIndex.ForEach(function(p64) -- Line: 249
        -- upvalues: track (ref)
        if p64.id then
            track(p64);
        end;
    end, p63);
end);
TileIndex.Added(track);
TileIndex.Removed(function(p65) -- Line: 272
    -- upvalues: u2 (copy), u3 (copy), u4 (ref)
    u2[p65] = nil;
    u3[p65] = nil;
    u4(p65);
end);
TileIndex.Changed(onChanged);
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "TreeBadge";
ScreenGui.DisplayOrder = 9;
ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
ScreenGui.ResetOnSpawn = false;
ScreenGui.Enabled = false;
ScreenGui.Parent = PlayerGui;
local ImageLabel = Instance.new("ImageLabel");
ImageLabel.Name = "Badge";
ImageLabel.AnchorPoint = Vector2.new(0.5, 1);
ImageLabel.AutomaticSize = Enum.AutomaticSize.XY;
ImageLabel.BackgroundTransparency = 1;
ImageLabel.Image = AssetImages.Get("gui_box.png");
ImageLabel.ImageRectSize = Vector2.new(30, 30);
ImageLabel.ScaleType = Enum.ScaleType.Slice;
ImageLabel.SliceCenter = Rect.new(8, 8, 21, 21);
ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel.ImageColor3 = Color3.new(0.8, 0.96, 0.55);
ImageLabel.Parent = ScreenGui;
local UIPadding = Instance.new("UIPadding");
UIPadding.PaddingLeft = UDim.new(0, 7);
UIPadding.PaddingTop = UDim.new(0, 8);
UIPadding.PaddingRight = UDim.new(0, 10);
UIPadding.PaddingBottom = UDim.new(0, 10);
UIPadding.Parent = ImageLabel;
local Frame = Instance.new("Frame");
Frame.Name = "Content";
Frame.AutomaticSize = Enum.AutomaticSize.XY;
Frame.BorderSizePixel = 0;
Frame.BackgroundColor3 = Color3.fromRGB(46, 100, 40);
Frame.Parent = ImageLabel;
local UIPadding2 = Instance.new("UIPadding");
UIPadding2.PaddingLeft = UDim.new(0, 8);
UIPadding2.PaddingRight = UDim.new(0, 8);
UIPadding2.PaddingTop = UDim.new(0, 1);
UIPadding2.PaddingBottom = UDim.new(0, 2);
UIPadding2.Parent = Frame;
local UIListLayout = Instance.new("UIListLayout");
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout.Parent = Frame;
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);

local function badgeLine(p66: string, p67, p68: number, p69: userdata) -- Line: 335
    -- upvalues: Frame (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p66;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.XY;
    TextLabel.FontFace = p69;
    TextLabel.TextColor3 = p67;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextSize = 20;
    TextLabel.LayoutOrder = p68;
    TextLabel.Parent = Frame;

    return TextLabel;
end;

local Color3_fromRGB_ret = Color3.fromRGB(255, 232, 92);
local TextLabel = Instance.new("TextLabel");
TextLabel.Name = "Title";
TextLabel.BackgroundTransparency = 1;
TextLabel.AutomaticSize = Enum.AutomaticSize.XY;
TextLabel.FontFace = Font_new_ret;
TextLabel.TextColor3 = Color3_fromRGB_ret;
TextLabel.TextStrokeTransparency = 1;
TextLabel.TextSize = 20;
TextLabel.LayoutOrder = 1;
TextLabel.Parent = Frame;
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);
local TextLabel2 = Instance.new("TextLabel");
TextLabel2.Name = "Status";
TextLabel2.BackgroundTransparency = 1;
TextLabel2.AutomaticSize = Enum.AutomaticSize.XY;
TextLabel2.FontFace = Font_new_ret2;
TextLabel2.TextColor3 = Color3_fromRGB_ret2;
TextLabel2.TextStrokeTransparency = 1;
TextLabel2.TextSize = 20;
TextLabel2.LayoutOrder = 2;
TextLabel2.Parent = Frame;
local u71 = Fade.new(ImageLabel, function(p70) -- Line: 350
    -- upvalues: ScreenGui (copy)
    ScreenGui.Enabled = p70;
end, true);
local u72 = nil;

local function treeName(p73: number) -- Line: 354
    -- upvalues: ItemAtlas (copy)
    local v74 = ItemAtlas[p73 - 1] or ItemAtlas[p73];

    return (not v74 and "Tree" or v74.name):gsub(" Seed$", "") .. " Tree";
end;

local function plural(p75: number, p76: string) -- Line: 360
    return string.format("%d %s%s", p75, p76, p75 == 1 and "" or "s");
end;

local function formatRemaining(p77: number) -- Line: 365
    -- upvalues: plural (copy)
    local math_ceil_ret = math.ceil(p77);
    local math_max_ret = math.max(0, math_ceil_ret);
    local v78 = math_max_ret // 86400;
    local v79 = math_max_ret % 86400 // 3600;
    local v80 = math_max_ret % 3600 // 60;
    local v81 = {};

    if v78 > 0 then
        table.insert(v81, plural(v78, "day"));
    end;

    if v78 > 0 or v79 > 0 then
        table.insert(v81, plural(v79, "hour"));
    end;

    if v78 > 0 or (v79 > 0 or v80 > 0) then
        table.insert(v81, plural(v80, "min"));
    end;

    table.insert(v81, plural(math_max_ret % 60, "sec"));

    return table.concat(v81, ", ");
end;

local function isProviderTile(p82) -- Line: 379
    local v83;

    if typeof(p82:GetAttribute("ProviderAt")) == "number" then
        v83 = typeof(p82:GetAttribute("ProviderTime")) == "number";
    else
        v83 = false;
    end;

    return v83;
end;

local function providerName(p84: number) -- Line: 384
    -- upvalues: ItemAtlas (copy)
    local v85 = ItemAtlas[p84];

    return not v85 and "Provider" or v85.name;
end;

local function timerTileUnderPlayer() -- Line: 389
    -- upvalues: LocalPlayer (copy), TileMath (copy), TileIndex (copy), TileConfig (copy), u2 (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if not Character then
        return nil;
    end;

    local v86, v87 = TileMath.WorldToGrid(Character.Position);
    local v88 = TileIndex.At(TileConfig.Layers.FOREGROUND, v86, v87);

    if not v88 then
        return nil;
    end;

    if not u2[v88] then
        local v89;

        if typeof(v88:GetAttribute("ProviderAt")) == "number" then
            v89 = typeof(v88:GetAttribute("ProviderTime")) == "number";
        else
            v89 = false;
        end;

        if not v89 then
            return nil;
        end;
    end;

    return v88;
end;

local u90 = nil;
local u91 = nil;
local u92 = -2;
RunService:BindToRenderStep("TreeBadge", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 405
    -- upvalues: timerTileUnderPlayer (copy), PlayerGui (copy), u72 (ref), u2 (copy), u71 (copy), TileConfig (copy), u90 (ref), u91 (ref), u92 (ref), TextLabel (copy), ItemAtlas (copy), TextLabel2 (copy), formatRemaining (copy), ImageLabel (copy)
    local v93 = timerTileUnderPlayer();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v94;

    if v93 == nil or workspace_CurrentCamera == nil then
        v94 = false;
    else
        v94 = not (PlayerGui:GetAttribute("DialogOpen") or PlayerGui:GetAttribute("WorldMenuOpen")) and PlayerGui:GetAttribute("PetBattleCamera") ~= true;
    end;

    if v94 then
        u72 = v93;
    end;

    local v95 = u72;
    local v96;

    if v95 == nil then
        v96 = false;
    else
        v96 = u2[v95] ~= nil;
    end;

    local v97;

    if v95 == nil then
        v97 = false;
    else
        v97 = not v96;

        if v97 then
            if typeof(v95:GetAttribute("ProviderAt")) == "number" then
                v97 = typeof(v95:GetAttribute("ProviderTime")) == "number";
            else
                v97 = false;
            end;
        end;
    end;

    if not (v95 and (v95.alive and (v96 or v97)) and workspace_CurrentCamera) then
        u71:Hide();

        return;
    end;

    local v98 = v95.Position + Vector3.new(0, TileConfig.TILE_SIZE_Y * 1.25, 0.6);
    local v99, v100 = workspace_CurrentCamera:WorldToViewportPoint(v98);

    if v94 and v100 then
        u71:Show();
    else
        u71:Hide();
    end;

    local Attribute = v95:GetAttribute("ItemId");
    local v101;

    if v96 then
        v101 = v95:GetAttribute("PlantedAt");
    else
        v101 = v95:GetAttribute("ProviderAt");
    end;

    local v102;

    if v96 then
        v102 = v95:GetAttribute("GrowTime");
    else
        v102 = v95:GetAttribute("ProviderTime");
    end;

    local v103 = (typeof(v101) ~= "number" or typeof(v102) ~= "number") and 0 or v101 + v102 - workspace:GetServerTimeNow();
    local v104 = v103 <= 0 and -1 or math.ceil(v103);

    if v95 ~= u90 or (Attribute ~= u91 or v104 ~= u92) then
        u90 = v95;
        u91 = Attribute;
        u92 = v104;
        local v105;

        if typeof(Attribute) == "number" then
            if v96 then
                local v106 = ItemAtlas[Attribute - 1] or ItemAtlas[Attribute];
                v105 = (not v106 and "Tree" or v106.name):gsub(" Seed$", "") .. " Tree";
            else
                local v107 = ItemAtlas[Attribute];
                v105 = not v107 and "Provider" or v107.name;
            end;
        else
            v105 = v96 and "Tree" or "Provider";
        end;

        TextLabel.Text = v105;
        TextLabel2.Text = v103 <= 0 and "(Punch to harvest)" or formatRemaining(v103) .. " to harvest";
    end;

    local v108 = workspace_CurrentCamera:WorldToViewportPoint(v98 + Vector3.new(TileConfig.TILE_SIZE_X, 0, 0)).X - v99.X;
    local v109 = math.abs(v108) * 0.28;
    local math_round_ret = math.round(v109);
    local math_clamp_ret = math.clamp(math_round_ret, 14, 26);
    TextLabel.TextSize = math_clamp_ret;
    TextLabel2.TextSize = math_clamp_ret;
    ImageLabel.Position = UDim2.fromOffset(math.round(v99.X), (math.round(v99.Y)));
end);
local u110 = 0;
RunService.Heartbeat:Connect(function(p111) -- Line: 450
    -- upvalues: u110 (ref), u2 (copy), update (copy)
    u110 = u110 + p111;

    if u110 < 0.25 then
        return;
    end;

    u110 = 0;

    for i, v in pairs(u2) do
        if i.alive then
            if not v.ripe then
                update(v);
            end;
        else
            u2[i] = nil;
        end;
    end;
end);