-- Decompiled with Potassium's decompiler.

local Zombie = require(script.Parent.Zombie);
local ItemRenderer = require(script.Parent.ItemRenderer);
local u1 = {
    Items = table.freeze({
        [138] = 1,
        [366] = 2,
        [472] = 3,
        [594] = 4,
        [768] = 5,
        [900] = 6,
        [910] = 7,
        [1250] = 7,
        [930] = 8,
        [1010] = 8,
        [1016] = 9,
        [1204] = 10,
        [1378] = 11,
        [1440] = 12,
        [1464] = 2,
        [1484] = 13,
        [1512] = 14,
        [1542] = 15,
        [1570] = 18,
        [1576] = 16,
        [1648] = 14,
        [1676] = 17,
        [1710] = 18,
        [1712] = 18,
        [1714] = 18,
        [1748] = 19,
        [1780] = 20,
        [1782] = 21,
        [1804] = 22,
        [1868] = 23,
        [1874] = 24,
        [1946] = 25,
        [1952] = 26,
        [1956] = 27,
        [1960] = 28,
        [1980] = 30,
        [1998] = 23,
        [2066] = 31,
        [2212] = 32,
        [2218] = 33,
        [2220] = 34,
        [2266] = 35,
        [2386] = 36,
        [2388] = 37,
        [2450] = 38,
        [2476] = 39,
        [2512] = 41,
        [2572] = 42,
        [2592] = 43,
        [2720] = 44,
        [2752] = 45,
        [2754] = 46,
        [2756] = 47,
        [2800] = 25,
        [2802] = 49,
        [2854] = 26,
        [2866] = 50,
        [2876] = 51,
        [2878] = 52,
        [2880] = 52,
        [2886] = 54,
        [2890] = 55,
        [2906] = 53,
        [2908] = 29,
        [2910] = 56,
        [2952] = 29,
        [3066] = 57,
        [3108] = 29,
        [3124] = 58,
        [3162] = 29,
        [3168] = 59,
        [3214] = 60,
        [3238] = 61,
        [3274] = 62,
        [3300] = 64,
        [3418] = 65,
        [3466] = 29,
        [3476] = 66,
        [3596] = 67,
        [3680] = 6,
        [3686] = 68,
        [3716] = 69,
        [3736] = 41,
        [3932] = 29,
        [3934] = 29,
        [4136] = 4,
        [4150] = 31,
        [4166] = 29,
        [4170] = 53,
        [4208] = 39,
        [4278] = 53,
        [4290] = 71,
        [4294] = 40,
        [4332] = 7,
        [4464] = 73,
        [4474] = 72,
        [4506] = 29,
        [4644] = 18,
        [4746] = 75,
        [4748] = 40,
        [4778] = 76,
        [4840] = 78,
        [4956] = 29,
        [4996] = 77,
        [5002] = 6,
        [5004] = 32,
        [5006] = 32,
        [5008] = 32,
        [5156] = 21,
        [5160] = 13,
        [5174] = 32,
        [5176] = 77,
        [5194] = 22,
        [5276] = 131,
        [5424] = 4,
        [5456] = 4,
        [5480] = 80,
        [17034] = 105,
        [17036] = 105,
        [17038] = 105,
        [17040] = 105,
        [17042] = 105,
        [6026] = 76,
        [6044] = 18,
        [6058] = 9,
        [6312] = 29,
        [6338] = 41,
        [7146] = 41,
        [7976] = 41,
        [9770] = 80,
        [9772] = 80,
        [10232] = 41,
        [10438] = 41,
        [10994] = 41,
        [6382] = 8,
        [7408] = 61,
        [7504] = 17,
        [7758] = 6,
        [7760] = 6,
        [7784] = 76,
        [8006] = 19,
        [8008] = 19,
        [8010] = 19,
        [8012] = 19,
        [8440] = 29,
        [8554] = 29,
        [8732] = 29,
        [8944] = 131,
        [9158] = 101,
        [9502] = 103,
        [9194] = 60,
        [9272] = 6,
        [9396] = 43,
        [9496] = 29,
        [9500] = 73,
        [9520] = 29,
        [9522] = 29,
        [9534] = 10,
        [9536] = 29,
        [9548] = 43,
        [9732] = 41,
        [9766] = 29,
        [9776] = 21,
        [9782] = 21,
        [9784] = 22,
        [9802] = 13,
        [9804] = 39,
        [9810] = 21,
        [9812] = 43,
        [10048] = 167,
        [10052] = 4,
        [10130] = 4,
        [10336] = 39,
        [10936] = 69,
        [11078] = 31,
        [11080] = 31,
        [11082] = 31,
        [12230] = 237,
        [12308] = 39,
        [12368] = 29,
        [13396] = 248,
        [13398] = 248,
        [15502] = 238,
        [17210] = 107,
        [17212] = 107,
        [17214] = 107,
        [17216] = 107,
        [17218] = 107,
        [17220] = 107
    })
};
local u2 = { "HandId", "AncesId", "BackId", "ChestId", "ShirtId", "PantsId", "FeetId", "FaceItemId", "HatId", "HairId" };
local u3 = {
    [1748] = {
        [1746] = 19,
        [1960] = 28,
        [2758] = 48
    },
    [3274] = {
        [1746] = 62,
        [1960] = 63,
        [2758] = 62
    },
    [3716] = {
        [3714] = 69
    }
};

