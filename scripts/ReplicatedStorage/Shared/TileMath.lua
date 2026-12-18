-- Decompiled with Potassium's decompiler.

local TileConfig = require(script.Parent.TileConfig);
local Kinematics2D = require(script.Parent.Kinematics2D);
local u1 = {
    PlaneZ = function() -- Line: 13, Name: PlaneZ
        -- upvalues: TileConfig (copy)
        local LocalPlayer = game:GetService("Players").LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer.Character;
        end;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:GetAttribute("WorldPlaneZ");
        end;

        if typeof(LocalPlayer) == "number" then
            return LocalPlayer;
        end;

        return TileConfig.Z_PLANE;
    end
};
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;
local u2 = TILE_SIZE_X * 0.5;
local u3 = TILE_SIZE_Y * 0.5;
local _ = TileConfig.Z_PLANE;
local BACKGROUND_Z_OFFSET = TileConfig.BACKGROUND_Z_OFFSET;

function u1.WorldToGrid(p4: vector) -- Line: 29
    -- upvalues: u2 (copy), TILE_SIZE_X (copy), u3 (copy), TILE_SIZE_Y (copy)
    return math.floor((p4.X + u2) / TILE_SIZE_X), math.floor((p4.Y + u3) / TILE_SIZE_Y);
end;

function u1.GridToWorld(p5: number, p6: number, p7: any, p8: number?) -- Line: 36
    -- upvalues: u1 (copy), TileConfig (copy), BACKGROUND_Z_OFFSET (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy)
    local v9 = p8 or u1.PlaneZ();

    if p7 == TileConfig.Layers.BACKGROUND then
        v9 = v9 + BACKGROUND_Z_OFFSET;
    end;

    return Vector3.new(p5 * TILE_SIZE_X, p6 * TILE_SIZE_Y, v9);
end;

function u1.IsInsideWorld(p10: number, p11: number) -- Line: 44
    -- upvalues: TileConfig (copy)
    local World = TileConfig.World;
    local v12;

    if World.MinX <= p10 and (p10 < World.MinX + World.Width and World.MinY <= p11) then
        v12 = p11 < World.MinY + World.Height;
    else
        v12 = false;
    end;

    return v12;
end;

function u1.TileKey(p13: number, p14: number) -- Line: 51
    return p13 .. "," .. p14;
end;

function u1.ParseTileKey(p15: string) -- Line: 56
    local string_find_ret = string.find(p15, ",");

    if not string_find_ret then
        return nil, nil;
    end;

    local string_sub_ret = string.sub(p15, 1, string_find_ret - 1);
    local v16 = tonumber(string_sub_ret);
    local string_sub_ret2 = string.sub(p15, string_find_ret + 1);
    local v17 = tonumber(string_sub_ret2);

    if v16 and v17 then
        return v16, v17;
    end;

    return nil, nil;
end;

function u1.GetTileDistance(p18: vector, p19: number, p20: number) -- Line: 68
    -- upvalues: u1 (copy)
    local v21, v22 = u1.WorldToGrid(p18);
    local v23 = v21 - p19;
    local v24 = v22 - p20;

    return math.sqrt(v23 * v23 + v24 * v24);
end;

local function isWithinTileReach(p25: vector, p26: number, p27: number, p28: number) -- Line: 76
    -- upvalues: u1 (copy)
    local v29, v30 = u1.WorldToGrid(p25);
    local v31;

    if math.abs(p26 - v29) <= p28 then
        v31 = math.abs(p27 - v30) <= p28;
    else
        v31 = false;
    end;

    return v31;
end;

function u1.IsInPlacementRange(p32: vector, p33: number, p34: number, p35: number?) -- Line: 82
    -- upvalues: TileConfig (copy), u1 (copy)
    local v36 = TileConfig.PLACE_REACH_TILES + (p35 or 0);
    local v37, v38 = u1.WorldToGrid(p32);
    local v39;

    if math.abs(p33 - v37) <= v36 then
        v39 = math.abs(p34 - v38) <= v36;
    else
        v39 = false;
    end;

    return v39;
end;

function u1.IsInPunchRange(p40: vector, p41: number, p42: number, p43: number?) -- Line: 87
    -- upvalues: TileConfig (copy), u1 (copy)
    local v44 = TileConfig.PLACE_REACH_TILES + (p43 or 0);
    local v45, v46 = u1.WorldToGrid(p40);
    local v47;

    if math.abs(p41 - v45) <= v44 then
        v47 = math.abs(p42 - v46) <= v44;
    else
        v47 = false;
    end;

    return v47;
