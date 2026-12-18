-- Decompiled with Potassium's decompiler.

local u1 = {
    BURST_FULL = 100,
    BURST_PER_ACTION = 25,
    TO_UNLOCK = 3,
    FAMILIES = table.freeze({ {
            key = "ember",
            name = "Ember Crown",
            about = "CRIT and Ultimates",
            lean = "Flare",
            element = "Fire",
            burst = "Starfall",
            burstText = "Hits every enemy for 180% of your strongest pet\'s ATK. Always a CRIT."
        }, {
            key = "fault",
            name = "Faultline",
            about = "Weakness Break",
            lean = nil,
            element = "Earth",
            burst = "Quake",
            burstText = "30 Toughness damage to every enemy, whatever its weakness, and delays them 20%."
        }, {
            key = "bastion",
            name = "Bastion",
            about = "Shields and payback",
            lean = "Bulwark",
            element = "Earth",
            burst = "Rampart",
            burstText = "Every pet gets a shield of 40% Max HP."
        }, {
            key = "bloom",
            name = "Bloom",
            about = "Healing",
            lean = "Mender",
            element = "Water",
            burst = "Wellspring",
            burstText = "Heals every pet 40% Max HP and removes all debuffs."
        }, {
            key = "chime",
            name = "Windchime",
            about = "Speed, SP and teamwork",
            lean = "Beacon",
            element = "Air",
            burst = "Crescendo",
            burstText = "Every pet acts 50% sooner, and +1 SP."
        } })
};
local u2 = {};

for _, v in ipairs(u1.FAMILIES) do
    u2[v.key] = v;
end;

local v3 = {
    {
        id = "kindling",
        family = "ember",
        stars = 1,
        name = "Kindling",
        text = "All pets +8% CRIT Rate.",
        plus = "All pets +12% CRIT Rate.",
        v = { 0.08 },
        vp = { 0.12 }
    },
    {
        id = "hot_hands",
        family = "ember",
        stars = 1,
        name = "Hot Hands",
        text = "Basic attacks give 5 more Energy.",
        plus = "Basic attacks give 8 more Energy.",
        v = { 5 },
        vp = { 8 }
    },
    {
        id = "flashpoint",
        family = "ember",
        stars = 2,
        name = "Flashpoint",
        text = "Ultimates ignore 20% of the target\'s DEF.",
        plus = "Ultimates ignore 30% of the target\'s DEF.",
        v = { 0.2 },
        vp = { 0.3 }
    },
    {
        id = "second_wind",
        family = "ember",
        stars = 2,
        name = "Second Wind",
        text = "Knocking out an enemy gives that pet +20% ATK for 2 turns.",
        plus = "Knocking out an enemy gives that pet +30% ATK for 2 turns.",
        v = { 0.2 },
        vp = { 0.3 }
    },
    {
        id = "crown_of_cinders",
        family = "ember",
        stars = 3,
        name = "Crown of Cinders",
        text = "After an Ultimate: 30% of its Energy back and +40% CRIT DMG for 2 turns.",
        plus = "After an Ultimate: 40% of its Energy back and +55% CRIT DMG for 2 turns.",
        v = { 0.3, 0.4 },
        vp = { 0.4, 0.55 }
    },
    {
        id = "encore",
        family = "ember",
        stars = 3,
        name = "Encore",
        text = "Knocking out an enemy on your turn: that pet acts again right away, and +1 SP.",
        plus = "Knocking out an enemy on your turn: that pet acts again right away, +1 SP and +10 Energy.",
        v = { 0 },
        vp = { 10 }
    },
    {
        id = "hairline",
        family = "fault",
        stars = 1,
        name = "Hairline",
        text = "+25% Toughness damage.",
        plus = "+35% Toughness damage.",
        v = { 0.25 },
        vp = { 0.35 }
    },
    {
        id = "afterburn",
        family = "fault",
        stars = 1,
        name = "Afterburn",
        text = "Burn and Wind Shear last 1 turn longer.",
        plus = "Burn and Wind Shear last 1 turn longer and hurt 20% more.",
        v = { 1, 1 },
        vp = { 1, 1.2 }
    },
    {
        id = "aftershock",
        family = "fault",
        stars = 2,
        name = "Aftershock",
        text = "Breaking a weakness delays that enemy 25% more.",
        plus = "Breaking a weakness delays that enemy 40% more.",
        v = { 0.25 },
        vp = { 0.4 }
    },
    {
        id = "spreading_crack",
        family = "fault",
        stars = 2,
        name = "Spreading Crack",
        text = "When an enemy is Broken, the others take 30% of the Break damage.",
        plus = "When an enemy is Broken, the others take 45% of the Break damage.",
        v = { 0.3 },
        vp = { 0.45 }
    },
    {
        id = "shatterpoint",
        family = "fault",
        stars = 3,
        name = "Shatterpoint",
        text = "Breaking a weakness on your turn: that pet acts again right away, and +1 SP.",
        plus = "Breaking a weakness on your turn: that pet acts again right away, +1 SP and +10 Energy.",
        v = { 0 },
        vp = { 10 }
    },
    {
        id = "fault_echo",
        family = "fault",
        stars = 3,
        name = "Fault Echo",
        text = "Broken enemies take 35% more damage from your pets.",
        plus = "Broken enemies take 50% more damage from your pets.",
        v = { 0.35 },
        vp = { 0.5 }
    },
    {
        id = "mortar",
        family = "bastion",
        stars = 1,
        name = "Mortar",
        text = "Shields are 20% stronger.",
        plus = "Shields are 30% stronger.",
        v = { 0.2 },
        vp = { 0.3 }
    },
    {
        id = "steady_stance",
        family = "bastion",
        stars = 1,
        name = "Steady Stance",
        text = "Shielded pets take 12% less damage.",
        plus = "Shielded pets take 18% less damage.",
        v = { 0.12 },
        vp = { 0.18 }
    },
    {
        id = "opening_guard",
        family = "bastion",
        stars = 2,
        name = "Opening Guard",
        text = "Battle start: every pet gets a shield of 15% Max HP.",
        plus = "Battle start: every pet gets a shield of 22% Max HP.",
        v = { 0.15 },
        vp = { 0.22 }
    },
    {
        id = "spiked_wall",
        family = "bastion",
        stars = 2,
        name = "Spiked Wall",
        text = "When a shielded pet is hit, the attacker takes 50% of the shield it broke through.",
        plus = "When a shielded pet is hit, the attacker takes 75% of the shield it broke through.",
        v = { 0.5 },
        vp = { 0.75 }
    },
    {
        id = "starforge_quake",
        family = "bastion",
        stars = 3,
        name = "Starforge Quake",
        text = "When a pet\'s shield breaks, it bursts on every enemy for 120% of that pet\'s DEF.",
        plus = "When a pet\'s shield breaks, it bursts on every enemy for 160% of that pet\'s DEF.",
        v = { 1.2 },
        vp = { 1.6 }
    },
    {
        id = "shield_wall",
        family = "bastion",
        stars = 3,
        name = "Shield Wall",
        text = "Every 3rd turn your pets take, every pet gets a shield of 20% Max HP (stacks up to 40%).",
        plus = "Every 3rd turn your pets take, every pet gets a shield of 25% Max HP (stacks up to 50%).",
        v = { 0.2, 0.4 },
        vp = { 0.25, 0.5 }
    },
    {
        id = "sprout",
        family = "bloom",
        stars = 1,
        name = "Sprout",
        text = "+15% Heal Boost.",
        plus = "+25% Heal Boost.",
        v = { 0.15 },
        vp = { 0.25 }
    },
    {
        id = "morning_dew",
        family = "bloom",
        stars = 1,
        name = "Morning Dew",
        text = "At the start of each pet\'s turn, it heals 4% Max HP.",
        plus = "At the start of each pet\'s turn, it heals 6% Max HP.",
        v = { 0.04 },
        vp = { 0.06 }
    },
    {
        id = "overgrowth",
        family = "bloom",
        stars = 2,
        name = "Overgrowth",
        text = "Healing past full HP turns into a shield, up to 20% Max HP.",
        plus = "Healing past full HP turns into a shield, up to 30% Max HP.",
        v = { 0.2 },
        vp = { 0.3 }
    },
    {
        id = "root_cure",
        family = "bloom",
        stars = 2,
        name = "Root Cure",
        text = "Every heal also removes 1 debuff.",
        plus = "Every heal also removes 1 debuff and gives 5 Energy.",
        v = { 0 },
        vp = { 5 }
    },
    {
        id = "dewdrop_pool",
        family = "bloom",
        stars = 3,
        name = "Dewdrop Pool",
        text = "Healing fills a pool. Your next attack adds 50% of the pool as damage.",
        plus = "Healing fills a pool. Your next attack adds 75% of the pool as damage.",
        v = { 0.5 },
        vp = { 0.75 }
    },
    {
        id = "second_spring",
        family = "bloom",
        stars = 3,
        name = "Second Spring",
        text = "Once per battle per pet: a knockout leaves it standing and heals it 30% Max HP.",
        plus = "Once per battle per pet: a knockout leaves it standing and heals it 45% Max HP.",
        v = { 0.3 },
        vp = { 0.45 }
    },
    {
        id = "tailwind",
        family = "chime",
        stars = 1,
        name = "Tailwind",
        text = "All pets +8 SPD.",
        plus = "All pets +12 SPD.",
        v = { 8 },
        vp = { 12 }
    },
    {
        id = "spare_spark",
        family = "chime",
        stars = 1,
        name = "Spare Spark",
        text = "Battles start with +1 SP.",
        plus = "Battles start with +2 SP.",
        v = { 1 },
        vp = { 2 }
    },
    {
        id = "relay",
        family = "chime",
        stars = 2,
        name = "Relay",
        text = "After a Skill, the next pet in line acts 15% sooner.",
        plus = "After a Skill, the next pet in line acts 25% sooner.",
        v = { 0.15 },
        vp = { 0.25 }
    },
    {
        id = "chorus",
        family = "chime",
        stars = 2,
        name = "Chorus",
        text = "When a pet uses its Ultimate, the others get 10 Energy.",
        plus = "When a pet uses its Ultimate, the others get 15 Energy.",
        v = { 10 },
        vp = { 15 }
    },
    {
        id = "harmony",
        family = "chime",
        stars = 3,
        name = "Harmony",
        text = "Every 3rd Skill: +1 SP and every pet +15% ATK for 1 turn.",
        plus = "Every 2nd Skill: +1 SP and every pet +15% ATK for 1 turn.",
        v = { 3, 0.15 },
        vp = { 2, 0.15 }
    },
    {
        id = "grand_overture",
        family = "chime",
        stars = 3,
        name = "Grand Overture",
        text = "Battle start: every pet acts 40% sooner. After each Ultimate: 10% sooner.",
        plus = "Battle start: every pet acts 60% sooner. After each Ultimate: 15% sooner.",
        v = { 0.4, 0.1 },
        vp = { 0.6, 0.15 }
    }
};
local u4 = {};