function u1.Resolve(p4: userdata) -- Line: 213
    -- upvalues: Zombie (copy), u3 (copy), u2 (copy), u1 (copy)
    if Zombie.Worn(p4, "FaceItemId") == 4288 then
        return 53;
    end;

    local v5 = Zombie.Worn(p4, "HandId");

    if v5 == 4840 then
        return 78;
    end;

    local v6;

    if typeof(v5) == "number" then
        v6 = u3[v5];
    else
        v6 = nil;
    end;

    if v6 then
        local v7 = Zombie.Worn(p4, "BackId");
        local v8;

        if typeof(v7) == "number" then
            v8 = v6[v7];
        else
            v8 = nil;
        end;

        if v8 then
            return v8;
        end;
    end;

    for _, v in ipairs(u2) do
        local v9 = Zombie.Worn(p4, v);
        local v10;

        if typeof(v9) == "number" then
            v10 = u1.Items[v9];
        else
            v10 = nil;
        end;

        if v10 then
            return v10;
        end;
    end;

    return 0;
end;

function u1.Wears(p11: userdata, p12: number) -- Line: 234
    -- upvalues: u2 (copy), Zombie (copy)
    for _, v in ipairs(u2) do
        if Zombie.Worn(p11, v) == p12 then
            return true;
        end;
    end;

    return false;
end;

local u13 = {
    [1] = "Laser",
    [8] = "Laser",
    [10] = "Laser",
    [12] = "Laser",
    [14] = "Laser",
    [22] = "Laser",
    [25] = "Laser",
    [31] = "Laser",
    [40] = "Laser",
    [75] = "Laser",
    [2] = "Heart",
    [66] = "Heart",
    [3] = "Gunshot",
    [9] = "Gunshot",
    [34] = "Gunshot",
    [45] = "Gunshot",
    [51] = "Gunshot",
    [62] = "Gunshot",
    [63] = "Gunshot",
    [4] = "ArrowThwip",
    [44] = "ArrowThwip",
    [54] = "ArrowThwip",
    [55] = "ArrowThwip",
    [78] = "ArrowThwip",
    [167] = "ArrowThwip",
    [5] = "Shotgun",
    [6] = "FlameGo",
    [11] = "FlameGo",
    [16] = "FlameGo",
    [19] = "FlameGo",
    [23] = "FlameGo",
    [26] = "FlameGo",
    [28] = "FlameGo",
    [32] = "FlameGo",
    [33] = "FlameGo",
    [38] = "FlameGo",
    [39] = "FlameGo",
    [42] = "FlameGo",
    [48] = "FlameGo",
    [56] = "FlameGo",
    [74] = "FlameGo",
    [77] = "FlameGo",
    [13] = "Obelisk",
    [27] = "Obelisk",
    [46] = "Obelisk",
    [47] = "Obelisk",
    [58] = "Obelisk",
    [17] = "Squirt",
    [20] = "MissileLaunch",
    [72] = "MissileLaunch",
    [21] = "DragonRoar",
    [36] = "Blorb",
    [49] = "Blorb",
    [50] = "Blorb",
    [131] = "Blorb",
    [52] = "MetalHit",
    [57] = "FireHoseSpray",
    [69] = "Forcefield",
    [70] = "Slash",
    [102] = "Obelisk",
    [103] = "Slash",
    [104] = "Slash",
    [238] = "Shotgun",
    [105] = "ArrowThwip",
    [106] = "ArrowThwip",
    [107] = "Slash",
    [18] = false,
    [64] = false,
    [73] = false
};
local u14 = {
    [9176] = "PunchGlass",
    [16248] = "Slash"
};
local u15 = {
    [15] = true,
    [35] = true,
    [37] = true,
    [53] = true,
    [60] = true,
    [71] = true,
    [76] = true
};
local u16 = {
    [29] = true,
    [30] = true,
    [43] = true,
    [237] = true
};

function u1.Sound(p17: userdata) -- Line: 287
    -- upvalues: u1 (copy), u15 (copy), Zombie (copy), u16 (copy), u13 (copy), u14 (copy), ItemRenderer (copy)
    local v18 = u1.Resolve(p17);

    if v18 == 41 then
        if u1.Wears(p17, 3736) then
            return "Hiss3";
        end;

        if u1.Wears(p17, 6338) or (u1.Wears(p17, 7146) or (u1.Wears(p17, 7976) or (u1.Wears(p17, 10232) or (u1.Wears(p17, 10438) or u1.Wears(p17, 10994))))) then
            return "Slash";
        end;
    end;

    if u15[v18] then
        return Zombie.Worn(p17, "HandId") == 4170 and "ChSlash" or "ArrowThwip";
    end;

    if u16[v18] then
        return Zombie.Worn(p17, "HandId") == 3108 and "ChSlash" or "Slash";
    end;

    local v19 = u13[v18];

    if v19 == false then
        return nil;
    end;

    if v19 then
        return v19;
    end;

    local v20 = u14[Zombie.Worn(p17, "HandId")];

    if v20 then
        return v20;
    end;

    local v21 = {
        Hat = Zombie.Worn(p17, "HatId") or 0,
        Shirt = Zombie.Worn(p17, "ShirtId") or 0,
        Pants = Zombie.Worn(p17, "PantsId") or 0,
        Feet = Zombie.Worn(p17, "FeetId") or 0,
        FaceItem = Zombie.Worn(p17, "FaceItemId") or 0,
        Hand = Zombie.Worn(p17, "HandId") or 0,
        Back = Zombie.Worn(p17, "BackId") or 0,
        Hair = Zombie.Worn(p17, "HairId") or 0,
        Chest = Zombie.Worn(p17, "ChestId") or 0,
        Ances = Zombie.Worn(p17, "AncesId") or 0
    };
    local PunchAudio, v22 = ItemRenderer.GetPunchAudio(v21);

    return PunchAudio or (v22 ~= false and "PunchMiss" or nil);
end;

return table.freeze(u1);