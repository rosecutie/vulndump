-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared");
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local WolfPatrolMotion = require(Shared:WaitForChild("WolfPatrolMotion"));
local PetSprites = require(Shared:WaitForChild("PetSprites"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local u1 = PetSprites[2986];
local u2 = AssetImages.Get("flytopian_pets.png");
local u3 = { 0, 1, 0, 2 };
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;
local u4 = {};
local u5 = nil;

local function create() -- Line: 20
    -- upvalues: TILE_SIZE_X (copy), TILE_SIZE_Y (copy), u2 (copy)
    local Part = Instance.new("Part");
    Part.Name = "PatrollingWolf";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromScale(TILE_SIZE_X * 1.5, TILE_SIZE_Y * 1.5);
    BillboardGui.LightInfluence = 0;
    BillboardGui.Parent = Part;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Image = u2;
    ImageLabel.Parent = BillboardGui;

    return {
        part = Part,
        image = ImageLabel
    };
end;

local function refresh() -- Line: 39
    -- upvalues: u5 (ref), u4 (copy), LocalPlayer (copy), HttpService (copy), create (copy), RunService (copy), WolfPatrolMotion (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy), u3 (copy), u1 (copy)
    if u5 then
        u5:Disconnect();
        u5 = nil;
    end;

    for _, v in u4 do
        v.part:Destroy();
    end;

    table.clear(u4);
    local Attribute = LocalPlayer:GetAttribute("WolfPatrol");

    if typeof(Attribute) ~= "string" then
        return;
    end;

    local u6 = HttpService:JSONDecode(Attribute);

    for i in u6.routes do
        u4[i] = create();
    end;

    u5 = RunService.PreRender:Connect(function() -- Line: 50
        -- upvalues: LocalPlayer (ref), u6 (copy), u4 (ref), WolfPatrolMotion (ref), TILE_SIZE_X (ref), TILE_SIZE_Y (ref), u3 (ref), u1 (ref)
        local Character = LocalPlayer.Character;
        local v7;

        if Character then
            v7 = Character.PrimaryPart;
        else
            v7 = Character;
        end;

        if not (Character and (v7 and Character:GetAttribute("WorldName") == u6.name)) then
            for _, v in u4 do
                v.part.Parent = nil;
            end;

            return;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();
        local Position = v7.Position;

        for i, v in u6.routes do
            local v8 = u4[i];
            local v9, v10 = WolfPatrolMotion.Sample(v, u6.speed, ServerTimeNow);
            local v11 = Position.X / TILE_SIZE_X - v9;
            local v12 = Position.Y / TILE_SIZE_Y - v.y;
            local v13;

            if v11 * v10 > 0 and math.abs(v11) < 1.6 then
                v13 = math.abs(v12) < 0.8;
            else
                v13 = false;
            end;

            local v14 = v13 and 5 or u3[math.floor(ServerTimeNow * u6.speed * 5 + i) % #u3 + 1];
            v8.image.ImageRectOffset = Vector2.new(u1.x + (v14 + (v10 < 0 and 1 or 0)) * 32, u1.y);
            v8.image.ImageRectSize = Vector2.new(v10 * 32, 32);
            local image = v8.image;
            local v15;

            if v13 then
                v15 = Color3.fromRGB(255, 112, 86);
            else
                v15 = Color3.fromRGB(255, 224, 202);
            end;

            image.ImageColor3 = v15;
            v8.part.Position = Vector3.new(v9 * TILE_SIZE_X, (v.y + 0.25) * TILE_SIZE_Y, Position.Z + 0.1);

            if not v8.part.Parent then
                v8.part.Parent = workspace;
            end;
        end;
    end);
end;

LocalPlayer:GetAttributeChangedSignal("WolfPatrol"):Connect(refresh);
refresh();