for _, v in ipairs(v3) do
    assert(not u4[v.id], "duplicate Blessing " .. v.id);
    assert(u2[v.family], "unknown Constellation " .. v.family);
    u4[v.id] = table.freeze(v);
end;

u1.LIST = table.freeze(v3);
u1.BATTLE_KEEPSAKES = table.freeze({
    ember_locket = {
        name = "Ember Locket",
        text = "Once per run, when the whole team would fall, everyone gets back up at 40% HP.",
        v = 0.4
    },
    hourglass_charm = {
        name = "Hourglass Charm",
        text = "Every pet acts as if it had +20 SPD on its first turn of each battle.",
        v = 20
    },
    heavy_fist = {
        name = "Heavy Fist",
        text = "Punching a monster first also takes 15% of every enemy\'s HP.",
        v = 0.15
    }
});

function u1.Get(p5) -- Line: 176
    -- upvalues: u4 (copy)
    if typeof(p5) == "string" then
        return u4[p5];
    end;

    return nil;
end;

function u1.Family(p6) -- Line: 180
    -- upvalues: u2 (copy)
    if typeof(p6) == "string" then
        return u2[p6];
    end;

    return nil;
end;

function u1.Text(p7: string, p8: boolean?) -- Line: 185
    -- upvalues: u4 (copy)
    local v9 = u4[p7];

    if not v9 then
        return "";
    end;

    if p8 then
        return v9.plus;
    end;

    return v9.text;
end;

function u1.CountFamily(p10: table, p11: string?) -- Line: 192
    -- upvalues: u4 (copy)
    if not p11 then
        return 0;
    end;

    local v12 = 0;

    for _, v in ipairs(p10) do
        local v13 = u4[v.id];

        if v13 and v13.family == p11 then
            v12 = v12 + 1;
        end;
    end;

    return v12;
end;

local function stateOf(p14) -- Line: 240
    return p14.rift;
end;

local function val(p15: table, p16: string, p17: number?) -- Line: 245
    -- upvalues: u4 (copy)
    local v18 = p15.has[p16];

    if not v18 then
        return nil;
    end;

    local v19 = u4[p16];
    local v20;

    if v18 >= 2 then
        v20 = v19.vp;
    else
        v20 = v19.v;
    end;

    return v20[p17 or 1];
