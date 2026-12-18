-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage").Shared;
local ItemAtlas = require(Shared.ItemAtlas);
local ItemIcon = require(Shared.ItemIcon);
local SteamConfig = require(Shared.SteamConfig);
local TileConfig = require(Shared.TileConfig);
local u1 = {};
local u2 = {
    [2] = 2,
    [4] = 5,
    [8] = 2,
    [14] = 2,
    [16] = 3
};
local Vector2_new_ret = Vector2.new(1, 0);
local u3 = { 12, 0, 11, 0, 0, 0, 0, 0, 30, 0, 44, 8, 0, 0, 0, 0, 29, 0, 43, 0, 0, 0, 7, 0, 28, 0, 42, 41, 0, 0, 40, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 9, 0, 0, 0, 0, 0, 46, 0, 36, 35, 0, 0, 0, 0, 45, 0, 33, 0, 0, 0, 32, 0, 39, 0, 27, 23, 0, 0, 24, 18, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 34, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 38, 0, 25, 20, 0, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 31, 0, 0, 0, 3, 0, 37, 0, 26, 22, 0, 0, 19, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 17, 14, 0, 0, 13, 0 };
local u4 = { 12, 11, 15, 8, 14, 7, 13, 2, 10, 9, 6, 4, 5, 3, 1, 0 };

function u1.Offset(p5: number, p6: function, p7: function?, p8: boolean?) -- Line: 53
    -- upvalues: u2 (copy), ItemAtlas (copy), Vector2_new_ret (copy), SteamConfig (copy), u1 (copy)
    local v9 = u2[p5];
    local v10;

    if v9 == nil then
        local v11 = ItemAtlas[p5];

        if v11 then
            v10 = v11.spreadType;
        else
            v10 = v11;
        end;

        if v11 and v11.kind == 49 then
            v10 = -1;
            u2[p5] = v10;
        elseif v10 == 2 or (v10 == 3 or (v10 == 4 or (v10 == 5 or v10 == 7))) then
            u2[p5] = v10;
        else
            u2[p5] = 0;
            v10 = v9;
        end;
    else
        v10 = v9;
    end;

    if v10 == -1 then
        return Vector2_new_ret;
    end;

    local v12 = SteamConfig.LOOMING[p5];

    if v12 then
        return Vector2.new(v12.idle, 0);
    end;

    return u1.ForMode(v10, p6, p7, p8);
end;

function u1.ForMode(p13: number?, p14: function, p15: function?, p16: boolean?) -- Line: 81
    -- upvalues: u4 (copy), u3 (copy)
    if not p13 or p13 == 0 then
        return Vector2.zero;
    end;

    if p13 == 4 then
        if p15 then
            if p15(0, -1) then
                return Vector2.new(3, 0);
            end;

            if p15(0, 1) then
                return Vector2.new(1, 0);
            end;

            if p15(-1, 0) then
                return Vector2.zero;
            end;

            if p15(1, 0) then
                return Vector2.new(2, 0);
            end;
        end;

        return Vector2.new(4, 0);
    end;

    if p13 == 7 then
        local v17 = p14(0, 1);
        local v18 = p14(0, -1);

        return Vector2.new(v17 and v18 and 1 or (v17 and 0 or (v18 and 2 or 3)), 0);
    end;

    local v19 = p14(-1, 0);
    local v20 = p14(1, 0);

    if p13 == 3 then
        if not p16 then
            local v21 = v19;
            v19 = v20;
            v20 = v21;
        end;

        return Vector2.new(v20 and v19 and 1 or (v20 and 2 or (v19 and 0 or 3)), 0);
    end;

    local v22 = p14(0, 1);
    local v23 = p14(0, -1);
    local v24;

    if p13 == 5 then
        v24 = u4[(v22 and 1 or 0) + (v19 and 2 or 0) + (v20 and 4 or 0) + (v23 and 8 or 0) + 1];
    else
        local v25 = (v22 and 2 or 0) + (v19 and 8 or 0) + (v20 and 16 or 0) + (v23 and 64 or 0);

        if v22 and (v19 and p14(-1, 1)) then
            v25 = v25 + 1;
        end;

        if v22 and (v20 and p14(1, 1)) then
            v25 = v25 + 4;
        end;

        if v23 and (v19 and p14(-1, -1)) then
            v25 = v25 + 32;
        end;

        if v23 and (v20 and p14(1, -1)) then
            v25 = v25 + 128;
        end;

        v24 = u3[v25 + 1];
    end;

    return Vector2.new(v24 % 8, (math.floor(v24 / 8)));
