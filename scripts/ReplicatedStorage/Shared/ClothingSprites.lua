-- Decompiled with Potassium's decompiler.

local u1 = {
    LEGACY_SHEET = "particles.png",
    LEGACY_CELL = 32,
    LEGACY_SCALE = { 1.4, 1.6 },
    LEGACY_ALPHA = 0.5019607843137255,
    LEGACY_LIFT = 24,
    LEGACY_PULSE_MS = 100
};
local u2 = {
    [2722] = {
        col = 7,
        row = 7
    },
    [3114] = {
        col = 9,
        row = 8
    },
    [4970] = {
        col = 4,
        row = 12
    },
    [4972] = {
        col = 6,
        row = 12
    }
};
u1.GHOST_PIRATE_HEAD = 12228;
u1.GHOST_PIRATE_SCIMITAR = 12230;
u1.GHOST_PIRATE_CHARM = 15502;
u1.FLOATING_THRONE = 14048;
u1.AURA_ANTLERS = 11466;
u1.WOLF_SPIRIT = 3134;
u1.BEAR_SPIRIT = 6004;
u1.TIGER_SPIRIT = 7304;
u1.EAGLE_SPIRIT = 7910;
u1.MATRIX_AURA = 10332;
u1.DRACONIC_SOUL_AURA = 10576;
u1.PHOENIX_ARMOR = 11008;
u1.ULTRAVIOLET_AURA = 11050;
u1.HEALING_TOME = 8954;
local u3 = {
    [3134] = {
        slot = "Back",
        kind = "wolfSpirit"
    },
    [6004] = {
        slot = "Back",
        kind = "bearSpirit"
    },
    [7304] = {
        slot = "Back",
        kind = "tigerSpirit"
    },
    [7910] = {
        slot = "Back",
        kind = "eagleSpirit"
    },
    [8954] = {
        slot = "Chest",
        kind = "healingTome"
    },
    [10332] = {
        slot = "Back",
        kind = "matrixAura"
    },
    [10576] = {
        slot = "Chest",
        kind = "draconicSoulAura"
    },
    [11008] = {
        slot = "Shirt",
        kind = "phoenixArmor"
    },
    [11050] = {
        slot = "Back",
        kind = "ultravioletAura"
    },
    [11466] = {
        slot = "Hat",
        kind = "auraAntlers"
    },
    [12228] = {
        slot = "FaceItem",
        kind = "ghostPirateHead"
    },
    [15502] = {
        slot = "Chest",
        kind = "ghostPirateCharm"
    },
    [14048] = {
        slot = "Feet",
        kind = "floatingThrone"
    }
};
local u4 = { "walk", "jump", "fall", "punch" };
u1.SET_LOOKS = table.freeze({ {
        name = "Armored WinterBot",
        idle = "800|0:1,0,0,64,64,16,0,0.5,0.5,0,1,1,0,1,0|200:1,64,0,64,64,16,0,0.5,0.5,0,1,1,0,1,0|400:1,128,0,64,64,16,0,0.5,0.5,0,1,1,0,1,0|600:1,192,0,64,64,16,0,0.5,0.5,0,1,1,0,1,0",
        walk = "1320|0:1,0,64,64,64,16,0,0.5,0.5,0,1,1,0,1,0|198:1,64,64,64,64,16,0,0.5,0.5,0,1,1,0,1,0|396:1,128,64,64,64,16,0,0.5,0.5,0,1,1,0,1,0|594:1,192,64,64,64,16,0,0.5,0.5,0,1,1,0,1,0|792:1,0,128,64,64,16,0,0.5,0.5,0,1,1,0,1,0|990:1,64,128,64,64,16,0,0.5,0.5,0,1,1,0,1,0|1188:1,128,128,64,64,16,0,0.5,0.5,0,1,1,0,1,0",
        jump = "700|0:1,128,192,64,64,16,0,0.5,0.5,0,1,1,0,1,0",
        fall = "700|0:1,192,192,64,64,16,0,0.5,0.5,0,1,1,0,1,0",
        punch = "600|0:1,0,192,64,64,16,0,0.5,0.5,0,1,1,0,1,0|198:1,64,192,64,64,16,0,0.5,0.5,0,1,1,0,1,0|231:1,64,0,64,64,16,0,0.5,0.5,0,1,1,0,1,0|396:1,128,0,64,64,16,0,0.5,0.5,0,1,1,0,1,0|594:1,192,0,64,64,16,0,0.5,0.5,0,1,1,0,1,0",
        slots = {
            Back = 9172,
            Feet = 9174,
            Hand = 9176,
            Shirt = 9178,
            Pants = 9180
        },
        atlases = { "wf_tbo.png" }
    } });
u1.SET_LOOK_PUNCH = 0.6;
local u5 = {};
local u6 = nil;
local u7 = {};

local function rawData() -- Line: 119
    -- upvalues: u6 (ref)
    local v8 = u6;

    if v8 then
        return v8;
    end;

    local v9 = {};

    for _, v in { "ClothingSpritesData", "ClothingSpritesMounts" } do
        local v10 = v;
        local v11 = 1;

        while true do
            local v12 = script.Parent:FindFirstChild(v10 .. v11);

            if not v12 then
                break;
            end;

            for i, v2 in require(v12) do
                v9[i] = v2;
            end;

            v11 = v11 + 1;
        end;
    end;

    u6 = v9;

    return v9;
end;

