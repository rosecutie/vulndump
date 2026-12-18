-- Decompiled with Potassium's decompiler.

local PetSheets = require(script.Parent.PetSheets);
local v1 = {
    [870] = {
        x = 0,
        y = 128,
        flying = false,
        leash = true,
        chew = true
    },
    [876] = {
        x = 192,
        y = 128,
        flying = false,
        leash = true,
        chew = true
    },
    [878] = {
        x = 384,
        y = 128,
        flying = false,
        leash = true,
        chew = true
    },
    [882] = {
        x = 576,
        y = 128,
        flying = true,
        leash = true,
        chew = false
    },
    [900] = {
        x = 672,
        y = 128,
        flying = true,
        leash = true,
        chew = false
    },
    [910] = {
        x = 768,
        y = 128,
        flying = false,
        leash = true,
        chew = true
    },
    [1150] = {
        x = 0,
        y = 160,
        flying = false,
        leash = true,
        chew = true
    },
    [1190] = {
        x = 192,
        y = 160,
        flying = false,
        leash = true,
        chew = true
    },
    [1214] = {
        x = 384,
        y = 160,
        flying = false,
        leash = true,
        chew = true
    },
    [1228] = {
        x = 576,
        y = 160,
        flying = true,
        leash = false,
        chew = false
    },
    [1232] = {
        x = 672,
        y = 160,
        flying = true,
        leash = true,
        chew = false
    },
    [1250] = {
        x = 768,
        y = 160,
        flying = false,
        leash = true,
        chew = true
    },
    [1252] = {
        x = 0,
        y = 192,
        flying = false,
        leash = true,
        chew = true
    },
    [1254] = {
        x = 192,
        y = 192,
        flying = false,
        leash = true,
        chew = true
    },
    [1350] = {
        x = 384,
        y = 192,
        flying = false,
        leash = true,
        chew = true
    },
    [1378] = {
        x = 576,
        y = 192,
        flying = true,
        leash = true,
        chew = false
    },
    [1394] = {
        x = 672,
        y = 192,
        flying = false,
        leash = true,
        chew = true
    },
    [1400] = {
        x = 0,
        y = 224,
        flying = false,
        leash = true,
        chew = true
    },
    [1512] = {
        x = 192,
        y = 224,
        flying = false,
        leash = true,
        chew = true
    },
    [1576] = {
        x = 384,
        y = 224,
        flying = true,
        leash = true,
        chew = false
    },
    [1586] = {
        x = 480,
        y = 224,
        flying = false,
        leash = true,
        chew = true
    },
    [1648] = {
        x = 672,
        y = 224,
        flying = false,
        leash = true,
        chew = true
    },
    [1868] = {
        x = 864,
        y = 224,
        flying = true,
        leash = true,
        chew = false
    },
    [1892] = {
        x = 0,
        y = 256,
        flying = false,
        leash = true,
        chew = true
    },
    [1946] = {
        x = 192,
        y = 256,
        flying = false,
        leash = true,
        chew = true
    },
    [1948] = {
        x = 384,
        y = 256,
        flying = false,
        leash = true,
        chew = true
    },
    [1974] = {
        x = 576,
        y = 256,
        flying = false,
        leash = true,
        chew = true
    },
    [1998] = {
        x = 768,
        y = 256,
        flying = true,
        leash = true,
        chew = false
    },
    [2032] = {
        x = 0,
        y = 288,
        flying = false,
        leash = true,
        chew = true
    },
    [2066] = {
        x = 192,
        y = 288,
        flying = false,
        leash = true,
        chew = true
    },
    [2212] = {
        x = 384,
        y = 288,
        flying = true,
        leash = false,
        chew = false
    },
    [2450] = {
        x = 480,
        y = 288,
        flying = true,
        leash = true,
        chew = false
    },
    [2584] = {
        x = 576,
        y = 288,
        flying = false,
        leash = false,
        chew = true
    },
    [2800] = {
        x = 768,
        y = 288,
        flying = false,
        leash = true,
        chew = true
    },
    [2986] = {
        x = 0,
        y = 320,
        flying = false,
        leash = true,
        chew = true
    },
    [3166] = {
        x = 192,
        y = 320,
        flying = false,
        leash = true,
        chew = true
    },
    [3168] = {
        x = 384,
        y = 320,
        flying = false,
        leash = true,
        chew = true
    },
    [3430] = {
        x = 576,
        y = 320,
        flying = true,
        leash = false,
        chew = false
    },
    [3596] = {
        x = 672,
        y = 320,
        flying = false,
        leash = true,
        chew = true
    },
    [3736] = {
        x = 0,
        y = 352,
        flying = false,
        leash = false,
        chew = true,
        lunge = true
    },
    [3800] = {
        x = 192,
        y = 352,
        flying = false,
        leash = false,
        chew = true
    },
    [4254] = {
        x = 384,
        y = 352,
        flying = false,
        leash = true,
        chew = true
    },
    [4294] = {
        x = 576,
        y = 352,
        flying = false,
        leash = true,
        chew = true
    },
    [4332] = {
        x = 768,
        y = 352,
        flying = false,
        leash = true,
        chew = true
    },
    [4340] = {
        x = 0,
        y = 384,
        flying = true,
        leash = false,
        chew = false
    },
    [4478] = {
        x = 96,
        y = 384,
        flying = false,
        leash = true,
        chew = true
    },
    [4508] = {
        x = 288,
        y = 384,
        flying = false,
        leash = true,
        chew = true
    },
    [4510] = {
        x = 288,
        y = 384,
        flying = false,
        leash = true,
        chew = true
    },
    [4512] = {
        x = 288,
        y = 384,
        flying = false,
        leash = true,
        chew = true
    },
    [4514] = {
        x = 288,
        y = 384,
        flying = false,
        leash = true,
        chew = true
    },
    [4528] = {
        x = 480,
        y = 384,
        flying = true,
        leash = true,
        chew = false
    },
    [4664] = {
        x = 576,
        y = 384,
        flying = false,
        leash = false,
        chew = true
    },
    [4770] = {
        x = 768,
        y = 384,
        flying = false,
        leash = true,
        chew = true
    },
    [5124] = {
        x = 0,
        y = 416,
        flying = false,
        leash = true,
        chew = true
    },
    [5156] = {
        x = 192,
        y = 416,
        flying = true,
        leash = true,
        chew = false
    },
    [5174] = {
        x = 288,
        y = 416,
        flying = true,
        leash = true,
        chew = false
    },
    [5176] = {
        x = 384,
        y = 416,
        flying = false,
        leash = true,
        chew = true
    },
    [5414] = {
        x = 576,
        y = 416,
        flying = false,
        leash = true,
        chew = true
    },
    [5540] = {
        x = 768,
        y = 416,
        flying = false,
        leash = true,
        chew = true
    },
    [5642] = {
        x = 0,
        y = 448,
        flying = true,
        leash = true,
        chew = false
    },
    [6036] = {
        x = 96,
        y = 448,
        flying = false,
        leash = true,
        chew = true
    },
    [6756] = {
        x = 288,
        y = 448,
        flying = false,
        leash = true,
        chew = true
    },
    [6800] = {
        x = 480,
        y = 448,
        flying = false,
        leash = true,
        chew = true
    },
    [7136] = {
        x = 672,
        y = 448,
        flying = true,
        leash = false,
        chew = false,
        rainbow = true
    },
    [7142] = {
        x = 768,
        y = 448,
        flying = false,
        leash = true,
        chew = true
    },
    [7674] = {
        x = 0,
        y = 480,
        flying = false,
        leash = true,
        chew = true
    },
    [7748] = {
        x = 192,
        y = 480,
        flying = true,
        leash = false,
        chew = false
    },
    [7750] = {
        x = 288,
        y = 480,
        flying = true,
        leash = false,
        chew = false
    },
    [7754] = {
        x = 384,
        y = 480,
        flying = true,
        leash = true,
        chew = false
    },
    [7758] = {
        x = 480,
        y = 480,
        flying = true,
        leash = true,
        chew = false
    },
    [7760] = {
        x = 576,
        y = 480,
        flying = true,
        leash = true,
        chew = false
    },
    [7998] = {
        x = 672,
        y = 480,
        flying = true,
        leash = true,
        chew = false
    },
    [8030] = {
        x = 768,
        y = 480,
        flying = false,
        leash = false,
        chew = true
    },
    [8038] = {
        x = 0,
        y = 512,
        flying = false,
        leash = true,
        chew = true
    },
    [8360] = {
        x = 192,
        y = 512,
        flying = false,
        leash = true,
        chew = true
    },
    [8374] = {
        x = 384,
        y = 512,
        flying = false,
        leash = false,
        chew = true
    },
    [8510] = {
        x = 576,
        y = 512,
        flying = false,
        leash = true,
        chew = true
    },
    [8606] = {
        x = 768,
        y = 512,
        flying = false,
        leash = false,
        chew = true
    },
    [8614] = {
        x = 0,
        y = 544,
        flying = false,
        leash = false,
        chew = true
    },
    [8892] = {
        x = 192,
        y = 544,
        flying = false,
        leash = false,
        chew = true
    },
    [8976] = {
        x = 384,
        y = 544,
        flying = false,
        leash = true,
        chew = true
    },
    [9048] = {
        x = 576,
        y = 544,
        flying = true,
        leash = false,
        chew = false
    },
    [9068] = {
        x = 672,
        y = 544,
        flying = true,
        leash = true,
        chew = false
    },
    [9086] = {
        x = 768,
        y = 544,
        flying = true,
        leash = true,
        chew = false
    },
    [9254] = {
        x = 864,
        y = 544,
        flying = true,
        leash = false,
        chew = false
    },
    [9654] = {
        x = 0,
        y = 576,
        flying = true,
        leash = true,
        chew = false
    },
    [9714] = {
        x = 96,
        y = 576,
        flying = true,
        leash = true,
        chew = false
    },
    [9818] = {
        x = 192,
        y = 576,
        flying = false,
        leash = true,
        chew = true
    },
    [9820] = {
        x = 384,
        y = 576,
        flying = false,
        leash = true,
        chew = true
    },
    [9822] = {
        x = 576,
        y = 576,
        flying = false,
        leash = true,
        chew = true
    },
    [9824] = {
        x = 768,
        y = 576,
        flying = false,
        leash = true,
        chew = true
    },
    [10068] = {
        x = 0,
        y = 608,
        flying = false,
        leash = true,
        chew = true
    },
    [10070] = {
        x = 192,
        y = 608,
        flying = false,
        leash = true,
        chew = true
    },
    [10120] = {
        x = 384,
        y = 608,
        flying = false,
        leash = true,
        chew = true
    },
    [11122] = {
        x = 576,
        y = 608,
        flying = false,
        leash = true,
        chew = true
    },
    [11124] = {
        x = 768,
        y = 608,
        flying = false,
        leash = true,
        chew = true
    },
    [11126] = {
        x = 0,
        y = 640,
        flying = false,
        leash = true,
        chew = true
    },
    [11128] = {
        x = 192,
        y = 640,
        flying = false,
        leash = true,
        chew = true
    },
    [11130] = {
        x = 384,
        y = 640,
        flying = false,
        leash = true,
        chew = true
    },
    [11354] = {
        x = 576,
        y = 640,
        flying = false,
        leash = true,
        chew = true
    },
    [11874] = {
        x = 768,
        y = 640,
        flying = true,
        leash = true,
        chew = false
    },
    [11990] = {
        x = 0,
        y = 672,
        flying = false,
        leash = true,
        chew = true
    },
    [12280] = {
        x = 192,
        y = 672,
        flying = false,
        leash = true,
        chew = true
    },
    [12282] = {
        x = 192,
        y = 672,
        flying = false,
        leash = true,
        chew = true
    },
    [12286] = {
        x = 192,
        y = 672,
        flying = false,
        leash = true,
        chew = true
    },
    [12288] = {
        x = 192,
        y = 672,
        flying = true,
        leash = false,
        chew = true
    },
    [12372] = {
        x = 192,
        y = 672,
        flying = false,
        leash = false,
        chew = true
    },
    [12382] = {
        x = 192,
        y = 672,
        flying = false,
        leash = true,
        chew = true
    },
    [12656] = {
        x = 192,
        y = 672,
        flying = false,
        leash = true,
        chew = true
    },
    [12850] = {
        x = 192,
        y = 672,
        flying = true,
        leash = true,
        chew = true
    },
    [12876] = {
        x = 192,
        y = 672,
        flying = false,
        leash = true,
        chew = true
    },
    [13066] = {
        x = 192,
        y = 672,
        flying = false,
        leash = false,
        chew = true
    },
    [13168] = {
        x = 192,
        y = 672,
        flying = false,
        leash = true,
        chew = true
    },
    [13220] = {
        x = 192,
        y = 672,
        flying = true,
        leash = false,
        chew = true
    },
    [13374] = {
        x = 192,
        y = 672,
        flying = false,
        leash = true,
        chew = true
    },
    [13402] = {
        x = 192,
        y = 672,
        flying = false,
        leash = false,
        chew = true
    },
    [13426] = {
        x = 192,
        y = 672,
        flying = false,
        leash = true,
        chew = true
    },
    [13496] = {
        x = 192,
        y = 672,
        flying = false,
        leash = false,
        chew = true
    },
    [14632] = {
        x = 192,
        y = 672,
        flying = true,
        leash = false,
        chew = true
    },
    [15202] = {
        x = 384,
        y = 672,
        flying = false,
        leash = false,
        chew = true
    },
    [15394] = {
        x = 576,
        y = 672,
        flying = true,
        leash = true,
        chew = false
    },
    [1782] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        legendary = true
    },
    [17000] = {
        x = 0,
        y = 0,
        flying = false,
        leash = true,
        chew = false,
        big = {
            sheet = "sunpaw.png",
            walk = {
                x = 0,
                y = 0,
                frames = 8
            },
            idle = {
                x = 0,
                y = 64,
                frames = 6
            },
            attack = {
                x = 0,
                y = 128,
                frames = 3
            },
            skill = {
                x = 192,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 0,
                y = 384,
                frames = 2
            },
            run = {
                x = 0,
                y = 192,
                frames = 6
            },
            jump = {
                x = 384,
                y = 192,
                frames = 2
            },
            sniff = {
                x = 0,
                y = 256,
                frames = 4
            },
            bow = {
                x = 256,
                y = 256,
                frames = 4
            },
            carry = {
                x = 0,
                y = 320,
                frames = 6
            },
            aura = {
                x = 384,
                y = 64,
                size = 64
            },
            paw = {
                x = 448,
                y = 64,
                size = 8
            },
            sparkle = {
                x = 456,
                y = 64,
                size = 8
            },
            burst = {
                x = 384,
                y = 128,
                size = 64
            },
            stick = {
                x = 448,
                y = 80,
                size = 16
            }
        }
    },
    [17002] = {
        x = 0,
        y = 0,
        flying = false,
        leash = true,
        chew = false,
        big = {
            sheet = "emberbrush_fox.png",
            walk = {
                x = 0,
                y = 0,
                frames = 8
            },
            idle = {
                x = 0,
                y = 64,
                frames = 6
            },
            attack = {
                x = 0,
                y = 128,
                frames = 3
            },
            skill = {
                x = 192,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 0,
                y = 320,
                frames = 2
            },
            run = {
                x = 0,
                y = 192,
                frames = 6
            },
            jump = {
                x = 384,
                y = 192,
                frames = 2
            },
            sniff = {
                x = 0,
                y = 256,
                frames = 4
            },
            bow = {
                x = 256,
                y = 256,
                frames = 4
            },
            aura = {
                x = 384,
                y = 64,
                size = 64
            },
            paw = {
                x = 448,
                y = 64,
                size = 8
            },
            sparkle = {
                x = 456,
                y = 64,
                size = 8
            },
            burst = {
                x = 384,
                y = 128,
                size = 64
            }
        }
    },
    [17004] = {
        x = 0,
        y = 0,
        flying = false,
        leash = true,
        chew = false,
        big = {
            sheet = "tideshell_turtle.png",
            walk = {
                x = 0,
                y = 0,
                frames = 8
            },
            idle = {
                x = 0,
                y = 64,
                frames = 6
            },
            attack = {
                x = 0,
                y = 128,
                frames = 3
            },
            skill = {
                x = 192,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 0,
                y = 320,
                frames = 2
            },
            run = {
                x = 0,
                y = 192,
                frames = 6
            },
            jump = {
                x = 384,
                y = 192,
                frames = 2
            },
            sniff = {
                x = 0,
                y = 256,
                frames = 4
            },
            bow = {
                x = 256,
                y = 256,
                frames = 4
            },
            aura = {
                x = 384,
                y = 64,
                size = 64
            },
            paw = {
                x = 448,
                y = 64,
                size = 8
            },
            sparkle = {
                x = 456,
                y = 64,
                size = 8
            },
            burst = {
                x = 384,
                y = 128,
                size = 64
            }
        }
    },
    [17006] = {
        x = 0,
        y = 0,
        flying = false,
        leash = true,
        chew = false,
        big = {
            sheet = "mossback_stag.png",
            walk = {
                x = 0,
                y = 0,
                frames = 8
            },
            idle = {
                x = 0,
                y = 64,
                frames = 6
            },
            attack = {
                x = 0,
                y = 128,
                frames = 3
            },
            skill = {
                x = 192,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 0,
                y = 320,
                frames = 2
            },
            run = {
                x = 0,
                y = 192,
                frames = 6
            },
            jump = {
                x = 384,
                y = 192,
                frames = 2
            },
            sniff = {
                x = 0,
                y = 256,
                frames = 4
            },
            bow = {
                x = 256,
                y = 256,
                frames = 4
            },
            aura = {
                x = 384,
                y = 64,
                size = 64
            },
            paw = {
                x = 448,
                y = 64,
                size = 8
            },
            sparkle = {
                x = 456,
                y = 64,
                size = 8
            },
            burst = {
                x = 384,
                y = 128,
                size = 64
            }
        }
    },
    [17008] = {
        x = 0,
        y = 0,
        flying = true,
        leash = true,
        chew = false,
        big = {
            sheet = "stormcrest_hawk.png",
            walk = {
                x = 0,
                y = 0,
                frames = 8
            },
            idle = {
                x = 0,
                y = 64,
                frames = 6
            },
            attack = {
                x = 0,
                y = 128,
                frames = 3
            },
            skill = {
                x = 192,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 0,
                y = 320,
                frames = 2
            },
            run = {
                x = 0,
                y = 192,
                frames = 6
            },
            jump = {
                x = 384,
                y = 192,
                frames = 2
            },
            sniff = {
                x = 0,
                y = 256,
                frames = 4
            },
            bow = {
                x = 256,
                y = 256,
                frames = 4
            },
            aura = {
                x = 384,
                y = 64,
                size = 64
            },
            paw = {
                x = 448,
                y = 64,
                size = 8
            },
            sparkle = {
                x = 456,
                y = 64,
                size = 8
            },
            burst = {
                x = 384,
                y = 128,
                size = 64
            }
        }
    },
    [17100] = {
        x = 0,
        y = 0,
        flying = true,
        leash = true,
        chew = false,
        big = {
            sheet = "lumen_moth.png",
            walk = {
                x = 0,
                y = 0,
                frames = 8
            },
            idle = {
                x = 0,
                y = 64,
                frames = 6
            },
            attack = {
                x = 0,
                y = 128,
                frames = 3
            },
            skill = {
                x = 192,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 0,
                y = 320,
                frames = 2
            },
            run = {
                x = 0,
                y = 192,
                frames = 6
            },
            jump = {
                x = 384,
                y = 192,
                frames = 2
            },
            sniff = {
                x = 0,
                y = 256,
                frames = 4
            },
            bow = {
                x = 256,
                y = 256,
                frames = 4
            },
            aura = {
                x = 384,
                y = 64,
                size = 64
            },
            paw = {
                x = 448,
                y = 64,
                size = 8
            },
            sparkle = {
                x = 456,
                y = 64,
                size = 8
            },
            burst = {
                x = 384,
                y = 128,
                size = 64
            }
        }
    },
    [17102] = {
        x = 0,
        y = 0,
        flying = false,
        leash = true,
        chew = false,
        big = {
            sheet = "tidewhisker_otter.png",
            walk = {
                x = 0,
                y = 0,
                frames = 8
            },
            idle = {
                x = 0,
                y = 64,
                frames = 6
            },
            attack = {
                x = 0,
                y = 128,
                frames = 3
            },
            skill = {
                x = 192,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 0,
                y = 320,
                frames = 2
            },
            run = {
                x = 0,
                y = 192,
                frames = 6
            },
            jump = {
                x = 384,
                y = 192,
                frames = 2
            },
            sniff = {
                x = 0,
                y = 256,
                frames = 4
            },
            bow = {
                x = 256,
                y = 256,
                frames = 4
            },
            aura = {
                x = 384,
                y = 64,
                size = 64
            },
            paw = {
                x = 448,
                y = 64,
                size = 8
            },
            sparkle = {
                x = 456,
                y = 64,
                size = 8
            },
            burst = {
                x = 384,
                y = 128,
                size = 64
            }
        }
    },
    [17106] = {
        x = 0,
        y = 0,
        flying = true,
        leash = true,
        chew = false,
        big = {
            sheet = "fyrefly_type_iv.png",
            scale = 1.28,
            idleFps = 8,
            ranged = false,
            walk = {
                x = 0,
                y = 0,
                frames = 8
            },
            idle = {
                x = 0,
                y = 64,
                frames = 6
            },
            attack = {
                x = 0,
                y = 128,
                frames = 3
            },
            skill = {
                x = 192,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 0,
                y = 320,
                frames = 2
            },
            run = {
                x = 0,
                y = 192,
                frames = 6
            },
            jump = {
                x = 384,
                y = 192,
                frames = 2
            },
            sniff = {
                x = 0,
                y = 256,
                frames = 4
            },
            bow = {
                x = 256,
                y = 256,
                frames = 4
            },
            aura = {
                x = 384,
                y = 64,
                size = 64
            },
            paw = {
                x = 448,
                y = 64,
                size = 8
            },
            sparkle = {
                x = 456,
                y = 64,
                size = 8
            },
            burst = {
                x = 384,
                y = 128,
                size = 64
            },
            bullet = {
                x = 128,
                y = 320,
                size = 64
            },
            wave = {
                x = 192,
                y = 320,
                size = 64
            },
            explosion = {
                x = 256,
                y = 320,
                frames = 4
            }
        }
    },
    [17108] = {
        x = 0,
        y = 0,
        flying = false,
        leash = true,
        chew = false,
        big = {
            sheet = "maestro_raccoon.png",
            scale = 1.25,
            idleFps = 8,
            ranged = false,
            walk = {
                x = 0,
                y = 0,
                frames = 8
            },
            idle = {
                x = 0,
                y = 64,
                frames = 6
            },
            attack = {
                x = 0,
                y = 128,
                frames = 3
            },
            skill = {
                x = 192,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 0,
                y = 320,
                frames = 2
            },
            run = {
                x = 0,
                y = 192,
                frames = 6
            },
            jump = {
                x = 384,
                y = 192,
                frames = 2
            },
            sniff = {
                x = 0,
                y = 256,
                frames = 4
            },
            bow = {
                x = 256,
                y = 256,
                frames = 4
            },
            aura = {
                x = 384,
                y = 64,
                size = 64
            },
            paw = {
                x = 448,
                y = 64,
                size = 8
            },
            sparkle = {
                x = 456,
                y = 64,
                size = 8
            },
            burst = {
                x = 384,
                y = 128,
                size = 64
            },
            stick = {
                x = 128,
                y = 320,
                size = 16
            }
        }
    },
    [17110] = {
        x = 0,
        y = 0,
        flying = false,
        leash = true,
        chew = false,
        big = {
            sheet = "zz_ice_cake.png",
            scale = 0.86,
            worldScale = 0.5,
            idleFps = 7,
            ranged = true,
            walk = {
                x = 0,
                y = 0,
                frames = 8
            },
            idle = {
                x = 0,
                y = 64,
                frames = 6
            },
            attack = {
                x = 0,
                y = 128,
                frames = 3
            },
            skill = {
                x = 192,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 0,
                y = 320,
                frames = 2
            },
            run = {
                x = 0,
                y = 192,
                frames = 6
            },
            jump = {
                x = 384,
                y = 192,
                frames = 2
            },
            sniff = {
                x = 0,
                y = 256,
                frames = 4
            },
            bow = {
                x = 256,
                y = 256,
                frames = 4
            },
            aura = {
                x = 384,
                y = 64,
                size = 64
            },
            paw = {
                x = 448,
                y = 64,
                size = 8
            },
            sparkle = {
                x = 456,
                y = 64,
                size = 8
            },
            burst = {
                x = 384,
                y = 128,
                size = 64
            },
            bullet = {
                x = 128,
                y = 320,
                size = 64
            },
            wave = {
                x = 192,
                y = 320,
                size = 64
            },
            explosion = {
                x = 256,
                y = 320,
                frames = 4
            }
        }
    },
    [18001] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal.png",
            cellSize = 32,
            scale = 1.08,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 0,
                frames = 4
            },
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            attack = {
                x = 128,
                y = 0,
                frames = 3
            },
            skill = {
                x = 224,
                y = 0,
                frames = 3
            }
        }
    },
    [18002] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal.png",
            cellSize = 32,
            scale = 1.08,
            idleFps = 6,
            ranged = false,
            walk = {
                x = 0,
                y = 32,
                frames = 4
            },
            idle = {
                x = 0,
                y = 32,
                frames = 4
            },
            attack = {
                x = 128,
                y = 32,
                frames = 3
            },
            skill = {
                x = 224,
                y = 32,
                frames = 3
            }
        }
    },
    [18003] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal.png",
            cellSize = 32,
            scale = 1.05,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 64,
                frames = 4
            },
            idle = {
                x = 0,
                y = 64,
                frames = 4
            },
            attack = {
                x = 128,
                y = 64,
                frames = 3
            },
            skill = {
                x = 224,
                y = 64,
                frames = 3
            }
        }
    },
    [18004] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal.png",
            cellSize = 32,
            scale = 1.08,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 96,
                frames = 4
            },
            idle = {
                x = 0,
                y = 96,
                frames = 4
            },
            attack = {
                x = 128,
                y = 96,
                frames = 3
            },
            skill = {
                x = 224,
                y = 96,
                frames = 3
            }
        }
    },
    [18005] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal.png",
            cellSize = 32,
            scale = 1.14,
            idleFps = 5,
            ranged = false,
            walk = {
                x = 0,
                y = 128,
                frames = 4
            },
            idle = {
                x = 0,
                y = 128,
                frames = 4
            },
            attack = {
                x = 128,
                y = 128,
                frames = 3
            },
            skill = {
                x = 224,
                y = 128,
                frames = 3
            }
        }
    },
    [18006] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal.png",
            cellSize = 32,
            scale = 1.08,
            idleFps = 6,
            ranged = false,
            walk = {
                x = 0,
                y = 160,
                frames = 4
            },
            idle = {
                x = 0,
                y = 160,
                frames = 4
            },
            attack = {
                x = 128,
                y = 160,
                frames = 3
            },
            skill = {
                x = 224,
                y = 160,
                frames = 3
            }
        }
    },
    [18007] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal.png",
            cellSize = 32,
            scale = 1.08,
            idleFps = 7,
            ranged = true,
            walk = {
                x = 0,
                y = 192,
                frames = 4
            },
            idle = {
                x = 0,
                y = 192,
                frames = 4
            },
            attack = {
                x = 128,
                y = 192,
                frames = 3
            },
            skill = {
                x = 224,
                y = 192,
                frames = 3
            }
        }
    },
    [18008] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal.png",
            cellSize = 32,
            scale = 1.08,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 224,
                frames = 4
            },
            idle = {
                x = 0,
                y = 224,
                frames = 4
            },
            attack = {
                x = 128,
                y = 224,
                frames = 3
            },
            skill = {
                x = 224,
                y = 224,
                frames = 3
            }
        }
    },
    [18009] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal_elem.png",
            cellSize = 32,
            scale = 1.1,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 0,
                frames = 4
            },
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            attack = {
                x = 128,
                y = 0,
                frames = 3
            },
            skill = {
                x = 224,
                y = 0,
                frames = 3
            }
        }
    },
    [18010] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal_elem.png",
            cellSize = 32,
            scale = 1.08,
            idleFps = 7,
            ranged = true,
            walk = {
                x = 0,
                y = 32,
                frames = 4
            },
            idle = {
                x = 0,
                y = 32,
                frames = 4
            },
            attack = {
                x = 128,
                y = 32,
                frames = 3
            },
            skill = {
                x = 224,
                y = 32,
                frames = 3
            }
        }
    },
    [18011] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal_elem.png",
            cellSize = 32,
            scale = 1.1,
            idleFps = 6,
            ranged = false,
            walk = {
                x = 0,
                y = 64,
                frames = 4
            },
            idle = {
                x = 0,
                y = 64,
                frames = 4
            },
            attack = {
                x = 128,
                y = 64,
                frames = 3
            },
            skill = {
                x = 224,
                y = 64,
                frames = 3
            }
        }
    },
    [18012] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_normal_elem.png",
            cellSize = 32,
            scale = 1.1,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 96,
                frames = 4
            },
            idle = {
                x = 0,
                y = 96,
                frames = 4
            },
            attack = {
                x = 128,
                y = 96,
                frames = 3
            },
            skill = {
                x = 224,
                y = 96,
                frames = 3
            }
        }
    },
    [18101] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_elite.png",
            cellSize = 48,
            scale = 1.38,
            idleFps = 5,
            ranged = false,
            walk = {
                x = 0,
                y = 0,
                frames = 4
            },
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            attack = {
                x = 192,
                y = 0,
                frames = 3
            },
            skill = {
                x = 336,
                y = 0,
                frames = 3
            }
        }
    },
    [18102] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_elite.png",
            cellSize = 48,
            scale = 1.38,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 48,
                frames = 4
            },
            idle = {
                x = 0,
                y = 48,
                frames = 4
            },
            attack = {
                x = 192,
                y = 48,
                frames = 3
            },
            skill = {
                x = 336,
                y = 48,
                frames = 3
            }
        }
    },
    [18103] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_elite.png",
            cellSize = 48,
            scale = 1.4,
            idleFps = 5,
            ranged = false,
            walk = {
                x = 0,
                y = 96,
                frames = 4
            },
            idle = {
                x = 0,
                y = 96,
                frames = 4
            },
            attack = {
                x = 192,
                y = 96,
                frames = 3
            },
            skill = {
                x = 336,
                y = 96,
                frames = 3
            }
        }
    },
    [18104] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_elite.png",
            cellSize = 48,
            scale = 1.38,
            idleFps = 7,
            ranged = false,
            walk = {
                x = 0,
                y = 144,
                frames = 4
            },
            idle = {
                x = 0,
                y = 144,
                frames = 4
            },
            attack = {
                x = 192,
                y = 144,
                frames = 3
            },
            skill = {
                x = 336,
                y = 144,
                frames = 3
            }
        }
    },
    [18105] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_elite.png",
            cellSize = 48,
            scale = 1.34,
            idleFps = 6,
            ranged = false,
            walk = {
                x = 0,
                y = 192,
                frames = 4
            },
            idle = {
                x = 0,
                y = 192,
                frames = 4
            },
            attack = {
                x = 192,
                y = 192,
                frames = 3
            },
            skill = {
                x = 336,
                y = 192,
                frames = 3
            }
        }
    },
    [18106] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_elite.png",
            cellSize = 48,
            scale = 1.38,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 240,
                frames = 4
            },
            idle = {
                x = 0,
                y = 240,
                frames = 4
            },
            attack = {
                x = 192,
                y = 240,
                frames = 3
            },
            skill = {
                x = 336,
                y = 240,
                frames = 3
            }
        }
    },
    [18107] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_elite_elem.png",
            cellSize = 48,
            scale = 1.4,
            idleFps = 5,
            ranged = false,
            walk = {
                x = 0,
                y = 0,
                frames = 4
            },
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            attack = {
                x = 192,
                y = 0,
                frames = 3
            },
            skill = {
                x = 336,
                y = 0,
                frames = 3
            }
        }
    },
    [18108] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_elite_elem.png",
            cellSize = 48,
            scale = 1.4,
            idleFps = 7,
            ranged = true,
            walk = {
                x = 0,
                y = 48,
                frames = 4
            },
            idle = {
                x = 0,
                y = 48,
                frames = 4
            },
            attack = {
                x = 192,
                y = 48,
                frames = 3
            },
            skill = {
                x = 336,
                y = 48,
                frames = 3
            }
        }
    },
    [18109] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_elite_elem.png",
            cellSize = 48,
            scale = 1.4,
            idleFps = 5,
            ranged = false,
            walk = {
                x = 0,
                y = 96,
                frames = 4
            },
            idle = {
                x = 0,
                y = 96,
                frames = 4
            },
            attack = {
                x = 192,
                y = 96,
                frames = 3
            },
            skill = {
                x = 336,
                y = 96,
                frames = 3
            }
        }
    },
    [18110] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_elite_elem.png",
            cellSize = 48,
            scale = 1.42,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 144,
                frames = 4
            },
            idle = {
                x = 0,
                y = 144,
                frames = 4
            },
            attack = {
                x = 192,
                y = 144,
                frames = 3
            },
            skill = {
                x = 336,
                y = 144,
                frames = 3
            }
        }
    },
    [18201] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_boss.png",
            cellSize = 64,
            scale = 1.62,
            idleFps = 6,
            ranged = false,
            walk = {
                x = 0,
                y = 0,
                frames = 4
            },
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            attack = {
                x = 256,
                y = 0,
                frames = 3
            },
            skill = {
                x = 448,
                y = 0,
                frames = 3
            },
            ultimate = {
                x = 448,
                y = 0,
                frames = 3
            }
        }
    },
    [18202] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_boss.png",
            cellSize = 64,
            scale = 1.62,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 64,
                frames = 4
            },
            idle = {
                x = 0,
                y = 64,
                frames = 4
            },
            attack = {
                x = 256,
                y = 64,
                frames = 3
            },
            skill = {
                x = 448,
                y = 64,
                frames = 3
            },
            ultimate = {
                x = 448,
                y = 64,
                frames = 3
            }
        }
    },
    [18203] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_boss.png",
            cellSize = 64,
            scale = 1.64,
            idleFps = 5,
            ranged = false,
            walk = {
                x = 0,
                y = 128,
                frames = 4
            },
            idle = {
                x = 0,
                y = 128,
                frames = 4
            },
            attack = {
                x = 256,
                y = 128,
                frames = 3
            },
            skill = {
                x = 448,
                y = 128,
                frames = 3
            },
            ultimate = {
                x = 448,
                y = 128,
                frames = 3
            }
        }
    },
    [18204] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_boss.png",
            cellSize = 64,
            scale = 1.66,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 192,
                frames = 4
            },
            idle = {
                x = 0,
                y = 192,
                frames = 4
            },
            attack = {
                x = 256,
                y = 192,
                frames = 3
            },
            skill = {
                x = 448,
                y = 192,
                frames = 3
            },
            ultimate = {
                x = 448,
                y = 192,
                frames = 3
            }
        }
    },
    [18205] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_boss.png",
            cellSize = 64,
            scale = 1.7,
            idleFps = 5,
            ranged = false,
            walk = {
                x = 0,
                y = 256,
                frames = 4
            },
            idle = {
                x = 0,
                y = 256,
                frames = 4
            },
            attack = {
                x = 256,
                y = 256,
                frames = 3
            },
            skill = {
                x = 448,
                y = 256,
                frames = 3
            },
            ultimate = {
                x = 448,
                y = 256,
                frames = 3
            }
        }
    },
    [18206] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_boss.png",
            cellSize = 64,
            scale = 1.64,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 320,
                frames = 4
            },
            idle = {
                x = 0,
                y = 320,
                frames = 4
            },
            attack = {
                x = 256,
                y = 320,
                frames = 3
            },
            skill = {
                x = 448,
                y = 320,
                frames = 3
            },
            ultimate = {
                x = 448,
                y = 320,
                frames = 3
            }
        }
    },
    [18301] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_weekly.png",
            cellSize = 64,
            scale = 1.72,
            idleFps = 5,
            ranged = false,
            walk = {
                x = 0,
                y = 0,
                frames = 4
            },
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            attack = {
                x = 256,
                y = 0,
                frames = 3
            },
            skill = {
                x = 448,
                y = 0,
                frames = 3
            },
            ultimate = {
                x = 448,
                y = 0,
                frames = 3
            }
        }
    },
    [18302] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_weekly.png",
            cellSize = 64,
            scale = 1.74,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 64,
                frames = 4
            },
            idle = {
                x = 0,
                y = 64,
                frames = 4
            },
            attack = {
                x = 256,
                y = 64,
                frames = 3
            },
            skill = {
                x = 448,
                y = 64,
                frames = 3
            },
            ultimate = {
                x = 448,
                y = 64,
                frames = 3
            }
        }
    },
    [18311] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_weekly.png",
            cellSize = 64,
            scale = 1.18,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 128,
                frames = 4
            },
            idle = {
                x = 0,
                y = 128,
                frames = 4
            },
            attack = {
                x = 256,
                y = 128,
                frames = 3
            },
            skill = {
                x = 448,
                y = 128,
                frames = 3
            }
        }
    },
    [18312] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "enemy_weekly.png",
            cellSize = 64,
            scale = 1.18,
            idleFps = 6,
            ranged = true,
            walk = {
                x = 0,
                y = 192,
                frames = 4
            },
            idle = {
                x = 0,
                y = 192,
                frames = 4
            },
            attack = {
                x = 256,
                y = 192,
                frames = 3
            },
            skill = {
                x = 448,
                y = 192,
                frames = 3
            }
        }
    },
    [18401] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_monsters.png",
            cellSize = 32,
            scale = 1.1,
            idleFps = 6,
            ranged = false,
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            walk = {
                x = 128,
                y = 0,
                frames = 3
            },
            attack = {
                x = 224,
                y = 0,
                frames = 2
            },
            skill = {
                x = 288,
                y = 0,
                frames = 2
            },
            ultimate = {
                x = 352,
                y = 0,
                frames = 2
            }
        }
    },
    [18402] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_monsters.png",
            cellSize = 32,
            scale = 0.85,
            idleFps = 7,
            ranged = false,
            idle = {
                x = 0,
                y = 32,
                frames = 4
            },
            walk = {
                x = 128,
                y = 32,
                frames = 3
            },
            attack = {
                x = 224,
                y = 32,
                frames = 2
            },
            skill = {
                x = 288,
                y = 32,
                frames = 2
            },
            ultimate = {
                x = 352,
                y = 32,
                frames = 2
            }
        }
    },
    [18403] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_monsters.png",
            cellSize = 32,
            scale = 1.24,
            idleFps = 5,
            ranged = false,
            idle = {
                x = 0,
                y = 64,
                frames = 4
            },
            walk = {
                x = 128,
                y = 64,
                frames = 3
            },
            attack = {
                x = 224,
                y = 64,
                frames = 2
            },
            skill = {
                x = 288,
                y = 64,
                frames = 2
            },
            ultimate = {
                x = 352,
                y = 64,
                frames = 2
            }
        }
    },
    [18404] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_monsters.png",
            cellSize = 32,
            scale = 1.08,
            idleFps = 6,
            ranged = true,
            idle = {
                x = 0,
                y = 96,
                frames = 4
            },
            walk = {
                x = 128,
                y = 96,
                frames = 3
            },
            attack = {
                x = 224,
                y = 96,
                frames = 2
            },
            skill = {
                x = 288,
                y = 96,
                frames = 2
            },
            ultimate = {
                x = 352,
                y = 96,
                frames = 2
            }
        }
    },
    [18405] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_monsters.png",
            cellSize = 32,
            scale = 1.12,
            idleFps = 6,
            ranged = true,
            idle = {
                x = 0,
                y = 128,
                frames = 4
            },
            walk = {
                x = 128,
                y = 128,
                frames = 3
            },
            attack = {
                x = 224,
                y = 128,
                frames = 2
            },
            skill = {
                x = 288,
                y = 128,
                frames = 2
            },
            ultimate = {
                x = 352,
                y = 128,
                frames = 2
            }
        }
    },
    [18406] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_monsters.png",
            cellSize = 32,
            scale = 1.08,
            idleFps = 7,
            ranged = false,
            idle = {
                x = 0,
                y = 160,
                frames = 4
            },
            walk = {
                x = 128,
                y = 160,
                frames = 3
            },
            attack = {
                x = 224,
                y = 160,
                frames = 2
            },
            skill = {
                x = 288,
                y = 160,
                frames = 2
            },
            ultimate = {
                x = 352,
                y = 160,
                frames = 2
            }
        }
    },
    [18407] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_monsters.png",
            cellSize = 32,
            scale = 1.15,
            idleFps = 6,
            ranged = true,
            idle = {
                x = 0,
                y = 192,
                frames = 4
            },
            walk = {
                x = 128,
                y = 192,
                frames = 3
            },
            attack = {
                x = 224,
                y = 192,
                frames = 2
            },
            skill = {
                x = 288,
                y = 192,
                frames = 2
            },
            ultimate = {
                x = 352,
                y = 192,
                frames = 2
            }
        }
    },
    [18408] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_monsters.png",
            cellSize = 32,
            scale = 1.08,
            idleFps = 7,
            ranged = false,
            idle = {
                x = 0,
                y = 224,
                frames = 4
            },
            walk = {
                x = 128,
                y = 224,
                frames = 3
            },
            attack = {
                x = 224,
                y = 224,
                frames = 2
            },
            skill = {
                x = 288,
                y = 224,
                frames = 2
            },
            ultimate = {
                x = 352,
                y = 224,
                frames = 2
            }
        }
    },
    [18409] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_monsters.png",
            cellSize = 32,
            scale = 1.18,
            idleFps = 6,
            ranged = false,
            idle = {
                x = 0,
                y = 256,
                frames = 4
            },
            walk = {
                x = 128,
                y = 256,
                frames = 3
            },
            attack = {
                x = 224,
                y = 256,
                frames = 2
            },
            skill = {
                x = 288,
                y = 256,
                frames = 2
            },
            ultimate = {
                x = 352,
                y = 256,
                frames = 2
            }
        }
    },
    [18410] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_frost_golem.png",
            cellSize = 64,
            scale = 1.65,
            idleFps = 5,
            ranged = false,
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            walk = {
                x = 0,
                y = 0,
                frames = 4
            },
            attack = {
                x = 256,
                y = 0,
                frames = 2
            },
            run = {
                x = 384,
                y = 0,
                frames = 2
            },
            jump = {
                x = 512,
                y = 0,
                frames = 1
            },
            skill = {
                x = 576,
                y = 0,
                frames = 5
            },
            ultimate = {
                x = 576,
                y = 0,
                frames = 5
            }
        }
    },
    [18411] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_cinder_archon.png",
            cellSize = 64,
            scale = 1.65,
            idleFps = 5,
            ranged = true,
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            walk = {
                x = 0,
                y = 0,
                frames = 4
            },
            attack = {
                x = 256,
                y = 0,
                frames = 2
            },
            run = {
                x = 384,
                y = 0,
                frames = 2
            },
            jump = {
                x = 512,
                y = 0,
                frames = 1
            },
            skill = {
                x = 576,
                y = 0,
                frames = 5
            },
            ultimate = {
                x = 576,
                y = 0,
                frames = 5
            }
        }
    },
    [18412] = {
        x = 0,
        y = 0,
        flying = true,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_volt_weaver.png",
            cellSize = 64,
            scale = 1.65,
            idleFps = 5,
            ranged = true,
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            walk = {
                x = 0,
                y = 0,
                frames = 4
            },
            attack = {
                x = 256,
                y = 0,
                frames = 2
            },
            run = {
                x = 384,
                y = 0,
                frames = 2
            },
            jump = {
                x = 512,
                y = 0,
                frames = 1
            },
            skill = {
                x = 576,
                y = 0,
                frames = 5
            },
            ultimate = {
                x = 576,
                y = 0,
                frames = 5
            }
        }
    },
    [18413] = {
        x = 0,
        y = 0,
        flying = false,
        leash = false,
        chew = false,
        big = {
            sheet = "dungeon_briar_warden.png",
            cellSize = 64,
            scale = 1.65,
            idleFps = 5,
            ranged = false,
            idle = {
                x = 0,
                y = 0,
                frames = 4
            },
            walk = {
                x = 0,
                y = 0,
                frames = 4
            },
            attack = {
                x = 256,
                y = 0,
                frames = 2
            },
            run = {
                x = 384,
                y = 0,
                frames = 2
            },
            jump = {
                x = 512,
                y = 0,
                frames = 1
            },
            skill = {
                x = 576,
                y = 0,
                frames = 5
            },
            ultimate = {
                x = 576,
                y = 0,
                frames = 5
            }
        }
    }
};

