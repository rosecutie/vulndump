-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Workspace = game:GetService("Workspace");
local AssetImages = require(script.Parent.AssetImages);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local ItemTint = require(script.Parent.ItemTint);
local TileAnimations = require(script.Parent.TileAnimations);
local TileArtCodec = require(script.Parent.TileArtCodec);
local TileConfig = require(script.Parent.TileConfig);
local TileIndex = require(script.Parent.TileIndex);
local TileSpread = require(script.Parent.TileSpread);
local LocalPlayer = Players.LocalPlayer;
local ActionType = TileConfig.ActionType;
local u1 = {};
local u2 = {};

for _, v in ipairs({ 6, 7, 11, 12, 14, 15, 16, 17, 18, 19, 21, 24, 25, 27, 28, 29, 31, 32, 36, 38, 40, 41, 42, 43, 45, 50, 54, 55, 56, 59, 67, 81, 90, 116 }) do
    u1[v] = true;
end;

u2.PREDICTED = u1;
local u3 = {};

local function answerWindow() -- Line: 59
    -- upvalues: LocalPlayer (copy)
    local success, result = pcall(LocalPlayer.GetNetworkPing, LocalPlayer);
    local v4 = (not success or typeof(result) ~= "number") and 0.15 or result;

    return math.clamp(v4 * 4 + 0.8, 1.5, 4);
end;

function u2.Supported(p5: number) -- Line: 66
    -- upvalues: ItemAtlas (copy), TileConfig (copy), ActionType (copy), u1 (copy)
    local v6 = ItemAtlas[p5];

    if not (v6 and (p5 ~= 5640 and not (TileConfig.IsLock(p5) or TileConfig.IsConsumable(p5)))) then
        return false;
    end;

    if v6.kind == ActionType.LOCK or not u1[v6.kind] then
        return false;
    end;

    return TileConfig.GetPlacementLayer(p5) ~= nil;
end;

local function seedArt(p7: userdata, p8: any) -- Line: 74
    -- upvalues: ItemIcon (copy)
    local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
    local Frame = Instance.new("Frame");
    Frame.Name = "Sprout";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 1);
    Frame.Position = UDim2.new(0.5, 1, 1, 0);
    Frame.Size = UDim2.fromOffset(10, 10);
    Frame.Parent = p7;
    ItemIcon.Sprite(Frame, "tiles_page1.png", Vector2.new(p8.treeBase * 32, 608), 32, UDim2_fromScale_ret).ImageColor3 = p8.baseColor;
    local v9 = ItemIcon.Sprite(Frame, "tiles_page1.png", Vector2.new(p8.treeLeaves * 32, 576), 32, UDim2_fromScale_ret);
    v9.ImageColor3 = p8.overlayColor;
    v9.ZIndex = 2;
end;

