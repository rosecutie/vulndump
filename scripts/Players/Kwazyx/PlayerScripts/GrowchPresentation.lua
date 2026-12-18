-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local TileIndex = require(Shared:WaitForChild("TileIndex"));
local TileMath = require(Shared:WaitForChild("TileMath"));
local WorldNames = require(Shared:WaitForChild("WorldNames"));
local WorldSprites = require(Shared:WaitForChild("WorldSprites"));
local LocalPlayer = Players.LocalPlayer;
local World = TileConfig.World;
local u1 = TileConfig.TILE_SIZE_X / 32;
local u2 = World.MinY + World.Height - 1;
local u3 = {
    [0] = Vector2.new(0, 0),
    [1] = Vector2.new(0.5, 0.5),
    [3] = Vector2.new(1, 0),
    [4] = Vector2.new(0, 0.5),
    [5] = Vector2.new(0.5, 0),
    [6] = Vector2.new(0, 1),
    [7] = Vector2.new(1, 1)
};
local u4 = nil;
local u5 = {};
local u6 = nil;

local function newLabel(p7: userdata, p8: string, p9: string, p10, p11: number, p12: boolean) -- Line: 59
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p8;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = p9;
    ImageLabel.ImageRectSize = p10;
    ImageLabel.Size = UDim2.fromOffset(p10.X * 2, p10.Y * 2);
    ImageLabel.ZIndex = p11;
    local v13;

    if p12 then
        v13 = Enum.ResamplerMode.Pixelated;
    else
        v13 = Enum.ResamplerMode.Default;
    end;

    ImageLabel.ResampleMode = v13;
    ImageLabel.Parent = p7;

    return ImageLabel;
end;

local function build() -- Line: 74
    -- upvalues: u1 (copy), AssetImages (copy), newLabel (copy), u5 (copy)
    local Part = Instance.new("Part");
    Part.Name = "TheGrowch";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(480 * u1, 500 * u1, 0.01);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2.new(960, 1000);
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.Brightness = 1;
    SurfaceGui.ClipsDescendants = true;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Parent = Part;
    local v14 = AssetImages.Get("groch_a.png");
    local v15 = AssetImages.Get("groch_b.png");
    local v16 = AssetImages.Get("groch_h.png");
    local v17 = AssetImages.Get("groch_l.png");

    for i, v in ipairs({ "leg0", "leg1", "body", "arm0", "arm1", "heart", "head" }) do
        local v18, v19;

        if v == "body" then
            v18 = Vector2.new(152, 145);
            v19 = v15;
        elseif v == "head" then
            v18 = Vector2.new(256, 256);
            v19 = v16;
        elseif v:sub(1, 3) == "arm" then
            v18 = Vector2.new(128, 180);
            v19 = v14;
        elseif v:sub(1, 3) == "leg" then
            v18 = Vector2.new(64, 64);
            v19 = v17;
        else
            v19 = AssetImages.Get("growch_heart.png");
            v18 = Vector2.new(52, 48);
        end;

        u5[v] = {
            label = newLabel(SurfaceGui, v, v19, v18, i, v == "heart"),
            image = v19,
            frame = Vector2.zero,
            size = v18
        };
    end;

    return Part;
end;

local function blit(p20: table, p21: number, p22: number, p23: number, p24: number, p25: number?, p26) -- Line: 117
    -- upvalues: u3 (copy)
    local size = p20.size;
    local Vector2_new_ret = Vector2.new(p21 * size.X, 0);

    if p20.label.ImageRectOffset ~= Vector2_new_ret then
        p20.label.ImageRectOffset = Vector2_new_ret;
    end;

    local v27 = u3[p24];
    local Vector2_new_ret2 = Vector2.new(p22 - v27.X * size.X + size.X / 2, p23 - v27.Y * size.Y + size.Y / 2);
    local v28 = p25 or 0;

    if v28 ~= 0 then
        local v29 = Vector2.new(p22, p23) + (p26 or Vector2.zero);
        local v30 = Vector2_new_ret2 - v29;
        local math_rad_ret = math.rad(v28);
        Vector2_new_ret2 = v29 + Vector2.new(v30.X * math.cos(math_rad_ret) - v30.Y * math.sin(math_rad_ret), v30.X * math.sin(math_rad_ret) + v30.Y * math.cos(math_rad_ret));
    end;

    p20.label.Position = UDim2.fromOffset((Vector2_new_ret2.X - -240) * 2, (Vector2_new_ret2.Y - -330) * 2);
    p20.label.Rotation = v28;