end;

local function float(p21: table, p22: any, p23: any, p24: string) -- Line: 252
    local emit = p21.emit;
    local v25 = {
        kind = "rift"
    };
    local v26;

    if p23 then
        v26 = p23.key;
    else
        v26 = nil;
    end;

    v25.target = v26;
    v25.label = p24;
    emit(p22, v25);
end;

local function strike(p27: table, p28: any, p29: any, p30: any, p31: number, p32: string, p33: number?, p34: boolean?) -- Line: 257
    if not p30.alive or p31 <= 0 then
        return;
    end;

    local v35 = 200 / (200 + p27.effectiveDef(p30));
    p27.applyDamage(p28, p29, p30, p31 * v35, p32, p34 == true, p33 or 0, false);
end;

local function grantSp(p36: any, p37: number) -- Line: 263
    if p37 <= 0 then
        return;
    end;

    p36.sp = math.clamp(p36.sp + p37, 0, p36.maxSp);
    table.insert(p36.events, {
        kind = "sp",
        amount = p37
    });
end;

function u1.ShieldMul(p38) -- Line: 269
    -- upvalues: u4 (copy)
    local mortar = p38.rift.has.mortar;
    local v39;

    if mortar then
        local mortar2 = u4.mortar;
        local v40;

        if mortar >= 2 then
            v40 = mortar2.vp;
        else
            v40 = mortar2.v;
        end;

        v39 = v40[1];
    else
        v39 = nil;
    end;

    return 1 + (v39 or 0);
end;

local function giveShield(p41: table, p42: any, p43: any, p44: number, p45: number?) -- Line: 274
    if not p43.alive or p44 <= 0 then
        return;
    end;

    local shield = p43.shield;
    local v46 = shield + p44;

    if p45 then
        local math_min_ret = math.min(v46, p45);
        v46 = math.max(shield, math_min_ret);
    end;

    local math_floor_ret = math.floor(v46 + 0.5);

    if math_floor_ret <= shield then
        return;
    end;

    p43.shield = math_floor_ret;
    p41.emit(p42, {
        kind = "shield",
        target = p43.key,
        amount = math_floor_ret - shield,
        element = p43.element
    });
end;

local function owesExtraTurn(p47: table, p48: any, p49: any, p50: number?) -- Line: 285
    if not (p49 and (p49.side == "ally" and p49.key == p47.acting)) then
        return;
    end;

    if not p47.extra[p49.key] then
        p47.extra[p49.key] = true;
        p48.sp = math.clamp(p48.sp + 1, 0, p48.maxSp);
        table.insert(p48.events, {
            kind = "sp",
            amount = 1
        });
    end;

    if p50 and p50 > 0 then
        p49.energy = math.min(p49.maxEnergy, p49.energy + p50);
    end;
end;

local function onHeal(p51: table, p52: any, p53: table, p54: any, p55: any, p56: number, p57: number) -- Line: 297
    -- upvalues: u4 (copy), giveShield (copy)
    local overgrowth = p53.has.overgrowth;
    local v58;

    if overgrowth then
        local overgrowth2 = u4.overgrowth;
        local v59;

        if overgrowth >= 2 then
            v59 = overgrowth2.vp;
        else
            v59 = overgrowth2.v;
        end;

        v58 = v59[1];
    else
        v58 = nil;
    end;

    if v58 and (p57 > 0 and p55.alive) then
        giveShield(p51, p52, p55, p57, p55.maxHp * v58);
    end;

    if p53.has.root_cure and p55.alive then
        if p51.cleanseDebuffs(p55, 1) > 0 then
            p51.emit(p52, {
                kind = "status",
                status = "Cleanse",
                label = "ROOT CURE",
                target = p55.key
            });
        end;

        local root_cure = p53.has.root_cure;
        local v60;

        if root_cure then
            local root_cure2 = u4.root_cure;
            local v61;

            if root_cure >= 2 then
                v61 = root_cure2.vp;
            else
                v61 = root_cure2.v;
            end;

            v60 = v61[1];
        else
            v60 = nil;
        end;

        local v62 = v60 or 0;

        if v62 > 0 then
            p51.gainEnergy(p55, v62);
        end;
    end;

    if p53.has.dewdrop_pool then
        local v63 = 0;

        for _, v in ipairs(p51.livingSide(p52, "ally")) do
            v63 = math.max(v63, v.maxHp);
        end;

        p53.pool = math.min(v63, p53.pool + p56 + p57);
    end;
end;

local function healUnit(p64: table, p65: any, p66: table, p67: any, p68: any, p69: number, p70: string) -- Line: 316
    -- upvalues: onHeal (copy)
    if not p68.alive or p69 <= 0 then
        return;
    end;

    local math_floor_ret = math.floor(p69 + 0.5);
    local math_max_ret = math.max(1, math_floor_ret);
    local math_max_ret2 = math.max(0, p68.hp + math_max_ret - p68.maxHp);
    p68.hp = math.min(p68.maxHp, p68.hp + math_max_ret);
    local emit = p64.emit;
    local v71 = {
        kind = "heal"
    };
    local v72;

    if p67 then
        v72 = p67.key;
    else
        v72 = nil;
    end;

    v71.actor = v72;
    v71.target = p68.key;
    v71.amount = math_max_ret;
    v71.label = p70;
    emit(p65, v71);
    onHeal(p64, p65, p66, p67, p68, math_max_ret, math_max_ret2);
end;