function u2.ArtFor(u10: number, u11: string, u12: number, u13: number) -- Line: 93
    -- upvalues: ItemAtlas (copy), TileConfig (copy), seedArt (copy), TileArtCodec (copy), ItemIcon (copy), TileIndex (copy), TileSpread (copy), ActionType (copy), TileAnimations (copy), AssetImages (copy), ItemTint (copy)
    local v14 = ItemAtlas[u10];

    if not v14 then
        return nil;
    end;

    local u15 = u11 == TileConfig.Layers.FOREGROUND;
    local Folder = Instance.new("Folder");

    if v14.seed then
        seedArt(Folder, v14.seed);
        local v16 = TileArtCodec.Encode(Folder);
        Folder:Destroy();

        if v16 == "" then
            return nil;
        end;

        return v16;
    end;

    local v17 = ItemIcon.Sprite(Folder, v14.sheet, Vector2.new(v14.x, v14.y), 32, UDim2.fromScale(1, 1));
    v17.ZIndex = 2;
    local World = TileConfig.World;

    local function inWorldX(p18: number) -- Line: 108
        -- upvalues: World (copy)
        local v19;

        if World.MinX <= p18 then
            v19 = p18 < World.MinX + World.Width;
        else
            v19 = false;
        end;

        return v19;
    end;

    local function inWorld(p20: number, p21: number) -- Line: 111
        -- upvalues: World (copy)
        local v22;

        if World.MinX <= p20 then
            v22 = p20 < World.MinX + World.Width;
        else
            v22 = false;
        end;

        if v22 then
            if World.MinY <= p21 then
                v22 = p21 < World.MinY + World.Height;
            else
                v22 = false;
            end;
        end;

        return v22;
    end;

    local function neighbor(p23: number, p24: number, p25: string?) -- Line: 114
        -- upvalues: TileIndex (ref), u11 (copy), u12 (copy), u13 (copy)
        local v26 = TileIndex.At(p25 or u11, u12 + p23, u13 + p24);

        if v26 and (v26.x == u12 and v26.y == u13) and (p25 or u11) == u11 then
            return nil;
        end;

        return v26;
    end;

    local v38 = TileSpread.Offset(u10, function(p27: number, p28: number) -- Line: 120, Name: same
        -- upvalues: u12 (copy), World (copy), TileIndex (ref), u11 (copy), u13 (copy), TileSpread (ref), u10 (copy), u15 (copy)
        local v29 = u12 + p27;
        local v30;

        if World.MinX <= v29 then
            v30 = v29 < World.MinX + World.Width;
        else
            v30 = false;
        end;

        if not v30 then
            return true;
        end;

        local v31 = TileIndex.At(u11, u12 + p27, u13 + p28);

        if v31 and (v31.x == u12 and (v31.y == u13 and u11 == u11)) then
            v31 = nil;
        end;

        local v32;

        if v31 == nil then
            v32 = false;
        else
            v32 = TileSpread.Matches(u10, u15, v31.id, v31:GetAttribute("TileFlags"));
        end;

        return v32;
    end, function(p33: number, p34: number) -- Line: 125, Name: canClingTo
        -- upvalues: TileConfig (ref), TileIndex (ref), u11 (copy), u12 (copy), u13 (copy)
        local FOREGROUND = TileConfig.Layers.FOREGROUND;
        local v35 = TileIndex.At(FOREGROUND or u11, u12 + p33, u13 + p34);

        if v35 and (v35.x == u12 and v35.y == u13) then
            if (FOREGROUND or u11) == u11 then
                v35 = nil;
            end;
        end;

        local v36 = v35 and v35.id and TileConfig.GetItem(v35.id);

        if not v36 or (v36.collisionType or TileConfig.CollisionType.NONE) == TileConfig.CollisionType.NONE then
            return false;
        end;

        local v37 = v35:GetAttribute("TileFlags") or 0;

        if v36.collisionType == TileConfig.CollisionType.SWITCHEROO and bit32.band(v37, TileConfig.TileFlag.OPEN) ~= 0 then
            return false;
        end;

        if v36.collisionType == TileConfig.CollisionType.ENTRANCE and bit32.band(v37, TileConfig.TileFlag.PUBLIC) ~= 0 then
            return false;
        end;

        local id = v35.id;

        if id == 15488 or (id == 15490 or (id == 16758 or id == 16760)) then
            return false;
        end;

        return require(script.Parent.Kinematics2D).ClassifyHazard(v36.actionType, v37) == nil;
    end, false);

    if v14.kind ~= ActionType.LOCK then
        local v39 = Vector2.new(v14.x, v14.y) + v38 * 32;

        if u10 == 24 or u10 == 28 then
            local Vector2_new = Vector2.new;
            local v40 = u12 + 0;
            local v41;

            if World.MinX <= v40 then
                v41 = v40 < World.MinX + World.Width;
            else
                v41 = false;
            end;

            local v42;

            if v41 then
                local v43 = TileIndex.At(u11, u12 + 0, u13 + 1);

                if v43 and (v43.x == u12 and (v43.y == u13 and u11 == u11)) then
                    v43 = nil;
                end;

                if v43 == nil then
                    v42 = false;
                else
                    v42 = TileSpread.Matches(u10, u15, v43.id, v43:GetAttribute("TileFlags"));
                end;
            else
                v42 = true;
            end;

            v39 = Vector2_new((v42 and 23 or 22) * 32, 0);
        end;

        if TileAnimations[u10] then
            v17:SetAttribute("AnimationBase", v39);
        end;

        local v44;

        if v14.spreadType == 2 and (v38 == Vector2.zero and not TileAnimations[u10]) then
            v44 = require(script.Parent.BlobInteriors)[u10];
        else
            v44 = nil;
        end;

        if v14.spreadType == 2 then
            v17.Image = AssetImages.Get(v44 and "blob_interiors.png" or v14.sheet);
        end;

        if v44 then
            v17.ImageRectOffset = Vector2.new(v44.x, v44.y);
            v17.ImageRectSize = Vector2.new(32, 32);
        else
            local v45 = (v14.spreadType == 2 or (v14.kind == 69 or (v14.kind == 71 or u10 == 3496))) and 0.1 or 1.25;
            v17.ImageRectOffset = v39 + Vector2.new(v45, v45);
            v17.ImageRectSize = Vector2.new(32 - v45 * 2, 32 - v45 * 2);
        end;
    end;

    local v46 = ItemTint.Resolve(v14, "tile");

    if v46 then
        if v46.rainbow then
            v17.ImageColor3 = ItemTint.WHITE;
        elseif v46.base then
            v17.ImageColor3 = v46.base;
        end;

        if v46.hasOverlay then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "ColorOverlay";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = v17.Image;
            ImageLabel.Size = v17.Size;
            ImageLabel.Position = v17.Position;
            ImageLabel.AnchorPoint = v17.AnchorPoint;
            ImageLabel.ResampleMode = v17.ResampleMode;
            ImageLabel.ImageRectSize = v17.ImageRectSize;
            ImageLabel.ImageRectOffset = v17.ImageRectOffset + Vector2.new(32, 0);
            ImageLabel.ZIndex = v17.ZIndex + 1;
            ImageLabel.ImageColor3 = v46.overlay or ItemTint.WHITE;
            ImageLabel.Parent = Folder;
        end;
    end;

    if u15 then
        local v54 = TileSpread.SyncSteamOverlay(Folder, u10, v17, v14, false, function(p47: number, p48: number) -- Line: 181
            -- upvalues: u12 (copy), u13 (copy), World (copy), TileIndex (ref), u11 (copy), TileSpread (ref)
            local v49 = u12 + p47;
            local v50 = u13 + p48;
            local v51;

            if World.MinX <= v49 then
                v51 = v49 < World.MinX + World.Width;
            else
                v51 = false;
            end;

            if v51 then
                if World.MinY <= v50 then
                    v51 = v50 < World.MinY + World.Height;
                else
                    v51 = false;
                end;
            end;

            if not v51 then
                return false;
            end;

            local v52 = TileIndex.At(u11, u12 + p47, u13 + p48);

            if v52 and (v52.x == u12 and (v52.y == u13 and u11 == u11)) then
                v52 = nil;
            end;

            local v53;

            if v52 == nil then
                v53 = false;
            else
                v53 = TileSpread.SteampunkNeighbor(v52.id, v52:GetAttribute("TileFlags"));
            end;

            return v53;
        end);

        local function exposed(p55: number, p56: number) -- Line: 186
            -- upvalues: u12 (copy), u13 (copy), World (copy), TileIndex (ref), u11 (copy), ItemAtlas (ref)
            local v57 = u12 + p55;
            local v58 = u13 + p56;
            local v59;

            if World.MinX <= v57 then
                v59 = v57 < World.MinX + World.Width;
            else
                v59 = false;
            end;

            if v59 then
                if World.MinY <= v58 then
                    v59 = v58 < World.MinY + World.Height;
                else
                    v59 = false;
                end;
            end;

            if not v59 then
                return false;
            end;

            local v60 = TileIndex.At(u11, u12 + p55, u13 + p56);

            if v60 and (v60.x == u12 and (v60.y == u13 and u11 == u11)) then
                v60 = nil;
            end;

            local v61 = v60 and v60.id and ItemAtlas[v60.id];
            local v62;

            if v60 == nil then
                v62 = true;
            elseif v61 == nil then
                v62 = false;
            else
                v62 = v61.seed ~= nil;
            end;

            return v62;
        end;

        local v63;

        if v14.collisionType == 1 or (v14.collisionType == 2 or v14.collisionType == 4) then
            v63 = v14.kind ~= 3;
        else
            v63 = false;
        end;

        local v64;

        if bit32.band(v14.editableType or 0, TileConfig.EditType.NO_SHADOW) == 0 then
            if v14.kind == require(script.Parent.MusicConfig).SUPER_MUSIC_KIND and TileIndex.World() ~= nil then
                v64 = TileIndex.World():GetAttribute("DisableMusicRender") == true;
            else
                v64 = false;
            end;
        else
            v64 = true;
        end;

        if not v64 then
            if v63 then
                local v65 = u12 + -1;
                local v66 = u13 + 0;
                local v67;

                if World.MinX <= v65 then
                    v67 = v65 < World.MinX + World.Width;
                else
                    v67 = false;
                end;

                if v67 then
                    if World.MinY <= v66 then
                        v67 = v66 < World.MinY + World.Height;
                    else
                        v67 = false;
                    end;
                end;

                local v68;

                if v67 then
                    local v69 = TileIndex.At(u11, u12 + -1, u13 + 0);

                    if v69 and (v69.x == u12 and (v69.y == u13 and u11 == u11)) then
                        v69 = nil;
                    end;

                    local v70 = v69 and v69.id and ItemAtlas[v69.id];

                    if v69 == nil then
                        v68 = true;
                    elseif v70 == nil then
                        v68 = false;
                    else
                        v68 = v70.seed ~= nil;
                    end;
                else
                    v68 = false;
                end;

                if v68 then
                    v17:SetAttribute("Shadow", true);

                    if v54 then
                        v54:SetAttribute("Shadow", true);
                    end;
                else
                    local v71 = u12 + 0;
                    local v72 = u13 + -1;
                    local v73;

                    if World.MinX <= v71 then
                        v73 = v71 < World.MinX + World.Width;
                    else
                        v73 = false;
                    end;

                    if v73 then
                        if World.MinY <= v72 then
                            v73 = v72 < World.MinY + World.Height;
                        else
                            v73 = false;
                        end;
                    end;

                    local v74;

                    if v73 then
                        local v75 = TileIndex.At(u11, u12 + 0, u13 + -1);

                        if v75 and (v75.x == u12 and (v75.y == u13 and u11 == u11)) then
                            v75 = nil;
                        end;

                        local v76 = v75 and v75.id and ItemAtlas[v75.id];

                        if v75 == nil then
                            v74 = true;
                        elseif v76 == nil then
                            v74 = false;
                        else
                            v74 = v76.seed ~= nil;
                        end;
                    else
                        v74 = false;
                    end;

                    if v74 then
                        v17:SetAttribute("Shadow", true);

                        if v54 then
                            v54:SetAttribute("Shadow", true);
                        end;
                    else
                        local v77 = u12 + -1;
                        local v78 = u13 + -1;
                        local v79;

                        if World.MinX <= v77 then
                            v79 = v77 < World.MinX + World.Width;
                        else
                            v79 = false;
                        end;

                        if v79 then
                            if World.MinY <= v78 then
                                v79 = v78 < World.MinY + World.Height;
                            else
                                v79 = false;
                            end;
                        end;

                        local v80;

                        if v79 then
                            local v81 = TileIndex.At(u11, u12 + -1, u13 + -1);

                            if v81 and (v81.x == u12 and (v81.y == u13 and u11 == u11)) then
                                v81 = nil;
                            end;

                            local v82 = v81 and v81.id and ItemAtlas[v81.id];

                            if v81 == nil then
                                v80 = true;
                            elseif v82 == nil then
                                v80 = false;
                            else
                                v80 = v82.seed ~= nil;
                            end;
                        else
                            v80 = false;
                        end;

                        if v80 then
                            v17:SetAttribute("Shadow", true);

                            if v54 then
                                v54:SetAttribute("Shadow", true);
                            end;
                        end;
                    end;
                end;
            else
                v17:SetAttribute("Shadow", true);

                if v54 then
                    v54:SetAttribute("Shadow", true);
                end;
            end;
        end;
    end;

    local v83 = TileArtCodec.Encode(Folder);
    Folder:Destroy();

    if v83 == "" then
        return nil;
    end;

    return v83;