end;

local function placeHeart(p31: number, p32: number, p33: number) -- Line: 134
    -- upvalues: u5 (copy)
    local heart = u5.heart;
    heart.label.Visible = p33 > 0;

    if p33 <= 0 then
        return;
    end;

    local v34 = p33 * 4 + 14;
    heart.label.Size = UDim2.fromOffset(v34 * 2, v34 * 48 / 52 * 2);
    heart.label.Position = UDim2.fromOffset((p31 - 12 - -240) * 2, (p32 + 4 - -330) * 2);
end;

local u35 = {
    arm = 0,
    armSpeed = 60,
    leg0 = 0,
    leg1 = -8,
    speed0 = -20,
    speed1 = 20,
    head = 0,
    headSpeed = 6
};
local u36 = {
    swing = 0,
    speed = 60
};

local function stepAngry(p37: number) -- Line: 147
    -- upvalues: u35 (copy)
    local v38 = u35;
    v38.arm = v38.arm + v38.armSpeed * p37;

    if v38.arm > 45 then
        v38.arm = 45;
        v38.armSpeed = -90;
    elseif v38.arm < -45 then
        v38.arm = -45;
        v38.armSpeed = 90;
    end;

    v38.leg0 = v38.leg0 + v38.speed0 * p37;

    if v38.leg0 > 0 then
        v38.leg0 = 0;
        v38.speed0 = -20;
    elseif v38.leg0 < -8 then
        v38.leg0 = -8;
        v38.speed0 = 60;
    end;

    v38.leg1 = v38.leg1 + v38.speed1 * p37;

    if v38.leg1 > 0 then
        v38.leg1 = 0;
        v38.speed1 = -20;
    elseif v38.leg1 < -8 then
        v38.leg1 = -8;
        v38.speed1 = 60;
    end;

    v38.head = v38.head + v38.headSpeed * p37;

    if v38.head <= 6 then
        if v38.head < -6 then
            v38.head = -6;
            v38.headSpeed = 34;
        end;

        return;
    end;

    v38.head = 6;
    v38.headSpeed = -16;
end;

local function drawAngry(p39: number) -- Line: 159
    -- upvalues: u35 (copy), blit (copy), u5 (copy), placeHeart (copy)
    local v40 = u35;
    local v41 = -math.max(v40.leg0, v40.leg1);
    blit(u5.leg0, 0, -48, v41 + v40.leg0 + 28, 5);
    blit(u5.leg1, 1, 48, v41 + v40.leg1 + 28, 5);
    blit(u5.body, 0, 0, v41, 1);
    blit(u5.arm0, 0, 2, v41 - 93, 3, v40.arm, Vector2.new(-68, 39));
    blit(u5.arm1, 1, -2, v41 - 93, 0, v40.arm, Vector2.new(64, 40));
    placeHeart(0, v41, p39);
    blit(u5.head, 0, 20, v41 + v40.head - 100, 1);
end;

local function stepHappy(p42: number) -- Line: 171
    -- upvalues: u36 (copy)
    local v43 = u36;
    v43.swing = v43.swing + v43.speed * p42;

    if v43.swing <= 10 then
        if v43.swing < -50 then
            v43.swing = -50;
            v43.speed = 120;
        end;

        return;
    end;

    v43.swing = 10;
    v43.speed = -120;
end;

