-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameAudio = require(ReplicatedStorage.Shared.GameAudio);
local GraphicsSettings = require(ReplicatedStorage.Shared.GraphicsSettings);
local ShaderMaterials = require(ReplicatedStorage.Shared.ShaderMaterials);
local ItemAtlas = require(ReplicatedStorage.Shared.ItemAtlas);
local GuildLockArt = require(ReplicatedStorage.Shared:WaitForChild("GuildLockArt"));
local ItemIcon = require(ReplicatedStorage.Shared.ItemIcon);
local ItemTint = require(ReplicatedStorage.Shared.ItemTint);
local Kinematics2D = require(ReplicatedStorage.Shared.Kinematics2D);
local TileAnimations = require(ReplicatedStorage.Shared.TileAnimations);
local TileConfig = require(ReplicatedStorage.Shared.TileConfig);
local TileMath = require(ReplicatedStorage.Shared.TileMath);
local TileOpacityData = require(ReplicatedStorage.Shared.TileOpacityData);
local BlobInteriors = require(ReplicatedStorage.Shared.BlobInteriors);
local AssetImages = require(ReplicatedStorage.Shared.AssetImages);
local ScreenOverscan = require(ReplicatedStorage.Shared.ScreenOverscan);
local TileSprites = require(ReplicatedStorage.Shared.TileSprites);
local TileArtCodec = require(ReplicatedStorage.Shared.TileArtCodec);
local AdventureRules = require(ReplicatedStorage.Shared.AdventureRules);
local u1 = AssetImages.Get("blob_interiors.png");
local u2 = AssetImages.Get("backpack_icons.png");
local WorldNames = require(ReplicatedStorage.Shared.WorldNames);
local TileIndex = require(ReplicatedStorage.Shared.TileIndex);
local TileFeedCodec = require(ReplicatedStorage.Shared.TileFeedCodec);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local MinX = TileConfig.World.MinX;
local u3 = TileConfig.World.MinX + TileConfig.World.Width - 1;
local MinY = TileConfig.World.MinY;
local u4 = TileConfig.World.MinY + TileConfig.World.Height - 1;

local function keyOf(p5: number, p6: number) -- Line: 86
    return (p5 + 4096) * 8192 + (p6 + 4096);
end;

local u7 = { {}, {}, {} };
local u8 = {};
local u9 = {};
local u10 = {};
local u11 = {};
local u12 = {};
local u13 = {};
local u14 = nil;
local u15 = nil;
local u16 = nil;
local u17 = nil;
local u18 = {};
local u19 = {};
local u20 = {};

local function imageOf(p21: table) -- Line: 106
    local sprite = p21.sprite;

    if not sprite then
        return nil;
    end;

    if p21.boxed then
        sprite = sprite:FindFirstChild("ImageLabel");
    end;

    if sprite and sprite:IsA("ImageLabel") then
        return sprite;
    end;

    return nil;
end;

local bit32_bor_ret = bit32.bor(TileConfig.TileFlag.RED, TileConfig.TileFlag.GREEN, TileConfig.TileFlag.BLUE);
local u22 = {
    Color3.fromRGB(255, 60, 60),
    Color3.fromRGB(60, 255, 60),
    Color3.fromRGB(255, 255, 60),
    Color3.fromRGB(60, 60, 255),
    Color3.fromRGB(255, 60, 255),
    Color3.fromRGB(60, 255, 255),
    Color3.fromRGB(60, 60, 60)
};

local function paintTintOf(p23) -- Line: 125
    -- upvalues: u22 (copy), bit32_bor_ret (copy)
    local Attribute = p23:GetAttribute("TileFlags");

    if typeof(Attribute) ~= "number" or Attribute == 0 then
        return nil;
    end;

    local bit32_band_ret = bit32.band(Attribute, bit32_bor_ret);

    return u22[bit32.rshift(bit32_band_ret, 13)];
end;

local function applyRainbowColor(p24: table, p25: number) -- Line: 131
    -- upvalues: ItemTint (copy)
    local sprite = p24.sprite;

    if sprite then
        if p24.boxed then
            sprite = sprite:FindFirstChild("ImageLabel");
        end;

        if not (sprite and sprite:IsA("ImageLabel")) then
            sprite = nil;
        end;
    else
        sprite = nil;
    end;

    if not sprite then
        return;
    end;

    local v26 = ItemTint.RainbowColor(p25, 1, p24.x, p24.y);

    if p24.paintTint then
        v26 = ItemTint.Combine(v26, p24.paintTint);
    end;

    sprite.ImageColor3 = v26;
end;

local u27 = nil;
local u28 = 0;
local u29 = GraphicsSettings.TileShadows();
local u30 = GraphicsSettings.Shaders();
local u31 = 0;
local u32 = 0;

local function shaderProfile() -- Line: 145
    -- upvalues: ShaderMaterials (copy), u31 (ref)
    return ShaderMaterials.WeatherProfile(u31);
end;

local function chunkLightInfluence() -- Line: 149
    -- upvalues: u30 (ref), ShaderMaterials (copy), u31 (ref)
    return not u30 and 0 or ShaderMaterials.WeatherProfile(u31).lightInfluence;
end;

local u33 = (1 / 0);
local u34 = (1 / 0);
local u35 = {};