local u179 = {
    turnStart = function(p73: table, p74: any, p75: table, p76: any) -- Line: 330
        -- upvalues: u4 (copy), healUnit (copy), u1 (copy), giveShield (copy)
        local morning_dew = p75.has.morning_dew;
        local v77;

        if morning_dew then
            local morning_dew2 = u4.morning_dew;
            local v78;

            if morning_dew >= 2 then
                v78 = morning_dew2.vp;
            else
                v78 = morning_dew2.v;
            end;

            v77 = v78[1];
        else
            v77 = nil;
        end;

        if v77 and p76.hp < p76.maxHp then
            healUnit(p73, p74, p75, p76, p76, p76.maxHp * v77 * (1 + (p76.healBoost or 0)), "MORNING DEW");
        end;

        p75.allyTurns = p75.allyTurns + 1;
        local shield_wall = p75.has.shield_wall;
        local v79;

        if shield_wall then
            local shield_wall2 = u4.shield_wall;
            local v80;

            if shield_wall >= 2 then
                v80 = shield_wall2.vp;
            else
                v80 = shield_wall2.v;
            end;

            v79 = v80[1];
        else
            v79 = nil;
        end;

        if v79 and p75.allyTurns % 3 == 0 then
            local shield_wall2 = p75.has.shield_wall;
            local v81;

            if shield_wall2 then
                local shield_wall3 = u4.shield_wall;
                local v82;

                if shield_wall2 >= 2 then
                    v82 = shield_wall3.vp;
                else
                    v82 = shield_wall3.v;
                end;

                v81 = v82[2];
            else
                v81 = nil;
            end;

            local v83 = v81 or 0.4;
            local v84 = u1.ShieldMul(p74);
            local emit = p73.emit;
            local v85 = {
                kind = "rift",
                label = "SHIELD WALL"
            };
            local v86;

            if p76 then
                v86 = p76.key;
            else
                v86 = nil;
            end;

            v85.target = v86;
            emit(p74, v85);

            for _, v in ipairs(p73.livingSide(p74, "ally")) do
                giveShield(p73, p74, v, v.maxHp * v79 * v84, v.maxHp * v83 * v84);
            end;
        end;
    end,

    hit = function(p87: table, p88: any, p89: table, p90: any, p91: any, p92: any, p93: any) -- Line: 347
        -- upvalues: u4 (copy)
        if p91.side ~= "ally" or not p93 then
            return;
        end;

        local spiked_wall = p89.has.spiked_wall;
        local v94;

        if spiked_wall then
            local spiked_wall2 = u4.spiked_wall;
            local v95;

            if spiked_wall >= 2 then
                v95 = spiked_wall2.vp;
            else
                v95 = spiked_wall2.v;
            end;

            v94 = v95[1];
        else
            v94 = nil;
        end;

        if v94 and (p92 > 0 and (p90 and (p90.alive and p90.side == "enemy"))) then
            local emit = p87.emit;
            local v96 = {
                kind = "rift",
                label = "SPIKED WALL"
            };
            local v97;

            if p90 then
                v97 = p90.key;
            else
                v97 = nil;
            end;

            v96.target = v97;
            emit(p88, v96);
            p87.applyDamage(p88, p91, p90, p92 * v94, p91.element, false, 0, false);
        end;

        local starforge_quake = p89.has.starforge_quake;
        local v98;

        if starforge_quake then
            local starforge_quake2 = u4.starforge_quake;
            local v99;

            if starforge_quake >= 2 then
                v99 = starforge_quake2.vp;
            else
                v99 = starforge_quake2.v;
            end;

            v98 = v99[1];
        else
            v98 = nil;
        end;

        if v98 and p91.shield <= 0 then
            local emit = p87.emit;
            local v100 = {
                kind = "rift",
                label = "STARFORGE QUAKE!"
            };
            local v101;

            if p91 then
                v101 = p91.key;
            else
                v101 = nil;
            end;

            v100.target = v101;
            emit(p88, v100);
            local v102 = p87.effectiveDef(p91) * v98;

            for _, v in ipairs(p87.livingSide(p88, "enemy")) do
                local element = p91.element;

                if v.alive then
                    if v102 > 0 then
                        local v103 = 200 / (200 + p87.effectiveDef(v));
                        p87.applyDamage(p88, p91, v, v102 * v103, element, false, 0, false);
                    end;
                end;
            end;
        end;
    end,

    ["break"] = function(p104: table, p105: any, p106: table, p107: any, p108: any, p109: any, p110: any) -- Line: 364
        -- upvalues: u4 (copy), owesExtraTurn (copy)
        local aftershock = p106.has.aftershock;
        local v111;

        if aftershock then
            local aftershock2 = u4.aftershock;
            local v112;

            if aftershock >= 2 then
                v112 = aftershock2.vp;
            else
                v112 = aftershock2.v;
            end;

            v111 = v112[1];
        else
            v111 = nil;
        end;

        if v111 and p108.alive then
            p104.adjustAV(p105, p108, v111, false);
        end;

        local spreading_crack = p106.has.spreading_crack;
        local v113;

        if spreading_crack then
            local spreading_crack2 = u4.spreading_crack;
            local v114;

            if spreading_crack >= 2 then
                v114 = spreading_crack2.vp;
            else
                v114 = spreading_crack2.v;
            end;

            v113 = v114[1];
        else
            v113 = nil;
        end;

        if v113 and p109 > 0 then
            local v115 = {};

            for _, v in ipairs(p104.livingSide(p105, "enemy")) do
                if v ~= p108 then
                    table.insert(v115, v);
                end;
            end;

            if #v115 > 0 then
                local emit = p104.emit;
                local v116 = {
                    kind = "rift",
                    label = "SPREADING CRACK"
                };
                local v117;

                if p108 then
                    v117 = p108.key;
                else
                    v117 = nil;
                end;

                v116.target = v117;
                emit(p105, v116);

                for _, v in ipairs(v115) do
                    p104.applyDamage(p105, p107, v, p109 * v113, p110, false, 0, false);
                end;
            end;
        end;

        if p106.has.shatterpoint and (p107 and (p107.side == "ally" and p107.key == p106.acting)) then
            local emit = p104.emit;
            local v118 = {
                kind = "rift",
                label = "SHATTERPOINT!"
            };
            local v119;

            if p107 then
                v119 = p107.key;
            else
                v119 = nil;
            end;

            v118.target = v119;
            emit(p105, v118);
            local shatterpoint = p106.has.shatterpoint;
            local v120;

            if shatterpoint then
                local shatterpoint2 = u4.shatterpoint;
                local v121;

                if shatterpoint >= 2 then
                    v121 = shatterpoint2.vp;
                else
                    v121 = shatterpoint2.v;
                end;

                v120 = v121[1];
            else
                v120 = nil;
            end;

            owesExtraTurn(p106, p105, p107, v120);
        end;
    end,

    knockout = function(p122: table, p123: any, p124: table, p125: any, p126: any) -- Line: 388
        -- upvalues: u4 (copy), owesExtraTurn (copy)
        if not (p125 and (p125.side == "ally" and p125.alive)) then
            return;
        end;

        local second_wind = p124.has.second_wind;
        local v127;

        if second_wind then
            local second_wind2 = u4.second_wind;
            local v128;

            if second_wind >= 2 then
                v128 = second_wind2.vp;
            else
                v128 = second_wind2.v;
            end;

            v127 = v128[1];
        else
            v127 = nil;
        end;

        if v127 then
            p122.addStatus(p123, p125, "AtkUp", 2, v127, p125.atk);
        end;

        if p124.has.encore and p125.key == p124.acting then
            local emit = p122.emit;
            local v129 = {
                kind = "rift",
                label = "ENCORE!"
            };
            local v130;

            if p125 then
                v130 = p125.key;
            else
                v130 = nil;
            end;

            v129.target = v130;
            emit(p123, v129);
            local encore = p124.has.encore;
            local v131;

            if encore then
                local encore2 = u4.encore;
                local v132;

                if encore >= 2 then
                    v132 = encore2.vp;
                else
                    v132 = encore2.v;
                end;

                v131 = v132[1];
            else
                v131 = nil;
            end;

            owesExtraTurn(p124, p123, p125, v131);
        end;
    end,

    heal = function(p133: table, p134: any, p135: table, p136: any, p137: any, p138: any, p139: any) -- Line: 400
        -- upvalues: onHeal (copy)
        onHeal(p133, p134, p135, p136, p137, p138, p139);
    end,

    attackDone = function(p140: table, p141: any, p142: table, p143: any, p144: any) -- Line: 404
        -- upvalues: u4 (copy)
        local dewdrop_pool = p142.has.dewdrop_pool;
        local v145;

        if dewdrop_pool then
            local dewdrop_pool2 = u4.dewdrop_pool;
            local v146;

            if dewdrop_pool >= 2 then
                v146 = dewdrop_pool2.vp;
            else
                v146 = dewdrop_pool2.v;
            end;

            v145 = v146[1];
        else
            v145 = nil;
        end;

        if not (v145 and (p142.pool > 0 and p143.alive)) then
            return;
        end;

        for _, v in ipairs(p144) do
            if v.alive and v.side == "enemy" then
                local v147 = p142.pool * v145;
                p142.pool = 0;
                local emit = p140.emit;
                local v148 = {
                    kind = "rift",
                    label = "DEWDROP!"
                };
                local v149;

                if v then
                    v149 = v.key;
                else
                    v149 = nil;
                end;

                v148.target = v149;
                emit(p141, v148);
                p140.applyDamage(p141, p143, v, v147, "Water", false, 0, false);

                return;
            end;
        end;
    end,

    action = function(p150: table, p151: any, p152: table, p153: any, p154: any) -- Line: 418
        -- upvalues: u4 (copy)
        if p154 == "basic" then
            local hot_hands = p152.has.hot_hands;
            local v155;

            if hot_hands then
                local hot_hands2 = u4.hot_hands;
                local v156;

                if hot_hands >= 2 then
                    v156 = hot_hands2.vp;
                else
                    v156 = hot_hands2.v;
                end;

                v155 = v156[1];
            else
                v155 = nil;
            end;

            if v155 then
                p150.gainEnergy(p153, v155);
            end;

            return;
        end;

        local relay = p152.has.relay;
        local v157;

        if relay then
            local relay2 = u4.relay;
            local v158;

            if relay >= 2 then
                v158 = relay2.vp;
            else
                v158 = relay2.v;
            end;

            v157 = v158[1];
        else
            v157 = nil;
        end;

        if v157 then
            local v159 = nil;

            for _, v in ipairs(p150.livingSide(p151, "ally")) do
                if v ~= p153 and (not v159 or v.av < v159.av) then
                    v159 = v;
                end;
            end;

            if v159 then
                p150.adjustAV(p151, v159, v157, true);
            end;
        end;

        local harmony = p152.has.harmony;
        local v160;

        if harmony then
            local harmony2 = u4.harmony;
            local v161;

            if harmony >= 2 then
                v161 = harmony2.vp;
            else
                v161 = harmony2.v;
            end;

            v160 = v161[1];
        else
            v160 = nil;
        end;

        if v160 then
            p152.skills = p152.skills + 1;
            local skills = p152.skills;
            local math_floor_ret = math.floor(v160);

            if skills % math.max(1, math_floor_ret) == 0 then
                local emit = p150.emit;
                local v162 = {
                    kind = "rift",
                    label = "HARMONY"
                };
                local v163;

                if p153 then
                    v163 = p153.key;
                else
                    v163 = nil;
                end;

                v162.target = v163;
                emit(p151, v162);
                p151.sp = math.clamp(p151.sp + 1, 0, p151.maxSp);
                table.insert(p151.events, {
                    kind = "sp",
                    amount = 1
                });
                local harmony2 = p152.has.harmony;
                local v164;

                if harmony2 then
                    local harmony3 = u4.harmony;
                    local v165;

                    if harmony2 >= 2 then
                        v165 = harmony3.vp;
                    else
                        v165 = harmony3.v;
                    end;

                    v164 = v165[2];
                else
                    v164 = nil;
                end;

                local v166 = v164 or 0.15;

                for _, v in ipairs(p150.livingSide(p151, "ally")) do
                    p150.addStatus(p151, v, "AtkUp", 1, v166, v.atk);
                end;
            end;
        end;
    end,

    ultimate = function(p167: table, p168: any, p169: table, p170: any) -- Line: 447
        -- upvalues: u4 (copy)
        local crown_of_cinders = p169.has.crown_of_cinders;
        local v171;

        if crown_of_cinders then
            local crown_of_cinders2 = u4.crown_of_cinders;
            local v172;

            if crown_of_cinders >= 2 then
                v172 = crown_of_cinders2.vp;
            else
                v172 = crown_of_cinders2.v;
            end;

            v171 = v172[1];
        else
            v171 = nil;
        end;

        if v171 and p170.alive then
            p170.energy = math.min(p170.maxEnergy, p170.energy + p170.maxEnergy * v171);
            local crown_of_cinders2 = p169.has.crown_of_cinders;
            local v173;

            if crown_of_cinders2 then
                local crown_of_cinders3 = u4.crown_of_cinders;
                local v174;

                if crown_of_cinders2 >= 2 then
                    v174 = crown_of_cinders3.vp;
                else
                    v174 = crown_of_cinders3.v;
                end;

                v173 = v174[2];
            else
                v173 = nil;
            end;

            p167.addStatus(p168, p170, "CritDmgUp", 2, v173 or 0.4, p170.atk);
        end;

        local chorus = p169.has.chorus;
        local v175;

        if chorus then
            local chorus2 = u4.chorus;
            local v176;

            if chorus >= 2 then
                v176 = chorus2.vp;
            else
                v176 = chorus2.v;
            end;

            v175 = v176[1];
        else
            v175 = nil;
        end;

        if v175 then
            for _, v in ipairs(p167.livingSide(p168, "ally")) do
                if v ~= p170 then
                    p167.gainEnergy(v, v175);
                end;
            end;
        end;

        local grand_overture = p169.has.grand_overture;
        local v177;

        if grand_overture then
            local grand_overture2 = u4.grand_overture;
            local v178;

            if grand_overture >= 2 then
                v178 = grand_overture2.vp;
            else
                v178 = grand_overture2.v;
            end;

            v177 = v178[2];
        else
            v177 = nil;
        end;

        if v177 then
            for _, v in ipairs(p167.livingSide(p168, "ally")) do
                p167.adjustAV(p168, v, v177, true);
            end;
        end;
    end
};

