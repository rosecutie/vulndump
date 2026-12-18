-- Decompiled with Potassium's decompiler.

local EventSchedule = require(script.Parent.EventSchedule);
local u2 = {
    HUB_WORLD = "STARLIGHT",
    HUB_WEATHER = 60,
    SEASON = "2.3",
    SEASON_EPOCH = EventSchedule.UtcMidnight(2026, 12, 1),
    RANK_STORE = "RiftRank_2.3",
    CHAMPIONS_STORE = "RiftChampions_v1",
    CHAMPIONS_KEY = "Champions_2.2",
    CELESTIAL_TOP_N = 100,
    TOP_LIMIT = 100,

    SeasonAt = function(p1: number?) -- Line: 22, Name: SeasonAt
        -- upvalues: EventSchedule (copy)
        return EventSchedule.MonthlySeasonAt(p1, "RiftRank");
    end,

    RANK_BADGES_SHEET = "rift_rank_badges.png",
    UI_ICONS_SHEET = "rift_ui_icons.png",
    UI_ICON_INDEX = table.freeze({
        rift_gate = 1,
        rank_board = 2,
        champion_crown = 3,
        season_trophy = 4,
        team_shrine = 5,
        oracle_book = 6,
        star_rp = 7,
        milestone_chest = 8
    }),
    ATTR_RP = "RiftRP",
    ATTR_RANK = "RiftRank",
    ATTR_TIER = "RiftTier",
    ATTR_EMBLEM = "RiftEmblem",
    ATTR_HUB = "RiftHubVisited",
    ATTR_TITLE = "RiftTitle",
    HUB_SPOTS = table.freeze({
        mainDoor = table.freeze({
            x = -24,
            y = 2
        }),
        teamShrine = table.freeze({
            x = -12,
            y = 3
        }),
        oracle = table.freeze({
            x = -6,
            y = 3
        }),
        riftGate = table.freeze({
            x = 5,
            y = 5
        }),
        rankBoard = table.freeze({
            x = 16,
            y = 3
        }),
        champions = table.freeze({ table.freeze({
                place = 2,
                x = 24,
                y = 4,
                facing = 1,
                scale = 1.05
            }), table.freeze({
                place = 1,
                x = 27,
                y = 5,
                facing = -1,
                scale = 1.18
            }), (table.freeze({
                place = 3,
                x = 30,
                y = 4,
                facing = -1,
                scale = 1.05
            })) })
    }),
    ROOM_WEATHERS = table.freeze({
        astral = 60,
        glacial = 17,
        cinder = 47,
        garden = 60,
        void = 70
    })
};

function u2.RoomWeather(p3) -- Line: 83
    -- upvalues: u2 (copy)
    return typeof(p3) == "string" and u2.ROOM_WEATHERS[p3] or u2.ROOM_WEATHERS.astral;
end;

