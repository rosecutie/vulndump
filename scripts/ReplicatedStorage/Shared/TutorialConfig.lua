-- Decompiled with Potassium's decompiler.

local u1 = {
    PREFIX = "TUTORIAL_",
    DISPLAY = "FIRST LIGHT",
    REMOTE = "Tutorial",
    STEP_ATTRIBUTE = "TutorialStep",
    DONE_ATTRIBUTE = "TutorialDone",
    GROW_SECONDS = 5,
    GRID = { "#......................................#", "#......................................#", "#......................................#", "#...........................bbb........#", "#...........................bbb........#", "#........................S4.bbb.g......#", "#..........rrrrr.........rrrrrrrr......#", "#..........rrrrr.......................#", "#..........rrrrr.......................#", "#.......1..rrrrr.......................#", "#.Pgg.dddd.bdddbg..3.f.....g.o.g.f.go.E#", "#dddddddddddddddddddddddddddddddddddddd#", "#dddddddddddddddddddddddddddddddddddddd#", "########################################" },
    FOREGROUND = table.freeze({
        ["#"] = 8,
        d = 2,
        r = 10,
        P = 6,
        S = 20,
        g = 16,
        f = 22,
        o = 190
    }),
    CAVE_BACKGROUND = 14,
    TUNNEL_ROW = 10,
    TUNNEL_COLS = { 11, 15 },
    PLUG = { { 12, 10 }, { 13, 10 }, { 14, 10 } },
    LEDGE = {
        row = 5,
        cols = { 25, 32 }
    },
    CAVE_WALL = {
        cols = { 28, 30 },
        rows = { 3, 5 }
    },
    FILL_MARGIN = 18,
    SIGN_TEXT = "Lavinia\'s corner. Wrench things to see what they\'re for.",
    ITEMS = table.freeze({
        FIST = 18,
        WRENCH = 32,
        DIRT = 2,
        DIRT_SEED = 3,
        CAVE_BACKGROUND = 14,
        CAVE_BACKGROUND_SEED = 15,
        DOOR = 12,
        DOOR_SEED = 13,
        SIGN = 20,
        SMALL_LOCK = 202,
        HOME_OVEN = 4618,
        FISHING_ROD = 2912,
        WIGGLY_WORM = 2914
    }),
    INGREDIENTS = table.freeze({ 956, 874, 4586, 868, 4568 }),
    SKIES = { 2, 2, 2, 2, 2, 1, 1, 1, 1, 1 },
    DAY_SKY = 0,
    LESSONS = {
        {
            key = "wake",
            spot = "1",
            coach = "Walk to Lavinia. Jump up the step.",
            lines = { { "lavinia", "There you are, {name}. The fireflies found you first." }, { "lavinia", "I\'m Lavinia. This little plot is yours. Come up here, mind the step." } },
            target = {
                kind = "spot",
                at = { 8, 9 }
            }
        },
        {
            key = "tunnel",
            spot = "3",
            coach = "Punch through the three dirt blocks.",
            caption = "Your hotbar: what\'s in your hands",
            lines = { { "lavinia", "See the dirt plugging that tunnel? Punch it. A few hits each." }, { "lavinia", "Blocks you break drop gems and sometimes seeds. Walk over them to pick them up." } },
            target = {
                kind = "tile",
                at = { 12, 10 }
            },
            hud = { "hotbar" }
        },
        {
            key = "plant",
            spot = "3",
            coach = "Plant the Dirt Seed on the open ground.",
            caption = "Backpack: everything you carry",
            lines = { { "lavinia", "A Dirt Seed! Everything in this world grows from seeds." }, { "lavinia", "Pick it in your backpack, then tap the ground beside me to plant it." } },
            target = {
                kind = "tile",
                at = { 20, 10 }
            },
            hud = { "backpack" }
        },
        {
            key = "harvest",
            spot = "3",
            coach = "Punch the tree when it\'s ripe.",
            lines = { { "lavinia", "Out there a tree takes a while. Here, the fireflies hurry it along." }, { "lavinia", "When the fruit shows, punch the tree to harvest it." } },
            target = {
                kind = "tile",
                at = { 20, 10 }
            }
        },
        {
            key = "build",
            spot = "4",
            coach = "Place dirt as stairs up to the ledge.",
            lines = { { "lavinia", "Up here! It\'s too high to jump, so build your way up." }, { "lavinia", "Pick the Dirt in your hotbar and tap where you want a block." } },
            target = {
                kind = "tile",
                at = { 24, 10 }
            }
        },
        {
            key = "wrench",
            spot = "4",
            coach = "Wrench Lavinia\'s sign.",
            caption = "Wrench: see what anything does",
            lines = { { "lavinia", "That\'s my sign. Pick the Wrench and tap it." }, { "lavinia", "The wrench shows what anything is for. Doors, signs, machines, people." } },
            target = {
                kind = "tile",
                at = { 25, 5 }
            },
            hud = { "wrench" }
        },
        {
            key = "splice",
            spot = "4",
            coach = "Plant a Cave Background seed on a Dirt Seed.",
            lines = { { "lavinia", "Now the best part. Punch the dark wall behind me for a Cave Background seed." }, { "lavinia", "Plant it on the same spot as a Dirt Seed. Two seeds, one tree. Watch." } },
            target = {
                kind = "tile",
                at = { 29, 4 }
            }
        },
        {
            key = "door",
            spot = "4",
            coach = "Harvest the Door tree.",
            lines = { { "lavinia", "Dirt and cave, spliced: a Door tree. You made that." }, { "lavinia", "Harvest it. And these are yours, for keeps." } },
            target = {
                kind = "tree"
            }
        },
        {
            key = "exit",
            spot = "follow",
            coach = "Place your Door at the end and walk through.",
            lines = { { "lavinia", "The sun\'s up. Put your Door in the frame at the end of the plot." }, { "lavinia", "Then walk through. I\'ll be right behind you." } },
            target = {
                kind = "tile",
                at = { 38, 10 }
            }
        }
    }
};
u1.FINAL_STEP = #u1.LESSONS + 1;
u1.YARD = { "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#.Pg.f..1..g.o..2.KO..g..3........f.4E.#", "#dddddddddddddddddddddddddwwwwddddddddd#", "#dddddddddddddddddddddddddddddddddddddd#", "########################################" };
u1.YARD_LESSONS = {
    {
        key = "pick",
        spot = "1",
        coach = "Pick your partner: tap one of the three cards.",
        lines = { { "lavinia", "Welcome to my yard, {name}. Every Topian needs a partner, and these three have been waiting." }, { "lavinia", "A Dragon Hand hits hard. An Axolotl heals. A Pet Rock takes the hits. Pick one, for keeps." } },
        action = {
            text = "Choose a partner",
            send = "OpenPick"
        }
    },
    {
        key = "battle",
        spot = "1",
        coach = "Battle Lavinia: pick an ability for your pet each turn.",
        lines = { { "lavinia", "Good choice. Let\'s see what you two can do against me." }, { "lavinia", "My Lumen Moth is gentle, I promise. Pick an ability and go." } },
        action = {
            text = "Battle Lavinia",
            send = "Battle"
        }
    },
    {
        key = "cook",
        spot = "2",
        coach = "Cook a dish in Pip\'s oven.",
        lines = { { "lavinia", "You\'ll get hungry out there. This is Pip, the best cook I know." }, { "pip", "Hello! Wrench my oven, open the Cookbook and press Cook this. Add things when the card lights up, then punch to serve!" } },
        target = {
            kind = "tile",
            at = { 19, 10 }
        }
    },
    {
        key = "fish",
        spot = "3",
        coach = "Catch a fish in the pond.",
        lines = { { "pip", "Delicious! Find me behind the castle in START if you want more lessons." }, { "lavinia", "Now the pond. Pick your Fishing Rod, then tap the water with a Wiggly Worm and wait for a bite." } },
        target = {
            kind = "tile",
            at = { 27, 11 }
        }
    },
    {
        key = "onward",
        spot = "4",
        coach = "Walk through the door.",
        lines = { { "lavinia", "A partner, a full belly and a fish. You\'re ready for the hill." }, { "lavinia", "Through the door. I\'ll meet you there." } },
        target = {
            kind = "tile",
            at = { 37, 10 }
        }
    }
};
u1.HILL = { "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#......................................#", "#...............................4..E...#", "#.............................dddddddd.#", "#............................ddddddddd.#", "#.Pg...1.....f....2.....g..3dddddddddd.#", "#dddddddddddddddddddddddddddddddddddddd#", "#dddddddddddddddddddddddddddddddddddddd#", "########################################" };
u1.HILL_LESSONS = {
    {
        key = "lantern",
        spot = "1",
        coach = "Tap the Lantern button on the left.",
        caption = "Lantern: quests, Daily Sparks, your story",
        lines = { { "lavinia", "This is Lantern Hill. Up here you get a lantern of your own: quests, Daily Sparks and your story live in it." }, { "lavinia", "Tap the Lantern on the left and look around. Daily Sparks pay Lunarium every single day." } },
        target = {
            kind = "hud",
            hud = "lantern"
        },
        hud = { "lantern" }
    },
    {
        key = "store",
        spot = "2",
        coach = "Tap the Shop button on the right.",
        caption = "Shop: spend your gems",
        lines = { { "lavinia", "Gems buy almost everything. Your gems are up top, and the Shop is where they go." }, { "lavinia", "Tap the Shop on the right and have a look. No need to buy anything yet." } },
        target = {
            kind = "hud",
            hud = "shop"
        },
        hud = { "shop" }
    },
    {
        key = "banner",
        spot = "3",
        coach = "Tap Banner Events, then Explore x1.",
        caption = "Banner Events: explore with tokens",
        lines = { { "lavinia", "Here\'s a Galactic Token, from me. Banners are where rare pets and items come from." }, { "lavinia", "Tap Banner Events, pick any banner and press Explore x1." } },
        target = {
            kind = "hud",
            hud = "banner"
        },
        hud = { "banner" }
    },
    {
        key = "gate",
        spot = "4",
        coach = "Walk up the hill and through the gate.",
        lines = { { "lavinia", "Last thing, and the best one: a world of your own." }, { "lavinia", "Walk through the gate and give it a name nobody has." } },
        target = {
            kind = "tile",
            at = { 35, 7 }
        }
    }
};
u1.HOME_LESSONS = { {
        key = "lock",
        spot = "follow",
        coach = "Place your Small Lock.",
        lines = { { "lavinia", "Your own world! Nobody has ever stood here before." }, { "lavinia", "Place your Small Lock, and nobody builds here but you." } }
    }, {
        key = "goodbye",
        spot = "follow",
        coach = "",
        lines = { { "lavinia", "There. Yours, under your own lock." }, { "lavinia", "Take my lantern. The fireflies like you better anyway." }, { "lavinia", "That\'s everything I know. Explore as you wish, {name}." } }
    } };