local function wrenchCell() -- Line: 163
    -- upvalues: LocalPlayer (copy), TileMath (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    if Character then
        return TileMath.WorldToGrid(Character.Position);
    end;

    return (1 / 0), (1 / 0);
end;

local function hideWrenchIndicator(p36: table) -- Line: 170
    -- upvalues: u35 (copy)
    local v37 = u35[p36];

    if v37 then
        v37.Visible = false;
        u35[p36] = nil;
    end;
end;

local function updateWrenchIndicator(p38: table) -- Line: 178
    -- upvalues: u35 (copy), LocalPlayer (copy), u33 (ref), u34 (ref), ItemAtlas (copy), u27 (ref), ItemIcon (copy)
    local sprite = p38.sprite;

    if not sprite or p38.layer ~= 1 then
        return;
    end;

    local v39 = u35[p38];

    if not v39 then
        if p38.boxed then
            v39 = sprite:FindFirstChild("WrenchIndicator");
        else
            v39 = nil;
        end;
    end;

    if LocalPlayer:GetAttribute("WrenchActive") ~= true or (math.abs(p38.x - u33) > 3 or math.abs(p38.y - u34) > 3) then
        if v39 then
            v39.Visible = false;
        end;

        u35[p38] = nil;

        return;
    end;

    local v40;

    if p38.id then
        v40 = ItemAtlas[p38.id];
    else
        v40 = nil;
    end;

    if not v40 or bit32.band(v40.editableType or 0, 2) == 0 then
        return;
    end;

    if not v39 then
        local v41 = u27(p38);

        if not v41 then
            return;
        end;

        v39 = ItemIcon.Sprite(v41, "tile_grid_overlay.png", Vector2.new(64, 0), 32, UDim2.fromScale(1, 1));
        v39.Name = "WrenchIndicator";
        v39.ZIndex = 5;
    end;

    v39.Visible = true;
    u35[p38] = v39;
end;

local function refreshWrench() -- Line: 201
    -- upvalues: u33 (ref), u34 (ref), LocalPlayer (copy), TileMath (copy), u35 (copy), u7 (copy), updateWrenchIndicator (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    local v42, v43;

    if Character then
        v42, v43 = TileMath.WorldToGrid(Character.Position);
    else
        v42 = (1 / 0);
        v43 = (1 / 0);
    end;

    u33 = v42;
    u34 = v43;
    local v44 = LocalPlayer:GetAttribute("WrenchActive") == true;

    for i, v in pairs(u35) do
        if not (v44 and (i.live and not (i.occluded or (math.abs(i.x - u33) > 3 or math.abs(i.y - u34) > 3)))) then
            v.Visible = false;
            u35[i] = nil;
        end;
    end;

    if not v44 or u33 == (1 / 0) then
        return;
    end;

    local v45 = u7[1];

    for i = u33 - 3, u33 + 3 do
        local v46 = i;

        for i2 = u34 - 3, u34 + 3 do
            local v47 = v45[(v46 + 4096) * 8192 + (i2 + 4096)];
            local v48;

            if v47 and (v47.live and (not v47.occluded and v47.sprite)) then
                updateWrenchIndicator(v47);
                v48 = i2;
            else
                v48 = i2;
            end;
        end;
    end;
end;

local u49 = LocalPlayer:GetAttributeChangedSignal("WrenchActive"):Connect(refreshWrench);

local function followWrench() -- Line: 228
    -- upvalues: LocalPlayer (copy), TileMath (copy), u33 (ref), u34 (ref), refreshWrench (copy)
    if LocalPlayer:GetAttribute("WrenchActive") ~= true then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    local v50, v51;

    if Character then
        v50, v51 = TileMath.WorldToGrid(Character.Position);
    else
        v50 = (1 / 0);
        v51 = (1 / 0);
    end;

    if v50 ~= u33 or v51 ~= u34 then
        refreshWrench();
    end;
end;

local function hasUserIdInCsv(p52: any, p53: number) -- Line: 238
    if typeof(p52) ~= "string" or p52 == "" then
        return false;
    end;

    local v54 = "," .. tostring(p53) .. ",";

    return string.find("," .. p52 .. ",", v54, 1, true) ~= nil;
end;

local function isViewerAdmin(p55: userdata) -- Line: 244
    return (p55:GetAttribute("StaffRole") == "FireflyTeam" or p55:GetAttribute("IsAdmin") == true) and true or p55:GetAttribute("Admin") == true;
end;

local function updateLockSprite(p56: any, p57: userdata?) -- Line: 249
    -- upvalues: ItemAtlas (copy), TileConfig (copy), GuildLockArt (copy), u8 (copy), LocalPlayer (copy)
    if not p56.alive then
        return;
    end;

    local Attribute = p56:GetAttribute("ItemId");
    local v58;

    if typeof(Attribute) == "number" then
        v58 = ItemAtlas[Attribute];
    else
        v58 = nil;
    end;

    if not (v58 and TileConfig.IsLock(Attribute)) then
        return;
    end;

    local v59 = TileConfig.IsWorldLock(Attribute);
    local v60 = Attribute == GuildLockArt.ID;
    local v61 = u8[p56];
    local v62;

    if v61 then
        if v60 then
            if v61.boxed and v61.sprite then
                v62 = v61.sprite:FindFirstChild("GuildCap");
            else
                v62 = nil;
            end;
        else
            v62 = v61.sprite;

            if v62 then
                if v61.boxed then
                    v62 = v62:FindFirstChild("ImageLabel");
                end;

                if not (v62 and v62:IsA("ImageLabel")) then
                    v62 = nil;
                end;
            else
                v62 = nil;
            end;
        end;
    else
        v62 = nil;
    end;

    if not (v62 and v62:IsA("ImageLabel")) then
        return;
    end;

    local UserId = LocalPlayer.UserId;
    local v63 = "Access_" .. tostring(UserId);
    local Attribute2 = p56:GetAttribute("LockOwnerUserId");

    if Attribute2 == nil then
        Attribute2 = p56:GetAttribute("OwnerUserId");
    end;

    if Attribute2 == nil and (v59 and p57) then
        Attribute2 = p57:GetAttribute("OwnerUserId");
    end;

    if typeof(Attribute2) ~= "number" or Attribute2 == 0 then
        Attribute2 = nil;
    end;

    local v64;

    if p56:GetAttribute(v63) == true or p56:GetAttribute("LockPublic") == true then
        v64 = true;
    else
        local Attribute3 = p56:GetAttribute("AccessUserIds");

        if typeof(Attribute3) == "string" and Attribute3 ~= "" then
            local v65 = "," .. tostring(UserId) .. ",";
            v64 = string.find("," .. Attribute3 .. ",", v65, 1, true) ~= nil;
        else
            v64 = false;
        end;

        if not v64 then
            if v59 and p57 ~= nil then
                if p57:GetAttribute(v63) == true then
                    v64 = true;
                else
                    local Attribute4 = p57:GetAttribute("AccessUserIds");

                    if typeof(Attribute4) == "string" and Attribute4 ~= "" then
                        local v66 = "," .. tostring(UserId) .. ",";
                        v64 = string.find("," .. Attribute4 .. ",", v66, 1, true) ~= nil;
                    else
                        v64 = false;
                    end;

                    if not v64 then
                        if v60 then
                            if p56:GetAttribute("GuildName") == nil or LocalPlayer:GetAttribute("GuildName") ~= p56:GetAttribute("GuildName") then
                                v64 = false;
                            else
                                v64 = (tonumber(LocalPlayer:GetAttribute("GuildRank")) or -1) >= (tonumber(p56:GetAttribute("GuildAccess")) or 3);
                            end;
                        else
                            v64 = v60;
                        end;
                    end;
                end;
            elseif v60 then
                if p56:GetAttribute("GuildName") == nil or LocalPlayer:GetAttribute("GuildName") ~= p56:GetAttribute("GuildName") then
                    v64 = false;
                else
                    v64 = (tonumber(LocalPlayer:GetAttribute("GuildRank")) or -1) >= (tonumber(p56:GetAttribute("GuildAccess")) or 3);
                end;
            else
                v64 = v60;
            end;
        end;
    end;

    if v60 then
        local v67 = LocalPlayer;
        local v68 = TileConfig.ResolveLockViewerColumn(Attribute2, UserId, v64, (v67:GetAttribute("StaffRole") == "FireflyTeam" or v67:GetAttribute("IsAdmin") == true) and true or v67:GetAttribute("Admin") == true);
        local v69 = GuildLockArt.Cap(v68) + Vector2.new(0.1, 0.1);

        if v62.ImageRectOffset ~= v69 then
            v62.ImageRectOffset = v69;
        end;

        return;
    end;

    local v70 = LocalPlayer;
    local v71 = TileConfig.LockAtlasOffset(v58.x, v58.y, Attribute2, UserId, v64, (v70:GetAttribute("StaffRole") == "FireflyTeam" or v70:GetAttribute("IsAdmin") == true) and true or v70:GetAttribute("Admin") == true);

    if Attribute == TileConfig.BUILDER_LOCK and p56:GetAttribute("BuildOnly") == true then
        v71 = v71 + Vector2.new(0, 32);
    end;

    if v62.ImageRectOffset ~= v71 then
        v62.ImageRectOffset = v71;
    end;
end;

local function untrackLockTile(p72) -- Line: 312
    -- upvalues: u20 (copy)
    u20[p72] = nil;
end;

local function clearLockTiles() -- Line: 316
    -- upvalues: u20 (copy)
    table.clear(u20);
end;

local function watchLockTile(p73) -- Line: 321
    -- upvalues: ItemAtlas (copy), u20 (copy), updateLockSprite (copy), u16 (ref)
    local id = p73.id;
    local v74;

    if id then
        v74 = ItemAtlas[id];
    else
        v74 = nil;
    end;

    if not v74 or v74.kind ~= 3 then
        return;
    end;

    u20[p73] = true;
    updateLockSprite(p73, u16);
end;

local function refreshAllLocks() -- Line: 329
    -- upvalues: u15 (ref), u20 (copy), updateLockSprite (copy), u16 (ref)
    if not u15 then
        return;
    end;

    for i in pairs(u20) do
        updateLockSprite(i, u16);
    end;
end;

local u76 = LocalPlayer.AttributeChanged:Connect(function(p75) -- Line: 336
    -- upvalues: u15 (ref), u20 (copy), updateLockSprite (copy), u16 (ref)
    if p75 == "IsAdmin" or (p75 == "Admin" or (p75 == "StaffRole" or (p75 == "GuildName" or p75 == "GuildRank"))) then
        if not u15 then
            return;
        end;

        for i in pairs(u20) do
            updateLockSprite(i, u16);
        end;
    end;
end);
local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
local UDim2_new_ret = UDim2.new();
local u77 = {};

local function sheetOpacity(p78: string) -- Line: 350
    -- upvalues: u77 (copy), TileOpacityData (copy)
    local v79 = u77[p78];

    if v79 then
        return v79;
    end;

    local v80 = TileOpacityData[p78];

    if not v80 then
        return nil;
    end;

    local cells = v80.cells;
    local v81 = {};

    for i = 1, #cells do
        local string_sub_ret = string.sub(cells, i, i);
        local v82 = tonumber(string_sub_ret, 16) or 0;
        local v83 = i;

        for i2 = 0, 3 do
            local bit32_lshift_ret = bit32.lshift(1, i2);
            local v84;

            if bit32.btest(v82, bit32_lshift_ret) then
                v81[(v83 - 1) * 4 + i2] = true;
                v84 = i2;
            else
                v84 = i2;
            end;
        end;
    end;

    u77[p78] = v81;

    return v81;
end;

local function covers(p85: table?) -- Line: 368
    -- upvalues: u32 (ref), UDim2_fromScale_ret (copy), UDim2_new_ret (copy), u1 (copy), BlobInteriors (copy), sheetOpacity (copy), TileOpacityData (copy)
    if not p85 or p85.hidden then
        return false;
    end;

    local sheet = p85.sheet;

    if not sheet then
        return false;
    end;

    if p85.checked == u32 then
        return p85.opaque;
    end;

    p85.checked = u32;
    local v86 = false;
    local sprite = p85.sprite;

    if sprite then
        if p85.boxed then
            sprite = sprite:FindFirstChild("ImageLabel");
        end;

        if not (sprite and sprite:IsA("ImageLabel")) then
            sprite = nil;
        end;
    else
        sprite = nil;
    end;

    local v87;

    if sprite == nil then
        v87 = false;
    else
        v87 = not p85.boxed;

        if not v87 then
            v87 = sprite.Visible;

            if v87 then
                if sprite.Size == UDim2_fromScale_ret then
                    v87 = sprite.Position == UDim2_new_ret;
                else
                    v87 = false;
                end;
            end;
        end;
    end;

    if sprite and (v87 and (sprite.ImageTransparency == 0 and sprite.Image == u1)) then
        local v88 = p85.id and BlobInteriors[p85.id];

        if v88 == nil then
            v86 = false;
        else
            v86 = v88.opaque;
        end;
    elseif sprite and (v87 and sprite.ImageTransparency == 0) then
        local ImageRectOffset = sprite.ImageRectOffset;
        local ImageRectSize = sprite.ImageRectSize;
        local v89 = sheetOpacity(sheet);

        if v89 and (math.abs(ImageRectSize.X) > 28 and math.abs(ImageRectSize.Y) > 28) then
            v86 = v89[(ImageRectOffset.Y + ImageRectSize.Y * 0.5) // 32 * TileOpacityData[sheet].columns + (ImageRectOffset.X + ImageRectSize.X * 0.5) // 32] == true;
        end;
    end;

    p85.opaque = v86;

    return v86;
end;

local function buried(p90: number, p91: number) -- Line: 395
    -- upvalues: u7 (copy), covers (copy)
    local v92 = u7[1];

    for i = -1, 1 do
        local v93 = i;

        for i2 = -1, 1 do
            if not covers(v92[(p90 + v93 + 4096) * 8192 + (p91 + i2 + 4096)]) then
                return false;
            end;

            local _ = i2;
        end;
    end;

    return true;
end;

local Vector2_new_ret = Vector2.new(32, 32);
local u94 = {};
local u95 = nil;
local u96 = 0;
local u97 = {};
local u98 = {};
local u99 = 0;
local u100 = {};
local u101 = {};
local u102 = {};
local u103 = 1;
local u104 = "";
local u105 = false;
local u106 = {};
local u107 = 1;
local u108 = 0;
local u109 = 0;

local function blockKey(p110: number, p111: number) -- Line: 458
    return (p110 + 512) * 1024 + (p111 + 512);
end;

local function blockOf(p112: table) -- Line: 462
    return (p112.x // 8 + 512) * 1024 + (p112.y // 8 + 512);
end;

local function chunkOverlap(p113: number, p114: number, p115: number) -- Line: 475
    -- upvalues: TileConfig (copy), TileMath (copy)
    if workspace:GetAttribute("ChunkOverlap") == false then
        return 0;
    end;

    local v116 = p114 == 1;
    local v117;

    if v116 then
        v117 = TileConfig.FOREGROUND_DEPTH;
    else
        v117 = TileConfig.BACKGROUND_DEPTH;
    end;

    local v118;

    if v116 then
        v118 = TileConfig.Layers.FOREGROUND;
    else
        v118 = TileConfig.Layers.BACKGROUND;
    end;

    local v119 = (TileMath.GridToWorld(0, 0, v118, p113).Z + v117 / 2) * 1000;

    return math.round(v119) / 1000 ~= p115 and 0 or TileConfig.TILE_SIZE_X / 64;
end;

local function chunkAt(p120: number, p121: number, p122: number, p123: number) -- Line: 485
    -- upvalues: u15 (ref), u94 (ref), u95 (ref), chunkOverlap (copy), TileConfig (copy), Vector2_new_ret (copy), u30 (ref), ShaderMaterials (copy), u31 (ref)
    local v124 = u15;

    if not v124 then
        return nil;
    end;

    local v125 = `{p120}:{p121}:{p122}:{p123}`;
    local v126 = u94[v125];

    if v126 then
        return v126;
    end;

    local v127 = u95;

    if not (v127 and v127.Parent) then
        v127 = Instance.new("Folder");
        v127.Name = "TileChunks";
        v127.Parent = workspace;
        u95 = v127;
    end;

    local Part = Instance.new("Part");
    Part.Name = "TileChunk";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    local v128 = chunkOverlap(v124.planeZ, p120, p123);
    Part.Size = Vector3.new(8 * TileConfig.TILE_SIZE_X + v128 * 2, 8 * TileConfig.TILE_SIZE_Y + v128 * 2, 0.02);
    Part.Position = Vector3.new((p121 * 8 + 3.5) * TileConfig.TILE_SIZE_X, (p122 * 8 + 3.5) * TileConfig.TILE_SIZE_Y, p123 - 0.01);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "ChunkSprite";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2_new_ret * 8;
    SurfaceGui.LightInfluence = not u30 and 0 or ShaderMaterials.WeatherProfile(u31).lightInfluence;
    SurfaceGui.Brightness = 1;
    SurfaceGui.ClipsDescendants = false;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = Part;
    Part.Parent = v127;
    local v129 = {
        live = 0,
        hosted = 0,
        shadows = nil,
        shadowPieces = nil,
        contacts = nil,
        key = v125,
        part = Part,
        gui = SurfaceGui,
        faceZ = p123,
        overlap = v128 > 0
    };
    u94[v125] = v129;

    return v129;
end;

local function chunkFor(p130: table) -- Line: 532
    -- upvalues: chunkAt (copy)
    return chunkAt(p130.layer, p130.x // 8, p130.y // 8, p130.tile.faceZ);
end;

local function addLive(p131: table, p132: number) -- Line: 538
    p131.live = p131.live + p132;
    local v133 = p131.live > 0;

    if p131.gui.Enabled ~= v133 then
        p131.gui.Enabled = v133;
    end;
end;

local function release(p134: table) -- Line: 545
    -- upvalues: u94 (ref)
    p134.hosted = p134.hosted - 1;

    if p134.hosted <= 0 and u94[p134.key] == p134 then
        u94[p134.key] = nil;
        p134.part:Destroy();
    end;
end;

local function setDrawn(p135: table, p136: boolean) -- Line: 554
    local sprite = p135.sprite;

    if not sprite or p135.drawn == p136 then
        return;
    end;

    p135.drawn = p136;
    local chunk = p135.chunk;

    if chunk and sprite:IsA("GuiObject") then
        sprite.Visible = p136;
        local v137 = p136 and 1 or -1;
        chunk.live = chunk.live + v137;
        local v138 = chunk.live > 0;

        if chunk.gui.Enabled ~= v138 then
            chunk.gui.Enabled = v138;
        end;

        local shadows = p135.shadows;

        if shadows then
            for _, v in ipairs(shadows) do
                v.label.Visible = p136;

                if v.chunk ~= chunk then
                    local chunk2 = v.chunk;
                    chunk2.live = chunk2.live + v137;
                    local v139 = chunk2.live > 0;

                    if chunk2.gui.Enabled ~= v139 then
                        chunk2.gui.Enabled = v139;
                    end;
                end;
            end;
        end;
    end;
end;

local u140 = { { 0, 0 }, { -1, 0 }, { 0, -1 }, { -1, -1 } };
local ImageLabel = Instance.new("ImageLabel");
ImageLabel.Name = "Shadow";
ImageLabel.BackgroundTransparency = 1;
ImageLabel.BorderSizePixel = 0;
ImageLabel.Size = UDim2.fromOffset(32, 32);
ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel.ImageColor3 = Color3.new(0, 0, 0);
ImageLabel.ImageTransparency = 0.5;
local u141 = {};
local u142 = 0;

local function orderOf(p143: string) -- Line: 607
    -- upvalues: u141 (copy), u142 (ref)
    local v144 = u141[p143];

    if not v144 then
        u142 = u142 + 1;
        v144 = u142;
        u141[p143] = v144;
    end;

    return v144;
end;

local function drawOrder(p145: table, p146: userdata) -- Line: 617
    -- upvalues: u141 (copy), u142 (ref), ItemAtlas (copy), UDim2_fromScale_ret (copy), UDim2_new_ret (copy)
    if not p145.boxed and p146:IsA("ImageLabel") then
        local Image = p146.Image;
        local v147 = u141[Image];

        if not v147 then
            u142 = u142 + 1;
            v147 = u142;
            u141[Image] = v147;
        end;

        return v147;
    end;

    local built = p145.built;
    local ImageLabel2 = p146:FindFirstChild("ImageLabel");

    if not (ImageLabel2 and ImageLabel2:IsA("ImageLabel")) then
        ImageLabel2 = nil;

        for _, v in ipairs(built or {}) do
            if v:IsA("ImageLabel") then
                ImageLabel2 = v;
                break;
            end;
        end;
    end;

    if not (ImageLabel2 and ImageLabel2:IsA("ImageLabel")) then
        return 1000;
    end;

    local v148;

    if p145.id then
        v148 = ItemAtlas[p145.id];
    else
        v148 = nil;
    end;

    local v149;

    if built == nil or (#built ~= 1 or (built[1] ~= ImageLabel2 or (ImageLabel2.Size ~= UDim2_fromScale_ret or ImageLabel2.Position ~= UDim2_new_ret))) then
        v149 = false;
    else
        if v148 then
            v148 = v148.seed;
        end;

        v149 = not v148;
    end;

    local v150;

    if v149 then
        local Image = ImageLabel2.Image;
        v150 = u141[Image];

        if not v150 then
            u142 = u142 + 1;
            local v151 = u142;
            u141[Image] = v151;

            return v151;
        end;
    else
        local Image = ImageLabel2.Image;
        local v152 = u141[Image];

        if not v152 then
            u142 = u142 + 1;
            v152 = u142;
            u141[Image] = v152;
        end;

        v150 = v152 + 1000;
    end;

    return v150;
end;

local function shadowFrame(p153: table) -- Line: 635
    -- upvalues: u29 (ref)
    local shadowPieces = p153.shadowPieces;

    if shadowPieces then
        return shadowPieces;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Shadows";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromOffset(256, 256);
    Frame.ClipsDescendants = true;
    Frame.ZIndex = 0;
    Frame.Visible = u29;
    local v154;

    if p153.overlap then
        Frame.Position = UDim2.fromOffset(1, 1);
        Frame.Size = UDim2.fromOffset(255, 255);
        v154 = Instance.new("Frame");
        v154.Name = "Pieces";
        v154.BackgroundTransparency = 1;
        v154.BorderSizePixel = 0;
        v154.Position = UDim2.fromOffset(-1, -1);
        v154.Size = UDim2.fromOffset(256, 256);
        v154.Parent = Frame;
    else
        v154 = Frame;
    end;

    Frame.Parent = p153.gui;
    p153.shadows = Frame;
    p153.shadowPieces = v154;

    return v154;
end;

local function dropShadows(p155: table) -- Line: 670
    -- upvalues: u94 (ref)
    local shadows = p155.shadows;

    if not shadows then
        return;
    end;

    p155.shadows = nil;

    for _, v in ipairs(shadows) do
        if p155.drawn and v.chunk ~= p155.chunk then
            local chunk = v.chunk;
            chunk.live = chunk.live + -1;
            local v156 = chunk.live > 0;

            if chunk.gui.Enabled ~= v156 then
                chunk.gui.Enabled = v156;
            end;
        end;

        v.label:Destroy();
        local chunk = v.chunk;
        chunk.hosted = chunk.hosted - 1;

        if chunk.hosted <= 0 and u94[chunk.key] == chunk then
            u94[chunk.key] = nil;
            chunk.part:Destroy();
        end;
    end;
end;

local function styleShadowLabel(p157: userdata) -- Line: 681
    -- upvalues: u30 (ref), ShaderMaterials (copy), u31 (ref)
    if not u30 then
        p157.ResampleMode = Enum.ResamplerMode.Pixelated;
        p157.ImageColor3 = Color3.new(0, 0, 0);
        p157.ImageTransparency = 0.5;

        return;
    end;

    local v158 = ShaderMaterials.WeatherProfile(u31);
    p157.ResampleMode = Enum.ResamplerMode.Default;
    p157.ImageColor3 = v158.shadowColor;
    p157.ImageTransparency = math.clamp(1 - v158.shadowAlpha, 0.42, 0.72);
end;

local u159 = { {
        dx = 0,
        dy = 0,
        x = 0,
        y = 4,
        w = 28,
        h = 28
    }, {
        dx = -1,
        dy = 0,
        x = 28,
        y = 4,
        w = 4,
        h = 28
    }, {
        dx = -1,
        dy = -1,
        x = 28,
        y = 0,
        w = 4,
        h = 4
    }, {
        dx = 0,
        dy = -1,
        x = 0,
        y = 0,
        w = 28,
        h = 4
    } };

local function contactTarget(p160: table, p161: number, p162: number) -- Line: 721
    -- upvalues: u7 (copy), ItemAtlas (copy), TileFeedCodec (copy)
    local v163 = u7[1][(p160.x + p161 + 4096) * 8192 + (p160.y + p162 + 4096)];

    if not (v163 and (not v163.hidden and (v163.chunk and v163.sprite))) then
        return nil;
    end;

    if v163.id == p160.id then
        return nil;
    end;

    local v164;

    if v163.id then
        v164 = ItemAtlas[v163.id];
    else
        v164 = nil;
    end;

    if not v164 or v164.seed then
        return nil;
    end;

    if p160.id == TileFeedCodec.DISPLAY_BOX and v163.tile.faceZ ~= p160.tile.faceZ then
        return nil;
    end;

    return v163;
end;

local function contactMask(p165: table) -- Line: 734
    -- upvalues: ItemAtlas (copy), covers (copy), u159 (copy), contactTarget (copy)
    if p165.layer ~= 1 or not (p165.chunk and (p165.built and not p165.hidden)) then
        return 0;
    end;

    local v166;

    if p165.id then
        v166 = ItemAtlas[p165.id];
    else
        v166 = nil;
    end;

    if not v166 or v166.seed then
        return 0;
    end;

    local collisionType = v166.collisionType;

    if collisionType == 1 or (collisionType == 4 or covers(p165)) then
        return 0;
    end;

    local v167 = 0;

    for i = 2, #u159 do
        local v168 = u159[i];
        local v169;

        if contactTarget(p165, v168.dx, v168.dy) then
            v167 = v167 + bit32.lshift(1, i);
            v169 = i;
        else
            v169 = i;
        end;
    end;

    return v167;
end;

local function contactFrame(p170: table) -- Line: 751
    -- upvalues: u29 (ref)
    local contacts = p170.contacts;

    if contacts then
        return contacts;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "ContactShadows";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromOffset(256, 256);
    Frame.ZIndex = 100000;
    Frame.Visible = u29;
    Frame.Parent = p170.gui;
    p170.contacts = Frame;

    return Frame;
end;

local function subRect(p171: userdata, p172: number, p173: number, p174: number, p175: number) -- Line: 767
    local ImageRectSize = p171.ImageRectSize;
    local v176 = ImageRectSize.X / 32;
    local v177 = ImageRectSize.Y / 32;

    return p171.ImageRectOffset + Vector2.new(p172 * v176, p173 * v177), Vector2.new(p174 * v176, p175 * v177);
end;

local function makeCutShadows(p178: table, p179: table, p180: table, p181: number) -- Line: 774
    -- upvalues: u159 (copy), MinX (copy), MinY (copy), u7 (copy), chunkAt (copy), u29 (ref), shadowFrame (copy), ImageLabel (copy), u141 (copy), u142 (ref), styleShadowLabel (copy)
    local v182 = {};

    for i, v in ipairs(u159) do
        local bit32_lshift_ret = bit32.lshift(1, i);
        local bit32_btest_ret = bit32.btest(p181, bit32_lshift_ret);
        local v183 = p178.x + v.dx;
        local v184 = p178.y + v.dy;

        if v183 >= MinX and v184 >= MinY then
            local v185;

            if bit32_btest_ret then
                v185 = u7[1][(v183 + 4096) * 8192 + (v184 + 4096)];

                if v185 then
                    v185 = v185.chunk;
                end;
            elseif v.dx == 0 and v.dy == 0 then
                v185 = p179;
            else
                v185 = chunkAt(p178.layer, v183 // 8, v184 // 8, p179.faceZ);
            end;

            if v185 then
                local v186;

                if bit32_btest_ret then
                    v186 = v185.contacts;

                    if not v186 then
                        v186 = Instance.new("Frame");
                        v186.Name = "ContactShadows";
                        v186.BackgroundTransparency = 1;
                        v186.BorderSizePixel = 0;
                        v186.Size = UDim2.fromOffset(256, 256);
                        v186.ZIndex = 100000;
                        v186.Visible = u29;
                        v186.Parent = v185.gui;
                        v185.contacts = v186;
                    end;
                else
                    v186 = shadowFrame(v185);
                end;

                local UDim2_fromOffset_ret = UDim2.fromOffset(v183 % 8 * 32 + v.x, (7 - v184 % 8) * 32 + v.y);
                local v187 = v.x + v.dx * 32 + 4;
                local v188 = v.y - v.dy * 32 - 4;
                local v189 = v;

                for _, v2 in ipairs(p180) do
                    local v190 = ImageLabel:Clone();
                    v190.Image = v2.Image;
                    local w = v189.w;
                    local h = v189.h;
                    local ImageRectSize = v2.ImageRectSize;
                    local v191 = ImageRectSize.X / 32;
                    local v192 = ImageRectSize.Y / 32;
                    local v193 = v2.ImageRectOffset + Vector2.new(v187 * v191, v188 * v192);
                    local Vector2_new_ret2 = Vector2.new(w * v191, h * v192);
                    v190.ImageRectOffset = v193;
                    v190.ImageRectSize = Vector2_new_ret2;
                    v190.Size = UDim2.fromOffset(v189.w, v189.h);
                    v190.Position = UDim2_fromOffset_ret;
                    local Image = v2.Image;
                    local v194 = u141[Image];

                    if not v194 then
                        u142 = u142 + 1;
                        v194 = u142;
                        u141[Image] = v194;
                    end;

                    v190.ZIndex = v194;
                    styleShadowLabel(v190);
                    v190.Visible = p178.drawn;
                    v190.Parent = v186;
                    v185.hosted = v185.hosted + 1;

                    if p178.drawn and v185 ~= p179 then
                        v185.live = v185.live + 1;
                        local v195 = v185.live > 0;

                        if v185.gui.Enabled ~= v195 then
                            v185.gui.Enabled = v195;
                        end;
                    end;

                    table.insert(v182, {
                        label = v190,
                        chunk = v185
                    });
                end;
            end;
        end;
    end;

    p178.shadows = v182;
end;

local function makeShadows(p196: table) -- Line: 814
    -- upvalues: dropShadows (copy), ItemAtlas (copy), TileOpacityData (copy), TileConfig (copy), covers (copy), contactMask (copy), makeCutShadows (copy), u140 (copy), MinX (copy), MinY (copy), chunkAt (copy), shadowFrame (copy), ImageLabel (copy), u141 (copy), u142 (ref), styleShadowLabel (copy)
    dropShadows(p196);
    p196.contact = 0;
    local chunk = p196.chunk;
    local built = p196.built;

    if not (chunk and (built and p196.layer == 1)) then
        return;
    end;

    local v197 = nil;

    for _, v in ipairs(built) do
        if v:IsA("ImageLabel") and v:GetAttribute("Shadow") == true then
            v197 = v197 or {};
            table.insert(v197, v);
        end;
    end;

    if not v197 then
        local v198;

        if p196.id then
            v198 = ItemAtlas[p196.id];
        else
            v198 = nil;
        end;

        local sprite = p196.sprite;

        if sprite then
            if p196.boxed then
                sprite = sprite:FindFirstChild("ImageLabel");
            end;

            if not (sprite and sprite:IsA("ImageLabel")) then
                sprite = nil;
            end;
        else
            sprite = nil;
        end;

        if v198 and (sprite and (not v198.seed and (v198.sheet and (TileOpacityData[v198.sheet] and (v198.collisionType == 1 or (v198.collisionType == 2 or v198.collisionType == 4)))))) then
            v197 = v198.kind ~= 3 and (v198.kind ~= 99 and not (bit32.btest(v198.editableType or 0, TileConfig.EditType.NO_SHADOW) or (sprite.ImageRectSize.X == 0 or covers(p196)))) and { sprite } or v197;
        end;
    end;

    local v199 = contactMask(p196);
    p196.contact = v199;

    if not v197 then
        return;
    end;

    if v199 ~= 0 then
        for _, v in ipairs(v197) do
            if v.ImageRectSize.X == 0 or v.ImageRectSize.Y == 0 then
                v199 = 0;
            end;
        end;

        if v199 ~= 0 then
            makeCutShadows(p196, chunk, v197, v199);

            return;
        end;
    end;

    local x = p196.x;
    local y = p196.y;
    local v200 = x % 8;
    local v201 = 7 - y % 8;
    local v202 = {};

    for _, v in ipairs(u140) do
        local v203 = v[1];
        local v204 = v[2];

        if not (v203 == -1 and (v200 ~= 0 or x - 1 < MinX) or v204 == -1 and (y % 8 ~= 0 or y - 1 < MinY)) then
            local v205;

            if v203 == 0 and v204 == 0 then
                v205 = chunk;
            else
                v205 = chunkAt(p196.layer, x // 8 + v203, y // 8 + v204, chunk.faceZ);
            end;

            if v205 then
                local v206 = shadowFrame(v205);
                local UDim2_fromOffset_ret = UDim2.fromOffset((v200 - v203 * 8) * 32 - 4, (v201 + v204 * 8) * 32 + 4);

                for _, v2 in ipairs(v197) do
                    local v207 = ImageLabel:Clone();
                    v207.Image = v2.Image;
                    v207.ImageRectOffset = v2.ImageRectOffset;
                    v207.ImageRectSize = v2.ImageRectSize;
                    v207.Position = UDim2_fromOffset_ret;
                    local Image = v2.Image;
                    local v208 = u141[Image];

                    if not v208 then
                        u142 = u142 + 1;
                        v208 = u142;
                        u141[Image] = v208;
                    end;

                    v207.ZIndex = v208;
                    styleShadowLabel(v207);
                    v207.Visible = p196.drawn;
                    v207.Parent = v206;
                    v205.hosted = v205.hosted + 1;

                    if p196.drawn and v205 ~= chunk then
                        v205.live = v205.live + 1;
                        local v209 = v205.live > 0;

                        if v205.gui.Enabled ~= v209 then
                            v205.gui.Enabled = v209;
                        end;
                    end;

                    table.insert(v202, {
                        label = v207,
                        chunk = v205
                    });
                end;
            end;
        end;
    end;

    p196.shadows = v202;
end;

local u210 = { { 1, 0 }, { 0, 1 }, { 1, 1 } };

local function refreshContacts(p211: number, p212: number) -- Line: 888
    -- upvalues: u7 (copy), u210 (copy), contactMask (copy), makeShadows (copy)
    local v213 = u7[1];

    for _, v in ipairs(u210) do
        local v214 = v213[(p211 + v[1] + 4096) * 8192 + (p212 + v[2] + 4096)];

        if v214 and (v214.chunk and (v214.built and contactMask(v214) ~= v214.contact)) then
            makeShadows(v214);
        end;
    end;
end;

local UDim2_fromOffset_ret = UDim2.fromOffset(32, 32);

local function cellPosition(p215: table) -- Line: 907
    return UDim2.fromOffset(p215.x % 8 * 32, (7 - p215.y % 8) * 32);
end;

local function newFrame(p216: table) -- Line: 911
    -- upvalues: UDim2_fromOffset_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p216.tile.Name;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2_fromOffset_ret;
    Frame.Position = UDim2.fromOffset(p216.x % 8 * 32, (7 - p216.y % 8) * 32);
    Frame.Visible = false;

    return Frame;
end;

local function placeLoose(p217: table, p218: userdata) -- Line: 923
    -- upvalues: UDim2_fromOffset_ret (copy)
    p218.Size = UDim2_fromOffset_ret;
    p218.Position = UDim2.fromOffset(p217.x % 8 * 32, (7 - p217.y % 8) * 32);
    p218.Visible = p217.drawn;
end;

u27 = function(p219: table) -- Line: 929
    -- upvalues: UDim2_fromOffset_ret (copy), UDim2_fromScale_ret (copy), UDim2_new_ret (copy), u9 (copy), u10 (copy), u11 (copy), u12 (copy), u13 (copy), TileSprites (copy)
    local sprite = p219.sprite;
    local chunk = p219.chunk;

    if p219.boxed or not (sprite and (chunk and sprite:IsA("ImageLabel"))) then
        if sprite and sprite:IsA("GuiObject") then
            return sprite;
        end;

        return nil;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = p219.tile.Name;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2_fromOffset_ret;
    Frame.Position = UDim2.fromOffset(p219.x % 8 * 32, (7 - p219.y % 8) * 32);
    Frame.Visible = false;
    Frame.Visible = sprite.Visible;
    Frame.ZIndex = sprite.ZIndex;
    sprite.Size = UDim2_fromScale_ret;
    sprite.Position = UDim2_new_ret;
    sprite.ZIndex = 2;
    sprite.Visible = true;
    sprite.Parent = Frame;
    Frame.Parent = chunk.gui;
    p219.sprite = Frame;
    p219.boxed = true;

    for _, v in ipairs({
        u9,
        u10,
        u11,
        u12,
        u13
    }) do
        if v[sprite] == p219 then
            v[sprite] = nil;
            v[Frame] = p219;
        end;
    end;

    TileSprites.Set(p219.tile, Frame);

    return Frame;
end;

TileSprites.SetBoxer(function(p220) -- Line: 958
    -- upvalues: u8 (copy), u27 (ref)
    local v221 = u8[p220];

    if v221 then
        return u27(v221);
    end;

    return nil;
end);

local function syncBoundBadge(p222: table) -- Line: 965
    -- upvalues: u27 (ref), u2 (copy)
    local sprite = p222.sprite;

    if not sprite then
        return;
    end;

    if p222.tile:GetAttribute("TileBound") ~= true then
        local v223 = p222.boxed and sprite:FindFirstChild("BoundBadge");

        if v223 then
            v223:Destroy();
        end;

        return;
    end;

    if not p222.boxed then
        sprite = u27(p222);
    end;

    if not sprite then
        return;
    end;

    if sprite:FindFirstChild("BoundBadge") then
        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "BoundBadge";
    Frame.AnchorPoint = Vector2.new(1, 0);
    Frame.Position = UDim2.fromOffset(32, 0);
    Frame.Size = UDim2.fromOffset(12, 12);
    Frame.BackgroundColor3 = Color3.fromRGB(24, 18, 10);
    Frame.BackgroundTransparency = 0.2;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 7;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Icon";
    ImageLabel2.Size = UDim2.fromOffset(10, 10);
    ImageLabel2.Position = UDim2.fromOffset(1, 1);
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.BorderSizePixel = 0;
    ImageLabel2.Image = u2;
    ImageLabel2.ImageRectOffset = Vector2.new(16, 0);
    ImageLabel2.ImageRectSize = Vector2.new(16, 16);
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = 8;
    ImageLabel2.Parent = Frame;
    Frame.Parent = sprite;
end;

local function afterBuild(p224: table) -- Line: 1003
    -- upvalues: drawOrder (copy), makeShadows (copy), refreshContacts (copy), u9 (copy), u12 (copy), u20 (copy), updateLockSprite (copy), u16 (ref), ItemTint (copy)
    local sprite = p224.sprite;
    p224.checked = -1;
    local v225 = drawOrder(p224, sprite);

    if sprite.ZIndex ~= v225 then
        sprite.ZIndex = v225;
    end;

    makeShadows(p224);

    if p224.layer == 1 then
        refreshContacts(p224.x, p224.y);
    end;

    if u9[sprite] == p224 then
        local v226;

        if sprite:FindFirstChild("FireOverlay") then
            v226 = p224;
        else
            v226 = nil;
        end;

        u12[sprite] = v226;
    end;

    if u20[p224.tile] then
        updateLockSprite(p224.tile, u16);
    end;

    if p224.rainbow then
        local os_clock_ret = os.clock();
        local sprite2 = p224.sprite;

        if sprite2 then
            if p224.boxed then
                sprite2 = sprite2:FindFirstChild("ImageLabel");
            end;

            if not (sprite2 and sprite2:IsA("ImageLabel")) then
                sprite2 = nil;
            end;
        else
            sprite2 = nil;
        end;

        if not sprite2 then
            return;
        end;

        local v227 = ItemTint.RainbowColor(os_clock_ret, 1, p224.x, p224.y);

        if p224.paintTint then
            v227 = ItemTint.Combine(v227, p224.paintTint);
        end;

        sprite2.ImageColor3 = v227;
    end;
end;

local function buildArt(p228: table) -- Line: 1018
    -- upvalues: TileArtCodec (copy), UDim2_fromOffset_ret (copy), afterBuild (copy), u27 (ref)
    local sprite = p228.sprite;

    if not sprite then
        return;
    end;

    local v229 = p228.spec or "";

    if not p228.boxed then
        if TileArtCodec.Plain(v229) then
            TileArtCodec.Apply(v229, sprite);
            sprite.Size = UDim2_fromOffset_ret;
            sprite.Position = UDim2.fromOffset(p228.x % 8 * 32, (7 - p228.y % 8) * 32);
            sprite.Visible = p228.drawn;
            afterBuild(p228);

            return;
        end;

        u27(p228);
        sprite = p228.sprite;
    end;

    local built = p228.built;

    if built then
        for _, v in ipairs(built) do
            v:Destroy();
        end;
    end;

    p228.built = TileArtCodec.Build(v229, sprite);
    afterBuild(p228);
end;

local function host(p230: table) -- Line: 1041
    -- upvalues: chunkAt (copy), u101 (copy), TileArtCodec (copy), UDim2_fromOffset_ret (copy), afterBuild (copy), syncBoundBadge (copy), TileSprites (copy)
    if p230.chunk or not p230.spec then
        return;
    end;

    local v231 = chunkAt(p230.layer, p230.x // 8, p230.y // 8, p230.tile.faceZ);

    if not v231 then
        return;
    end;

    local spec = p230.spec;
    p230.chunk = v231;
    p230.drawn = false;
    v231.hosted = v231.hosted + 1;
    local v232 = (p230.x // 8 + 512) * 1024 + (p230.y // 8 + 512);
    u101[v232] = (u101[v232] or 0) + 1;
    local v233 = p230.tile:GetAttribute("TileBound") == true;
    local v234;

    if p230.framed or (v233 or not TileArtCodec.Plain(spec)) then
        v234 = nil;
    else
        v234 = TileArtCodec.Build(spec, nil);
    end;

    local v235;

    if v234 then
        v235 = v234[1];
    else
        v235 = v234;
    end;

    if v235 and v235:IsA("ImageLabel") then
        p230.boxed = false;
        p230.sprite = v235;
        p230.built = v234;
        v235.Size = UDim2_fromOffset_ret;
        v235.Position = UDim2.fromOffset(p230.x % 8 * 32, (7 - p230.y % 8) * 32);
        v235.Visible = p230.drawn;
        afterBuild(p230);
        v235.Parent = v231.gui;
    else
        local Frame = Instance.new("Frame");
        Frame.Name = p230.tile.Name;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Size = UDim2_fromOffset_ret;
        Frame.Position = UDim2.fromOffset(p230.x % 8 * 32, (7 - p230.y % 8) * 32);
        Frame.Visible = false;
        p230.boxed = true;
        p230.sprite = Frame;
        p230.built = TileArtCodec.Build(spec, Frame);
        afterBuild(p230);
        Frame.Parent = v231.gui;
    end;

    if v233 then
        syncBoundBadge(p230);
    end;

    TileSprites.Set(p230.tile, p230.sprite);
    TileSprites.NotifyBuilt(p230.tile);
end;

local function unhost(p236: table) -- Line: 1074
    -- upvalues: u35 (copy), u13 (copy), setDrawn (copy), dropShadows (copy), TileSprites (copy), u101 (copy), u100 (copy), u94 (ref), refreshContacts (copy)
    local chunk = p236.chunk;
    local sprite = p236.sprite;

    if not (chunk and sprite) then
        return;
    end;

    u35[p236] = nil;
    u13[sprite] = nil;
    setDrawn(p236, false);
    dropShadows(p236);
    sprite:Destroy();
    p236.chunk = nil;
    p236.sprite = nil;
    p236.boxed = false;
    p236.built = nil;
    TileSprites.Set(p236.tile, nil);
    local v237 = (p236.x // 8 + 512) * 1024 + (p236.y // 8 + 512);
    local v238 = (u101[v237] or 1) - 1;

    if v238 <= 0 then
        v238 = nil;
    end;

    u101[v237] = v238;
    u100[v237] = nil;
    chunk.hosted = chunk.hosted - 1;

    if chunk.hosted <= 0 and u94[chunk.key] == chunk then
        u94[chunk.key] = nil;
        chunk.part:Destroy();
    end;

    if p236.layer == 1 then
        refreshContacts(p236.x, p236.y);
    end;
end;

local function activate(p239: table) -- Line: 1101
    -- upvalues: u9 (copy), setDrawn (copy), u13 (copy), ItemTint (copy), updateWrenchIndicator (copy), u10 (copy), u11 (copy), u12 (copy)
    local sprite = p239.sprite;

    if not sprite then
        return;
    end;

    u9[sprite] = p239;
    setDrawn(p239, true);

    if p239.rainbow then
        u13[sprite] = p239;
        local os_clock_ret = os.clock();
        local sprite2 = p239.sprite;

        if sprite2 then
            if p239.boxed then
                sprite2 = sprite2:FindFirstChild("ImageLabel");
            end;

            if not (sprite2 and sprite2:IsA("ImageLabel")) then
                sprite2 = nil;
            end;
        else
            sprite2 = nil;
        end;

        if sprite2 then
            local v240 = ItemTint.RainbowColor(os_clock_ret, 1, p239.x, p239.y);

            if p239.paintTint then
                v240 = ItemTint.Combine(v240, p239.paintTint);
            end;

            sprite2.ImageColor3 = v240;
        end;
    end;

    if p239.layer ~= 1 then
        return;
    end;

    updateWrenchIndicator(p239);

    if p239.animation then
        u10[sprite] = p239;
    end;

    if p239.framed then
        u11[sprite] = p239;
    end;

    if sprite:FindFirstChild("FireOverlay") then
        u12[sprite] = p239;
    end;
end;

local function show(p241: table) -- Line: 1117
    -- upvalues: u96 (ref), host (copy), u97 (copy), buried (copy), setDrawn (copy), activate (copy)
    if p241.live or not p241.spec then
        return;
    end;

    if not p241.chunk then
        if os.clock() < u96 then
            host(p241);
        else
            u97[p241] = true;
        end;
    end;

    p241.live = true;

    if p241.hidden or p241.layer == 2 and buried(p241.x, p241.y) then
        p241.occluded = true;
        setDrawn(p241, false);

        return;
    end;

    p241.occluded = false;
    activate(p241);
end;

local function hide(p242: table) -- Line: 1132
    -- upvalues: u35 (copy), u9 (copy), u10 (copy), u11 (copy), u12 (copy), u13 (copy), setDrawn (copy)
    if not p242.live then
        return;
    end;

    p242.live = false;
    p242.occluded = false;
    local v243 = u35[p242];

    if v243 then
        v243.Visible = false;
        u35[p242] = nil;
    end;

    local sprite = p242.sprite;

    if not sprite then
        return;
    end;

    u9[sprite] = nil;
    u10[sprite] = nil;
    u11[sprite] = nil;
    u12[sprite] = nil;
    u13[sprite] = nil;
    setDrawn(p242, false);
end;

local function setOccluded(p244: table, p245: boolean) -- Line: 1147
    -- upvalues: u9 (copy), u13 (copy), u35 (copy), ItemTint (copy), updateWrenchIndicator (copy), setDrawn (copy)
    if not p244.live or p244.occluded == p245 then
        return;
    end;

    p244.occluded = p245;
    local sprite = p244.sprite;

    if not sprite then
        return;
    end;

    if p245 then
        u9[sprite] = nil;
        u13[sprite] = nil;
        local v246 = u35[p244];

        if v246 then
            v246.Visible = false;
            u35[p244] = nil;
        end;
    else
        u9[sprite] = p244;

        if p244.rainbow then
            u13[sprite] = p244;
            local os_clock_ret = os.clock();
            local sprite2 = p244.sprite;

            if sprite2 then
                if p244.boxed then
                    sprite2 = sprite2:FindFirstChild("ImageLabel");
                end;

                if not (sprite2 and sprite2:IsA("ImageLabel")) then
                    sprite2 = nil;
                end;
            else
                sprite2 = nil;
            end;

            if sprite2 then
                local v247 = ItemTint.RainbowColor(os_clock_ret, 1, p244.x, p244.y);

                if p244.paintTint then
                    v247 = ItemTint.Combine(v247, p244.paintTint);
                end;

                sprite2.ImageColor3 = v247;
            end;
        end;

        if p244.layer == 1 then
            updateWrenchIndicator(p244);
        end;
    end;

    setDrawn(p244, not p245);
end;

local u248 = {};
local u249 = {};

local function markAround(p250: number, p251: number) -- Line: 1173
    -- upvalues: u248 (copy), u249 (copy)
    local v252 = os.clock() + 0.3;

    for i = -1, 1 do
        local v253 = (p250 + i + 4096) * 8192 + (p251 + -1 + 4096);
        u248[v253] = true;
        u249[v253] = v252;
        local v254 = (p250 + i + 4096) * 8192 + (p251 + 0 + 4096);
        u248[v254] = true;
        u249[v254] = v252;
        local v255 = (p250 + i + 4096) * 8192 + (p251 + 1 + 4096);
        u248[v255] = true;
        u249[v255] = v252;
        local _ = i;
    end;
end;

local function setHidden(p256: table, p257: boolean) -- Line: 1186
    -- upvalues: u9 (copy), u13 (copy), u35 (copy), setDrawn (copy), buried (copy), activate (copy), markAround (copy), makeShadows (copy), refreshContacts (copy)
    if p256.hidden == p257 then
        return;
    end;

    p256.hidden = p257;
    p256.checked = -1;

    if p256.live then
        if p257 then
            if p256.live and p256.occluded ~= true then
                p256.occluded = true;
                local sprite = p256.sprite;

                if sprite then
                    u9[sprite] = nil;
                    u13[sprite] = nil;
                    local v258 = u35[p256];

                    if v258 then
                        v258.Visible = false;
                        u35[p256] = nil;
                    end;

                    setDrawn(p256, false);
                end;
            end;
        elseif p256.occluded and (p256.layer ~= 2 or not buried(p256.x, p256.y)) then
            p256.occluded = false;
            activate(p256);
        end;
    end;

    if p256.layer == 1 then
        markAround(p256.x, p256.y);

        if p256.chunk and p256.built then
            makeShadows(p256);
        end;

        refreshContacts(p256.x, p256.y);
    end;
end;

local u262 = TileSprites.OnHiddenChanged(function(p259: any, p260: boolean) -- Line: 1206
    -- upvalues: u8 (copy), setHidden (copy)
    local v261 = u8[p259];

    if v261 then
        setHidden(v261, p260);
    end;
end);

local function retest(p263: number) -- Line: 1211
    -- upvalues: u7 (copy), setOccluded (copy), buried (copy)
    local v264 = u7[2][p263];

    if v264 and v264.live then
        setOccluded(v264, v264.hidden or buried(v264.x, v264.y));
    end;
end;

local u265 = {};
local u266 = 1;
local u267 = 0;

local function updateOcclusion() -- Line: 1226
    -- upvalues: u248 (copy), u7 (copy), setOccluded (copy), buried (copy), u249 (copy), u266 (ref), u265 (copy), u267 (ref), u14 (ref), u8 (copy)
    if next(u248) ~= nil then
        for i in pairs(u248) do
            local v268 = u7[2][i];

            if v268 and v268.live then
                setOccluded(v268, v268.hidden or buried(v268.x, v268.y));
            end;
        end;

        table.clear(u248);
    end;

    if next(u249) ~= nil then
        local os_clock_ret = os.clock();

        for i, v in pairs(u249) do
            if v <= os_clock_ret then
                u249[i] = nil;
                local v269 = u7[2][i];

                if v269 and v269.live then
                    setOccluded(v269, v269.hidden or buried(v269.x, v269.y));
                end;
            end;
        end;
    end;

    if u266 > #u265 then
        local os_clock_ret = os.clock();

        if os_clock_ret < u267 then
            return;
        end;

        u267 = os_clock_ret + 0.5;
        table.clear(u265);
        u266 = 1;
        local v270 = u14;

        if v270 then
            local v271 = u7[2];

            for i = v270.left, v270.right do
                local v272 = i;

                for i2 = v270.bottom, v270.top do
                    local v273 = v271[(v272 + 4096) * 8192 + (i2 + 4096)];
                    local v274;

                    if v273 and v273.occluded then
                        table.insert(u265, v273);
                        v274 = i2;
                    else
                        v274 = i2;
                    end;
                end;
            end;
        end;
    end;

    local math_min_ret = math.min(#u265, u266 + 48 - 1);

    for i = u266, math_min_ret do
        local v275 = u265[i];
        local v276;

        if v275.occluded and u8[v275.tile] == v275 then
            setOccluded(v275, v275.hidden or buried(v275.x, v275.y));
            v276 = i;
        else
            v276 = i;
        end;
    end;

    u266 = math_min_ret + 1;
end;

local function inView(p277: number, p278: number) -- Line: 1265
    -- upvalues: u14 (ref)
    local v279 = u14;
    local v280;

    if v279 == nil or (v279.left > p277 or (p277 > v279.right or v279.bottom > p278)) then
        v280 = false;
    else
        v280 = p278 <= v279.top;
    end;

    return v280;
end;

local function showCell(p281: number, p282: number) -- Line: 1270
    -- upvalues: u7 (copy), show (copy)
    local v283 = (p281 + 4096) * 8192 + (p282 + 4096);

    for i = 1, 3 do
        local v284 = u7[i][v283];
        local v285;

        if v284 and not v284.live then
            show(v284);
            v285 = i;
        else
            v285 = i;
        end;
    end;
end;

local function hideCell(p286: number, p287: number) -- Line: 1278
    -- upvalues: u7 (copy), u35 (copy), u9 (copy), u10 (copy), u11 (copy), u12 (copy), u13 (copy), setDrawn (copy)
    local v288 = (p286 + 4096) * 8192 + (p287 + 4096);
    local v289 = u7[1][v288];

    if v289 and (v289.live and v289.live) then
        v289.live = false;
        v289.occluded = false;
        local v290 = u35[v289];

        if v290 then
            v290.Visible = false;
            u35[v289] = nil;
        end;

        local sprite = v289.sprite;

        if sprite then
            u9[sprite] = nil;
            u10[sprite] = nil;
            u11[sprite] = nil;
            u12[sprite] = nil;
            u13[sprite] = nil;
            setDrawn(v289, false);
        end;
    end;

    local v291 = u7[2][v288];

    if v291 and (v291.live and v291.live) then
        v291.live = false;
        v291.occluded = false;
        local v292 = u35[v291];

        if v292 then
            v292.Visible = false;
            u35[v291] = nil;
        end;

        local sprite = v291.sprite;

        if sprite then
            u9[sprite] = nil;
            u10[sprite] = nil;
            u11[sprite] = nil;
            u12[sprite] = nil;
            u13[sprite] = nil;
            setDrawn(v291, false);
        end;
    end;

    local v293 = u7[3][v288];

    if v293 and v293.live then
        if not v293.live then
            return;
        end;

        v293.live = false;
        v293.occluded = false;
        local v294 = u35[v293];

        if v294 then
            v294.Visible = false;
            u35[v293] = nil;
        end;

        local sprite = v293.sprite;

        if not sprite then
            return;
        end;

        u9[sprite] = nil;
        u10[sprite] = nil;
        u11[sprite] = nil;
        u12[sprite] = nil;
        u13[sprite] = nil;
        setDrawn(v293, false);
    end;
end;

local function forEachOutside(p295: table, p296: table?, p297: function) -- Line: 1287
    for i = p295.left, p295.right do
        local v298;

        if p296 and (i >= p296.left and p296.right >= i) then
            v298 = i;

            for i2 = p295.bottom, math.min(p295.top, p296.bottom - 1) do
                p297(v298, i2);
                local _ = i2;
            end;

            for i2 = math.max(p295.bottom, p296.top + 1), p295.top do
                p297(v298, i2);
                local _ = i2;
            end;
        else
            v298 = i;

            for i2 = p295.bottom, p295.top do
                p297(v298, i2);
                local _ = i2;
            end;
        end;
    end;
end;

local function setBounds(p299: table) -- Line: 1298
    -- upvalues: u14 (ref), forEachOutside (copy), hideCell (copy), showCell (copy)
    local v300 = u14;
    u14 = p299;

    if v300 then
        forEachOutside(v300, p299, hideCell);
    end;

    forEachOutside(p299, v300, showCell);
end;

local function onArt(p301: table) -- Line: 1310
    -- upvalues: u35 (copy), u9 (copy), u10 (copy), u11 (copy), u12 (copy), u13 (copy), setDrawn (copy), unhost (copy), u96 (ref), u99 (ref), buildArt (copy), TileSprites (copy), u98 (copy), host (copy), u97 (copy), activate (copy), u14 (ref), show (copy), u100 (copy), u105 (ref), markAround (copy)
    local Attribute = p301.tile:GetAttribute("Art");

    if typeof(Attribute) ~= "string" or Attribute == "" then
        Attribute = nil;
    end;

    if Attribute == p301.spec then
        return;
    end;

    p301.spec = Attribute;

    if Attribute then
        if p301.sprite then
            if os.clock() < u96 or p301.live and (not p301.occluded and u99 < 24) then
                if u96 <= os.clock() then
                    u99 = u99 + 1;
                end;

                buildArt(p301);
                TileSprites.NotifyBuilt(p301.tile);
            else
                u98[p301] = true;
            end;
        elseif p301.live then
            if os.clock() < u96 then
                host(p301);
            else
                u97[p301] = true;
            end;

            if not p301.occluded then
                activate(p301);
            end;
        else
            local x = p301.x;
            local y = p301.y;
            local v302 = u14;
            local v303;

            if v302 == nil or (v302.left > x or (x > v302.right or v302.bottom > y)) then
                v303 = false;
            else
                v303 = y <= v302.top;
            end;

            if v303 then
                show(p301);
            else
                u100[(p301.x // 8 + 512) * 1024 + (p301.y // 8 + 512)] = nil;
                u105 = true;
            end;
        end;
    else
        if p301.live then
            p301.live = false;
            p301.occluded = false;
            local v304 = u35[p301];

            if v304 then
                v304.Visible = false;
                u35[p301] = nil;
            end;

            local sprite = p301.sprite;

            if sprite then
                u9[sprite] = nil;
                u10[sprite] = nil;
                u11[sprite] = nil;
                u12[sprite] = nil;
                u13[sprite] = nil;
                setDrawn(p301, false);
            end;
        end;

        unhost(p301);
    end;

    if p301.layer == 1 then
        markAround(p301.x, p301.y);
    end;
end;

local u305 = {};

local function stopHum(p306) -- Line: 1345
    -- upvalues: u305 (copy)
    local v307 = u305[p306];

    if not v307 then
        return;
    end;

    u305[p306] = nil;
    v307:Destroy();
end;

local function updateHum(p308) -- Line: 1352
    -- upvalues: u8 (copy), TileConfig (copy), u305 (copy)
    local Attribute = p308:GetAttribute("TileFlags");
    local alive = p308.alive;

    if alive then
        if p308.id == 4992 and (u8[p308] ~= nil and typeof(Attribute) == "number") then
            alive = bit32.band(Attribute, TileConfig.TileFlag.OPEN) ~= 0;
        else
            alive = false;
        end;
    end;

    if not alive then
        local v309 = u305[p308];

        if not v309 then
            return;
        end;

        u305[p308] = nil;
        v309:Destroy();

        return;
    end;

    if u305[p308] then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "AntigravityHum";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 1);
    Part.Position = p308.Position;
    local Sound = Instance.new("Sound");
    Sound.Name = "AntigravityHum";
    Sound.SoundId = "rbxassetid://126182014918338";
    Sound.Volume = 0.55;
    Sound.RollOffMinDistance = 8;
    Sound.RollOffMaxDistance = 52;
    Sound.Looped = true;
    Sound.Parent = Part;
    Part.Parent = workspace;
    Sound:Play();
    u305[p308] = Part;
end;

local function addTile(p310) -- Line: 1384
    -- upvalues: u8 (copy), TileSprites (copy), ItemAtlas (copy), ItemTint (copy), u22 (copy), bit32_bor_ret (copy), TileAnimations (copy), AdventureRules (copy), TileConfig (copy), TileOpacityData (copy), u100 (copy), u105 (ref), u7 (copy), u35 (copy), u9 (copy), u10 (copy), u11 (copy), u12 (copy), u13 (copy), setDrawn (copy), u20 (copy), updateLockSprite (copy), u16 (ref), u14 (ref), show (copy), syncBoundBadge (copy), markAround (copy), updateHum (copy)
    if u8[p310] or not p310.alive then
        return;
    end;

    local v311 = p310.code + 1;
    local x = p310.x;
    local y = p310.y;
    local id = p310.id;
    local v312 = {
        sprite = nil,
        boxed = false,
        spec = nil,
        built = nil,
        chunk = nil,
        drawn = false,
        animation = nil,
        framed = false,
        rainbow = false,
        paintTint = nil,
        live = false,
        occluded = false,
        sheet = nil,
        opaque = false,
        checked = -1,
        contact = 0,
        tile = p310,
        x = x,
        y = y,
        layer = v311,
        id = id,
        hidden = TileSprites.IsHidden(p310)
    };

    if (v311 == 1 or v311 == 2) and id then
        local v313 = ItemAtlas[id];
        local v314;

        if v313 then
            v314 = ItemTint.Resolve(v313, "tile");
        else
            v314 = nil;
        end;

        if v314 and v314.rainbow then
            v312.rainbow = true;
            local Attribute = p310:GetAttribute("TileFlags");
            local v315;

            if typeof(Attribute) == "number" and Attribute ~= 0 then
                local bit32_band_ret = bit32.band(Attribute, bit32_bor_ret);
                v315 = u22[bit32.rshift(bit32_band_ret, 13)];
            else
                v315 = nil;
            end;

            v312.paintTint = v315;
        end;
    end;

    if v311 == 1 and id then
        local v316 = TileAnimations[id] or AdventureRules.Animation(id);
        local v317 = ItemAtlas[id];

        if v316 and (v316.frames > 1 and (v317 and (v317.sheet == v316.sheet and (v317.x == v316.x and v317.y == v316.y)))) then
            v312.animation = v316;
        end;

        local v318;

        if v317 == nil then
            v318 = false;
        else
            v318 = (v317.kind == TileConfig.ActionType.MAGPLANT or (v317.kind == 123 or v317.kind == 124)) and true or v317.kind == 125;
        end;

        v312.framed = v318;

        if v317 and not (v317.seed or (v316 or (v312.framed or (v317.kind == TileConfig.ActionType.LOCK or (id == 1422 or not TileOpacityData[v317.sheet]))))) then
            v312.sheet = v317.sheet;
        end;
    end;

    u8[p310] = v312;
    u100[(v312.x // 8 + 512) * 1024 + (v312.y // 8 + 512)] = nil;
    u105 = true;
    local v319 = u7[v311];
    local v320 = (x + 4096) * 8192 + (y + 4096);
    local v321 = v319[v320];

    if v321 and (v321.live and v321.live) then
        v321.live = false;
        v321.occluded = false;
        local v322 = u35[v321];

        if v322 then
            v322.Visible = false;
            u35[v321] = nil;
        end;

        local sprite = v321.sprite;

        if sprite then
            u9[sprite] = nil;
            u10[sprite] = nil;
            u11[sprite] = nil;
            u12[sprite] = nil;
            u13[sprite] = nil;
            setDrawn(v321, false);
        end;
    end;

    v319[v320] = v312;

    if v311 == 1 then
        local id2 = p310.id;
        local v323;

        if id2 then
            v323 = ItemAtlas[id2];
        else
            v323 = nil;
        end;

        if v323 and v323.kind == 3 then
            u20[p310] = true;
            updateLockSprite(p310, u16);
        end;
    end;

    local Attribute = p310:GetAttribute("Art");

    if typeof(Attribute) ~= "string" or Attribute == "" then
        Attribute = nil;
    end;

    v312.spec = Attribute;

    if v312.spec then
        local v324 = u14;
        local v325;

        if v324 == nil or (v324.left > x or (x > v324.right or v324.bottom > y)) then
            v325 = false;
        else
            v325 = y <= v324.top;
        end;

        if v325 then
            show(v312);
        end;
    end;

    if p310:GetAttribute("TileBound") == true then
        syncBoundBadge(v312);
    end;

    if v311 == 1 then
        markAround(x, y);
    end;

    if id == 4992 then
        updateHum(p310);
    end;
end;

local function onChanged(p326: any, p327: string) -- Line: 1454
    -- upvalues: u8 (copy), onArt (copy), syncBoundBadge (copy), u20 (copy), updateLockSprite (copy), u16 (ref), u22 (copy), bit32_bor_ret (copy), ItemTint (copy), updateHum (copy)
    local v328 = u8[p326];

    if not v328 then
        return;
    end;

    if p327 == "Art" then
        onArt(v328);
    elseif p327 == "TileBound" then
        syncBoundBadge(v328);
    elseif u20[p326] then
        updateLockSprite(p326, u16);
    end;

    if p327 == "TileFlags" then
        if v328.rainbow then
            local Attribute = p326:GetAttribute("TileFlags");
            local v329;

            if typeof(Attribute) == "number" and Attribute ~= 0 then
                local bit32_band_ret = bit32.band(Attribute, bit32_bor_ret);
                v329 = u22[bit32.rshift(bit32_band_ret, 13)];
            else
                v329 = nil;
            end;

            v328.paintTint = v329;

            if v328.sprite and (v328.live and not v328.occluded) then
                local os_clock_ret = os.clock();
                local sprite = v328.sprite;

                if sprite then
                    if v328.boxed then
                        sprite = sprite:FindFirstChild("ImageLabel");
                    end;

                    if not (sprite and sprite:IsA("ImageLabel")) then
                        sprite = nil;
                    end;
                else
                    sprite = nil;
                end;

                if sprite then
                    local v330 = ItemTint.RainbowColor(os_clock_ret, 1, v328.x, v328.y);

                    if v328.paintTint then
                        v330 = ItemTint.Combine(v330, v328.paintTint);
                    end;

                    sprite.ImageColor3 = v330;
                end;
            end;
        end;

        if p326.id == 4992 then
            updateHum(p326);
        end;
    end;
end;

local u331 = {};
local u332 = 1;
local u333 = {};
local u334 = {};

local function retire() -- Line: 1486
    -- upvalues: u334 (copy)
    local v335 = #u334;

    if v335 == 0 then
        return;
    end;

    local v336 = os.clock() + 0.0015;

    repeat
        local v337 = u334[v335];
        u334[v335] = nil;
        v335 = v335 - 1;
        v337:Destroy();
    until v335 == 0 or v336 <= os.clock();
end;

local function detachWorld() -- Line: 1498
    -- upvalues: u17 (ref), u16 (ref), u20 (copy), u305 (copy), u95 (ref), u334 (copy), u94 (ref), TileSprites (copy), u97 (copy), u98 (copy), u100 (copy), u101 (copy), u102 (copy), u103 (ref), u104 (ref), u105 (ref), u106 (copy), u107 (ref), u8 (copy), u7 (copy), u9 (copy), u35 (copy), u10 (copy), u11 (copy), u12 (copy), u13 (copy), u18 (ref), u19 (ref), u248 (copy), u249 (copy), u265 (copy), u266 (ref), u14 (ref), u331 (copy), u333 (copy), u332 (ref), u15 (ref)
    if u17 then
        u17:Disconnect();
    end;

    u17 = nil;
    u16 = nil;
    table.clear(u20);

    for i in pairs(u305) do
        local v338 = u305[i];

        if v338 then
            u305[i] = nil;
            v338:Destroy();
        end;
    end;

    if u95 then
        table.insert(u334, u95);
    end;

    for _, v in pairs(u94) do
        v.gui.Enabled = false;
        table.insert(u334, v.part);
    end;

    u95 = nil;
    u94 = {};
    TileSprites.Reset();
    table.clear(u97);
    table.clear(u98);
    table.clear(u100);
    table.clear(u101);
    table.clear(u102);
    u103 = 1;
    u104 = "";
    u105 = false;
    table.clear(u106);
    u107 = 1;
    table.clear(u8);

    for _, v in ipairs(u7) do
        table.clear(v);
    end;

    table.clear(u9);
    table.clear(u35);
    table.clear(u10);
    table.clear(u11);
    table.clear(u12);
    table.clear(u13);
    table.clear(u18);
    table.clear(u19);
    table.clear(u248);
    table.clear(u249);
    table.clear(u265);
    u266 = 1;
    u14 = nil;
    table.clear(u331);
    table.clear(u333);
    u332 = 1;
    u15 = nil;
end;

local function attachWorld(p339) -- Line: 1543
    -- upvalues: u15 (ref), LocalPlayer (copy), TileMath (copy), TileFeedCodec (copy), u331 (copy)
    u15 = p339;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    local v340, v341;

    if Character then
        v340, v341 = TileMath.WorldToGrid(Character.Position);
    else
        v340 = 0;
        v341 = 0;
    end;

    local u342 = {};

    for i = 0, TileFeedCodec.CHUNK_COUNT - 1 do
        local v343, v344 = TileFeedCodec.ChunkCenter(i);
        u342[i] = (v343 - v340) ^ 2 + (v344 - v341) ^ 2;
        table.insert(u331, i);
        local _ = i;
    end;

    table.sort(u331, function(p345, p346) -- Line: 1555
        -- upvalues: u342 (copy)
        return u342[p345] < u342[p346];
    end);
end;

local function switchTo(p347) -- Line: 1558
    -- upvalues: u15 (ref), detachWorld (copy), attachWorld (copy)
    if p347 == u15 then
        return;
    end;

    detachWorld();

    if p347 then
        attachWorld(p347);
    end;
end;

local function attachSome(p348: number) -- Line: 1565
    -- upvalues: u15 (ref), addTile (copy), u332 (ref), u331 (copy), u333 (copy), TileFeedCodec (copy)
    local v349 = u15;

    if not v349 then
        return;
    end;

    local tiles = v349.tiles;

    local function take(p350: number) -- Line: 1569
        -- upvalues: tiles (copy), addTile (ref)
        local v351 = tiles[p350];

        if v351 then
            addTile(v351);
        end;
    end;

    while u332 <= #u331 and os.clock() < p348 do
        local v352 = u331[u332];
        u332 = u332 + 1;
        u333[v352] = true;
        TileFeedCodec.ForChunkCells(v352, 0, take);
        TileFeedCodec.ForChunkCells(v352, 1, take);
        TileFeedCodec.ForChunkCells(v352, 2, take);
    end;
end;

local u354 = TileIndex.Added(function(p353) -- Line: 1581
    -- upvalues: u15 (ref), u333 (copy), TileFeedCodec (copy), addTile (copy)
    if p353.world == u15 and u333[TileFeedCodec.ChunkOf(p353.cell)] then
        addTile(p353);
    end;
end);
local u361 = TileIndex.Removed(function(p355) -- Line: 1436, Name: removeTile
    -- upvalues: u8 (copy), u35 (copy), u9 (copy), u10 (copy), u11 (copy), u12 (copy), u13 (copy), setDrawn (copy), unhost (copy), u7 (copy), u20 (copy), markAround (copy), u305 (copy)
    local v356 = u8[p355];

    if not v356 then
        return;
    end;

    u8[p355] = nil;

    if v356.live then
        v356.live = false;
        v356.occluded = false;
        local v357 = u35[v356];

        if v357 then
            v357.Visible = false;
            u35[v356] = nil;
        end;

        local sprite = v356.sprite;

        if sprite then
            u9[sprite] = nil;
            u10[sprite] = nil;
            u11[sprite] = nil;
            u12[sprite] = nil;
            u13[sprite] = nil;
            setDrawn(v356, false);
        end;
    end;

    unhost(v356);
    local v358 = u7[v356.layer];
    local v359 = (v356.x + 4096) * 8192 + (v356.y + 4096);

    if v358[v359] == v356 then
        v358[v359] = nil;
    end;

    if v356.layer == 1 then
        u20[p355] = nil;
        markAround(v356.x, v356.y);
    end;

    local v360 = u305[p355];

    if not v360 then
        return;
    end;

    u305[p355] = nil;
    v360:Destroy();
end);
local u362 = TileIndex.Changed(onChanged);
local u364 = TileIndex.WorldChanged(function(p363) -- Line: 1586
    -- upvalues: u15 (ref), detachWorld (copy), attachWorld (copy)
    if p363 == u15 then
        return;
    end;

    detachWorld();

    if p363 then
        attachWorld(p363);
    end;
end);

local function foregroundAt(p365: number, p366: number) -- Line: 1592
    -- upvalues: u7 (copy)
    local v367 = u7[1][(p365 + 4096) * 8192 + (p366 + 4096)];

    if v367 then
        return v367.tile;
    end;

    return nil;
end;

local function sampleContacts() -- Line: 1597
    -- upvalues: u18 (ref), WorldNames (copy), LocalPlayer (copy), Kinematics2D (copy), Players (copy), TileMath (copy), u7 (copy), TileAnimations (copy), u19 (ref), GameAudio (copy), TileConfig (copy), u8 (copy)
    table.clear(u18);
    local v368 = WorldNames.Current(LocalPlayer);
    local v369 = Kinematics2D.SIZE.X / 2 - 0.001;

    for _, v in ipairs(Players:GetPlayers()) do
        local Character = v.Character;
        local v370;

        if Character then
            v370 = Character:FindFirstChild("TopianVisualRoot");
        else
            v370 = Character;
        end;

        if not (v370 and v370:IsA("BasePart")) then
            if Character then
                v370 = Character.PrimaryPart;
            else
                v370 = Character;
            end;
        end;

        if v370 and (WorldNames.Current(v) == v368 and Character:GetAttribute("TopianRespawning") ~= true) then
            local v371 = v370.Position - Vector3.new(0, Kinematics2D.ROOT_OFFSET, 0);
            local v372, v373 = TileMath.WorldToGrid(v371 + Vector3.new(-v369, 0.001, 0));
            local v374, v375 = TileMath.WorldToGrid(v371 + Vector3.new(v369, Kinematics2D.SIZE.Y - 0.001, 0));

            for i = v372, v374 do
                local v376 = i;

                for i2 = v373, v375 do
                    local v377 = u7[1][(v376 + 4096) * 8192 + (i2 + 4096)];
                    local v378;

                    if v377 then
                        v378 = v377.tile;
                    else
                        v378 = nil;
                    end;

                    local v379;

                    if v378 then
                        local Attribute = v378:GetAttribute("ItemId");
                        local v380;

                        if typeof(Attribute) == "number" then
                            v380 = TileAnimations[Attribute];
                        else
                            v380 = nil;
                        end;

                        if Attribute == 598 or (Attribute == 3116 or v380 and v380.mode == "Entrance") then
                            if not (u18[v378] or u19[v378]) then
                                GameAudio.Play(Attribute == 1162 and "Forcefield" or (Attribute == 3116 and "Hellgate" or "GateOpen"), v378.Position);
                            end;

                            u18[v378] = true;
                            v379 = i2;
                        else
                            v379 = i2;
                        end;
                    else
                        v379 = i2;
                    end;
                end;
            end;
        end;
    end;

    for i in pairs(u19) do
        local Attribute = i:GetAttribute("ItemId");
        local Attribute2 = i:GetAttribute("TileFlags");
        local v381;

        if Attribute == 598 and typeof(Attribute2) == "number" then
            v381 = bit32.band(Attribute2, TileConfig.TileFlag.OPEN) == 0;
        else
            v381 = false;
        end;

        if i.alive and (u8[i] and not (u18[i] or (Attribute == 3116 or (Attribute == 1162 or v381)))) then
            GameAudio.Play("GateClose", i.Position);
        end;
    end;

    local v382 = u18;
    u18 = u19;
    u19 = v382;
end;

local u383 = {
    [3] = 1,
    [4] = 1,
    [5] = 2,
    [7] = 1,
    [8] = 1,
    [9] = 1
};

local function frameFor(p384: any, p385: any, p386: number, p387: any) -- Line: 1641
    -- upvalues: u8 (copy), AdventureRules (copy), LocalPlayer (copy), TileConfig (copy), u19 (ref)
    local Attribute = p384:GetAttribute("ItemId");

    if typeof(Attribute) == "number" and (Attribute >= 1694 and Attribute <= 4744) then
        local v388 = u8[p384];
        local Attribute2 = p384:GetAttribute("TileFlags");
        local v389;

        if v388 then
            v389 = AdventureRules.Frame(Attribute, typeof(Attribute2) ~= "number" and 0 or Attribute2, LocalPlayer, v388.x .. "," .. v388.y, p386);
        else
            v389 = nil;
        end;

        if v389 then
            return v389;
        end;
    end;

    local mode = p385.mode;
    local cycle_start = p385.cycle_start;
    local v390 = p385.interval_ms / 1000;

    if mode == "Loop" then
        return cycle_start + math.floor(p386 / v390) % (p385.frames - cycle_start);
    end;

    if mode == "Toggle" or (mode == "Weather" or mode == "Steam") then
        local Attribute2 = p384:GetAttribute("TileFlags");

        if typeof(Attribute2) ~= "number" or bit32.band(Attribute2, TileConfig.TileFlag.OPEN) == 0 then
            return 0;
        end;

        local v391 = p385.frames - cycle_start;

        if v391 <= 0 then
            return 0;
        end;

        if mode ~= "Toggle" then
            v391 = math.min(2, v391);
        end;

        local Attribute3 = p384:GetAttribute("TileActivatedAt");

        if typeof(Attribute3) == "number" then
            p386 = math.max(0, p386 - Attribute3);
        end;

        return cycle_start + math.floor(p386 / v390) % v391;
    end;

    if mode == "Filled" then
        local Attribute2 = p384:GetAttribute("TileFlags");

        return (typeof(Attribute2) ~= "number" or bit32.band(Attribute2, TileConfig.TileFlag.OPEN) == 0) and 0 or cycle_start;
    end;

    if mode == "HeartMonitor" then
        local Attribute2 = p384:GetAttribute("TileFlags");
        local v392;

        if typeof(Attribute2) == "number" then
            v392 = bit32.band(Attribute2, TileConfig.TileFlag.OPEN) ~= 0;
        else
            v392 = false;
        end;

        return (not v392 and 0 or cycle_start) + math.floor(p386 / v390) % 2;
    end;

    if mode == "Entrance" then
        return not u19[p384] and 0 or cycle_start;
    end;

    if mode ~= "Bouncy" then
        if mode ~= "Checkpoint" then
            if mode == "Punch" or mode == "Dice" then
                local Attribute2 = p384:GetAttribute("TilePunchedAt");
                local v393 = (p385.duration_ms or 0) / 1000;
                local v394 = typeof(Attribute2) ~= "number" and (1 / 0) or math.max(0, p386 - Attribute2);
                local v395;

                if v393 <= v394 then
                    v395 = p384:GetAttribute("PredictedTilePunchAt");

                    if typeof(v395) == "number" and (p386 - v395 < 0.35 and (typeof(Attribute2) ~= "number" or Attribute2 < v395)) then
                        v394 = math.max(0, p386 - v395);
                    else
                        v395 = Attribute2;
                    end;
                else
                    v395 = Attribute2;
                end;

                if v394 < v393 then
                    local math_floor_ret = math.floor(v394 / v390);

                    if mode ~= "Dice" then
                        return cycle_start + math_floor_ret % (p385.frames - cycle_start);
                    end;

                    local v396 = math.floor(v395 * 1000) % 65536;
                    local bit32_rshift_ret = bit32.rshift(v396 + math_floor_ret * 257, 3);

                    return bit32.bxor(v396 + math_floor_ret * 65599, bit32_rshift_ret) % p385.frames;
                end;

                if mode == "Dice" then
                    local Attribute3 = p384:GetAttribute("TileDiceFace");

                    return typeof(Attribute3) ~= "number" and 0 or Attribute3 - 1;
                end;
            end;

            return 0;
        end;

        if p387 ~= p384.Name then
            return 0;
        end;

        if v390 <= 0 or p385.frames - cycle_start <= 1 then
            return cycle_start;
        end;

        return cycle_start + math.floor(p386 / v390) % (p385.frames - cycle_start);
    end;

    local Attribute2 = p384:GetAttribute("TileBouncedAt");
    local Attribute3 = p384:GetAttribute("PredictedTileBouncedAt");

    if typeof(Attribute2) ~= "number" then
        Attribute2 = nil;
    end;

    if typeof(Attribute3) ~= "number" or Attribute2 ~= nil and (Attribute2 > Attribute3 and Attribute2 - Attribute3 >= 0.25) then
        Attribute3 = Attribute2;
    end;

    if Attribute3 ~= nil then
        local v397 = p386 - Attribute3;

        if v397 >= 0 and v397 < v390 then
            local v398 = p385.frames - cycle_start;

            if v398 <= 1 then
                return cycle_start;
            end;

            local math_floor_ret = math.floor(v397 / (v390 / v398));

            return cycle_start + math.min(v398 - 1, math_floor_ret);
        end;
    end;

    return 0;
end;

local function updateFramed(p399: number) -- Line: 1730
    -- upvalues: u11 (copy)
    for i, v in pairs(u11) do
        if i.Parent then
            local MagplantItem = i:FindFirstChild("MagplantItem");

            if MagplantItem and MagplantItem:IsA("GuiObject") then
                local Position = v.tile.Position;
                local v400 = 0.5 - math.sin(p399 + (Position.X * 0.57 + Position.Y * 0.31)) * 2 / 32;

                if math.abs(MagplantItem.Position.Y.Scale - v400) > 0.0001 then
                    MagplantItem.Position = UDim2.fromScale(0.5, v400);
                end;
            end;

            for _, child in ipairs(i:GetChildren()) do
                local Attribute = child:GetAttribute("FrameBase");
                local Attribute2 = child:GetAttribute("FrameCount");
                local Attribute3 = child:GetAttribute("FrameInterval");

                if child:IsA("ImageLabel") and (typeof(Attribute) == "Vector2" and (typeof(Attribute2) == "number" and (typeof(Attribute3) == "number" and Attribute3 > 0))) then
                    local v401 = Attribute + Vector2.new(math.floor(p399 / Attribute3) % math.max(1, Attribute2) * 32, 0);

                    if child.ImageRectOffset ~= v401 then
                        child.ImageRectOffset = v401;
                    end;
                end;
            end;
        else
            u11[i] = nil;
        end;
    end;
end;

local function updateFire(p402: number) -- Line: 1757
    -- upvalues: u12 (copy)
    for i, v in pairs(u12) do
        local FireOverlay = i:FindFirstChild("FireOverlay");

        if FireOverlay and FireOverlay:IsA("ImageLabel") then
            local v403 = math.sin(p402 * 9 + (v.x * 7 + v.y * 13) % 17) * 0.5 + 0.5;
            FireOverlay.ImageTransparency = v403 * 0.12 + 0.06;
            FireOverlay.ImageColor3 = Color3.new(1, v403 * 0.12 + 0.88, v403 * 0.3 + 0.7);
            local ImageLabel2 = i:FindFirstChild("ImageLabel");
            local v404;

            if ImageLabel2 and ImageLabel2:IsA("ImageLabel") then
                v404 = ImageLabel2.Position;
            else
                v404 = UDim2.new();
            end;

            FireOverlay.Position = v404 + UDim2.fromOffset(0, -math.floor(v403 * 2));
        else
            u12[i] = nil;
        end;
    end;
end;

local u405 = 0;
local u406 = 0;
local u407 = 0;
local u408 = 0;

local function updateAnimations(p409: number) -- Line: 1777
    -- upvalues: u405 (ref), sampleContacts (copy), u406 (ref), u12 (copy), GraphicsSettings (copy), updateFire (copy), u13 (copy), u408 (ref), ItemTint (copy), u407 (ref), u11 (copy), updateFramed (copy), u10 (copy), LocalPlayer (copy), AdventureRules (copy), frameFor (copy), ItemAtlas (copy), u383 (copy)
    local os_clock_ret = os.clock();

    if u405 <= os_clock_ret then
        u405 = os_clock_ret + 0.1;
        sampleContacts();
    end;

    if u406 <= os_clock_ret and (next(u12) ~= nil and GraphicsSettings.FireShimmer()) then
        u406 = os_clock_ret + 0.06666666666666667;
        updateFire(p409);
    end;

    local v410 = GraphicsSettings.AnimationInterval();

    if next(u13) ~= nil then
        local math_max_ret = math.max(0.03333333333333333, v410);

        if u408 <= os_clock_ret then
            u408 = os_clock_ret + math_max_ret;

            for i, v in pairs(u13) do
                if i.Parent then
                    local sprite = v.sprite;

                    if sprite then
                        if v.boxed then
                            sprite = sprite:FindFirstChild("ImageLabel");
                        end;

                        if not (sprite and sprite:IsA("ImageLabel")) then
                            sprite = nil;
                        end;
                    else
                        sprite = nil;
                    end;

                    if sprite then
                        local v411 = ItemTint.RainbowColor(os_clock_ret, 1, v.x, v.y);

                        if v.paintTint then
                            v411 = ItemTint.Combine(v411, v.paintTint);
                        end;

                        sprite.ImageColor3 = v411;
                    end;
                else
                    u13[i] = nil;
                end;
            end;
        end;
    end;

    if v410 > 0 then
        if os_clock_ret < u407 then
            return;
        end;

        u407 = os_clock_ret + v410;
    end;

    if next(u11) ~= nil then
        updateFramed(p409);
    end;

    if next(u10) == nil then
        return;
    end;

    local Attribute = LocalPlayer:GetAttribute("ActiveTileCheckpoint");

    for i, v in pairs(u10) do
        local animation = v.animation;

        if animation and i.Parent then
            local sprite = v.sprite;

            if sprite then
                if v.boxed then
                    sprite = sprite:FindFirstChild("ImageLabel");
                end;

                if not (sprite and sprite:IsA("ImageLabel")) then
                    sprite = nil;
                end;
            else
                sprite = nil;
            end;

            if sprite then
                local Attribute2 = sprite:GetAttribute("AnimationBase");

                if typeof(Attribute2) ~= "Vector2" and (v.id and AdventureRules.Animation(v.id)) then
                    Attribute2 = Vector2.new(animation.x, animation.y);
                end;

                if typeof(Attribute2) == "Vector2" then
                    local v412 = frameFor(v.tile, animation, p409, Attribute);
                    local math_clamp_ret = math.clamp(v412, 0, animation.frames - 1);
                    local v413 = animation.stride or 1;
                    local v414;

                    if math_clamp_ret == 0 and (animation.mode ~= "Loop" and animation.mode ~= "HeartMonitor") then
                        v414 = Attribute2;
                    else
                        v414 = Vector2.new(animation.x, animation.y);
                    end;

                    local ImageRectSize = sprite.ImageRectSize;
                    local v415 = (32 - math.abs(ImageRectSize.X)) / 2;
                    local v416 = (32 - math.abs(ImageRectSize.Y)) / 2;
                    local v417;

                    if ImageRectSize.X < 0 then
                        v417 = 32 - v415;
                    else
                        v417 = v415;
                    end;

                    local v418 = v414 + Vector2.new(math_clamp_ret * v413 * 32 + v417, v416);
                    local v419;

                    if animation.mode == "Loop" and v.id then
                        v419 = ItemAtlas[v.id];
                    else
                        v419 = nil;
                    end;

                    if v419 then
                        v419 = u383[v419.spreadType or 0];
                    end;

                    if v419 then
                        local v420 = math.floor(p409 / (animation.interval_ms / 1000)) % 2;

                        if ImageRectSize.X < 0 then
                            v415 = 32 - v415;
                        end;

                        v418 = Attribute2 + Vector2.new(v415, v416 + v420 * v419 * 32);
                    end;

                    if sprite.ImageRectOffset ~= v418 then
                        sprite.ImageRectOffset = v418;
                    end;

                    if v.boxed then
                        local ColorOverlay = i:FindFirstChild("ColorOverlay");

                        if ColorOverlay and ColorOverlay:IsA("ImageLabel") then
                            local v421 = v418 + Vector2.new(32, 0);

                            if ColorOverlay.ImageRectOffset ~= v421 then
                                ColorOverlay.ImageRectOffset = v421;
                            end;
                        end;
                    end;
                end;
            end;
        else
            u10[i] = nil;
        end;
    end;
end;

local function applyShaderChunks() -- Line: 1859
    -- upvalues: u30 (ref), ShaderMaterials (copy), u31 (ref), u94 (ref), styleShadowLabel (copy)
    local v422 = not u30 and 0 or ShaderMaterials.WeatherProfile(u31).lightInfluence;

    for _, v in pairs(u94) do
        if v.gui.LightInfluence ~= v422 then
            v.gui.LightInfluence = v422;
        end;

        for _, v2 in pairs({ v.shadowPieces or false, v.contacts or false }) do
            if v2 then
                for _, child in ipairs(v2:GetChildren()) do
                    if child:IsA("ImageLabel") then
                        styleShadowLabel(child);
                    end;
                end;
            end;
        end;
    end;
end;

local u425 = GraphicsSettings.Changed:Connect(function() -- Line: 1876
    -- upvalues: GraphicsSettings (copy), u29 (ref), u94 (ref), u30 (ref), applyShaderChunks (copy), u12 (copy)
    local v423 = GraphicsSettings.TileShadows();

    if v423 ~= u29 then
        u29 = v423;

        for _, v in pairs(u94) do
            if v.shadows then
                v.shadows.Visible = v423;
            end;

            if v.contacts then
                v.contacts.Visible = v423;
            end;
        end;
    end;

    local v424 = GraphicsSettings.Shaders();

    if v424 ~= u30 then
        u30 = v424;
        applyShaderChunks();
    end;

    if not GraphicsSettings.FireShimmer() then
        for i in pairs(u12) do
            local FireOverlay = i:FindFirstChild("FireOverlay");

            if FireOverlay and FireOverlay:IsA("ImageLabel") then
                FireOverlay.ImageTransparency = 0.12;
                FireOverlay.ImageColor3 = Color3.new(1, 0.94, 0.85);
            end;
        end;
    end;
end);

local function expanded(p426: table, p427: number, p428: number) -- Line: 1906
    -- upvalues: MinX (copy), u3 (copy), MinY (copy), u4 (copy)
    return {
        left = math.max(p426.left - p427, MinX),
        right = math.min(p426.right + p427, u3),
        bottom = math.max(p426.bottom - p428, MinY),
        top = math.min(p426.top + p428, u4)
    };
end;

local function buildBlock(p429: number, p430: number, p431: table) -- Line: 1914
    -- upvalues: u7 (copy), u96 (ref), host (copy), activate (copy), markAround (copy)
    for i = p429 * 8, p429 * 8 + 8 - 1 do
        local v432 = i;

        for i2 = p430 * 8, p430 * 8 + 8 - 1 do
            local v433 = (v432 + 4096) * 8192 + (i2 + 4096);
            local v434 = i2;

            for i3 = 1, 3 do
                local v435 = u7[i3][v433];
                local v436;

                if v435 and (v435.spec and not v435.chunk) then
                    if u96 <= os.clock() then
                        return false;
                    end;

                    host(v435);

                    if v435.live and not v435.occluded then
                        activate(v435);
                    end;

                    if i3 == 1 and (p431.left - 1 <= v432 and (v432 <= p431.right + 1 and (p431.bottom - 1 <= v434 and v434 <= p431.top + 1))) then
                        markAround(v432, v434);
                        v436 = i3;
                    else
                        v436 = i3;
                    end;
                else
                    v436 = i3;
                end;
            end;
        end;
    end;

    return true;
end;

local function buildAhead(p437: table, p438: boolean, p439: boolean) -- Line: 1941
    -- upvalues: expanded (copy), u104 (ref), u105 (ref), u102 (copy), u103 (ref), u100 (copy), u96 (ref), buildBlock (copy), u15 (ref), TileIndex (copy)
    local v440 = 8;
    local v441 = 8;

    if p438 then
        v440 = v440 + (p437.right - p437.left + 1);
        v441 = v441 + (p437.top - p437.bottom + 1);
    end;

    local v442 = expanded(p437, v440, v441);
    local v443 = v442.left // 8;
    local v444 = v442.right // 8;
    local v445 = v442.bottom // 8;
    local v446 = v442.top // 8;
    local v447 = `{v443}:{v444}:{v445}:{v446}`;

    if v447 ~= u104 or u105 then
        u104 = v447;
        u105 = false;
        table.clear(u102);
        u103 = 1;
        local v448 = (p437.left + p437.right + 1) / 2 / 8;
        local v449 = (p437.bottom + p437.top + 1) / 2 / 8;
        local u450 = {};

        for i = v443, v444 do
            local v451 = i;

            for i2 = v445, v446 do
                local v452 = (v451 + 512) * 1024 + (i2 + 512);
                local v453;

                if u100[v452] then
                    v453 = i2;
                else
                    u450[v452] = (v451 + 0.5 - v448) ^ 2 + (i2 + 0.5 - v449) ^ 2;
                    table.insert(u102, v452);
                    v453 = i2;
                end;
            end;
        end;

        table.sort(u102, function(p454, p455) -- Line: 1967
            -- upvalues: u450 (copy)
            return u450[p454] < u450[p455];
        end);
    end;

    while p439 and (u103 <= #u102 and os.clock() < u96) do
        local v456 = u102[u103];

        if u100[v456] or buildBlock(v456 // 1024 - 512, v456 % 1024 - 512, p437) then
            u100[v456] = true;
            u103 = u103 + 1;
        end;
    end;

    local v457 = u15;
    local v458 = TileIndex.Arrived(v457, v442.left, v442.right, v442.bottom, v442.top);
    local v459;

    if p438 then
        local v460 = 0;
        local v461 = 0;

        for i = v443, v444 do
            local v462 = i;

            for i2 = v445, v446 do
                v460 = v460 + 1;
                local v463;

                if u100[(v462 + 512) * 1024 + (i2 + 512)] and TileIndex.Arrived(v457, v462 * 8, v462 * 8 + 8 - 1, i2 * 8, i2 * 8 + 8 - 1) then
                    v461 = v461 + 1;
                    v463 = i2;
                else
                    v463 = i2;
                end;
            end;
        end;

        if v460 > 0 then
            v459 = v461 / v460;
        else
            v459 = 1;
        end;
    else
        v459 = 1;
    end;

    return u103 > #u102, v458, v459;
end;

local function releaseBlock(p464: number, p465: number, p466: number) -- Line: 1996
    -- upvalues: u7 (copy), unhost (copy)
    for i = p464 * 8, p464 * 8 + 8 - 1 do
        local v467 = i;

        for i2 = p465 * 8, p465 * 8 + 8 - 1 do
            local v468 = (v467 + 4096) * 8192 + (i2 + 4096);
            local _ = i2;

            for i3 = 1, 3 do
                local v469 = u7[i3][v468];
                local v470;

                if v469 and (v469.chunk and not v469.live) then
                    if p466 <= os.clock() then
                        return false;
                    end;

                    unhost(v469);
                    v470 = i3;
                else
                    v470 = i3;
                end;
            end;
        end;
    end;

    return true;
end;

local function releaseFar(p471: table) -- Line: 2013
    -- upvalues: expanded (copy), u107 (ref), u106 (copy), u108 (ref), u101 (copy), releaseBlock (copy)
    local os_clock_ret = os.clock();
    local v472 = expanded(p471, 20, 20);
    local v473 = v472.left // 8;
    local v474 = v472.right // 8;
    local v475 = v472.bottom // 8;
    local v476 = v472.top // 8;

    if u107 > #u106 then
        if os_clock_ret < u108 then
            return;
        end;

        u108 = os_clock_ret + 0.5;
        table.clear(u106);
        u107 = 1;

        for i in pairs(u101) do
            local v477 = i // 1024 - 512;
            local v478 = i % 1024 - 512;

            if v477 < v473 or (v474 < v477 or (v478 < v475 or v476 < v478)) then
                table.insert(u106, i);
            end;
        end;
    end;

    local v479 = os_clock_ret + 0.001;

    while u107 <= #u106 and os.clock() < v479 do
        local v480 = u106[u107];
        local v481 = v480 // 1024 - 512;
        local v482 = v480 % 1024 - 512;

        if v473 <= v481 and (v481 <= v474 and (v475 <= v482 and v482 <= v476)) or releaseBlock(v481, v482, v479) then
            u107 = u107 + 1;
        end;
    end;
end;

RunService:BindToRenderStep("TopianTileVisibility", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 2043
    -- upvalues: retire (copy), LocalPlayer (copy), TileMath (copy), u33 (ref), u34 (ref), refreshWrench (copy), PlayerGui (copy), u96 (ref), u97 (copy), u99 (ref), TileIndex (copy), u15 (ref), detachWorld (copy), attachWorld (copy), u16 (ref), u17 (ref), u31 (ref), u30 (ref), applyShaderChunks (copy), u20 (copy), updateLockSprite (copy), u32 (ref), u28 (ref), ScreenOverscan (copy), GraphicsSettings (copy), MinX (copy), u3 (copy), MinY (copy), u4 (copy), u14 (ref), forEachOutside (copy), hideCell (copy), showCell (copy), attachSome (copy), updateOcclusion (copy), u98 (copy), u8 (copy), buildArt (copy), TileSprites (copy), host (copy), activate (copy), markAround (copy), buildAhead (copy), u109 (ref), releaseFar (copy), u332 (ref), u331 (copy), updateAnimations (copy)
    retire();

    if LocalPlayer:GetAttribute("WrenchActive") == true then
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        local v483, v484;

        if Character then
            v483, v484 = TileMath.WorldToGrid(Character.Position);
        else
            v483 = (1 / 0);
            v484 = (1 / 0);
        end;

        if v483 ~= u33 or v484 ~= u34 then
            refreshWrench();
        end;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (workspace_CurrentCamera and (workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable and workspace_CurrentCamera.ViewportSize.Y > 0)) then
        return;
    end;

    local v485 = PlayerGui:GetAttribute("TileLoadBoost") == true;
    u96 = os.clock() + (v485 and 0.025 or (next(u97) == nil and 0.002 or 0.006));
    u99 = 0;
    local v486 = TileIndex.Current();

    if v486 ~= u15 then
        detachWorld();

        if v486 then
            attachWorld(v486);
        end;
    end;

    if not v486 then
        if PlayerGui:GetAttribute("TilesReady") ~= nil then
            PlayerGui:SetAttribute("TilesReady", nil);
        end;

        return;
    end;

    local u487 = TileIndex.World();

    if u487 ~= u16 then
        if u17 then
            u17:Disconnect();
        end;

        u16 = u487;
        local v488;

        if u487 then
            v488 = u487.AttributeChanged:Connect(function(p489: string) -- Line: 2063
                -- upvalues: u487 (copy), u31 (ref), u30 (ref), applyShaderChunks (ref), u15 (ref), u20 (ref), updateLockSprite (ref), u16 (ref)
                if p489 == "WeatherId" then
                    local Attribute = u487:GetAttribute("WeatherId");
                    local v490 = typeof(Attribute) ~= "number" and 0 or Attribute;

                    if v490 ~= u31 then
                        u31 = v490;

                        if u30 then
                            applyShaderChunks();
                        end;
                    end;
                end;

                if not u15 then
                    return;
                end;

                for i in pairs(u20) do
                    updateLockSprite(i, u16);
                end;
            end);
        else
            v488 = nil;
        end;

        u17 = v488;
        local v491;

        if u487 then
            v491 = u487:GetAttribute("WeatherId");
        else
            v491 = nil;
        end;

        local v492 = typeof(v491) ~= "number" and 0 or v491;

        if v492 ~= u31 then
            u31 = v492;

            if u30 then
                applyShaderChunks();
            end;
        end;

        if u15 then
            for i in pairs(u20) do
                updateLockSprite(i, u16);
            end;
        end;
    end;

    u32 = u32 + 1;
    local os_clock_ret = os.clock();

    if u28 <= os_clock_ret then
        u28 = os_clock_ret + 0.25;

        if u15 then
            for i in pairs(u20) do
                updateLockSprite(i, u16);
            end;
        end;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local v493 = Position.Z - TileMath.PlaneZ() + 1;
    local math_rad_ret = math.rad(workspace_CurrentCamera.FieldOfView / 2);
    local v494 = v493 * math.tan(math_rad_ret);
    local v495 = v494 * workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y;
    local v496 = 2 * v494 / workspace_CurrentCamera.ViewportSize.Y;
    local v497, v498 = ScreenOverscan.Horizontal(workspace_CurrentCamera);
    local v499, v500 = TileMath.WorldToGrid(Position - Vector3.new(v495 + v497 * v496, v494, 0));
    local v501, v502 = TileMath.WorldToGrid(Position + Vector3.new(v495 + v498 * v496, v494, 0));
    local v503 = GraphicsSettings.CullMargin();
    local math_max_ret = math.max(v499 - v503, MinX);
    local math_min_ret = math.min(v501 + v503, u3);
    local math_max_ret2 = math.max(v500 - v503, MinY);
    local math_min_ret2 = math.min(v502 + v503, u4);
    local v504 = u14;

    if not (v504 and (v504.left == math_max_ret and (v504.right == math_min_ret and (v504.bottom == math_max_ret2 and v504.top == math_min_ret2)))) then
        local v505 = {
            left = math_max_ret,
            right = math_min_ret,
            bottom = math_max_ret2,
            top = math_min_ret2
        };
        local v506 = u14;
        u14 = v505;

        if v506 then
            forEachOutside(v506, v505, hideCell);
        end;

        forEachOutside(v505, v506, showCell);
    end;

    attachSome(u96);
    updateOcclusion();

    if next(u98) ~= nil then
        for i = 1, 2 do
            local v507 = i;

            for i2 in pairs(u98) do
                if u96 <= os.clock() then
                    break;
                end;

                if v507 ~= 1 or i2.live and not i2.occluded then
                    u98[i2] = nil;

                    if u8[i2.tile] == i2 and (i2.sprite and i2.spec) then
                        buildArt(i2);
                        TileSprites.NotifyBuilt(i2.tile);
                    end;
                end;
            end;
        end;
    end;

    if next(u97) ~= nil then
        for i in pairs(u97) do
            if u96 <= os.clock() then
                break;
            end;

            u97[i] = nil;

            if i.live and u8[i.tile] == i then
                host(i);

                if not i.occluded then
                    activate(i);
                end;

                if i.layer == 1 then
                    markAround(i.x, i.y);
                end;
            end;
        end;
    end;

    local v508 = u14;
    local v509, v509, v510 = buildAhead(v508, v485, next(u97) == nil);

    if v485 then
        u109 = os.clock() + 3;
    end;

    if u109 <= os.clock() then
        releaseFar(v508);
    end;

    if v509 then
        if u332 > #u331 then
            if next(u97) ~= nil then
                v509 = false;
            end;
        else
            v509 = false;
        end;
    end;

    local v511;

    if v485 then
        v511 = v509 and 1 or math.min(v510, 0.97);
    else
        v511 = nil;
    end;

    if PlayerGui:GetAttribute("TileLoadProgress") ~= v511 then
        PlayerGui:SetAttribute("TileLoadProgress", v511);
    end;

    local v512;

    if v509 then
        v512 = v486.Name;
    else
        v512 = nil;
    end;

    if PlayerGui:GetAttribute("TilesReady") ~= v512 then
        PlayerGui:SetAttribute("TilesReady", v512);
    end;

    updateAnimations(workspace:GetServerTimeNow());
end);
script.Destroying:Connect(function() -- Line: 2154
    -- upvalues: RunService (copy), u76 (copy), u49 (copy), u425 (copy), u262 (copy), u354 (copy), u361 (copy), u362 (copy), u364 (copy), detachWorld (copy), u334 (copy), retire (copy)
    RunService:UnbindFromRenderStep("TopianTileVisibility");
    u76:Disconnect();
    u49:Disconnect();
    u425:Disconnect();
    u262();
    u354();
    u361();
    u362();
    u364();
    detachWorld();

    while #u334 > 0 do
        retire();
    end;
end);