local Color3_fromRGB_ret = Color3.fromRGB(168, 204, 240);
local Color3_fromRGB_ret2 = Color3.fromRGB(204, 132, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(88, 224, 248);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 184, 92);
local Color3_fromRGB_ret5 = Color3.fromRGB(142, 134, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 224, 118);
u2.RANKS = table.freeze({
    table.freeze({
        id = 1,
        name = "Stardust III",
        tier = 1,
        tierName = "Stardust",
        division = "III",
        minRp = 0,
        emblem = 1,
        color = Color3_fromRGB_ret
    }),
    table.freeze({
        id = 2,
        name = "Stardust II",
        tier = 1,
        tierName = "Stardust",
        division = "II",
        minRp = 150,
        emblem = 1,
        color = Color3_fromRGB_ret
    }),
    table.freeze({
        id = 3,
        name = "Stardust I",
        tier = 1,
        tierName = "Stardust",
        division = "I",
        minRp = 300,
        emblem = 1,
        color = Color3_fromRGB_ret
    }),
    table.freeze({
        id = 4,
        name = "Nebula III",
        tier = 2,
        tierName = "Nebula",
        division = "III",
        minRp = 500,
        emblem = 2,
        color = Color3_fromRGB_ret2
    }),
    table.freeze({
        id = 5,
        name = "Nebula II",
        tier = 2,
        tierName = "Nebula",
        division = "II",
        minRp = 800,
        emblem = 2,
        color = Color3_fromRGB_ret2
    }),
    table.freeze({
        id = 6,
        name = "Nebula I",
        tier = 2,
        tierName = "Nebula",
        division = "I",
        minRp = 1100,
        emblem = 2,
        color = Color3_fromRGB_ret2
    }),
    table.freeze({
        id = 7,
        name = "Pulsar III",
        tier = 3,
        tierName = "Pulsar",
        division = "III",
        minRp = 1500,
        emblem = 3,
        color = Color3_fromRGB_ret3
    }),
    table.freeze({
        id = 8,
        name = "Pulsar II",
        tier = 3,
        tierName = "Pulsar",
        division = "II",
        minRp = 2000,
        emblem = 3,
        color = Color3_fromRGB_ret3
    }),
    table.freeze({
        id = 9,
        name = "Pulsar I",
        tier = 3,
        tierName = "Pulsar",
        division = "I",
        minRp = 2500,
        emblem = 3,
        color = Color3_fromRGB_ret3
    }),
    table.freeze({
        id = 10,
        name = "Nova III",
        tier = 4,
        tierName = "Nova",
        division = "III",
        minRp = 3200,
        emblem = 4,
        color = Color3_fromRGB_ret4
    }),
    table.freeze({
        id = 11,
        name = "Nova II",
        tier = 4,
        tierName = "Nova",
        division = "II",
        minRp = 4000,
        emblem = 4,
        color = Color3_fromRGB_ret4
    }),
    table.freeze({
        id = 12,
        name = "Nova I",
        tier = 4,
        tierName = "Nova",
        division = "I",
        minRp = 4800,
        emblem = 4,
        color = Color3_fromRGB_ret4
    }),
    table.freeze({
        id = 13,
        name = "Quasar III",
        tier = 5,
        tierName = "Quasar",
        division = "III",
        minRp = 6000,
        emblem = 5,
        color = Color3_fromRGB_ret5
    }),
    table.freeze({
        id = 14,
        name = "Quasar II",
        tier = 5,
        tierName = "Quasar",
        division = "II",
        minRp = 7500,
        emblem = 5,
        color = Color3_fromRGB_ret5
    }),
    table.freeze({
        id = 15,
        name = "Quasar I",
        tier = 5,
        tierName = "Quasar",
        division = "I",
        minRp = 9000,
        emblem = 5,
        color = Color3_fromRGB_ret5
    }),
    table.freeze({
        id = 16,
        name = "Celestial",
        tier = 6,
        tierName = "Celestial",
        division = "",
        minRp = 9000,
        emblem = 6,
        color = Color3_fromRGB_ret6,
        topN = u2.CELESTIAL_TOP_N
    })
});
u2.CELESTIAL_RANK = u2.RANKS[16];

function u2.RankOf(p4: number, p5: number?) -- Line: 146
    -- upvalues: u2 (copy)
    local v6;

    if typeof(p4) == "number" and p4 == p4 then
        local math_floor_ret = math.floor(p4);
        v6 = math.max(0, math_floor_ret);
    else
        v6 = 0;
    end;

    local CELESTIAL_RANK = u2.CELESTIAL_RANK;
    local v7 = CELESTIAL_RANK.topN or u2.CELESTIAL_TOP_N;
    local v8;

    if typeof(p5) == "number" and (p5 == p5 and p5 >= 1) then
        v8 = p5 <= v7;
    else
        v8 = false;
    end;

    if CELESTIAL_RANK.minRp <= v6 and v8 then
        return {
            next = nil,
            progress = 1,
            needCelestialTop = false,
            toNext = 0,
            isCelestial = true,
            def = CELESTIAL_RANK,
            rp = v6
        };
    end;

    local v9 = u2.RANKS[1];
    local v10 = u2.RANKS[2];

    for i = #u2.RANKS - 1, 1, -1 do
        local v11 = u2.RANKS[i];

        if v11.minRp <= v6 then
            v10 = u2.RANKS[i + 1];

            if v10 and v10.topN == nil then
                v9 = v11;
            else
                v9 = v11;
                v10 = nil;
            end;

            break;
        end;

        local _ = i;
    end;

    if not v10 then
        return {
            next = nil,
            progress = 1,
            toNext = 0,
            isCelestial = false,
            def = v9,
            rp = v6,
            needCelestialTop = CELESTIAL_RANK.minRp <= v6
        };
    end;

    local math_max_ret = math.max(1, v10.minRp - v9.minRp);

    return {
        needCelestialTop = false,
        isCelestial = false,
        def = v9,
        next = v10,
        progress = math.clamp((v6 - v9.minRp) / math_max_ret, 0, 1),
        rp = v6,
        toNext = math.max(0, v10.minRp - v6)
    };
end;

function u2.RolloverRP(p12: number) -- Line: 203
    return 0;
end;

function u2.BadgeRect(p13: number) -- Line: 208
    local v14;

    if typeof(p13) == "number" and p13 == p13 then
        local math_floor_ret = math.floor(p13);
        v14 = math.clamp(math_floor_ret, 1, 6);
    else
        v14 = 1;
    end;

    return Vector2.new((v14 - 1) * 48, 0), Vector2.new(48, 48);
end;

