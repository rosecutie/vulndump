-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local TileConfig = require(ReplicatedStorage.Shared.TileConfig);
local DropVisual = require(ReplicatedStorage.Shared.DropVisual);
local GemDrops = require(ReplicatedStorage.Shared.GemDrops);
local GraphicsSettings = require(ReplicatedStorage.Shared.GraphicsSettings);
local ShaderMaterials = require(ReplicatedStorage.Shared.ShaderMaterials);
local WorldNames = require(ReplicatedStorage.Shared.WorldNames);
local ItemAtlas = require(ReplicatedStorage.Shared.ItemAtlas);
local ItemIcon = require(ReplicatedStorage.Shared.ItemIcon);
local ItemTint = require(ReplicatedStorage.Shared.ItemTint);
local TileIndex = require(ReplicatedStorage.Shared.TileIndex);
local TileMath = require(ReplicatedStorage.Shared.TileMath);
local ConsumableUsed = ReplicatedStorage:WaitForChild("Events"):WaitForChild("ConsumableUsed");
local u1 = TileConfig.TILE_SIZE_X / 32;
local u2 = TileConfig.TILE_SIZE_Y / 32;
local LocalPlayer = Players.LocalPlayer;
local Random_new_ret = Random.new();
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "DropCollectFx";
ScreenGui.IgnoreGuiInset = true;
ScreenGui.ResetOnSpawn = false;
ScreenGui.DisplayOrder = 50;
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
local Folder = Instance.new("Folder");
Folder.Name = "DropFlightFx";
Folder.Parent = workspace;

local function easeInBack(p3: number) -- Line: 60
    return p3 * 2.4 * p3 * p3 - p3 * 1.4 * p3;
end;

local function toward(p4: number, p5: number, p6: number) -- Line: 65
    if p5 < p4 then
        return math.max(p5, p4 - p6);
    end;

    return math.min(p5, p4 + p6);
end;

local function gemHudIcon() -- Line: 70
    -- upvalues: LocalPlayer (copy)
    local GemIcon = LocalPlayer.PlayerGui:FindFirstChild("GemIcon", true);

    if GemIcon and (GemIcon:IsA("GuiObject") and GemIcon.AbsoluteSize.X > 0) then
        return GemIcon;
    end;

    return nil;
end;

local function inventoryHotbar() -- Line: 76
    -- upvalues: LocalPlayer (copy)
    local ToolSelectMenu = LocalPlayer.PlayerGui:FindFirstChild("ToolSelectMenu", true);

    if ToolSelectMenu and (ToolSelectMenu:IsA("GuiObject") and ToolSelectMenu.AbsoluteSize.X > 0) then
        return ToolSelectMenu;
    end;

    return nil;
end;

local function hudCenter(p7: userdata) -- Line: 81
    -- upvalues: GuiService (copy)
    local v8 = p7:FindFirstAncestorOfClass("ScreenGui");
    local v9;

    if v8 and not v8.IgnoreGuiInset then
        v9 = GuiService:GetGuiInset();
    else
        v9 = Vector2.zero;
    end;

    return p7.AbsolutePosition + p7.AbsoluteSize / 2 + v9;
end;

local function popHudIcon(p10: userdata) -- Line: 87
    -- upvalues: TweenService (copy)
    local v11 = p10:FindFirstChildOfClass("UIScale") or Instance.new("UIScale");
    v11.Parent = p10;
    v11.Scale = 1.25;
    TweenService:Create(v11, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {
        Scale = 1
    }):Play();
end;

local function cloneIcon(p12: userdata, p13: userdata) -- Line: 98
    -- upvalues: ItemTint (copy)
    local Art = p12:FindFirstChild("Art");

    if Art then
        p12 = Art:FindFirstChild("Icon") or p12;
    end;

    local v14 = {};

    for _, child in ipairs(p12:GetChildren()) do
        if child:IsA("ImageLabel") and child.Name ~= "PickupFrame" then
            local v15 = child:Clone();
            v15:ClearAllChildren();
            v15.AnchorPoint = Vector2.new(0.5, 0.5);
            v15.Position = UDim2.fromScale(0.5, 0.5);
            v15.Size = UDim2.fromScale(1, 1);
            v15.Visible = true;
            v15.Parent = p13;
            ItemTint.RegisterSubtree(v15);
            table.insert(v14, {
                image = v15,
                transparency = child.ImageTransparency
            });
        end;
    end;

    return v14;
end;

local function fade(p16: table, p17: number) -- Line: 118
    for _, v in ipairs(p16) do
        v.image.ImageTransparency = 1 - (1 - v.transparency) * math.clamp(p17, 0, 1);
    end;
end;

local function iconScale(p18: number) -- Line: 125
    -- upvalues: ItemAtlas (copy)
    local v19 = ItemAtlas[p18];

    if v19 and (v19.seed and p18 ~= 611) then
        return 1, 16;
    end;

    return 0.5, 32;
end;

local u20 = {};
local u21 = {};
local u22 = {};

local function screenScale() -- Line: 168
    local workspace_CurrentCamera = workspace.CurrentCamera;

    return (not workspace_CurrentCamera and 1024 or workspace_CurrentCamera.ViewportSize.X) / 1024;
end;

local function flyToHud(p23: userdata, p24: vector, p25: userdata) -- Line: 173
    -- upvalues: DropVisual (copy), u1 (copy), cloneIcon (copy), ScreenGui (copy), GuiService (copy), Random_new_ret (copy), u20 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return false;
    end;

    local v26, v27 = workspace_CurrentCamera:WorldToViewportPoint(p24);

    if not v27 then
        return false;
    end;

    local v28 = workspace_CurrentCamera:WorldToViewportPoint(p24 + Vector3.new(DropVisual.ICON_PIXELS * u1, 0, 0)).X - v26.X;
    local math_abs_ret = math.abs(v28);
    local math_max_ret = math.max(4, math_abs_ret);
    local Frame = Instance.new("Frame");
    Frame.Name = "FlyingItem";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
    Frame.Position = UDim2.fromOffset(v26.X, v26.Y);
    local v29 = cloneIcon(p23, Frame);
    Frame.Parent = ScreenGui;
    local Vector2_new_ret = Vector2.new(v26.X, v26.Y);
    local v30 = p25:FindFirstAncestorOfClass("ScreenGui");
    local v31;

    if v30 and not v30.IgnoreGuiInset then
        v31 = GuiService:GetGuiInset();
    else
        v31 = Vector2.zero;
    end;

    local v32 = p25.AbsolutePosition + p25.AbsoluteSize / 2 + v31 - Vector2_new_ret;
    local v33;

    if v32.Magnitude > 0 then
        v33 = v32.Unit;
    else
        v33 = Vector2.zero;
    end;

    local v34 = {
        ramp = 1,
        alpha = 1,
        holder = Frame,
        layers = v29,
        hud = p25,
        pos = Vector2_new_ret
    };
    local v35 = -(v33 + Vector2.new(Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3))) * Random_new_ret:NextNumber(17, 25);
    local workspace_CurrentCamera2 = workspace.CurrentCamera;
    v34.vel = v35 * ((not workspace_CurrentCamera2 and 1024 or workspace_CurrentCamera2.ViewportSize.X) / 1024);
    v34.size = math_max_ret;
    v34.targetSize = math.clamp(p25.AbsoluteSize.Y * 0.6, 12, 40);
    v34.startedAt = os.clock();
    u20[v34] = true;

    return true;