function u1.Fire(p180: any, p181: table, p182: string, ...) -- Line: 468
    -- upvalues: u179 (copy)
    local rift = p180.rift;

    if not rift or rift.busy then
        return;
    end;

    local v183 = u179[p182];

    if not v183 then
        return;
    end;

    rift.busy = true;
    local success, result = pcall(v183, p181, p180, rift, ...);
    rift.busy = false;

    if not success then
        warn("[RiftBlessings] " .. p182 .. ": " .. tostring(result));
    end;
end;

function u1.DamageMods(p184: any, p185: any, p186: any, p187: boolean) -- Line: 483
    -- upvalues: u4 (copy)
    local rift = p184.rift;
    local v188 = 1;
    local v189 = 0;

    if p187 then
        local flashpoint = rift.has.flashpoint;
        local v190;

        if flashpoint then
            local flashpoint2 = u4.flashpoint;
            local v191;

            if flashpoint >= 2 then
                v191 = flashpoint2.vp;
            else
                v191 = flashpoint2.v;
            end;

            v190 = v191[1];
        else
            v190 = nil;
        end;

        v189 = v189 + (v190 or 0);
    end;

    if p186.broken then
        local fault_echo = rift.has.fault_echo;
        local v192;

        if fault_echo then
            local fault_echo2 = u4.fault_echo;
            local v193;

            if fault_echo >= 2 then
                v193 = fault_echo2.vp;
            else
                v193 = fault_echo2.v;
            end;

            v192 = v193[1];
        else
            v192 = nil;
        end;

        v188 = v188 + (v192 or 0);
    end;

    return v188, math.clamp(v189, 0, 0.9);