local function drawHappy(p44: number) -- Line: 177
    -- upvalues: u36 (copy), blit (copy), u5 (copy), placeHeart (copy)
    local swing = u36.swing;
    local v45 = swing < -20 and 0 or (swing + 20) * -0.25;
    local v46 = swing <= -20 and 0 or (swing + 20) * -0.5;
    blit(u5.leg0, 0, -48, v46 + v45 + 28, 5, -v45);
    blit(u5.leg1, 1, 48, v46 + v45 + 28, 5, v45);
    blit(u5.body, 0, 0, v46, 1);
    blit(u5.arm0, 2, -50, v46 - 16, 7, swing, Vector2.new(-32, -48));
    blit(u5.arm1, 3, 90, v46 - 16, 6, -swing, Vector2.new(32, -48));
    placeHeart(0, v46, p44);
    blit(u5.head, 1, 20, v46 + swing / 6 - 100, 1);
end;

local u47 = 32 * u1;
local Vector2_new_ret = Vector2.new(480, 0);
local u48 = WorldSprites.Layer("GrowchHearts");
local u49 = WorldSprites.Clock();
local u50 = {};
local u51 = 0;
local Random_new_ret = Random.new();

local function toStuds(p52: number, p53: number) -- Line: 206
    -- upvalues: World (copy), TileConfig (copy), u1 (copy), u2 (copy)
    return World.MinX * TileConfig.TILE_SIZE_X + (p52 - 16) * u1, u2 * TileConfig.TILE_SIZE_Y - (p53 - 16) * u1;
end;

local function clearHearts() -- Line: 211
    -- upvalues: u50 (copy), WorldSprites (copy)
    for _, v in ipairs(u50) do
        if v.sprite then
            WorldSprites.Release(v.sprite);
        end;
    end;

    table.clear(u50);
end;

