-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
local u3 = {};

local function card(p4: number, p5: string, p6: string, p7: number, p8: string, p9: number?, p10: boolean?) -- Line: 12
    -- upvalues: u2 (copy), u3 (copy)
    u2[p4] = {
        id = p4,
        name = p5,
        element = p6,
        damage = p7,
        description = p8,
        recharge = p9 or 1
    };

    if not p10 then
        table.insert(u3, p4);
    end;

    return p4;
end;

u2[2292] = {
    id = 2292,
    name = "Heat Vision",
    element = "Fire",
    damage = 1,
    description = "Deal 1 damage.",
    recharge = 1
};
table.insert(u3, 2292);
u2[2294] = {
    id = 2294,
    name = "Incinerate",
    element = "Fire",
    damage = 1,
    description = "Deal 1 damage, or 2 against Muscle.",
    recharge = 1
};
table.insert(u3, 2294);
local u11 = 2294;
u2[2296] = {
    id = 2296,
    name = "Flame On!",
    element = "Fire",
    damage = 0,
    description = "Heal 1. Burn attackers for 1 for 4 turns.",
    recharge = 1
};
table.insert(u3, 2296);
local u12 = 2296;
u2[2298] = {
    id = 2298,
    name = "Liquify",
    element = "Fire",
    damage = 1,
    description = "Deal 1. Melt the foe\'s card until you melt another.",
    recharge = 1
};
table.insert(u3, 2298);
local u13 = 2298;
u2[2300] = {
    id = 2300,
    name = "Overheat",
    element = "Fire",
    damage = 0,
    description = "Next turn Fire deals +1 and ignores Ice counters.",
    recharge = 1
};
table.insert(u3, 2300);
local u14 = 2300;
u2[2304] = {
    id = 2304,
    name = "Death Ray",
    element = "Fire",
    damage = 3,
    description = "Deal 3 damage.",
    recharge = 1
};
local v15 = 2304;
u2[2308] = {
    id = 2308,
    name = "Ice Shards",
    element = "Ice",
    damage = 1,
    description = "Deal 1 damage.",
    recharge = 1
};
table.insert(u3, 2308);
local v16 = 2308;
u2[2310] = {
    id = 2310,
    name = "Frost Breath",
    element = "Ice",
    damage = 0,
    description = "The foe can only play Fire next turn.",
    recharge = 1
};
table.insert(u3, 2310);
local u17 = 2310;
u2[2312] = {
    id = 2312,
    name = "Ice Barrier",
    element = "Ice",
    damage = 0,
    description = "Block the next hit except Lightning.",
    recharge = 1
};
table.insert(u3, 2312);
local u18 = 2312;
u2[2314] = {
    id = 2314,
    name = "Puddle",
    element = "Ice",
    damage = 0,
    description = "For 3 turns, the foe loses 1 life for playing Lightning.",
    recharge = 1
};
table.insert(u3, 2314);
local u19 = 2314;
u2[2316] = {
    id = 2316,
    name = "Frozen Mirror",
    element = "Ice",
    damage = 1,
    description = "Deal 1 and reflect a Fire attack.",
    recharge = 1
};
table.insert(u3, 2316);
local u20 = 2316;
u2[2318] = {
    id = 2318,
    name = "Ban Hammer",
    element = "Ice",
    damage = 0,
    description = "Give 1 warning. Three warnings end the fight.",
    recharge = 1
};
local u21 = 2318;
u2[2320] = {
    id = 2320,
    name = "Super Strength",
    element = "Muscle",
    damage = 1,
    description = "Deal 1 damage.",
    recharge = 1
};
table.insert(u3, 2320);
local v22 = 2320;
u2[2322] = {
    id = 2322,
    name = "Super Speed",
    element = "Muscle",
    damage = 1,
    description = "Deal 1. See the foe\'s next card.",
    recharge = 2
};
table.insert(u3, 2322);
local u23 = 2322;
u2[2324] = {
    id = 2324,
    name = "Enrage",
    element = "Muscle",
    damage = 0,
    description = "Block 1 this turn. Your next hit deals +1.",
    recharge = 1
};
table.insert(u3, 2324);
local u24 = 2324;
u2[2326] = {
    id = 2326,
    name = "Crush",
    element = "Muscle",
    damage = 0,
    description = "Deal 3 against Lightning. Miss otherwise.",
    recharge = 1
};
table.insert(u3, 2326);
local u25 = 2326;
u2[2328] = {
    id = 2328,
    name = "Regeneration",
    element = "Muscle",
    damage = 0,
    description = "Heal 1 now and 1 next turn.",
    recharge = 1
};
table.insert(u3, 2328);
local u26 = 2328;
u2[2330] = {
    id = 2330,
    name = "g-Virus",
    element = "Muscle",
    damage = 0,
    description = "Add a zombie. It absorbs 1 hit point and bites for 1 each turn.",
    recharge = 1
};
local u27 = 2330;
u2[2332] = {
    id = 2332,
    name = "Shocking Fist",
    element = "Lightning",
    damage = 1,
    description = "Deal 1 damage.",
    recharge = 1
};
table.insert(u3, 2332);
local v28 = 2332;
u2[2334] = {
    id = 2334,
    name = "Thunderstorm",
    element = "Lightning",
    damage = 0,
    description = "Deal 1 on each of the next 2 turns. Muscle hits clear the storm.",
    recharge = 1
};
table.insert(u3, 2334);
local u29 = 2334;
u2[2336] = {
    id = 2336,
    name = "Overcharge",
    element = "Lightning",
    damage = 0,
    description = "Lightning deals +1 until a Muscle hit.",
    recharge = 1
};
table.insert(u3, 2336);
local u30 = 2336;
u2[2338] = {
    id = 2338,
    name = "Megawatt Pulse",
    element = "Lightning",
    damage = 2,
    description = "Deal 2 damage.",
    recharge = 2
};
table.insert(u3, 2338);
local v31 = 2338;
u2[2340] = {
    id = 2340,
    name = "Resuscitate",
    element = "Lightning",
    damage = 0,
    description = "Revive once with 1 life within 4 turns.",
    recharge = 1
};
table.insert(u3, 2340);
local u32 = 2340;
u2[2342] = {
    id = 2342,
    name = "Duct Tape",
    element = "Lightning",
    damage = 0,
    description = "Disable the foe\'s played element for 3 turns.",
    recharge = 1
};
local u33 = 2342;
v1.Cards = u2;
v1.Standard = u3;