end;

function u1.ToughnessMul(p194) -- Line: 491
    -- upvalues: u4 (copy)
    local hairline = p194.rift.has.hairline;
    local v195;

    if hairline then
        local hairline2 = u4.hairline;
        local v196;

        if hairline >= 2 then
            v196 = hairline2.vp;
        else
            v196 = hairline2.v;
        end;

        v195 = v196[1];
    else
        v195 = nil;
    end;

    return 1 + (v195 or 0);
end;

function u1.TakenMul(p197) -- Line: 496
    -- upvalues: u4 (copy)
    local steady_stance = p197.rift.has.steady_stance;
    local v198;

    if steady_stance then
        local steady_stance2 = u4.steady_stance;
        local v199;

        if steady_stance >= 2 then
            v199 = steady_stance2.vp;
        else
            v199 = steady_stance2.v;
        end;

        v198 = v199[1];
    else
        v198 = nil;
    end;

    return 1 - (v198 or 0);
end;

function u1.DotMod(p200: any, p201: number, p202: number) -- Line: 501
    -- upvalues: u4 (copy)
    local rift = p200.rift;
    local afterburn = rift.has.afterburn;
    local v203;

    if afterburn then
        local afterburn2 = u4.afterburn;
        local v204;

        if afterburn >= 2 then
            v204 = afterburn2.vp;
        else
            v204 = afterburn2.v;
        end;

        v203 = v204[1];
    else
        v203 = nil;
    end;

    if not v203 then
        return p201, p202;
    end;

    local v205 = p201 + math.floor(v203);
    local afterburn2 = rift.has.afterburn;
    local v206;

    if afterburn2 then
        local afterburn3 = u4.afterburn;
        local v207;

        if afterburn2 >= 2 then
            v207 = afterburn3.vp;
        else
            v207 = afterburn3.v;
        end;

        v206 = v207[2];
    else
        v206 = nil;
    end;

    return v205, p202 * (v206 or 1);
end;

function u1.TrySave(p208: any, p209: table, p210: any) -- Line: 510
    -- upvalues: u4 (copy), u1 (copy)
    local rift = p208.rift;

    if not rift then
        return false;
    end;

    local second_spring = rift.has.second_spring;
    local v211;

    if second_spring then
        local second_spring2 = u4.second_spring;
        local v212;

        if second_spring >= 2 then
            v212 = second_spring2.vp;
        else
            v212 = second_spring2.v;
        end;

        v211 = v212[1];
    else
        v211 = nil;
    end;

    if not v211 or rift.spring[p210.key] then
        if rift.keep.ember_locket and not rift.locketUsed then
            local v213 = 0;

            for _, v in ipairs(p209.livingSide(p208, "ally")) do
                if v ~= p210 then
                    v213 = v213 + 1;
                end;
            end;

            if v213 == 0 then
                rift.locketUsed = true;
                local v = u1.BATTLE_KEEPSAKES.ember_locket.v;

                for _, v2 in ipairs(p208.allyKeys) do
                    local v214 = p208.units[v2];

                    if v214 then
                        v214.alive = true;
                        local math_floor_ret = math.floor(v214.maxHp * v + 0.5);
                        v214.hp = math.max(1, math_floor_ret);
                        v214.statuses = {};

                        if v214 ~= p210 then
                            v214.av = p209.baseAV(v214);
                        end;

                        p209.emit(p208, {
                            kind = "revive",
                            label = "EMBER LOCKET!",
                            target = v214.key,
                            amount = v214.hp
                        });
                    end;
                end;

                return true;
            end;
        end;

        return false;
    end;

    rift.spring[p210.key] = true;
    local maxHp = p210.maxHp;
    local v215 = math.floor(p210.maxHp * v211 + 0.5) + 1;
    p210.hp = math.min(maxHp, v215);
    p209.emit(p208, {
        kind = "revive",
        label = "SECOND SPRING!",
        target = p210.key,
        amount = p210.hp
    });

    return true;
end;

