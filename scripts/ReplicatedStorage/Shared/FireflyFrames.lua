-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.AssetImages);
local u1 = { AssetImages.Get("zzz_firefly_blade.png"), AssetImages.Get("zzz_firefly_pilot.png"), AssetImages.Get("zzz_firefly_armor.png") };
local u2 = {
    Sword = {
        idle = {
            page = 1,
            top = 0,
            columns = 8,
            count = 8,
            size = Vector2.new(43, 23),
            anchor = Vector2.new(10, 17)
        },
        walk = {
            page = 1,
            top = 23,
            columns = 16,
            count = 16,
            size = Vector2.new(44, 26),
            anchor = Vector2.new(10, 19)
        },
        run = {
            page = 1,
            top = 49,
            columns = 8,
            count = 8,
            size = Vector2.new(45, 27),
            anchor = Vector2.new(10, 18)
        },
        jump = {
            page = 1,
            top = 76,
            columns = 4,
            count = 4,
            size = Vector2.new(38, 38),
            anchor = Vector2.new(9, 29)
        },
        fall = {
            page = 1,
            top = 114,
            columns = 4,
            count = 4,
            size = Vector2.new(43, 32),
            anchor = Vector2.new(10, 22)
        },
        land = {
            page = 1,
            top = 146,
            columns = 4,
            count = 4,
            size = Vector2.new(45, 26),
            anchor = Vector2.new(10, 16)
        },
        fly = {
            page = 1,
            top = 172,
            columns = 6,
            count = 6,
            size = Vector2.new(46, 31),
            anchor = Vector2.new(10, 17)
        },
        punch = {
            page = 1,
            top = 203,
            columns = 9,
            count = 9,
            size = Vector2.new(65, 59),
            anchor = Vector2.new(22, 47)
        },
        palm = {
            page = 1,
            top = 262,
            columns = 8,
            count = 8,
            size = Vector2.new(64, 45),
            anchor = Vector2.new(35, 35)
        }
    },
    FX = {
        change = {
            page = 1,
            top = 307,
            columns = 9,
            count = 14,
            size = Vector2.new(106, 88),
            anchor = Vector2.new(52, 79)
        }
    },
    Icons = {
        Sword = {
            page = 1,
            top = 483,
            columns = 1,
            count = 1,
            size = Vector2.new(32, 32),
            anchor = Vector2.new(16, 16)
        },
        Firefly = {
            page = 1,
            top = 515,
            columns = 1,
            count = 1,
            size = Vector2.new(32, 32),
            anchor = Vector2.new(16, 16)
        },
        SAM = {
            page = 1,
            top = 547,
            columns = 1,
            count = 1,
            size = Vector2.new(32, 32),
            anchor = Vector2.new(16, 16)
        }
    },
    Firefly = {
        idle = {
            page = 2,
            top = 0,
            columns = 34,
            count = 48,
            size = Vector2.new(30, 71),
            anchor = Vector2.new(16, 70)
        },
        walk = {
            page = 2,
            top = 142,
            columns = 16,
            count = 16,
            size = Vector2.new(38, 71),
            anchor = Vector2.new(18, 70)
        },
        run = {
            page = 2,
            top = 213,
            columns = 16,
            count = 16,
            size = Vector2.new(58, 70),
            anchor = Vector2.new(31, 69)
        },
        jump = {
            page = 2,
            top = 283,
            columns = 8,
            count = 8,
            size = Vector2.new(52, 72),
            anchor = Vector2.new(25, 71)
        },
        fall = {
            page = 2,
            top = 355,
            columns = 8,
            count = 8,
            size = Vector2.new(52, 70),
            anchor = Vector2.new(25, 69)
        },
        land = {
            page = 2,
            top = 425,
            columns = 8,
            count = 8,
            size = Vector2.new(49, 70),
            anchor = Vector2.new(22, 69)
        },
        fly = {
            page = 2,
            top = 495,
            columns = 15,
            count = 16,
            size = Vector2.new(66, 65),
            anchor = Vector2.new(32, 69)
        },
        palm = {
            page = 2,
            top = 625,
            columns = 10,
            count = 10,
            size = Vector2.new(56, 70),
            anchor = Vector2.new(15, 69)
        },
        punch = {
            page = 2,
            top = 695,
            columns = 9,
            count = 12,
            size = Vector2.new(108, 77),
            anchor = Vector2.new(47, 76)
        },
        airPunch = {
            page = 2,
            top = 849,
            columns = 9,
            count = 12,
            size = Vector2.new(108, 73),
            anchor = Vector2.new(47, 77)
        }
    },
    SAM = {
        hover = {
            page = 3,
            top = 0,
            columns = 13,
            count = 16,
            size = Vector2.new(77, 65),
            anchor = Vector2.new(30, 61)
        },
        glide = {
            page = 3,
            top = 130,
            columns = 9,
            count = 20,
            size = Vector2.new(108, 62),
            anchor = Vector2.new(51, 66)
        },
        boost = {
            page = 3,
            top = 316,
            columns = 7,
            count = 20,
            size = Vector2.new(134, 46),
            anchor = Vector2.new(71, 54)
        },
        rise = {
            page = 3,
            top = 454,
            columns = 8,
            count = 8,
            size = Vector2.new(85, 70),
            anchor = Vector2.new(33, 61)
        },
        dip = {
            page = 3,
            top = 524,
            columns = 8,
            count = 8,
            size = Vector2.new(87, 53),
            anchor = Vector2.new(32, 59)
        },
        brake = {
            page = 3,
            top = 577,
            columns = 8,
            count = 8,
            size = Vector2.new(89, 61),
            anchor = Vector2.new(39, 60)
        },
        fly = {
            page = 3,
            top = 638,
            columns = 8,
            count = 18,
            size = Vector2.new(124, 64),
            anchor = Vector2.new(64, 61)
        },
        punch = {
            page = 3,
            top = 830,
            columns = 8,
            count = 10,
            size = Vector2.new(122, 59),
            anchor = Vector2.new(62, 64)
        },
        palm = {
            page = 3,
            top = 948,
            columns = 8,
            count = 8,
            size = Vector2.new(67, 58),
            anchor = Vector2.new(27, 58)
        }
    }
};

return table.freeze({
    Get = function(p3: string, p4: string, p5: number) -- Line: 56, Name: Get
        -- upvalues: u2 (copy), u1 (copy)
        local v6 = u2[p3][p4];
        local math_floor_ret = math.floor(p5 * v6.count);
        local math_clamp_ret = math.clamp(math_floor_ret, 0, v6.count - 1);
        local Vector2_new_ret = Vector2.new(math_clamp_ret % v6.columns * v6.size.X, v6.top + math.floor(math_clamp_ret / v6.columns) * v6.size.Y);

        return u1[v6.page], Vector2_new_ret, v6.size, v6.anchor;
    end
});