local function decodeSprite(p13: string, p14: table) -- Line: 138
    local string_split_ret = string.split(p13, ",");
    local v15 = p14[tonumber(string_split_ret[1]) or 0];

    if not v15 then
        return nil;
    end;

    local function n(p16: number, p17: number) -- Line: 142
        -- upvalues: string_split_ret (copy)
        return tonumber(string_split_ret[p16]) or p17;
    end;

    local v18 = tonumber(string_split_ret[15]) or 0;
    local v19 = string_split_ret[18];
    local v20 = {
        sheet = v15,
        sx = tonumber(string_split_ret[2]) or 0,
        sy = tonumber(string_split_ret[3]) or 0,
        sw = tonumber(string_split_ret[4]) or 32,
        sh = tonumber(string_split_ret[5]) or 32,
        x = tonumber(string_split_ret[6]) or 0,
        y = tonumber(string_split_ret[7]) or 0,
        ax = tonumber(string_split_ret[8]) or 0.5,
        ay = tonumber(string_split_ret[9]) or 0.5,
        u = tonumber(string_split_ret[10]) or 10,
        kx = tonumber(string_split_ret[11]) or 1,
        ky = tonumber(string_split_ret[12]) or 1,
        r = tonumber(string_split_ret[13]) or 0,
        o = tonumber(string_split_ret[14]) or 1,
        flipX = bit32.btest(v18, 1),
        flipY = bit32.btest(v18, 2),
        smooth = bit32.btest(v18, 8),
        rpx = tonumber(string_split_ret[16]) or 0,
        rpy = tonumber(string_split_ret[17]) or 0
    };
    local v21;

    if v19 and #v19 == 6 then
        v21 = Color3.fromHex(v19);
    else
        v21 = nil;
    end;

    v20.tint = v21;
    v20.skin = bit32.btest(v18, 16);

    return v20;
end;

local function decodeTimeline(p22: string?, p23: table) -- Line: 162
    -- upvalues: decodeSprite (copy)
    if not p22 then
        return nil;
    end;

    local string_split_ret = string.split(p22, "|");
    local v24 = tonumber(string_split_ret[1]) or 50;
    local v25 = {};
    local v26 = {};

    for i = 2, #string_split_ret do
        local string_match_ret, v27 = string.match(string_split_ret[i], "^(%d+):(.*)$");
        local v28;

        if string_match_ret then
            local v29 = {};

            if v27 and v27 ~= "" then
                v28 = i;

                for _, v in string.split(v27, ";") do
                    local v30 = decodeSprite(v, p23);

                    if v30 then
                        table.insert(v29, v30);
                    end;
                end;
            else
                v28 = i;
            end;

            local v31 = tonumber(string_match_ret);
            table.insert(v25, v31);
            table.insert(v26, v29);
        else
            v28 = i;
        end;
    end;

    return #v26 ~= 0 and {
        period = math.max(v24, 1),
        times = v25,
        frames = v26
    } or nil;
end;

local function scarfLoop(p32: number, p33: number, p34: number, p35: number, p36: number, p37: number, p38: number) -- Line: 187
    local v39 = {
        period = p35 * 100,
        times = {},
        frames = {}
    };

    local function cell(p40: string, p41: number, p42: number, p43: number, p44: number, p45: number, p46: number) -- Line: 189
        return {
            ax = 0.5,
            ay = 0.5,
            kx = 1,
            ky = 1,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            sheet = p40,
            sx = p41 * p43,
            sy = p42 * p43,
            sw = p43,
            sh = p43,
            x = p44,
            y = p45,
            u = p46
        };
    end;

    for i = 0, p35 - 1 do
        v39.times[i + 1] = i * 100;
        v39.frames[i + 1] = { cell("particles_large8.png", p33 + i, p32, 64, 16, p36, 0), (cell("particles10.png", p34 + i, 31, 32, p37, p36 + p38, 12)) };
        local _ = i;
    end;

    return v39;
end;

function u1.Ids() -- Line: 209
    -- upvalues: u2 (copy), u3 (copy), rawData (copy)
    local v47 = { 13024 };

    for i in u2 do
        table.insert(v47, i);
    end;

    for i in u3 do
        table.insert(v47, i);
    end;

    for i in rawData() do
        table.insert(v47, i);
    end;

    return v47;
end;

function u1.Get(p48: number?) -- Line: 218
    -- upvalues: u7 (copy), u2 (copy), u3 (copy), scarfLoop (copy), rawData (copy), decodeTimeline (copy), u4 (copy)
    if not p48 or p48 <= 0 then
        return nil;
    end;

    local v49 = u7[p48];

    if v49 ~= nil then
        return v49 or nil;
    end;

    local v50 = nil;
    local v51 = u2[p48];
    local v52 = u3[p48];

    if p48 == 13024 then
        v50 = {
            slot = "Chest",
            timeline = scarfLoop(10, 0, 0, 15, 0, 0, 16),
            states = {
                walk = scarfLoop(11, 0, 15, 7, 18, -16, 0),
                jump = scarfLoop(11, 7, 22, 2, 16, 0, 16),
                fall = scarfLoop(11, 9, 24, 2, 8, 0, -16)
            }
        };
    elseif v51 then
        v50 = {
            slot = "Back",
            states = {},
            legacy = v51
        };
    elseif v52 then
        v50 = {
            slot = v52.slot,
            states = {},
            dynamic = v52.kind
        };
    else
        local v53 = rawData()[p48];
        local v54;

        if v53 then
            v54 = decodeTimeline(v53.idle, v53.atlases);
        else
            v54 = v53;
        end;

        if v53 and v54 then
            local v55 = {};

            for _, v in u4 do
                v55[v] = decodeTimeline(v53[v], v53.atlases);
            end;

            v50 = {
                slot = v53.slot,
                timeline = v54,
                states = v55
            };
        end;
    end;

    u7[p48] = v50 or false;

    return v50;
end;