function u1.Setup(p216: any, p217: table, p218: table) -- Line: 548
    -- upvalues: u4 (copy), u2 (copy), u1 (copy), giveShield (copy)
    local v219 = {};

    for _, v in ipairs(p218.blessings or {}) do
        if typeof(v) == "table" and u4[v.id] then
            v219[v.id] = math.max(v219[v.id] or 0, v.plus and 2 or 1);
        end;
    end;

    local v220 = {};

    for _, v in ipairs(p218.keepsakes or {}) do
        v220[v] = true;
    end;

    local v221;

    if p218.constellation and u2[p218.constellation] then
        v221 = p218.constellation;
    else
        v221 = nil;
    end;

    local v222 = 0;

    if v221 then
        for i in pairs(v219) do
            if u4[i].family == v221 then
                v222 = v222 + 1;
            end;
        end;
    end;

    local v223 = {
        busy = false,
        acting = nil,
        allyTurns = 0,
        skills = 0,
        pool = 0,
        has = v219,
        keep = v220,
        family = v221
    };
    local v224;

    if v221 == nil then
        v224 = false;
    else
        v224 = u1.TO_UNLOCK <= v222;
    end;

    v223.burstOn = v224;
    local v225 = tonumber(p218.burst) or 0;
    local math_floor_ret = math.floor(v225);
    v223.burst = math.clamp(math_floor_ret, 0, u1.BURST_FULL);
    v223.start = p218.start;
    v223.boss = p218.boss == true;
    v223.extra = {};
    v223.chained = {};
    v223.spring = {};
    v223.locketUsed = p218.locketUsed == true;
    p216.rift = v223;

    for i, v in ipairs(p216.allyKeys) do
        local v226 = p216.units[v];
        local v227 = p218.carry and p218.carry[i];

        if v226 and typeof(v227) == "table" then
            if typeof(v227.hp) == "number" then
                if v227.hp <= 0 then
                    v226.hp = 0;
                    v226.alive = false;
                    v226.shield = 0;
                else
                    local math_floor_ret2 = math.floor(v226.maxHp * v227.hp + 0.5);
                    v226.hp = math.clamp(math_floor_ret2, 1, v226.maxHp);
                end;
            end;

            if typeof(v227.energy) == "number" then
                v226.energy = math.clamp(v227.energy, 0, v226.maxEnergy);
            end;
        end;
    end;

    local v228 = p217.livingSide(p216, "ally");
    local kindling = v223.has.kindling;
    local v229;

    if kindling then
        local kindling2 = u4.kindling;
        local v230;

        if kindling >= 2 then
            v230 = kindling2.vp;
        else
            v230 = kindling2.v;
        end;

        v229 = v230[1];
    else
        v229 = nil;
    end;

    local sprout = v223.has.sprout;
    local v231;

    if sprout then
        local sprout2 = u4.sprout;
        local v232;

        if sprout >= 2 then
            v232 = sprout2.vp;
        else
            v232 = sprout2.v;
        end;

        v231 = v232[1];
    else
        v231 = nil;
    end;

    local tailwind = v223.has.tailwind;
    local v233;

    if tailwind then
        local tailwind2 = u4.tailwind;
        local v234;

        if tailwind >= 2 then
            v234 = tailwind2.vp;
        else
            v234 = tailwind2.v;
        end;

        v233 = v234[1];
    else
        v233 = nil;
    end;

    local v235 = v233 or 0;
    local v236 = not v220.hourglass_charm and 0 or u1.BATTLE_KEEPSAKES.hourglass_charm.v;

    for _, v in ipairs(v228) do
        if v229 then
            v.critRate = v.critRate + v229;
        end;

        if v231 then
            v.healBoost = (v.healBoost or 0) + v231;
        end;

        if v235 > 0 then
            local spd = v.spd;
            v.spd = v.spd + v235;
            v.av = v.av * (spd / v.spd);
        end;

        if v236 > 0 then
            v.av = v.av * (v.spd / (v.spd + v236));
        end;
    end;

    local v237 = u1.ShieldMul(p216);

    if v237 ~= 1 then
        for _, v in ipairs(v228) do
            if v.shield > 0 then
                v.shield = math.floor(v.shield * v237 + 0.5);
            end;
        end;
    end;

    local opening_guard = v223.has.opening_guard;
    local v238;

    if opening_guard then
        local opening_guard2 = u4.opening_guard;
        local v239;

        if opening_guard >= 2 then
            v239 = opening_guard2.vp;
        else
            v239 = opening_guard2.v;
        end;

        v238 = v239[1];
    else
        v238 = nil;
    end;

    if v238 then
        for _, v in ipairs(v228) do
            giveShield(p217, p216, v, v.maxHp * v238 * v237, v.maxHp * v238 * v237);
        end;
    end;

    local spare_spark = v223.has.spare_spark;
    local v240;

    if spare_spark then
        local spare_spark2 = u4.spare_spark;
        local v241;

        if spare_spark >= 2 then
            v241 = spare_spark2.vp;
        else
            v241 = spare_spark2.v;
        end;

        v240 = v241[1];
    else
        v240 = nil;
    end;

    if v240 then
        p216.sp = math.min(p216.maxSp, p216.sp + v240);
    end;

    local grand_overture = v223.has.grand_overture;
    local v242;

    if grand_overture then
        local grand_overture2 = u4.grand_overture;
        local v243;

        if grand_overture >= 2 then
            v243 = grand_overture2.vp;
        else
            v243 = grand_overture2.v;
        end;

        v242 = v243[1];
    else
        v242 = nil;
    end;

    if v242 then
        for _, v in ipairs(v228) do
            p217.adjustAV(p216, v, v242, true);
        end;
    end;

    if p218.start == "head_start" then
        for _, v in ipairs(p216.enemyKeys) do
            local v244 = p216.units[v];

            if v244 and v244.maxToughness > 0 then
                local math_floor_ret2 = math.floor(v244.maxToughness * 0.8 + 0.5);
                v244.toughness = math.max(1, math_floor_ret2);
            end;
        end;

        p216.sp = math.min(p216.maxSp, p216.sp + 1);
        p217.emit(p216, {
            kind = "rift",
            target = nil,
            label = "HEAD START!"
        });

        if v220.heavy_fist then
            local v = u1.BATTLE_KEEPSAKES.heavy_fist.v;

            for _, v2 in ipairs(p216.enemyKeys) do
                local v245 = p216.units[v2];

                if v245 and v245.alive then
                    local v246 = v245.hp - math.floor(v245.maxHp * v + 0.5);
                    v245.hp = math.max(1, v246);
                end;
            end;

            p217.emit(p216, {
                kind = "rift",
                target = nil,
                label = "HEAVY FIST!"
            });
        end;
    elseif p218.start == "ambushed" then
        p217.emit(p216, {
            kind = "rift",
            target = nil,
            label = "AMBUSHED!"
        });

        for _, v in ipairs(p216.enemyKeys) do
            local v247 = p216.units[v];

            if v247 and v247.alive then
                p217.adjustAV(p216, v247, 0.25, true);
            end;
        end;
    end;
end;

local function chargeBurst(p248: table) -- Line: 673
    -- upvalues: u1 (copy)
    if p248.burstOn then
        p248.burst = math.min(u1.BURST_FULL, p248.burst + u1.BURST_PER_ACTION);
    end;
end;

local function grantExtraTurn(p249: table, p250: any, p251: table, p252: any) -- Line: 679
    p252.av = 0;
    p251.chained[p252.key] = true;
    p249.emit(p250, {
        kind = "status",
        status = "Haste",
        label = "EXTRA TURN!",
        target = p252.key
    });
end;

function u1.BeginAction(p253, p254) -- Line: 686
    local rift = p253.rift;

    if rift then
        rift.acting = p254.key;
    end;
