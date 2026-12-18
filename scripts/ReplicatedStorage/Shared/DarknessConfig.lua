-- Decompiled with Potassium's decompiler.

local TileConfig = require(script.Parent.TileConfig);
local Zombie = require(script.Parent.Zombie);
local u1 = {
    DARK_BACKGROUNDS = table.freeze({
        [3556] = true,
        [4186] = true,
        [4188] = true,
        [7458] = true,
        [9382] = true,
        [9390] = true
    }),
    LIGHT_BLOCKS_ALWAYS = table.freeze({
        [6] = 3.5,
        [340] = 5.5,
        [2646] = 5.5,
        [3580] = 4.2,
        [3582] = 4.2,
        [3584] = 4.2,
        [4368] = 4.2,
        [5094] = 4.2,
        [5204] = 4.2,
        [6168] = 5.5,
        [6404] = 4.2,
        [7002] = 4.2,
        [7982] = 4.2,
        [9204] = 4.2,
        [12146] = 4.2,
        [15904] = 4.2,
        [15906] = 4.2,
        [15908] = 4.2,
        [16240] = 4.2
    }),
    LIGHT_BLOCKS_PULSE = table.freeze({
        [5040] = 5.2,
        [5620] = 4.2,
        [6976] = 4.2,
        [8824] = 5.2,
        [8826] = 5.2,
        [8828] = 5.2,
        [9020] = 4.2,
        [9022] = 4.2,
        [11582] = 4.2,
        [17312] = 5.2,
        [17334] = 5.2
    }),
    LIGHT_BLOCKS_IF_ON = table.freeze({
        [114] = 5.2,
        [286] = 4.2,
        [410] = 4.2,
        [460] = 4.2,
        [696] = 4.2,
        [1048] = 4.2,
        [1054] = 4.2,
        [1196] = 4.2,
        [2858] = 4.2,
        [3770] = 4.2,
        [4720] = 4.2,
        [5044] = 4.2,
        [5244] = 4.2,
        [5768] = 4.2,
        [6100] = 4.2,
        [6170] = 4.2,
        [6208] = 4.2,
        [6978] = 5.2,
        [7742] = 4.2,
        [7862] = 4.2,
        [7870] = 4.2,
        [7992] = 4.2,
        [8256] = 4.2,
        [8524] = 5.2,
        [9026] = 4.2,
        [9046] = 4.2,
        [9198] = 4.2,
        [9242] = 4.2,
        [9328] = 4.2,
        [9588] = 4.2,
        [9666] = 4.2,
        [9688] = 4.2,
        [9858] = 4.2,
        [9888] = 5.2,
        [10154] = 4.2,
        [10444] = 4.2,
        [10508] = 4.2,
        [10516] = 5.2,
        [10682] = 4.2,
        [10736] = 4.2,
        [11252] = 4.2,
        [11342] = 4.2,
        [11520] = 4.2,
        [11530] = 4.2,
        [11568] = 4.2,
        [11602] = 4.2,
        [12008] = 5.2,
        [12012] = 4.2,
        [12218] = 4.2,
        [12790] = 4.2,
        [12940] = 4.2,
        [13146] = 4.2,
        [13470] = 4.2,
        [14320] = 4.2,
        [15090] = 4.2,
        [15126] = 4.2,
        [15896] = 4.2,
        [16380] = 4.2
    }),
    CHECKPOINTS = table.freeze({
        [410] = true,
        [4720] = true,
        [7992] = true,
        [9026] = true,
        [9198] = true,
        [12940] = true,
        [13470] = true
    }),
    LIGHT_CLOTHING = table.freeze({
        [3574] = 5.5,
        [9364] = 5.5,
        [12138] = 5.5,
        [13714] = 5.5,
        [13716] = 5.5,
        [13718] = 5.5,
        [13938] = 5.5,
        [16898] = 5.5,
        [214] = 4.8,
        [3578] = 4.8,
        [3696] = 4.8,
        [6376] = 4.8,
        [6782] = 4.8,
        [8812] = 4.8,
        [9036] = 4.8,
        [9356] = 4.8,
        [9984] = 4.8,
        [10206] = 4.8,
        [10246] = 4.8,
        [10278] = 4.8,
        [10416] = 4.8,
        [10810] = 4.8,
        [11116] = 4.8,
        [11504] = 4.8,
        [11558] = 4.8,
        [11874] = 4.8,
        [11906] = 4.8,
        [11908] = 4.8,
        [12268] = 4.8,
        [13220] = 4.8,
        [13418] = 4.8,
        [13834] = 4.8,
        [13932] = 4.8,
        [14604] = 4.8,
        [14722] = 4.8,
        [14836] = 4.8,
        [15800] = 4.8,
        [16012] = 4.8,
        [16210] = 4.8,
        [16216] = 4.8,
        [16218] = 4.8,
        [16270] = 4.8,
        [16316] = 4.8,
        [16848] = 4.8,
        [16940] = 4.8
    }),
    NIGHT_VISION = table.freeze({
        [3576] = true,
        [8962] = true,
        [16340] = true
    }),
    CLOTHING_ATTRS = table.freeze({ "HatId", "HairId", "FaceItemId", "ShirtId", "PantsId", "FeetId", "HandId", "BackId", "ChestId", "AncesId" }),
    SELF_HALO_RADIUS = 2,
    SELF_HALO_STRENGTH = 0.72,
    OPEN_AIR_BLEED = 0.35,
    FIRE_RADIUS = 3.5,
    BURNING_AVATAR_RADIUS = 3.2,
    MAX_LIGHT_RADIUS = 6.5
};
local OPEN = TileConfig.TileFlag.OPEN;