function u1.SetLook(p56: number) -- Line: 255
    -- upvalues: u5 (copy), u1 (copy), decodeTimeline (copy), u4 (copy)
    local v57 = u5[p56];

    if v57 ~= nil then
        return v57 or nil;
    end;

    local v58 = u1.SET_LOOKS[p56];
    local v59;

    if v58 then
        v59 = decodeTimeline(v58.idle, v58.atlases);
    else
        v59 = v58;
    end;

    local v60;

    if v58 and v59 then
        local v61 = {};

        for _, v in u4 do
            v61[v] = decodeTimeline(v58[v], v58.atlases);
        end;

        v60 = {
            slot = "Back",
            timeline = v59,
            states = v61
        };
    else
        v60 = nil;
    end;

    u5[p56] = v60 or false;

    return v60;
end;

function u1.TimelineFor(p62: table, p63: string) -- Line: 274
    local states = p62.states;

    if p63 == "Punch" then
        return states.punch or p62.timeline;
    end;

    if p63 == "Walk" then
        return states.walk or p62.timeline;
    end;

    if p63 == "Jump" then
        return states.jump or p62.timeline;
    end;

    if p63 == "Fall" then
        return states.fall or (states.jump or p62.timeline);
    end;

    return p62.timeline;
end;

function u1.FrameIndex(p64: table, p65: number) -- Line: 284
    local v66 = p65 * 1000 % p64.period;
    local times = p64.times;
    local v67 = 1;

    for i = 2, #times do
        if v66 < times[i] then
            break;
        end;

        v67 = i;
        local v68 = v67;
        local v69 = v67;
        v67 = v68;
        v69 = v68;
    end;

    return v67;
end;

function u1.LegacyFrame(p70: number, p71: userdata) -- Line: 296
    -- upvalues: u1 (copy)
    local LEGACY_PULSE_MS = u1.LEGACY_PULSE_MS;
    local math_sin_ret = math.sin(p70 * 1000 % LEGACY_PULSE_MS / LEGACY_PULSE_MS * 2 * 3.141592653589793);
    local v72 = u1.LEGACY_SCALE[1];
    local v73 = u1.LEGACY_SCALE[2];

    return math_sin_ret > 0 and 1 or 0, p71:NextNumber(v72, v73), p71:NextNumber(v72, v73);
end;

function u1.GhostPirateHeadSprites(p74: number, p75: boolean, p76: boolean, p77: boolean, p78) -- Line: 308
    local v79 = {
        {
            sheet = "particles_large5.png",
            sy = 832,
            sw = 64,
            sh = 64,
            x = 16,
            y = 32,
            ax = 0.5,
            ay = 1,
            u = 10,
            kx = 1,
            ky = 1,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            sx = ((p76 and 0 or math.floor(p74 * 1000 / 100) % 5) + 7) * 64,
            tint = p78
        }
    };

    if p75 and not p76 then
        table.insert(v79, {
            sheet = "particles9.png",
            sx = 608,
            sy = 800,
            sw = 32,
            sh = 32,
            x = 16,
            y = 16,
            ax = 0.5,
            ay = 1,
            u = 10,
            kx = 1,
            ky = 1,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            tint = p78
        });

        return v79;
    end;

    if not (p77 or p76) then
        local v80 = p74 * 1000 % 4000 / 4000;
        local v81;

        if v80 < 0.3 then
            v81 = 1;
        elseif v80 < 0.5 then
            v81 = (0.5 - v80) / 0.2;
        else
            v81 = v80 < 0.7 and 0 or (v80 - 0.7) / 0.3;
        end;

        if v81 > 0.01 then
            table.insert(v79, {
                sheet = "particles9.png",
                sx = 608,
                sy = 768,
                sw = 32,
                sh = 32,
                x = 16,
                y = 16,
                ax = 0.5,
                ay = 1,
                u = 10,
                kx = 1,
                ky = 1,
                r = 0,
                flipX = false,
                flipY = false,
                smooth = false,
                rpx = 0,
                rpy = 0,
                o = v81,
                tint = p78
            });
        end;
    end;

    return v79;
end;

function u1.GhostPirateCharmSprites(p82: number, p83: number?, p84: boolean, p85) -- Line: 354
    local v86 = {};

    if not p84 then
        local v87;

        if p83 == nil or p83 < 0 then
            v87 = false;
        else
            v87 = p83 < 0.25;
        end;

        local v88 = not v87 and 11 or math.floor(p83 / 0.05) % 4 + 12;
        local v89 = v87 and 1 or math.sin(p82 * 2 * 3.141592653589793 / 3) * 0.05 + 1;
        local v90 = v87 and 1 or math.sin(p82 * 2 * 3.141592653589793 / 2.5) * 0.05 + 1;
        table.insert(v86, {
            sheet = "particles_large15.png",
            sy = 384,
            sw = 64,
            sh = 64,
            x = 0,
            y = -14,
            ax = 0.5,
            ay = 0.5,
            u = 0,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            sx = v88 * 64,
            kx = v89,
            ky = v90,
            tint = p85
        });
    end;

    table.insert(v86, {
        sheet = "player_cosmetics3.png",
        sx = 704,
        sy = 928,
        sw = 32,
        sh = 32,
        x = 16,
        y = 32,
        ax = 0.5,
        ay = 1,
        u = 10,
        kx = 1,
        ky = 1,
        r = 0,
        o = 1,
        flipX = false,
        flipY = false,
        smooth = false,
        rpx = 0,
        rpy = 0,
        tint = p85
    });

    return v86;
end;