end;

function u1.EndTurn(p255: any, p256: table, p257: any) -- Line: 692
    -- upvalues: u1 (copy)
    local rift = p255.rift;

    if not rift then
        return;
    end;

    rift.acting = nil;

    if rift.burstOn then
        rift.burst = math.min(u1.BURST_FULL, rift.burst + u1.BURST_PER_ACTION);
    end;

    local v258 = rift.extra[p257.key];
    rift.extra[p257.key] = nil;

    if not (v258 and (p257.alive and not rift.chained[p257.key])) then
        rift.chained[p257.key] = nil;

        return;
    end;

    p257.av = 0;
    rift.chained[p257.key] = true;
    p256.emit(p255, {
        kind = "status",
        status = "Haste",
        label = "EXTRA TURN!",
        target = p257.key
    });
end;

function u1.AfterUltimate(p259: any, p260: table, p261: any) -- Line: 708
    -- upvalues: u1 (copy)
    local rift = p259.rift;

    if not rift then
        return;
    end;

    rift.acting = nil;

    if rift.burstOn then
        rift.burst = math.min(u1.BURST_FULL, rift.burst + u1.BURST_PER_ACTION);
    end;

    if p261.key ~= p259.activeKey and rift.extra[p261.key] then
        rift.extra[p261.key] = nil;

        if p261.alive and not rift.chained[p261.key] then
            p261.av = 0;
            rift.chained[p261.key] = true;
            p260.emit(p259, {
                kind = "status",
                status = "Haste",
                label = "EXTRA TURN!",
                target = p261.key
            });
        end;
    end;
end;

function u1.CastBurst(p262: any, p263: table) -- Line: 720
    -- upvalues: u1 (copy), u2 (copy), giveShield (copy), healUnit (copy)
    local rift = p262.rift;

    if not (rift and (rift.burstOn and rift.family)) then
        return false, "No Burst in this battle.";
    end;

    if rift.burst < u1.BURST_FULL then
        return false, "The Burst fills as your pets act.";
    end;

    local v264;

    if p262.activeKey then
        v264 = p262.units[p262.activeKey];
    else
        v264 = nil;
    end;

    if not (v264 and (v264.side == "ally" and v264.alive)) then
        return false, "Wait for your pet\'s turn.";
    end;

    local v265 = u2[rift.family];
    rift.burst = 0;
    p263.emit(p262, {
        kind = "burst",
        actor = v264.key,
        ability = v265.burst,
        element = v265.element,
        label = v265.burst
    });
    local v266 = p263.livingSide(p262, "ally");

    if rift.family == "ember" then
        for _, v in ipairs(v266) do
            if p263.effectiveAtk(v) > p263.effectiveAtk(v264) then
                v264 = v;
            end;
        end;

        local v267 = p263.effectiveAtk(v264) * 1.8 * v264.critDmg;

        for _, v in ipairs(p263.livingSide(p262, "enemy")) do
            local element = v264.element;

            if v.alive then
                if v267 > 0 then
                    local v268 = 200 / (200 + p263.effectiveDef(v));
                    p263.applyDamage(p262, v264, v, v267 * v268, element, true, 0, false);
                end;
            end;
        end;
    elseif rift.family == "fault" then
        local v269 = p263.effectiveAtk(v264) * 0.6;

        for _, v in ipairs(p263.livingSide(p262, "enemy")) do
            local v270 = v.weaknesses[1] or v264.element;

            if v.alive and v269 > 0 then
                local v271 = 200 / (200 + p263.effectiveDef(v));
                p263.applyDamage(p262, v264, v, v269 * v271, v270, false, 30, false);
            end;

            if v.alive then
                p263.adjustAV(p262, v, 0.2, false);
            end;
        end;
    elseif rift.family == "bastion" then
        local v272 = u1.ShieldMul(p262);

        for _, v in ipairs(v266) do
            local v273 = v.maxHp * 0.4 * v272;
            giveShield(p263, p262, v, v273, v273);
        end;
    elseif rift.family == "bloom" then
        for _, v in ipairs(v266) do
            if p263.cleanseDebuffs(v, 99) > 0 then
                p263.emit(p262, {
                    kind = "status",
                    status = "Cleanse",
                    label = "CLEANSED",
                    target = v.key
                });
            end;

            healUnit(p263, p262, rift, v264, v, v.maxHp * 0.4, "WELLSPRING");
        end;
    elseif rift.family == "chime" then
        for _, v in ipairs(v266) do
            if v ~= v264 then
                p263.adjustAV(p262, v, 0.5, true);
            end;
        end;

        p262.sp = math.clamp(p262.sp + 1, 0, p262.maxSp);
        table.insert(p262.events, {
            kind = "sp",
            amount = 1
        });
    end;

    return true, nil;
end;

function u1.Snapshot(p274) -- Line: 769
    -- upvalues: u2 (copy)
    local rift = p274.rift;
    local v275;

    if rift.family then
        v275 = u2[rift.family];
    else
        v275 = nil;
    end;

    local v276 = 0;

    for _ in pairs(rift.has) do
        v276 = v276 + 1;
    end;

    local v277 = {
        family = rift.family
    };
    local v278;

    if v275 then
        v278 = v275.name;
    else
        v278 = nil;
    end;

    v277.familyName = v278;
    v277.burstOn = rift.burstOn;
    v277.burst = rift.burst;
    local v279;

    if v275 then
        v279 = v275.burst;
    else
        v279 = nil;
    end;

    v277.burstName = v279;
    local v280;

    if v275 then
        v280 = v275.burstText;
    else
        v280 = nil;
    end;

    v277.burstText = v280;
    local v281;

    if v275 then
        v281 = v275.element;
    else
        v281 = nil;
    end;

    v277.element = v281;
    v277.blessings = v276;
    v277.pool = math.floor(rift.pool + 0.5);
    v277.start = rift.start;
    v277.boss = rift.boss;

    return v277;
end;

function u1.Carry(p282) -- Line: 791
    local rift = p282.rift;
    local v283 = {};

    for _, v in ipairs(p282.allyKeys) do
        local v284 = p282.units[v];

        if v284 then
            local v285 = {
                petId = v284.petId
            };
            local v286;

            if v284.alive then
                local v287 = v284.hp / math.max(1, v284.maxHp);
                v286 = math.clamp(v287, 0, 1);
            else
                v286 = 0;
            end;

            v285.hp = v286;
            v285.energy = not v284.alive and 0 or v284.energy;
            table.insert(v283, v285);
        end;
    end;

    return {
        pets = v283,
        burst = rift.burst,
        locketUsed = rift.locketUsed
    };
end;

return u1;