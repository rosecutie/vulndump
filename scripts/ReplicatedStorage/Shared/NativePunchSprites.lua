-- Decompiled with Potassium's decompiler.

local u1 = {};
local v2 = {
    up = 55,
    gravity = -20
};
local v3 = {
    forward = -78,
    up = 78,
    gravity = 78,
    spin = -720,
    alphaRate = -1,
    flipY = true
};
u1.Types = table.freeze({
    [10] = {
        life = 0.2,
        beam = true,
        alphaRate = -5,
        cell = Vector2.new(2, 1)
    },
    [11] = {
        life = 0.3,
        randomRotation = true,
        spin = 360,
        alphaRate = -6,
        cell = Vector2.new(3, 1)
    },
    [12] = {
        life = 0.25,
        speed = 4,
        rotationOffset = -90,
        scaleRate = -1,
        cell = Vector2.new(15, 0)
    },
    [15] = {
        life = 0.25,
        speed = 4,
        rotationOffset = -90,
        cell = Vector2.new(5, 1)
    },
    [16] = {
        life = 0.1,
        rotationOffset = -90,
        alphaRate = -10,
        cell = Vector2.new(6, 1)
    },
    [21] = {
        life = 0.25,
        speed = 4,
        cell = Vector2.new(9, 1)
    },
    [30] = {
        life = 0.5,
        speed = 4,
        rotationOffset = -90,
        cell = Vector2.new(3, 2)
    },
    [31] = {
        life = 1.6,
        flipX = true,
        scale = 0.5,
        scaleRate = -0.25,
        alphaStart = 0.25,
        alphaRate = 0.5,
        up = 10,
        gravity = -10,
        cell = Vector2.new(4, 2)
    },
    [43] = {
        life = 0.4,
        speed = 5,
        scale = 0.1,
        scaleRate = 5,
        alphaRate = -2.5,
        fixedRotation = 0,
        travel = 0.2,
        cell = Vector2.new(13, 2),
        arrive = v2
    },
    [55] = {
        life = 0.4,
        speed = 5,
        scale = 0.1,
        scaleRate = 5,
        alphaRate = -2.5,
        fixedRotation = 0,
        travel = 0.2,
        cell = Vector2.new(10, 3),
        arrive = v2
    },
    [57] = {
        life = 0.4,
        speed = 5,
        scale = 0.1,
        scaleRate = 5,
        alphaRate = -2.5,
        randomRotation = true,
        spin = 720,
        travel = 0.2,
        cell = Vector2.new(8, 1),
        arrive = v2
    },
    [62] = {
        life = 0.5,
        fixedSpeed = 60,
        gravity = 60,
        randomRotation = true,
        spin = 720,
        alphaRate = -2,
        scaleRate = -1,
        cell = Vector2.new(7, 3),
        randomScale = { 0.4, 1 }
    },
    [68] = {
        columns = 4,
        life = 0.4,
        speed = 5,
        scale = 0.1,
        scaleRate = 5,
        randomRotation = true,
        spin = 720,
        travel = 0.2,
        cell = Vector2.new(12, 1),
        arrive = {
            up = 55,
            gravity = -20,
            alphaRate = -5
        }
    },
    [71] = {
        life = 0.4,
        speed = 5,
        cell = Vector2.new(7, 2)
    },
    [77] = {
        life = 0.5,
        alphaRate = -2,
        fixedRotation = 0,
        cell = Vector2.new(9, 4)
    },
    [84] = {
        life = 0.6,
        home = 250,
        homeUp = true,
        cell = Vector2.new(15, 4),
        trail = {
            kind = 85,
            interval = 0.05
        }
    },
    [85] = {
        frames = 9,
        frameRate = 8,
        life = 1,
        scale = 0.5,
        scaleRate = 0.5,
        alphaStart = 0.5,
        alphaRate = -0.5,
        randomRotation = true,
        spin = 360,
        cell = Vector2.new(0, 0)
    },
    [87] = {
        life = 0.4,
        speed = 5,
        rotationOffset = 90,
        scaleRate = -2,
        alphaStart = 0.8,
        alphaRate = -2,
        cell = Vector2.new(13, 2)
    },
    [89] = {
        life = 0.2,
        speed = 5,
        rotationOffset = -90,
        scaleRate = 5,
        alphaStart = 0.8,
        cell = Vector2.new(13, 2)
    },
    [94] = {
        life = 0.4,
        speed = 5,
        scale = 0.1,
        scaleRate = 5,
        alphaRate = -2.5,
        fixedRotation = 0,
        travel = 0.2,
        cell = Vector2.new(6, 5),
        arrive = v2
    },
    [112] = {
        life = 1,
        speed = 1,
        scaleRate = -1,
        randomRotation = true,
        spin = -720,
        cell = Vector2.new(2, 6)
    },
    [115] = {
        life = 0.7,
        speed = 5,
        scaleRate = -5,
        travel = 0.2,
        cell = Vector2.new(5, 6),
        arrive = {
            forward = -60,
            scale = 0.5,
            scaleRate = -1,
            rotation = 180
        }
    },
    [120] = {
        life = 0.5,
        fixedSpeed = 40,
        randomRotation = true,
        spin = 360,
        scaleRate = -2,
        cell = Vector2.new(15, 3)
    },
    [122] = {
        life = 0.25,
        speed = 4,
        randomRotation = true,
        spin = 1440,
        alphaStart = 0,
        alphaRate = 2,
        mirrorSpin = true,
        cell = Vector2.new(9, 6)
    },
    [128] = {
        life = 0.7,
        speed = 5,
        scaleRate = -5,
        travel = 0.2,
        cell = Vector2.new(0, 7),
        arrive = {
            forward = -60,
            scale = 0.5,
            scaleRate = -1,
            rotation = 180
        }
    },
    [129] = {
        life = 0.2,
        beam = true,
        alphaRate = -5,
        flipX = true,
        cell = Vector2.new(1, 7)
    },
    [133] = {
        life = 0.25,
        speed = 4,
        flipY = true,
        cell = Vector2.new(6, 7)
    },
    [134] = {
        life = 0.25,
        speed = 1,
        alphaRate = -4,
        cell = Vector2.new(5, 7),
        scaleXY = Vector2.new(0.25, 0.625),
        stretch = Vector2.new(16, 8)
    },
    [137] = {
        life = 0.75,
        speed = 4,
        scale = 0.25,
        rotationOffset = -90,
        travel = 0.25,
        cell = Vector2.new(9, 7),
        arrive = {
            rotation = 180,
            scale = 0.5,
            scaleRate = -1,
            alphaRate = -2,
            cell = Vector2.new(12, 2)
        }
    },
    [138] = {
        life = 0.25,
        speed = 4,
        randomRotation = true,
        spin = 720,
        scaleRate = -3,
        cell = Vector2.new(8, 3)
    },
    [139] = {
        life = 0.2,
        beam = true,
        alphaRate = -5,
        flipX = true,
        flipY = true,
        cell = Vector2.new(10, 7)
    },
    [140] = {
        life = 0.3,
        scale = 0.5,
        randomRotation = true,
        spin = 360,
        cell = Vector2.new(11, 7)
    },
    [1391] = {
        life = 0.2,
        beam = true,
        alphaRate = -5,
        flipX = true,
        flipY = true,
        cell = Vector2.new(7, 14)
    },
    [1401] = {
        life = 0.3,
        scale = 0.5,
        randomRotation = true,
        spin = 360,
        cell = Vector2.new(8, 14)
    },
    [142] = {
        life = 0.4,
        speed = 5,
        scale = 0.1,
        scaleRate = 5,
        alphaRate = -2.5,
        fixedRotation = 0,
        travel = 0.2,
        cell = Vector2.new(9, 7),
        arrive = v2
    },
    [143] = {
        item = 2,
        life = 0.25,
        speed = 4,
        scale = 0.3,
        randomRotation = true,
        spin = 720,
        cell = Vector2.zero
    },
    [145] = {
        life = 1.25,
        speed = 4,
        randomRotation = true,
        spin = 720,
        travel = 0.25,
        cell = Vector2.new(13, 7),
        arrive = v3
    },
    [146] = {
        life = 1.25,
        speed = 4,
        randomRotation = true,
        spin = 720,
        travel = 0.25,
        cell = Vector2.new(14, 7),
        arrive = v3
    },
    [147] = {
        life = 1.25,
        speed = 4,
        randomRotation = true,
        spin = 720,
        travel = 0.25,
        cell = Vector2.new(15, 7),
        arrive = v3
    },
    [154] = {
        life = 0.5,
        speed = -2,
        fromTarget = true,
        flipX = true,
        rotationOffset = -90,
        scale = 0.1,
        scaleRate = 2,
        alphaRate = -2,
        cell = Vector2.new(14, 5)
    },
    [156] = {
        life = 0.75,
        speed = 4,
        travel = 0.25,
        cell = Vector2.new(12, 8),
        arrive = {
            rotation = 180,
            scale = 1,
            scaleRate = -1,
            alphaRate = -2,
            up = -20,
            cell = Vector2.new(14, 8)
        }
    },
    [158] = {
        life = 0.75,
        speed = 4,
        spin = 1280,
        travel = 0.25,
        cell = Vector2.new(5, 9),
        arrive = {
            forward = 62,
            alphaRate = -2
        }
    },
    [159] = {
        life = 0.25,
        speed = 4,
        randomRotation = true,
        spin = 720,
        arc = 13,
        cell = Vector2.new(15, 8)
    },
    [160] = {
        life = 0.25,
        speed = 4,
        cell = Vector2.new(6, 9)
    },
    [161] = {
        life = 0.25,
        speed = 4,
        cell = Vector2.new(6, 9)
    },
    [163] = {
        life = 0.75,
        speed = 4,
        scale = 0.1,
        scaleRate = 2,
        travel = 0.25,
        cell = Vector2.new(7, 9),
        arrive = {
            forward = 62,
            alphaRate = -2
        }
    },
    [164] = {
        life = 0.9,
        home = 200,
        scale = 0.5,
        scaleRate = 1,
        alphaStart = 0.5,
        cell = Vector2.new(8, 9),
        arrive = {
            rotation = 0,
            scale = 0.3,
            scaleRate = 1,
            alpha = 0.6,
            alphaRate = -1.5,
            cell = Vector2.new(9, 9)
        }
    },
    [165] = {
        life = 0.4,
        scale = 0.1,
        scaleRate = 2,
        maxScale = 0.5,
        alphaStart = 0.1,
        alphaRate = 3,
        fixedRotation = 0,
        travel = 0.2,
        cell = Vector2.new(9, 9),
        arrive = {
            alphaRate = -3
        }
    },
    [166] = {
        life = 0.5,
        home = 200,
        scale = 0.5,
        scaleRate = 1,
        cell = Vector2.new(6, 4)
    },
    [170] = {
        life = 0.25,
        speed = 4,
        rotationOffset = -90,
        cell = Vector2.new(11, 9)
    },
    [192] = {
        life = 0.5,
        beam = true,
        alphaRate = -2,
        flipX = true,
        flipY = true,
        cell = Vector2.new(7, 10)
    },
    [202] = {
        life = 1,
        speed = 1,
        scaleRate = -1,
        randomRotation = true,
        spin = -720,
        cell = Vector2.new(15, 10)
    },
    [209] = {
        life = 0.25,
        speed = 4,
        randomRotation = true,
        spin = 720,
        cell = Vector2.new(4, 11)
    },
    [217] = {
        life = 0.25,
        speed = 4,
        randomRotation = true,
        spin = 720,
        cell = Vector2.new(7, 11)
    },
    [226] = {
        life = 0.25,
        whip = true,
        cell = Vector2.new(11, 11)
    },
    [237] = {
        life = 0.4,
        speed = 5,
        scale = 0.1,
        scaleRate = 5,
        alphaRate = -2.5,
        fixedRotation = 0,
        travel = 0.2,
        cell = Vector2.new(0, 4),
        arrive = v2
    },
    [52] = {
        life = 0.2,
        beam = true,
        alphaRate = -5,
        randomFlip = true,
        cell = Vector2.new(6, 3)
    },
    [53] = {
        life = 0.5,
        fixedSpeed = 60,
        gravity = 60,
        randomRotation = true,
        spin = 720,
        alphaRate = -2,
        scaleRate = -1,
        cell = Vector2.new(7, 3),
        randomScale = { 0.4, 1 }
    },
    [61] = {
        life = 0.2,
        beam = true,
        alphaRate = -5,
        cell = Vector2.new(4, 4)
    },
    [63] = {
        life = 0.2,
        beam = true,
        alphaRate = -5,
        shrinkBeam = true,
        cell = Vector2.new(6, 2)
    },
    [64] = {
        life = 0.25,
        speed = 4,
        randomRotation = true,
        spin = 720,
        mirrorSpin = true,
        cell = Vector2.new(5, 4)
    },
    [103] = {
        life = 0.2,
        beam = true,
        alphaRate = -5,
        shrinkBeam = true,
        cell = Vector2.new(13, 5)
    },
    [104] = {
        life = 0.25,
        speed = 4,
        rotationOffset = -90,
        scaleRate = -2,
        cell = Vector2.new(13, 2)
    },
    [105] = {
        life = 0.25,
        speed = 4,
        randomRotation = true,
        spin = 720,
        scale = 0.2,
        scaleRate = 2,
        cell = Vector2.new(10, 0)
    },
    [109] = {
        life = 0.2,
        beam = true,
        alphaRate = -5,
        cell = Vector2.new(1, 6)
    },
    [110] = {
        life = 0.2,
        beam = true,
        alphaRate = -5,
        cell = Vector2.new(0, 6)
    },
    [121] = {
        life = 0.25,
        speed = 4,
        randomRotation = true,
        spin = 1440,
        mirrorSpin = true,
        cell = Vector2.new(8, 6)
    },
    [123] = {
        life = 0.25,
        speed = 4,
        randomRotation = true,
        spin = 1440,
        mirrorSpin = true,
        cell = Vector2.new(10, 6)
    },
    [1289] = {
        sheet = "particles9.png",
        life = 0.4,
        speed = 2.5,
        cell = Vector2.new(16, 25)
    },
    [12891] = {
        sheet = "particles9.png",
        life = 0.4,
        speed = 2.5,
        cell = Vector2.new(17, 25)
    },
    [1290] = {
        sheet = "particles9.png",
        life = 0.25,
        fixedSpeed = 140,
        alphaStart = 1,
        alphaRate = -4,
        fixedRotation = 0,
        cell = Vector2.new(18, 25),
        randomScale = { 0.6, 0.8 }
    },
    [155020] = {
        sheet = "particles12.png",
        life = 0.4,
        speed = 2.5,
        fixedRotation = 0,
        cell = Vector2.new(30, 2)
    },
    [155021] = {
        sheet = "particles12.png",
        life = 0.15,
        up = 100,
        alphaStart = 1,
        alphaRate = -6.666666666666667,
        fixedRotation = 0,
        cell = Vector2.new(31, 2)
    },
    [1700] = {
        sheet = "particles10.png",
        life = 0.2,
        beam = true,
        alphaRate = -5,
        cell = Vector2.new(26, 0),
        color = Color3.fromHex("a3ffe8")
    },
    [16160] = {
        sheet = "particles10.png",
        life = 0.25,
        speed = 4,
        scale = 0.75,
        randomRotation = true,
        spin = 720,
        mirrorSpin = true,
        cell = Vector2.new(12, 20)
    },
    [16161] = {
        sheet = "particles10.png",
        life = 0.25,
        speed = 4,
        scale = 0.75,
        randomRotation = true,
        spin = 720,
        mirrorSpin = true,
        cell = Vector2.new(12, 21)
    },
    [16170] = {
        sheet = "particles10.png",
        columns = 4,
        life = 1,
        fixedSpeed = 140,
        gravity = 100,
        randomRotation = true,
        spin = 240,
        scale = 1,
        scaleRate = -0.75,
        alphaStart = 1,
        alphaRate = -1,
        cell = Vector2.new(8, 20)
    },
    [16171] = {
        sheet = "particles10.png",
        columns = 4,
        life = 1,
        fixedSpeed = 140,
        gravity = 100,
        randomRotation = true,
        spin = 240,
        scale = 1,
        scaleRate = -0.75,
        alphaStart = 1,
        alphaRate = -1,
        cell = Vector2.new(8, 21)
    }
});
u1.Punches = table.freeze({
    [1] = { 10, 11 },
    [2] = { 12 },
    [3] = { 15, 16 },
    [4] = { 21 },
    [5] = { 30, 30, 30, 30, 30, 16 },
    [8] = { 10, 11 },
    [9] = { 30, 16 },
    [10] = { 52 },
    [15] = { 64 },
    [17] = {},
    [19] = {},
    [28] = {},
    [33] = {},
    [22] = { 52 },
    [27] = { 105 },
    [29] = { 109 },
    [30] = { 110 },
    [34] = { 15, 16 },
    [35] = { 121 },
    [36] = {},
    [37] = { 123 },
    [43] = {},
    [57] = {},
    [237] = {},
    [238] = {},
    [239] = { 1700 },
    [248] = {}
});
local table_freeze_ret = table.freeze({
    interval = 0.02,
    window = 0.2
});
local v4 = { {
        item = 5004,
        kind = 94
    }, {
        item = 5006,
        kind = 55
    }, {
        item = 5008,
        kind = 237
    } };