local function throwHeart() -- Line: 218
    -- upvalues: WorldNames (copy), LocalPlayer (copy), Players (copy), World (copy), Random_new_ret (copy), TileConfig (copy), u1 (copy), u2 (copy), u50 (copy)
    local v54 = WorldNames.Current(LocalPlayer);
    local v55 = {};

    for _, v in ipairs(Players:GetPlayers()) do
        if v.Character and v.Character.PrimaryPart and (v54 and WorldNames.Current(v) == v54) then
            table.insert(v55, v);
        end;
    end;

    if #v55 == 0 then
        return;
    end;

    local v56 = World.Width * 32 / 2 + Random_new_ret:NextInteger(-40, 40);
    local v57 = World.Height * 32 / 2 + 6 + Random_new_ret:NextInteger(-80, -40);
    local v58 = {
        sprite = nil,
        vx = 0,
        vy = 0,
        age = 0,
        x = World.MinX * TileConfig.TILE_SIZE_X + (v56 - 16) * u1,
        y = u2 * TileConfig.TILE_SIZE_Y - (v57 - 16) * u1,
        target = v55[Random_new_ret:NextInteger(1, #v55)]
    };
    table.insert(u50, v58);
end;

local function stepHearts(p59: number, p60: boolean) -- Line: 231
    -- upvalues: u51 (ref), throwHeart (copy), u50 (copy), WorldSprites (copy), u49 (copy), u48 (copy), TileMath (copy), u1 (copy), Random_new_ret (copy), AssetImages (copy), Vector2_new_ret (copy), u47 (copy)
    if p60 and u51 <= p59 then
        u51 = p59 + 0.5;
        throwHeart();
    end;

    if #u50 == 0 then
        return;
    end;

    local v61, v62 = WorldSprites.Due(u49, p59, WorldSprites.Interval());

    if not v61 then
        return;
    end;

    local math_min_ret = math.min(v62, 0.1);
    WorldSprites.Fit(u48);
    local v63 = TileMath.PlaneZ() + 0.16;

    for i = #u50, 1, -1 do
        local v64 = u50[i];
        v64.age = v64.age + math_min_ret;
        local v65 = v64.target.Character and v64.target.Character.PrimaryPart;
        local v66;

        if v64.age >= 2 or not v65 then
            if v64.sprite then
                WorldSprites.Release(v64.sprite);
            end;

            table.remove(u50, i);
            v66 = i;
        else
            local v67 = v65.Position.X - v64.x;
            local v68 = v65.Position.Y - v64.y;
            local math_sqrt_ret = math.sqrt(v67 * v67 + v68 * v68);
            local math_max_ret = math.max(math_sqrt_ret, 0.01);

            if math_max_ret < 1 then
                if v64.sprite then
                    WorldSprites.Release(v64.sprite);
                end;

                table.remove(u50, i);
                v66 = i;
            else
                local v69 = (v64.age * 160 + 80) * u1;
                v64.vx = v67 / math_max_ret * v69 + Random_new_ret:NextNumber(-20, 20) * u1;
                v64.vy = v68 / math_max_ret * v69 + Random_new_ret:NextNumber(-20, 20) * u1;
                v64.x = v64.x + v64.vx * math_min_ret;
                v64.y = v64.y + v64.vy * math_min_ret;
                local v70 = v64.sprite or WorldSprites.Acquire(u48, v63, 0.5);
                v64.sprite = v70;

                if v70 then
                    WorldSprites.Look(v70, AssetImages.Get("particles.png"), Vector2_new_ret, Vector2.new(32, 32));
                    WorldSprites.Place(v70, v64.x, v64.y, u47, u47);
                    WorldSprites.Style(v70, 0, (math.max(0, (v64.age - 1.5) / 0.5)));
                    v66 = i;
                else
                    v66 = i;
                end;
            end;
        end;
    end;
end;

local function hide() -- Line: 274
    -- upvalues: u4 (ref), u6 (ref), clearHearts (copy)
    if u4 then
        u4.Parent = nil;
    end;

    u6 = nil;
    clearHearts();
end;

local function placePart(p71: userdata) -- Line: 282
    -- upvalues: World (copy), TileConfig (copy), u1 (copy), u2 (copy), TileMath (copy)
    local v72 = World.MinX * TileConfig.TILE_SIZE_X + (World.Width * 32 / 2 + -240 + 240 - 16) * u1;
    local v73 = u2 * TileConfig.TILE_SIZE_Y - (World.Height * 32 / 2 + 6 + -330 + 250 - 16) * u1;
    local v74 = TileMath.PlaneZ() + 0.07 - 0.005;
    local Vector3_new_ret = Vector3.new(v72, v73, v74);

    if p71.Position ~= Vector3_new_ret then
        p71.Position = Vector3_new_ret;
    end;
end;

RunService.RenderStepped:Connect(function(p75: number) -- Line: 292
    -- upvalues: TileIndex (copy), u6 (ref), u4 (ref), clearHearts (copy), build (copy), placePart (copy), stepHearts (copy), u36 (copy), drawHappy (copy), stepAngry (copy), drawAngry (copy)
    local v76 = TileIndex.World();
    local v77;

    if v76 then
        v77 = v76:GetAttribute("GrowchMood");
    else
        v77 = v76;
    end;

    if v77 ~= "angry" and v77 ~= "happy" then
        if u6 then
            if u4 then
                u4.Parent = nil;
            end;

            u6 = nil;
            clearHearts();
        end;

        return;
    end;

    local v78 = u4 or build();
    u4 = v78;
    placePart(v78);

    if u6 ~= v76 or v78.Parent == nil then
        u6 = v76;
        v78.Parent = workspace;
    end;

    local Attribute = v76:GetAttribute("GrowchHeart");
    local v79;

    if typeof(Attribute) == "number" then
        local math_floor_ret = math.floor(Attribute);
        v79 = math.clamp(math_floor_ret, 0, 11);
    else
        v79 = 0;
    end;

    local math_min_ret = math.min(p75, 0.1);
    stepHearts(os.clock(), v77 == "happy");

    if v77 ~= "happy" then
        stepAngry(math_min_ret);
        drawAngry(v79);

        return;
    end;

    local v80 = u36;
    v80.swing = v80.swing + v80.speed * math_min_ret;

    if v80.swing > 10 then
        v80.swing = 10;
        v80.speed = -120;
    elseif v80.swing < -50 then
        v80.swing = -50;
        v80.speed = 120;
    end;

    drawHappy(v79);
end);