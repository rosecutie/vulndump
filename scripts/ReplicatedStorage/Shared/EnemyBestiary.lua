-- Decompiled with Potassium's decompiler.

require(script.Parent.PetBattleConfig);
local u1 = {};
local u2 = {
    {
        id = 18001,
        key = "cinder_wisp",
        name = "Cinder Wisp",
        tier = "normal",
        element = "Fire",
        hp = 980,
        atk = 152,
        def = 90,
        spd = 106,
        toughness = 55,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Flare Burst (AoE)",
        weaknesses = { "Water", "Earth", "Ice" },
        basic = {
            name = "Ember Spit",
            summary = "Deals 100% ATK Fire damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Flare Burst",
            summary = "Deals 110% ATK Fire damage to all pets and may inflict Burn.",
            target = "enemy_all",
            mult = 1.1,
            status = "Burn",
            statusChance = 0.65,
            statusTurns = 2
        }
    },
    {
        id = 18002,
        key = "slag_imp",
        name = "Slag Imp",
        tier = "normal",
        element = "Fire",
        hp = 1080,
        atk = 148,
        def = 102,
        spd = 100,
        toughness = 60,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Forge Frenzy (Buff)",
        weaknesses = { "Water", "Air", "Quantum" },
        basic = {
            name = "Slag Bash",
            summary = "Deals 105% ATK Fire damage to 1 pet.",
            target = "enemy_single",
            mult = 1.05
        },
        special = {
            name = "Forge Frenzy",
            summary = "Rallies its team, raising ATK by 20% for 2 turns.",
            target = "ally_all",
            status = "AtkUp",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.2
        }
    },
    {
        id = 18003,
        key = "dewdrop_slime",
        name = "Dewdrop Slime",
        tier = "normal",
        element = "Water",
        hp = 1120,
        atk = 128,
        def = 108,
        spd = 98,
        toughness = 55,
        specialEvery = 3,
        specialCondition = "ally_below_60",
        specialIntent = "Lotus Mend (Heal)",
        weaknesses = { "Earth", "Air", "Lightning", "Nature" },
        basic = {
            name = "Dew Splash",
            summary = "Deals 100% ATK Water damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Lotus Mend",
            summary = "Heals its team for 18% Max HP and cleanses 1 debuff.",
            target = "ally_all",
            healPct = 0.18,
            cleanse = 1
        }
    },
    {
        id = 18004,
        key = "rime_jelly",
        name = "Rime Jelly",
        tier = "normal",
        element = "Ice",
        hp = 1020,
        atk = 138,
        def = 100,
        spd = 104,
        toughness = 55,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Chill Drift (AoE)",
        weaknesses = { "Fire", "Earth", "Lightning" },
        basic = {
            name = "Frost Sting",
            summary = "Deals 100% ATK Ice damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Chill Drift",
            summary = "Deals 95% ATK Ice damage to all pets and delays them.",
            target = "enemy_all",
            mult = 0.95,
            delayPct = 0.15,
            status = "Freeze",
            statusChance = 0.25,
            statusTurns = 1
        }
    },
    {
        id = 18005,
        key = "bramble_golem",
        name = "Bramble Golem",
        tier = "normal",
        element = "Nature",
        hp = 1320,
        atk = 122,
        def = 148,
        spd = 90,
        toughness = 70,
        specialEvery = 3,
        specialCondition = "ally_below_60",
        specialIntent = "Bramble Ward (Shield)",
        weaknesses = { "Fire", "Air", "Ice" },
        basic = {
            name = "Boulder Knuckle",
            summary = "Deals 100% ATK Nature damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Bramble Ward",
            summary = "Shields its team for 110% DEF.",
            target = "ally_all",
            shieldPct = 1.1
        }
    },
    {
        id = 18006,
        key = "gloom_beetle",
        name = "Gloom Beetle",
        tier = "normal",
        element = "Earth",
        hp = 1240,
        atk = 134,
        def = 152,
        spd = 94,
        toughness = 65,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Shell Guard (Shield)",
        weaknesses = { "Water", "Air", "Nature" },
        basic = {
            name = "Amber Horn",
            summary = "Deals 105% ATK Earth damage to 1 pet.",
            target = "enemy_single",
            mult = 1.05
        },
        special = {
            name = "Shell Guard",
            summary = "Fortifies its own shell with a 140% DEF barrier.",
            target = "self",
            shieldPct = 1.4
        }
    },
    {
        id = 18007,
        key = "mothshade",
        name = "Mothshade",
        tier = "normal",
        element = "Quantum",
        hp = 940,
        atk = 146,
        def = 88,
        spd = 114,
        toughness = 50,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Shear Scales (AoE)",
        weaknesses = { "Fire", "Earth", "Quantum" },
        basic = {
            name = "Razor Wing",
            summary = "Deals 100% ATK Quantum damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Shear Scales",
            summary = "Deals 95% ATK Quantum damage to all pets and inflicts Wind Shear.",
            target = "enemy_all",
            mult = 0.95,
            status = "WindShear",
            statusChance = 0.75,
            statusTurns = 2
        }
    },
    {
        id = 18008,
        key = "gale_shrieker",
        name = "Gale Shrieker",
        tier = "normal",
        element = "Air",
        hp = 960,
        atk = 142,
        def = 92,
        spd = 116,
        toughness = 55,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Tailwind Shriek (Haste)",
        weaknesses = { "Fire", "Water", "Ice", "Lightning" },
        basic = {
            name = "Sonic Gust",
            summary = "Deals 100% ATK Air damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Tailwind Shriek",
            summary = "Action Advances its team by 30% and boosts SPD.",
            target = "ally_all",
            advancePct = 0.3,
            status = "SpdUp",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.15
        }
    },
    {
        id = 18009,
        key = "glacier_shardling",
        name = "Glacier Shardling",
        tier = "normal",
        element = "Ice",
        hp = 1040,
        atk = 142,
        def = 106,
        spd = 104,
        toughness = 55,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Glacier Fan (Freeze)",
        weaknesses = { "Fire", "Earth", "Lightning" },
        basic = {
            name = "Cryo Shard",
            summary = "Deals 100% ATK Ice damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Glacier Fan",
            summary = "Deals 95% ATK Ice damage to all pets, delaying them with Freeze chance.",
            target = "enemy_all",
            mult = 0.95,
            delayPct = 0.12,
            status = "Freeze",
            statusChance = 0.3,
            statusTurns = 1
        }
    },
    {
        id = 18010,
        key = "volt_sparkling",
        name = "Volt Coil-Mote",
        tier = "normal",
        element = "Lightning",
        hp = 980,
        atk = 150,
        def = 94,
        spd = 112,
        toughness = 55,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Overvolt Pulse (Shock)",
        weaknesses = { "Earth", "Ice", "Nature" },
        basic = {
            name = "Arc Zap",
            summary = "Deals 100% ATK Lightning damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Overvolt Pulse",
            summary = "Deals 100% ATK Lightning damage to all pets and may inflict Shock.",
            target = "enemy_all",
            mult = 1,
            status = "Shock",
            statusChance = 0.65,
            statusTurns = 2
        }
    },
    {
        id = 18011,
        key = "spore_sproutling",
        name = "Lantern Sporeling",
        tier = "normal",
        element = "Nature",
        hp = 1160,
        atk = 134,
        def = 118,
        spd = 98,
        toughness = 60,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Pollen Bloom (Entwine)",
        weaknesses = { "Fire", "Ice", "Air" },
        basic = {
            name = "Briar Whip",
            summary = "Deals 100% ATK Nature damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Pollen Bloom",
            summary = "Deals 95% ATK Nature damage to all pets and may inflict Entwine.",
            target = "enemy_all",
            mult = 0.95,
            status = "Entwine",
            statusChance = 0.65,
            statusTurns = 2
        }
    },
    {
        id = 18012,
        key = "void_prismite",
        name = "Rift Tesseract",
        tier = "normal",
        element = "Quantum",
        hp = 1020,
        atk = 148,
        def = 96,
        spd = 110,
        toughness = 55,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Collapse Matrix (Entangle)",
        weaknesses = { "Quantum", "Lightning", "Fire" },
        basic = {
            name = "Phase Lance",
            summary = "Deals 100% ATK Quantum damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Collapse Matrix",
            summary = "Deals 95% ATK Quantum damage to all pets, delaying and Entangling them.",
            target = "enemy_all",
            mult = 0.95,
            delayPct = 0.15,
            status = "Entangled",
            statusChance = 0.55,
            statusTurns = 1
        }
    }
};
local v3 = {
    {
        id = 18101,
        key = "cinderforged_automaton",
        name = "Cinderforged Automaton",
        tier = "elite",
        element = "Fire",
        hp = 1720,
        atk = 166,
        def = 128,
        spd = 100,
        toughness = 90,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Crucible Cleave (Heavy)",
        weaknesses = { "Water", "Earth", "Ice" },
        basic = {
            name = "Furnace Smash",
            summary = "Deals 110% ATK Fire damage to 1 pet.",
            target = "enemy_single",
            mult = 1.1
        },
        special = {
            name = "Crucible Cleave",
            summary = "Locks on and unleashes 145% ATK Fire damage + Burn.",
            target = "enemy_single",
            mult = 1.45,
            status = "Burn",
            statusChance = 0.85,
            statusTurns = 2
        }
    },
    {
        id = 18102,
        key = "glacial_tideweaver",
        name = "Glacial Tideweaver",
        tier = "elite",
        element = "Ice",
        hp = 1780,
        atk = 152,
        def = 132,
        spd = 98,
        toughness = 90,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Cryo Surge (Freeze)",
        weaknesses = { "Earth", "Air", "Lightning" },
        basic = {
            name = "Undertow Lance",
            summary = "Deals 105% ATK Ice damage to 1 pet and delays them.",
            target = "enemy_single",
            mult = 1.05,
            delayPct = 0.1
        },
        special = {
            name = "Cryo Surge",
            summary = "Deals 115% ATK Ice damage to all pets with Freeze chance.",
            target = "enemy_all",
            mult = 1.15,
            status = "Freeze",
            statusChance = 0.4,
            statusTurns = 1
        }
    },
    {
        id = 18103,
        key = "basalt_sentinel",
        name = "Basalt Sentinel",
        tier = "elite",
        element = "Earth",
        hp = 1920,
        atk = 148,
        def = 168,
        spd = 92,
        toughness = 100,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Aegis Faultline (DEF Down)",
        weaknesses = { "Air", "Water", "Nature" },
        basic = {
            name = "Rune Slam",
            summary = "Deals 110% ATK Earth damage to 1 pet.",
            target = "enemy_single",
            mult = 1.1
        },
        special = {
            name = "Aegis Faultline",
            summary = "Deals 120% ATK Earth AoE and lowers DEF by 20%.",
            target = "enemy_all",
            mult = 1.2,
            status = "DefDown",
            statusChance = 0.7,
            statusTurns = 2,
            statusValue = 0.2
        }
    },
    {
        id = 18104,
        key = "tempest_harpy",
        name = "Tempest Harpy",
        tier = "elite",
        element = "Air",
        hp = 1600,
        atk = 170,
        def = 112,
        spd = 114,
        toughness = 85,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Cyclone Reckoning (AoE)",
        weaknesses = { "Fire", "Earth", "Ice" },
        basic = {
            name = "Razor Pinion",
            summary = "Deals 105% ATK Air damage and inflicts Wind Shear.",
            target = "enemy_single",
            mult = 1.05,
            status = "WindShear",
            statusChance = 0.65,
            statusTurns = 2
        },
        special = {
            name = "Cyclone Reckoning",
            summary = "Deals 125% ATK Air damage to all pets and inflicts Wind Shear.",
            target = "enemy_all",
            mult = 1.25,
            status = "WindShear",
            statusChance = 0.8,
            statusTurns = 2
        }
    },
    {
        id = 18105,
        key = "lantern_mimic",
        name = "Lantern Mimic",
        tier = "elite",
        element = "Fire",
        hp = 1680,
        atk = 160,
        def = 122,
        spd = 106,
        toughness = 85,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Siphon Glow (AoE)",
        weaknesses = { "Water", "Air", "Quantum" },
        basic = {
            name = "Lid Snap",
            summary = "Deals 110% ATK Fire damage to 1 pet.",
            target = "enemy_single",
            mult = 1.1
        },
        special = {
            name = "Siphon Glow",
            summary = "Deals 115% ATK Fire damage to all pets and delays them.",
            target = "enemy_all",
            mult = 1.15,
            delayPct = 0.15,
            status = "Burn",
            statusChance = 0.6,
            statusTurns = 2
        }
    },
    {
        id = 18106,
        key = "umbral_mirrorling",
        name = "Umbral Mirrorling",
        tier = "elite",
        element = "Quantum",
        hp = 1660,
        atk = 164,
        def = 118,
        spd = 108,
        toughness = 90,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Eclipse Verdict (Delay)",
        weaknesses = { "Fire", "Water", "Quantum", "Lightning" },
        basic = {
            name = "Shard Beam",
            summary = "Deals 105% ATK Quantum damage to 1 pet.",
            target = "enemy_single",
            mult = 1.05
        },
        special = {
            name = "Eclipse Verdict",
            summary = "Deals 120% ATK Quantum AoE and delays all pets.",
            target = "enemy_all",
            mult = 1.2,
            delayPct = 0.2
        }
    },
    {
        id = 18107,
        key = "permafrost_warden",
        name = "Permafrost Knight",
        tier = "elite",
        element = "Ice",
        hp = 1840,
        atk = 158,
        def = 154,
        spd = 96,
        toughness = 95,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Absolute Bastion (Freeze)",
        weaknesses = { "Fire", "Lightning", "Earth" },
        basic = {
            name = "Glacial Halberd",
            summary = "Deals 110% ATK Ice damage to 1 pet.",
            target = "enemy_single",
            mult = 1.1
        },
        special = {
            name = "Absolute Bastion",
            summary = "Deals 120% ATK Ice AoE, delays all pets, and may Freeze.",
            target = "enemy_all",
            mult = 1.2,
            delayPct = 0.15,
            status = "Freeze",
            statusChance = 0.4,
            statusTurns = 1
        }
    },
    {
        id = 18108,
        key = "storm_conductor",
        name = "Storm Archon",
        tier = "elite",
        element = "Lightning",
        hp = 1700,
        atk = 172,
        def = 122,
        spd = 114,
        toughness = 90,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "High-Voltage Conduit (Shock)",
        weaknesses = { "Earth", "Nature", "Ice" },
        basic = {
            name = "Tesla Arc",
            summary = "Deals 110% ATK Lightning damage to 1 pet and may inflict Shock.",
            target = "enemy_single",
            mult = 1.1,
            status = "Shock",
            statusChance = 0.55,
            statusTurns = 2
        },
        special = {
            name = "High-Voltage Conduit",
            summary = "Deals 125% ATK Lightning damage to all pets and inflicts Shock.",
            target = "enemy_all",
            mult = 1.25,
            status = "Shock",
            statusChance = 0.8,
            statusTurns = 2
        }
    },
    {
        id = 18109,
        key = "elder_thornweaver",
        name = "Elder Thornweaver",
        tier = "elite",
        element = "Nature",
        hp = 1900,
        atk = 154,
        def = 146,
        spd = 96,
        toughness = 95,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Verdant Canopy (Entwine)",
        weaknesses = { "Fire", "Ice", "Air" },
        basic = {
            name = "Thorn Lash",
            summary = "Deals 110% ATK Nature damage to 1 pet and may inflict Entwine.",
            target = "enemy_single",
            mult = 1.1,
            status = "Entwine",
            statusChance = 0.6,
            statusTurns = 2
        },
        special = {
            name = "Verdant Canopy",
            summary = "Deals 115% ATK Nature AoE with Entwine and heals itself for 10% Max HP.",
            target = "enemy_all",
            mult = 1.15,
            status = "Entwine",
            statusChance = 0.8,
            statusTurns = 2,
            selfHealPct = 0.1
        }
    },
    {
        id = 18110,
        key = "rift_architect",
        name = "Rift Architect",
        tier = "elite",
        element = "Quantum",
        hp = 1740,
        atk = 168,
        def = 126,
        spd = 110,
        toughness = 95,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Event Horizon (Entangle)",
        weaknesses = { "Quantum", "Lightning", "Water" },
        basic = {
            name = "Singularity Grasp",
            summary = "Deals 110% ATK Quantum damage to 1 pet and delays them.",
            target = "enemy_single",
            mult = 1.1,
            delayPct = 0.12
        },
        special = {
            name = "Event Horizon",
            summary = "Deals 122% ATK Quantum AoE, delaying and Entangling all pets.",
            target = "enemy_all",
            mult = 1.22,
            delayPct = 0.22,
            status = "Entangled",
            statusChance = 0.7,
            statusTurns = 1
        }
    }
};
local v4 = {
    {
        id = 18201,
        key = "ignis",
        name = "Ignis, Starforged Crucible",
        tier = "boss",
        element = "Fire",
        hp = 2300,
        atk = 178,
        def = 138,
        spd = 104,
        toughness = 120,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "ULT: Starforged Nova",
        bossUltStyle = "starforged_nova",
        bossUltLine = "COMPLETE COMBUSTION — STARFORGED NOVA!",
        summonKey = "slag_imp",
        summonMax = 2,
        weaknesses = { "Water", "Earth", "Ice" },
        basic = {
            name = "Starhammer Cleave",
            summary = "Deals 115% ATK Fire damage to 1 pet.",
            target = "enemy_single",
            mult = 1.15
        },
        special = {
            name = "Starforged Nova",
            summary = "Ignites plasma wings and slams all pets for 140% ATK Fire + Burn.",
            target = "enemy_all",
            mult = 1.4,
            status = "Burn",
            statusChance = 0.85,
            statusTurns = 2
        }
    },
    {
        id = 18202,
        key = "vespera",
        name = "Vespera, Eclipsed Tide",
        tier = "boss",
        element = "Water",
        hp = 2250,
        atk = 168,
        def = 136,
        spd = 102,
        toughness = 115,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "ULT: Drowning Eclipse",
        bossUltStyle = "drowning_eclipse",
        bossUltLine = "SINK BENEATH THE ECLIPSED TIDE!",
        summonKey = "rime_jelly",
        summonMax = 2,
        weaknesses = { "Earth", "Air", "Lightning", "Nature" },
        basic = {
            name = "Tidepiercer",
            summary = "Deals 110% ATK Water damage and delays 1 pet.",
            target = "enemy_single",
            mult = 1.1,
            delayPct = 0.12
        },
        special = {
            name = "Drowning Eclipse",
            summary = "Summons an eclipsed frost moon, dealing 135% ATK Water AoE with Freeze chance.",
            target = "enemy_all",
            mult = 1.35,
            status = "Freeze",
            statusChance = 0.5,
            statusTurns = 1
        }
    },
    {
        id = 18203,
        key = "aurelius",
        name = "Aurelius, Clockwork Arbiter",
        tier = "boss",
        element = "Earth",
        hp = 2480,
        atk = 172,
        def = 162,
        spd = 98,
        toughness = 130,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "ULT: Verdict of the Spire",
        bossUltStyle = "verdict_spire",
        bossUltLine = "THE SCALES HAVE TIPPED — FINAL VERDICT!",
        summonKey = "gloom_beetle",
        summonMax = 2,
        weaknesses = { "Fire", "Air", "Quantum" },
        basic = {
            name = "Gilded Halberd",
            summary = "Deals 115% ATK Earth damage to 1 pet.",
            target = "enemy_single",
            mult = 1.15
        },
        special = {
            name = "Verdict of the Spire",
            summary = "Calls down a celestial judgment pillar for 140% ATK Earth AoE + DEF Down.",
            target = "enemy_all",
            mult = 1.4,
            status = "DefDown",
            statusChance = 0.8,
            statusTurns = 2,
            statusValue = 0.22
        }
    },
    {
        id = 18204,
        key = "tempestra",
        name = "Tempestra, Eye of the Storm",
        tier = "boss",
        element = "Air",
        hp = 3300,
        atk = 176,
        def = 136,
        spd = 106,
        toughness = 130,
        specialEvery = 0,
        specialCondition = "cycle",
        specialIntent = "CYCLONE CRASH NEXT",
        bossUltStyle = "cyclone_crash",
        bossUltLine = "THE SKY FALLS — CYCLONE CRASH!",
        summonKey = "gale_shrieker",
        summonMax = 2,
        weaknesses = { "Fire", "Earth", "Ice" },
        basic = {
            name = "Gale Rend",
            summary = "Deals 115% ATK Air damage to 1 pet.",
            target = "enemy_single",
            mult = 1.15
        },
        special = {
            name = "Cyclone Crash",
            summary = "Stormfront arrives: 155% ATK Air damage to all pets; the Eye of the Storm takes 1.8x.",
            target = "enemy_all",
            mult = 1.55
        },
        hazard = {
            name = "Stormfront",
            spd = 50,
            spdPhase2 = 65,
            phase2Below = 0.5,
            markName = "Eye of the Storm",
            markMul = 1.8,
            addBonus = 0.25,
            ultStyle = "cyclone_crash",
            ultLine = "THE SKY FALLS — CYCLONE CRASH!",
            warnLabel = "CYCLONE CRASH NEXT",
            cancelLabel = "STORM DISPERSED!",
            phaseLabel = "THE STORM RAGES!",
            strike = {
                name = "Cyclone Crash",
                summary = "155% ATK Air damage to all pets; the Eye of the Storm takes 1.8x.",
                target = "enemy_all",
                mult = 1.55
            }
        }
    },
    {
        id = 18205,
        key = "matriarch",
        name = "Amberis, Hive Matriarch",
        tier = "boss",
        element = "Earth",
        hp = 3100,
        atk = 168,
        def = 160,
        spd = 92,
        toughness = 140,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "ULT: Amber Entomb",
        bossUltStyle = "amber_entomb",
        bossUltLine = "KNEEL BEFORE THE HIVE!",
        summonKey = "basalt_sentinel",
        summonMax = 2,
        summonOnStart = true,
        summonScale = 0.55,
        weaknesses = { "Fire", "Air", "Nature" },
        basic = {
            name = "Mandible Crush",
            summary = "Deals 115% ATK Earth damage to 1 pet.",
            target = "enemy_single",
            mult = 1.15
        },
        special = {
            name = "Amber Entomb",
            summary = "Floods the field with molten amber: 140% ATK Earth damage to all pets and DEF Down.",
            target = "enemy_all",
            mult = 1.4,
            status = "DefDown",
            statusChance = 0.75,
            statusTurns = 2,
            statusValue = 0.2
        },
        royalGuard = {
            reduce = 0.5,
            toughReduce = 0.5,
            exposedTurns = 2,
            exposedBonus = 0.25
        }
    },
    {
        id = 18206,
        key = "siren",
        name = "Nerissa, Tidecaller Siren",
        tier = "boss",
        element = "Water",
        hp = 2800,
        atk = 174,
        def = 130,
        spd = 108,
        toughness = 120,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "ULT: Abyssal Aria",
        bossUltStyle = "abyssal_aria",
        bossUltLine = "HEAR THE SONG OF THE DEEP!",
        summonKey = "glacial_tideweaver",
        summonMax = 2,
        summonOnStart = true,
        summonScale = 0.55,
        weaknesses = { "Earth", "Air", "Lightning" },
        basic = {
            name = "Undertow Note",
            summary = "Deals 115% ATK Water damage to 1 pet.",
            target = "enemy_single",
            mult = 1.15
        },
        special = {
            name = "Abyssal Aria",
            summary = "Sings the deep awake: 135% ATK Water damage to all pets with a Freeze chance.",
            target = "enemy_all",
            mult = 1.35,
            status = "Freeze",
            statusChance = 0.35,
            statusTurns = 1
        },
        choir = {
            heal = 0.03
        }
    }
};
local v5 = {
    {
        id = 18301,
        key = "hollow_warden",
        name = "The Hollow Warden",
        tier = "weekly",
        element = "Earth",
        hp = 2400,
        atk = 172,
        def = 148,
        spd = 96,
        toughness = 125,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "ULT: Toll of the Hollow",
        bossUltStyle = "hollow_bell",
        bossUltLine = "HEAR THE TOLL OF EXTINGUISHED LANTERNS!",
        summonKey = "extinguished_lantern",
        summonMax = 2,
        weaknesses = { "Fire", "Air", "Quantum" },
        basic = {
            name = "Gate Slam",
            summary = "Deals 115% ATK Earth damage to 1 pet.",
            target = "enemy_single",
            mult = 1.15
        },
        special = {
            name = "Toll of the Hollow",
            summary = "Shatters its chains and tolls the Gate-Bell for 140% ATK Earth AoE + DEF Down.",
            target = "enemy_all",
            mult = 1.4,
            status = "DefDown",
            statusChance = 0.75,
            statusTurns = 2,
            statusValue = 0.22
        }
    },
    {
        id = 18302,
        key = "nyx_solis",
        name = "Nyx-Solis, Star-Eater",
        tier = "weekly",
        element = "Air",
        hp = 2500,
        atk = 178,
        def = 138,
        spd = 108,
        toughness = 135,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "ULT: Supernova Cataclysm",
        bossUltStyle = "supernova_eclipse",
        bossUltLine = "DEVOUR THE STARS — SUPERNOVA CATACLYSM!",
        summonKey = "eclipse_shard",
        summonMax = 2,
        weaknesses = { "Fire", "Water", "Earth" },
        basic = {
            name = "Aurora Comet",
            summary = "Deals 115% ATK Air damage and inflicts Wind Shear.",
            target = "enemy_single",
            mult = 1.15,
            status = "WindShear",
            statusChance = 0.7,
            statusTurns = 2
        },
        special = {
            name = "Supernova Cataclysm",
            summary = "Unfurls stained-glass aurora wings for 145% ATK cosmic AoE + Action Delay.",
            target = "enemy_all",
            mult = 1.45,
            delayPct = 0.2,
            status = "WindShear",
            statusChance = 0.85,
            statusTurns = 2
        }
    }
};
local v6 = {
    {
        id = 18311,
        key = "extinguished_lantern",
        name = "Extinguished Lantern",
        tier = "elite",
        element = "Air",
        hp = 1220,
        atk = 148,
        def = 105,
        spd = 110,
        toughness = 65,
        specialEvery = 3,
        specialCondition = "ally_below_60",
        specialIntent = "Lantern Out (Shield)",
        weaknesses = { "Water", "Earth" },
        basic = {
            name = "Ghost Wisp",
            summary = "Deals 100% ATK Air damage to 1 pet.",
            target = "enemy_single",
            mult = 1
        },
        special = {
            name = "Lantern Out",
            summary = "Shields the Warden\'s team for 120% DEF.",
            target = "ally_all",
            shieldPct = 1.2
        }
    },
    {
        id = 18312,
        key = "eclipse_shard",
        name = "Eclipse Shard",
        tier = "elite",
        element = "Fire",
        hp = 1260,
        atk = 152,
        def = 108,
        spd = 106,
        toughness = 65,
        specialEvery = 3,
        specialCondition = "cycle",
        specialIntent = "Starlight Surge (Buff)",
        weaknesses = { "Water", "Earth" },
        basic = {
            name = "Plasma Lance",
            summary = "Deals 105% ATK Fire damage to 1 pet.",
            target = "enemy_single",
            mult = 1.05
        },
        special = {
            name = "Starlight Surge",
            summary = "Empowers its team with +22% ATK and 25% Action Advance.",
            target = "ally_all",
            advancePct = 0.25,
            status = "AtkUp",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.22
        }
    }
};
u1.NORMAL = table.freeze(u2);
u1.ELITE = table.freeze(v3);
u1.BOSS = table.freeze(v4);
u1.WEEKLY = table.freeze(v5);
u1.ADDS = table.freeze(v6);
local u7 = {};
local u8 = {};
local v9 = {
    Fire = {},
    Water = {},
    Earth = {},
    Air = {},
    Ice = {},
    Lightning = {},
    Nature = {},
    Quantum = {}
};
local v10 = {
    Fire = {},
    Water = {},
    Earth = {},
    Air = {},
    Ice = {},
    Lightning = {},
    Nature = {},
    Quantum = {}
};