function u1.FloatingThroneSprites(p91: boolean, p92, p93: number, p94) -- Line: 384
    return {
        {
            sheet = "player_feet_large1.png",
            sx = 128,
            sy = 256,
            sw = 64,
            sh = 64,
            x = -15.9,
            y = 7,
            ax = 0.5,
            ay = 0.5,
            u = 0,
            kx = 1,
            ky = 1,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            tint = p94
        },
        {
            sheet = "player_feet_large1.png",
            sx = 128,
            sy = 320,
            sw = 64,
            sh = 64,
            x = 47.9,
            y = 7,
            ax = 0.5,
            ay = 0.5,
            u = 0,
            kx = 1,
            ky = 1,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            tint = p94
        },
        {
            sheet = "player_sit.png",
            sx = 32,
            sy = 0,
            sw = 32,
            sh = 32,
            x = 16,
            y = 41,
            ax = 0.5,
            ay = 1,
            u = 10.5,
            kx = 1,
            ky = 1,
            r = 0,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            o = 1 - p93,
            tint = p92
        },
        {
            sheet = "particles11.png",
            sy = 224,
            sw = 32,
            sh = 32,
            x = 5,
            y = 39,
            ax = 0.5,
            ay = 0,
            u = 10,
            kx = 0.85,
            ky = 0.85,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            sx = p91 and 864 or 800,
            tint = p94
        },
        {
            sheet = "particles11.png",
            sy = 224,
            sw = 32,
            sh = 32,
            x = 27,
            y = 39,
            ax = 0.5,
            ay = 0,
            u = 10,
            kx = 0.85,
            ky = 0.85,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            sx = p91 and 832 or 768,
            tint = p94
        }
    };
end;

function u1.AuraAntlersSprites(p95: number, p96) -- Line: 433
    local v97 = {
        {
            sheet = "particles_large4.png",
            sx = 832,
            sy = 512,
            sw = 64,
            sh = 64,
            x = 16,
            y = 32,
            ax = 0.5,
            ay = 1,
            u = 10,
            kx = 1,
            ky = 1,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            tint = p96
        }
    };

    if p95 > 0.01 then
        local v98 = {
            sheet = "particles_large4.png",
            sx = 896,
            sy = 512,
            sw = 64,
            sh = 64,
            x = 16,
            y = 32,
            ax = 0.5,
            ay = 1,
            u = 10,
            kx = 1,
            ky = 1,
            r = 0,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            o = math.clamp(p95, 0, 1),
            tint = p96
        };
        table.insert(v97, v98);
    end;

    return v97;
end;

local u99 = {
    wolfSpirit = {
        sheet = "player_back2.png",
        col = 7,
        row = 1,
        y = -2
    },
    bearSpirit = {
        sheet = "player_back2.png",
        col = 0,
        row = 6,
        y = 1
    },
    tigerSpirit = {
        sheet = "player_back3.png",
        col = 4,
        row = 2,
        y = -2
    },
    eagleSpirit = {
        sheet = "player_cosmetics1.png",
        col = 25,
        row = 3,
        y = -2
    }
};

function u1.IsAnimalSpirit(p100: string?) -- Line: 467
    -- upvalues: u99 (copy)
    local v101;

    if p100 == nil then
        v101 = false;
    else
        v101 = u99[p100] ~= nil;
    end;

    return v101;
end;

local function sinPulseMs(p102: number, p103: number) -- Line: 471
    return math.sin(p102 * 1000 % p103 / p103 * 2 * 3.141592653589793);
end;

function u1.SpiritSprite(p104: string, p105: number, p106: number, p107) -- Line: 475
    -- upvalues: u99 (copy)
    local v108 = u99[p104];

    if not v108 then
        return nil;
    end;

    local v109 = math.abs(p106) / 2000;
    local math_min_ret = math.min(0.5, v109);
    local v110 = math.sin(p105 * 1000 % 3000 / 3000 * 2 * 3.141592653589793) * 0.05 + 1.3 - math_min_ret;
    local v111 = math.sin(p105 * 1000 % 2500 / 2500 * 2 * 3.141592653589793) * 0.05 + 1.3 + math_min_ret;
    local v112 = math.sin(p105 * 1000 % 7000 / 7000 * 2 * 3.141592653589793) * 20;
    local v113 = math.floor(v112) + 235;
    local v114 = math.clamp(v113, 0, 255) / 255;
    local v115 = math.sin(p105 * 1000 % 5000 / 5000 * 2 * 3.141592653589793) * 20;
    local v116 = math.floor(v115) + 235;
    local v117 = math.clamp(v116, 0, 255) / 255;
    local v118 = math.sin(p105 * 1000 % 4000 / 4000 * 2 * 3.141592653589793) * 30;
    local v119 = (math.floor(v118) + 140) / 255;
    local math_clamp_ret = math.clamp(v119, 0, 1);
    local v120;

    if p107 then
        v120 = Color3.new(p107.R, v114 * p107.G, v117 * p107.B);
    else
        v120 = Color3.new(1, v114, v117);
    end;

    return {
        sw = 32,
        sh = 32,
        x = 16,
        ax = 0.5,
        ay = 0.5,
        u = 12,
        r = 0,
        flipX = false,
        flipY = false,
        smooth = false,
        rpx = 0,
        rpy = 0,
        sheet = v108.sheet,
        sx = v108.col * 32,
        sy = v108.row * 32,
        y = v108.y,
        kx = v110,
        ky = v111,
        o = math_clamp_ret,
        tint = v120
    };
end;

function u1.NewMatrixAuraState() -- Line: 509
    return {
        at = 0,
        frontNext = 0,
        backNext = 0,
        particles = {}
    };
end;

