-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local ItemAtlas = require(ReplicatedStorage.Shared.ItemAtlas);
local ItemTint = require(ReplicatedStorage.Shared.ItemTint);
local AssetImages = require(ReplicatedStorage.Shared.AssetImages);
local PetItems = require(ReplicatedStorage.Shared.PetItems);
local PetSprites = require(ReplicatedStorage.Shared.PetSprites);
local u1 = { "HairId", "ShirtId", "PantsId", "FeetId", "FaceItemId", "BackId", "HatId", "ChestId" };
local TopianRig = require(ReplicatedStorage.Character.TopianRig);
local PunchRenderer = require(ReplicatedStorage.Character.PunchRenderer);
local StaffVisibility = require(ReplicatedStorage.Shared.StaffVisibility);
local Zombie = require(ReplicatedStorage.Shared.Zombie);
local PIXEL_SIZE = TopianRig.PIXEL_SIZE;
local u2 = 30 * PIXEL_SIZE;
local u3 = 6 * PIXEL_SIZE;
local u4 = {};

local function destroyPet(p5: userdata) -- Line: 51
    -- upvalues: u4 (copy)
    local v6 = u4[p5];

    if v6 then
        v6.part:Destroy();
        u4[p5] = nil;
    end;
end;

local function createPet(p7: userdata, p8: userdata, p9: number) -- Line: 59
    -- upvalues: ItemAtlas (copy), PetItems (copy), AssetImages (copy), ItemTint (copy), PIXEL_SIZE (copy), u2 (copy), u3 (copy), u4 (copy)
    local v10 = ItemAtlas[p9];
    local v11 = PetItems[p9];

    if not (v10 and v11) then
        return nil;
    end;

    local v12 = 8;
    local v13 = 2;
    local v14 = typeof(v11) ~= "table";
    local v15, v16, v17;

    if typeof(v11) == "table" then
        v15 = AssetImages.Get("pet_atlas" .. v11.page .. ".png");
        v16 = Vector2.new(v11.x, v11.y);
        v17 = v11.frames;
        v12 = v11.fps or 8;
        v13 = v11.idle or 2;
    else
        v15 = AssetImages.Get(v10.iconSheet or v10.sheet);
        v16 = Vector2.new(v10.x, v10.y) + (v10.iconOffset or Vector2.zero);
        v17 = 1;
    end;

    local v18 = ItemTint.Resolve(v10, "icon");
    local v19 = v18 and v18.rainbow and (v18.rainbowRate or 2) or nil;
    local Part = Instance.new("Part");
    Part.Name = "PetFollower";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Position = p8.Position;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromScale(32 * PIXEL_SIZE, 32 * PIXEL_SIZE);
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 200;
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 0, 0.1);
    BillboardGui.Adornee = Part;
    BillboardGui.Parent = Part;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Image = v15;
    ImageLabel.ImageRectOffset = v16;
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ZIndex = 1;

    if v19 then
        ImageLabel.ImageColor3 = ItemTint.RainbowColor(os.clock(), v19);
    elseif v18 and v18.base then
        ImageLabel.ImageColor3 = v18.base;
    end;

    ImageLabel.Parent = BillboardGui;
    local v20;

    if v14 and (v18 and v18.hasOverlay) then
        v20 = Instance.new("ImageLabel");
        v20.Name = "PetOverlay";
        v20.BackgroundTransparency = 1;
        v20.Size = UDim2.fromScale(1, 1);
        v20.ResampleMode = Enum.ResamplerMode.Pixelated;
        v20.Image = v15;
        v20.ImageRectOffset = v16 + Vector2.new(32, 0);
        v20.ImageRectSize = Vector2.new(32, 32);
        v20.ImageColor3 = v18.overlay or ItemTint.WHITE;
        v20.ZIndex = ImageLabel.ZIndex + 1;
        v20.Parent = BillboardGui;
    else
        v20 = nil;
    end;

    Part.Parent = workspace;
    local v21 = {
        frame = 0,
        clock = 0,
        velocity = Vector3.new(0, 0, 0),
        ownerFacing = 1,
        facing = 1,
        id = p9,
        part = Part,
        label = ImageLabel,
        overlay = v20,
        rainbowRate = v19,
        rect = v16,
        frames = v17,
        fps = v12,
        idle = v13,
        position = p8.Position + Vector3.new(-u2, u3, 0),
        ownerLast = p8.Position,
        phase = math.random() * 10,
        mouth = {
            at = 0,
            center = p8.Position,
            mouth = Vector2.new(8, -16)
        }
    };
    u4[p7] = v21;

    return v21;
end;

local function applyRect(p22: table) -- Line: 135
    local v23 = p22.rect + Vector2.new(p22.frame * 32, 0);
    local label = p22.label;
    local v24;

    if p22.facing < 0 then
        v24 = v23 + Vector2.new(32, 0);
    else
        v24 = v23;
    end;

    label.ImageRectOffset = v24;
    p22.label.ImageRectSize = Vector2.new(p22.facing * 32, 32);
    local overlay = p22.overlay;

    if overlay then
        local v25 = v23 + Vector2.new(32, 0);

        if p22.facing < 0 then
            v25 = v25 + Vector2.new(32, 0);
        end;

        overlay.ImageRectOffset = v25;
        overlay.ImageRectSize = Vector2.new(p22.facing * 32, 32);
    end;
end;

local function setFacing(p26: table, p27: number) -- Line: 148
    -- upvalues: applyRect (copy)
    if p26.facing == p27 then
        return;
    end;

    p26.facing = p27;
    applyRect(p26);