for _, v in ipairs(u2) do
    u7[v.key] = v;
    u8[v.id] = v;
    table.insert(v9[v.element], v);
end;

for _, v in ipairs(v3) do
    u7[v.key] = v;
    u8[v.id] = v;
    table.insert(v10[v.element], v);
end;

for _, v in ipairs({ v4, v5, v6 }) do
    for _, v2 in ipairs(v) do
        u7[v2.key] = v2;
        u8[v2.id] = v2;
    end;
end;

u1.NORMAL_BY_ELEMENT = v9;
u1.ELITE_BY_ELEMENT = v10;
u1.CHAMPION = {
    hpMul = 2.5,
    toughMul = 1.5
};
u1.CHAMPION_TRAITS = table.freeze({ "bulwark", "regen", "hasty", "vengeful", "warded" });
u1.TRAIT_INFO = table.freeze({
    bulwark = {
        name = "Bulwark",
        summary = "Starts behind a big shield and shields again every 3rd turn."
    },
    regen = {
        name = "Regenerating",
        summary = "Heals 6% of its HP at the start of each turn unless it\'s Broken."
    },
    hasty = {
        name = "Hasty",
        summary = "25% faster, and every 3rd turn it acts twice in a row."
    },
    vengeful = {
        name = "Vengeful",
        summary = "When it falls it lashes out at your whole team."
    },
    warded = {
        name = "Warded",
        summary = "Takes half damage from anything that isn\'t its Weakness."
    }
});
u1.CHAMPION_RIFT = {
    live = true,
    minPower = 5,
    chance = 0.25
};

