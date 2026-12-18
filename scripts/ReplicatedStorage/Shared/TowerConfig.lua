-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local EnemyBestiary = require(script.Parent.EnemyBestiary);
local EventSchedule = require(script.Parent.EventSchedule);
local PetBattleConfig = require(script.Parent.PetBattleConfig);
local TrialsConfig = require(script.Parent.TrialsConfig);
local u1 = {
    FLOORS = 12,
    CYCLE_SECONDS = EventSchedule.WEEK,
    ATTRIBUTE = "PetTower",
    TURN_LIMIT = TrialsConfig.TURN_LIMIT,
    MAX_CYCLES = 10,
    STAR_CYCLES_LEFT = 5,
    ICON = "moonspire_icon.png",
    TRAINER_ICON = 1350,
    TRIAL_ID = "tower",
    TWO_TEAMS_FROM = 7,
    TEAM_SIZE = PetBattleConfig.MAX_LEASH_SLOTS,
    QUICK_CLEAR_MAX = 7
};

function u1.TwoTeams(p2: number) -- Line: 66
    -- upvalues: u1 (copy)
    return u1.TWO_TEAMS_FROM <= p2;
end;

function u1.CleanTeams(p3) -- Line: 72
    -- upvalues: PetBattleConfig (copy), u1 (copy)
    local u4 = {};

    local function list(p5) -- Line: 74
        -- upvalues: PetBattleConfig (ref), u4 (copy), u1 (ref)
        local v6 = {};

        if typeof(p5) ~= "table" then
            return v6;
        end;

        for _, v in ipairs(p5) do
            if typeof(v) == "number" and (v == math.floor(v) and (PetBattleConfig.IsBattlePet(v) and (not u4[v] and #v6 < u1.TEAM_SIZE))) then
                u4[v] = true;
                table.insert(v6, v);
            end;
        end;

        return v6;
    end;

    local v7;

    if typeof(p3) == "table" then
        v7 = p3.a;
    else
        v7 = nil;
    end;

    local v8 = list(v7);
    local v9;

    if typeof(p3) == "table" then
        v9 = p3.b;
    else
        v9 = nil;
    end;

    return {
        a = v8,
        b = list(v9)
    };
end;

u1.TURBULENCES = table.freeze({
    {
        id = "starfall_echo",
        name = "Starfall Echo",
        element = "Fire",
        summary = "Casting Ultimates builds +1 Starfall stack (max 10). At each new Cycle, rains Starfall strikes per stack onto random enemies and restores +15 Energy to all pets."
    },
    {
        id = "shatter_resonance",
        name = "Shatter Resonance",
        element = "Earth",
        summary = "Breaking enemies builds +2 Resonance stacks (max 10). At each new Cycle, unleashes an AoE shockwave dealing bonus damage per stack and 20 Toughness damage to all enemies."
    },
    {
        id = "frenzied_tempo",
        name = "Frenzied Tempo",
        element = "Air",
        summary = "Using Skills builds +1 Tempo stack (max 8). At each new Cycle, Action Advances all pets by 25%, restores +1 SP, and boosts team ATK by 15% (+3%/stack) for 1 turn."
    },
    {
        id = "lunar_reckoning",
        name = "Lunar Reckoning",
        element = "Water",
        summary = "Inflicting debuffs builds +1 Reckoning stack (max 10). At each new Cycle, immediately detonates all Burn & Wind Shear on enemies and deals bonus Lunar damage per stack."
    }
});

function u1.Turbulence(p10: number) -- Line: 119
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p10);
    local v11 = math.abs(math_floor_ret) % #u1.TURBULENCES + 1;

    return u1.TURBULENCES[v11];
end;

u1.MILESTONES = table.freeze({ {
        stars = 6,
        lunarium = 100,
        tokens = 0
    }, {
        stars = 12,
        lunarium = 100,
        tokens = 0
    }, {
        stars = 18,
        lunarium = 150,
        tokens = 1
    }, {
        stars = 24,
        lunarium = 150,
        tokens = 0
    }, {
        stars = 30,
        lunarium = 150,
        tokens = 0
    }, {
        stars = 36,
        lunarium = 150,
        tokens = 1,
        items = { { 17016, 3 }, { 17012, 4 }, { 17014, 8 }, { 6954, 1 }, { 12600, 1 } }
    } });
u1.LUNARIUM = 9508;
u1.TOKEN = 9512;

function u1.Cycle(p12: number?) -- Line: 139
    -- upvalues: EventSchedule (copy)
    return EventSchedule.Week(p12);
end;

function u1.Epoch() -- Line: 145
    -- upvalues: EventSchedule (copy)
    return EventSchedule.ResetEpoch("Moonspire");
end;

function u1.EndsAt(p13: number) -- Line: 149
    -- upvalues: EventSchedule (copy)
    return EventSchedule.WeekEndsAt(p13);
end;

function u1.Power(p14: number) -- Line: 153
    return (p14 - 1) * 0.3 + 2.6;
end;

function u1.Bulk(p15: number) -- Line: 157
    return (p15 - 1) * 0.16 + 2.6;
end;

local u16 = {
    [7] = 1.05,
    [8] = 1.25,
    [9] = 1.4,
    [10] = 1.65,
    [11] = 1.95,
    [12] = 2.9
};
local u17 = {
    [9] = 1.05,
    [10] = 1.2,
    [11] = 1.32,
    [12] = 1.5
};
local u18 = {
    [7] = 1.2,
    [8] = 1.45,
    [9] = 1.8,
    [10] = 2.2,
    [11] = 2.65,
    [12] = 3.1
};
local u19 = {
    [8] = 1.05,
    [9] = 1.08,
    [10] = 1.12,
    [11] = 1.18,
    [12] = 1.3
};

function u1.HpScale(p20: number, p21: boolean?) -- Line: 195
    -- upvalues: u17 (copy), u16 (copy)
    return p21 and (u17[p20] or 1) or (u16[p20] or 1);
end;

function u1.AtkScale(p22: number) -- Line: 202
    -- upvalues: u18 (copy)
    return u18[p22] or 1;
end;

function u1.ToughnessScale(p23: number, p24: boolean?) -- Line: 206
    -- upvalues: u19 (copy)
    return not p24 and (u19[p23] or 1) or 1 + ((u19[p23] or 1) - 1) * 0.4;
end;

function u1.Level(p25: number) -- Line: 215
    -- upvalues: u1 (copy)
    local v26 = 40 + (u1.Power(p25) - 2.8) * 6.5;
    local math_round_ret = math.round(v26);

    return math.clamp(math_round_ret, 1, 60);
end;

local function res(p27: number) -- Line: 219
    return (p27 - 1) * 0.01 + 0.2;
end;

local function boss(p28: number) -- Line: 223
    return p28 % 4 == 0;
end;

function u1.Floor(p29: number, p30: number) -- Line: 229
    -- upvalues: EnemyBestiary (copy), u1 (copy)
    local function toFloorEnemy(p31) -- Line: 230
        return {
            id = p31.id,
            name = p31.name,
            element = p31.element,
            sprite = p31.id,
            weaknesses = table.clone(p31.weaknesses),
            tier = p31.tier
        };
    end;

    local function addEntry(p32: table, p33: any) -- Line: 240
        local v34 = {
            id = p33.id,
            name = p33.name,
            element = p33.element,
            sprite = p33.id,
            weaknesses = table.clone(p33.weaknesses),
            tier = p33.tier
        };
        table.insert(p32, v34);
    end;

    local function addChampion(p35: table, p36: any, p37: number) -- Line: 244
        -- upvalues: EnemyBestiary (ref)
        local CHAMPION_TRAITS = EnemyBestiary.CHAMPION_TRAITS;
        local v38 = CHAMPION_TRAITS[(p37 - 1) % #CHAMPION_TRAITS + 1];
        local v39 = {
            id = p36.id,
            name = p36.name,
            element = p36.element,
            sprite = p36.id,
            weaknesses = table.clone(p36.weaknesses),
            tier = p36.tier,
            key = EnemyBestiary.ChampionKey(p36.key, v38),
            name = "Champion " .. p36.name
        };
        table.insert(p35, v39);
    end;

    local v40 = {};
    local Random_new_ret = Random.new(p29 * 131 + p30 * 17);

    if p30 % 4 == 0 then
        if p30 == 4 then
            local v41 = EnemyBestiary.Get("ignis");
            local v42 = {
                id = v41.id,
                name = v41.name,
                element = v41.element,
                sprite = v41.id,
                weaknesses = table.clone(v41.weaknesses),
                tier = v41.tier
            };
            table.insert(v40, v42);
            local v43 = EnemyBestiary.Get("slag_imp");
            local v44 = {
                id = v43.id,
                name = v43.name,
                element = v43.element,
                sprite = v43.id,
                weaknesses = table.clone(v43.weaknesses),
                tier = v43.tier
            };
            table.insert(v40, v44);
            local v45 = EnemyBestiary.Get("cinder_wisp");
            local v46 = {
                id = v45.id,
                name = v45.name,
                element = v45.element,
                sprite = v45.id,
                weaknesses = table.clone(v45.weaknesses),
                tier = v45.tier
            };
            table.insert(v40, v46);
        elseif p30 == 8 then
            local v47 = EnemyBestiary.Get("vespera");
            local v48 = {
                id = v47.id,
                name = v47.name,
                element = v47.element,
                sprite = v47.id,
                weaknesses = table.clone(v47.weaknesses),
                tier = v47.tier
            };
            table.insert(v40, v48);
            local v49 = EnemyBestiary.Get("rime_jelly");
            local v50 = {
                id = v49.id,
                name = v49.name,
                element = v49.element,
                sprite = v49.id,
                weaknesses = table.clone(v49.weaknesses),
                tier = v49.tier
            };
            table.insert(v40, v50);
            local v51 = EnemyBestiary.Get("dewdrop_slime");
            local v52 = {
                id = v51.id,
                name = v51.name,
                element = v51.element,
                sprite = v51.id,
                weaknesses = table.clone(v51.weaknesses),
                tier = v51.tier
            };
            table.insert(v40, v52);
        else
            local v53 = p29 % 6 + 1;

            if v53 == 1 then
                local v54 = EnemyBestiary.Get("aurelius");
                local v55 = {
                    id = v54.id,
                    name = v54.name,
                    element = v54.element,
                    sprite = v54.id,
                    weaknesses = table.clone(v54.weaknesses),
                    tier = v54.tier
                };
                table.insert(v40, v55);
                local v56 = EnemyBestiary.Get("basalt_sentinel");
                local v57 = {
                    id = v56.id,
                    name = v56.name,
                    element = v56.element,
                    sprite = v56.id,
                    weaknesses = table.clone(v56.weaknesses),
                    tier = v56.tier
                };
                table.insert(v40, v57);
                local v58 = EnemyBestiary.Get("gloom_beetle");
                local v59 = {
                    id = v58.id,
                    name = v58.name,
                    element = v58.element,
                    sprite = v58.id,
                    weaknesses = table.clone(v58.weaknesses),
                    tier = v58.tier
                };
                table.insert(v40, v59);
            elseif v53 == 2 then
                local v60 = EnemyBestiary.Get("hollow_warden");
                local v61 = {
                    id = v60.id,
                    name = v60.name,
                    element = v60.element,
                    sprite = v60.id,
                    weaknesses = table.clone(v60.weaknesses),
                    tier = v60.tier
                };
                table.insert(v40, v61);
                local v62 = EnemyBestiary.Get("extinguished_lantern");
                local v63 = {
                    id = v62.id,
                    name = v62.name,
                    element = v62.element,
                    sprite = v62.id,
                    weaknesses = table.clone(v62.weaknesses),
                    tier = v62.tier
                };
                table.insert(v40, v63);
                local v64 = EnemyBestiary.Get("extinguished_lantern");
                local v65 = {
                    id = v64.id,
                    name = v64.name,
                    element = v64.element,
                    sprite = v64.id,
                    weaknesses = table.clone(v64.weaknesses),
                    tier = v64.tier
                };
                table.insert(v40, v65);
            elseif v53 == 3 then
                local v66 = EnemyBestiary.Get("nyx_solis");
                local v67 = {
                    id = v66.id,
                    name = v66.name,
                    element = v66.element,
                    sprite = v66.id,
                    weaknesses = table.clone(v66.weaknesses),
                    tier = v66.tier
                };
                table.insert(v40, v67);
                local v68 = EnemyBestiary.Get("eclipse_shard");
                local v69 = {
                    id = v68.id,
                    name = v68.name,
                    element = v68.element,
                    sprite = v68.id,
                    weaknesses = table.clone(v68.weaknesses),
                    tier = v68.tier
                };
                table.insert(v40, v69);
                local v70 = EnemyBestiary.Get("eclipse_shard");
                local v71 = {
                    id = v70.id,
                    name = v70.name,
                    element = v70.element,
                    sprite = v70.id,
                    weaknesses = table.clone(v70.weaknesses),
                    tier = v70.tier
                };
                table.insert(v40, v71);
            elseif v53 == 4 then
                local v72 = EnemyBestiary.Get("tempestra");
                local v73 = {
                    id = v72.id,
                    name = v72.name,
                    element = v72.element,
                    sprite = v72.id,
                    weaknesses = table.clone(v72.weaknesses),
                    tier = v72.tier
                };
                table.insert(v40, v73);
                local v74 = EnemyBestiary.Get("mothshade");
                local v75 = {
                    id = v74.id,
                    name = v74.name,
                    element = v74.element,
                    sprite = v74.id,
                    weaknesses = table.clone(v74.weaknesses),
                    tier = v74.tier
                };
                table.insert(v40, v75);
                local v76 = EnemyBestiary.Get("gale_shrieker");
                local v77 = {
                    id = v76.id,
                    name = v76.name,
                    element = v76.element,
                    sprite = v76.id,
                    weaknesses = table.clone(v76.weaknesses),
                    tier = v76.tier
                };
                table.insert(v40, v77);
            elseif v53 == 5 then
                local v78 = EnemyBestiary.Get("matriarch");
                local v79 = {
                    id = v78.id,
                    name = v78.name,
                    element = v78.element,
                    sprite = v78.id,
                    weaknesses = table.clone(v78.weaknesses),
                    tier = v78.tier
                };
                table.insert(v40, v79);
            else
                local v80 = EnemyBestiary.Get("siren");
                local v81 = {
                    id = v80.id,
                    name = v80.name,
                    element = v80.element,
                    sprite = v80.id,
                    weaknesses = table.clone(v80.weaknesses),
                    tier = v80.tier
                };
                table.insert(v40, v81);
            end;
        end;
    elseif p30 <= 3 then
        local v82 = Random_new_ret:NextInteger(1, #EnemyBestiary.NORMAL);
        local v83 = (v82 + Random_new_ret:NextInteger(1, 3) - 1) % #EnemyBestiary.NORMAL + 1;
        local v84 = (v83 + Random_new_ret:NextInteger(1, 3) - 1) % #EnemyBestiary.NORMAL + 1;
        local v85 = EnemyBestiary.NORMAL[v82];
        local v86 = {
            id = v85.id,
            name = v85.name,
            element = v85.element,
            sprite = v85.id,
            weaknesses = table.clone(v85.weaknesses),
            tier = v85.tier
        };
        table.insert(v40, v86);
        local v87 = EnemyBestiary.NORMAL[v83];
        local v88 = {
            id = v87.id,
            name = v87.name,
            element = v87.element,
            sprite = v87.id,
            weaknesses = table.clone(v87.weaknesses),
            tier = v87.tier
        };
        table.insert(v40, v88);
        local v89 = EnemyBestiary.NORMAL[v84];
        local v90 = {
            id = v89.id,
            name = v89.name,
            element = v89.element,
            sprite = v89.id,
            weaknesses = table.clone(v89.weaknesses),
            tier = v89.tier
        };
        table.insert(v40, v90);
    elseif p30 <= 7 then
        local v91 = EnemyBestiary.ELITE[Random_new_ret:NextInteger(1, #EnemyBestiary.ELITE)];
        local v92 = {
            id = v91.id,
            name = v91.name,
            element = v91.element,
            sprite = v91.id,
            weaknesses = table.clone(v91.weaknesses),
            tier = v91.tier
        };
        table.insert(v40, v92);
        local v93 = Random_new_ret:NextInteger(1, #EnemyBestiary.NORMAL);
        local v94 = (v93 + Random_new_ret:NextInteger(1, #EnemyBestiary.NORMAL - 1) - 1) % #EnemyBestiary.NORMAL + 1;
        local v95 = EnemyBestiary.NORMAL[v93];
        local v96 = {
            id = v95.id,
            name = v95.name,
            element = v95.element,
            sprite = v95.id,
            weaknesses = table.clone(v95.weaknesses),
            tier = v95.tier
        };
        table.insert(v40, v96);
        local v97 = EnemyBestiary.NORMAL[v94];
        local v98 = {
            id = v97.id,
            name = v97.name,
            element = v97.element,
            sprite = v97.id,
            weaknesses = table.clone(v97.weaknesses),
            tier = v97.tier
        };
        table.insert(v40, v98);
    else
        local v99 = Random_new_ret:NextInteger(1, #EnemyBestiary.ELITE);
        local v100 = (v99 + Random_new_ret:NextInteger(1, #EnemyBestiary.ELITE - 1) - 1) % #EnemyBestiary.ELITE + 1;
        local v101 = EnemyBestiary.ELITE[v99];
        local CHAMPION_TRAITS = EnemyBestiary.CHAMPION_TRAITS;
        local v102 = CHAMPION_TRAITS[(p29 + p30 - 1) % #CHAMPION_TRAITS + 1];
        local v103 = {
            id = v101.id,
            name = v101.name,
            element = v101.element,
            sprite = v101.id,
            weaknesses = table.clone(v101.weaknesses),
            tier = v101.tier,
            key = EnemyBestiary.ChampionKey(v101.key, v102),
            name = "Champion " .. v101.name
        };
        table.insert(v40, v103);
        local v104 = EnemyBestiary.ELITE[v100];
        local v105 = {
            id = v104.id,
            name = v104.name,
            element = v104.element,
            sprite = v104.id,
            weaknesses = table.clone(v104.weaknesses),
            tier = v104.tier
        };
        table.insert(v40, v105);
        local v106 = EnemyBestiary.NORMAL[Random_new_ret:NextInteger(1, #EnemyBestiary.NORMAL)];
        local v107 = {
            id = v106.id,
            name = v106.name,
            element = v106.element,
            sprite = v106.id,
            weaknesses = table.clone(v106.weaknesses),
            tier = v106.tier
        };
        table.insert(v40, v107);
    end;

    local v108 = {};

    if p30 >= 5 then
        local v109 = {};
        local Random_new_ret2 = Random.new(p29 * 211 + p30 * 37 + 9);

        if p30 <= 7 then
            local v110 = Random_new_ret2:NextInteger(1, #EnemyBestiary.NORMAL);
            local v111 = (v110 + Random_new_ret2:NextInteger(1, 3) - 1) % #EnemyBestiary.NORMAL + 1;
            local v112 = (v111 + Random_new_ret2:NextInteger(1, 3) - 1) % #EnemyBestiary.NORMAL + 1;
            local v113 = EnemyBestiary.NORMAL[v110];
            local v114 = {
                id = v113.id,
                name = v113.name,
                element = v113.element,
                sprite = v113.id,
                weaknesses = table.clone(v113.weaknesses),
                tier = v113.tier
            };
            table.insert(v109, v114);
            local v115 = EnemyBestiary.NORMAL[v111];
            local v116 = {
                id = v115.id,
                name = v115.name,
                element = v115.element,
                sprite = v115.id,
                weaknesses = table.clone(v115.weaknesses),
                tier = v115.tier
            };
            table.insert(v109, v116);
            local v117 = EnemyBestiary.NORMAL[v112];
            local v118 = {
                id = v117.id,
                name = v117.name,
                element = v117.element,
                sprite = v117.id,
                weaknesses = table.clone(v117.weaknesses),
                tier = v117.tier
            };
            table.insert(v109, v118);
        elseif p30 <= 11 then
            local v119 = EnemyBestiary.ELITE[Random_new_ret2:NextInteger(1, #EnemyBestiary.ELITE)];
            local v120 = {
                id = v119.id,
                name = v119.name,
                element = v119.element,
                sprite = v119.id,
                weaknesses = table.clone(v119.weaknesses),
                tier = v119.tier
            };
            table.insert(v109, v120);
            local v121 = Random_new_ret2:NextInteger(1, #EnemyBestiary.NORMAL);
            local v122 = (v121 + Random_new_ret2:NextInteger(1, #EnemyBestiary.NORMAL - 1) - 1) % #EnemyBestiary.NORMAL + 1;
            local v123 = EnemyBestiary.NORMAL[v121];
            local v124 = {
                id = v123.id,
                name = v123.name,
                element = v123.element,
                sprite = v123.id,
                weaknesses = table.clone(v123.weaknesses),
                tier = v123.tier
            };
            table.insert(v109, v124);
            local v125 = EnemyBestiary.NORMAL[v122];
            local v126 = {
                id = v125.id,
                name = v125.name,
                element = v125.element,
                sprite = v125.id,
                weaknesses = table.clone(v125.weaknesses),
                tier = v125.tier
            };
            table.insert(v109, v126);
        else
            local v127 = Random_new_ret2:NextInteger(1, #EnemyBestiary.ELITE);
            local v128 = (v127 + Random_new_ret2:NextInteger(1, #EnemyBestiary.ELITE - 1) - 1) % #EnemyBestiary.ELITE + 1;
            local v129 = EnemyBestiary.ELITE[v127];
            local v130 = {
                id = v129.id,
                name = v129.name,
                element = v129.element,
                sprite = v129.id,
                weaknesses = table.clone(v129.weaknesses),
                tier = v129.tier
            };
            table.insert(v109, v130);
            local v131 = EnemyBestiary.ELITE[v128];
            local v132 = {
                id = v131.id,
                name = v131.name,
                element = v131.element,
                sprite = v131.id,
                weaknesses = table.clone(v131.weaknesses),
                tier = v131.tier
            };
            table.insert(v109, v132);
            local v133 = EnemyBestiary.NORMAL[Random_new_ret2:NextInteger(1, #EnemyBestiary.NORMAL)];
            local v134 = {
                id = v133.id,
                name = v133.name,
                element = v133.element,
                sprite = v133.id,
                weaknesses = table.clone(v133.weaknesses),
                tier = v133.tier
            };
            table.insert(v109, v134);
        end;

        table.insert(v108, v109);
    end;

    table.insert(v108, v40);

    return {
        floor = p30,
        power = u1.Power(p30),
        level = u1.Level(p30),
        boss = p30 % 4 == 0,
        enemies = v40,
        waves = v108,
        turbulence = u1.Turbulence(p29)
    };
end;

function u1.EncounterId(p135: number, p136: number) -- Line: 359
    return string.format("tower:%d:%d", p135, p136);
end;

function u1.Encounter(p137: number, u138: number) -- Line: 364
    -- upvalues: u1 (copy), TrialsConfig (copy), EnemyBestiary (copy)
    if u138 < 1 or u1.FLOORS < u138 then
        return nil;
    end;

    local u139 = u1.Floor(p137, u138);
    local u140 = (u138 - 1) * 0.01 + 0.2 + (not u139.boss and 0 or TrialsConfig.WARDEN_RES);
    local u141 = u1.Bulk(u138) / u139.power;

    local function buildWave(p142: table, p143: number) -- Line: 370
        -- upvalues: EnemyBestiary (ref), u139 (copy), u140 (copy), TrialsConfig (ref), u1 (ref), u138 (copy), u141 (copy)
        local v144 = {};

        for _, v in ipairs(p142) do
            if v.id then
                v144[v.id] = (v144[v.id] or 0) + 1;
            end;
        end;

        local v145 = {};
        local v146 = {};

        for _, v in ipairs(p142) do
            local v147 = "";
            local v148;

            if v.id then
                v145[v.id] = (v145[v.id] or 0) + 1;

                if (v144[v.id] or 0) > 1 then
                    v147 = " " .. string.char(v145[v.id] + 64);
                end;

                v148 = EnemyBestiary.Build(v.key or v.id, u139.power * p143, u140, v147);
            else
                v148 = TrialsConfig.ElementEnemy(v.element, u139.power * p143, v147, u140);
            end;

            local v149 = v148.champion ~= nil;
            local v150 = u1.HpScale(u138, v149);
            local v151 = u1.AtkScale(u138);
            local v152 = u1.ToughnessScale(u138, v149);
            v148.hp = math.round(v148.hp * u141 * v150);
            v148.atk = math.round(v148.atk * v151);
            v148.def = math.round(v148.def * u141);

            if v152 > 1 and v148.toughness then
                v148.toughness = math.round(v148.toughness * v152 / 5) * 5;
            end;

            table.insert(v146, v148);
        end;

        return v146;
    end;

    local v153 = {};

    for i, v in ipairs(u139.waves) do
        local v154 = buildWave(v, #u139.waves > 1 and i == 1 and 0.78 or 1);
        table.insert(v153, v154);
    end;

    return {
        name = "Moonspire",
        rewardMedal = 0,
        id = u1.EncounterId(p137, u138),
        title = string.format("Moonspire, Floor %d", u138),
        iconId = u1.TRAINER_ICON,
        enemies = v153[1],
        waves = v153,
        cycleLimit = u1.MAX_CYCLES,
        cycleStarTarget = u1.STAR_CYCLES_LEFT,
        turbulence = u139.turbulence
    };
end;

function u1.Stars(p155: number, p156: number, p157: number?) -- Line: 424
    -- upvalues: u1 (copy)
    local v158 = 1;

    if u1.STAR_CYCLES_LEFT <= p155 then
        v158 = v158 + 1;
    end;

    if math.max(1, p157 or 2) <= p156 then
        v158 = v158 + 1;
    end;

    return v158;
end;

local function clampFloor(p159) -- Line: 431
    -- upvalues: u1 (copy)
    if typeof(p159) ~= "number" or p159 ~= p159 then
        return 0;
    end;

    local math_floor_ret = math.floor(p159);

    return math.clamp(math_floor_ret, 0, u1.FLOORS);
end;

local function maxThreeStar(p160) -- Line: 436
    -- upvalues: u1 (copy)
    if typeof(p160) ~= "table" then
        return 0;
    end;

    local v161 = 0;

    for i = 1, u1.FLOORS do
        local v162 = p160[i];
        local v163;

        if typeof(v162) == "number" and math.floor(v162) >= 3 then
            v161 = i;
            v163 = v161;
            local v164 = v161;
            v161 = v163;
            v164 = v163;
        else
            v163 = i;
        end;
    end;

    return v161;
end;

function u1.Parse(p165: any, p166: number) -- Line: 448
    -- upvalues: u1 (copy), HttpService (copy), maxThreeStar (copy)
    local v167 = u1.Epoch();
    local v168 = {
        c = p166,
        s = table.create(u1.FLOORS, 0),
        r = {},
        e = v167
    };

    if typeof(p165) ~= "string" or p165 == "" then
        return v168;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p165);

    if not success or typeof(result) ~= "table" then
        return v168;
    end;

    if typeof(result.t) == "table" then
        v168.t = u1.CleanTeams(result.t);
    end;

    local p = result.p;
    local v169;

    if typeof(p) == "number" and p == p then
        local math_floor_ret = math.floor(p);
        v169 = math.clamp(math_floor_ret, 0, u1.FLOORS);
    else
        v169 = 0;
    end;

    local b = result.b;
    local v170;

    if typeof(b) == "number" and b == b then
        local math_floor_ret = math.floor(b);
        v170 = math.clamp(math_floor_ret, 0, u1.FLOORS);
    else
        v170 = 0;
    end;

    local v171 = typeof(result.e) ~= "number" and 0 or result.e;

    if result.c ~= p166 or (v171 ~= v167 or typeof(result.s) ~= "table") then
        local v172 = maxThreeStar(result.s);
        local math_max_ret = math.max(v169, v170, v172);

        if math_max_ret > 0 then
            v168.p = math_max_ret;
            v168.b = math_max_ret;
        end;

        return v168;
    end;

    for i = 1, u1.FLOORS do
        local v173 = result.s[i];
        local s = v168.s;
        local v174;

        if typeof(v173) == "number" then
            local math_floor_ret = math.floor(v173);
            v174 = math.clamp(math_floor_ret, 0, 3);
        else
            v174 = 0;
        end;

        s[i] = v174;
        local _ = i;
    end;

    if typeof(result.r) == "table" then
        for _, v in ipairs(result.r) do
            if typeof(v) == "number" and u1.MILESTONES[v] then
                v168.r[v] = true;
            end;
        end;
    end;

    local v175 = maxThreeStar(v168.s);
    local math_max_ret = math.max(v169, v170, v175);

    if v169 > 0 then
        v168.p = v169;
    end;

    if math_max_ret > 0 then
        v168.b = math_max_ret;
    end;

    return v168;
end;

function u1.Encode(p176: table) -- Line: 481
    -- upvalues: u1 (copy), HttpService (copy)
    local v177 = {};

    for i in pairs(p176.r) do
        table.insert(v177, i);
    end;

    table.sort(v177);
    local p = p176.p;
    local v178;

    if typeof(p) == "number" and p == p then
        local math_floor_ret = math.floor(p);
        v178 = math.clamp(math_floor_ret, 0, u1.FLOORS);
    else
        v178 = 0;
    end;

    local b = p176.b;
    local v179;

    if typeof(b) == "number" and b == b then
        local math_floor_ret = math.floor(b);
        v179 = math.clamp(math_floor_ret, 0, u1.FLOORS);
    else
        v179 = 0;
    end;

    local math_max_ret = math.max(v178, v179);
    local v180 = {
        c = p176.c,
        s = p176.s,
        r = v177,
        t = p176.t
    };

    if v178 <= 0 then
        v178 = nil;
    end;

    v180.p = v178;

    if math_max_ret <= 0 then
        math_max_ret = nil;
    end;

    v180.b = math_max_ret;
    v180.e = p176.e;

    return HttpService:JSONEncode(v180);
end;

function u1.TotalStars(p181: table) -- Line: 498
    local v182 = 0;

    for _, v in ipairs(p181.s) do
        v182 = v182 + v;
    end;

    return v182;
end;

function u1.Claimable(p183: table) -- Line: 505
    -- upvalues: u1 (copy)
    local v184 = u1.TotalStars(p183);
    local v185 = 0;

    for i, v in ipairs(u1.MILESTONES) do
        if v.stars <= v184 and not p183.r[i] then
            v185 = v185 + 1;
        end;
    end;

    return v185;
end;

function u1.QuickUnlock(p186: table) -- Line: 514
    -- upvalues: u1 (copy)
    local QUICK_CLEAR_MAX = u1.QUICK_CLEAR_MAX;
    local p = p186.p;
    local v187;

    if typeof(p) == "number" and p == p then
        local math_floor_ret = math.floor(p);
        v187 = math.clamp(math_floor_ret, 0, u1.FLOORS);
    else
        v187 = 0;
    end;

    return math.min(QUICK_CLEAR_MAX, v187);
end;

function u1.HasQuickClearTargets(p188: table?, p189: number, p190: number) -- Line: 519
    if p189 < 2 or p190 < p189 then
        return false;
    end;

    for i = 1, p189 - 1 do
        if (typeof(p188) == "table" and (tonumber(p188[i]) or 0) or 0) < 3 then
            return true;
        end;

        local _ = i;
    end;

    return false;
end;

function u1.Open(p191: table) -- Line: 529
    -- upvalues: u1 (copy)
    local v192 = 0;

    for i = 1, u1.FLOORS do
        local v193;

        if (p191.s[i] or 0) > 0 then
            v192 = i;
            v193 = v192;
            local v194 = v192;
            v192 = v193;
            v194 = v193;
        else
            v193 = i;
        end;
    end;

    local math_max_ret = math.max(v192 + 1, u1.QuickUnlock(p191));

    return math.clamp(math_max_ret, 1, u1.FLOORS);
end;

return u1;