if script and require(script.Parent.LunaraRelease).Enabled then
    local table_clone_ret = table.clone(v1[17110].big);
    table_clone_ret.sheet = "zzz_lunara.png";
    table_clone_ret.worldScale = 0.56;
    v1[17114] = {
        x = 0,
        y = 0,
        flying = false,
        leash = true,
        chew = false,
        big = table_clone_ret
    };
end;

if script and require(script.Parent.VesperRelease).Enabled then
    local table_clone_ret = table.clone(v1[17110].big);
    table_clone_ret.sheet = "zzz_vesper.png";
    table_clone_ret.worldScale = 0.58;
    table_clone_ret.scale = 1;
    table_clone_ret.idleFps = 9;
    table_clone_ret.paw = nil;
    v1[17116] = {
        x = 0,
        y = 0,
        flying = true,
        leash = true,
        chew = false,
        big = table_clone_ret
    };
end;

if script and require(script.Parent.FireflyRelease).Enabled then
    local v2 = {
        x = 0,
        y = 0,
        frames = 1
    };
    v1[17112] = {
        x = 0,
        y = 0,
        flying = true,
        leash = true,
        chew = false,
        big = {
            sheet = "pollux_dragon_icon.png",
            cellSize = 32,
            scale = 1.32,
            worldScale = 0.54,
            idle = v2,
            walk = v2,
            attack = v2,
            skill = v2,
            ultimate = v2
        }
    };
end;

for i, v in PetSheets do
    if not v1[i] then
        v1[i] = {
            x = 0,
            y = 0,
            chew = false,
            flying = v.flying,
            leash = v.leash,
            sheet = v
        };
    end;
end;

local success, result = pcall(function() -- Line: 644
    return require(script.Parent.ItemAtlas);
end);

if success and typeof(result) == "table" then
    for i, v in pairs(v1) do
        local v3 = result[i];

        if v3 and (v3.visualEffect == 38 and v3.baseColor) then
            v.tint = v3.baseColor;
        end;
    end;
end;

return v1;