function u1.ChampionKey(p11: string, p12: string) -- Line: 456
    return "champion:" .. p12 .. ":" .. p11;
end;

function u1.ParseKey(p13) -- Line: 461
    -- upvalues: u1 (copy)
    if typeof(p13) == "string" and string.sub(p13, 1, 9) == "champion:" then
        local string_match_ret, v14 = string.match(p13, "^champion:([%w_]+):([%w_]+)$");

        if string_match_ret and (v14 and u1.TRAIT_INFO[string_match_ret]) then
            return v14, string_match_ret;
        end;
    end;

    return p13, nil;
end;

function u1.Get(p15) -- Line: 469
    -- upvalues: u1 (copy), u7 (copy), u8 (copy)
    local v16 = u1.ParseKey(p15);

    if typeof(v16) == "string" then
        return u7[v16];
    end;

    if typeof(v16) == "number" then
        return u8[v16];
    end;

    return nil;
end;

function u1.Build(p17: any, p18: number, p19: number, p20: string?) -- Line: 479
    -- upvalues: u1 (copy), u2 (copy)
    local v21 = u1.Get(p17) or u2[1];
    local _, v22 = u1.ParseKey(p17);
    local v23 = {
        id = v21.id,
        name = v21.name .. (p20 or ""),
        element = v21.element,
        hp = math.round(v21.hp * p18),
        atk = math.round(v21.atk * p18),
        def = math.round(v21.def * p18),
        spd = v21.spd,
        toughness = v21.toughness,
        weaknesses = table.clone(v21.weaknesses),
        effectRes = p19,
        basic = v21.basic,
        special = v21.special,
        specialEvery = v21.specialEvery,
        specialCondition = v21.specialCondition,
        specialIntent = v21.specialIntent,
        bossUltStyle = v21.bossUltStyle,
        bossUltLine = v21.bossUltLine,
        summonKey = v21.summonKey,
        summonMax = v21.summonMax
    };
    local v24;

    if v21.summonKey then
        v24 = p18 * (v21.summonScale or 0.72);
    else
        v24 = nil;
    end;

    v23.summonPower = v24;

    if not v21.summonKey then
        p19 = nil;
    end;

    v23.summonRes = p19;
    v23.hazard = v21.hazard;
    v23.summonOnStart = v21.summonOnStart;
    v23.royalGuard = v21.royalGuard;
    v23.choir = v21.choir;
    v23.champion = v22;

    if v22 then
        v23.hp = math.round(v23.hp * u1.CHAMPION.hpMul);
        v23.toughness = math.round(v23.toughness * u1.CHAMPION.toughMul);

        if v22 == "hasty" then
            v23.spd = math.round(v23.spd * 1.25);
        end;
    end;

    return v23;
end;

return u1;