end;

local function stepScreenFlight(p36: table, p37: number, p38: number, p39: number, p40: table) -- Line: 211
    -- upvalues: GuiService (copy), popHudIcon (copy), fade (copy)
    local v41 = p40[p36.hud];

    if not v41 then
        local hud = p36.hud;
        local v42 = hud:FindFirstAncestorOfClass("ScreenGui");
        local v43;

        if v42 and not v42.IgnoreGuiInset then
            v43 = GuiService:GetGuiInset();
        else
            v43 = Vector2.zero;
        end;

        v41 = hud.AbsolutePosition + hud.AbsoluteSize / 2 + v43;
        p40[p36.hud] = v41;
    end;

    local v44 = v41 - p36.pos;

    if p38 - p36.startedAt > 2.5 or not p36.hud.Parent then
        return false;
    end;

    if v44.Magnitude > 0 then
        p36.ramp = math.min(1, p36.ramp + p37 * 0.12);
        p36.vel = p36.vel + v44.Unit * (p36.ramp * 2 * p37 * 0.8333333333333334 * p39);
    end;

    local v45 = p39 * 10;

    if v45 < p36.vel.Magnitude then
        p36.vel = p36.vel.Unit * v45;
    end;

    p36.pos = p36.pos + p36.vel * p37;
    p36.size = p36.size - (p36.size - p36.targetSize) * 0.01 * p37;
    local Magnitude = (v41 - p36.pos).Magnitude;
    p36.alpha = math.min(p36.alpha, Magnitude / (p39 * 1024 / 7));

    if Magnitude < p39 * 10 then
        popHudIcon(p36.hud);

        return false;
    end;

    p36.holder.Position = UDim2.fromOffset(p36.pos.X, p36.pos.Y);
    p36.holder.Size = UDim2.fromOffset(p36.size, p36.size);
    fade(p36.layers, p36.alpha);

    return true;
end;

local function newWorldFlight(p46: userdata, p47: number, p48: vector, p49: number) -- Line: 240
    -- upvalues: cloneIcon (copy), ItemAtlas (copy), u1 (copy), u2 (copy), Folder (copy)
    local Part = Instance.new("Part");
    Part.Name = "FlyingItem";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Position = Vector3.new(p48.X, p48.Y, p49);
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.LightInfluence = 0;
    BillboardGui.ClipsDescendants = false;
    BillboardGui.Parent = Part;
    local v50 = cloneIcon(p46, BillboardGui);

    if #v50 == 0 then
        Part:Destroy();

        return nil;
    end;

    local v51 = ItemAtlas[p47];
    local v52, v53;

    if v51 and (v51.seed and p47 ~= 611) then
        v52 = 16;
        v53 = 1;
    else
        v52 = 32;
        v53 = 0.5;
    end;

    BillboardGui.Size = UDim2.fromScale(v52 * v53 * u1, v52 * v53 * u2);
    Part.Parent = Folder;

    return {
        ramp = 1,
        rampRate = 0.06,
        maxSpeed = 10,
        alpha = 1,
        part = Part,
        gui = BillboardGui,
        layers = v50,
        pos = Part.Position,
        vel = Vector2.zero,
        scale = v53,
        spritePixels = v52,
        startedAt = os.clock()
    };
end;

local function rootCenter(p54: userdata) -- Line: 279
    local Character = p54.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart") or Character.PrimaryPart;
    end;

    if Character then
        return Character.Position;
    end;

    return nil;
end;

local function stepWorldFlight(p55: table, p56: number, p57: number) -- Line: 287
    -- upvalues: u1 (copy), u2 (copy), fade (copy)
    local v58;

    if p55.target then
        local Character = p55.target.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart") or Character.PrimaryPart;
        end;

        if Character then
            v58 = Character.Position;
        else
            v58 = nil;
        end;
    else
        v58 = p55.goal;
    end;

    if not v58 or p57 - p55.startedAt > 2.5 then
        return false;
    end;

    if p55.target then
        p55.goal = v58;
    end;

    local Vector2_new_ret = Vector2.new((v58.X - p55.pos.X) / u1, (v58.Y - p55.pos.Y) / u2);

    if Vector2_new_ret.Magnitude > 0 then
        p55.ramp = math.min(1, p55.ramp + p56 * p55.rampRate);
        p55.vel = p55.vel + Vector2_new_ret.Unit * (p55.ramp * p56 * 3);
    end;

    if p55.vel.Magnitude > p55.maxSpeed then
        p55.vel = p55.vel.Unit * p55.maxSpeed;
    end;

    p55.pos = p55.pos + Vector3.new(p55.vel.X * p56 * u1, p55.vel.Y * p56 * u2, 0);
    p55.scale = p55.scale - p55.scale * 0.01 * p56;

    if Vector2.new((v58.X - p55.pos.X) / u1, (v58.Y - p55.pos.Y) / u2).Magnitude < 20 then
        local scale = p55.scale;
        local v59 = p56 * 0.1;
        local v60;

        if scale > 0.01 then
            v60 = math.max(0.01, scale - v59);
        else
            v60 = math.min(0.01, scale + v59);
        end;

        p55.scale = v60;
        local alpha = p55.alpha;
        local v61 = p56 * 0.1;
        local v62;

        if alpha > 0.01 then
            v62 = math.max(0.01, alpha - v61);
        else
            v62 = math.min(0.01, alpha + v61);
        end;

        p55.alpha = v62;

        if p55.scale < 0.02 or p55.alpha < 0.02 then
            return false;
        end;
    end;

    local v63 = p55.spritePixels * p55.scale;
    p55.part.Position = p55.pos;
    p55.gui.Size = UDim2.fromScale(v63 * u1, v63 * u2);
    fade(p55.layers, p55.alpha);

    return true;
end;

local u64 = TileMath.GridToWorld(TileConfig.World.MinX, 0, nil, 0).X - TileConfig.TILE_SIZE_X / 2;
local u65 = TileMath.GridToWorld(0, TileConfig.World.MinY + TileConfig.World.Height - 1, nil, 0).Y + TileConfig.TILE_SIZE_Y / 2;

local function flyToPlayer(p66: userdata, p67: vector, p68: number, p69: userdata) -- Line: 317
    -- upvalues: newWorldFlight (copy), u64 (copy), u1 (copy), u65 (copy), u2 (copy), Random_new_ret (copy), u22 (copy)
    local v70 = newWorldFlight(p66, p68, p67, p67.Z);

    if not v70 then
        return;
    end;

    local Vector2_new_ret = Vector2.new((v70.pos.X - u64) / u1, (u65 - v70.pos.Y) / u2);
    local v71;

    if Vector2_new_ret.Magnitude > 0 then
        v71 = -Vector2_new_ret.Unit;
    else
        v71 = Vector2.zero;
    end;

    local v72 = -(v71 + Vector2.new(Random_new_ret:NextNumber(-0.2, -0.1), Random_new_ret:NextNumber(-0.2, -0.1))) * Random_new_ret:NextNumber(3, 5);
    v70.vel = Vector2.new(v72.X, -v72.Y);
    v70.target = p69;
    u22[v70] = true;
end;

