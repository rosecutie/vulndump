-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {};
local v2 = {
    key = "pip",
    name = "Pip",
    world = "START",
    x = -33,
    y = -3,
    facing = -1,
    outfit = {
        Hat = 404,
        Shirt = 4500,
        Pants = 4504
    },
    color = Color3.fromRGB(255, 196, 120)
};
local v3 = {
    key = "winter",
    title = "Juniper\'s Winter Wish",
    icon = 1360,
    season = "winterfest",
    seasonName = "WinterFest",
    npc = {
        key = "juniper",
        name = "Juniper",
        world = "GROWCH",
        x = 4,
        y = -33,
        facing = -1,
        outfit = {
            Hat = 1380,
            Hair = 356,
            Shirt = 4274,
            Pants = 446,
            Feet = 5420
        },
        tint = Color3.fromRGB(128, 196, 92),
        color = Color3.fromRGB(150, 226, 120)
    },
    chapters = {
        {
            key = "smallest",
            title = "The Smallest Growch",
            summary = "By the door of GROWCH, a very small, very green Growch in a terrible sweater says she\'s terrifying. Juniper is the Growch\'s little sister, and she has a plan to fix her brother\'s frozen heart.",
            intro = {
                { "juniper", "STOP. Right there. Not one more step, stranger." },
                { "juniper", "I am Juniper, and I am the most terrifying creature on this whole mountain." },
                { "you", "You come up to my knee." },
                { "juniper", "I come up to your knee TERRIFYINGLY." },
                { "juniper", "...Fine. You can see me, which means you\'re not like the others. Nobody ever sees me." },
                { "juniper", "See the big grump up top? Green, scowling, heart the size of a frozen pea? That\'s my brother." },
                {
                    "juniper",
                    "Everyone says his heart is broken. It isn\'t. It\'s just cold. And cold things can be warmed up.",
                    choices = { {
                            "Your brother is the Growch?!",
                            reply = { { "juniper", "Don\'t look so shocked. Somebody has to keep him in line. He\'s terrible at WinterFest." } }
                        }, {
                            "How do you warm up a heart?",
                            reply = { { "juniper", "Good question! I made a list. I\'m very good at lists. Lists don\'t argue back." } }
                        } }
                },
                { "juniper", "Step one on my list: Winter Gifts. They fall out of blocks when you break them. Sometimes." },
                { "juniper", "Go break things. A lot of things. One hundred and fifty things. I\'ll be here, scowling." }
            },
            task = {
                event = "break",
                need = 150,
                text = "Break 150 blocks",
                hint = "Punch blocks anywhere until they break. Winter Gifts sometimes drop out."
            },
            outro = { { "juniper", "You\'re back! I mean. Hmph. You\'re back." }, { "you", "I broke all of them. My knuckles are sore." }, { "juniper", "Sore knuckles are the sign of a hard worker. My brother has sore knuckles from punching snowmen." }, { "juniper", "You\'re not bad at this. Not good. But not bad. Step two is more... social." } },
            reward = {
                lunarium = 40,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "crackers",
            title = "Crackers for Two",
            summary = "Juniper\'s list says the first thing a cold heart forgets is how to share. She\'s handed you a Winterfest Cracker, and a cracker takes two people to pull.",
            intro = { { "juniper", "Here\'s a secret. The first thing a cold heart forgets is how to share." }, { "juniper", "My brother used to pull crackers with me every WinterFest. He always let me win." }, { "juniper", "Then one year he stopped. Said crackers were \'loud and pointless\'. They ARE loud. They\'re not pointless." }, { "juniper", "So here. A Winterfest Cracker. You need two people to pull one, so go find somebody." }, { "you", "Anybody?" }, {
                    "juniper",
                    "Anybody! A friend, a stranger, a person who looks lonely. They get a paper crown. Everyone likes a crown.",
                    choices = { {
                            "I\'ll find a friend.",
                            reply = { { "juniper", "Good. Friends are like gifts. Except they\'re people. And they don\'t come wrapped. Usually." } }
                        }, {
                            "What if they say no?",
                            reply = { { "juniper", "Then they\'re wrong, and you find someone right. That\'s how I pick everyone." } }
                        } }
                }, { "juniper", "Use it on another player, any world. I want to hear the bang from here." } },
            give = { {
                    id = 5402,
                    count = 1
                } },
            task = {
                event = "cracker",
                need = 1,
                text = "Pull a Winterfest Cracker with another player",
                hint = "Use the Winterfest Cracker on another player, in any world. They get a paper crown."
            },
            outro = { { "juniper", "I HEARD it. All the way from here. BANG! That was you, wasn\'t it?" }, { "you", "They got a gold crown." }, { "juniper", "A gold one?! Lucky. I got a red one, once. I wore it for a whole year. My brother said it suited me." }, { "juniper", "...That was the last nice thing he said. Okay! Enough feelings. Step three!" } },
            reward = {
                lunarium = 40,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "gifts",
            title = "A Gift for a Grump",
            summary = "Three Winter Gifts, wrapped by Juniper herself (badly). Every gift the Growch takes makes his heart a tiny bit bigger, for every Topian on every server.",
            intro = { { "juniper", "Step three is the big one. Gifts. For HIM." }, { "juniper", "Every Winter Gift he takes makes his heart a tiny bit bigger. Not just for us. For everyone, everywhere." }, { "juniper", "I wrapped three myself. Don\'t look at the wrapping. The wrapping is a work in progress." }, { "you", "Why don\'t you give them to him?" }, { "juniper", "Because he\'d know they were from me. And then he\'d do the face. The \'go away, Juniper\' face." }, {
                    "juniper",
                    "He can\'t see you being annoying, though. You\'re new. Climb up and use them on him.",
                    choices = { {
                            "Does he bite?",
                            reply = { { "juniper", "Only snowmen. You\'re not a snowman. Are you? Turn around. ...No. You\'re fine." } }
                        }, {
                            "I\'ll tell him they\'re from you.",
                            reply = { { "juniper", "Don\'t you DARE. ...Okay, maybe whisper it. Very quietly. After you\'ve run away." } }
                        } }
                }, { "juniper", "If he\'s busy celebrating, he won\'t take any. Then give them to other players instead. Gifts still count." } },
            give = { {
                    id = 1360,
                    count = 3
                } },
            task = {
                event = "wintergift",
                need = 3,
                text = "Give 3 Winter Gifts",
                hint = "Use them on the Growch at the top of GROWCH. If he\'s celebrating, use them on other players."
            },
            outro = { { "juniper", "Did he take them? Did he do the face? What face did he do?" }, { "you", "He sort of... grunted. But his heart got a little bigger." }, { "juniper", "A grunt! A GOOD grunt or a BAD grunt? Never mind. Bigger is bigger." }, { "juniper", "I think it\'s working, {name}. I really think it\'s working." } },
            reward = {
                lunarium = 60,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "toys",
            title = "Stuff for Toys",
            summary = "Juniper tells you why her brother\'s heart froze: a toy drive with an empty box, a long time ago. The Stuff-4-Toys box in GROWCH is collecting again.",
            intro = { { "juniper", "Want to know why his heart froze? I\'ll tell you. But only once, so listen properly." }, { "juniper", "When we were small, he ran a toy drive. A big box, right here, for Topians with nothing." }, { "juniper", "He worked all winter. Painted signs. Practised his smile. It was a scary smile, but he practised." }, { "juniper", "Nobody came. Not one toy. The box stayed empty all WinterFest." }, { "you", "That\'s awful." }, { "juniper", "He said \'fine, nobody cares, so neither do I.\' And his heart went cold that night. Snap. Like a puddle." }, { "juniper", "But the box is still here. The Stuff-4-Toys box. Put something in it. Anything. Show him somebody cares." } },
            task = {
                event = "s4t",
                need = 1,
                text = "Donate to the Stuff-4-Toys box",
                hint = "Wrench the Stuff-4-Toys box in GROWCH and donate any tradeable item with rarity."
            },
            outro = { { "juniper", "You put something in. The box isn\'t empty any more." }, { "juniper", "I saw him look down from the top. Just for a second. He saw it too." }, { "you", "Was that a smile?" }, { "juniper", "It was a scary smile. But he practised it. I\'d know it anywhere." }, { "juniper", "One more step, {name}. The last one\'s the warmest." } },
            reward = {
                lunarium = 80,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "cocoa",
            title = "Cocoa for a Cold Heart",
            summary = "The last step on Juniper\'s list: the Hot Chocolate their mother made every WinterFest, with too many marshmallows. Juniper can\'t cook. You can.",
            intro = { { "juniper", "The last step. The most important step. Cocoa." }, { "juniper", "Every WinterFest our mum made Hot Chocolate. Too many marshmallows. Way too many. It was perfect." }, { "juniper", "My brother drank three mugs every year and pretended he didn\'t like it." }, { "juniper", "I tried to make it once. The kitchen is still a bit... crispy." }, {
                    "juniper",
                    "But you look like someone who can cook. Can you, {name}?",
                    choices = { {
                            "A chef called Pip taught me.",
                            reply = { { "juniper", "PIP? Tall hat, tells jokes, cried at a crepe? Everyone knows Pip! Then you\'ll be fine." } }
                        }, {
                            "How hard can it be?",
                            reply = { { "juniper", "That\'s what I said. Then the kitchen got crispy. Go slow. Low heat. Trust me." } }
                        } }
                }, { "juniper", "Here. An oven and everything mum used, twice over in case it goes crispy." }, { "juniper", "Open the Cookbook on the oven and pick Hot Chocolate. Make it good. At least 70%." } },
            give = { {
                    id = 4618,
                    count = 1
                }, {
                    id = 822,
                    count = 2,
                    free = true
                }, {
                    id = 4610,
                    count = 2,
                    free = true
                }, {
                    id = 868,
                    count = 2,
                    free = true
                }, {
                    id = 4624,
                    count = 2,
                    free = true
                }, {
                    id = 4572,
                    count = 6,
                    free = true
                } },
            task = {
                event = "cook",
                id = 3240,
                min = 70,
                need = 1,
                text = "Cook Hot Chocolate at 70% or better",
                hint = "Place an oven, wrench it, open the Cookbook and press Cook this on Hot Chocolate. Low heat is safest."
            },
            outro = { { "juniper", "Is that... it smells exactly right. Too many marshmallows. Perfect." }, { "juniper", "I\'ll take it up to him myself. No. WE\'LL take it up. Together. Like a family." }, { "you", "Will he drink it?" }, { "juniper", "He\'ll pretend he doesn\'t like it. Then he\'ll drink three mugs. I know him." }, { "juniper", "Thank you, {name}. You didn\'t fix his heart. You reminded it what warm feels like." }, { "juniper", "Here. I wrapped your words in Christmas lights. Now everyone will know you\'re warm too." } },
            reward = {
                lunarium = 120,
                chefXp = 0,
                bubble = "winter",
                items = {}
            }
        }
    },
    finale = { { "juniper", "{name}! He said \'hello\' to me today. Out loud. On purpose. Happy WinterFest!" } }
};
local v4 = {
    key = "wizard",
    title = "The Legendary Wizard",
    icon = 1790,
    minLevel = 40,
    handoff = "legendary",
    npc = {
        key = "wizard",
        name = "Legendary Wizard",
        world = "LEGENDARYMOUNTAIN",
        x = -25,
        y = -28,
        facing = -1,
        outfit = {
            Hat = 586,
            Shirt = 600,
            FaceItem = 232,
            Hand = 2866
        },
        color = Color3.fromRGB(255, 220, 90)
    },
    locked = { { "wizard", "Halt! You aren\'t yet Legendary enough to receive a Legendary Quest from me." }, { "wizard", "Come back when you reach level 40. I\'ll be here. I\'m always here. Wizards don\'t get days off." } },
    chapters = {
        {
            key = "peak",
            title = "The Peak of Legend",
            summary = "At the foot of LEGENDARYMOUNTAIN, a wizard in very purple robes has been waiting for someone worthy. His first test: climb to the top and touch the Great Legendary Orb.",
            intro = {
                { "wizard", "AH-HA! At last! A brave adventurer approaches!" },
                { "wizard", "Behold! I am the Legendary Wizard! Keeper of the Mountain! Forger of artifacts! Owner of these robes!" },
                { "you", "They\'re very purple." },
                { "wizard", "They\'re LEGENDARY purple. There\'s a difference. The difference is the price." },
                { "wizard", "For centuries I have forged artifacts of immense power. Dragons. Wings. A katana that hums show tunes." },
                {
                    "wizard",
                    "But I don\'t hand out legends to just anyone, {name}. First you must prove yourself.",
                    choices = { {
                            "I\'m ready. Test me.",
                            reply = { { "wizard", "Bold! I like bold. Bold people pay for their own robes." } }
                        }, {
                            "How hard can it be?",
                            reply = { { "wizard", "Ha! That\'s what the last one said. He\'s still halfway up the mountain. Wave to him." } }
                        } }
                },
                { "wizard", "Your first test: climb LEGENDARYMOUNTAIN to the very top." },
                { "wizard", "At the peak glows the Great Legendary Orb. Touch it, and the mountain will know your name." },
                { "wizard", "Watch out for the spikes. And the gaps. And the other spikes. Mostly the spikes." }
            },
            task = {
                event = "legendpeak",
                need = 1,
                text = "Reach the peak and touch the Great Legendary Orb",
                hint = "Climb LEGENDARYMOUNTAIN all the way to the top. The Orb glows at the peak."
            },
            outro = { { "wizard", "You made it! I felt the mountain hum. Or that was my stomach. Either way, impressive!" }, { "you", "You could\'ve mentioned the spikes were EVERYWHERE." }, { "wizard", "I did mention the spikes. I said \'mostly the spikes\'. Legends listen, {name}." }, { "wizard", "Now. A legend needs more than nimble feet. On to the next test!" } },
            reward = {
                lunarium = 40,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "legen",
            title = "Legen...",
            summary = "The wizard wants to see might. Smash three hundred blocks, and try not to smash his robes.",
            intro = { { "wizard", "The second test is might. Raw, smashing might." }, { "wizard", "A legendary artifact is forged from a legendary amount of effort. Mostly hitting things." }, { "wizard", "Smash three hundred blocks. Anywhere you like. Just not my robes." }, { "you", "Why would I smash your robes?" }, { "wizard", "People get excited. It\'s happened. We don\'t talk about it." } },
            task = {
                event = "break",
                need = 300,
                text = "Smash 300 blocks",
                hint = "Punch blocks anywhere until they break."
            },
            outro = { { "wizard", "Three hundred! I heard every single one. Very therapeutic." }, { "wizard", "You have the hands of a legend, {name}. Now let\'s see the rest of you." } },
            reward = {
                lunarium = 60,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "dary",
            title = "...Dary!",
            summary = "The last test is the long one: experience. Earn it any way you like, and the wizard will open his book of Legendary Quests to you.",
            intro = { { "wizard", "The final test. The longest test. The test of... wait for it..." }, { "you", "..." }, { "wizard", "EXPERIENCE! Earn five thousand XP. Build, farm, fish, fight, cook. I don\'t care how." }, { "wizard", "A legend isn\'t made in a day. Well. This part can be. But the quests after it can\'t." } },
            task = {
                event = "xp",
                amount = true,
                need = 5000,
                text = "Earn 5,000 XP",
                hint = "Any XP counts: breaking, planting, harvesting, fishing, surgery and more."
            },
            outro = { { "wizard", "Legen... DARY! You\'ve passed every test!" }, { "wizard", "Here. A proper wizard\'s hat. Every legend needs a hat. It\'s in the rules. I wrote the rules." }, { "wizard", "From now on, talk to me and I\'ll open my book of Legendary Quests. Ten of them. Twenty steps each." }, { "wizard", "Each one ends with a legendary artifact. Choose wisely, {name}. And bring snacks." } },
            reward = {
                lunarium = 100,
                chefXp = 0,
                items = { {
                        id = 582,
                        count = 1
                    } }
            }
        }
    },
    finale = { { "wizard", "Ah, {name}! Ready for another legend?" } }
};
local v5 = {
    key = "ringmaster",
    title = "The Greatest Show",
    icon = 1900,
    season = "carnival",
    seasonName = "Carnival",
    minLevel = 20,
    handoff = "ring",
    npc = {
        key = "ringmaster",
        name = "The Ringmaster",
        world = "CARNIVAL",
        x = 12,
        y = -33,
        facing = -1,
        outfit = {
            Hat = 1928,
            Shirt = 1930,
            Pants = 1690,
            Feet = 42,
            FaceItem = 704,
            Hand = 1892
        },
        color = Color3.fromRGB(255, 120, 100)
    },
    locked = { { "ringmaster", "Whoa there, little one! The big top\'s a dangerous place for a beginner." }, { "ringmaster", "Come back when you\'re level 20, and the Ringmaster will make you a star!" } },
    chapters = {
        {
            key = "stepup",
            title = "Step Right Up!",
            summary = "The Carnival is in town, and so is its Ringmaster: a man with a mustache, a whip and no indoor voice. Before he talks rings, he wants to see you play.",
            intro = { { "ringmaster", "LADIES! GENTLEMEN! TOPIANS OF ALL AGES! Step right up, step right up!" }, { "ringmaster", "Welcome to the greatest show in all of FireflyTopia! I am the Ringmaster!" }, { "you", "Do you always shout?" }, { "ringmaster", "ONLY WHEN I\'M AWAKE! It\'s good for business. And the lions like it." }, {
                    "ringmaster",
                    "Now. You\'ve got the look of someone who wants one of my famous magic rings, {name}.",
                    choices = { {
                            "Magic rings? Yes please.",
                            reply = { { "ringmaster", "Ha! Everybody does! But a ring has to be earned. And earning starts with fun!" } }
                        }, {
                            "I\'m just here for the snacks.",
                            reply = { { "ringmaster", "The snacks are a lie. The fun, however, is VERY real. Mostly." } }
                        } }
                }, { "ringmaster", "Here! Five Golden Tickets, on the house. Don\'t tell the accountant." }, { "ringmaster", "Walk into any tent and play a game. Shooting Gallery, Mirror Maze, Death Race. Any of \'em!" } },
            give = { {
                    id = 1898,
                    count = 5
                } },
            task = {
                event = "carnivalgame",
                need = 1,
                text = "Play a Carnival game",
                hint = "Walk into a game tent in CARNIVAL and play. Win or lose, it counts."
            },
            outro = { { "ringmaster", "BRAVO! BRAVISSIMO! The crowd goes WILD!" }, { "you", "There\'s no crowd." }, { "ringmaster", "The crowd is in my HEART, {name}. And it\'s going wild. Now, for the main event!" } },
            reward = {
                lunarium = 40,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "mainevent",
            title = "The Main Event",
            summary = "One game is a warm-up. Three is a show. The Ringmaster wants a performance before he opens his bag of rings.",
            intro = { { "ringmaster", "One game? That\'s a warm-up! A rehearsal! A sneeze!" }, { "ringmaster", "A true star plays three. Three games, any tents, and the spotlight is YOURS." }, { "ringmaster", "Do that, and I\'ll open my bag of rings. Thirteen of them. Each one more magical than the last!" }, { "you", "And if I lose all three?" }, { "ringmaster", "Then you\'ll have lost with STYLE. Style counts. Go, go, go!" } },
            task = {
                event = "carnivalgame",
                need = 3,
                text = "Play 3 Carnival games",
                hint = "Any game tent in CARNIVAL. Win or lose, every game counts."
            },
            outro = { { "ringmaster", "THREE! A triple! A hat trick! Speaking of hats, here, take mine. Well, a spare one." }, { "ringmaster", "Now you\'re ready for the Quest For The Ring. Ten tasks, fifty Golden Tickets to start." }, { "ringmaster", "Finish it, and a ring from my bag is yours, plus Gems enough to fill that hat!" }, { "ringmaster", "Talk to me whenever the Carnival\'s in town. The show must go on!" } },
            reward = {
                lunarium = 60,
                chefXp = 0,
                items = { {
                        id = 66,
                        count = 1
                    } }
            }
        }
    },
    finale = { { "ringmaster", "Ah, {name}! Back for more of the GREATEST SHOW?" } }
};
local GloomConfig = require(script.Parent.GloomConfig);
local v6 = {
    key = "gloom",
    title = "The Ghosts of Gloom Manor",
    icon = 3722,
    handoff = "manor",
    npc = {
        key = "ivy",
        name = "Professor Gloom",
        facing = -1,
        world = GloomConfig.WORLD,
        x = GloomConfig.IVY.x,
        y = GloomConfig.IVY.y,
        outfit = {
            Hair = 266,
            Shirt = 772,
            Pants = 1860,
            Feet = 2674,
            FaceItem = 148,
            Back = 3714,
            Hand = 3716
        },
        color = Color3.fromRGB(120, 230, 170)
    },
    cast = {
        {
            key = "gus",
            name = "Gus",
            facing = -1,
            float = true,
            world = GloomConfig.WORLD,
            x = GloomConfig.GUS.x,
            y = GloomConfig.GUS.y,
            outfit = {
                Hat = 66,
                Shirt = 38,
                FaceItem = 310
            },
            tint = Color3.fromRGB(170, 215, 255),
            color = Color3.fromRGB(150, 200, 255)
        }
    },
    action = {
        key = "attic",
        label = "Enter the Attic",
        chapter = 7
    },
    chapters = {
        {
            key = "inheritance",
            title = "The Inheritance",
            summary = "Professor Ivy Gloom inherited a manor, a leaky roof and 300 years of ghosts. Her butler Gus has been dead since 1726 and still irons the curtains. Step one: see a ghost, jar a ghost.",
            intro = {
                { "ivy", "AH! Oh. Oh, you\'re a person. A real, alive, solid person. Hello! Sorry. I thought you were a ghost." },
                { "ivy", "I think everyone\'s a ghost now. Occupational hazard." },
                { "ivy", "Professor Ivy Gloom! Paranormal scientist! I have a PhD in ghosts. Well. A certificate. It\'s laminated." },
                { "gus", "She printed it herself, {name}, if I may. On the back of a menu." },
                { "you", "...Who said that?" },
                { "ivy", "Oh, that\'s Gus. He came with the house. Like the roof. And the screaming." },
                { "gus", "Augustus Pemberton-Wick. Butler to the Gloom family since 1726. Dead since 1726. It was a busy year." },
                {
                    "ivy",
                    "My great-great-grand-aunt left me this manor! Isn\'t it lovely? Don\'t touch the walls. Some of them are ghosts.",
                    choices = { {
                            "Is this place haunted?",
                            reply = { { "gus", "Haunted is a strong word. Occupied. Very, very occupied." } }
                        }, {
                            "I\'m not scared of ghosts.",
                            reply = { { "ivy", "Me neither! I\'m the bravest person I know! ...Is something behind me? Don\'t tell me. Tell me. No, don\'t." } }
                        } }
                },
                { "ivy", "Here. Spectral Goggles. Put them on and you can SEE them. Which is worse, honestly. But scientific!" },
                { "ivy", "And Ghost Jars. Set one on the floor under a ghost. It opens, it goes WHOOSH, ghost in a jar!" },
                { "ivy", "Or punch one of the jar pads in the hallway. Those are free. Free science. My favourite kind." },
                { "gus", "She has caught exactly one ghost in her life, {name}, if I may. It was me. I let her." },
                { "ivy", "He LET me? Gus. GUS. We talked about this." },
                { "ivy", "Go on! The hallway\'s full of them. Bring me back one ghost. In a jar. Not in your pocket." }
            },
            give = { {
                    id = 3710,
                    count = 1
                }, {
                    id = 3720,
                    count = 3
                } },
            task = {
                event = "ghostcatch",
                need = 1,
                text = "Catch a ghost",
                hint = "Wear the Spectral Goggles, then set a Ghost Jar under a ghost or punch a jar pad in the manor hallway."
            },
            outro = { { "ivy", "You CAUGHT one! Look at it! Look at its little face! It\'s so angry!" }, { "you", "It slimed me twice." }, { "gus", "Twice is a compliment. Ghosts only slime people they respect, if I may." }, { "ivy", "You\'re a natural, {name}! I\'m putting you on the payroll. There is no payroll. But if there was." } },
            reward = {
                lunarium = 40,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "beam",
            title = "Beam Me In",
            summary = "Ghosts don\'t float into jars politely. Ivy\'s Neutron Gun drags them in, mostly. Gus would like it noted that he was never dragged anywhere in his life.",
            intro = {
                { "ivy", "Step two of my research! I\'m writing a book. It\'s called \'Ghosts, and Why They Should Hold Still.\'" },
                { "gus", "It is a pamphlet, {name}, if I may. One page. Half of it is a drawing of me." },
                { "ivy", "A FLATTERING drawing." },
                { "ivy", "Ghosts don\'t float into jars on their own. They\'re rude like that. So we use THIS. The Neutron Gun!" },
                { "you", "That looks dangerous." },
                { "ivy", "It\'s powered by a nuclear reactor I wear on my back. It\'s completely safe. Probably. Mostly." },
                {
                    "ivy",
                    "Wear the Neutron Pack, hold the gun and punch toward a ghost. The beam grabs it and drags it to you.",
                    choices = { {
                            "Does the pack run out?",
                            reply = { { "ivy", "Never! It runs on science. And a tiny bit of panic. Both are renewable." } }
                        }, {
                            "Can I beam Gus?",
                            reply = { { "gus", "You may try, if I may. I have been dodging things since 1726. Mostly my responsibilities." } }
                        } }
                },
                { "ivy", "Drag a ghost over a jar, and WHOOSH. Bring me three that way. Beamed, then jarred. The proper method." },
                { "gus", "It is also the only method that has not set the curtains on fire, if I may." },
                { "ivy", "Keep the gun and the pack, by the way. A gift from the estate. Which is me. I\'m the estate." }
            },
            give = { {
                    id = 3716,
                    count = 1
                }, {
                    id = 3714,
                    count = 1
                }, {
                    id = 3720,
                    count = 5
                } },
            task = {
                event = "ghostbeamcatch",
                need = 3,
                text = "Catch 3 ghosts you dragged with the Neutron Gun",
                hint = "Wear the Neutron Pack, punch toward a ghost with the Neutron Gun to drag it, then catch it in a jar or on a jar pad."
            },
            outro = { { "ivy", "Three! Beamed AND jarred! That\'s textbook! That\'s literally my pamphlet!" }, { "you", "My arms are tired. The gun\'s heavier than it looks." }, { "gus", "So is the pamphlet, if I may. Emotionally." }, { "ivy", "Next lesson is upstairs. The library. Bring your brain. Actually, maybe protect your brain." } },
            reward = {
                lunarium = 40,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "mind",
            title = "Mind Your Head",
            summary = "Some ghosts don\'t slime you, they get in your head. Ivy\'s tin foil hat is \"fashion AND science\". A Mind Ghost is loose in the library.",
            intro = {
                { "ivy", "Okay. Don\'t panic. I\'m not panicking. This is my calm face." },
                { "you", "Your eye is twitching." },
                { "ivy", "It does that when a Mind Ghost gets into the library. Mind Ghosts don\'t slime you. They get in your HEAD." },
                { "gus", "One got into mine in 1802. For a week I believed I was a teapot, if I may." },
                { "ivy", "If one touches you, your controls go backwards. Left is right. Up is... still up, I think. Don\'t quote me." },
                {
                    "ivy",
                    "But SCIENCE has an answer. A Foil Hat!",
                    choices = { {
                            "That\'s just tinfoil.",
                            reply = { { "ivy", "It\'s tinfoil with CONFIDENCE. That\'s what makes it science." } }
                        }, {
                            "Will it keep YOU out of my head?",
                            reply = { { "gus", "Nothing can do that, I\'m afraid. I have tried. She talks in my sleep. I don\'t even sleep." } }
                        } }
                },
                { "ivy", "Wear the hat, find a Mind Ghost in the library, and jar it. They\'re faster than the others, so be quick." },
                { "gus", "And if your controls reverse, simply walk the wrong way on purpose, if I may. It worked for me. Eventually." }
            },
            give = { {
                    id = 6092,
                    count = 1
                }, {
                    id = 3720,
                    count = 3
                } },
            task = {
                event = "ghostcatch",
                id = 6080,
                need = 1,
                text = "Catch a Mind Ghost",
                hint = "Mind Ghosts are faster and turn your controls around. Wear the Foil Hat, drag one with the beam and catch it in a jar."
            },
            outro = { { "ivy", "A MIND GHOST! In a JAR! Look at it, thinking angrily!" }, { "you", "It made me walk into a wall four times." }, { "ivy", "Only four? I hold the record. Twenty-three. The wall has a dent shaped like me." }, { "gus", "We call it \'The Professor\', if I may. It is the most reliable member of staff." }, { "ivy", "Hey! ...Okay, that\'s fair. Next lesson is in the cellar. Bring a jacket. And jars." } },
            reward = {
                lunarium = 60,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "storage",
            title = "Spirits in Storage",
            summary = "Ghosts in jars pile up. The cellar\'s steam-powered Spirit Storage Unit keeps them, and Ivy\'s lab squeezes out Ectoplasm, as long as nobody overloads it. Gus has seen it explode four times.",
            intro = {
                { "ivy", "Welcome to the cellar! It\'s damp, it\'s dark, and it has my favourite machine. The Spirit Storage Unit!" },
                { "gus", "Invented a hundred years ago, if I may. Runs on steam. Has exploded four times. I was present for all four." },
                { "you", "Why do you keep a machine that explodes?" },
                { "ivy", "Because when it DOESN\'T explode, it\'s amazing! It keeps ghosts safe, and the lab squeezes out Ectoplasm." },
                {
                    "ivy",
                    "Ectoplasm is the most important substance in paranormal science. Also it\'s great for pranks.",
                    choices = { {
                            "What do you make with it?",
                            reply = { { "ivy", "Jars, traps, gadgets! Everything in my lab runs on goo. Including, occasionally, me." } }
                        }, {
                            "Is it safe to touch?",
                            reply = { { "gus", "Safe is a strong word, if I may. It is... sticky. Let us say sticky." } }
                        } }
                },
                { "ivy", "Use a ghost in a jar on the Spirit Storage Unit, and in it goes. Store five for me." },
                { "ivy", "Every one you store, the lab pays you in goo and gems. Science pays! Rarely! But today it does!" },
                { "gus", "Please do not store me, {name}. I have done my time in the jar." }
            },
            give = { {
                    id = 3720,
                    count = 3
                } },
            task = {
                event = "ssustore",
                need = 5,
                text = "Store 5 ghosts in a Spirit Storage Unit",
                hint = "Use a Ghost-In-A-Jar on the Spirit Storage Unit in the manor cellar. Catch more in the hallway if you run out."
            },
            outro = { { "ivy", "Five spirits, safely stored! And the machine didn\'t explode! That\'s a new record for this week!" }, { "you", "It\'s only Monday." }, { "ivy", "Like I said. A record." }, { "gus", "The lab has turned your ghosts into Ectoplasm, if I may. Here is a little extra. Do wash your hands after." }, { "ivy", "Keep it! My lab bench runs on goo. Ask me about the Ecto Lab once we\'re done, and I\'ll show you what it makes." } },
            reward = {
                lunarium = 60,
                chefXp = 0,
                items = { {
                        id = 3728,
                        count = 5
                    } }
            }
        },
        {
            key = "nodes",
            title = "Power to the Nodes",
            summary = "A jarred ghost can power a Containment Field Power Node. Four nodes make a field, and a field is the only thing that hurts a really big ghost. Gus goes very quiet.",
            intro = {
                { "ivy", "Okay. Science time. Serious science. I\'m putting on my serious goggles." },
                { "you", "They\'re the same goggles." },
                { "ivy", "I\'m putting them on SERIOUSLY. Look. A ghost in a jar can power a Containment Field Power Node." },
                { "ivy", "Power four nodes in a square and you get a containment field. Inside it, even a really big ghost gets weak." },
                { "gus", "..." },
                { "ivy", "Gus? You\'ve gone quiet. You\'re never quiet. You narrated my breakfast this morning." },
                {
                    "gus",
                    "It is nothing, Professor. Merely... a big ghost. Weak. Inside a field. How very nice, if I may.",
                    choices = { {
                            "Gus, are you okay?",
                            reply = { { "gus", "Perfectly, {name}. I am merely remembering an old employer. Carry on. Please." } }
                        }, {
                            "How big is \'really big\'?",
                            reply = { { "ivy", "Big enough that I\'m not going to say it. If I say it, it might hear me. Next question." } }
                        } }
                },
                { "ivy", "The courtyard has four nodes. Use a jarred ghost on each one. A node stays lit for a minute." },
                { "ivy", "Other hunters can help. Science is a team sport! Mostly a screaming sport. But also a team one." }
            },
            give = { {
                    id = 3720,
                    count = 4
                } },
            task = {
                event = "ghostfield",
                need = 1,
                text = "Power a containment field",
                hint = "Use Ghost-In-A-Jars on the four Containment Field Power Nodes in the manor courtyard. Each one stays lit for 60 seconds."
            },
            outro = { { "ivy", "A FIELD! Listen to it hum! That\'s the sound of SCIENCE, {name}!" }, { "you", "And the ghosts the nodes let out?" }, { "ivy", "They\'re... free to roam. That\'s fine. That\'s a feature. We catch them again. Infinite research!" }, { "gus", "Professor. {name}. I think it is time I told you who lives in the attic, if I may." }, { "ivy", "Wait, someone LIVES in the attic? I thought that was the plumbing!" }, { "gus", "Not here. Not out loud. Some names should only be spelled out by the board." } },
            reward = {
                lunarium = 80,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "seance",
            title = "Ask the Board",
            summary = "Gus finally admits who lives in the attic, but only the Spirit Board in the parlour can say his name. Gus will stand in as the second guest.",
            intro = {
                { "gus", "The Spirit Board in the parlour speaks for those who cannot, if I may. And for those who will not." },
                { "ivy", "A seance! Ooh. I\'ve always wanted to do one. Candles, mystery, holding hands. I\'ll bring snacks." },
                { "gus", "You will not bring snacks, Professor. Last time a ghost ate the crackers and became a cracker." },
                { "you", "How does it work?" },
                { "gus", "The board needs company. Two people at least, standing close. I shall be the second, if you come alone." },
                { "gus", "Wrench it and ask what it requires. It will want someone to wear something. Then ask how to bring them here." },
                {
                    "gus",
                    "When it asks for a mood, everyone shows it together. /cheer, /dance, /fp, /love or /mad.",
                    choices = { {
                            "This is very spooky.",
                            reply = { { "ivy", "It\'s VERY spooky. I love it. I\'m also hiding behind you. Both things are true." } }
                        }, {
                            "Who are we asking about?",
                            reply = { { "gus", "My old employer. I would rather the board said it than me. My voice has never quite managed it." } }
                        } }
                },
                { "ivy", "Go on. The board\'s in the parlour. I\'ll be RIGHT behind you. Extremely right behind you." }
            },
            task = {
                event = "seance",
                need = 1,
                text = "Finish a seance on a Spirit Board",
                hint = "Wrench the Spirit Board in the manor parlour (Gus counts as the second guest). Wear what it asks for, then do the mood emote it names."
            },
            outro = { { "ivy", "Did it spell something? It spelled something. I saw the little pointer thing move! What did it say?" }, { "you", "G. H. O. S. T. K. I. N. G." }, { "gus", "The Ghostking. My employer for three hundred years. I polished his crown. I ironed his cape." }, { "gus", "He never once said thank you, if I may." }, { "ivy", "THE Ghostking? From the books? In MY attic? Rent-free?!" }, { "gus", "As long as he stays, no ghost in Gloom Manor can rest. Including, I am sorry to say, me." }, { "ivy", "Then he\'s not staying. Right, {name}? ...Right?" } },
            reward = {
                lunarium = 80,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "ghostking",
            title = "Long Live the Ghostking",
            summary = "The Ghostking: Gus\'s old boss, and the reason no ghost in Gloom Manor can rest. Time to go upstairs.",
            intro = {
                { "ivy", "This is it. The attic. I\'ve packed everything. Jars, the gun, a sandwich, a spare sandwich." },
                { "gus", "Two sandwiches, if I may. For a battle against the King of the Dead." },
                { "ivy", "In case it goes long!" },
                { "gus", "Listen, {name}. Inside a containment field he weakens. Catch his ghosts on the jar pads. Each catch is a charge." },
                { "gus", "Punch a node with a charge to power it. Four nodes make the field. Drag him in with the Neutron Gun and hold him there." },
                { "ivy", "He\'ll get angry. He\'ll knock the nodes out. He\'ll send Mind Ghosts. Then he\'ll turn the lights off." },
                { "you", "How do you know all that?" },
                {
                    "ivy",
                    "I read the pamphlet. My pamphlet. I wrote it after a VERY long night.",
                    choices = { {
                            "I\'m ready.",
                            reply = { { "gus", "Of course you are. You have been ready since chapter one. I have been watching, if I may." } }
                        }, {
                            "Can I have the spare sandwich?",
                            reply = { { "ivy", "...Fine. But only because you\'re about to be a hero. Heroes get sandwiches." } }
                        } }
                },
                { "ivy", "If he wins, dawn comes and he hides. No harm done. You just try again, as many times as it takes." },
                { "gus", "Press Enter the Attic when you are ready. I shall hold the door. I have held it for three hundred years." }
            },
            task = {
                event = "ghostking",
                need = 1,
                text = "Bust the Ghostking in the attic",
                hint = "Press Enter the Attic by Professor Gloom (level 15). Catch ghosts on the pads, power 4 nodes, drag him into the field and hold him there."
            },
            outro = { { "ivy", "YOU DID IT! The Ghostking! BUSTED! His crown fell off! It\'s still rolling!" }, { "you", "He screamed at me the whole time." }, { "gus", "He did that to me for three hundred years, if I may. You got the short version." }, { "gus", "Listen. The manor\'s ghosts aren\'t stuck any more. They stay because they like it now. And I..." }, { "gus", "I believe I am... off duty. For the first time since 1726." }, { "ivy", "Gus! You\'re staying, though. Right? Not as a butler. As a lab partner. With a salary! There\'s no salary. But if there was." }, { "gus", "I would be honoured, Professor. Somebody must stop you writing pamphlets." }, { "ivy", "{name}. We did science. Loud, slimy, terrifying science. Thank you." }, { "ivy", "Here. I made your words haunted. Ectoplasm drips on every chat bubble. Everyone will know you\'re a real ghost hunter." }, { "gus", "And the manor is yours whenever you visit. Bounties, the lab... and he WILL be back every week, if I may. Kings are stubborn." } },
            reward = {
                lunarium = 150,
                chefXp = 0,
                bubble = "haunted",
                items = {}
            }
        }
    },
    finale = { { "ivy", "{name}! Gus has started a book club. It\'s all ghost stories. He says they\'re autobiographies." } }
};
u1.LAVINIA_LANTERN = 17260;
local v7 = {
    key = "lavinia",
    name = "Lavinia",
    world = "",
    x = 0,
    y = 0,
    facing = 1,
    outfit = {
        Hair = 1314,
        Shirt = 13786,
        Pants = 1860,
        Chest = 4780,
        Feet = 3590
    },
    color = Color3.fromRGB(255, 216, 136)
};
local table_clone_ret = table.clone(v2);
table_clone_ret.world = "";
local v8 = {
    key = "firstlight",
    title = "First Light",
    icon = 12,
    invite = true,
    npc = v7,
    cast = { table_clone_ret },
    chapters = {
        {
            key = "prologue",
            title = "First Light",
            summary = "You woke on a little plot under the stars, and a girl with a lantern full of fireflies was waiting. Lavinia taught you to break, plant, build and splice, and you grew the door that let you out.",
            intro = {},
            task = {
                event = "tutorial",
                need = 9,
                text = "Finish the plot with Lavinia",
                hint = "Lavinia shows you each step on your plot."
            },
            outro = {},
            reward = {
                lunarium = 0,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "yard",
            title = "Lavinia\'s Yard",
            summary = "Behind the door was Lavinia\'s yard. You picked a partner and beat her Lumen Moth, cooked Eggs Benedict in Pip\'s oven and caught your first fish in her pond.",
            intro = {},
            task = {
                event = "tutorial",
                need = 5,
                text = "Learn the yard with Lavinia",
                hint = "Lavinia shows you each step in her yard."
            },
            outro = {},
            reward = {
                lunarium = 20,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "hill",
            title = "Lantern Hill",
            summary = "On Lantern Hill at dusk, Lavinia showed you the Lantern, the Shop and the banners, and gave you a Galactic Token to try your luck.",
            intro = {},
            task = {
                event = "tutorial",
                need = 4,
                text = "Climb Lantern Hill with Lavinia",
                hint = "Lavinia shows you each step on the hill."
            },
            outro = {},
            reward = {
                lunarium = 30,
                chefXp = 0,
                items = {}
            }
        },
        {
            key = "home",
            title = "A World of Your Own",
            summary = "You named a world nobody had ever stood in and locked it with your Small Lock. Lavinia left you her lantern, told you to explore as you wish, and walked off into the dark.",
            intro = {},
            task = {
                event = "tutorial",
                need = 2,
                text = "Lock your own world",
                hint = "Place your Small Lock in your new world."
            },
            outro = {},
            reward = {
                lunarium = 40,
                chefXp = 0,
                items = {}
            }
        }
    },
    finale = {}
};
local LazySkeletonConfig = require(script.Parent.LazySkeletonConfig);
u1.LINES = {
    chef = {
        key = "chef",
        title = "Pip\'s Kitchen",
        icon = 4618,
        npc = v2,
        chapters = {
            {
                key = "stranger",
                summary = "Behind the castle in START, a chef in a tall white hat is hiding from everyone but you. Pip lost a whole kitchen to a storm and hasn\'t eaten since. They\'ve handed you their last oven.",
                title = "A Stranger in START",
                intro = {
                    { "pip", "Oh! Hello! Sorry, sorry. I didn\'t think anyone could see me back here." },
                    { "pip", "I\'m Pip. Travelling chef. Well... chef who travelled. Past tense. It\'s a long story." },
                    { "you", "Are you okay? You look like you\'ve been through a storm." },
                    { "pip", "Through it, under it, briefly inside it. My kitchen cart went one way and I went the other." },
                    { "pip", "All I kept was this hat. A chef without a kitchen is just a person in a very tall hat." },
                    {
                        "pip",
                        "But you! You\'ve got hands. Two of them, even. Have you ever cooked anything, {name}?",
                        choices = { {
                                "Never. I burn toast.",
                                reply = { { "pip", "Toast is hard! Toast has betrayed better cooks than us. We\'ll start gentle." } }
                            }, {
                                "I know my way around an oven.",
                                reply = { { "pip", "A natural! Then you won\'t mind me watching. Chefs love being watched. Totally normal." } }
                            } }
                    },
                    { "pip", "Here. My last Home Oven, and enough for Eggs Benedict, three times over in case it goes wrong." },
                    { "pip", "Place the oven, wrench it, open the Cookbook and press Cook this. The oven card tells you the rest." },
                    { "pip", "When an ingredient is due, the card lights up with an Add button. When it says PUNCH TO SERVE, punch!" },
                    { "pip", "Go on. Make something. Anything. I haven\'t eaten since the storm." }
                },
                give = { {
                        id = 4618,
                        count = 1
                    }, {
                        id = 956,
                        count = 3,
                        free = true
                    }, {
                        id = 874,
                        count = 3,
                        free = true
                    }, {
                        id = 4586,
                        count = 3,
                        free = true
                    }, {
                        id = 868,
                        count = 3,
                        free = true
                    }, {
                        id = 4568,
                        count = 3,
                        free = true
                    } },
                task = {
                    event = "cook",
                    need = 1,
                    text = "Cook any dish",
                    hint = "Wrench an oven, open the Cookbook and press Cook this."
                },
                outro = { { "pip", "You did it! You actually did it! Is that... is that for me?" }, { "you", "It\'s a little lopsided." }, { "pip", "Lopsided food is honest food. Mmm. Oh, that\'s good. That\'s REALLY good." }, { "pip", "You\'ve got something, {name}. A spark. Let\'s see how far it goes." } },
                reward = {
                    lunarium = 40,
                    chefXp = 100,
                    items = {}
                }
            },
            {
                key = "heat",
                summary = "Pip\'s second lesson is patience. High heat cooks fast and burns faster, low heat forgives a wandering eye, and the dial can be turned mid-cook.",
                title = "Low and Slow",
                intro = { { "pip", "Lesson two: heat. Most cooks think hotter means better. Most cooks are wrong." }, { "pip", "High heat cooks three times as fast, but you get three times less time to react." }, { "pip", "Low heat is patient. It forgives you for looking away to wave at a friend." }, { "pip", "And here\'s my secret: you can turn the dial mid-cook. Wrench the oven and change it." }, { "you", "So if something\'s cooking too fast, I just turn it down?" }, { "pip", "Exactly! Turning it down buys you time. Turning it up catches you up. The dial is your friend." }, { "pip", "Berry Crepes, this time. Two goes\' worth. Bring me one at 80% or better." } },
                give = { {
                        id = 4562,
                        count = 2,
                        free = true
                    }, {
                        id = 874,
                        count = 2,
                        free = true
                    }, {
                        id = 868,
                        count = 2,
                        free = true
                    }, {
                        id = 196,
                        count = 2,
                        free = true
                    }, {
                        id = 4572,
                        count = 4,
                        free = true
                    } },
                task = {
                    event = "cook",
                    min = 80,
                    need = 1,
                    text = "Cook a dish at 80% or better",
                    hint = "Low heat gives you the most time. Add each ingredient the moment the card says."
                },
                outro = { { "pip", "Eighty-plus! Look at that colour. Golden. Like a sunrise you can eat." }, { "pip", "When I was your age I set fire to a crepe so badly it got its own weather report." }, { "you", "That can\'t be true." }, { "pip", "It was a small weather report. Local news. Anyway! You\'re doing better than I did." } },
                reward = {
                    lunarium = 40,
                    chefXp = 150,
                    items = {}
                }
            },
            {
                key = "spice",
                summary = "Sugar, Salt and Pepper. Every recipe wants an exact amount, and each one off costs quality. Somewhere in the lesson, Pip mentions a diner, then quickly changes the subject.",
                title = "A Pinch of Salt",
                intro = { { "pip", "Lesson three is small but mighty. Spices. Sugar, Salt and Pepper." }, { "pip", "Every recipe wants an exact amount. Too little and it\'s bland. Too much and it\'s... a lot." }, { "pip", "Each one off costs you eleven points of quality. Eleven! For one sprinkle!" }, { "pip", "The oven card shows a chip for each spice: 1/1 in green means just right." }, { "you", "And Cook this puts them in for me?" }, { "pip", "It does! But a real chef knows why. Cook me a recipe that wants spices, with exactly the right ones." } },
                give = { {
                        id = 956,
                        count = 2,
                        free = true
                    }, {
                        id = 874,
                        count = 2,
                        free = true
                    }, {
                        id = 4586,
                        count = 2,
                        free = true
                    }, {
                        id = 868,
                        count = 2,
                        free = true
                    }, {
                        id = 4568,
                        count = 2,
                        free = true
                    } },
                task = {
                    event = "cookspiced",
                    need = 1,
                    text = "Cook a spiced recipe with exactly the right spices",
                    hint = "Eggs Benedict wants 1 Salt. Watch the spice chips on the oven card."
                },
                outro = { { "pip", "Perfectly seasoned. Not a grain out of place. I\'m getting a little emotional." }, { "pip", "Sorry. It\'s just... this is how I used to cook. Back at the diner." }, { "you", "The diner?" }, { "pip", "Ah. I said that out loud, didn\'t I. Let\'s... let\'s talk about it after one more lesson." } },
                reward = {
                    lunarium = 60,
                    chefXp = 200,
                    items = {}
                }
            },
            {
                key = "stars",
                summary = "Before the storm, Pip ran the Firefly Diner: twelve seats, one oven and a bell that stuck. They\'re ready to open it again, if you can cook something worth three stars.",
                title = "Three Stars",
                intro = { { "pip", "Okay. Deep breath. The truth, {name}." }, { "pip", "Before the storm I ran a little diner. The Firefly Diner. Twelve seats, one oven, a bell that stuck." }, { "pip", "Every evening the line went out the door. People came for the food and stayed for the bad jokes." }, { "pip", "The storm took the cart, the bell, the tables. I\'ve been too scared to start again." }, { "you", "So start again. I\'ll help." }, { "pip", "You would? Then show me you\'re ready. A three-star dish. 95% or better." }, { "pip", "Everything at its sweet spot, every spice exact. The card turns green when it\'s perfect." } },
                give = { {
                        id = 4562,
                        count = 2,
                        free = true
                    }, {
                        id = 874,
                        count = 2,
                        free = true
                    }, {
                        id = 868,
                        count = 2,
                        free = true
                    }, {
                        id = 196,
                        count = 2,
                        free = true
                    }, {
                        id = 4572,
                        count = 4,
                        free = true
                    } },
                task = {
                    event = "cook",
                    min = 95,
                    need = 1,
                    text = "Cook a 3-star dish (95% or better)",
                    hint = "Serve the moment the card turns green and says PUNCH TO SERVE."
                },
                outro = { { "pip", "Three stars. THREE. STARS." }, { "pip", "That\'s it. That\'s the one. I\'d put that on the menu with your name next to it." }, { "pip", "Right! No more hiding behind the castle. We\'re opening the diner. Tonight!" }, { "you", "Tonight?!" }, { "pip", "Customers wait for no chef! Come find me when you\'re ready for opening night." } },
                reward = {
                    lunarium = 80,
                    chefXp = 300,
                    items = {}
                }
            },
            {
                key = "opening",
                summary = "Opening night. Customers line up at the counter, the pantry is stocked, and Pip is front of house with the same three jokes. The kitchen is yours.",
                title = "Opening Night",
                intro = { { "pip", "Welcome to the Firefly Diner! Well. It\'s a door for now. The rest is through the door." }, { "pip", "Here\'s how a shift works. Customers come in and line up. Each one wants one dish from your menu." }, { "pip", "The pantry is free tonight. Cook, punch the oven to plate it, then tap the customer to serve." }, { "pip", "Fast and good means big tips. Too slow and they leave. Wrong dish and they sulk." }, { "you", "And you\'ll be...?" }, { "pip", "Front of house! Smiling, pouring water, telling the same three jokes. Go on, chef. Your kitchen." } },
                task = {
                    event = "dinershift",
                    need = 1,
                    text = "Run a Firefly Diner shift",
                    hint = "Talk to Pip and press Open the Diner, or use the Events card."
                },
                outro = { { "pip", "Did you SEE them? The line! The faces! That little kid who ate two portions!" }, { "pip", "The Firefly Diner is open again, {name}. Because of you." }, { "pip", "This apron\'s yours. It was going to be for my next head chef. Turns out I\'ve found one." }, { "pip", "Come back any time. The diner\'s open whenever you are. And bring an appetite. Or a friend\'s." } },
                reward = {
                    lunarium = 120,
                    chefXp = 400,
                    items = { {
                            id = 11060,
                            count = 1
                        } }
                }
            }
        },
        finale = { { "pip", "Chef {name}! Ready for another shift? The regulars keep asking for you." } }
    },
    winter = v3,
    wizard = v4,
    ringmaster = v5,
    gloom = v6,
    firstlight = v8,
    lazyskeleton = {
        key = "lazyskeleton",
        title = "A Bad Time in the Clouds",
        icon = 112,
        invite = true,
        npc = {
            key = "lazyskeleton",
            name = "mysterious skeleton",
            facing = -1,
            customNpc = true,
            world = LazySkeletonConfig.WORLD,
            x = LazySkeletonConfig.TILE_X,
            y = LazySkeletonConfig.TILE_Y,
            outfit = {},
            color = Color3.fromRGB(98, 214, 255),
            sprite = {
                defaultPose = "idle1",
                image = LazySkeletonConfig.SHEET,
                cell = LazySkeletonConfig.CELL,
                poses = LazySkeletonConfig.POSES
            },
            voiceId = LazySkeletonConfig.VOICE_ID,
            font = Font.fromEnum(Enum.Font.Cartoon)
        },
        chapters = {
            {
                key = "badtime",
                title = "A Bad Time in the Clouds",
                summary = "Someone in a blue hoodie is napping under STARLIGHT. Talk to him on the lower Cloud Sea, or test your luck by punching him three times.",
                externalReward = true,
                intro = {},
                task = {
                    event = "lazyskeleton_win",
                    need = 1,
                    text = "Survive or spare the blue skeleton under STARLIGHT",
                    hint = "Drop down to the lower Cloud Sea in STARLIGHT. Chat with the blue skeleton or punch him three times."
                },
                outro = {},
                reward = {
                    chefXp = 0,
                    lunarium = LazySkeletonConfig.REWARD_LUNARIUM,
                    items = {},
                    gems = LazySkeletonConfig.REWARD_GEMS,
                    title = LazySkeletonConfig.TITLE_NAME
                }
            }
        },
        finale = { {
                "lazyskeleton",
                "heya, champ. still got that one gem?",
                pose = "idle2"
            } }
    }
};
u1.ORDER = { "firstlight", "chef", "winter", "wizard", "ringmaster", "gloom", "lazyskeleton" };

function u1.Get(p9: string) -- Line: 1098
    -- upvalues: u1 (copy)
    return u1.LINES[p9];
end;

function u1.InSeason(p10: table) -- Line: 1104
    -- upvalues: ReplicatedStorage (copy)
    local season = p10.season;

    if not season then
        return true;
    end;

    local Attribute = ReplicatedStorage:GetAttribute("SeasonalEvents");

    if typeof(Attribute) ~= "string" then
        return false;
    end;

    for i in string.gmatch(Attribute, "[^,]+") do
        if i == season then
            return true;
        end;
    end;

    return false;
end;

function u1.Tracked(p11: table, p12: any) -- Line: 1118
    local v13 = nil;

    for _, v in ipairs(p11) do
        if not (v.done and not v.legend or (v.away or v.locked)) then
            if v.key == p12 then
                return v;
            end;

            v13 = v13 or v;
        end;
    end;

    return v13;
end;

function u1.BubblesEarned(p14: table, p15: number, p16: boolean) -- Line: 1130
    local v17 = {};

    for i, v in ipairs(p14.chapters) do
        if (p16 or i < p15) and v.reward.bubble then
            table.insert(v17, v.reward.bubble);
        end;
    end;

    return v17;
end;

function u1.Npc(p18: string) -- Line: 1139
    -- upvalues: u1 (copy)
    for _, v in pairs(u1.LINES) do
        if v.npc.key == p18 then
            return v.npc, v;
        end;
    end;

    return nil, nil;
end;

function u1.Lines(p19: table, p20: number, p21: string) -- Line: 1147
    if p21 == "finale" then
        return p19.finale;
    end;

    local v22 = p19.chapters[p20];

    if not v22 then
        return {};
    end;

    if p21 == "intro" then
        return v22.intro;
    end;

    return v22.outro;
end;

return u1;