end;

function u1.Matches(p26: number, p27: boolean, p28: number?, p29: number?) -- Line: 126
    -- upvalues: TileConfig (copy), SteamConfig (copy)
    if p28 == nil then
        return false;
    end;

    if p27 then
        if p28 % 2 == 0 and bit32.band(p29 or 0, TileConfig.TileFlag.GLUE) ~= 0 then
            return true;
        end;

        if p26 == SteamConfig.PIPE and SteamConfig.AcceptsSteam(p28) then
            return true;
        end;
    end;

    return p28 == p26;
end;

function u1.SteampunkNeighbor(p30: number?, p31: number?) -- Line: 136
    -- upvalues: TileConfig (copy), SteamConfig (copy)
    if p30 == nil or p30 % 2 == 1 then
        return false;
    end;

    return bit32.band(p31 or 0, TileConfig.TileFlag.GLUE) ~= 0 and true or SteamConfig.Steampunk(p30);
end;

function u1.SyncSteamOverlay(p32: any, p33: number, p34: any, p35: any, p36: boolean, p37: function) -- Line: 144
    -- upvalues: SteamConfig (copy), ItemIcon (copy), u1 (copy)
    local RevolverCones = p32:FindFirstChild("RevolverCones");
    local SteampunkFrame = p32:FindFirstChild("SteampunkFrame");

    if p33 ~= SteamConfig.REVOLVER or p35.seed ~= nil then
        if RevolverCones then
            RevolverCones:Destroy();
            p34.ZIndex = 2;
        end;

        if p35.seed ~= nil or p35.kind ~= SteamConfig.STEAMPUNK_KIND and p35.kind ~= SteamConfig.ORGAN_KIND then
            if SteampunkFrame then
                SteampunkFrame:Destroy();
            end;

            return nil;
        end;

        local v38 = u1.ForMode(2, p37);

        if v38 == Vector2.zero then
            if SteampunkFrame then
                SteampunkFrame:Destroy();
            end;

            return nil;
        end;

        local Vector2_new_ret2 = Vector2.new((8 + v38.X) * 32, v38.Y * 32);

        if not (SteampunkFrame and SteampunkFrame:IsA("ImageLabel")) then
            SteampunkFrame = ItemIcon.Sprite(p32, "tiles_page5.png", Vector2_new_ret2, 32, UDim2.fromScale(1, 1));
        end;

        SteampunkFrame.Name = "SteampunkFrame";
        SteampunkFrame.ZIndex = 3;
        SteampunkFrame.ImageRectOffset = Vector2_new_ret2 + Vector2.new(0.1, 0.1);

        return SteampunkFrame;
    end;

    if SteampunkFrame then
        SteampunkFrame:Destroy();
    end;

    p34.ZIndex = 3;
    local Vector2_new_ret2 = Vector2.new(p35.x, p35.y + 32);

    if not (RevolverCones and RevolverCones:IsA("ImageLabel")) then
        RevolverCones = ItemIcon.Sprite(p32, p35.sheet, Vector2_new_ret2, 32, UDim2.fromScale(1, 1));
    end;

    RevolverCones.Name = "RevolverCones";
    RevolverCones.ZIndex = 2;
    RevolverCones.AnchorPoint = Vector2.new(0.5, 0);
    RevolverCones.Position = UDim2.fromScale(0.5, 0);
    RevolverCones.Size = UDim2.fromScale(1, 1);
    RevolverCones.ImageRectOffset = Vector2_new_ret2 + Vector2.new(p36 and 31.9 or 0.1, 0.1);
    RevolverCones.ImageRectSize = Vector2.new(p36 and -31.8 or 31.8, 31.8);

    return RevolverCones;
end;

return u1;