local v5 = {
    {
        item = 1998,
        kind = 55
    },
    {
        item = 3680,
        kind = { 55, 94, 43 }
    },
    v4[1],
    v4[2],
    v4[3]
};
local table_freeze_ret2 = table.freeze({
    [3736] = true,
    [6338] = true,
    [7146] = true,
    [7976] = true,
    [10232] = true,
    [10438] = true,
    [10994] = true
});
u1.PET_CLAW_ITEMS = table_freeze_ret2;
u1.Effects = table.freeze({
    [6] = {
        origin = "mouth",
        pet = true,
        stream = table_freeze_ret,
        parts = { {
                kind = 43
            } },
        variants = v5
    },
    [7] = {
        origin = "mouth",
        pet = true,
        parts = {}
    },
    [11] = {
        origin = "mouth",
        pet = true,
        stream = table_freeze_ret,
        parts = { {
                kind = 57
            } },
        variants = v4
    },
    [12] = {
        origin = "mouth",
        pet = true,
        offset = Vector2.new(0, 8),
        parts = { {
                kind = 10,
                aimJitter = 6
            }, {
                kind = 11
            } }
    },
    [14] = {
        origin = "mouth",
        pet = true,
        offset = Vector2.new(0, 8),
        parts = { {
                kind = 63,
                aimJitter = 6
            } }
    },
    [16] = {
        origin = "mouth",
        pet = true,
        stream = table_freeze_ret,
        parts = { {
                kind = 68
            } },
        variants = v4
    },
    [21] = {
        origin = "mouth",
        pet = true,
        stream = table_freeze_ret,
        parts = { {
                kind = 89,
                count = 3,
                scatter = 4
            } }
    },
    [23] = {
        origin = "mouth",
        pet = true,
        stream = table_freeze_ret,
        parts = { {
                kind = 94
            } },
        variants = v5
    },
    [25] = {
        origin = "mouth",
        pet = true,
        offset = Vector2.new(0, 8),
        parts = { {
                kind = 103,
                aimJitter = 6
            } }
    },
    [26] = {
        origin = "mouth",
        pet = true,
        offset = Vector2.new(0, 8),
        parts = { {
                kind = 104,
                aimJitter = 6
            } }
    },
    [31] = {
        origin = "mouth",
        pet = true,
        stream = table_freeze_ret,
        parts = { {
                kind = 112,
                count = 2,
                along = 60
            } },
        variants = { {
                item = 4150,
                kind = 202
            } }
    },
    [32] = {
        origin = "mouth",
        pet = true,
        stream = table_freeze_ret,
        parts = { {
                kind = 115
            } },
        variants = v4
    },
    [38] = {
        origin = "mouth",
        pet = true,
        stream = table_freeze_ret,
        parts = { {
                kind = 128
            } },
        variants = v4
    },
    [41] = {
        origin = "mouth",
        pet = true,
        stream = table_freeze_ret,
        parts = {
            {
                kind = 110,
                at = "target",
                spreadPx = 8,
                size = 16,
                chance = 0.6666666666666666,
                items = table_freeze_ret2
            }
        }
    },
    [52] = {
        origin = "mouth",
        pet = true,
        parts = {}
    },
    [59] = {
        origin = "mouth",
        pet = true,
        offset = Vector2.new(0, 8),
        parts = { {
                kind = 156,
                aimJitter = 6
            } }
    },
    [61] = {
        origin = "mouth",
        pet = true,
        offset = Vector2.new(0, 8),
        parts = { {
                kind = 159,
                aimJitter = 6
            } }
    },
    [67] = {
        origin = "mouth",
        pet = true,
        parts = { {
                kind = 170,
                aimJitter = 6
            } }
    },
    [70] = {
        origin = "mouth",
        pet = true,
        offset = Vector2.new(0, 8),
        parts = { {
                kind = 110,
                aimJitter = 6
            } }
    },
    [13] = {
        origin = "eyeMid",
        parts = { {
                kind = 61,
                aimJitter = 6
            }, {
                kind = 62,
                count = 5,
                at = "target"
            } }
    },
    [39] = {
        origin = "eye",
        stream = table_freeze_ret,
        parts = { {
                kind = 43,
                count = 2,
                aimJitter = 6
            } }
    },
    [40] = {
        origin = "root",
        jitter = { -16, 16, -17, 15 },
        stream = table_freeze_ret,
        parts = { {
                kind = 52,
                aimJitter = 6
            }, {
                kind = 53,
                at = "target"
            } }
    },
    [42] = {
        origin = "eyeMid",
        parts = { {
                kind = 129,
                aimJitter = 6
            }, {
                kind = 31,
                count = 5,
                at = "target"
            } }
    },
    [65] = {
        origin = "eyeMid",
        parts = { {
                kind = 164,
                aimJitter = 6
            }, {
                kind = 165
            } }
    },
    [75] = {
        origin = "root",
        offset = Vector2.new(16, -29),
        parts = { {
                kind = 52,
                aimJitter = 6
            }, {
                kind = 53,
                count = 5,
                at = "target"
            } }
    },
    [44] = {
        origin = "base",
        parts = { {
                kind = 133
            }, {
                kind = 134
            } }
    },
    [46] = {
        origin = "base",
        parts = { {
                kind = 138
            } }
    },
    [53] = {
        origin = "base",
        parts = { {
                kind = 147
            } }
    },
    [54] = {
        origin = "base",
        parts = { {
                kind = 145
            } }
    },
    [55] = {
        origin = "base",
        parts = { {
                kind = 146
            } }
    },
    [58] = {
        origin = "base",
        parts = { {
                kind = 154
            } }
    },
    [60] = {
        origin = "base",
        parts = { {
                kind = 158
            } }
    },
    [66] = {
        origin = "root",
        offset = Vector2.new(-7, -7),
        parts = { {
                kind = 166
            } }
    },
    [71] = {
        origin = "base",
        parts = { {
                kind = 209
            } }
    },
    [76] = {
        origin = "base",
        parts = { {
                kind = 226
            } }
    },
    [45] = {
        origin = "muzzle",
        forward = 16,
        side = 4,
        parts = { {
                kind = 137
            }, {
                kind = 16
            } }
    },
    [51] = {
        origin = "muzzle",
        forward = 16,
        side = 4,
        parts = { {
                kind = 143
            }, {
                kind = 16
            } }
    },
    [62] = {
        origin = "muzzle",
        forward = 18,
        side = 2,
        parts = { {
                kind = 160
            }, {
                kind = 16
            } }
    },
    [63] = {
        origin = "muzzle",
        forward = 18,
        side = 2,
        parts = { {
                kind = 161
            }, {
                kind = 16
            } }
    },
    [69] = {
        origin = "muzzle",
        forward = 16,
        side = 4,
        parts = { {
                kind = 192
            }, {
                kind = 11
            } }
    },
    [72] = {
        origin = "muzzle",
        forward = 16,
        side = 4,
        parts = { {
                kind = 217
            }, {
                kind = 16
            } }
    },
    [73] = {
        origin = "muzzle",
        forward = 16,
        side = 4,
        sound = "Gunshot",
        stream = {
            interval = 0.06,
            window = 0.2
        },
        parts = { {
                kind = 30,
                spread = 5,
                reach = 5
            }, {
                kind = 16
            } }
    },
    [48] = {
        origin = "muzzle",
        forward = 16,
        side = 4,
        stream = table_freeze_ret,
        parts = { {
                kind = 142
            } }
    },
    [74] = {
        origin = "muzzle",
        forward = 16,
        side = 4,
        stream = table_freeze_ret,
        parts = { {
                kind = 68
            } }
    },
    [77] = {
        origin = "root",
        forward = 6,
        origins = { Vector2.new(-1, -3), Vector2.new(8, -4) },
        stream = table_freeze_ret,
        parts = { {
                kind = 43
            } }
    },
    [47] = {
        origin = "root",
        offset = Vector2.new(1, -5),
        stream = table_freeze_ret,
        parts = { {
                kind = 139,
                aimJitter = 12
            }, {
                kind = 140,
                forward = 4
            } }
    },
    [131] = {
        origin = "root",
        offset = Vector2.new(1, -5),
        stream = table_freeze_ret,
        parts = { {
                kind = 1391,
                aimJitter = 12
            }, {
                kind = 1401,
                forward = 4
            } }
    },
    [49] = {
        origin = "root",
        offset = Vector2.new(1, -5),
        jitter = { -3, 3, -3, 3 },
        stream = table_freeze_ret,
        parts = { {
                kind = 71,
                aimJitter = 12
            } }
    },
    [50] = {
        origin = "root",
        offset = Vector2.new(-10, -9),
        jitter = { -5, 5, -5, 5 },
        stream = table_freeze_ret,
        parts = { {
                kind = 57
            } }
    },
    [56] = {
        origin = "root",
        offset = Vector2.new(-10, -9),
        jitter = { -5, 5, -5, 5 },
        stream = table_freeze_ret,
        parts = { {
                kind = 55
            } }
    },
    [64] = {
        origin = "root",
        offset = Vector2.new(-2, -35),
        stream = {
            interval = 0.05,
            window = 0.2
        },
        parts = { {
                kind = 163
            } }
    },
    [20] = {
        origin = "root",
        origins = { Vector2.new(-10, -15), Vector2.new(16, -15) },
        parts = { {
                kind = 84
            }, {
                kind = 85
            } }
    },
    [18] = {
        origin = "root",
        noAim = true,
        parts = { {
                kind = 77,
                at = "target"
            } }
    }
});
u1.WING_RAZORS = table.freeze({
    item = 4534,
    kind = 109,
    offsets = { Vector2.new(-26, 1), Vector2.new(26, 1) }
});

function u1.IsSupported(p6: number) -- Line: 297
    -- upvalues: u1 (copy)
    if u1.Punches[p6] ~= nil then
        return true;
    end;

    local v7 = u1.Effects[p6];
    local v8;

    if v7 == nil then
        v8 = false;
    else
        v8 = not v7.pet and not v7.noAim;
    end;

    return v8;
end;

function u1.IsPetPunch(p9: number) -- Line: 303
    -- upvalues: u1 (copy)
    local v10 = u1.Effects[p9];
    local v11;

    if v10 == nil then
        v11 = false;
    else
        v11 = v10.pet == true;
    end;

    return v11;
end;

return table.freeze(u1);