function u1.StepMatrixAura(p121: table, p122: number, p123: userdata, p124: boolean) -- Line: 516
    local particles = p121.particles;
    local v125 = 1;
    local v126 = 0;
    local v127 = 0;

    for i = 1, #particles do
        local v128 = particles[i];
        v128.age = v128.age + p122;
        v128.y = v128.y + p122 * 5;
        local v129;

        if v128.age < 1.8 then
            particles[v125] = v128;
            v125 = v125 + 1;

            if v128.front then
                v126 = v126 + 1;
                v129 = i;
            else
                v127 = v127 + 1;
                v129 = i;
            end;
        else
            v129 = i;
        end;
    end;

    for i = v125, #particles do
        particles[i] = nil;
        local _ = i;
    end;

    if p124 then
        p121.frontNext = p121.frontNext - p122;
        local v130 = 0;

        while p121.frontNext <= 0 and v130 < 4 do
            v130 = v130 + 1;
            p121.frontNext = p121.frontNext + p123:NextNumber(0.5, 1);

            if v126 < 5 then
                v126 = v126 + 1;
                local v131 = {
                    front = true,
                    age = 0,
                    x = 16 + p123:NextNumber(-22, 22),
                    y = 32 + p123:NextNumber(-28, -20)
                };
                table.insert(particles, v131);
            end;
        end;

        p121.backNext = p121.backNext - p122;
        local v132 = 0;

        while p121.backNext <= 0 and v132 < 4 do
            v132 = v132 + 1;
            p121.backNext = p121.backNext + p123:NextNumber(0.5, 1);

            if v127 < 5 then
                v127 = v127 + 1;
                local v133 = {
                    front = false,
                    age = 0,
                    x = 16 + p123:NextNumber(-24, 24),
                    y = 32 + p123:NextNumber(-28, -20)
                };
                table.insert(particles, v133);
            end;
        end;
    end;

    local v134 = { {
            sheet = "particles3.png",
            sx = 448,
            sy = 0,
            sw = 64,
            sh = 64,
            x = 16,
            y = 14,
            ax = 0.5,
            ay = 0.5,
            u = 0,
            kx = 1,
            ky = 1,
            r = 0,
            o = 0.8823529411764706,
            flipX = false,
            flipY = false,
            smooth = true,
            rpx = 0,
            rpy = 0,
            tint = nil
        } };

    for _, v in particles do
        local math_clamp_ret = math.clamp(v.age / 1.8, 0, 1);
        local math_floor_ret = math.floor(v.age / 0.2);
        local math_min_ret = math.min(8, math_floor_ret);
        local v135, v136, v137, v138;

        if v.front then
            if math_clamp_ret < 0.5 then
                v135 = math_clamp_ret / 0.5 * 0.7 + 0.3;
            else
                v135 = math_clamp_ret <= 0.8 and 1 or (1 - math_clamp_ret) / 0.2;
            end;

            v136 = (math_min_ret + 7) * 32;
            v137 = 128;
            v138 = 12;
        else
            if math_clamp_ret < 0.5 then
                v135 = math_clamp_ret / 0.5 * 0.5 + 0.1;
            else
                v135 = math_clamp_ret <= 0.9 and 0.6 or (1 - math_clamp_ret) / 0.1 * 0.6;
            end;

            v136 = math_min_ret * 32;
            v137 = 160;
            v138 = 1;
        end;

        local v139 = {
            sheet = "particles6.png",
            sw = 32,
            sh = 32,
            ax = 0.5,
            ay = 0.5,
            kx = 1,
            ky = 1,
            r = 0,
            flipX = false,
            flipY = false,
            smooth = true,
            rpx = 0,
            rpy = 0,
            tint = nil,
            sx = v136,
            sy = v137,
            x = v.x,
            y = v.y,
            u = v138,
            o = math.clamp(v135, 0, 1)
        };
        table.insert(v134, v139);
    end;

    return v134;
end;

function u1.PhoenixArmorSprites(p140: number, p141: number, p142) -- Line: 605
    return {
        {
            sheet = "sf_pnxcaf.png",
            sy = 192,
            sw = 64,
            sh = 64,
            x = 16,
            y = 0,
            ax = 0.5,
            ay = 0.5,
            u = 0,
            kx = 1,
            ky = 1,
            r = 0,
            o = 1,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            sx = math.floor(p140 * 1000 / 100) % 4 * 64,
            flipX = p141 < 0,
            tint = p142
        }
    };
end;

function u1.NewDraconicSoulAuraState() -- Line: 639
    return {
        at = 0,
        flameNext = 0.1,
        emberNext = 0.05,
        silNext = 0,
        dragonStage = 0,
        dragonTime = 0,
        idleAfterPunch = 0,
        flames = { {
                x = 7,
                y = 27,
                age = 0.15,
                sx0 = 0.85,
                sy0 = 1.1,
                alpha0 = 0.65
            }, {
                x = 25,
                y = 25,
                age = 0.35,
                sx0 = 0.8,
                sy0 = 1,
                alpha0 = 0.65
            } },
        embers = { {
                x = 10,
                y = 12,
                vx = 1,
                vy = -38,
                age = 0.45,
                sc = 0.85
            }, {
                x = 23,
                y = 16,
                vx = -2,
                vy = -40,
                age = 0.7,
                sc = 0.9
            } },
        silhouettes = {}
    };
end;