local function flyToPosition(p73: userdata, p74: number, p75: vector, p76: vector) -- Line: 332
    -- upvalues: newWorldFlight (copy), u22 (copy)
    local v77 = newWorldFlight(p73, p74, p75, p76.Z);

    if not v77 then
        return;
    end;

    v77.ramp = 0.1;
    v77.maxSpeed = 5;
    v77.goal = Vector3.new(p76.X, p76.Y, p76.Z);
    u22[v77] = true;
end;

local function flyConsumable(p78: number, u79: vector, u80: vector) -- Line: 343
    -- upvalues: ItemAtlas (copy), ItemIcon (copy), ScreenGui (copy), RunService (copy), TileConfig (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v81 = ItemAtlas[p78];

    if not (workspace_CurrentCamera and v81) then
        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(28, 28);
    ItemIcon.Draw(Frame, v81, UDim2.fromScale(1, 1), true);
    Frame.Parent = ScreenGui;
    local os_clock_ret = os.clock();
    local u82 = nil;
    u82 = RunService.PreRender:Connect(function() -- Line: 355
        -- upvalues: os_clock_ret (copy), TileConfig (ref), workspace_CurrentCamera (copy), u79 (copy), u80 (copy), Frame (copy), u82 (ref)
        local v83 = (os.clock() - os_clock_ret) / TileConfig.CONSUMABLE_FLIGHT;
        local math_clamp_ret = math.clamp(v83, 0, 1);
        local v84 = workspace_CurrentCamera:WorldToViewportPoint(u79);
        local v85 = workspace_CurrentCamera:WorldToViewportPoint(u80);
        local v86 = Vector2.new(v84.X, v84.Y):Lerp(Vector2.new(v85.X, v85.Y), math_clamp_ret * 2.4 * math_clamp_ret * math_clamp_ret - math_clamp_ret * 1.4 * math_clamp_ret) + Vector2.new(0, math.sin(3.141592653589793 * math_clamp_ret) * -30);
        Frame.Position = UDim2.fromOffset(v86.X, v86.Y);
        local v87 = 1 - math_clamp_ret * 0.7;
        Frame.Size = UDim2.fromOffset(v87 * 28, v87 * 28);

        if math_clamp_ret >= 1 then
            u82:Disconnect();
            Frame:Destroy();
        end;
    end);
end;

local function setIconTransparency(p88: userdata, p89: number) -- Line: 378
    for _, descendant in ipairs(p88:GetDescendants()) do
        if descendant:IsA("ImageLabel") then
            descendant.ImageTransparency = p89;
        end;
    end;
end;

local function playConsume(p90: number, p91: userdata) -- Line: 384
    -- upvalues: ItemAtlas (copy), ItemIcon (copy), ScreenGui (copy), RunService (copy), u2 (copy), setIconTransparency (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v92 = ItemAtlas[p90];
    local Character = p91.Character;

    if not (workspace_CurrentCamera and (v92 and Character)) then
        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(16.8, 16.8);
    ItemIcon.Draw(Frame, v92, UDim2.fromScale(1, 1), true);
    Frame.Parent = ScreenGui;
    local u93 = nil;
    local os_clock_ret = os.clock();
    local u94 = nil;
    u94 = RunService.PreRender:Connect(function() -- Line: 398
        -- upvalues: Character (copy), u2 (ref), u93 (ref), os_clock_ret (copy), u94 (ref), Frame (copy), workspace_CurrentCamera (copy), setIconTransparency (ref)
        local v95 = Character.Parent and Character.PrimaryPart;
        local v96;

        if v95 then
            v96 = v95.Position - Vector3.new(0, u2 * 2, 0);
        else
            v96 = u93;
        end;

        local v97 = os.clock() - os_clock_ret;

        if not v96 or v97 >= 0.36 then
            u94:Disconnect();
            Frame:Destroy();

            return;
        end;

        u93 = v96;
        local v98 = workspace_CurrentCamera:WorldToViewportPoint(v96);
        local v99, v100, v101;

        if v97 < 0.22 then
            local v102 = v97 / 0.22;
            local v103 = 1 - (1 - v102) * (1 - v102);
            v99 = 26 * v103;
            v100 = 0.6 + 0.4 * v103;
            v101 = 0;
        else
            local v104 = (v97 - 0.22) / 0.14;
            local v105 = v104 * v104;
            v99 = 26 * (1 - v105);
            v100 = 1 - 0.55 * v105;
            v101 = 0.45 + 0.4 * v104;
        end;

        Frame.Position = UDim2.fromOffset(v98.X, v98.Y - v99);
        Frame.Size = UDim2.fromOffset(28 * v100, 28 * v100);
        setIconTransparency(Frame, v101);
    end);
end;

local u106 = 8 * TileConfig.TILE_SIZE_X;
local u107 = 8 * TileConfig.TILE_SIZE_Y;
local Folder2 = Instance.new("Folder");
Folder2.Name = "WorldDrops";
Folder2.Parent = workspace;
local u108 = nil;
local u109 = {};
local u110 = {};
local u111 = {};
local u112 = {};
local u113 = {};
local u114 = {};
local u115 = {};
local u116 = {};
local u117 = {};
local u118 = {};
local u119 = 0;
local u120 = {
    x0 = 0,
    x1 = -1,
    y0 = 0,
    y1 = -1
};
local u121 = {
    x0 = 0,
    x1 = -1,
    y0 = 0,
    y1 = -1
};
local u122 = 0;
local u123 = GraphicsSettings.DropBob();
local u124 = GraphicsSettings.TileShadows();
local u125 = GraphicsSettings.Shaders();
local u126 = 0;

local function dropLightInfluence() -- Line: 530
    -- upvalues: u125 (ref), TileIndex (copy), ShaderMaterials (copy)
    if not u125 then
        return 0;
    end;

    local v127 = TileIndex.World();
    local v128;

    if v127 then
        v128 = v127:GetAttribute("WeatherId");
    else
        v128 = nil;
    end;

    local v129 = typeof(v128) ~= "number" and 0 or v128;

    return ShaderMaterials.WeatherProfile(v129).dropLightInfluence;
end;

local function blockKey(p130: number, p131: number) -- Line: 538
    return (p130 + 512) * 1024 + (p131 + 512);
end;

local function blockXY(p132) -- Line: 542
    -- upvalues: TileMath (copy)
    local v133, v134 = TileMath.WorldToGrid(p132.Position);

    return v133 // 8, v134 // 8;
end;

local function inRange(p135: table, p136: number, p137: number) -- Line: 547
    local v138;

    if p135.x0 <= p136 and (p136 <= p135.x1 and p135.y0 <= p137) then
        v138 = p137 <= p135.y1;
    else
        v138 = false;
    end;

    return v138;
end;

local function itemOf(p139) -- Line: 551
    local Attribute = p139:GetAttribute("ItemId");

    return typeof(Attribute) ~= "number" and 0 or Attribute;
end;

local function countOf(p140) -- Line: 556
    local Attribute = p140:GetAttribute("Count");

    return (p140.kind ~= "pile" or typeof(Attribute) ~= "number") and 1 or Attribute;
end;

local function isCovered(p141) -- Line: 561
    return p141:GetAttribute("Covered") == true;
end;

local function chunkAt(p142: number, p143: number, p144: boolean) -- Line: 565
    -- upvalues: u108 (ref), u109 (copy), u106 (copy), u107 (copy), TileConfig (copy), u126 (ref), u2 (copy), u125 (ref), TileIndex (copy), ShaderMaterials (copy), Folder2 (copy)
    local v145 = u108;

    if not v145 then
        return nil;
    end;

    local v146 = `{p142}:{p143}:{p144 and 1 or 0}`;
    local v147 = u109[v146];

    if v147 then
        return v147;
    end;

    local v148 = v145.planeZ + (p144 and 0.1415 or 0.79) + (p142 + p143) % 2 * 0.001;
    local Part = Instance.new("Part");
    Part.Name = "DropChunk";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(u106, u107, 0.02);
    local v149 = (p142 * 8 + 3.5) * TileConfig.TILE_SIZE_X;
    local v150 = (p143 * 8 + 3.5) * TileConfig.TILE_SIZE_Y;
    Part.Position = Vector3.new(v149, v150 - u126 * u2, v148 - 0.01);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "DropCanvas";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2.new(256, 256) * 4;
    local v151;

    if u125 then
        local v152 = TileIndex.World();
        local v153;

        if v152 then
            v153 = v152:GetAttribute("WeatherId");
        else
            v153 = nil;
        end;

        local v154 = typeof(v153) ~= "number" and 0 or v153;
        v151 = ShaderMaterials.WeatherProfile(v154).dropLightInfluence;
    else
        v151 = 0;
    end;

    SurfaceGui.LightInfluence = v151;
    SurfaceGui.Brightness = 1;
    SurfaceGui.ClipsDescendants = false;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = Part;
    Part.Parent = Folder2;
    local v155 = {
        live = 0,
        key = v146,
        part = Part,
        gui = SurfaceGui,
        bx = p142,
        by = p143,
        bob = u126,
        y = v150,
        left = v149 - u106 / 2,
        top = v150 + u107 / 2,
        entries = {}
    };
    u109[v146] = v155;

    return v155;
end;

local function rankOf(p156: string) -- Line: 606
    -- upvalues: u118 (copy), u119 (ref)
    local v157 = u118[p156];

    if not v157 then
        u119 = u119 + 1;
        v157 = u119;
        u118[p156] = v157;
    end;

    return v157;
end;

local function placeShadows(p158: table) -- Line: 616
    -- upvalues: u124 (ref)
    local scale = p158.scale;
    local v159 = u124 and not p158.hidden and scale >= 0.1;

    for _, v in ipairs(p158.shadows) do
        local image = v.image;
        image.Position = UDim2.fromScale(p158.x + v.ox * scale, p158.y + v.oy * scale);
        image.Size = UDim2.fromScale(v.w * scale, v.h * scale);

        if image.Visible ~= v159 then
            image.Visible = v159;
        end;
    end;
end;

local function makeShadows(p160: table, p161: number, p162: number) -- Line: 627
    -- upvalues: DropVisual (copy), u1 (copy), u106 (copy), u2 (copy), u107 (copy), ItemTint (copy), u118 (copy), u119 (ref), placeShadows (copy)
    for _, v in ipairs(p160.shadows) do
        v.image:Destroy();
    end;

    table.clear(p160.shadows);

    if p160.pile.kind == "magplant" then
        return;
    end;

    local v163 = DropVisual.SHADOW_OFFSET.X * u1 / u106;
    local v164 = DropVisual.SHADOW_OFFSET.Y * u2 / u107;

    for _, v in ipairs(DropVisual.ShadowLayers(p161, p162)) do
        local image = v.image;
        ItemTint.ClearAnim(image, true);
        image.AnchorPoint = Vector2.new(0.5, 0.5);
        local Image = image.Image;
        local v165 = u118[Image];

        if not v165 then
            u119 = u119 + 1;
            v165 = u119;
            u118[Image] = v165;
        end;

        image.ZIndex = v165;
        table.insert(p160.shadows, {
            image = image,
            ox = v163,
            oy = v164,
            w = v.pixels * u1 / u106,
            h = v.pixels * u2 / u107
        });
    end;

    placeShadows(p160);

    for _, v in ipairs(p160.shadows) do
        v.image.Parent = p160.chunk.gui;
    end;
end;

local function applyScale(p166: table) -- Line: 648
    -- upvalues: placeShadows (copy)
    local scale = p166.scale;
    local v167;

    if scale >= 0.1 then
        v167 = not p166.hidden;
    else
        v167 = false;
    end;

    local frame = p166.frame;

    if frame then
        if frame.Visible ~= v167 then
            frame.Visible = v167;
        end;

        local Art = frame:FindFirstChild("Art");

        if Art and Art:IsA("GuiObject") then
            local UDim2_fromScale_ret = UDim2.fromScale(scale, scale);

            if Art.Size ~= UDim2_fromScale_ret then
                Art.Size = UDim2_fromScale_ret;
            end;
        end;
    end;

    for _, v in ipairs(p166.pieces) do
        local object = v.object;
        local v168 = not v.art and 1 or scale;
        object.Position = UDim2.fromScale(p166.x + v.dx * v168, p166.y + v.dy * v168);
        object.Size = UDim2.fromScale(v.w * v168, v.h * v168);
        local v169;

        if v167 then
            v169 = v.wanted;
        else
            v169 = v167;
        end;

        if object.Visible ~= v169 then
            object.Visible = v169;
        end;
    end;

    placeShadows(p166);
end;

local function layer(p170: table, p171: userdata) -- Line: 673
    -- upvalues: u118 (copy), u119 (ref)
    local pieces = p170.pieces;
    local v172 = p170.level * 4200;

    local function walk(p173: userdata, p174: number, p175: number, p176: number, p177: number, p178: boolean) -- Line: 676
        -- upvalues: pieces (copy), walk (copy)
        for _, child in ipairs(p173:GetChildren()) do
            if child:IsA("GuiObject") then
                local v179 = child.Size.X.Scale * p176;
                local v180 = child.Size.Y.Scale * p177;
                local v181 = p174 + child.Position.X.Scale * p176 + (0.5 - child.AnchorPoint.X) * v179;
                local v182 = p175 + child.Position.Y.Scale * p177 + (0.5 - child.AnchorPoint.Y) * v180;
                local v183 = p178 or child.Name == "Art";

                if child:IsA("ImageLabel") or child:IsA("TextLabel") then
                    table.insert(pieces, {
                        object = child,
                        dx = v181,
                        dy = v182,
                        w = v179,
                        h = v180,
                        art = v183,
                        wanted = child.Visible
                    });
                end;

                walk(child, v181 - v179 / 2, v182 - v180 / 2, v179, v180, v183);
            end;
        end;
    end;

    walk(p171, -p170.w / 2, -p170.h / 2, p170.w, p170.h, false);

    for _, v in ipairs(pieces) do
        local object = v.object;

        if object:IsA("TextLabel") then
            object.ZIndex = v172 + 4100 + (object.Name == "StackCount" and 1 or 0);
        elseif object.Name == "PickupFrame" then
            object.ZIndex = v172 + 4000;
        elseif object:IsA("ImageLabel") then
            local Image = object.Image;
            local v184 = u118[Image];

            if not v184 then
                u119 = u119 + 1;
                v184 = u119;
                u118[Image] = v184;
            end;

            object.ZIndex = v172 + 1000 + v184 * 4 + math.clamp(object.ZIndex, 0, 3);
        end;

        object.AnchorPoint = Vector2.new(0.5, 0.5);
        object.Parent = p170.chunk.gui;
    end;

    p171:Destroy();
end;

local function spawnStart(p185: any, p186: number) -- Line: 707
    local Attribute = p185:GetAttribute("SpawnedAt");

    if typeof(Attribute) ~= "number" then
        return (-1 / 0);
    end;

    local v187 = workspace:GetServerTimeNow() - Attribute;

    return p186 - math.max(0, v187);
end;

local function release(p188) -- Line: 712
    -- upvalues: u110 (copy), u115 (copy)
    local v189 = u110[p188];

    if not v189 then
        return;
    end;

    u110[p188] = nil;
    u115[v189] = nil;

    if v189.frame then
        v189.frame:Destroy();
    end;

    for _, v in ipairs(v189.pieces) do
        v.object:Destroy();
    end;

    for _, v in ipairs(v189.shadows) do
        v.image:Destroy();
    end;

    local chunk = v189.chunk;
    chunk.entries[v189] = nil;
    chunk.live = chunk.live - 1;

    if chunk.live <= 0 and chunk.gui.Enabled then
        chunk.gui.Enabled = false;
    end;
end;

local function levelFor(p190: table) -- Line: 729
    local v191 = {};

    for i in pairs(p190.chunk.entries) do
        if i ~= p190 and not (i.frame or (math.abs(i.x - p190.x) >= i.w + p190.w or math.abs(i.y - p190.y) >= i.h + p190.h)) then
            v191[i.level] = true;
        end;
    end;

    local v192 = 0;

    while v191[v192] and v192 < 20000 do
        v192 = v192 + 1;
    end;

    return v192;
end;

local function build(p193) -- Line: 742
    -- upvalues: u108 (ref), ItemAtlas (copy), u110 (copy), u116 (copy), TileMath (copy), chunkAt (copy), u106 (copy), u107 (copy), ItemIcon (copy), DropVisual (copy), levelFor (copy), makeShadows (copy), layer (copy), applyScale (copy), u115 (copy)
    local v194 = u108;
    local Attribute = p193:GetAttribute("ItemId");
    local v195 = typeof(Attribute) ~= "number" and 0 or Attribute;
    local v196 = ItemAtlas[v195];

    if not (v194 and (v195 ~= 0 and not (u110[p193] or u116[p193]))) or p193:GetAttribute("Covered") == true then
        return;
    end;

    if p193.kind == "magplant" and not v196 then
        return;
    end;

    local v197, v198 = TileMath.WorldToGrid(p193.Position);
    local v199 = chunkAt(v197 // 8, v198 // 8, p193.Position.Z - v194.planeZ < 0.4);

    if not v199 then
        return;
    end;

    local v200 = (p193.Position.X - v199.left) / u106;
    local v201 = (v199.top - p193.Position.Y) / u107;
    local v202 = p193.Size.X / u106;
    local v203 = p193.Size.Y / u107;
    local v204 = p193.kind == "magplant";
    local Frame = Instance.new("Frame");
    Frame.Name = "Drop";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.ZIndex = 100000000;
    Frame.Position = UDim2.fromScale(v200, v201);
    Frame.Size = UDim2.fromScale(v202, v203);
    local Attribute2 = p193:GetAttribute("Count");
    local v205 = (p193.kind ~= "pile" or typeof(Attribute2) ~= "number") and 1 or Attribute2;

    if p193.kind == "magplant" then
        local v206 = v196.seed and 16 or 20;
        ItemIcon.Draw(Frame, v196, UDim2.fromScale(16 / v206, 16 / v206), true, 1, false, "drop");
    else
        DropVisual.Build(Frame, v195, v205);
    end;

    local os_clock_ret = os.clock();
    local Attribute3 = p193:GetAttribute("SpawnedAt");
    local v207;

    if typeof(Attribute3) == "number" then
        local v208 = workspace:GetServerTimeNow() - Attribute3;
        v207 = os_clock_ret - math.max(0, v208);
    else
        v207 = (-1 / 0);
    end;

    local v209 = {
        hidden = false,
        level = 0,
        pile = p193,
        chunk = v199
    };
    local v210;

    if v204 then
        v210 = Frame;
    else
        v210 = nil;
    end;

    v209.frame = v210;
    v209.pieces = {};
    v209.shadows = {};
    v209.x = v200;
    v209.y = v201;
    v209.w = v202;
    v209.h = v203;
    v209.spawnStart = v207;
    v209.scale = os_clock_ret - v207 >= 0.63 and 1 or ((os_clock_ret - v207) / 0.63) ^ 2;
    u110[p193] = v209;
    v199.entries[v209] = true;

    if not v204 then
        v209.level = levelFor(v209);
    end;

    makeShadows(v209, v195, v205);

    if v204 then
        Frame.Parent = v199.gui;
    else
        layer(v209, Frame);
    end;

    applyScale(v209);

    if v209.scale < 1 then
        u115[v209] = true;
    end;

    v199.live = v199.live + 1;

    if not v199.gui.Enabled then
        v199.gui.Enabled = true;
    end;
end;

local function enqueue(p211) -- Line: 794
    -- upvalues: u114 (copy), u110 (copy), u113 (copy)
    if u114[p211] or u110[p211] or p211:GetAttribute("Covered") == true then
        return;
    end;

    u114[p211] = true;
    table.insert(u113, p211);
end;

local function withSource(p212: any, p213: function) -- Line: 801
    -- upvalues: u110 (copy), ItemAtlas (copy), ItemIcon (copy), DropVisual (copy)
    local v214 = u110[p212];

    if v214 and v214.frame then
        p213(v214.frame);

        return;
    end;

    local Attribute = p212:GetAttribute("ItemId");
    local v215 = typeof(Attribute) ~= "number" and 0 or Attribute;
    local Frame = Instance.new("Frame");

    if p212.kind == "magplant" then
        local v216 = ItemAtlas[v215];

        if v216 then
            ItemIcon.Draw(Frame, v216, UDim2.fromScale(1, 1), true, nil, false, "drop");
        end;
    else
        local Build = DropVisual.Build;
        local Attribute2 = p212:GetAttribute("Count");
        Build(Frame, v215, (p212.kind ~= "pile" or typeof(Attribute2) ~= "number") and 1 or Attribute2);
    end;

    p213(Frame);
    Frame:Destroy();
end;

local function drawnAt(p217) -- Line: 820
    -- upvalues: u110 (copy), u126 (ref), u2 (copy)
    return p217.Position - Vector3.new(0, (not u110[p217] and 0 or u126) * u2, 0);
end;

local function nearView(p218) -- Line: 825
    -- upvalues: TileMath (copy), u121 (ref)
    local v219, v220 = TileMath.WorldToGrid(p218.Position);
    local v221 = v219 // 8;
    local v222 = v220 // 8;
    local v223 = u121;
    local v224;

    if v223.x0 <= v221 and (v221 <= v223.x1 and v223.y0 <= v222) then
        v224 = v222 <= v223.y1;
    else
        v224 = false;
    end;

    return v224;
end;

local function beginCollect(p225) -- Line: 831
    -- upvalues: u116 (copy), u110 (copy), applyScale (copy), u126 (ref), u2 (copy), TileMath (copy), u121 (ref), withSource (copy), newWorldFlight (copy), u22 (copy), Players (copy), LocalPlayer (copy), GemDrops (copy), flyToHud (copy), flyToPlayer (copy)
    if u116[p225] then
        return;
    end;

    u116[p225] = true;
    local v226 = u110[p225];

    if v226 then
        v226.hidden = true;
        applyScale(v226);
    end;

    local Attribute = p225:GetAttribute("ItemId");
    local u227 = typeof(Attribute) ~= "number" and 0 or Attribute;
    local u228 = p225.Position - Vector3.new(0, (not u110[p225] and 0 or u126) * u2, 0);
    local Attribute2 = p225:GetAttribute("CollectTarget");

    if typeof(Attribute2) ~= "Vector3" then
        local Attribute3 = p225:GetAttribute("CollectedBy");
        local u229;

        if typeof(Attribute3) == "number" then
            u229 = Players:GetPlayerByUserId(Attribute3);
        else
            u229 = nil;
        end;

        if not u229 then
            return;
        end;

        if u229 == LocalPlayer then
            local u230;

            if u227 == GemDrops.ITEM_ID then
                u230 = LocalPlayer.PlayerGui:FindFirstChild("GemIcon", true);

                if not (u230 and (u230:IsA("GuiObject") and u230.AbsoluteSize.X > 0)) then
                    u230 = nil;
                end;
            else
                u230 = LocalPlayer.PlayerGui:FindFirstChild("ToolSelectMenu", true);

                if not (u230 and (u230:IsA("GuiObject") and u230.AbsoluteSize.X > 0)) then
                    u230 = nil;
                end;
            end;

            if u230 then
                local u231 = false;
                withSource(p225, function(p232) -- Line: 853
                    -- upvalues: u231 (ref), flyToHud (ref), u228 (copy), u230 (copy)
                    u231 = flyToHud(p232, u228, u230);
                end);

                if u231 then
                    return;
                end;
            end;
        else
            local v233, v234 = TileMath.WorldToGrid(p225.Position);
            local v235 = v233 // 8;
            local v236 = v234 // 8;
            local v237 = u121;
            local v238;

            if v237.x0 <= v235 and (v235 <= v237.x1 and v237.y0 <= v236) then
                v238 = v236 <= v237.y1;
            else
                v238 = false;
            end;

            if not v238 then
                return;
            end;
        end;

        withSource(p225, function(p239) -- Line: 859
            -- upvalues: flyToPlayer (ref), u228 (copy), u227 (copy), u229 (copy)
            flyToPlayer(p239, u228, u227, u229);
        end);

        return;
    end;

    local v240, v241 = TileMath.WorldToGrid(p225.Position);
    local v242 = v240 // 8;
    local v243 = v241 // 8;
    local v244 = u121;
    local v245;

    if v244.x0 <= v242 and (v242 <= v244.x1 and v244.y0 <= v243) then
        v245 = v243 <= v244.y1;
    else
        v245 = false;
    end;

    if v245 then
        withSource(p225, function(p246) -- Line: 843
            -- upvalues: u227 (copy), u228 (copy), Attribute2 (copy), newWorldFlight (ref), u22 (ref)
            local v247 = Attribute2;
            local v248 = newWorldFlight(p246, u227, u228, v247.Z);

            if not v248 then
                return;
            end;

            v248.ramp = 0.1;
            v248.maxSpeed = 5;
            v248.goal = Vector3.new(v247.X, v247.Y, v247.Z);
            u22[v248] = true;
        end);
    end;
end;

local function playThrow(u249) -- Line: 864
    -- upvalues: TileMath (copy), u121 (ref), Players (copy), withSource (copy), newWorldFlight (copy), u22 (copy)
    local Attribute = u249:GetAttribute("ThrownAt");
    local Attribute2 = u249:GetAttribute("ThrownBy");

    if typeof(Attribute) ~= "number" or typeof(Attribute2) ~= "number" then
        return;
    end;

    if workspace:GetServerTimeNow() - Attribute <= 1 then
        local v250, v251 = TileMath.WorldToGrid(u249.Position);
        local v252 = v250 // 8;
        local v253 = v251 // 8;
        local v254 = u121;
        local v255;

        if v254.x0 <= v252 and (v252 <= v254.x1 and v254.y0 <= v253) then
            v255 = v253 <= v254.y1;
        else
            v255 = false;
        end;

        if v255 then
            local PlayerByUserId = Players:GetPlayerByUserId(Attribute2);

            if PlayerByUserId then
                local Character = PlayerByUserId.Character;

                if Character then
                    Character = Character:FindFirstChild("HumanoidRootPart") or Character.PrimaryPart;
                end;

                if Character then
                    PlayerByUserId = Character.Position;
                else
                    PlayerByUserId = nil;
                end;
            end;

            if not PlayerByUserId then
                return;
            end;

            local Attribute3 = u249:GetAttribute("ItemId");
            local u256 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
            withSource(u249, function(p257) -- Line: 873
                -- upvalues: u256 (copy), PlayerByUserId (copy), u249 (copy), newWorldFlight (ref), u22 (ref)
                local Position = u249.Position;
                local v258 = newWorldFlight(p257, u256, PlayerByUserId, Position.Z);

                if not v258 then
                    return;
                end;

                v258.ramp = 0.1;
                v258.maxSpeed = 5;
                v258.goal = Vector3.new(Position.X, Position.Y, Position.Z);
                u22[v258] = true;
            end);
        end;
    end;
end;

local function playMerge(u259) -- Line: 879
    -- upvalues: TileMath (copy), u121 (ref), withSource (copy), newWorldFlight (copy), u22 (copy)
    local Attribute = u259:GetAttribute("MergedAt");
    local Attribute2 = u259:GetAttribute("MergedFrom");

    if typeof(Attribute) ~= "number" or typeof(Attribute2) ~= "Vector3" then
        return;
    end;

    if workspace:GetServerTimeNow() - Attribute <= 1 then
        local v260, v261 = TileMath.WorldToGrid(u259.Position);
        local v262 = v260 // 8;
        local v263 = v261 // 8;
        local v264 = u121;
        local v265;

        if v264.x0 <= v262 and (v262 <= v264.x1 and v264.y0 <= v263) then
            v265 = v263 <= v264.y1;
        else
            v265 = false;
        end;

        if v265 then
            local Attribute3 = u259:GetAttribute("ItemId");
            local u266 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
            withSource(u259, function(p267) -- Line: 885
                -- upvalues: u266 (copy), Attribute2 (copy), u259 (copy), newWorldFlight (ref), u22 (ref)
                local Position = u259.Position;
                local v268 = newWorldFlight(p267, u266, Attribute2, Position.Z);

                if not v268 then
                    return;
                end;

                v268.ramp = 0.1;
                v268.maxSpeed = 5;
                v268.goal = Vector3.new(Position.X, Position.Y, Position.Z);
                u22[v268] = true;
            end);
        end;
    end;
end;

local function track(p269) -- Line: 888
    -- upvalues: TileMath (copy), u112 (copy), u111 (copy), u120 (ref), u114 (copy), u110 (copy), u113 (copy), beginCollect (copy), playThrow (copy)
    if p269:GetAttribute("CollectedAt") == nil then
        local v270, v271 = TileMath.WorldToGrid(p269.Position);
        local v272 = v270 // 8;
        local v273 = v271 // 8;
        local v274 = (v272 + 512) * 1024 + (v273 + 512);
        u112[p269] = v274;
        local v275 = u111[v274];

        if not v275 then
            v275 = {};
            u111[v274] = v275;
        end;

        v275[p269] = true;

        if p269:GetAttribute("Covered") ~= true then
            local v276 = u120;
            local v277;

            if v276.x0 <= v272 and (v272 <= v276.x1 and v276.y0 <= v273) then
                v277 = v273 <= v276.y1;
            else
                v277 = false;
            end;

            if v277 and not (u114[p269] or u110[p269]) and p269:GetAttribute("Covered") ~= true then
                u114[p269] = true;
                table.insert(u113, p269);
            end;
        end;
    end;

    if p269:GetAttribute("CollectedAt") == nil then
        if p269:GetAttribute("Covered") ~= true then
            playThrow(p269);
        end;

        return;
    end;

    beginCollect(p269);
end;

TileIndex.PileAdded(track);
TileIndex.PileRemoved(function(p278) -- Line: 909, Name: untrack
    -- upvalues: release (copy), u116 (copy), u114 (copy), u112 (copy), u111 (copy)
    release(p278);
    u116[p278] = nil;
    u114[p278] = nil;
    local v279 = u112[p278];
    u112[p278] = nil;
    local v280;

    if v279 then
        v280 = u111[v279];
    else
        v280 = v279;
    end;

    if v280 then
        v280[p278] = nil;

        if next(v280) == nil and v279 then
            u111[v279] = nil;
        end;
    end;
end);
TileIndex.PileChanged(function(p281: any, p282: string) -- Line: 924
    -- upvalues: beginCollect (copy), u114 (copy), release (copy), u116 (copy), TileMath (copy), u120 (ref), u110 (copy), u113 (copy), playThrow (copy), playMerge (copy), GemDrops (copy), build (copy), DropVisual (copy), applyScale (copy)
    if p282 == "CollectedAt" or p282 == "CollectTarget" then
        if p281:GetAttribute("CollectedAt") ~= nil then
            beginCollect(p281);
        end;
    elseif p282 == "Covered" then
        if p281:GetAttribute("Covered") == true then
            u114[p281] = nil;
            release(p281);

            return;
        end;

        if p281.alive and not u116[p281] then
            local v283, v284 = TileMath.WorldToGrid(p281.Position);
            local v285 = v283 // 8;
            local v286 = v284 // 8;
            local v287 = u120;
            local v288;

            if v287.x0 <= v285 and (v285 <= v287.x1 and v287.y0 <= v286) then
                v288 = v286 <= v287.y1;
            else
                v288 = false;
            end;

            if v288 and not (u114[p281] or u110[p281]) then
                if p281:GetAttribute("Covered") == true then
                    return;
                end;

                u114[p281] = true;
                table.insert(u113, p281);
            end;
        end;
    elseif p282 == "ThrownAt" then
        if p281:GetAttribute("Covered") ~= true then
            playThrow(p281);
        end;
    elseif p282 == "MergedAt" then
        if p281:GetAttribute("Covered") ~= true then
            playMerge(p281);
        end;
    elseif p282 == "Count" then
        local v289 = u110[p281];

        if not v289 or p281.kind ~= "pile" then
            return;
        end;

        local Attribute = p281:GetAttribute("ItemId");
        local v290 = typeof(Attribute) ~= "number" and 0 or Attribute;
        local Attribute2 = p281:GetAttribute("Count");
        local v291 = (p281.kind ~= "pile" or typeof(Attribute2) ~= "number") and 1 or Attribute2;

        if v290 == GemDrops.ITEM_ID then
            local v292 = nil;

            for _, v in ipairs(v289.pieces) do
                local object = v.object;

                if object.Name == "ItemIcon" and object:IsA("ImageLabel") then
                    v292 = math.floor(object.ImageRectOffset.X);
                    break;
                end;
            end;

            if v292 ~= GemDrops.Art(v291).x then
                release(p281);
                build(p281);

                return;
            end;
        end;

        local v293 = DropVisual.CountShown(v290, v291);

        for _, v in ipairs(v289.pieces) do
            local object = v.object;

            if object:IsA("TextLabel") then
                object.Text = tostring(v291);
                v.wanted = v293;
            end;
        end;

        applyScale(v289);
    end;
end);

local function follow(p294) -- Line: 973
    -- upvalues: u109 (copy), u117 (copy), u110 (copy), u111 (copy), u112 (copy), u113 (copy), u114 (copy), u115 (copy), u116 (copy), u120 (ref), u121 (ref), u108 (ref), track (copy)
    for _, v in pairs(u109) do
        table.insert(u117, v.part);
    end;

    table.clear(u109);
    table.clear(u110);
    table.clear(u111);
    table.clear(u112);
    table.clear(u113);
    table.clear(u114);
    table.clear(u115);
    table.clear(u116);
    u120 = {
        x0 = 0,
        x1 = -1,
        y0 = 0,
        y1 = -1
    };
    u121 = {
        x0 = 0,
        x1 = -1,
        y0 = 0,
        y1 = -1
    };
    u108 = p294;

    if p294 then
        for _, v in pairs(p294.piles) do
            if v.alive then
                track(v);
            end;
        end;
    end;
end;

TileIndex.WorldChanged(function(p295) -- Line: 992
    -- upvalues: follow (copy)
    follow(p295);
end);
follow(TileIndex.Current());
GraphicsSettings.Changed:Connect(function() -- Line: 995
    -- upvalues: u123 (ref), GraphicsSettings (copy), u124 (ref), u110 (copy), placeShadows (copy), u125 (ref), TileIndex (copy), ShaderMaterials (copy), u109 (copy)
    u123 = GraphicsSettings.DropBob();
    local v296 = GraphicsSettings.TileShadows();

    if v296 ~= u124 then
        u124 = v296;

        for _, v in pairs(u110) do
            placeShadows(v);
        end;
    end;

    local v297 = GraphicsSettings.Shaders();

    if v297 ~= u125 then
        u125 = v297;
        local v298;

        if u125 then
            local v299 = TileIndex.World();
            local v300;

            if v299 then
                v300 = v299:GetAttribute("WeatherId");
            else
                v300 = nil;
            end;

            local v301 = typeof(v300) ~= "number" and 0 or v300;
            v298 = ShaderMaterials.WeatherProfile(v301).dropLightInfluence;
        else
            v298 = 0;
        end;

        for _, v in pairs(u109) do
            v.gui.LightInfluence = v298;
        end;
    end;
end);

local function viewRange(p302: number) -- Line: 1011
    -- upvalues: TileMath (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera or workspace_CurrentCamera.ViewportSize.Y <= 0 then
        return nil;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local v303 = Position.Z - TileMath.PlaneZ();
    local math_rad_ret = math.rad(workspace_CurrentCamera.FieldOfView / 2);
    local v304 = v303 * math.tan(math_rad_ret);
    local v305 = v304 * workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y;
    local v306, v307 = TileMath.WorldToGrid((Vector3.new(Position.X - v305, Position.Y - v304, 0)));
    local v308, v309 = TileMath.WorldToGrid((Vector3.new(Position.X + v305, Position.Y + v304, 0)));

    return {
        x0 = v306 // 8 - p302,
        x1 = v308 // 8 + p302,
        y0 = v307 // 8 - p302,
        y1 = v309 // 8 + p302
    };
end;

local function sameRange(p310: table, p311: table) -- Line: 1022
    local v312;

    if p310.x0 == p311.x0 and (p310.x1 == p311.x1 and p310.y0 == p311.y0) then
        v312 = p310.y1 == p311.y1;
    else
        v312 = false;
    end;

    return v312;
end;

RunService.PreRender:Connect(function(p313: number) -- Line: 1026
    -- upvalues: u20 (copy), u21 (copy), stepScreenFlight (copy), u22 (copy), stepWorldFlight (copy), u117 (copy), u108 (ref), viewRange (copy), u120 (ref), u121 (ref), u111 (copy), u114 (copy), u110 (copy), u113 (copy), TileMath (copy), build (copy), u122 (ref), release (copy), u109 (copy), u115 (copy), applyScale (copy), u126 (ref), u123 (ref), u2 (copy)
    local os_clock_ret = os.clock();
    local v314 = math.min(p313, 0.1) * 50;
    local v315;

    if next(u20) then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        v315 = (not workspace_CurrentCamera and 1024 or workspace_CurrentCamera.ViewportSize.X) / 1024;
    else
        v315 = 1;
    end;

    table.clear(u21);

    for i in pairs(u20) do
        if not stepScreenFlight(i, v314, os_clock_ret, v315, u21) then
            u20[i] = nil;
            i.holder:Destroy();
        end;
    end;

    for i in pairs(u22) do
        if not stepWorldFlight(i, v314, os_clock_ret) then
            u22[i] = nil;
            i.part:Destroy();
        end;
    end;

    local v316 = os_clock_ret + 0.002;

    while #u117 > 0 and os.clock() < v316 do
        table.remove(u117):Destroy();
    end;

    if not u108 then
        return;
    end;

    local v317 = viewRange(1);

    if v317 then
        local v318 = u120;
        local v319;

        if v317.x0 == v318.x0 and (v317.x1 == v318.x1 and v317.y0 == v318.y0) then
            v319 = v317.y1 == v318.y1;
        else
            v319 = false;
        end;

        if not v319 then
            local v320 = u120;
            u120 = v317;
            u121 = {
                x0 = v317.x0 - 2,
                x1 = v317.x1 + 2,
                y0 = v317.y0 - 2,
                y1 = v317.y1 + 2
            };

            for i = v317.x0, v317.x1 do
                local v321 = i;

                for i2 = v317.y0, v317.y1 do
                    local v322;

                    if v320.x0 <= v321 and (v321 <= v320.x1 and v320.y0 <= i2) then
                        v322 = i2 <= v320.y1;
                    else
                        v322 = false;
                    end;

                    local v323;

                    if v322 then
                        v323 = i2;
                    else
                        local v324 = u111[(v321 + 512) * 1024 + (i2 + 512)];

                        if v324 then
                            v323 = i2;

                            for i3 in pairs(v324) do
                                if not (u114[i3] or u110[i3]) then
                                    if i3:GetAttribute("Covered") ~= true then
                                        u114[i3] = true;
                                        table.insert(u113, i3);
                                    end;
                                end;
                            end;
                        else
                            v323 = i2;
                        end;
                    end;
                end;
            end;
        end;
    end;

    local v325 = 0;

    while v325 < #u113 and os.clock() < v316 do
        v325 = v325 + 1;
        local v326 = u113[v325];

        if u114[v326] then
            u114[v326] = nil;

            if v326.alive then
                local v327, v328 = TileMath.WorldToGrid(v326.Position);
                local v329 = v327 // 8;
                local v330 = v328 // 8;
                local v331 = u120;
                local v332;

                if v331.x0 <= v329 and (v329 <= v331.x1 and v331.y0 <= v330) then
                    v332 = v330 <= v331.y1;
                else
                    v332 = false;
                end;

                if v332 then
                    build(v326);
                end;
            end;
        end;
    end;

    if v325 > 0 then
        local v333 = #u113;
        table.move(u113, v325 + 1, v333, 1);

        for i = v333, v333 - v325 + 1, -1 do
            u113[i] = nil;
            local _ = i;
        end;
    end;

    if u122 <= os_clock_ret then
        u122 = os_clock_ret + 0.5;

        for i, v in pairs(u110) do
            if v316 <= os.clock() then
                break;
            end;

            local v334 = u121;
            local bx = v.chunk.bx;
            local by = v.chunk.by;
            local v335;

            if v334.x0 <= bx and (bx <= v334.x1 and v334.y0 <= by) then
                v335 = by <= v334.y1;
            else
                v335 = false;
            end;

            if not v335 then
                release(i);
            end;
        end;

        for i, v in pairs(u109) do
            if v.live <= 0 then
                local v336 = u121;
                local bx = v.bx;
                local by = v.by;
                local v337;

                if v336.x0 <= bx and (bx <= v336.x1 and v336.y0 <= by) then
                    v337 = by <= v336.y1;
                else
                    v337 = false;
                end;

                if not v337 then
                    u109[i] = nil;
                    table.insert(u117, v.part);
                end;
            end;
        end;
    end;

    for i in pairs(u115) do
        local v338 = os_clock_ret - i.spawnStart;
        i.scale = v338 >= 0.63 and 1 or (v338 / 0.63) ^ 2;
        applyScale(i);

        if i.scale >= 1 then
            u115[i] = nil;
        end;
    end;

    local v339;

    if u123 then
        local v340 = (math.sin(os_clock_ret / 1.3 * 3.141592653589793 * 2) + 1) * 3 / 2;
        v339 = math.round(v340);
    else
        v339 = 0;
    end;

    u126 = v339;

    for _, v in pairs(u109) do
        if v.bob ~= u126 and v.live > 0 then
            local v341 = u120;
            local bx = v.bx;
            local by = v.by;
            local v342;

            if v341.x0 <= bx and (bx <= v341.x1 and v341.y0 <= by) then
                v342 = by <= v341.y1;
            else
                v342 = false;
            end;

            if v342 then
                v.bob = u126;
                local Position = v.part.Position;
                v.part.Position = Vector3.new(Position.X, v.y - u126 * u2, Position.Z);
            end;
        end;
    end;
end);
ConsumableUsed.OnClientEvent:Connect(function(p343: string, p344: number, p345: number, p346: number, p347: number, p348: number?) -- Line: 1120
    -- upvalues: WorldNames (copy), LocalPlayer (copy), Players (copy), playConsume (copy), flyConsumable (copy), TileMath (copy)
    if p343 ~= WorldNames.Current(LocalPlayer) then
        return;
    end;

    if typeof(p348) == "number" then
        local PlayerByUserId = Players:GetPlayerByUserId(p348);

        if PlayerByUserId then
            playConsume(p346, PlayerByUserId);
        end;

        return;
    end;

    local PlayerByUserId = Players:GetPlayerByUserId(p347);
    local v349 = PlayerByUserId and PlayerByUserId.Character and PlayerByUserId.Character.PrimaryPart;

    if not v349 then
        return;
    end;

    flyConsumable(p346, v349.Position, TileMath.GridToWorld(p344, p345, nil, TileMath.PlaneZ()));
end);