end;

local function animate(p28: table, p29: boolean, p30: number) -- Line: 154
    -- upvalues: applyRect (copy)
    if p28.frames <= 1 then
        return;
    end;

    local v31;

    if p29 then
        v31 = p28.frames;
    else
        v31 = math.min(p28.frames, p28.idle);
    end;

    p28.clock = p28.clock + p30 * (not p29 and 2 or p28.fps);
    local v32 = math.floor(p28.clock) % v31;

    if v32 ~= p28.frame then
        p28.frame = v32;
        applyRect(p28);
    end;
end;

RunService.RenderStepped:Connect(function(p33) -- Line: 166
    -- upvalues: Players (copy), Zombie (copy), PetItems (copy), u1 (copy), StaffVisibility (copy), PetSprites (copy), u4 (copy), createPet (copy), u2 (copy), u3 (copy), PIXEL_SIZE (copy), applyRect (copy), animate (copy), ItemTint (copy), PunchRenderer (copy)
    local math_min_ret = math.min(p33, 0.1);
    local v34 = {};

    for _, v in ipairs(Players:GetPlayers()) do
        local Character = v.Character;
        local v35;

        if Character then
            v35 = Character:FindFirstChild("HumanoidRootPart");
        else
            v35 = Character;
        end;

        local v36;

        if Character then
            v36 = Zombie.Worn(Character, "HandId");
        else
            v36 = Character;
        end;

        local v37;

        if Character and (typeof(v36) ~= "number" or not PetItems[v36]) then
            v37 = v;

            for _, v2 in ipairs(u1) do
                local v38 = Zombie.Worn(Character, v2);

                if typeof(v38) == "number" and PetItems[v38] then
                    v36 = v38;
                    break;
                end;
            end;
        else
            v37 = v;
        end;

        if Character and (v35 and (typeof(v36) == "number" and (PetItems[v36] and not (StaffVisibility.HiddenFrom(v37, Players.LocalPlayer) or PetSprites[v36])))) then
            local v39 = false;

            for _, v2 in ipairs(u1) do
                local Attribute = Character:GetAttribute(v2);

                if typeof(Attribute) == "number" and PetSprites[Attribute] then
                    v39 = true;
                    break;
                end;
            end;

            if not v39 then
                v34[Character] = true;
                local v40 = u4[Character];

                if v40 and v40.id ~= v36 then
                    local v41 = u4[Character];

                    if v41 then
                        v41.part:Destroy();
                        u4[Character] = nil;
                        v40 = nil;
                    else
                        v40 = nil;
                    end;
                end;

                local v42 = v40 or createPet(Character, v35, v36);

                if v42 then
                    local v43 = v35.Position - v42.ownerLast;
                    v42.ownerLast = v35.Position;

                    if math.abs(v43.X) > 0.01 then
                        v42.ownerFacing = math.sign(v43.X);
                    end;

                    local v44 = v35.Position + Vector3.new(-v42.ownerFacing * u2, u3, 0);
                    local v45 = v44 - v42.position;

                    if v45.Magnitude > 40 then
                        v42.position = v44;
                        v42.velocity = Vector3.new(0, 0, 0);
                        v45 = Vector3.new(0, 0, 0);
                    end;

                    v42.velocity = v42.velocity + (v45 * 5 * 5 - v42.velocity * 2 * 5) * math_min_ret;
                    v42.position = v42.position + v42.velocity * math_min_ret;
                    local math_abs_ret = math.abs(v42.velocity.X);
                    local v46 = math_abs_ret > 1;
                    v42.phase = v42.phase + math_min_ret * (v46 and 12 or 3);
                    local v47;

                    if v46 then
                        if v42.frames > 1 then
                            v47 = 0;
                        else
                            local math_sin_ret = math.sin(v42.phase);
                            v47 = math.abs(math_sin_ret) * 3 * PIXEL_SIZE;
                        end;
                    else
                        v47 = math.sin(v42.phase) * 2 * PIXEL_SIZE;
                    end;

                    if math_abs_ret > 0.6 then
                        local math_sign_ret = math.sign(v42.velocity.X);

                        if v42.facing ~= math_sign_ret then
                            v42.facing = math_sign_ret;
                            applyRect(v42);
                        end;
                    elseif not v46 then
                        local v48 = v35.Position.X >= v42.position.X and 1 or -1;

                        if v42.facing ~= v48 then
                            v42.facing = v48;
                            applyRect(v42);
                        end;
                    end;

                    animate(v42, v46, math_min_ret);
                    local os_clock_ret = os.clock();

                    if v42.rainbowRate then
                        v42.label.ImageColor3 = ItemTint.RainbowColor(os_clock_ret, v42.rainbowRate);
                    end;

                    local v49 = v42.frames > 1 and 0 or math.clamp(v42.velocity.X * 0.8, -12, 12);
                    v42.label.Rotation = v49;

                    if v42.overlay then
                        v42.overlay.Rotation = v49;
                    end;

                    v42.part.Position = Vector3.new(v42.position.X, v42.position.Y + v47, v35.Position.Z);
                    v42.mouth.center = v42.part.Position;
                    v42.mouth.at = os_clock_ret;
                    PunchRenderer.PetMouths[Character] = v42.mouth;
                end;
            end;
        end;
    end;

    for i in pairs(u4) do
        if not v34[i] then
            local v50 = u4[i];

            if v50 then
                v50.part:Destroy();
                u4[i] = nil;
            end;
        end;
    end;
end);