function u1.StepDraconicSoulAura(p143: table, p144: number, p145: userdata, p146: boolean, p147: boolean, p148) -- Line: 665
    if p146 then
        p143.idleAfterPunch = 0;

        if p143.dragonStage == 0 or p143.dragonStage == 3 then
            p143.dragonStage = 1;
            p143.dragonTime = 0;
        else
            p143.dragonTime = p143.dragonTime + p144;

            if p143.dragonStage == 1 and p143.dragonTime >= 0.3 then
                p143.dragonStage = 2;
                p143.dragonTime = 0;
            end;
        end;
    elseif p143.dragonStage ~= 0 then
        p143.dragonTime = p143.dragonTime + p144;

        if p143.dragonStage == 1 and p143.dragonTime >= 0.3 then
            p143.dragonStage = 2;
            p143.dragonTime = 0;
        end;

        if p143.dragonStage == 2 then
            p143.idleAfterPunch = p143.idleAfterPunch + p144;

            if p143.idleAfterPunch >= 0.401 then
                p143.dragonStage = 3;
                p143.dragonTime = 0;
            end;
        elseif p143.dragonStage == 3 and p143.dragonTime >= 0.3 then
            p143.dragonStage = 0;
            p143.dragonTime = 0;
        end;
    end;

    local flames = p143.flames;
    local v149 = 1;

    for i = 1, #flames do
        local v150 = flames[i];
        v150.age = v150.age + p144;
        v150.y = v150.y - p144 * 20;
        local v151;

        if v150.age < 0.75 then
            flames[v149] = v150;
            v149 = v149 + 1;
            v151 = i;
        else
            v151 = i;
        end;
    end;

    for i = v149, #flames do
        flames[i] = nil;
        local _ = i;
    end;

    local embers = p143.embers;
    local v152 = 1;

    for i = 1, #embers do
        local v153 = embers[i];
        v153.age = v153.age + p144;
        v153.x = v153.x + v153.vx * p144;
        v153.y = v153.y + v153.vy * p144;
        local v154;

        if v153.age < 1.3 then
            embers[v152] = v153;
            v152 = v152 + 1;
            v154 = i;
        else
            v154 = i;
        end;
    end;

    for i = v152, #embers do
        embers[i] = nil;
        local _ = i;
    end;

    local silhouettes = p143.silhouettes;
    local v155 = 1;

    for i = 1, #silhouettes do
        local v156 = silhouettes[i];
        v156.age = v156.age + p144;
        local v157;

        if v156.age < 0.7 then
            silhouettes[v155] = v156;
            v155 = v155 + 1;
            v157 = i;
        else
            v157 = i;
        end;
    end;

    for i = v155, #silhouettes do
        silhouettes[i] = nil;
        local _ = i;
    end;

    if p147 then
        p143.flameNext = p143.flameNext - p144;
        local v158 = 0;

        while p143.flameNext <= 0 and v158 < 4 do
            v158 = v158 + 1;
            p143.flameNext = p143.flameNext + p145:NextNumber(0.15, 0.25);

            if #flames < 5 then
                local v159 = {
                    y = 29,
                    age = 0,
                    x = 16 + p145:NextNumber(-17, 17),
                    sx0 = p145:NextNumber(0.6, 1),
                    sy0 = (p146 and 1.5 or 1) * p145:NextNumber(0.8, 1.4),
                    alpha0 = p146 and 0.9 or 0.6
                };
                table.insert(flames, v159);
            end;
        end;

        p143.emberNext = p143.emberNext - p144;
        local v160 = 0;

        while p143.emberNext <= 0 and v160 < 4 do
            v160 = v160 + 1;
            p143.emberNext = p143.emberNext + 0.08;

            if #embers < 6 then
                local v161 = {
                    age = 0,
                    x = 16 + p145:NextNumber(-16, 16),
                    y = 24 + p145:NextNumber(-16, -8),
                    vx = p145:NextNumber(-4, 4),
                    vy = p145:NextNumber(-48, -32),
                    sc = p145:NextNumber(0.7, 1)
                };
                table.insert(embers, v161);
            end;
        end;

        if p146 then
            p143.silNext = p143.silNext - p144;

            if p143.silNext <= 0 then
                p143.silNext = 0.35;

                if #silhouettes < 3 then
                    table.insert(silhouettes, {
                        age = 0
                    });
                end;
            end;
        else
            p143.silNext = 0;
        end;
    end;

    local v162 = {};

    for _, v in flames do
        local math_clamp_ret = math.clamp(v.age / 0.75, 0, 1);
        local v163 = math_clamp_ret * 0.2 + 1;
        local v164 = {
            sheet = "particles6.png",
            sx = 352,
            sy = 448,
            sw = 32,
            sh = 32,
            ax = 0.5,
            ay = 1,
            u = 0,
            r = 0,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            tint = nil,
            x = v.x,
            y = v.y,
            kx = v.sx0 * v163,
            ky = v.sy0 * v163,
            o = math.clamp(v.alpha0 * (1 - math_clamp_ret), 0, 1)
        };
        table.insert(v162, v164);
    end;

    for _, v in silhouettes do
        local math_clamp_ret = math.clamp(v.age / 0.7, 0, 1);
        local math_min_ret = math.min(1, math_clamp_ret / 0.7);
        local v165 = {
            sheet = "particles3.png",
            sx = 448,
            sy = 384,
            sw = 64,
            sh = 64,
            x = 16,
            y = 16,
            ax = 0.5,
            ay = 0.5,
            u = 1,
            r = 0,
            flipX = false,
            flipY = false,
            smooth = true,
            rpx = 0,
            rpy = 0,
            tint = nil,
            kx = math_min_ret + 1,
            ky = math_min_ret * 0.75 + 1,
            o = math.clamp(math_clamp_ret <= 0.7 and 0.3 or (1 - math_clamp_ret) / 0.3 * 0.3, 0, 1)
        };
        table.insert(v162, v165);
    end;

    table.insert(v162, {
        sheet = "player_cosmetics1.png",
        sx = 608,
        sy = 960,
        sw = 32,
        sh = 32,
        x = 16,
        y = 32,
        ax = 0.5,
        ay = 1,
        u = 10,
        kx = 1,
        ky = 1,
        r = 0,
        o = 1,
        flipX = false,
        flipY = false,
        smooth = false,
        rpx = 0,
        rpy = 0,
        tint = p148
    });

    if p143.dragonStage ~= 0 then
        local v166;

        if p143.dragonStage == 1 then
            local math_floor_ret = math.floor(p143.dragonTime / 0.1);
            v166 = math.min(2, math_floor_ret);
        elseif p143.dragonStage == 2 then
            v166 = math.floor(p143.dragonTime / 0.1) % 3 + 3;
        else
            local v167 = 2 - math.floor(p143.dragonTime / 0.1);
            v166 = math.max(0, v167);
        end;

        table.insert(v162, {
            sheet = "particles6.png",
            sy = 416,
            sw = 32,
            sh = 32,
            x = 24,
            y = 0,
            ax = 0.5,
            ay = 1,
            u = 10,
            kx = 1,
            ky = 1,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            sx = v166 * 32,
            tint = p148
        });
    end;

    for _, v in embers do
        local math_clamp_ret = math.clamp(v.age / 1.3, 0, 1);
        local v168;

        if math_clamp_ret < 0.3 then
            v168 = math_clamp_ret / 0.3;
        else
            v168 = math_clamp_ret <= 0.7 and 1 or (1 - math_clamp_ret) / 0.3;
        end;

        local v169 = {
            sheet = "particles4.png",
            sx = 288,
            sy = 64,
            sw = 32,
            sh = 32,
            ax = 0.5,
            ay = 0.5,
            u = 12,
            r = 0,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            tint = nil,
            x = v.x,
            y = v.y,
            kx = v.sc,
            ky = v.sc,
            o = math.clamp(v168, 0, 1)
        };
        table.insert(v162, v169);
    end;

    return v162;