local function villain(p34: string, p35: number, p36: string, p37: number, p38: table, p39: string, p40: string, p41: string, p42: table?, p43: number?) -- Line: 51
    return {
        name = p34,
        portrait = p35,
        threat = p36,
        life = p37,
        deck = p38,
        intro = p39,
        gloat = p40,
        defeat = p41,
        exclusive = p42 or {},
        rare = p43
    };
end;

local u44 = {};
local v45 = villain("The Firebug", 2344, "Villain", 8, {
    u12,
    u11,
    u14,
    u13,
    2292
}, "Let\'s turn up the heat!", "Still too hot for you?", "My last spark!", { 6816 });
local v46 = villain("Jimmy Snow", 2346, "Villain", 8, {
    v16,
    u18,
    u19,
    u17,
    u20
}, "Mind the ice.", "Frozen solid!", "I\'m melting!", { 6814 });
local v47 = villain("Dragon Hand", 2358, "Mastermind", 10, {
    u11,
    u11,
    v31,
    v31,
    u30
}, "Dragon, I choose you!", "My hand is the best hand!", "My hand needs a rest.", { 6816 });
local v48 = villain("Dr. Destructo", 2360, "Supervillain", 16, {
    v15,
    u14,
    u20,
    u24,
    v31
}, "Behold my latest invention!", "It works!", "Back to the drawing board.", { 5484, 2982 }, v15);
u44[1], u44[2], u44[3], u44[4], u44[5], u44[6], u44[7], u44[8], u44[9], u44[10], u44[11], u44[12], u44[13] = v45, v46, villain("Shockinator", 2350, "Villain", 8, {
    v28,
    u29,
    u30,
    v31,
    u32
}, "BZZZTTT.", "BZZ TZTZT BZZ ZZZ!!", "Bzzt... zt..."), villain("Big Bertha", 2348, "Villain", 8, {
    v22,
    u25,
    u24,
    u23,
    u26
}, "I\'ve been warming up.", "That was my warmup!", "Time for a nap."), villain("Generic Thug #17", 2352, "Mastermind", 10, {
    v22,
    v22,
    u24,
    u19,
    u20
}, "The boss said nobody gets past me.", "I should get a raise.", "Send in #18!"), villain("Kat 5", 2354, "Mastermind", 10, {
    u29,
    v31,
    u18,
    v16,
    u17
}, "My fur\'s full of static!", "Cats always land on their feet.", "Eight lives left."), villain("Professor Pummel", 2356, "Mastermind", 10, {
    u11,
    u13,
    u23,
    u26,
    u24
}, "Ready for your final exam?", "Detention for you!", "Class dismissed!"), v47, v48, villain(
    "Ms. Terry",
    2362,
    "Supervillain",
    14,
    {},
    "Guess what\'s in my hand.",
    "My secret is safe.",
    "How did you know?",
    { 8996, 2982 }
), villain("Z. Everett Koop", 2364, "Supervillain", 12, {
    u27,
    u27,
    v16,
    u18,
    v28
}, "Good news! You\'re my next test subject!", "The g-Virus works!", "Bad news, everyone...", { 2982 }, u27), villain("Almighty Seth", 2366, "Supervillain", 16, {
    u33,
    u11,
    u12,
    u17,
    u29
}, "Kneel before the Almighty!", "Almighty, as advertised.", "How can this be?", { 5484, 2982 }, u33), villain("Devil Ham", 2368, "Supervillain", 18, {
    u21,
    u11,
    u20,
    u25,
    u32
}, "Prepare for your final warning.", "Devil Ham is eternal!", "You found my one weakness!", { 15122, 2982 }, u21);
v1.Villains = u44;