function u2.IconRect(p15: string) -- Line: 215
    -- upvalues: u2 (copy)
    local v16;

    if typeof(p15) == "string" then
        v16 = u2.UI_ICON_INDEX[p15];
    else
        v16 = nil;
    end;

    local v17 = not v16 and 1 or math.clamp(v16, 1, 8);

    return Vector2.new((v17 - 1) % 4 * 32, (v17 - 1) // 4 * 32), Vector2.new(32, 32);
end;

u2.WORLD_DIFF_RP_MULT = table.freeze({ table.freeze({ 1, 1.35, 1.85, 2.5, 3.4 }), table.freeze({ 1.95, 2.9, 4.2 }) });

function u2.RankPoints(p18: number, p19: number, p20: boolean, p21: number, p22: number, p23: boolean?) -- Line: 231
    -- upvalues: u2 (copy)
    if typeof(p19) ~= "number" or (p19 ~= p19 or p19 <= 0) then
        return 0;
    end;

    if typeof(p18) ~= "number" or (p18 ~= p18 or p18 <= 0) then
        return 0;
    end;

    local v24 = (typeof(p21) ~= "number" or p21 ~= p21) and 1 or math.floor(p21);
    local v25 = (typeof(p22) ~= "number" or p22 ~= p22) and 1 or math.floor(p22);
    local v26 = u2.WORLD_DIFF_RP_MULT[v24] or u2.WORLD_DIFF_RP_MULT[1];
    local v27 = v26[math.clamp(v25, 1, #v26)] or 1;
    local v28 = p18 * 0.14 + math.floor(p19) * 14;
    local math_floor_ret = math.floor(v28 * (v27 * (p20 and 1.35 or 1) * (p23 and 1.1 or 1)) + 0.5);

    return math.max(15, math_floor_ret);
end;

u2.RANK_TITLES = table.freeze({ table.freeze({
        tier = 1,
        key = "rift1",
        name = "Rift Walker",
        unlockRp = 800,
        emblem = 2,
        flag = "4",
        blurb = "Unlocked at Nebula II (800 RP)",
        color = Color3_fromRGB_ret2
    }), table.freeze({
        tier = 2,
        key = "rift2",
        name = "Astral Tactician",
        unlockRp = 4000,
        emblem = 4,
        flag = "5",
        blurb = "Unlocked at Nova II (4,000 RP)",
        color = Color3_fromRGB_ret4
    }), table.freeze({
        tier = 3,
        key = "rift3",
        name = "Celestial Sovereign",
        unlockRp = 9000,
        emblem = 6,
        flag = "6",
        blurb = "Unlocked at Quasar I (9,000 RP)",
        color = Color3_fromRGB_ret6
    }) });

function u2.RankTitle(p29) -- Line: 301
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2.RANK_TITLES) do
        if v.tier == p29 or (v.key == p29 or v.flag == p29) then
            return v;
        end;
    end;

    return nil;
end;

u2.MILESTONES = table.freeze({
    table.freeze({
        id = 1,
        rp = 300,
        rankName = "Stardust I",
        lunarium = 120,
        prizes = table.freeze({ table.freeze({
                kind = "treats",
                amount = 5
            }), table.freeze({
                kind = "dust",
                amount = 10
            }) })
    }),
    table.freeze({
        id = 2,
        rp = 800,
        rankName = "Nebula II",
        lunarium = 200,
        titleTier = 1,
        prizes = table.freeze({ table.freeze({
                kind = "cores",
                amount = 8
            }) })
    }),
    table.freeze({
        id = 3,
        rp = 2000,
        rankName = "Pulsar II",
        lunarium = 300,
        prizes = table.freeze({ table.freeze({
                kind = "crests",
                amount = 3
            }), table.freeze({
                kind = "dust",
                amount = 25
            }) })
    }),
    table.freeze({
        id = 4,
        rp = 4000,
        rankName = "Nova II",
        lunarium = 400,
        titleTier = 2,
        items = table.freeze({ table.freeze({
                id = 9512,
                count = 1,
                bound = true,
                name = "Special Token"
            }) })
    }),
    table.freeze({
        id = 5,
        rp = 6000,
        rankName = "Quasar III",
        lunarium = 500,
        prizes = table.freeze({ table.freeze({
                kind = "cores",
                amount = 12
            }) }),
        items = table.freeze({ table.freeze({
                id = 12600,
                count = 1,
                bound = true,
                name = "Ultra World Spray"
            }) })
    }),
    table.freeze({
        id = 6,
        rp = 9000,
        rankName = "Quasar I",
        lunarium = 800,
        titleTier = 3,
        items = table.freeze({ table.freeze({
                id = 9512,
                count = 2,
                bound = true,
                name = "Special Token"
            }) })
    })
});

function u2.Milestone(p30) -- Line: 400
    -- upvalues: u2 (copy)
    if typeof(p30) == "number" and (p30 == p30 and p30 == math.floor(p30)) then
        return u2.MILESTONES[p30];
    end;

    return nil;
end;

return u2;