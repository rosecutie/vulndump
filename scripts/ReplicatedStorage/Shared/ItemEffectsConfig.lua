-- Decompiled with Potassium's decompiler.

local AncesAura = require(script.Parent.AncesAura);
local v1 = {
    FRAME_SWAP = table.freeze({
        FaceItem = table.freeze({
            [4] = true,
            [7] = true,
            [24] = true
        }),
        Hair = table.freeze({
            [4] = true,
            [7] = true,
            [16] = true
        }),
        Hat = table.freeze({
            [4] = true,
            [7] = true
        }),
        Chest = table.freeze({
            [4] = true,
            [7] = true,
            [24] = true
        }),
        Back = table.freeze({
            [4] = true,
            [7] = true,
            [22] = true
        }),
        Feet = table.freeze({
            [4] = true,
            [7] = true
        }),
        Pants = table.freeze({
            [4] = true,
            [7] = true
        }),
        Hand = table.freeze({
            [4] = true,
            [7] = true
        })
    }),
    ANIM_PERIOD_MS = 200,
    HAND_ANIM_PERIOD_MS = table.freeze({}),
    HAND_CELLS = table.freeze({
        [10936] = {
            ms = 120,
            cells = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 3, 0 }, { 2, 0 }, { 1, 0 } }
        },
        [12230] = {
            ms = 100,
            cells = { { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 }, { 4, 6 } }
        }
    }),
    HAND_PERIOD_EFFECT = 4,
    FRAME_STRIDE = table.freeze({
        [22] = 2
    }),
    FRAME_EXTRAS = table.freeze({
        [602] = {
            slot = "FaceItem",
            when = "particlesActive",
            add = 1
        },
        [2204] = {
            slot = "Hand",
            when = "irradiated",
            set = 2
        },
        [2418] = {
            slot = "Hat",
            when = "neutralFace",
            add = 1
        },
        [2900] = {
            slot = "Back",
            when = "always",
            set = 2
        }
    }),
    FRAME_SEQUENCES = table.freeze({
        [6298] = {
            slot = "Feet",
            ms = 1000,
            cols = { 0, 1 }
        },
        [7762] = {
            slot = "Feet",
            ms = 1000,
            cols = { 0, 1 }
        },
        [8496] = {
            slot = "Hat",
            ms = 400,
            cols = { 0, 1, 2, 3 }
        },
        [9168] = {
            slot = "FaceItem",
            ms = 200,
            cols = { 0, 1, 2, 3, 4, 5, 6, 7 }
        },
        [9498] = {
            slot = "FaceItem",
            ms = 200,
            cols = { 0, 1, 2, 3, 4, 5, 6, 7 }
        },
        [11008] = {
            slot = "Shirt",
            ms = 100,
            cols = { 0, 1, 2, 3, 3, 3, 3, 3, 3, 2, 1, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 7, 7, 7, 7, 5, 4, 3, 2, 1, 0 }
        },
        [11168] = {
            slot = "Feet",
            ms = 250,
            cols = { 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0 }
        },
        [12292] = {
            slot = "FaceItem",
            ms = 100,
            cols = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 1, 2, 3, 4, 1, 2, 3, 4, 1, 2, 3, 4 }
        },
        [12294] = {
            slot = "FaceItem",
            ms = 100,
            cols = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
        }
    }),
    PUNCH_CHEST_FRAME = 2,
    PUNCH_FACE_FLICKER_TYPES = table.freeze({
        [10] = true,
        [39] = true
    }),
    PUNCH_TIME = 0.25,
    PUNCH_HIDE_HAND_TYPES = table.freeze({
        [15] = true,
        [35] = true,
        [37] = true,
        [55] = true,
        [60] = true
    }),
    SHOE_WINGS = table.freeze({
        effect = 31,
        periodMs = 70,
        offsetY = 3
    }),
    SHOE_WING_SPECS = table.freeze({
        [6298] = {
            periodMs = 200,
            offsetY = 3,
            frames = { { 2, 0 }, { 3, 0 }, { 2, 1 }, { 3, 0 } }
        },
        [7144] = {
            periodMs = 100,
            offsetX = 3,
            offsetY = 4,
            frames = { { 1, 0 }, { 2, 0 }, { 1, 1 }, { 2, 0 } }
        },
        [7762] = {
            periodMs = 200,
            offsetY = 3,
            frames = { { 2, 0 }, { 3, 0 }, { 2, 1 }, { 3, 0 } }
        },
        [9056] = {
            periodMs = 100,
            offsetY = 3,
            frames = { { 2, 0 }, { 3, 0 }, { 2, 1 }, { 3, 0 } }
        }
    }),
    TALK = table.freeze({
        periodMs = 300,
        closedMs = 100,
        openCell = 13,
        closedCell = 14
    }),
    EYE_REPLACE = table.freeze({
        [1168] = {
            cell = 23,
            unlessDead = true
        },
        [1336] = {
            cell = 24
        },
        [2706] = {
            cell = 7
        }
    }),
    EXPRESSION = table.freeze({
        normal = 0,
        jumpRising = 1,
        falling = 2,
        ouch = 3,
        punch = 4,
        dead = 5,
        wave = 8,
        spin = 11,
        furious = 12,
        photo = 25,
        swim = 28,
        eyeRoll = 30
    }),
    BODY = table.freeze({
        LEG_MIN = -2,
        LEG_MAX = 1,
        LEG_RATE = 1536,
        WALK_DIVISOR = 17476.266666666666,
        SPIN_RATE = 400,
        SPIN_SPEED_RATE = 784
    }),
    USE_GT_WALK_CYCLE = true,
    SPIN_ITEMS = table.freeze({}),
    HAND_RADIUS = 10,
    BEATS = table.freeze({
        jitterClamp = 2.5,
        b1 = {
            period = 0.3,
            clamp = 0.6
        },
        b2 = {
            period = 0.1,
            clamp = 0.3
        },
        b4 = {
            period = 0.05,
            clamp = 0.15
        }
    }),
    DISPATCH_HZ = 60,
    MAX_PARTICLES = 220,
    MAX_PER_RULE = 14,
    PARTICLE_SHEET = "particles.png",
    PARTICLE_Z = 0.16,
    PARTICLE_Z_BEHIND = 0.05,
    BBOX = table.freeze({
        minX = -10,
        maxX = 10,
        minY = -14,
        maxY = 16
    }),
    JUMP_TIMER = table.freeze({ {
            slot = "Back",
            id = 1674,
            seconds = 0.5
        }, {
            slot = "Back",
            id = 1762,
            seconds = 0.5
        }, {
            slot = "Back",
            id = 4880,
            seconds = 0.5
        }, {
            slot = "Pants",
            id = 4946,
            seconds = 0.5
        }, {
            slot = "Back",
            id = 1936,
            seconds = 0.5
        }, {
            slot = "Back",
            id = 1970,
            seconds = 0.5
        }, {
            slot = "Back",
            id = 3104,
            seconds = 0.5
        }, {
            slot = "Feet",
            id = 2216,
            seconds = 0.5
        }, {
            slot = "Shirt",
            id = 1780,
            seconds = 0.5
        }, {
            slot = "Back",
            id = 1938,
            seconds = 1
        }, {
            slot = "Back",
            id = 1550,
            seconds = 1
        } })
};
local v2 = { { 13, 2 } };
v1.PARTICLE_TYPES = table.freeze({
    [1] = {
        life = 0.5,
        scale = 1,
        scaleFromF4 = true,
        spin = 360,
        rotation = { 0, 360 },
        cells = { { 0, 0 } },
        anim = {
            frameTime = 0.05,
            loop = false,
            cells = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 8, 0 }, { 9, 0 } }
        }
    },
    [8] = {
        life = 2.5,
        scale = 0,
        scaleFromF4 = true,
        scaleRate = 0.15,
        gravity = -20,
        rotation = 0,
        cells = { { 0, 1 } }
    },
    [32] = {
        life = 1,
        scaleRate = -1,
        alphaRate = 1,
        additive = true,
        scale = { 0.9, 1.5 },
        alpha = { 0.3, 0.6 },
        vel = {
            x = 0,
            y = -20
        },
        cells = { { 5, 2 } }
    },
    [98] = {
        life = 1,
        scaleRate = -1,
        alphaRate = 1,
        additive = true,
        scale = { 0.9, 1.5 },
        alpha = { 0.3, 0.6 },
        vel = {
            x = 0,
            y = -20
        },
        cells = { { 11, 5 } }
    },
    [43] = {
        life = 0.4,
        scale = 0.1,
        scaleRate = 5,
        alpha = 1,
        alphaRate = -2.5,
        rotation = 0,
        vel = "flame",
        additive = true,
        cells = { { 13, 2 } }
    },
    [53] = {
        life = 0.5,
        scale = 1,
        scaleRate = -2,
        alphaRate = -1,
        vel = "radial",
        speed = 60,
        spin = 720,
        gravity = 60,
        additive = true,
        alpha = { 0.4, 1 },
        rotation = { 0, 360 },
        cells = { { 7, 3 } }
    },
    [59] = {
        life = 2,
        scale = 0.5,
        scaleRate = -0.25,
        alpha = 1,
        spin = 180,
        vel = {
            x = { -10, 10 },
            y = { 10, 20 }
        },
        walk = {
            x = { -20, 20 },
            y = { -6, 12 }
        },
        cells = { { 15, 3 } }
    },
    [65] = {
        life = 1,
        scale = 1,
        scaleRate = -1,
        gravity = 60,
        rotation = { 0, 360 },
        spin = { 270, 720 },
        vel = {
            x = { -20, 20 },
            y = { -30, 0 }
        },
        cells = { { 6, 4 } }
    },
    [58] = {
        life = 1,
        scale = 1,
        alpha = 1,
        alphaRate = -1,
        vel = "aim",
        approx = "update/scale",
        additive = true,
        cells = { { 0, 4 } }
    },
    [70] = {
        life = 1,
        alpha = 1,
        alphaRate = -1,
        scale = 1,
        vel = "rare30",
        drag = 20,
        cells = { { 7, 4 } }
    },
    [78] = {
        life = 1,
        scaleRate = -1,
        drag = 20,
        scale = { 0.25, 0.75 },
        rotation = { 0, 360 },
        spin = { -720, 720 },
        vel = {
            x = { -10, 10 },
            y = { -10, 10 }
        },
        cells = { { 10, 4 } }
    },
    [82] = {
        life = 0.5,
        scale = 1,
        scaleRate = -1,
        alpha = 1,
        alphaRate = -1,
        vel = "exhaust",
        speed = 250,
        gravity = 100,
        faceVelocity = true,
        cells = { { 12, 4 } }
    },
    [87] = {
        life = 0.4,
        scale = 1,
        scaleRate = -2,
        alpha = 1,
        alphaRate = -2.5,
        vel = "aim",
        additive = true,
        cells = { { 13, 2 } }
    },
    [91] = {
        life = 3,
        lifeFromF4 = true,
        scale = 1,
        approx = "fall speed",
        rotation = { -90, 90 },
        spin = { -90, 90 },
        vel = {
            x = 0,
            y = 25
        },
        walk = {
            x = { -20, 20 },
            y = { 0, 0 }
        },
        cells = { { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 } }
    },
    [93] = {
        life = 1,
        scaleRate = -1,
        alpha = 1,
        alphaRate = -1.5,
        vel = "aim",
        additive = true,
        scale = { 0.5, 0.8 },
        cells = { { 0, 4 } }
    },
    [100] = {
        life = 1,
        scale = 1,
        scaleRate = -1,
        alpha = 1,
        vel = "aim",
        flipFlicker = true,
        cells = { { 12, 5 } }
    },
    [18] = {
        life = 2,
        scale = 1,
        spin = -720,
        drag = 20,
        alpha = 1,
        alphaRate = -0.5,
        approx = "fade",
        rotation = { 0, 360 },
        cells = { { 1, 1 } }
    },
    [102] = {
        life = 2,
        scale = 1,
        spin = -720,
        drag = 20,
        alpha = 1,
        alphaRate = -0.5,
        approx = "fade",
        additive = true,
        rotation = { 0, 360 },
        cells = { { 7, 3 } }
    },
    [107] = {
        life = 2,
        scale = 1,
        spin = -720,
        drag = 20,
        alpha = 1,
        alphaRate = -0.5,
        approx = "fade",
        additive = true,
        rotation = { 0, 360 },
        cells = { { 15, 5 } }
    },
    [223] = {
        life = 0.5,
        scale = 0.5,
        additive = true,
        rotation = { 0, 360 },
        cells = { { 1, 1 } }
    },
    [231] = {
        life = 0.75,
        scaleRate = -1.3333333333333333,
        alphaRate = 1.3333333333333333,
        scale = { 0.75, 1.5 },
        alpha = { 0.25, 0.5 },
        vel = {
            x = 0,
            y = -20
        },
        cells = v2
    },
    [258] = {
        life = 0.75,
        scaleRate = -1.3333333333333333,
        rotation = 0,
        sheet = "particles2.png",
        additive = true,
        scale = { 0.54, 0.9 },
        alphaCurve = { { 0, 0 }, { 0.133, 0.45 }, { 1, 0 } },
        vel = {
            x = 0,
            y = -20
        },
        cells = { { 0, 5 } }
    },
    [238] = {
        life = 0.5,
        scale = 1,
        scaleRate = -1,
        alpha = 0.5882352941176471,
        alphaRate = -0.5882352941176471,
        vel = "exhaust",
        speed = 250,
        gravity = 100,
        faceVelocity = true,
        approx = "wobble amplitude",
        wobble = {
            amp = 4,
            periodMs = 250
        },
        cells = { { 9, 11 } }
    },
    [20] = {
        life = 1,
        scale = 0.1,
        scaleRate = 2,
        alpha = 0,
        alphaRate = 1,
        spin = 180,
        vel = "aim",
        drag = 10,
        additive = true,
        late = {
            at = 0.5,
            scaleRate = -1,
            alphaRate = -1
        },
        rotation = { 0, 360 },
        cells = { { 8, 1 } }
    },
    [154] = {
        life = 0.6,
        scale = 0.5,
        alpha = 1,
        alphaRate = -1.5,
        rotation = 0,
        vel = "aim",
        approx = "cell and motion",
        cells = { { 14, 5 } }
    },
    [3] = {
        life = 7.5,
        scale = 1,
        alpha = 0.75,
        alphaRate = -0.1,
        rotation = 0,
        vel = {
            x = 0,
            y = -20
        },
        cells = { { 11, 0 } },
        anim = {
            frameTime = 0.25,
            loop = false,
            cells = { { 11, 0 }, { 12, 0 } }
        }
    },
    [9] = {
        life = 0.5,
        scale = 1,
        scaleRate = -1,
        spin = -720,
        vel = "radial",
        speed = 60,
        damp = 1,
        rotation = { 0, 360 },
        cells = { { 1, 1 } }
    },
    [19] = {
        life = 0.5,
        scale = 1,
        alpha = 1,
        alphaRate = -2,
        cells = { { 6, 2 } }
    },
    [35] = {
        life = 1,
        scale = 1,
        scaleRate = -1,
        alpha = 1,
        alphaRate = -1,
        vel = "radial",
        speed = 60,
        gravity = 120,
        faceVelocity = true,
        cells = { { 7, 2 } }
    },
    [51] = {
        life = 5,
        scaleRate = -0.2,
        rotation = 0,
        vel = "f3",
        speed = 120,
        dragX = 50,
        gravity = -100,
        approx = "rotation",
        scale = { 0.8, 1.5 },
        cells = { { 3, 3 } },
        anim = {
            frameTime = 0.125,
            loop = true,
            randomPhase = true,
            cells = { { 3, 3 }, { 4, 3 }, { 5, 3 }, { 4, 3 } }
        },
        animF4 = { { { 6, 8 }, { 7, 8 }, { 8, 8 }, { 7, 8 } } }
    },
    [99] = {
        life = 2,
        scale = 2,
        alpha = 1,
        rotation = 0,
        vel = "f3",
        drag = 150,
        late = {
            at = 1,
            scaleRate = -1
        },
        speed = { 60, 200 },
        cells = { { 10, 5 } }
    },
    [101] = {
        life = 0.5,
        scale = 0.75,
        alpha = 1,
        alphaRate = -2,
        additive = true,
        approx = "stretch",
        vel = {
            x = 0,
            y = 150
        },
        cells = { { 13, 5 } }
    },
    [106] = {
        life = 3,
        scale = 1,
        alpha = 1,
        rotation = 0,
        gravity = -40,
        flipWithVx = true,
        late = {
            at = 1,
            alphaRate = -1
        },
        vel = {
            y = -20,
            x = { -40, 40 }
        },
        cells = { { 14, 5 } }
    },
    [108] = {
        life = 3,
        scale = 0,
        scaleRate = 10,
        maxScale = 2,
        alpha = 1,
        rotation = 0,
        spin = 720,
        approx = "growth cap and fade",
        late = {
            at = 0.5,
            alphaRate = -2
        },
        cells = { { 8, 3 } }
    },
    [25] = {
        life = 0.5,
        scale = 1,
        scaleRate = -2,
        alpha = 1,
        alphaRate = -2,
        rotation = 0,
        additive = true,
        vel = {
            x = 0,
            y = 40
        },
        cells = { { 0, 2 } }
    },
    [80] = {
        life = 0.5,
        scale = 0.25,
        scaleRate = -0.5,
        alpha = 1,
        alphaRate = -2,
        spin = 360,
        additive = true,
        rotation = { 0, 360 },
        cells = { { 15, 2 } }
    },
    [116] = {
        life = 1.6,
        scale = 1,
        scaleRate = -0.5,
        alpha = 0.25,
        alphaRate = 0.5,
        rotation = 0,
        additive = true,
        vel = {
            x = 0,
            y = 10
        },
        swirl = {
            radius = 16,
            rate = 60,
            accel = 360
        },
        cells = { { 4, 2 } }
    },
    [79] = {
        life = 1,
        scale = 1,
        alpha = 0.5,
        alphaRate = -0.5,
        rotation = 0,
        sheet = "tiles_page1.png",
        vel = {
            x = 0,
            y = 20
        },
        cells = { { 7, 3 } }
    }
});
v1.JUMP_BURSTS = table.freeze({
    Back = {
        [1166] = { {
                particleType = 51,
                f4 = 0,
                f3 = { 135, 405 }
            } },
        [3112] = { {
                particleType = 51,
                f4 = 1,
                f3 = { 135, 405 }
            } },
        [1738] = { {
                particleType = 79
            } },
        [1824] = { {
                particleType = 91,
                count = 2,
                f3 = 0,
                f4 = 3,
                rate = true,
                at = {
                    y = 0,
                    x = { -10, 10 }
                }
            } }
    },
    Feet = {
        [1940] = { {
                particleType = 101,
                f3 = 90,
                at = {
                    x = -8,
                    y = 0
                }
            }, {
                particleType = 101,
                f3 = 90,
                at = {
                    x = 8,
                    y = 0
                }
            } },
        [2574] = { {
                particleType = 19,
                f3 = 90,
                f4 = 1
            } }
    },
    Chest = {
        [13396] = { {
                particleType = 16150,
                count = 1,
                at = {
                    x = 0,
                    y = -16
                }
            } },
        [13398] = { {
                particleType = 16151,
                count = 1,
                at = {
                    x = 0,
                    y = -16
                }
            } }
    }
});
v1.DEATH_BURSTS = table.freeze({
    Back = {
        [1166] = { {
                particleType = 51,
                count = 16,
                at = "box",
                f4 = 0,
                f3 = { 135, 405 }
            } },
        [3112] = { {
                particleType = 51,
                count = 16,
                at = "box",
                f4 = 1,
                f3 = { 135, 405 }
            } },
        [1674] = { {
                particleType = 43,
                count = 16,
                at = "box",
                f4 = 20,
                f3 = { 0, 360 }
            } },
        [3104] = { {
                particleType = 43,
                count = 16,
                at = "box",
                f4 = 20,
                f3 = { 0, 360 }
            } },
        [1934] = { {
                particleType = 99,
                count = 8,
                at = "box",
                f4 = 20,
                f3 = { 0, 360 }
            } },
        [1936] = { {
                particleType = 100,
                count = 8,
                at = "box",
                f3 = { 0, 360 },
                f4 = { 50, 150 }
            } },
        [2642] = { {
                particleType = 108,
                at = "mid"
            } },
        [1970] = { {
                particleType = 108,
                at = "mid"
            } }
    },
    Hat = {
        [4820] = { {
                particleType = 43,
                count = 16,
                at = "box",
                f4 = 20,
                f3 = { 0, 360 }
            } }
    }
});
v1.DEATH_ANGEL = table.freeze({
    particleType = 3,
    at = "mid"
});
v1.RESPAWN_BURSTS = table.freeze({
    Shirt = {
        [11008] = { {
                particleType = 7850,
                count = 1,
                follow = true,
                at = {
                    x = 0,
                    y = 4
                }
            }, {
                particleType = 7860,
                count = 9,
                at = {
                    x = 0,
                    y = -16
                }
            } }
    }
});
v1.SHADOW_CLONE = table.freeze({
    back = 2642,
    life = 3,
    grow = 2,
    drift = 10,
    max = 4
});
v1.DEATH_GHOST = table.freeze({
    chest = 3106,
    particleType = 106
});
v1.HURT_BURST = table.freeze({
    particleType = 9,
    count = 8,
    at = "mid",
    f3 = 0,
    f4 = 1
});
v1.SPLASH = table.freeze({
    minSpeed = 100,
    particleType = 35,
    count = 10,
    spread = 8,
    f3 = 270,
    aimSpread = 80,
    cooldown = 0.2
});
local v3 = { -16, 16 };
v1.ITEM_PARTICLES = table.freeze({
    [1936] = { {
            slot = "Back",
            particleType = 100,
            trigger = "jump",
            beat = "b2",
            aim = "trail",
            spread = 20,
            at = {
                x = -10,
                y = -15
            },
            f4 = { 50, 100 }
        }, {
            slot = "Back",
            particleType = 100,
            trigger = "jump",
            beat = "b2",
            aim = "trail",
            spread = 20,
            at = {
                x = 10,
                y = -15
            },
            f4 = { 50, 100 }
        } },
    [1938] = {
        {
            slot = "Back",
            particleType = 93,
            trigger = "jump",
            beat = "b2",
            at = {
                x = v3,
                y = { -5, 5 }
            }
        }
    },
    [1550] = { {
            slot = "Back",
            particleType = 8,
            trigger = "jump",
            beat = "b2",
            behind = true,
            at = {
                x = { -5, 5 },
                y = { -5, 5 }
            }
        } },
    [1674] = { {
            slot = "Back",
            particleType = 43,
            trigger = "jump",
            beat = "b2",
            aim = 0,
            f4 = -1,
            at = {
                x = -10,
                y = -15
            }
        }, {
            slot = "Back",
            particleType = 43,
            trigger = "jump",
            beat = "b2",
            aim = 0,
            f4 = -1,
            at = {
                x = 10,
                y = -15
            }
        } },
    [1824] = { {
            slot = "Back",
            particleType = 91,
            trigger = "jump",
            beat = "b2",
            rate = true,
            aim = 0,
            f4 = 3,
            at = {
                y = 0,
                x = { -10, 10 }
            }
        } },
    [1970] = {
        {
            slot = "Back",
            particleType = 107,
            trigger = "jump",
            beat = "b2",
            f4 = 1,
            at = {
                x = v3,
                y = { -5, 5 }
            }
        }
    },
    [3104] = { {
            slot = "Back",
            particleType = 43,
            trigger = "jump",
            beat = "b2",
            aim = 0,
            f4 = -1,
            at = {
                y = -15,
                x = { -10, 10 }
            }
        } },
    [3512] = { {
            slot = "Back",
            particleType = 53,
            at = "bboxLower",
            aim = { 0, 0.3 }
        } },
    [3144] = { {
            slot = "Back",
            particleType = 102,
            at = "bboxBackLower",
            f4 = 1
        } },
    [1738] = { {
            slot = "Back",
            particleType = 78,
            trigger = "move",
            at = "bboxBackLower",
            f4 = 1
        } },
    [1672] = { {
            slot = "Back",
            particleType = 70,
            trigger = "move",
            at = "bbox"
        } },
    [1958] = { {
            slot = "Back",
            particleType = 102,
            chance = 8,
            from = "mid",
            f4 = 1,
            at = {
                x = { -20, 20 },
                y = { -5, 5 }
            }
        } },
    [820] = { {
            slot = "Back",
            particleType = 32,
            chance = 4,
            at = {
                y = -26,
                x = { -24, -16 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { -4, 4 }
            }
        }, {
            slot = "Back",
            particleType = 32,
            chance = 4,
            at = {
                y = -26,
                x = { 10, 18 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { -4, 4 }
            }
        } },
    [1934] = {
        {
            slot = "Back",
            particleType = 98,
            chance = 4,
            at = {
                y = -26,
                x = { -24, -16 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { -4, 4 }
            },
            tint = Color3.fromRGB(120, 230, 240)
        },
        {
            slot = "Back",
            particleType = 98,
            chance = 4,
            at = {
                y = -26,
                x = { 10, 18 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { -4, 4 }
            },
            tint = Color3.fromRGB(120, 230, 240)
        }
    },
    [1762] = { {
            slot = "Back",
            particleType = 82,
            trigger = "jump",
            beat = "b4",
            aim = "velocityXY",
            at = {
                x = 9.5,
                y = -4
            }
        }, {
            slot = "Back",
            particleType = 82,
            trigger = "jump",
            beat = "b4",
            aim = "velocityXY",
            at = {
                x = -9.5,
                y = -4
            }
        } },
    [4880] = { {
            slot = "Back",
            particleType = 238,
            trigger = "jump",
            beat = "b4",
            aim = "velocityXY",
            at = {
                x = 9.5,
                y = -12
            }
        }, {
            slot = "Back",
            particleType = 238,
            trigger = "jump",
            beat = "b4",
            aim = "velocityXY",
            at = {
                x = -10.5,
                y = -12
            }
        } },
    [3578] = { {
            slot = "Hand",
            particleType = 43,
            from = "hand",
            extra = 9,
            aim = 1,
            f4 = -1,
            at = {
                x = 0,
                y = -4
            }
        } },
    [1804] = {
        {
            slot = "Hand",
            particleType = 53,
            from = "hand",
            extra = v3,
            jitter = { -3, 3 },
            aim = { 0, 360 }
        }
    },
    [1438] = { {
            slot = "Hand",
            particleType = 18,
            beat = "b3",
            from = "hand",
            extra = 1.5,
            jitter = { -6, 6 }
        } },
    [4956] = { {
            slot = "Hand",
            particleType = 18,
            beat = "b3",
            from = "hand",
            extra = 1.5,
            jitter = { -6, 6 }
        } },
    [1836] = { {
            slot = "Hand",
            particleType = 93,
            chance = 2,
            from = "hand",
            extra = 5,
            aim = 270,
            f4 = 20,
            jitter = { -2, 2 }
        } },
    [3462] = { {
            slot = "Hat",
            particleType = 65,
            beat = "notB3",
            from = "minY",
            at = {
                x = 0,
                y = -16
            }
        } },
    [1442] = { {
            slot = "Hat",
            particleType = 58,
            from = "minY",
            aim = 31,
            f4 = 0,
            at = {
                x = { -8, 8 },
                y = { 0, 4 }
            }
        } },
    [1444] = { {
            slot = "Hair",
            particleType = 59,
            from = "minY",
            at = {
                y = 0,
                x = { -8, 8 }
            }
        } },
    [1518] = { {
            slot = "Hair",
            particleType = 8,
            beat = "notB2",
            from = "minY",
            approx = "x when facing left",
            at = {
                x = -5,
                y = 8
            }
        } },
    [4820] = { {
            slot = "Hat",
            particleType = 231,
            at = {
                y = -34,
                x = { -11, -7 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { 1, 1 }
            }
        }, {
            slot = "Hat",
            particleType = 231,
            at = {
                y = -34,
                x = { 5, 9 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { 1, 1 }
            }
        }, {
            slot = "Hat",
            particleType = 231,
            at = {
                y = -35,
                x = { -4, 0 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { 1, 1 }
            }
        }, {
            slot = "Hat",
            particleType = 231,
            at = {
                y = -35,
                x = { 4, 8 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { 1, 1 }
            }
        } },
    [8496] = { {
            slot = "Hat",
            particleType = 258,
            beat = "b2",
            aliveOnly = true,
            at = {
                y = -34,
                x = { -11, -7 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { 1, 1 }
            }
        }, {
            slot = "Hat",
            particleType = 258,
            beat = "b2",
            aliveOnly = true,
            at = {
                y = -34,
                x = { 5, 9 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { 1, 1 }
            }
        }, {
            slot = "Hat",
            particleType = 258,
            beat = "b2",
            aliveOnly = true,
            at = {
                y = -35,
                x = { -4, 0 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { 1, 1 }
            }
        }, {
            slot = "Hat",
            particleType = 258,
            beat = "b2",
            aliveOnly = true,
            at = {
                y = -35,
                x = { 4, 8 }
            },
            orbit = {
                xMs = 1800,
                yMs = 1000,
                yAmp = { 1, 1 }
            }
        } },
    [2486] = { {
            slot = "Hat",
            particleType = 87,
            chance = 1.5,
            from = "minY",
            aim = 270,
            f4 = 10,
            at = {
                x = { -8, 8 },
                y = { 0, 6 }
            }
        } },
    [4626] = { {
            slot = "Hat",
            particleType = 223,
            chance = 4,
            from = "minY",
            at = {
                x = { -14, 14 },
                y = { -6, 2 }
            }
        } },
    [11466] = { {
            slot = "Hat",
            particleType = 10390,
            interval = 1.3,
            aliveOnly = true,
            behind = true,
            at = {
                x = 0,
                y = -8
            }
        }, {
            slot = "Hat",
            particleType = 10380,
            trigger = "dance",
            interval = 0.7,
            aliveOnly = true,
            at = {
                x = 0,
                y = -48
            }
        } },
    [602] = { {
            slot = "FaceItem",
            particleType = 0,
            latch = "set"
        } },
    [576] = { {
            slot = "FaceItem",
            particleType = 0,
            latch = "clear"
        } },
    [1496] = { {
            slot = "Feet",
            particleType = 25,
            chance = 4,
            f4 = 1,
            at = {
                x = -8,
                y = 0
            }
        }, {
            slot = "Feet",
            particleType = 25,
            chance = 4,
            f4 = 1,
            at = {
                x = 8,
                y = 0
            }
        } },
    [1758] = { {
            slot = "Feet",
            particleType = 43,
            trigger = "moveX",
            beat = "b2",
            aim = "behind",
            spread = 20,
            f4Speed = 0.1,
            at = {
                x = -15,
                y = -7
            }
        } },
    [4152] = { {
            slot = "Feet",
            particleType = 43,
            trigger = "moveX",
            beat = "b2",
            aim = "behind",
            spread = 20,
            f4Speed = 0.1,
            at = {
                x = -15,
                y = -7
            }
        } },
    [1740] = { {
            slot = "Feet",
            particleType = 80,
            chance = 3,
            at = {
                x = -8,
                y = 0
            }
        }, {
            slot = "Feet",
            particleType = 80,
            chance = 3,
            at = {
                x = 8,
                y = 0
            }
        } },
    [2216] = { {
            slot = "Feet",
            particleType = 43,
            trigger = "jump",
            beat = "b2",
            aim = 0,
            f4 = -1,
            at = {
                y = -4,
                x = { -10, 10 }
            }
        }, {
            slot = "Feet",
            particleType = 116,
            chance = 2,
            from = "minY",
            f4 = 1,
            at = {
                x = 0,
                y = 20
            }
        } },
    [4990] = { {
            slot = "Feet",
            particleType = 20,
            trigger = "move",
            beat = "b2",
            aim = "behind",
            f4 = 20,
            at = {
                x = -10,
                y = 0
            }
        } },
    [1944] = { {
            slot = "Pants",
            particleType = 102,
            from = "maxY",
            at = {
                y = -8,
                x = { -6, 6 }
            }
        } },
    [4946] = { {
            slot = "Pants",
            particleType = 238,
            trigger = "jump",
            beat = "b4",
            aim = "velocityXY",
            at = {
                x = 9,
                y = -12
            }
        }, {
            slot = "Pants",
            particleType = 238,
            trigger = "jump",
            beat = "b4",
            aim = "velocityXY",
            at = {
                x = -8.5,
                y = -12
            }
        } },
    [11008] = { {
            slot = "Shirt",
            particleType = 7770,
            interval = 0.5,
            aliveOnly = true,
            notRespawning = true,
            behind = true,
            at = {
                x = 0,
                y = -16
            }
        }, {
            slot = "Shirt",
            particleType = 7780,
            trigger = "moveX",
            interval = 0.1,
            count = 2,
            aliveOnly = true,
            at = {
                x = { -12, 12 },
                y = { -28, -24 }
            }
        }, {
            slot = "Shirt",
            particleType = 7781,
            trigger = "respawn",
            interval = 0.07,
            count = 2,
            aliveOnly = true,
            at = {
                x = { -12, 12 },
                y = { -28, -24 }
            }
        } },
    [10576] = { {
            slot = "Chest",
            particleType = 6220,
            trigger = "moveX",
            interval = 0.4,
            aliveOnly = true,
            behind = true,
            at = {
                x = -16,
                y = 0
            }
        } },
    [13396] = { {
            slot = "Chest",
            particleType = 16140,
            beat = "b1",
            chance = 5,
            from = "mid",
            at = {
                x = { -10, 10 },
                y = { -12, 0 }
            }
        }, {
            slot = "Chest",
            particleType = 16150,
            trigger = "move",
            beat = "b2",
            at = {
                y = -16,
                x = { -4, 4 }
            }
        } },
    [13398] = { {
            slot = "Chest",
            particleType = 16141,
            beat = "b1",
            chance = 5,
            from = "mid",
            at = {
                x = { -10, 10 },
                y = { -12, 0 }
            }
        }, {
            slot = "Chest",
            particleType = 16151,
            trigger = "move",
            beat = "b2",
            at = {
                y = -16,
                x = { -4, 4 }
            }
        }, {
            slot = "Chest",
            particleType = 16180,
            beat = "b1",
            worldOwnerOnly = true,
            behind = true,
            from = "mid",
            at = {
                x = { -8, 8 },
                y = { -10, 8 }
            }
        } }
});
v1.HAND_ORBITS = table.freeze({
    [4996] = {
        particleType = 231,
        radius = 6,
        jitter = 0
    },
    [3214] = {
        particleType = 59,
        radius = 13,
        jitter = 6
    }
});
v1.FRONT_FLAG = 32;
v1.FRONT_LAYER_EXCLUDE = table.freeze({});
v1.FRONT_LAYER_FORCE = table.freeze({});
v1.SWAY = table.freeze({
    [3298] = {
        slot = "Chest",
        velDivisor = 25,
        pulseMs = 2000,
        pulseAmp = 3,
        clamp = 10,
        divisor = 5
    }
});
v1.BACK_RECIPES = table.freeze({
    [820] = "orbs",
    [1934] = "orbs",
    [1958] = "rings",
    [4534] = "razor",
    [3308] = "flap4"
});
v1.ORBS = table.freeze({
    xBase = 20,
    xAmp = 2,
    xMs = 1800,
    yBase = 26,
    yAmp = 4,
    yMs = 1000,
    gap = 35
});
v1.RINGS = table.freeze({
    offsetY = -16,
    rotBase = 5,
    rotAmp = 10,
    periodMs = 4000,
    glowScale = 1.3,
    glowTransparency = 0.4980392156862745,
    glowLagMs = 100
});
v1.RAZOR = table.freeze({
    offsetX = 20,
    stride = 2
});
v1.FLAP4 = table.freeze({
    start = 3,
    max = 4,
    up = 16,
    down = 28,
    offsetX = 7,
    offsetY = -16
});
v1.AURA_SLOTS = table.freeze({ "Ances", "Hand", "Back" });
local P = AncesAura.P;
v1.ANCES_GLOW = 1001;
v1.DREAM_FLASH = 1002;
v1.DREAM_CORE = 1003;
v1.EXTRA_TYPES = table.freeze({
    [v1.ANCES_GLOW] = (function(p4: number, p5: table) -- Line: 789, Name: glow
        -- upvalues: P (copy)
        return {
            rotation = 0,
            life = P.life,
            scale = p4 * P.sizeStart,
            scaleRate = p4 * (P.sizeEnd - P.sizeStart) / P.life,
            alpha = P.alphaStart,
            alphaRate = (P.alphaEnd - P.alphaStart) / P.life,
            gravity = P.accel,
            stretch = P.stretch,
            sheet = p5.sheet,
            cells = { p5.cell }
        };
    end)(P.scale, AncesAura.SPRITE),
    [v1.DREAM_FLASH] = {
        life = 0.4,
        scale = 1.5,
        scaleRate = 2.5,
        alpha = 1,
        vel = "aim",
        sheet = "particles2.png",
        late = {
            at = 0.2,
            alphaRate = -5
        },
        rotation = { -12, 12 },
        cells = { { 14, 3 } }
    },
    [v1.DREAM_CORE] = {
        life = 0.3,
        scale = 1,
        scaleRate = 2,
        alpha = 1,
        vel = "aim",
        sheet = "particles2.png",
        late = {
            at = 0.15,
            alphaRate = -6.67
        },
        rotation = { 0, 360 },
        cells = { { 13, 9 } }
    },
    [16140] = {
        life = 1,
        scale = 0.05,
        scaleRate = 3.2,
        maxScale = 1,
        alpha = 0,
        alphaRate = 2,
        sheet = "particles10.png",
        late = {
            at = 0.5,
            scaleRate = -2,
            alphaRate = -2
        },
        rotation = { 0, 360 },
        spin = { -180, 180 },
        cells = { { 13, 20 } }
    },
    [16141] = {
        life = 1,
        scale = 0.05,
        scaleRate = 3.2,
        maxScale = 1,
        alpha = 0,
        alphaRate = 2,
        sheet = "particles10.png",
        late = {
            at = 0.5,
            scaleRate = -2,
            alphaRate = -2
        },
        rotation = { 0, 360 },
        spin = { -180, 180 },
        cells = { { 13, 21 } }
    },
    [16150] = {
        life = 1,
        scale = 0.85,
        alpha = 1,
        alphaRate = -1,
        rotation = 0,
        sheet = "tiles_page1.png",
        vel = {
            x = 0,
            y = 20
        },
        cells = { { 0, 12 } }
    },
    [16151] = {
        life = 1,
        scale = 0.85,
        alpha = 1,
        alphaRate = -1,
        rotation = 0,
        sheet = "tiles_page8.png",
        vel = {
            x = 0,
            y = 20
        },
        cells = { { 4, 5 } }
    },
    [16180] = {
        life = 1,
        scale = 1,
        scaleRate = -0.35,
        alpha = 0.85,
        alphaRate = -0.85,
        rotation = 0,
        rainbow = true,
        additive = true,
        vel = {
            x = 0,
            y = -12
        },
        cells = { { 12, 2 } }
    },
    [10390] = {
        scale = 1,
        alpha = 0,
        sheet = "particles_large4.png",
        cellSize = 64,
        follow = true,
        additive = true,
        life = { 2.3, 2.9 },
        rotation = { 0, 360 },
        cells = { { 15, 8 } },
        scaleCurve = { { 0, 1 }, { 0.7, 1.45 }, { 1, 1.45 } },
        alphaCurve = { { 0, 0 }, { 0.3, 1 }, { 0.7, 1 }, { 1, 0 } }
    },
    [10380] = {
        life = 1.5,
        scale = 0.7,
        alpha = 1,
        rotation = 0,
        sheet = "particles9.png",
        cellSize = 32,
        follow = true,
        cells = { { 17, 7 } },
        scaleCurve = { { 0, 0.7 }, { 0.7, 1.2 }, { 1, 1.2 } },
        alphaCurve = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
    },
    [7770] = {
        life = 1.5,
        scale = 0.8,
        alpha = 1,
        rotation = 0,
        sheet = "sf_pnxcaf.png",
        cellSize = 64,
        follow = true,
        cells = { { 0, 2 }, { 1, 2 } },
        scaleCurve = { { 0, 0.8 }, { 0.7, 1.1 }, { 1, 1.1 } },
        alphaCurve = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
    },
    [7780] = {
        life = 0.4,
        scale = 1,
        alpha = 1,
        rotation = 0,
        sheet = "particles7.png",
        cellSize = 32,
        vel = {
            x = 0,
            y = -80
        },
        cells = { { 12, 13 } },
        anim = {
            frameTime = 0.1,
            loop = false,
            cells = { { 12, 13 }, { 13, 13 }, { 14, 13 }, { 15, 13 } }
        },
        alphaCurve = { { 0, 1 }, { 1, 0 } }
    },
    [7781] = {
        life = 0.4,
        scale = 1.2,
        alpha = 1,
        rotation = 0,
        sheet = "particles7.png",
        cellSize = 32,
        vel = {
            x = 0,
            y = -80
        },
        cells = { { 12, 13 } },
        anim = {
            frameTime = 0.1,
            loop = false,
            cells = { { 12, 13 }, { 13, 13 }, { 14, 13 }, { 15, 13 } }
        },
        alphaCurve = { { 0, 1 }, { 1, 0 } }
    },
    [7850] = {
        life = 1,
        scale = 0.2,
        alpha = 1,
        rotation = 0,
        sheet = "particles_large3.png",
        cellSize = 64,
        follow = true,
        anchorBottom = true,
        cells = { { 0, 0 } },
        anim = {
            frameTime = 0.1,
            loop = true,
            cells = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
        },
        scaleCurve = { { 0, 0.2 }, { 1, 1.5 } },
        alphaCurve = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
    },
    [7860] = {
        life = 1,
        scale = 1.2,
        alpha = 0.6,
        vel = "radial",
        additive = true,
        rotation = { 0, 360 },
        speed = { 80, 120 },
        walk = {
            x = { -12, 12 },
            y = { -12, 12 }
        },
        cells = v2,
        alphaCurve = { { 0, 0.6 }, { 0.3, 1 }, { 1, 0 } }
    },
    [6220] = {
        life = 0.3,
        scale = 0.5,
        alpha = 1,
        rotation = 0,
        sheet = "particles6.png",
        cellSize = 32,
        anchorBottom = true,
        cells = { { 11, 14 } },
        scaleCurve = { { 0, 0.5 }, { 1, 0.7 } },
        alphaCurve = { { 0, 1 }, { 1, 0 } }
    }
});
v1.ANCES_MAX = math.ceil(AncesAura.P.life / AncesAura.P.interval) + 4;

return table.freeze(v1);