u1.STAGES = {
    {
        key = "plot",
        title = "The Plot",
        prefix = "TUTORIAL_",
        grid = u1.GRID,
        lessons = u1.LESSONS
    },
    {
        key = "yard",
        title = "Lavinia\'s Yard",
        prefix = "TUTORIAL2_",
        sky = 0,
        grid = u1.YARD,
        lessons = u1.YARD_LESSONS,
        npcs = { {
                key = "pip",
                spot = "K",
                facing = -1
            } }
    },
    {
        key = "hill",
        title = "Lantern Hill",
        prefix = "TUTORIAL3_",
        sky = 1,
        grid = u1.HILL,
        lessons = u1.HILL_LESSONS
    },
    {
        key = "home",
        title = "A World of Your Own",
        lessons = u1.HOME_LESSONS
    }
};
u1.HOME_STAGE = #u1.STAGES;
u1.STAGE_FOREGROUND = table.freeze({
    O = 4618,
    E = 12
});
u1.WATER = "w";

function u1.Stage(p2: number?) -- Line: 350
    -- upvalues: u1 (copy)
    return u1.STAGES[p2 or 1] or u1.STAGES[1];
end;

u1.ERROR_TEXT = "The fireflies lost the way. Leave and come back to try again.";

function u1.IsName(p3) -- Line: 358
    local v4;

    if typeof(p3) == "string" then
        v4 = string.match(p3, "^TUTORIAL%d?_") ~= nil;
    else
        v4 = false;
    end;

    return v4;
end;

function u1.StageOfName(p5) -- Line: 363
    if typeof(p5) ~= "string" then
        return nil;
    end;

    local string_match_ret = string.match(p5, "^TUTORIAL(%d?)_");

    if string_match_ret == nil then
        return nil;
    end;

    return string_match_ret == "" and 1 or tonumber(string_match_ret);
end;

function u1.Find(p6: string, p7: number?) -- Line: 371
    -- upvalues: u1 (copy)
    for i, v in ipairs(u1.Stage(p7).grid or u1.GRID) do
        local string_find_ret = string.find(v, p6, 1, true);

        if string_find_ret then
            return string_find_ret - 1, i - 1;
        end;
    end;

    return nil, nil;
end;

return u1;