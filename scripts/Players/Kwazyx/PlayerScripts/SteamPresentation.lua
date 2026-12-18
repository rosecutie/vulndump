-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local ItemEffects = require(Shared:WaitForChild("ItemEffects"));
local SteamConfig = require(Shared:WaitForChild("SteamConfig"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local TileIndex = require(Shared:WaitForChild("TileIndex"));
local TileMath = require(Shared:WaitForChild("TileMath"));
local TileSprites = require(Shared:WaitForChild("TileSprites"));
local WorldNames = require(Shared:WaitForChild("WorldNames"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local SteamEvent = ReplicatedStorage:WaitForChild("Events"):WaitForChild("SteamEvent");
local FOREGROUND = TileConfig.Layers.FOREGROUND;
local Vector2_new_ret = Vector2.new(5.5, 9.5);
local u1 = SteamConfig.REVOLVER_MS / 1000;
local Vector2_new_ret2 = Vector2.new(0.1, 352.1);
local Vector2_new_ret3 = Vector2.new(31.9, 352.1);
local Vector2_new_ret4 = Vector2.new(31.8, 31.8);
local Vector2_new_ret5 = Vector2.new(-31.8, 31.8);
local Random_new_ret = Random.new();

local function worldPoint(p2: number, p3: number) -- Line: 47
    -- upvalues: TileMath (copy)
    return TileMath.GridToWorld(p2, p3) + Vector3.new(0, 0, 1.2);
end;

local function shown(p4: vector) -- Line: 52
    -- upvalues: PlayerGui (copy), Random_new_ret (copy), LocalPlayer (copy)
    local Attribute = PlayerGui:GetAttribute("GraphicDetail");

    if typeof(Attribute) == "number" and (Attribute < 1 and (Attribute <= 0 or Attribute < Random_new_ret:NextNumber())) then
        return false;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    return Character == nil and true or (Character.Position - p4).Magnitude <= 90;
end;

local function puff(p5: number, p6: number) -- Line: 60
    -- upvalues: TileMath (copy), shown (copy), ItemEffects (copy), Random_new_ret (copy)
    local v7 = TileMath.GridToWorld(p5, p6) + Vector3.new(0, 0, 1.2);

    if shown(v7) then
        ItemEffects.Emit(20, v7, Random_new_ret:NextNumber(0, 360), 20);
    end;
end;

local function burst(p8: number, p9: number, p10: number, p11) -- Line: 66
    -- upvalues: TileMath (copy), shown (copy), Random_new_ret (copy), ItemEffects (copy)
    local v12 = TileMath.GridToWorld(p8, p9) + Vector3.new(0, 0, 1.2);

    if not shown(v12) then
        return;
    end;

    local v13 = Random_new_ret:NextNumber(0, 360);

    for i = 1, p10 do
        ItemEffects.Emit(20, v12, v13 + i * 360 / p10 + Random_new_ret:NextNumber(-15, 15), Random_new_ret:NextNumber(p11.Min, p11.Max));
        local _ = i;
    end;
end;

local function charge(p14: number, p15: number) -- Line: 77
    -- upvalues: TileMath (copy), shown (copy), TileConfig (copy), Random_new_ret (copy), ItemEffects (copy)
    local v16 = TileMath.GridToWorld(p14, p15) + Vector3.new(0, 0, 1.2);

    if not shown(v16) then
        return;
    end;

    local v17 = TileConfig.TILE_SIZE_X / 32;

    for i = 1, 10 do
        local v18 = (i + Random_new_ret:NextNumber(-0.3, 0.3)) * 3.141592653589793 * 2 / 10;
        local math_cos_ret = math.cos(v18);
        local math_sin_ret = math.sin(v18);
        local v19 = v16 + Vector3.new(math_cos_ret, math_sin_ret, 0) * 24 * v17;
        ItemEffects.Emit(154, v19, math.deg(-v18) + 180, 40);
        local _ = i;
    end;
end;

local function sameWorld(p20) -- Line: 89
    -- upvalues: WorldNames (copy), LocalPlayer (copy)
    local v21;

    if typeof(p20) == "string" then
        v21 = p20 == WorldNames.Current(LocalPlayer);
    else
        v21 = false;
    end;

    return v21;
end;

local function flipped(p22) -- Line: 93
    -- upvalues: SteamConfig (copy)
    local Attribute = p22:GetAttribute("TileFlags");
    local v23;

    if typeof(Attribute) == "number" then
        v23 = bit32.band(Attribute, SteamConfig.FLIPPED) ~= 0;
    else
        v23 = false;
    end;

    return v23;
end;

local u24 = {};

local function setRevolverCones(p25: userdata, p26: boolean, p27: number) -- Line: 101
    -- upvalues: Vector2_new_ret3 (copy), Vector2_new_ret2 (copy), Vector2_new_ret5 (copy), Vector2_new_ret4 (copy)
    local v28;

    if p26 then
        v28 = Vector2_new_ret3;
    else
        v28 = Vector2_new_ret2;
    end;

    p25.ImageRectOffset = v28;
    local v29;

    if p26 then
        v29 = Vector2_new_ret5;
    else
        v29 = Vector2_new_ret4;
    end;

    p25.ImageRectSize = v29;
    p25.Size = UDim2.fromScale(p27, 1);
end;

local function resetRevolver(p30) -- Line: 107
    -- upvalues: u24 (copy), TileSprites (copy), SteamConfig (copy), Vector2_new_ret3 (copy), Vector2_new_ret2 (copy), Vector2_new_ret5 (copy), Vector2_new_ret4 (copy)
    u24[p30] = nil;

    if not p30.alive then
        return;
    end;

    local v31 = TileSprites.Get(p30);

    if v31 then
        v31 = v31:FindFirstChild("RevolverCones");
    end;

    if v31 and v31:IsA("ImageLabel") then
        local Attribute = p30:GetAttribute("TileFlags");
        local v32;

        if typeof(Attribute) == "number" then
            v32 = bit32.band(Attribute, SteamConfig.FLIPPED) ~= 0;
        else
            v32 = false;
        end;

        local v33;

        if v32 then
            v33 = Vector2_new_ret3;
        else
            v33 = Vector2_new_ret2;
        end;

        v31.ImageRectOffset = v33;
        local v34;

        if v32 then
            v34 = Vector2_new_ret5;
        else
            v34 = Vector2_new_ret4;
        end;

        v31.ImageRectSize = v34;
        v31.Size = UDim2.fromScale(1, 1);
    end;
end;

local u35 = {};

local function tileLabel(p36) -- Line: 132
    -- upvalues: TileSprites (copy)
    local v37 = TileSprites.Get(p36);

    if v37 then
        v37 = v37:FindFirstChild("ImageLabel");
    end;

    if v37 and v37:IsA("ImageLabel") then
        return v37;
    end;

    return nil;
end;

local function endShow(p38) -- Line: 138
    -- upvalues: u35 (copy), TileSprites (copy)
    local v39 = u35[p38];
    u35[p38] = nil;

    if v39 and v39.label.Parent then
        local v40 = TileSprites.Get(p38);

        if v40 then
            v40 = v40:FindFirstChild("ImageLabel");
        end;

        if not (v40 and v40:IsA("ImageLabel")) then
            v40 = nil;
        end;

        if v40 == v39.label then
            local label = v39.label;
            local label2 = v39.label;
            local position = v39.position;
            local anchor = v39.anchor;
            v39.label.Size = v39.size;
            label.Position = position;
            label2.AnchorPoint = anchor;
            v39.label.ImageRectOffset = v39.offset;
        end;
    end;
end;

local function startShow(p41: number, p42: number, p43: string, p44: number) -- Line: 146
    -- upvalues: TileIndex (copy), FOREGROUND (copy), u35 (copy), TileSprites (copy)
    local v45 = TileIndex.At(FOREGROUND, p41, p42);

    if not v45 or v45.id ~= p44 then
        return;
    end;

    if u35[v45] then
        local v46 = u35[v45];
        u35[v45] = nil;

        if v46 and v46.label.Parent then
            local v47 = TileSprites.Get(v45);

            if v47 then
                v47 = v47:FindFirstChild("ImageLabel");
            end;

            if not (v47 and v47:IsA("ImageLabel")) then
                v47 = nil;
            end;

            if v47 == v46.label then
                local label = v46.label;
                local label2 = v46.label;
                local position = v46.position;
                local anchor = v46.anchor;
                v46.label.Size = v46.size;
                label.Position = position;
                label2.AnchorPoint = anchor;
                v46.label.ImageRectOffset = v46.offset;
            end;
        end;
    end;

    local v48 = TileSprites.Get(v45);

    if v48 then
        v48 = v48:FindFirstChild("ImageLabel");
    end;

    if not (v48 and v48:IsA("ImageLabel")) then
        v48 = nil;
    end;

    if not v48 then
        return;
    end;

    u35[v45] = {
        kind = p43,
        label = v48,
        started = os.clock(),
        size = v48.Size,
        position = v48.Position,
        anchor = v48.AnchorPoint,
        offset = v48.ImageRectOffset
    };
end;

local function updateShows(p49: number) -- Line: 158
    -- upvalues: u35 (copy), TileSprites (copy), SteamConfig (copy)
    for i, v in pairs(u35) do
        local label = v.label;

        if i.alive and label.Parent then
            local v50 = TileSprites.Get(i);

            if v50 then
                v50 = v50:FindFirstChild("ImageLabel");
            end;

            if not (v50 and v50:IsA("ImageLabel")) then
                v50 = nil;
            end;

            if v50 == label then
                local v51 = p49 - v.started;

                if v.kind == "Stomp" then
                    local v52 = SteamConfig.STOMPER_MS / 1000 - v51;

                    if v52 <= 0 then
                        local v53 = u35[i];
                        u35[i] = nil;

                        if v53 and v53.label.Parent then
                            local v54 = TileSprites.Get(i);

                            if v54 then
                                v54 = v54:FindFirstChild("ImageLabel");
                            end;

                            if not (v54 and v54:IsA("ImageLabel")) then
                                v54 = nil;
                            end;

                            if v54 == v53.label then
                                local label2 = v53.label;
                                local label3 = v53.label;
                                local position = v53.position;
                                local anchor = v53.anchor;
                                v53.label.Size = v53.size;
                                label2.Position = position;
                                label3.AnchorPoint = anchor;
                                v53.label.ImageRectOffset = v53.offset;
                            end;
                        end;
                    else
                        local v55 = SteamConfig.StomperSquash(v52);
                        local size = v.size;
                        local position = v.position;
                        label.AnchorPoint = Vector2.new(0.5, 1);
                        label.Position = UDim2.new(position.X.Scale + size.X.Scale / 2, position.X.Offset + size.X.Offset / 2, position.Y.Scale + size.Y.Scale, position.Y.Offset + size.Y.Offset);
                        label.Size = UDim2.new(size.X.Scale, size.X.Offset, size.Y.Scale * v55, size.Y.Offset * v55);
                    end;
                elseif SteamConfig.LOOM_MS / 1000 <= v51 then
                    local v56 = u35[i];
                    u35[i] = nil;

                    if v56 and v56.label.Parent then
                        local v57 = TileSprites.Get(i);

                        if v57 then
                            v57 = v57:FindFirstChild("ImageLabel");
                        end;

                        if not (v57 and v57:IsA("ImageLabel")) then
                            v57 = nil;
                        end;

                        if v57 == v56.label then
                            local label2 = v56.label;
                            local label3 = v56.label;
                            local position = v56.position;
                            local anchor = v56.anchor;
                            v56.label.Size = v56.size;
                            label2.Position = position;
                            label3.AnchorPoint = anchor;
                            v56.label.ImageRectOffset = v56.offset;
                        end;
                    end;
                else
                    local v58 = v.offset - Vector2.new(SteamConfig.LoomStep(v51) * 32, 0);

                    if label.ImageRectOffset ~= v58 then
                        label.ImageRectOffset = v58;
                    end;
                end;
            else
                u35[i] = nil;
            end;
        else
            u35[i] = nil;
        end;
    end;
end;

local function spinRevolver(p59: number, p60: number) -- Line: 190
    -- upvalues: TileIndex (copy), FOREGROUND (copy), SteamConfig (copy), u24 (copy), u1 (copy)
    local v61 = TileIndex.At(FOREGROUND, p59, p60);

    if v61 and v61.id == SteamConfig.REVOLVER then
        u24[v61] = os.clock() + u1;
    end;
end;

local u62 = {};

local function glow(p63: number, p64: number) -- Line: 203
    -- upvalues: TileIndex (copy), FOREGROUND (copy), SteamConfig (copy), TileSprites (copy), u62 (copy)
    local v65 = TileIndex.At(FOREGROUND, p63, p64);

    if not v65 or v65.id ~= SteamConfig.SPIRIT_STORAGE then
        return;
    end;

    local u66 = TileSprites.Get(v65);

    if u66 then
        u66 = u66:FindFirstChild("ImageLabel");
    end;

    if not (u66 and u66:IsA("ImageLabel")) then
        return;
    end;

    local v67 = u62[u66];
    local u68;

    if v67 then
        u68 = v67.base;
    else
        u68 = u66.ImageRectOffset;
    end;

    local u69 = {};
    u62[u66] = {
        base = u68,
        token = u69
    };
    u66.ImageRectOffset = u68 + Vector2.new(32, 0);
    task.delay(1, function() -- Line: 214
        -- upvalues: u62 (ref), u66 (copy), u69 (copy), u68 (copy)
        local v70 = u62[u66];

        if not v70 or v70.token ~= u69 then
            return;
        end;

        u62[u66] = nil;

        if u66.Parent and u66.ImageRectOffset == u68 + Vector2.new(32, 0) then
            u66.ImageRectOffset = u68;
        end;
    end);
end;

SteamEvent.OnClientEvent:Connect(function(u71, p72, p73, p74, p75) -- Line: 223
    -- upvalues: WorldNames (copy), LocalPlayer (copy), TileIndex (copy), FOREGROUND (copy), SteamConfig (copy), u24 (copy), u1 (copy), startShow (copy), TileMath (copy), shown (copy), ItemEffects (copy), Random_new_ret (copy), burst (copy), charge (copy), glow (copy)
    local v76;

    if typeof(u71) == "string" then
        v76 = u71 == WorldNames.Current(LocalPlayer);
    else
        v76 = false;
    end;

    if not (v76 and (typeof(p73) == "number" and typeof(p74) == "number")) then
        return;
    end;

    if p72 ~= "Pulse" then
        if p72 == "Burst" then
            burst(p73, p74, 8, NumberRange.new(20, 60));

            return;
        end;

        if p72 == "Charge" then
            charge(p73, p74);
            glow(p73, p74);

            return;
        end;

        if p72 == "Explode" then
            burst(p73, p74, 16, NumberRange.new(40, 120));

            return;
        end;

        if p72 == "Loom" then
            local v77 = TileIndex.At(FOREGROUND, p73, p74);

            if v77 then
                v77 = v77.id;
            end;

            if v77 and SteamConfig.LOOMING[v77] then
                startShow(p73, p74, "Loom", v77);
            end;
        end;

        return;
    end;

    local v78 = TileIndex.At(FOREGROUND, p73, p74);

    if v78 and v78.id == SteamConfig.REVOLVER then
        u24[v78] = os.clock() + u1;
    end;

    startShow(p73, p74, "Stomp", SteamConfig.STOMPER);
    local v79 = TileMath.GridToWorld(p73, p74) + Vector3.new(0, 0, 1.2);

    if shown(v79) then
        ItemEffects.Emit(20, v79, Random_new_ret:NextNumber(0, 360), 20);
    end;

    if typeof(p75) ~= "table" then
        return;
    end;

    for i = 1, #p75 - 2, 3 do
        local u80 = p75[i];
        local u81 = p75[i + 1];
        local v82 = p75[i + 2];
        local v83;

        if typeof(u80) == "number" and (typeof(u81) == "number" and typeof(v82) == "number") then
            task.delay(v82 / 1000, function() -- Line: 233
                -- upvalues: u71 (copy), WorldNames (ref), LocalPlayer (ref), u80 (copy), u81 (copy), TileMath (ref), shown (ref), ItemEffects (ref), Random_new_ret (ref)
                local v84 = u71;
                local v85;

                if typeof(v84) == "string" then
                    v85 = v84 == WorldNames.Current(LocalPlayer);
                else
                    v85 = false;
                end;

                if v85 then
                    local v86 = TileMath.GridToWorld(u80, u81) + Vector3.new(0, 0, 1.2);

                    if shown(v86) then
                        ItemEffects.Emit(20, v86, Random_new_ret:NextNumber(0, 360), 20);
                    end;
                end;
            end);
            v83 = i;
        else
            v83 = i;
        end;
    end;
end);
local u87 = {};
local u88 = {};

local function spiritsOf(p89) -- Line: 260
    local Attribute = p89:GetAttribute("Spirits");

    return typeof(Attribute) ~= "number" and 0 or Attribute;
end;

local function aim(p90: table) -- Line: 265
    -- upvalues: u88 (copy), SteamConfig (copy), Vector2_new_ret (copy)
    local Attribute = p90.tile:GetAttribute("Spirits");
    local v91 = typeof(Attribute) ~= "number" and 0 or Attribute;
    u88[p90] = v91 > 20 and true or nil;
    local Attribute2 = p90.tile:GetAttribute("TileFlags");
    local v92;

    if typeof(Attribute2) == "number" then
        v92 = bit32.band(Attribute2, SteamConfig.FLIPPED) ~= 0;
    else
        v92 = false;
    end;

    local v93;

    if v92 then
        v93 = 32 - Vector2_new_ret.X;
    else
        v93 = Vector2_new_ret.X;
    end;

    p90.needle.Position = UDim2.fromOffset(v93, Vector2_new_ret.Y);

    if v91 <= 20 then
        local v94 = v91 * 360 / 20;

        if v92 then
            v94 = -v94;
        end;

        p90.needle.Rotation = v94;
    end;
end;

local function drop(p95) -- Line: 276
    -- upvalues: u87 (copy), u88 (copy)
    local v96 = u87[p95];

    if not v96 then
        return;
    end;

    u87[p95] = nil;
    u88[v96] = nil;

    if v96.needle.Parent then
        v96.needle:Destroy();
    end;
end;

local u97 = nil;

local function track(p98) -- Line: 287
    -- upvalues: SteamConfig (copy), u87 (copy), FOREGROUND (copy), u97 (ref), TileSprites (copy), AssetImages (copy), aim (copy)
    if p98.id ~= SteamConfig.SPIRIT_STORAGE or (u87[p98] or (p98.layer ~= FOREGROUND or p98.world ~= u97)) then
        return;
    end;

    local v99 = TileSprites.Get(p98);

    if not v99 then
        return;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "SpiritNeedle";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("particles.png");
    ImageLabel.ImageRectOffset = Vector2.new(64, 128);
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Size = UDim2.fromOffset(9.6, 9.6);
    ImageLabel.ZIndex = 5;
    ImageLabel.Parent = v99;
    local v100 = {
        tile = p98,
        needle = ImageLabel
    };
    u87[p98] = v100;
    aim(v100);
end;

local function watch(p101) -- Line: 309
    -- upvalues: u97 (ref), u87 (copy), u88 (copy), u24 (copy), resetRevolver (copy), u35 (copy), TileSprites (copy), TileIndex (copy), track (copy), FOREGROUND (copy)
    if p101 == u97 then
        return;
    end;

    u97 = p101;

    for i in pairs(u87) do
        local v102 = u87[i];

        if v102 then
            u87[i] = nil;
            u88[v102] = nil;

            if v102.needle.Parent then
                v102.needle:Destroy();
            end;
        end;
    end;

    for i in pairs(u24) do
        resetRevolver(i);
    end;

    for i in pairs(u35) do
        local v103 = u35[i];
        u35[i] = nil;

        if v103 and v103.label.Parent then
            local v104 = TileSprites.Get(i);

            if v104 then
                v104 = v104:FindFirstChild("ImageLabel");
            end;

            if not (v104 and v104:IsA("ImageLabel")) then
                v104 = nil;
            end;

            if v104 == v103.label then
                local label = v103.label;
                local label2 = v103.label;
                local position = v103.position;
                local anchor = v103.anchor;
                v103.label.Size = v103.size;
                label.Position = position;
                label2.AnchorPoint = anchor;
                v103.label.ImageRectOffset = v103.offset;
            end;
        end;
    end;

    if p101 then
        TileIndex.ForEach(track, p101, FOREGROUND);
    end;
end;

local u105 = TileIndex.Added(track);
local u108 = TileIndex.Removed(function(p106) -- Line: 319
    -- upvalues: u87 (copy), u88 (copy), u24 (copy)
    local v107 = u87[p106];

    if v107 then
        u87[p106] = nil;
        u88[v107] = nil;

        if v107.needle.Parent then
            v107.needle:Destroy();
        end;
    end;

    u24[p106] = nil;
end);
local u112 = TileIndex.Changed(function(p109: any, p110: string) -- Line: 323
    -- upvalues: u87 (copy), aim (copy)
    local v111 = u87[p109];

    if v111 and (p110 == "Spirits" or p110 == "TileFlags") then
        aim(v111);
    end;
end);
local u114 = TileIndex.WorldChanged(function(p113) -- Line: 327
    -- upvalues: watch (copy)
    watch(p113);
end);
watch(TileIndex.Current());
local u118 = TileSprites.OnBuilt(function(p115) -- Line: 332
    -- upvalues: SteamConfig (copy), u97 (ref), u87 (copy), TileSprites (copy), u88 (copy), track (copy)
    if p115.id ~= SteamConfig.SPIRIT_STORAGE or not (u97 and (p115.world == u97 and p115.alive)) then
        return;
    end;

    local v116 = u87[p115];

    if v116 and v116.needle.Parent == TileSprites.Get(p115) then
        return;
    end;

    local v117 = v116 and u87[p115];

    if v117 then
        u87[p115] = nil;
        u88[v117] = nil;

        if v117.needle.Parent then
            v117.needle:Destroy();
        end;
    end;

    track(p115);
end);
local u129 = RunService.Heartbeat:Connect(function() -- Line: 342
    -- upvalues: u35 (copy), updateShows (copy), u24 (copy), SteamConfig (copy), resetRevolver (copy), TileSprites (copy), Vector2_new_ret3 (copy), Vector2_new_ret2 (copy), Vector2_new_ret5 (copy), Vector2_new_ret4 (copy), u88 (copy)
    local os_clock_ret = os.clock();

    if next(u35) ~= nil then
        updateShows(os_clock_ret);
    end;

    for i, v in pairs(u24) do
        if i.alive and i.id == SteamConfig.REVOLVER then
            local v119 = v - os_clock_ret;

            if v119 <= 0 then
                resetRevolver(i);
            else
                local v120 = TileSprites.Get(i);

                if v120 then
                    v120 = v120:FindFirstChild("RevolverCones");
                end;

                if v120 and v120:IsA("ImageLabel") then
                    local RevolverSpin = SteamConfig.RevolverSpin;
                    local Attribute = i:GetAttribute("TileFlags");
                    local v121;

                    if typeof(Attribute) == "number" then
                        v121 = bit32.band(Attribute, SteamConfig.FLIPPED) ~= 0;
                    else
                        v121 = false;
                    end;

                    local v122, v123 = RevolverSpin(v119, v121);
                    local v124;

                    if v122 then
                        v124 = Vector2_new_ret3;
                    else
                        v124 = Vector2_new_ret2;
                    end;

                    v120.ImageRectOffset = v124;
                    local v125;

                    if v122 then
                        v125 = Vector2_new_ret5;
                    else
                        v125 = Vector2_new_ret4;
                    end;

                    v120.ImageRectSize = v125;
                    v120.Size = UDim2.fromScale(v123, 1);
                end;
            end;
        else
            u24[i] = nil;
        end;
    end;

    if next(u88) == nil then
        return;
    end;

    local v126 = workspace:GetServerTimeNow() * 1000 % 360;

    for i in pairs(u88) do
        local needle = i.needle;
        local Attribute = i.tile:GetAttribute("TileFlags");
        local v127;

        if typeof(Attribute) == "number" then
            v127 = bit32.band(Attribute, SteamConfig.FLIPPED) ~= 0;
        else
            v127 = false;
        end;

        local v128;

        if v127 then
            v128 = -v126;
        else
            v128 = v126;
        end;

        needle.Rotation = v128;
    end;
end);
script.Destroying:Once(function() -- Line: 371
    -- upvalues: u129 (copy), u105 (copy), u108 (copy), u112 (copy), u114 (copy), u118 (copy), watch (copy)
    u129:Disconnect();
    u105();
    u108();
    u112();
    u114();
    u118();
    watch(nil);
end);