end;

function u1.NewUltravioletAuraState() -- Line: 881
    return {
        at = 0,
        nebulaNext = 1.3,
        silNext = 1.5,
        lastAirJumpAt = nil,
        nebulas = { {
                age = 0.8,
                life = 2.6,
                rot = 0
            } },
        silhouettes = { {
                age = 0.25,
                col = 5
            } },
        bursts = {},
        streaks = {}
    };
end;

function u1.StepUltravioletAura(p170: table, p171: number, p172: number, p173: userdata, p174: number, p175: boolean) -- Line: 899
    local v176;

    if p170.lastAirJumpAt == nil or p174 <= 0 then
        v176 = false;
    else
        v176 = p174 ~= p170.lastAirJumpAt;
    end;

    p170.lastAirJumpAt = p174;
    local nebulas = p170.nebulas;
    local v177 = 1;

    for i = 1, #nebulas do
        local v178 = nebulas[i];
        v178.age = v178.age + p172;
        local v179;

        if v178.age < v178.life then
            nebulas[v177] = v178;
            v177 = v177 + 1;
            v179 = i;
        else
            v179 = i;
        end;
    end;

    for i = v177, #nebulas do
        nebulas[i] = nil;
        local _ = i;
    end;

    local silhouettes = p170.silhouettes;
    local v180 = 1;

    for i = 1, #silhouettes do
        local v181 = silhouettes[i];
        v181.age = v181.age + p172;
        local v182;

        if v181.age < 1.5 then
            silhouettes[v180] = v181;
            v180 = v180 + 1;
            v182 = i;
        else
            v182 = i;
        end;
    end;

    for i = v180, #silhouettes do
        silhouettes[i] = nil;
        local _ = i;
    end;

    local bursts = p170.bursts;
    local v183 = 1;

    for i = 1, #bursts do
        local v184 = bursts[i];
        v184.age = v184.age + p172;
        local v185;

        if v184.age < 1 then
            bursts[v183] = v184;
            v183 = v183 + 1;
            v185 = i;
        else
            v185 = i;
        end;
    end;

    for i = v183, #bursts do
        bursts[i] = nil;
        local _ = i;
    end;

    local streaks = p170.streaks;
    local v186 = 1;

    for i = 1, #streaks do
        local v187 = streaks[i];
        v187.age = v187.age + p172;
        local v188;

        if v187.age < 0.25 then
            streaks[v186] = v187;
            v186 = v186 + 1;
            v188 = i;
        else
            v188 = i;
        end;
    end;

    for i = v186, #streaks do
        streaks[i] = nil;
        local _ = i;
    end;

    if p175 then
        p170.nebulaNext = p170.nebulaNext - p172;
        local v189 = 0;

        while p170.nebulaNext <= 0 and v189 < 3 do
            v189 = v189 + 1;
            p170.nebulaNext = p170.nebulaNext + 1.3;

            if #nebulas < 4 then
                local v190 = {
                    age = 0,
                    life = p173:NextNumber(2.3, 2.9),
                    rot = p173:NextNumber(0, 360)
                };
                table.insert(nebulas, v190);
            end;
        end;

        p170.silNext = p170.silNext - p172;
        local v191 = 0;

        while p170.silNext <= 0 and v191 < 3 do
            v191 = v191 + 1;
            p170.silNext = p170.silNext + 1.5;

            if #silhouettes < 3 then
                local v192 = {
                    age = 0,
                    col = math.floor(p171 * 1000 / 1500) % 3 + 5
                };
                table.insert(silhouettes, v192);
            end;
        end;

        if v176 then
            table.insert(bursts, {
                age = 0
            });
            table.insert(streaks, {
                age = 0
            });
        end;
    end;

    local v193 = {};

    for _, v in nebulas do
        local math_clamp_ret = math.clamp(v.age / v.life, 0, 1);
        local v194 = math.min(1, math_clamp_ret / 0.7) * 0.45 + 1;
        local v195;

        if math_clamp_ret < 0.3 then
            v195 = math_clamp_ret / 0.3;
        else
            v195 = math_clamp_ret <= 0.7 and 1 or (1 - math_clamp_ret) / 0.3;
        end;

        local v196 = {
            sheet = "particles_large3.png",
            sx = 256,
            sy = 0,
            sw = 64,
            sh = 64,
            x = 16,
            y = 16,
            ax = 0.5,
            ay = 0.5,
            u = 0,
            flipX = false,
            flipY = false,
            smooth = true,
            rpx = 0,
            rpy = 0,
            tint = nil,
            kx = v194,
            ky = v194,
            r = v.rot,
            o = math.clamp(v195, 0, 1)
        };
        table.insert(v193, v196);
    end;

    for _, v in silhouettes do
        local math_clamp_ret = math.clamp(v.age / 1.5, 0, 1);
        local v197 = math.min(1, math_clamp_ret / 0.7) * 0.15 + 1;
        local v198 = {
            sheet = "particles_large3.png",
            sy = 0,
            sw = 64,
            sh = 64,
            x = 16,
            y = 16,
            ax = 0.5,
            ay = 0.5,
            u = 1,
            r = 0,
            flipX = false,
            flipY = false,
            smooth = true,
            rpx = 0,
            rpy = 0,
            tint = nil,
            sx = v.col * 64,
            kx = v197,
            ky = v197,
            o = math.clamp(math_clamp_ret <= 0.7 and 1 or (1 - math_clamp_ret) / 0.3, 0, 1)
        };
        table.insert(v193, v198);
    end;

    for _, v in bursts do
        local math_clamp_ret = math.clamp(v.age / 1, 0, 1);
        local v199 = math_clamp_ret * 0.5 + 1;
        local v200 = {
            sheet = "particles_large3.png",
            sx = 256,
            sy = 64,
            sw = 64,
            sh = 64,
            x = 16,
            y = 16,
            ax = 0.5,
            ay = 0.5,
            u = 12,
            r = 0,
            flipX = false,
            flipY = false,
            smooth = true,
            rpx = 0,
            rpy = 0,
            tint = nil,
            kx = v199,
            ky = v199,
            o = math.clamp(math_clamp_ret <= 0.4 and 1 or (1 - math_clamp_ret) / 0.6, 0, 1)
        };
        table.insert(v193, v200);
    end;

    for _, v in streaks do
        local math_clamp_ret = math.clamp(v.age / 0.25, 0, 1);
        local v201 = {
            sheet = "particles7.png",
            sx = 224,
            sy = 448,
            sw = 32,
            sh = 32,
            x = 16,
            y = -14,
            ax = 0.5,
            ay = 0,
            u = 12,
            kx = 1,
            r = 0,
            flipX = false,
            flipY = false,
            smooth = true,
            rpx = 0,
            rpy = 0,
            tint = nil,
            ky = math_clamp_ret * 4 + 1,
            o = math.clamp(1 - math_clamp_ret, 0, 1)
        };
        table.insert(v193, v201);
    end;

    return v193;