local function fighter(p49: string, p50: number, p51: table) -- Line: 110
    return {
        melted = 0,
        taped = "",
        name = p49,
        life = p50,
        maxLife = p50,
        hand = table.clone(p51),
        cooldowns = { 0, 0, 0, 0, 0 },
        effects = {},
        order = {}
    };
end;

local function set(p52: table, p53: string, p54: number) -- Line: 115
    if p54 <= 0 then
        if p52.effects[p53] then
            p52.effects[p53] = nil;
            table.remove(p52.order, table.find(p52.order, p53));
        end;

        return;
    end;

    if not p52.effects[p53] then
        table.insert(p52.order, p53);
    end;

    p52.effects[p53] = p54;
end;

local function tickEffect(p55: table, p56: string) -- Line: 125
    -- upvalues: set (copy)
    if p55.effects[p56] then
        set(p55, p56, p55.effects[p56] - 1);
    end;
end;

local function blocked(p57: table, p58: number) -- Line: 129
    -- upvalues: u2 (copy)
    if p57.melted == p58 then
        return -1;
    end;

    local element = u2[p57.hand[p58]].element;

    return math.max(p57.cooldowns[p58], p57.effects.Frozen and element ~= "Fire" and 1 or 0, element == p57.taped and (p57.effects.Taped or 0) or 0);
end;

local u59 = {
    Fire = "Muscle",
    Muscle = "Lightning",
    Lightning = "Ice",
    Ice = "Fire"
};

