-- Decompiled with Potassium's decompiler.

return {
    WORLD = "STARLIGHT",
    TILE_X = 4,
    TILE_Y = -14,
    REMOTE = "LazySkeleton",
    ATTR_WON = "BadTimeWon",
    ATTR_WEAR = "BadTimeWear",
    ATTR_TITLE = "BadTimeTitle",
    TITLE_KEY = "badTime",
    TITLE_NAME = "Bad Time Survivor",
    REWARD_GEMS = 1,
    REWARD_LUNARIUM = 50,
    THEME_ID = "rbxassetid://89135045680633",
    VOICE_ID = "rbxassetid://358280695",
    BLASTER_CHARGE_ID = "rbxassetid://81790357479892",
    BLASTER_SHOOT_ID = "rbxassetid://112296991563713",
    HURT_ID = "rbxassetid://1471213022",
    DEATH_ID = "rbxassetid://136646497145219",
    SLASH_ID = "rbxassetid://133546724906971",
    ENCOUNTER_ID = "rbxassetid://92217787089605",
    FLASH_ID = "rbxassetid://107237942316400",
    SLAM_ID = "rbxassetid://95332057223560",
    DING_ID = "rbxassetid://70898715793733",
    HEAL_ID = "rbxassetid://115855537754171",
    SELECT_ID = "rbxassetid://6856723345",
    HOVER_ID = "rbxassetid://81715128969224",
    SHEET = "lazy_skeleton.png",
    FX_SHEET = "lazy_skeleton_fx.png",
    BUTTONS_SHEET = "lazy_skeleton_buttons.png",
    BATTLE_SHEET = "lazy_skeleton_battle.png",
    TARGET_SHEET = "lazy_skeleton_target.png",
    CELL = Vector2.new(64, 64),
    FX_CELL = Vector2.new(32, 32),
    BTN_CELL = Vector2.new(110, 42),
    TARGET_RECT = Vector2.new(0, 0),
    TARGET_SIZE = Vector2.new(256, 64),
    SLASH_FRAMES = table.freeze({
        Vector2.new(0, 64),
        Vector2.new(64, 64),
        Vector2.new(128, 64),
        Vector2.new(192, 64)
    }),
    BTN_COL = table.freeze({
        FIGHT = 0,
        ACT = 1,
        ITEM = 2,
        MERCY = 3,
        MERCY_GOLD = 4
    }),
    POSES = table.freeze({
        idle1 = Vector2.new(0, 0),
        idle2 = Vector2.new(64, 0),
        flare = Vector2.new(128, 0),
        dodge = Vector2.new(192, 0),
        blasterIdle = Vector2.new(0, 64),
        blasterFire = Vector2.new(64, 64),
        sleep = Vector2.new(128, 64),
        badge = Vector2.new(192, 64),
        brokenHeart = Vector2.new(192, 64)
    }),
    FX = table.freeze({
        redSoul = Vector2.new(0, 0),
        blueSoul = Vector2.new(32, 0),
        boneCap = Vector2.new(64, 0)
    }),
    AMBIENT_LINES = table.freeze({ "heya. fell off the islands too?", "don\'t mind me. just taking a break.", "nice clouds down here. real soft on the ribs.", "you look like someone who farms trees for 6 hours straight.", "psst. click me if you wanna chat. or don\'t. i\'m lazy.", "i\'d walk back up those stairs, but that sounds like work." }),
    AMBIENT_CLEARED = table.freeze({ "heya, champ. still got that one gem?", "my bones are still sore from earlier.", "punch me if you want a rematch. i guess.", "you\'re pretty determined, huh." }),
    TALK_INTRO = "heya. didn\'t expect anyone to drop all the way down here.",
    TALK_INTRO_WON = "oh, it\'s you again. survived a bad time and still came back for more?",
    TALK_TOPICS = table.freeze({
        {
            id = "who",
            label = "who are you?",
            lines = { {
                    pose = "idle1",
                    text = "just a guy in a blue hoodie taking a very long break."
                }, {
                    pose = "dodge",
                    text = "i used to guard a hallway in another game, actually. pay wasn\'t great."
                }, {
                    pose = "idle2",
                    text = "so i moved into the basement of starlight. rent is zero gems."
                } }
        },
        {
            id = "doing",
            label = "what are you doing down here?",
            lines = { {
                    pose = "idle2",
                    text = "watching people fall off those fancy floating bridges."
                }, {
                    pose = "idle1",
                    text = "you\'d be amazed how many folks miss a jump and land face first in the clouds."
                }, {
                    pose = "sleep",
                    text = "mostly just napping though. hard work being this relaxed."
                } }
        },
        {
            id = "joke",
            label = "tell me a joke",
            lines = { {
                    pose = "idle1",
                    text = "alright. why don\'t skeletons fight each other?"
                }, {
                    pose = "dodge",
                    text = "they don\'t have the guts. heh."
                }, {
                    pose = "idle2",
                    text = "ok one more. what do you call a starlight rift player with zero luck?"
                }, {
                    pose = "dodge",
                    text = "bone dry. ...tough crowd."
                } }
        },
        {
            id = "punch_hint",
            label = "what happens if i punch you?",
            lines = { {
                    pose = "idle1",
                    text = "punch me? in a punch jammed hub world?"
                }, {
                    pose = "flare",
                    text = "bold move, kid. try punching me three times and find out."
                }, {
                    pose = "idle2",
                    text = "or we could just fight right now if you\'re impatient."
                } }
        },
        {
            id = "duel",
            label = "let\'s fight right now",
            triggersFight = true,
            lines = { {
                    pose = "flare",
                    text = "heh. alright then. don\'t say i didn\'t warn ya."
                } }
        }
    }),
    PUNCH_WARNINGS = table.freeze({ {
            pose = "dodge",
            text = "whoa. watch the fist, pal. i\'m on break."
        }, {
            pose = "dodge",
            text = "ok seriously. punch me one more time and you\'re gonna have a bad time."
        }, {
            pose = "flare",
            text = "heh. alright. guess you asked for it."
        } }),
    REMATCH_PUNCH = "back for round two? alright, stretch your fingers.",
    BATTLE_INTRO = "it\'s a quiet day in starlight. clouds are drifting, players are farming. on days like these, kids like you... should really stop punching strangers.",
    OPENING_SURPRISE_LINE = "huh. always wondered why people never use their strongest attack first.",
    OPENING_AFTER_LINE = "here we go.",
    PHASE_LINES = table.freeze({ "still standing after that? alright. let\'s pick up the pace.", "blue bones pass right through if you freeze completely. don\'t flinch.", "floor\'s all spikes now. hop between the platforms and dodge the lasers.", "hope you like gravity. let\'s try all four walls this time.", "keep running, pal. these skulls have pretty good aim.", "ready for a little shortcut? try not to blink.", "huff... alright. that\'s it. time for my special attack. survive this and i\'m done." }),
    PHASE_NARRATION = table.freeze({ "* You feel like you\'re going to have a bad time.", "* Blue bones hum with a freezing chill. Moving into them will shred your HP.", "* Spikes carpet the floor. Moving platforms drift across the blaster lanes.", "* Gravity twists violently around your soul. Watch every wall.", "* Dragon skulls lock onto your position from every angle. Do not stop.", "* Reality flickers pitch black between attacks. Stay sharp.", "* He is sweating heavily and breathing fast. The final storm is coming.", "* Wait... he literally just passed out mid-battle. Now is your chance." }),
    MISS_LINES = table.freeze({ "what? you thought i was just gonna stand there and take it?", "too slow, pal.", "nope. missed again.", "you\'re swinging at air, kid.", "nice try. still got it.", "oof, almost clipped my hoodie." }),
    SNACKS = table.freeze({
        {
            id = "pie",
            name = "Butterscotch Pie",
            heal = 92,
            note = "* You ate the Butterscotch Pie. Your HP was maxed out.",
            quip = "whoa, full heal? alright, respect."
        },
        {
            id = "noodles",
            name = "Instant Noodles",
            heal = 60,
            note = "* You ate the Instant Noodles dry. They\'re better dry. +60 HP.",
            quip = "eating them dry? yeah, you\'re definitely serious."
        },
        {
            id = "steak",
            name = "Starlight Steak",
            heal = 60,
            note = "* Warm glowing nebula steak restores your strength. +60 HP.",
            quip = "hey, save me a bite after this."
        },
        {
            id = "snowman1",
            name = "Cloud Snowman",
            heal = 45,
            note = "* You ate a piece of the Cloud Snowman. +45 HP.",
            quip = "cold snack in the clouds. classy."
        },
        {
            id = "snowman2",
            name = "Cloud Snowman",
            heal = 45,
            note = "* You ate another piece of the Cloud Snowman. +45 HP.",
            quip = "how many of those are you carrying?"
        },
        {
            id = "ketchup",
            name = "Ketchup Bottle",
            heal = 45,
            note = "* You drank straight from the ketchup bottle. +45 HP.",
            quip = "respect. that\'s the good stuff."
        },
        {
            id = "hero",
            name = "Legendary Hero",
            heal = 40,
            note = "* Sandwich shaped like a sword. +40 HP.",
            quip = "alright, break time is over."
        }
    }),
    CHECK_TEXT = "* THE LAZY SKELETON: 1 ATK, 1 DEF. The easiest enemy. Mostly just takes naps and dodges.",
    ACT_PUNS = table.freeze({ {
            narration = "* You told a terrible skeleton pun.",
            quip = "pfft. ok, that one was pretty humerus."
        }, {
            narration = "* You joked about his pink slippers.",
            quip = "hey, these are tactical comfort footwear. ...alright, fair."
        }, {
            narration = "* You made a joke about farming dirt seeds.",
            quip = "heh. ok, you\'re actually kinda funny."
        } }),
    ACT_APOLOGIZE = table.freeze({ {
            narration = "* You apologized for punching him on his lunch break.",
            quip = "hmm. alright, i\'m listening. maybe we don\'t need to do this."
        }, {
            narration = "* You offered to buy him a bottle of ketchup.",
            quip = "deal. hit mercy whenever you\'re ready, pal. i\'m tired anyway."
        } }),
    NAP_LINE = "zzz... five more minutes... zzz...",
    WIN_FIGHT_LINE = "whoa! hey, okay, you got me while i was napping. fair play, kid. here\'s your grand prize: one whole gem. don\'t spend it all in one place.",
    WIN_SPARE_LINE = "heh. knew you weren\'t all bad. tell ya what, take this secret title and a whole single gem. i\'m going back to sleep.",
    WIN_REMATCH_LINE = "still got the moves, huh? alright, i\'m officially clocking out now.",
    DEFEAT_LINE = "welp. told ya it was gonna be a bad time. dust yourself off and try again.",
    FLEE_LINE = "smart move. catch ya down by the clouds."
};