end;

function u1.NewHealingTomeState() -- Line: 1053
    return {
        at = 0,
        nextSpawn = 0.15,
        sparks = { {
                x = 36,
                y = 13,
                age = 0.25,
                col = 9,
                scale0 = 0.75,
                scale1 = 0.4,
                alpha0 = 0.45
            } }
    };
end;

function u1.StepHealingTome(p202: table, p203: number, p204: number, p205: userdata, p206: boolean, p207) -- Line: 1063
    local v208 = 36 - math.sin(p203 * 2 * 3.141592653589793 / 2.8) * 2;
    local v209 = 15 - math.sin(p203 * 2 * 3.141592653589793 / 2) * 4;
    local v210 = math.floor(p203 * 1000 / 400) % 4 + 9;
    local sparks = p202.sparks;
    local v211 = 1;

    for i = 1, #sparks do
        local v212 = sparks[i];
        v212.age = v212.age + p204;
        v212.y = v212.y - p204 * 12;
        local v213;

        if v212.age < 1.5 then
            sparks[v211] = v212;
            v211 = v211 + 1;
            v213 = i;
        else
            v213 = i;
        end;
    end;

    for i = v211, #sparks do
        sparks[i] = nil;
        local _ = i;
    end;

    if p206 then
        p202.nextSpawn = p202.nextSpawn - p204;
        local v214 = 0;

        while p202.nextSpawn <= 0 and v214 < 3 do
            v214 = v214 + 1;
            p202.nextSpawn = p202.nextSpawn + p205:NextNumber(0.1, 0.25);

            if #sparks < 10 then
                local v215 = {
                    age = 0,
                    x = v208 + p205:NextNumber(-8, 8),
                    y = v209 + p205:NextNumber(0, 3),
                    col = p205:NextInteger(9, 10),
                    scale0 = p205:NextNumber(0.6, 1),
                    scale1 = p205:NextNumber(0.3, 0.6),
                    alpha0 = p205:NextNumber(0.28, 0.55)
                };
                table.insert(sparks, v215);
            end;
        end;
    end;

    local v216 = {
        {
            sheet = "player_cosmetics1.png",
            sy = 384,
            sw = 32,
            sh = 32,
            ax = 0.5,
            ay = 0.5,
            u = 12,
            kx = 1,
            ky = 1,
            r = 0,
            o = 1,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            sx = v210 * 32,
            x = v208,
            y = v209,
            tint = p207
        }
    };

    for _, v in sparks do
        local math_clamp_ret = math.clamp(v.age / 1.5, 0, 1);
        local v217 = v.scale0 + (v.scale1 - v.scale0) * math_clamp_ret;
        local v218 = {
            sheet = "particles4.png",
            sy = 128,
            sw = 32,
            sh = 32,
            ax = 0.5,
            ay = 0.5,
            u = 12,
            r = 0,
            flipX = false,
            flipY = false,
            smooth = false,
            rpx = 0,
            rpy = 0,
            tint = nil,
            sx = v.col * 32,
            x = v.x,
            y = v.y,
            kx = v217,
            ky = v217,
            o = math.clamp(v.alpha0 * (1 - math_clamp_ret), 0, 1)
        };
        table.insert(v216, v218);
    end;

    return v216;
end;

return u1;