end;

local function attributesFor(p84: number, p85: string) -- Line: 208
    -- upvalues: ItemAtlas (copy), Workspace (copy)
    local v86 = {
        TileFlags = 0,
        ItemId = p84,
        Art = p85
    };
    local v87 = ItemAtlas[p84];

    if v87 and v87.seed then
        local growTime = v87.growTime;
        local ServerTimeNow = Workspace:GetServerTimeNow();
        v86.PlantedAt = math.floor(ServerTimeNow);
        v86.GrowTime = (typeof(growTime) ~= "number" or growTime < 0) and 60 or growTime;
        v86.Fruit = 1;
    end;

    return v86;
end;

function u2.Place(p88: number, p89: number, p90: string, p91: number) -- Line: 224
    -- upvalues: u2 (copy), TileIndex (copy), attributesFor (copy), u3 (copy)
    if not u2.Supported(p91) then
        return false;
    end;

    local success, result = pcall(u2.ArtFor, p91, p90, p88, p89);

    if not (success and result) then
        return false;
    end;

    local v92 = TileIndex.Predict(p90, p88, p89, (attributesFor(p91, result)));

    if not v92 then
        return false;
    end;

    local v93 = {
        tile = v92,
        sentAt = os.clock()
    };
    table.insert(u3, v93);

    return true;
end;

local u94 = 0;

function u2.Step() -- Line: 236
    -- upvalues: u94 (ref), u3 (copy), LocalPlayer (copy), TileIndex (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret < u94 or #u3 == 0 then
        return;
    end;

    u94 = os_clock_ret + 0.1;
    local success, result = pcall(LocalPlayer.GetNetworkPing, LocalPlayer);
    local v95 = (not success or typeof(result) ~= "number") and 0.15 or result;
    local math_clamp_ret = math.clamp(v95 * 4 + 0.8, 1.5, 4);
    local v96 = 1;

    while u3[v96] do
        local v97 = u3[v96];
        local tile = v97.tile;

        if tile.alive and tile.predicted then
            if math_clamp_ret < os_clock_ret - v97.sentAt then
                TileIndex.Unpredict(tile);
                table.remove(u3, v96);
            else
                v96 = v96 + 1;
            end;
        else
            table.remove(u3, v96);
        end;
    end;
end;

return u2;