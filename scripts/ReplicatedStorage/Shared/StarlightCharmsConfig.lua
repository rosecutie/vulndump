-- Decompiled with Potassium's decompiler.

local PetBattleConfig = require(script.Parent.PetBattleConfig);
local u1 = {
    SHEET = "starlight_charms.png",
    CELL_W = 48,
    CELL_H = 64,
    MAX_LEVEL = 60,
    MAX_SUPERIMPOSE = 5,
    MAX_BAG = 60
};

function u1.SuperMult(p2: number) -- Line: 69
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p2);

    return (math.clamp(math_floor_ret, 1, u1.MAX_SUPERIMPOSE) - 1) * 0.25 + 1;
end;

local function pct(p3: number, p4: number) -- Line: 74
    -- upvalues: u1 (copy)
    local string_format = string.format;
    local v5 = p3 * u1.SuperMult(p4) * 100;

    return string_format("%d%%", (math.round(v5)));
end;

local function num(p6: number, p7: number) -- Line: 77
    -- upvalues: u1 (copy)
    local string_format = string.format;
    local v8 = p6 * u1.SuperMult(p7);

    return string_format("%d", (math.round(v8)));
end;

local v86 = {
    {
        id = 301,
        name = "Ember Fang Pendant",
        rarity = 3,
        role = "Flare",
        col = 0,
        row = 0,
        baseHp = 115,
        baseAtk = 30,
        baseDef = 16,
        passiveName = "Kindled Bite",
        statPassives = {
            basicDmg = 0.16,
            skillDmg = 0.16
        },

        describe = function(p9) -- Line: 88, Name: describe
            -- upvalues: pct (copy)
            return string.format("Increases the wearer\'s Basic Attack and Skill DMG by %s.", pct(0.16, p9));
        end
    },
    {
        id = 302,
        name = "Dewdrop Vial",
        rarity = 3,
        role = "Mender",
        col = 1,
        row = 0,
        baseHp = 135,
        baseAtk = 22,
        baseDef = 20,
        passiveName = "Spring Refill",
        triggerId = "skill_self_energy",
        triggerBase = 6,
        statPassives = {
            healBoost = 0.12
        },

        describe = function(p10) -- Line: 98, Name: describe
            -- upvalues: u1 (copy), num (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v11 = 0.12 * u1.SuperMult(p10) * 100;

            return string_format("Increases Outgoing Healing by %s. Using Skill restores +%s Energy to the wearer.", string_format2("%d%%", (math.round(v11))), num(6, p10));
        end
    },
    {
        id = 303,
        name = "Granite Aegis",
        rarity = 3,
        role = "Bulwark",
        col = 2,
        row = 0,
        baseHp = 130,
        baseAtk = 20,
        baseDef = 26,
        passiveName = "Unshaken Core",
        triggerId = "hit_shielded_energy",
        triggerBase = 4,
        statPassives = {
            defPct = 0.16
        },

        describe = function(p12) -- Line: 108, Name: describe
            -- upvalues: u1 (copy), num (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v13 = 0.16 * u1.SuperMult(p12) * 100;

            return string_format("Increases DEF by %s. When hit while shielded, restores +%s Energy.", string_format2("%d%%", (math.round(v13))), num(4, p12));
        end
    },
    {
        id = 304,
        name = "Zephyr Bell",
        rarity = 3,
        role = "Beacon",
        col = 3,
        row = 0,
        baseHp = 120,
        baseAtk = 25,
        baseDef = 18,
        passiveName = "Gale Chime",
        statPassives = {
            spd = 6,
            breakDmg = 0.1
        },

        describe = function(p14) -- Line: 117, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v15 = 6 * u1.SuperMult(p14);

            return string_format("Increases SPD by +%s and Weakness Break DMG by %s.", string_format2("%d", (math.round(v15))), pct(0.1, p14));
        end
    },
    {
        id = 401,
        name = "Crucible Edge",
        rarity = 4,
        role = "Flare",
        col = 0,
        row = 1,
        baseHp = 155,
        baseAtk = 42,
        baseDef = 22,
        passiveName = "Molten Overdrive",
        triggerId = "ult_self_atk",
        triggerBase = 0.18,
        statPassives = {
            critRate = 0.1
        },

        describe = function(p16) -- Line: 129, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v17 = 0.1 * u1.SuperMult(p16) * 100;

            return string_format("Increases CRIT Rate by %s. Casting Ultimate boosts the wearer\'s ATK by %s for 2 turns.", string_format2("%d%%", (math.round(v17))), pct(0.18, p16));
        end
    },
    {
        id = 402,
        name = "Sanctuary Lantern",
        rarity = 4,
        role = "Mender",
        col = 1,
        row = 1,
        baseHp = 185,
        baseAtk = 30,
        baseDef = 28,
        passiveName = "Guiding Wick",
        triggerId = "heal_grant_energy",
        triggerBase = 8,
        statPassives = {
            healBoost = 0.18
        },

        describe = function(p18) -- Line: 139, Name: describe
            -- upvalues: u1 (copy), num (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v19 = 0.18 * u1.SuperMult(p18) * 100;

            return string_format("Increases Outgoing Healing by %s. Healing an ally restores +%s Energy to them.", string_format2("%d%%", (math.round(v19))), num(8, p18));
        end
    },
    {
        id = 403,
        name = "Bastion Crest",
        rarity = 4,
        role = "Bulwark",
        col = 2,
        row = 1,
        baseHp = 175,
        baseAtk = 28,
        baseDef = 36,
        passiveName = "Iron Reprisal",
        triggerId = "hit_inflict_defdown",
        triggerBase = 0.1,
        statPassives = {
            defPct = 0.22,
            healBoost = 0.15
        },

        describe = function(p20) -- Line: 149, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v21 = 0.22 * u1.SuperMult(p20) * 100;
            local v22 = string_format2("%d%%", (math.round(v21)));
            local string_format3 = string.format;
            local v23 = 0.15 * u1.SuperMult(p20) * 100;

            return string_format("Increases DEF by %s and Shield strength by %s. Attackers hitting the wearer suffer %s DEF Down for 1 turn.", v22, string_format3("%d%%", (math.round(v23))), pct(0.1, p20));
        end
    },
    {
        id = 404,
        name = "Resonant Windchime",
        rarity = 4,
        role = "Beacon",
        col = 3,
        row = 1,
        baseHp = 165,
        baseAtk = 34,
        baseDef = 26,
        passiveName = "Dance of Starlight",
        triggerId = "ult_team_advance",
        triggerBase = 0.12,
        statPassives = {
            energyRegen = 0.12
        },

        describe = function(p24) -- Line: 159, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v25 = 0.12 * u1.SuperMult(p24) * 100;

            return string_format("Increases Energy Regen by %s. Casting Ultimate Action Advances ALL allies by %s!", string_format2("%d%%", (math.round(v25))), pct(0.12, p24));
        end
    },
    {
        id = 405,
        name = "Skipping Stone",
        rarity = 4,
        role = "Flare",
        col = 4,
        row = 1,
        baseHp = 150,
        baseAtk = 44,
        baseDef = 22,
        passiveName = "Three Skips Out",
        triggerId = "followup_dmg",
        triggerBase = 0.3,
        statPassives = {
            atkPct = 0.12,
            skillDmg = 0.12
        },

        describe = function(p26) -- Line: 173, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v27 = 0.12 * u1.SuperMult(p26) * 100;
            local v28 = string_format2("%d%%", (math.round(v27)));
            local string_format3 = string.format;
            local v29 = 0.12 * u1.SuperMult(p26) * 100;

            return string_format("Increases ATK by %s and Skill DMG by %s. The wearer\'s Follow-Up attacks deal %s more DMG.", v28, string_format3("%d%%", (math.round(v29))), pct(0.3, p26));
        end
    },
    {
        id = 406,
        name = "Snowfall Music Box",
        rarity = 4,
        role = "Beacon",
        col = 5,
        row = 1,
        baseHp = 165,
        baseAtk = 34,
        baseDef = 26,
        passiveName = "Wind It Up",
        triggerId = "skill_team_surge",
        triggerBase = 0.08,
        triggerSecondary = 5,
        statPassives = {
            spd = 6
        },

        describe = function(p30) -- Line: 183, Name: describe
            -- upvalues: u1 (copy), num (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v31 = 6 * u1.SuperMult(p30);
            local v32 = string_format2("%d", (math.round(v31)));
            local string_format3 = string.format;
            local v33 = 0.08 * u1.SuperMult(p30) * 100;

            return string_format("Increases SPD by +%s. Casting Skill grants all allies +%s ATK (2 turns) and +%s Energy.", v32, string_format3("%d%%", (math.round(v33))), num(5, p30));
        end
    },
    {
        id = 407,
        name = "Hearthside Cocoa",
        rarity = 4,
        role = "Mender",
        col = 0,
        row = 3,
        baseHp = 185,
        baseAtk = 30,
        baseDef = 28,
        passiveName = "Warm Hands",
        triggerId = "turn_auto_heal",
        triggerBase = 0.03,
        statPassives = {
            healBoost = 0.14,
            hpPct = 0.1
        },

        describe = function(p34) -- Line: 193, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v35 = 0.14 * u1.SuperMult(p34) * 100;
            local v36 = string_format2("%d%%", (math.round(v35)));
            local string_format3 = string.format;
            local v37 = 0.1 * u1.SuperMult(p34) * 100;

            return string_format("Increases Outgoing Healing by %s and Max HP by %s. At the start of each ally turn, heals the lowest-HP ally for %s Max HP.", v36, string_format3("%d%%", (math.round(v37))), pct(0.03, p34));
        end
    },
    {
        id = 408,
        name = "Pack Ice Buckler",
        rarity = 4,
        role = "Bulwark",
        col = 1,
        row = 3,
        baseHp = 175,
        baseAtk = 28,
        baseDef = 36,
        passiveName = "Hold the Floe",
        triggerId = "start_team_shield",
        triggerBase = 0.4,
        triggerSecondary = 0.06,
        statPassives = {
            defPct = 0.18
        },

        describe = function(p38) -- Line: 203, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v39 = 0.18 * u1.SuperMult(p38) * 100;
            local v40 = string_format2("%d%%", (math.round(v39)));
            local string_format3 = string.format;
            local v41 = 0.4 * u1.SuperMult(p38) * 100;

            return string_format("Increases DEF by %s. Starts battle with a team-wide Shield equal to %s of the wearer\'s DEF; shielded allies deal %s more DMG.", v40, string_format3("%d%%", (math.round(v41))), pct(0.06, p38));
        end
    },
    {
        id = 501,
        name = "Sovereign of Cinders",
        rarity = 5,
        role = "Flare",
        col = 0,
        row = 2,
        baseHp = 205,
        baseAtk = 58,
        baseDef = 30,
        passiveName = "Ashen Coronation",
        triggerId = "ult_refund_sp",
        triggerBase = 1,
        statPassives = {
            critRate = 0.14,
            critDmg = 0.24,
            ultDmg = 0.2
        },

        describe = function(p42) -- Line: 215, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v43 = 0.14 * u1.SuperMult(p42) * 100;
            local v44 = string_format2("%d%%", (math.round(v43)));
            local string_format3 = string.format;
            local v45 = 0.24 * u1.SuperMult(p42) * 100;

            return string_format("Increases CRIT Rate by %s, CRIT DMG by %s, and Ultimate DMG by %s. Casting Ultimate restores +1 SP!", v44, string_format3("%d%%", (math.round(v45))), pct(0.2, p42));
        end
    },
    {
        id = 502,
        name = "Tide of Eternal Bloom",
        rarity = 5,
        role = "Mender",
        col = 1,
        row = 2,
        baseHp = 250,
        baseAtk = 40,
        baseDef = 36,
        passiveName = "Endless Lotus",
        triggerId = "turn_auto_heal",
        triggerBase = 0.06,
        statPassives = {
            hpPct = 0.2,
            healBoost = 0.24
        },

        describe = function(p46) -- Line: 225, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v47 = 0.2 * u1.SuperMult(p46) * 100;
            local v48 = string_format2("%d%%", (math.round(v47)));
            local string_format3 = string.format;
            local v49 = 0.24 * u1.SuperMult(p46) * 100;

            return string_format("Increases Max HP by %s and Outgoing Healing by %s. At the start of each ally turn, heals the lowest-HP ally for %s Max HP.", v48, string_format3("%d%%", (math.round(v49))), pct(0.06, p46));
        end
    },
    {
        id = 503,
        name = "Aegis of the Starforge",
        rarity = 5,
        role = "Bulwark",
        col = 2,
        row = 2,
        baseHp = 235,
        baseAtk = 38,
        baseDef = 48,
        passiveName = "Astral Fortress",
        triggerId = "start_team_shield",
        triggerBase = 0.8,
        triggerSecondary = 0.12,
        statPassives = {
            defPct = 0.28,
            hpPct = 0.16
        },

        describe = function(p50) -- Line: 235, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v51 = 0.28 * u1.SuperMult(p50) * 100;
            local v52 = string_format2("%d%%", (math.round(v51)));
            local string_format3 = string.format;
            local v53 = 0.16 * u1.SuperMult(p50) * 100;
            local v54 = string_format3("%d%%", (math.round(v53)));
            local string_format4 = string.format;
            local v55 = 0.8 * u1.SuperMult(p50) * 100;

            return string_format("Increases DEF by %s and Max HP by %s. Starts battle with a team-wide Shield equal to %s DEF and boosts shielded allies\' DMG by %s!", v52, v54, string_format4("%d%%", (math.round(v55))), pct(0.12, p50));
        end
    },
    {
        id = 504,
        name = "Overture of the Astral Moon",
        rarity = 5,
        role = "Beacon",
        col = 3,
        row = 2,
        baseHp = 215,
        baseAtk = 46,
        baseDef = 34,
        passiveName = "Celestial Cadence",
        triggerId = "skill_team_surge",
        triggerBase = 0.16,
        triggerSecondary = 10,
        statPassives = {
            spd = 10,
            energyRegen = 0.16
        },

        describe = function(p56) -- Line: 245, Name: describe
            -- upvalues: u1 (copy), num (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v57 = 10 * u1.SuperMult(p56);
            local v58 = string_format2("%d", (math.round(v57)));
            local string_format3 = string.format;
            local v59 = 0.16 * u1.SuperMult(p56) * 100;
            local v60 = string_format3("%d%%", (math.round(v59)));
            local string_format4 = string.format;
            local v61 = 0.16 * u1.SuperMult(p56) * 100;

            return string_format("Increases SPD by +%s and Energy Regen by %s. Casting Skill grants all allies +%s ATK (2 turns) and +%s Energy!", v58, v60, string_format4("%d%%", (math.round(v61))), num(10, p56));
        end
    },
    {
        id = 505,
        name = "Comet\'s Wake",
        rarity = 5,
        role = "Flare",
        col = 4,
        row = 2,
        baseHp = 200,
        baseAtk = 56,
        baseDef = 30,
        passiveName = "Trailing Starfire",
        triggerId = "break_followup",
        triggerBase = 0.8,
        statPassives = {
            atkPct = 0.16,
            breakDmg = 0.36
        },

        describe = function(p62) -- Line: 258, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v63 = 0.16 * u1.SuperMult(p62) * 100;
            local v64 = string_format2("%d%%", (math.round(v63)));
            local string_format3 = string.format;
            local v65 = 0.36 * u1.SuperMult(p62) * 100;

            return string_format("Increases ATK by %s and Weakness Break DMG by %s. Breaking an enemy\'s Weakness strikes it again for %s ATK.", v64, string_format3("%d%%", (math.round(v65))), pct(0.8, p62));
        end
    },
    {
        id = 506,
        name = "Golden Hour Fetch",
        rarity = 5,
        role = "Beacon",
        col = 5,
        row = 2,
        limited = true,
        baseHp = 212,
        baseAtk = 48,
        baseDef = 32,
        passiveName = "Good Boy\'s Promise",
        triggerId = "skill_ally_hype",
        triggerBase = 0.24,
        triggerSecondary = 0.3,
        statPassives = {
            spd = 12,
            energyRegen = 0.12
        },

        describe = function(p66) -- Line: 272, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v67 = 12 * u1.SuperMult(p66);
            local v68 = string_format2("%d", (math.round(v67)));
            local string_format3 = string.format;
            local v69 = 0.12 * u1.SuperMult(p66) * 100;
            local v70 = string_format3("%d%%", (math.round(v69)));
            local string_format4 = string.format;
            local v71 = 0.24 * u1.SuperMult(p66) * 100;

            return string_format("Increases SPD by +%s and Energy Regen by %s. When the wearer\'s Skill targets an ally, that ally also gets +%s ATK and +%s CRIT DMG for 2 turns.", v68, v70, string_format4("%d%%", (math.round(v71))), pct(0.3, p66));
        end
    },
    {
        id = 507,
        name = "Where Moonpearls Sleep",
        rarity = 5,
        role = "Flare",
        col = 2,
        row = 3,
        limited = true,
        baseHp = 204,
        baseAtk = 56,
        baseDef = 30,
        passiveName = "Lullaby of the Undertow",
        triggerId = "followup_dmg",
        triggerBase = 0.6,
        triggerSecondary = 10,
        statPassives = {
            critRate = 0.14,
            critDmg = 0.36,
            skillDmg = 0.24
        },

        describe = function(p72) -- Line: 284, Name: describe
            -- upvalues: u1 (copy), num (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v73 = 0.14 * u1.SuperMult(p72) * 100;
            local v74 = string_format2("%d%%", (math.round(v73)));
            local string_format3 = string.format;
            local v75 = 0.36 * u1.SuperMult(p72) * 100;
            local v76 = string_format3("%d%%", (math.round(v75)));
            local string_format4 = string.format;
            local v77 = 0.24 * u1.SuperMult(p72) * 100;
            local v78 = string_format4("%d%%", (math.round(v77)));
            local string_format5 = string.format;
            local v79 = 0.6 * u1.SuperMult(p72) * 100;

            return string_format("Increases CRIT Rate by %s, CRIT DMG by %s and Skill DMG by %s. The wearer\'s Follow-Up attacks deal %s more DMG, and each one restores %s Energy to the wearer.", v74, v76, v78, string_format5("%d%%", (math.round(v79))), num(10, p72));
        end
    },
    {
        id = 508,
        name = "Where Embers Dream",
        rarity = 5,
        role = "Flare",
        col = 3,
        row = 3,
        limited = true,
        baseHp = 220,
        baseAtk = 54,
        baseDef = 34,
        passiveName = "Metamorphosis",
        triggerId = "break_inflict_scorched",
        triggerBase = 0.18,
        statPassives = {
            breakDmg = 0.48
        },

        describe = function(p80) -- Line: 295, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v81 = 0.48 * u1.SuperMult(p80) * 100;

            return string_format("Increases Break DMG by %s. Dealing Break or Super Break DMG inflicts Scorched for 2 turns, increasing Break DMG taken by %s and reducing SPD by 15%%.", string_format2("%d%%", (math.round(v81))), pct(0.18, p80));
        end
    },
    {
        id = 509,
        name = "First Snow Together",
        rarity = 5,
        role = "Bulwark",
        col = 4,
        row = 3,
        limited = true,
        baseHp = 225,
        baseAtk = 36,
        baseDef = 52,
        passiveName = "Safe and Sound",
        triggerId = "shielded_super_break",
        triggerBase = 0.12,
        statPassives = {
            defPct = 0.24,
            energyRegen = 0.1
        },

        describe = function(p82) -- Line: 306, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v83 = 0.24 * u1.SuperMult(p82) * 100;
            local v84 = string_format2("%d%%", (math.round(v83)));
            local string_format3 = string.format;
            local v85 = 0.1 * u1.SuperMult(p82) * 100;

            return string_format("Grants +%s DEF and +%s Energy Regen. While the wearer stands, shielded allies deal %s more Super Break DMG. Only the strongest copy applies.", v84, string_format3("%d%%", (math.round(v85))), pct(0.12, p82));
        end
    }
};

if PetBattleConfig.IsBattlePet(17114) then
    table.insert(v86, {
        id = 510,
        name = "May You Dream Again",
        rarity = 5,
        role = "Mender",
        col = 5,
        row = 3,
        limited = true,
        baseHp = 250,
        baseAtk = 33,
        baseDef = 45,
        passiveName = "Lanternlight",
        triggerId = "ult_refund_sp",
        triggerBase = 1,
        statPassives = {
            hpPct = 0.18,
            healBoost = 0.12
        },

        describe = function(p87: number) -- Line: 319, Name: describe
            -- upvalues: u1 (copy), pct (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v88 = 0.18 * u1.SuperMult(p87) * 100;

            return string_format("Grants +%s Max HP and +%s Outgoing Healing. Using an Ultimate restores 1 SP to the team.", string_format2("%d%%", (math.round(v88))), pct(0.12, p87));
        end
    });
end;

if PetBattleConfig.IsBattlePet(17116) then
    table.insert(v86, {
        id = 511,
        name = "Until the Last Heartbeat",
        rarity = 5,
        role = "Beacon",
        col = 0,
        row = 4,
        limited = true,
        baseHp = 255,
        baseAtk = 38,
        baseDef = 39,
        passiveName = "Second Pulse",
        triggerId = "followup_dmg",
        triggerBase = 0.36,
        triggerSecondary = 6,
        statPassives = {
            hpPct = 0.18
        },

        describe = function(p89: number) -- Line: 332, Name: describe
            -- upvalues: u1 (copy), num (copy)
            local string_format = string.format;
            local string_format2 = string.format;
            local v90 = 0.18 * u1.SuperMult(p89) * 100;
            local v91 = string_format2("%d%%", (math.round(v90)));
            local string_format3 = string.format;
            local v92 = 0.36 * u1.SuperMult(p89) * 100;

            return string_format("Grants +%s Max HP and +%s follow-up damage. Each follow-up restores %s Energy to the wearer.", v91, string_format3("%d%%", (math.round(v92))), num(6, p89));
        end
    });
end;

local u93 = {};
local u94 = {
    [3] = {},
    [4] = {},
    [5] = {}
};
local u95 = {
    Flare = 301,
    Mender = 302,
    Bulwark = 303,
    Beacon = 304
};

for _, v in ipairs(v86) do
    u93[v.id] = v;

    if not v.limited then
        table.insert(u94[v.rarity], v);
    end;
end;

u1.LIST = table.freeze(v86);
u1.BY_RARITY = u94;

function u1.Get(p96) -- Line: 355
    -- upvalues: u93 (copy)
    if typeof(p96) == "number" then
        return u93[math.floor(p96)];
    end;

    return nil;
end;

function u1.StarterForRole(p97) -- Line: 359
    -- upvalues: u95 (copy)
    return u95[p97] or 301;
end;

function u1.StatsAt(p98: number, p99: number) -- Line: 364
    -- upvalues: u93 (copy), u1 (copy)
    local v100 = u93[p98];

    if not v100 then
        return 0, 0, 0;
    end;

    local math_floor_ret = math.floor(p99);
    local v101 = (math.clamp(math_floor_ret, 1, u1.MAX_LEVEL) - 1) * 0.042 + 1;

    return math.floor(v100.baseHp * v101 + 0.5), math.floor(v100.baseAtk * v101 + 0.5), math.floor(v100.baseDef * v101 + 0.5);
end;

function u1.LevelCrystalCost(p102: number, p103: number) -- Line: 375
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p102);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, u1.MAX_LEVEL - 1);
    local v104 = (math.floor(math_clamp_ret / 5) * 2 + 3) * (p103 >= 5 and 1.35 or (p103 == 4 and 1.1 or 0.85)) + 0.5;
    local math_floor_ret2 = math.floor(v104);

    return math.max(2, math_floor_ret2);
end;

function u1.BulkCrystalCost(p105: number, p106: number, p107: number) -- Line: 382
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p105);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, u1.MAX_LEVEL);
    local MAX_LEVEL = u1.MAX_LEVEL;
    local math_floor_ret2 = math.floor(p107);
    local v108 = math_clamp_ret + math.max(1, math_floor_ret2);
    local math_min_ret = math.min(MAX_LEVEL, v108);
    local v109 = 0;

    for i = math_clamp_ret, math_min_ret - 1 do
        v109 = v109 + u1.LevelCrystalCost(i, p106);
        local _ = i;
    end;

    return v109, math_min_ret - math_clamp_ret;
end;

function u1.Roll(p110: number) -- Line: 393
    -- upvalues: u94 (copy)
    local v111 = u94[p110] or u94[3];

    return v111[math.random(1, #v111)];
end;

return u1;