function u1.IsDarkBackground(p2) -- Line: 216
    -- upvalues: u1 (copy)
    local v3;

    if typeof(p2) == "number" then
        v3 = u1.DARK_BACKGROUNDS[p2] == true;
    else
        v3 = false;
    end;

    return v3;
end;

function u1.IsLightCandidate(p4) -- Line: 220
    -- upvalues: u1 (copy)
    local v5;

    if typeof(p4) == "number" then
        v5 = (u1.LIGHT_BLOCKS_ALWAYS[p4] ~= nil or u1.LIGHT_BLOCKS_PULSE[p4] ~= nil) and true or u1.LIGHT_BLOCKS_IF_ON[p4] ~= nil;
    else
        v5 = false;
    end;

    return v5;
end;

function u1.BlockLight(p6: any, p7: any, p8: boolean?, p9: boolean?) -- Line: 229
    -- upvalues: u1 (copy), OPEN (copy)
    if typeof(p6) == "number" then
        local v10 = u1.LIGHT_BLOCKS_ALWAYS[p6];

        if v10 then
            return v10, false;
        end;

        local v11 = u1.LIGHT_BLOCKS_PULSE[p6];

        if v11 then
            return v11, true;
        end;

        local v12 = u1.LIGHT_BLOCKS_IF_ON[p6];

        if v12 then
            local v13;

            if typeof(p7) == "number" then
                v13 = bit32.band(p7, OPEN) ~= 0;
            else
                v13 = false;
            end;

            if v13 or p9 == true and u1.CHECKPOINTS[p6] == true then
                return v12, false;
            end;
        end;
    end;

    if p8 == true then
        return u1.FIRE_RADIUS, true;
    end;

    return nil, false;
end;

function u1.ClothingLight(p14: userdata?) -- Line: 254
    -- upvalues: u1 (copy), Zombie (copy)
    if not p14 then
        return nil;
    end;

    local v15 = nil;

    for _, v in ipairs(u1.CLOTHING_ATTRS) do
        local v16 = Zombie.Worn(p14, v);

        if typeof(v16) == "number" then
            local v17 = u1.LIGHT_CLOTHING[v16];

            if v17 and (not v15 or v15 < v17) then
                v15 = v17;
            end;
        end;
    end;

    if p14:GetAttribute("TopianBurning") == true and (not v15 or v15 < u1.BURNING_AVATAR_RADIUS) then
        v15 = u1.BURNING_AVATAR_RADIUS;
    end;

    return v15;
end;

function u1.HasNightVision(p18: userdata?) -- Line: 273
    -- upvalues: u1 (copy), Zombie (copy)
    if not p18 then
        return false;
    end;

    for _, v in ipairs(u1.CLOTHING_ATTRS) do
        local v19 = Zombie.Worn(p18, v);

        if typeof(v19) == "number" and u1.NIGHT_VISION[v19] == true then
            return true;
        end;
    end;

    return false;
end;

return u1;