end;

function u1.FacingToward(p48: number, p49: number, p50: number) -- Line: 94
    -- upvalues: u2 (copy)
    local v51 = p49 - p48;

    return math.abs(v51) < u2 and (p50 < 0 and -1 or 1) or (v51 > 0 and 1 or -1);
end;

function u1.IsInInteractionRange(p52: vector, p53: number, p54: number, p55: number?) -- Line: 100
    -- upvalues: TileConfig (copy), u1 (copy)
    local v56 = p55 or TileConfig.MAX_INTERACTION_RADIUS;
    local v57, v58 = u1.WorldToGrid(p52);
    local v59 = v57 - p53;
    local v60 = v58 - p54;

    return v59 * v59 + v60 * v60 <= v56 * v56;
end;

function u1.RayToPlane(p61: vector, p62: vector, p63: number?) -- Line: 110
    -- upvalues: u1 (copy)
    local v64 = p63 or u1.PlaneZ();
    local Z = p62.Z;

    if math.abs(Z) < 1e-6 then
        return nil;
    end;

    local v65 = (v64 - p61.Z) / Z;

    if v65 < 0 then
        return nil;
    end;

    return p61 + p62 * v65;
end;

function u1.ScreenToGrid(p66: userdata, p67, p68: number?) -- Line: 129
    -- upvalues: u1 (copy)
    local v69 = p66:ViewportPointToRay(p67.X, p67.Y);
    local v70 = u1.RayToPlane(v69.Origin, v69.Direction, p68);

    if not v70 then
        return nil, nil, nil;
    end;

    local v71, v72 = u1.WorldToGrid(v70);

    return v71, v72, v70;
end;

function u1.GetTileBounds(p73: number, p74: number, p75: any) -- Line: 140
    -- upvalues: u1 (copy), TileConfig (copy), u2 (copy), u3 (copy)
    local v76 = u1.GridToWorld(p73, p74, p75);
    local Vector3_new_ret = Vector3.new(u2, u3, (p75 == TileConfig.Layers.BACKGROUND and TileConfig.BACKGROUND_DEPTH or TileConfig.FOREGROUND_DEPTH) * 0.5);

    return v76 - Vector3_new_ret, v76 + Vector3_new_ret;
end;

function u1.OverlapsTileXY(p77: number, p78: number, p79: vector, p80: vector) -- Line: 147
    -- upvalues: TILE_SIZE_X (copy), TILE_SIZE_Y (copy), u2 (copy), u3 (copy)
    local v81 = p77 * TILE_SIZE_X;
    local v82 = p78 * TILE_SIZE_Y;
    local v83;

    if p79.X < v81 + u2 - 0.00001 and (p80.X > v81 - u2 + 0.00001 and p79.Y < v82 + u3 - 0.00001) then
        v83 = p80.Y > v82 - u3 + 0.00001;
    else
        v83 = false;
    end;

    return v83;
end;

local u84 = 10 * Kinematics2D.PIXEL;
local u85 = 4 * Kinematics2D.PIXEL;

function u1.TargetBounds(p86: vector) -- Line: 159
    -- upvalues: Kinematics2D (copy), u84 (copy), u85 (copy)
    local v87, v88 = Kinematics2D.Bounds(p86);
    local Vector3_new_ret = Vector3.new(u84, u85, 0);

    return v87 - Vector3_new_ret, v88 + Vector3_new_ret;
end;

function u1.IsPlayerPunchTarget(p89: vector, p90: vector, p91: number, p92: number, p93: number?) -- Line: 166
    -- upvalues: TILE_SIZE_X (copy), u1 (copy)
    if (p89 - p90).Magnitude > TILE_SIZE_X * (2.5 + (p93 or 0)) then
        return false;
    end;

    local v94, v95 = u1.TargetBounds(p90);

    return u1.OverlapsTileXY(p91, p92, v94, v95);
end;

function u1.CheckAABBOverlap(p96: vector, p97: vector, p98: vector, p99: vector) -- Line: 173
    local v100;

    if p96.X <= p99.X and (p97.X >= p98.X and (p96.Y <= p99.Y and (p97.Y >= p98.Y and p96.Z <= p99.Z))) then
        v100 = p97.Z >= p98.Z;
    else
        v100 = false;
    end;

    return v100;
end;

return u1;