local function pick(p60: table, p61: function, p62: number?) -- Line: 138
    -- upvalues: u2 (copy), u59 (copy)
    local v63 = {};

    if p62 then
        v63[u2[p62].element] = 1;
    else
        for i, v in ipairs(p60.hero.hand) do
            local hero = p60.hero;
            local v64;

            if hero.melted == i then
                v64 = -1;
            else
                local element = u2[hero.hand[i]].element;
                v64 = math.max(hero.cooldowns[i], hero.effects.Frozen and element ~= "Fire" and 1 or 0, element == hero.taped and (hero.effects.Taped or 0) or 0);
            end;

            if v64 == 0 then
                local element = u2[v].element;
                v63[element] = (v63[element] or 0) + 1;
            end;
        end;
    end;

    local v65 = {};
    local v66 = 0;
    local v67 = {};

    for i, v in ipairs(p60.enemy.hand) do
        local enemy = p60.enemy;
        local v68;

        if enemy.melted == i then
            v68 = -1;
        else
            local element = u2[enemy.hand[i]].element;
            v68 = math.max(enemy.cooldowns[i], enemy.effects.Frozen and element ~= "Fire" and 1 or 0, element == enemy.taped and (enemy.effects.Taped or 0) or 0);
        end;

        if v68 == 0 then
            table.insert(v65, i);
            local v69 = v63[u59[u2[v].element]] or 0;

            if v66 < v69 then
                table.clear(v67);
                v66 = v69;
            end;

            if v69 > 0 and v69 == v66 then
                table.insert(v67, i);
            end;
        end;
    end;

    if #v65 == 0 then
        return 0;
    end;

    if v66 > 0 and p61(100) <= 70 then
        return v67[p61(#v67)];
    end;

    return v65[p61(#v65)];
end;

function v1.New(p70: number, p71: table, p72: number, p73: number, p74: function) -- Line: 166
    -- upvalues: u44 (copy), u3 (copy), fighter (copy), pick (copy)
    local v75 = u44[p70];
    local deck = v75.deck;

    if #deck == 0 then
        deck = {};

        for i = 1, 5 do
            local v76 = u3[p74(#u3)];
            table.insert(deck, v76);
            local _ = i;
        end;
    end;

    local v77 = {
        nextSlot = 0,
        outcome = "active",
        hero = fighter("You", p72, p71),
        enemy = fighter(v75.name, p73, deck)
    };
    v77.nextSlot = pick(v77, p74, nil);

    return v77;
end;

local function status(p78: table) -- Line: 181
    local v79 = {};

    for _, v in ipairs(p78.order) do
        local v80 = p78.effects[v];

        if v == "Taped" then
            table.insert(v79, p78.taped .. " locked " .. v80);
        elseif v == "Warnings" then
            table.insert(v79, "Warnings " .. v80 .. "/3");
        elseif v == "Frozen" then
            table.insert(v79, "Frozen (Fire only)");
        elseif v == "Shield" or (v == "Charged" or (v == "Enraged" or (v == "Overheat" or v == "Speed"))) then
            table.insert(v79, v);
        else
            table.insert(v79, v .. " " .. v80);
        end;
    end;

    return table.concat(v79, ", ");
end;

function v1.View(p81: table) -- Line: 200
    -- upvalues: u2 (copy), status (copy)
    local hero = p81.hero;
    local enemy = p81.enemy;
    local v82 = {};

    for i = 1, #hero.hand do
        local v83;

        if hero.melted == i then
            v83 = -1;
        else
            local element = u2[hero.hand[i]].element;
            v83 = math.max(hero.cooldowns[i], hero.effects.Frozen and element ~= "Fire" and 1 or 0, element == hero.taped and (hero.effects.Taped or 0) or 0);
        end;

        v82[i] = v83;
        local _ = i;
    end;

    local v84 = {
        life = math.max(0, hero.life),
        maxLife = hero.maxLife,
        enemyLife = math.max(0, enemy.life),
        enemyMaxLife = enemy.maxLife,
        hand = table.clone(hero.hand),
        cooldowns = v82,
        status = status(hero),
        enemyStatus = status(enemy),
        played = p81.played
    };
    local v85;

    if hero.effects.Speed and p81.nextSlot > 0 then
        v85 = enemy.hand[p81.nextSlot];
    else
        v85 = nil;
    end;

    v84.reveal = v85;

    return v84;
end;

local function move(p86: table, p87: number) -- Line: 219
    -- upvalues: u2 (copy)
    local v88 = p86.hand[p87] or 0;
    local v89 = p86.effects.Overheat ~= nil;

    if p86.effects.Frozen then
        p86.effects.Frozen = nil;
        table.remove(p86.order, table.find(p86.order, "Frozen"));
    end;

    if p86.effects.Speed then
        p86.effects.Speed = nil;
        table.remove(p86.order, table.find(p86.order, "Speed"));
    end;

    if p86.effects.Overheat then
        p86.effects.Overheat = nil;
        table.remove(p86.order, table.find(p86.order, "Overheat"));
    end;

    return {
        reflected = false,
        guard = false,
        actor = p86,
        slot = p87,
        id = v88,
        element = v88 == 0 and "" or u2[v88].element,
        active = p87 > 0,
        hot = v89,
        zombies = p86.effects.Zombies or 0
    };
end;

local function counter(p90: table, p91: table) -- Line: 231
    -- upvalues: u59 (copy), u20 (copy)
    if u59[p90.element] ~= p91.element then
        return;
    end;

    if p91.element == "Fire" then
        if p91.hot then
            return;
        end;

        if p90.id == u20 then
            p91.reflected = true;

            return;
        end;
    end;

    p91.active = false;
end;

local function played(p92: table) -- Line: 243
    return {
        id = p92.id,
        effect = p92.slot == 0 and "Pass" or (p92.reflected and "Reflected" or (not p92.active and "Stopped" or p92.element))
    };
end;

local function describe(p93: table) -- Line: 249
    -- upvalues: u2 (copy)
    local name = p93.actor.name;

    if p93.slot == 0 then
        return name .. (name == "You" and " pass" or " passes");
    end;

    local v94 = p93.reflected and " (reflected)" or (p93.active and "" or " (stopped)");

    return name .. " played " .. u2[p93.id].name:gsub("!$", "") .. v94;
end;

local function prepare(p95: table) -- Line: 256
    -- upvalues: u26 (copy), u18 (copy), u32 (copy), u24 (copy), u12 (copy), u14 (copy), u23 (copy)
    if not p95.active or p95.reflected then
        return;
    end;

    local actor = p95.actor;

    if p95.id == u26 then
        if not actor.effects.Regen then
            table.insert(actor.order, "Regen");
        end;

        actor.effects.Regen = 2;

        return;
    end;

    if p95.id == u18 then
        if not actor.effects.Shield then
            table.insert(actor.order, "Shield");
        end;

        actor.effects.Shield = 1;

        return;
    end;

    if p95.id == u32 then
        if not actor.effects.Revive then
            table.insert(actor.order, "Revive");
        end;

        actor.effects.Revive = 4;

        return;
    end;

    if p95.id == u24 then
        p95.guard = true;

        if not actor.effects.Enraged then
            table.insert(actor.order, "Enraged");
        end;

        actor.effects.Enraged = 1;

        return;
    end;

    if p95.id == u12 then
        if not actor.effects.Flame then
            table.insert(actor.order, "Flame");
        end;

        actor.effects.Flame = 4;
        actor.life = actor.life + 1;

        return;
    end;

    if p95.id ~= u14 then
        if p95.id == u23 then
            if not actor.effects.Speed then
                table.insert(actor.order, "Speed");
            end;

            actor.effects.Speed = 1;
        end;

        return;
    end;

    if not actor.effects.Overheat then
        table.insert(actor.order, "Overheat");
    end;

    actor.effects.Overheat = 1;
end;

local function hurt(p96: table, p97: number, p98: string, p99: table) -- Line: 273
    p96.life = p96.life - p97;
    local v100 = `{p96.name} lost {p97} life to {p98}.`;
    table.insert(p99, v100);
end;

local function attack(p101: table, p102: table, p103: table) -- Line: 278
    -- upvalues: u2 (copy), u25 (copy), u11 (copy), set (copy)
    if not p101.active then
        return;
    end;

    local actor = p101.actor;
    local v104;

    if p101.reflected then
        v104 = p101;
    else
        v104 = p102;
    end;

    local actor2 = v104.actor;
    local v105 = u2[p101.id];
    local damage = v105.damage;
    local v106;

    if p101.id == u25 then
        if p102.element ~= "Lightning" then
            table.insert(p103, "Crush missed.");

            return;
        end;

        v106 = 3;
    else
        v106 = p101.id == u11 and p102.element == "Muscle" and 2 or damage;
    end;

    if v106 == 0 then
        return;
    end;

    if p101.element == "Lightning" and actor.effects.Charged or p101.element == "Fire" and p101.hot then
        v106 = v106 + 1;
    end;

    if actor2.effects.Shield and p101.element ~= "Lightning" then
        if actor2.effects.Shield then
            actor2.effects.Shield = nil;
            table.remove(actor2.order, table.find(actor2.order, "Shield"));
        end;

        local v107 = `{actor2.name} blocked the hit.`;
        table.insert(p103, v107);

        return;
    end;

    if v104.guard then
        v104.guard = false;
        v106 = v106 - 1;

        if v106 == 0 then
            local v108 = `{actor2.name} blocked the hit.`;
            table.insert(p103, v108);

            return;
        end;
    end;

    if not p101.reflected and actor.effects.Enraged then
        if actor.effects.Enraged then
            actor.effects.Enraged = nil;
            table.remove(actor.order, table.find(actor.order, "Enraged"));
        end;

        v106 = v106 + 1;
    end;

    local v109 = actor2.effects.Zombies or 0;
    local math_min_ret = math.min(v109, v106);

    if math_min_ret > 0 then
        set(actor2, "Zombies", v109 - math_min_ret);
        local v110 = `Zombies absorbed {math_min_ret} damage.`;
        table.insert(p103, v110);
    end;

    if math_min_ret < v106 then
        local v111 = v106 - math_min_ret;
        local name = v105.name;
        actor2.life = actor2.life - v111;
        local v112 = `{actor2.name} lost {v111} life to {name}.`;
        table.insert(p103, v112);
    end;

    if p101.element == "Muscle" then
        if actor2.effects.Charged then
            actor2.effects.Charged = nil;
            table.remove(actor2.order, table.find(actor2.order, "Charged"));
        end;

        if actor.effects.Storm then
            actor.effects.Storm = nil;
            table.remove(actor.order, table.find(actor.order, "Storm"));
        end;
    end;

    if not p101.reflected and actor2.effects.Flame then
        actor.life = actor.life - 1;
        local v113 = `{actor.name} lost {1} life to Flame On.`;
        table.insert(p103, v113);
    end;
end;

local function applyNext(p114: table, p115: table, p116: table) -- Line: 329
    -- upvalues: u17 (copy), u29 (copy), u30 (copy), u21 (copy), set (copy), u27 (copy), u19 (copy), u33 (copy)
    if not p114.active or p114.reflected then
        return;
    end;

    local actor = p114.actor;
    local actor2 = p115.actor;

    if p114.id == u17 then
        if not actor2.effects.Frozen then
            table.insert(actor2.order, "Frozen");
        end;

        actor2.effects.Frozen = 1;

        return;
    end;

    if p114.id == u29 then
        if not actor2.effects.Storm then
            table.insert(actor2.order, "Storm");
        end;

        actor2.effects.Storm = 2;

        return;
    end;

    if p114.id == u30 then
        if not actor.effects.Charged then
            table.insert(actor.order, "Charged");
        end;

        actor.effects.Charged = 1;

        return;
    end;

    if p114.id == u21 then
        local v117 = (actor2.effects.Warnings or 0) + 1;
        set(actor2, "Warnings", v117);
        local v118 = `{actor2.name} received warning {v117} of 3.`;
        table.insert(p116, v118);

        return;
    end;

    if p114.id == u27 then
        set(actor, "Zombies", (actor.effects.Zombies or 0) + 1);

        return;
    end;

    if p114.id ~= u19 then
        if p114.id == u33 and p115.slot > 0 then
            actor2.taped = p115.element;

            if not actor2.effects.Taped then
                table.insert(actor2.order, "Taped");
            end;

            actor2.effects.Taped = 3;
        end;

        return;
    end;

    if not actor2.effects.Puddle then
        table.insert(actor2.order, "Puddle");
    end;

    actor2.effects.Puddle = 3;
end;

local function finish(p119: table, p120: table) -- Line: 347
    -- upvalues: set (copy), u2 (copy)
    local actor = p119.actor;
    actor.life = math.min(actor.life, actor.maxLife);
    local v121 = (actor.effects.Warnings or 0) >= 3;

    if actor.life <= 0 and (actor.effects.Revive and not v121) then
        actor.life = 1;

        if actor.effects.Revive then
            actor.effects.Revive = nil;
            table.remove(actor.order, table.find(actor.order, "Revive"));
        end;

        local v122 = `{actor.name} returned with 1 life!`;
        table.insert(p120, v122);
    end;

    if actor.effects.Revive then
        set(actor, "Revive", actor.effects.Revive - 1);
    end;

    if actor.effects.Flame then
        set(actor, "Flame", actor.effects.Flame - 1);
    end;

    for i, v in ipairs(actor.cooldowns) do
        if v > 0 then
            actor.cooldowns[i] = v - 1;
        end;
    end;

    if p119.slot > 0 then
        actor.cooldowns[p119.slot] = u2[p119.id].recharge;
    end;

    return actor.life <= 0 and true or v121;
end;

function v1.Play(p123: table, p124: number, p125: function) -- Line: 368
    -- upvalues: u2 (copy), pick (copy), move (copy), u59 (copy), u20 (copy), describe (copy), prepare (copy), u13 (copy), attack (copy), set (copy), applyNext (copy), finish (copy)
    if p123.outcome ~= "active" or (type(p124) ~= "number" or (p124 % 1 ~= 0 or (p124 < 0 or #p123.hero.hand < p124))) then
        return nil, {};
    end;

    if p124 > 0 then
        local hero = p123.hero;
        local v126;

        if hero.melted == p124 then
            v126 = -1;
        else
            local element = u2[hero.hand[p124]].element;
            v126 = math.max(hero.cooldowns[p124], hero.effects.Frozen and element ~= "Fire" and 1 or 0, element == hero.taped and (hero.effects.Taped or 0) or 0);
        end;

        if v126 ~= 0 then
            return nil, {};
        end;
    end;

    local nextSlot = p123.nextSlot;

    if p123.enemy.effects.Speed and p124 > 0 then
        nextSlot = pick(p123, p125, p123.hero.hand[p124]);
    end;

    local v127 = move(p123.hero, p124);
    local v128 = move(p123.enemy, nextSlot);

    if u59[v127.element] == v128.element then
        if v128.element == "Fire" then
            if not v128.hot then
                if v127.id == u20 then
                    v128.reflected = true;
                else
                    v128.active = false;
                end;
            end;
        else
            v128.active = false;
        end;
    end;

    if u59[v128.element] == v127.element then
        if v127.element == "Fire" then
            if not v127.hot then
                if v128.id == u20 then
                    v127.reflected = true;
                else
                    v127.active = false;
                end;
            end;
        else
            v127.active = false;
        end;
    end;

    p123.played = {
        {
            id = v127.id,
            effect = v127.slot == 0 and "Pass" or (v127.reflected and "Reflected" or (not v127.active and "Stopped" or v127.element))
        },
        {
            id = v128.id,
            effect = v128.slot == 0 and "Pass" or (v128.reflected and "Reflected" or (not v128.active and "Stopped" or v128.element))
        }
    };
    local v129 = { describe(v127) .. ". " .. describe(v128) .. "." };
    local v130 = { v127, v128 };

    for _, v in ipairs(v130) do
        prepare(v);
        local v131;

        if v == v127 then
            v131 = v128;
        else
            v131 = v127;
        end;

        if v.active and not (v.reflected or (v.id ~= u13 or v131.slot <= 0)) then
            v131.actor.melted = v131.slot;
            local v132 = `{u2[v131.id].name} melted.`;
            table.insert(v129, v132);
        end;
    end;

    attack(v127, v128, v129);
    attack(v128, v127, v129);

    for _, v in ipairs(v130) do
        local actor = v.actor;

        if actor.effects.Puddle and v.element == "Lightning" then
            actor.life = actor.life - 1;
            local v133 = `{actor.name} lost {1} life to Puddle.`;
            table.insert(v129, v133);
        end;

        if actor.effects.Puddle then
            set(actor, "Puddle", actor.effects.Puddle - 1);
        end;

        if actor.effects.Taped then
            set(actor, "Taped", actor.effects.Taped - 1);
        end;
    end;

    for _, v in ipairs(v130) do
        local v134;

        if v == v127 then
            v134 = p123.enemy;
        else
            v134 = p123.hero;
        end;

        if v.actor.effects.Storm then
            local actor = v.actor;
            local v135 = v134.effects.Charged and 2 or 1;
            actor.life = actor.life - v135;
            local v136 = `{actor.name} lost {v135} life to Thunderstorm.`;
            table.insert(v129, v136);
            local actor2 = v.actor;

            if actor2.effects.Storm then
                set(actor2, "Storm", actor2.effects.Storm - 1);
            end;
        end;
    end;

    for _, v in ipairs(v130) do
        if v.actor.effects.Regen then
            local actor = v.actor;
            actor.life = actor.life + 1;
            local actor2 = v.actor;

            if actor2.effects.Regen then
                set(actor2, "Regen", actor2.effects.Regen - 1);
            end;

            local v137 = `{v.actor.name} healed 1 life.`;
            table.insert(v129, v137);
        end;
    end;

    if v127.zombies > 0 then
        local enemy = p123.enemy;
        local zombies = v127.zombies;
        enemy.life = enemy.life - zombies;
        local v138 = `{enemy.name} lost {zombies} life to zombies.`;
        table.insert(v129, v138);
    end;

    if v128.zombies > 0 then
        local hero = p123.hero;
        local zombies = v128.zombies;
        hero.life = hero.life - zombies;
        local v139 = `{hero.name} lost {zombies} life to zombies.`;
        table.insert(v129, v139);
    end;

    applyNext(v127, v128, v129);
    applyNext(v128, v127, v129);
    local v140 = finish(v127, v129);
    p123.outcome = finish(v128, v129) and "win" or (v140 and "loss" or "active");
    p123.nextSlot = p123.outcome ~= "active" and 0 or pick(p123, p125, nil);

    return p123.outcome, v129;
end;

local u141 = { 2094, 2106, 2118, 2130, 2142, 2154, 2166, 2178, 2190, 2096, 2108, 2120, 2132, 2144, 2156, 2168, 2180, 2192 };
local u142 = { 2370, 2372, 2374, 2376, 2378 };
local u143 = {
    [6] = 3542,
    [7] = 3182,
    [8] = 8258,
    [10] = 7138,
    [12] = 12506,
    [13] = 8260,
    [14] = 3818,
    [15] = 13784,
    [16] = 8960
};

function v1.Rewards(p144: number, p145: table, p146: function) -- Line: 436
    -- upvalues: u44 (copy), u3 (copy), u143 (copy), u141 (copy), u142 (copy)
    local v147 = u44[p144];

    if v147.threat == "Supervillain" and p146(20) == 1 then
        local v148;

        if v147.rare then
            v148 = v147.rare;
        else
            v148 = p145.enemy.hand[p146(#p145.enemy.hand)];
        end;

        return {
            {
                count = 1,
                id = v148
            }
        };
    end;

    if #v147.exclusive > 0 and p146(10) == 1 then
        return {
            {
                count = 1,
                id = v147.exclusive[p146(#v147.exclusive)]
            }
        };
    end;

    local v149 = p146(17);

    if v149 == 2 then
        return {
            {
                id = 2380,
                count = 1
            },
            {
                count = 1,
                id = u3[p146(#u3)]
            }
        };
    end;

    if v149 == 9 then
        return {
            {
                gems = p146(2) == 1 and 500 or 100
            }
        };
    end;

    local v150 = u143[v149];

    if v149 == 1 then
        v150 = u3[p146(#u3)];
    elseif v149 == 3 then
        v150 = u141[p146(#u141)];
    elseif v149 == 4 then
        v150 = u142[p146(#u142)];
    elseif v149 == 5 then
        v150 = v147.portrait;
    elseif v149 == 11 then
        v150 = 12466 + 2 * (p146(3) - 1);
    elseif v149 == 17 then
        v150 = 10028 + 2 * (p146(3) - 1);
    end;

    return {
        {
            id = v150,
            count = v149 == 8 and 10 or (v149 == 13 and 3 or 1)
        }
    };
end;

return v1;