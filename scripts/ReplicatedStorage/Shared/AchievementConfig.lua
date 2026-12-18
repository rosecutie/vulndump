-- Decompiled with Potassium's decompiler.

local u1 = {
    ATTRIBUTE = "Achievements",
    HIGH_DIVISION_REWARD = 50000,
    HIGH_DIVISION_MIN_LEVEL = 25,
    DIVISIONS = table.freeze({
        {
            key = "Bronze",
            reward = 300,
            lunarium = 5,
            color = Color3.fromRGB(226, 146, 78),
            shade = Color3.fromRGB(128, 66, 28)
        },
        {
            key = "Silver",
            reward = 2000,
            lunarium = 10,
            color = Color3.fromRGB(214, 224, 238),
            shade = Color3.fromRGB(102, 116, 138)
        },
        {
            key = "Gold",
            reward = 10000,
            lunarium = 20,
            color = Color3.fromRGB(255, 208, 64),
            shade = Color3.fromRGB(160, 102, 8)
        },
        {
            key = "Platinum",
            reward = 50000,
            lunarium = 30,
            color = Color3.fromRGB(170, 240, 248),
            shade = Color3.fromRGB(56, 128, 150)
        },
        {
            key = "Ruby",
            reward = 75000,
            lunarium = 40,
            color = Color3.fromRGB(255, 92, 120),
            shade = Color3.fromRGB(128, 16, 44)
        },
        {
            key = "Sapphire",
            reward = 150000,
            lunarium = 60,
            color = Color3.fromRGB(98, 150, 255),
            shade = Color3.fromRGB(22, 46, 140)
        }
    })
};
local u2 = {};

for _, v in ipairs(u1.DIVISIONS) do
    u2[v.key] = v;
end;

local v3 = {
    {
        id = "builder",
        name = "Builder",
        desc = "Place 100 blocks of any type.",
        division = "Bronze",
        stat = "placed",
        need = 100,
        icon = 2
    },
    {
        id = "farmer",
        name = "Farmer",
        desc = "Harvest 100 trees.",
        division = "Bronze",
        stat = "harvested",
        need = 100,
        icon = 3
    },
    {
        id = "demolition",
        name = "Demolition",
        desc = "Smash 100 blocks.",
        division = "Bronze",
        stat = "broken",
        need = 100,
        icon = 98
    },
    {
        id = "packrat",
        name = "Packrat",
        desc = "Collect 1,000 gems.",
        division = "Bronze",
        stat = "gemsCollected",
        need = 1000,
        icon = 112
    },
    {
        id = "big_spender",
        name = "Big Spender",
        desc = "Spend 10,000 gems in the store.",
        division = "Bronze",
        stat = "spent",
        need = 10000,
        icon = 1434
    },
    {
        id = "trashman",
        name = "Trashman",
        desc = "Trash 5,000 items.",
        division = "Bronze",
        stat = "trashed",
        need = 5000,
        icon = 856
    },
    {
        id = "paint_the_town_blue",
        name = "Paint The Town Blue",
        desc = "Use 100 consumable items.",
        division = "Bronze",
        stat = "consumed",
        need = 100,
        icon = 3486
    },
    {
        id = "embiggened",
        name = "Embiggened",
        desc = "Upgrade your backpack to 26 slots.",
        division = "Bronze",
        stat = "slots",
        need = 26,
        icon = 448
    },
    {
        id = "mine_all_mine",
        name = "Mine, All Mine",
        desc = "Place a lock.",
        division = "Bronze",
        stat = "locks",
        need = 1,
        icon = 202
    },
    {
        id = "ding",
        name = "Ding!",
        desc = "Reach level 10.",
        division = "Bronze",
        stat = "level",
        need = 10,
        icon = 4370
    },
    {
        id = "social_butterfly",
        name = "Social Butterfly",
        desc = "Be in a world with 20 other people.",
        division = "Bronze",
        stat = "crowd",
        need = 20,
        icon = 882
    },
    {
        id = "milkin_it",
        name = "Milkin\' It",
        desc = "Collect 100 items from providers like Cows.",
        division = "Bronze",
        stat = "providers",
        need = 100,
        icon = 866
    },
    {
        id = "surgeon",
        name = "Surgeon",
        desc = "Perform a successful surgery.",
        division = "Bronze",
        stat = "surgeries",
        need = 1,
        icon = 1260
    },
    {
        id = "legen",
        name = "Legen...",
        desc = "Complete one step of a Legendary Quest.",
        division = "Bronze",
        stat = "legendSteps",
        need = 1,
        icon = 1790
    },
    {
        id = "radiation_hunter",
        name = "Radiation Hunter",
        desc = "Find a radioactive item with a Geiger Counter.",
        division = "Bronze",
        stat = "radioactive",
        need = 1,
        icon = 2204
    },
    {
        id = "who_ya_gonna_call",
        name = "Who Ya Gonna Call?",
        desc = "Capture 10 Ghosts.",
        division = "Bronze",
        stat = "ghostsCaught",
        need = 10,
        icon = 3722
    },
    {
        id = "mastermind",
        name = "Mastermind",
        desc = "Capture 10 Mind Ghosts.",
        division = "Bronze",
        stat = "mindGhostsCaught",
        need = 10,
        icon = 6080
    },
    {
        id = "pro_builder",
        name = "Pro Builder",
        desc = "Place 1,000 blocks of any type.",
        division = "Silver",
        stat = "placed",
        need = 1000,
        icon = 2
    },
    {
        id = "farmer_in_the_dell",
        name = "Farmer In The Dell",
        desc = "Harvest 1,000 trees.",
        division = "Silver",
        stat = "harvested",
        need = 1000,
        icon = 3
    },
    {
        id = "wrecking_crew",
        name = "Wrecking Crew",
        desc = "Smash 1,000 blocks.",
        division = "Silver",
        stat = "broken",
        need = 1000,
        icon = 98
    },
    {
        id = "hoarder",
        name = "Hoarder",
        desc = "Collect 25,000 gems.",
        division = "Silver",
        stat = "gemsCollected",
        need = 25000,
        icon = 112
    },
    {
        id = "ol_moneybags",
        name = "Ol\' Moneybags",
        desc = "Spend 100,000 gems in the store.",
        division = "Silver",
        stat = "spent",
        need = 100000,
        icon = 1434
    },
    {
        id = "givin_a_hoot",
        name = "Givin\' A Hoot",
        desc = "Trash 50,000 items.",
        division = "Silver",
        stat = "trashed",
        need = 50000,
        icon = 856
    },
    {
        id = "splat",
        name = "Splat!",
        desc = "Use 1,000 consumable items.",
        division = "Silver",
        stat = "consumed",
        need = 1000,
        icon = 3486
    },
    {
        id = "space_commander",
        name = "Space Commander",
        desc = "Upgrade your backpack to 86 slots.",
        division = "Silver",
        stat = "slots",
        need = 86,
        icon = 448
    },
    {
        id = "let_the_right_one_in",
        name = "Let The Right One In",
        desc = "Reach level 10 and get added to someone else\'s lock.",
        division = "Silver",
        stat = "accessGranted",
        need = 1,
        icon = 202,
        also = {
            stat = "level",
            need = 10
        }
    },
    {
        id = "long_time_fan",
        name = "Long Time Fan",
        desc = "Reach level 50.",
        division = "Silver",
        stat = "level",
        need = 50,
        icon = 1412
    },
    {
        id = "social_monarch",
        name = "Social Monarch",
        desc = "Be in a world with 50 other people.",
        division = "Silver",
        stat = "crowd",
        need = 50,
        icon = 7196
    },
    {
        id = "moo_juice",
        name = "Moo Juice",
        desc = "Collect 500 items from providers like Cows.",
        division = "Silver",
        stat = "providers",
        need = 500,
        icon = 866
    },
    {
        id = "chief_of_surgery",
        name = "Chief Of Surgery",
        desc = "Perform 20 successful surgeries.",
        division = "Silver",
        stat = "surgeries",
        need = 20,
        icon = 1260
    },
    {
        id = "wait_for_it",
        name = "Wait For It...",
        desc = "Complete 10 steps of Legendary Quests.",
        division = "Silver",
        stat = "legendSteps",
        need = 10,
        icon = 1790
    },
    {
        id = "growing_a_third_arm",
        name = "Growing A Third Arm",
        desc = "Find 200 radioactive items.",
        division = "Silver",
        stat = "radioactive",
        need = 200,
        icon = 2204
    },
    {
        id = "aint_afraid",
        name = "Ain\'t Afraid",
        desc = "Capture 100 Ghosts.",
        division = "Silver",
        stat = "ghostsCaught",
        need = 100,
        icon = 3716
    },
    {
        id = "matter_over_mind",
        name = "Matter Over Mind",
        desc = "Capture 100 Mind Ghosts.",
        division = "Silver",
        stat = "mindGhostsCaught",
        need = 100,
        icon = 6092
    },
    {
        id = "ghost_hunter",
        name = "Ghost Hunter",
        desc = "Reach Ghost Hunter level 10.",
        division = "Silver",
        stat = "ghostLevel",
        need = 10,
        icon = 3716
    },
    {
        id = "golden_touch",
        name = "Golden Touch",
        desc = "Catch 10 Golden Ghosts.",
        division = "Silver",
        stat = "goldenGhosts",
        need = 10,
        icon = 242
    },
    {
        id = "star_hoarder",
        name = "Star Hoarder",
        desc = "Find 5 pieces of clothing on Star Voyages.",
        division = "Silver",
        stat = "starClothing",
        need = 5,
        icon = 6352
    },
    {
        id = "expert_builder",
        name = "Expert Builder",
        desc = "Place 100,000 blocks of any type.",
        division = "Gold",
        stat = "placed",
        need = 100000,
        icon = 7070
    },
    {
        id = "farmasaurus_rex",
        name = "Farmasaurus Rex",
        desc = "Harvest 100,000 trees.",
        division = "Gold",
        stat = "harvested",
        need = 100000,
        icon = 7064
    },
    {
        id = "annihilator",
        name = "Annihilator",
        desc = "Smash 100,000 blocks.",
        division = "Gold",
        stat = "broken",
        need = 100000,
        icon = 98
    },
    {
        id = "filthy_rich",
        name = "Filthy Rich",
        desc = "Reach level 35 and hold 500,000 gems.",
        division = "Gold",
        stat = "gemsHeld",
        need = 500000,
        icon = 15860,
        also = {
            stat = "level",
            need = 35
        }
    },
    {
        id = "one_meeelion",
        name = "One MEEELlion",
        desc = "Spend 1,000,000 gems in the store.",
        division = "Gold",
        stat = "spent",
        need = 1000000,
        icon = 1434
    },
    {
        id = "ocd",
        name = "OCD",
        desc = "Trash 500,000 items.",
        division = "Gold",
        stat = "trashed",
        need = 500000,
        icon = 856
    },
    {
        id = "mad_vandal",
        name = "Mad Vandal",
        desc = "Use 25,000 consumable items.",
        division = "Gold",
        stat = "consumed",
        need = 25000,
        icon = 3486
    },
    {
        id = "master_of_space_and_time",
        name = "Master Of Space And Time",
        desc = "Upgrade your backpack to 196 slots.",
        division = "Gold",
        stat = "slots",
        need = 196,
        icon = 9412
    },
    {
        id = "this_land_is_my_land",
        name = "This Land Is My Land",
        desc = "Reach level 25 and lock a world with a World Lock.",
        division = "Gold",
        stat = "worldLocks",
        need = 1,
        icon = 242,
        also = {
            stat = "level",
            need = 25
        }
    },
    {
        id = "obsessive_growtopian",
        name = "Obsessive Growtopian",
        desc = "Reach level 99.",
        division = "Gold",
        stat = "level",
        need = 99,
        icon = 3138
    },
    {
        id = "kevin_bacon",
        name = "Kevin Bacon",
        desc = "Be in a world with 70 other people.",
        division = "Gold",
        stat = "crowd",
        need = 70,
        icon = 4586
    },
    {
        id = "collector_extraordinaire",
        name = "Collector Extraordinaire",
        desc = "Collect 10,000 items from providers like Cows.",
        division = "Gold",
        stat = "providers",
        need = 10000,
        icon = 866
    },
    {
        id = "surgeon_general",
        name = "Surgeon General",
        desc = "Perform 100 successful surgeries.",
        division = "Gold",
        stat = "surgeries",
        need = 100,
        icon = 3130
    },
    {
        id = "dary",
        name = "DARY!",
        desc = "Finish a Legendary Quest and become LEGENDARY!",
        division = "Gold",
        stat = "legendsDone",
        need = 1,
        icon = 1794
    },
    {
        id = "fishmaster",
        name = "Fishmaster",
        desc = "Catch a 200 lb fish.",
        division = "Gold",
        stat = "biggestFish",
        need = 200,
        icon = 2912
    },
    {
        id = "ghosted",
        name = "Ghosted",
        desc = "Capture 1,000 Ghosts.",
        division = "Gold",
        stat = "ghostsCaught",
        need = 1000,
        icon = 3730
    },
    {
        id = "ghostbreaker",
        name = "Ghostbreaker",
        desc = "Reach Ghost Hunter level 30.",
        division = "Gold",
        stat = "ghostLevel",
        need = 30,
        icon = 6086
    },
    {
        id = "the_special",
        name = "The Special",
        desc = "Place 1,000,000 blocks of any type.",
        division = "Platinum",
        stat = "placed",
        need = 1000000,
        icon = 7070
    },
    {
        id = "crazy_farmer",
        name = "Crazy Farmer",
        desc = "Harvest 1,000,000 trees.",
        division = "Platinum",
        stat = "harvested",
        need = 1000000,
        icon = 7064
    },
    {
        id = "berserk",
        name = "Berserk",
        desc = "Smash 1,000,000 blocks.",
        division = "Platinum",
        stat = "broken",
        need = 1000000,
        icon = 1438
    },
    {
        id = "millionaire",
        name = "Millionaire",
        desc = "Reach level 50 and hold 1,000,000 gems.",
        division = "Platinum",
        stat = "gemsHeld",
        need = 1000000,
        icon = 596,
        also = {
            stat = "level",
            need = 50
        }
    },
    {
        id = "void",
        name = "VOID",
        desc = "Trash 1,000,000 items.",
        division = "Platinum",
        stat = "trashed",
        need = 1000000,
        icon = 10374
    },
    {
        id = "mad_shopper",
        name = "Mad Shopper",
        desc = "Spend 10,000,000 gems in the store.",
        division = "Platinum",
        stat = "spent",
        need = 10000000,
        icon = 1434
    },
    {
        id = "consumer",
        name = "Consumer",
        desc = "Use 50,000 consumable items.",
        division = "Platinum",
        stat = "consumed",
        need = 50000,
        icon = 3486
    },
    {
        id = "providers_will_provide",
        name = "Providers Will Provide",
        desc = "Collect 1,000,000 items from providers like Cows.",
        division = "Platinum",
        stat = "providers",
        need = 1000000,
        icon = 928
    },
    {
        id = "the_doctor",
        name = "The Doctor",
        desc = "Perform 1,000 successful surgeries.",
        division = "Platinum",
        stat = "surgeries",
        need = 1000,
        icon = 4296
    },
    {
        id = "showoff",
        name = "Showoff",
        desc = "Reach level 50 and lock a world with a Diamond Lock.",
        division = "Platinum",
        stat = "diamondLock",
        need = 1,
        icon = 1796,
        also = {
            stat = "level",
            need = 50
        }
    },
    {
        id = "ringu",
        name = "Ringu",
        desc = "Earn a ring from the Ringmaster.",
        division = "Platinum",
        stat = "rings",
        need = 1,
        icon = 1996
    },
    {
        id = "first_birthday",
        name = "First Birthday",
        desc = "Have a FireflyTopia account for a whole year.",
        division = "Platinum",
        stat = "days",
        need = 365,
        icon = 13028
    },
    {
        id = "second_birthday",
        name = "Second Birthday",
        desc = "Reach level 50 and play FireflyTopia for 2 whole years.",
        division = "Platinum",
        stat = "days",
        need = 730,
        icon = 4378,
        also = {
            stat = "level",
            need = 50
        }
    },
    {
        id = "star_bling",
        name = "Star Bling",
        desc = "Complete a voyage with all six ship systems fully upgraded.",
        division = "Platinum",
        stat = "starBling",
        need = 1,
        icon = 6486
    },
    {
        id = "master_builder",
        name = "Master Builder",
        desc = "Reach level 10 as a Builder.",
        division = "Ruby",
        stat = "builderLevel",
        need = 10,
        icon = 7070
    },
    {
        id = "master_farmer",
        name = "Master Farmer",
        desc = "Reach level 10 as a Farmer.",
        division = "Ruby",
        stat = "farmerLevel",
        need = 10,
        icon = 7064
    },
    {
        id = "master_surgeon",
        name = "Master Surgeon",
        desc = "Reach level 10 as a Surgeon.",
        division = "Ruby",
        stat = "surgeonLevel",
        need = 10,
        icon = 7068
    },
    {
        id = "master_fisher",
        name = "Master Fisher",
        desc = "Reach level 10 as a Fisher.",
        division = "Ruby",
        stat = "fisherLevel",
        need = 10,
        icon = 7072
    },
    {
        id = "master_chef",
        name = "Master Chef",
        desc = "Reach level 10 as a Chef.",
        division = "Ruby",
        stat = "chefLevel",
        need = 10,
        icon = 7076
    },
    {
        id = "master_star_captain",
        name = "Master Star Captain",
        desc = "Reach level 10 as a Star Captain.",
        division = "Ruby",
        stat = "startopianLevel",
        need = 10,
        icon = 2204
    },
    {
        id = "jack_of_all_trades",
        name = "Jack of All Trades",
        desc = "Reach level 10 in all six roles.",
        division = "Ruby",
        stat = "rolesMastered",
        need = 6,
        icon = 1486
    },
    {
        id = "bossed_around",
        name = "Bossed Around",
        desc = "Help bust a Boss Ghost.",
        division = "Ruby",
        stat = "bossGhosts",
        need = 1,
        icon = 6078
    },
    {
        id = "ascended",
        name = "Ascended",
        desc = "Land on a planet in the Heart of the Galaxy.",
        division = "Ruby",
        stat = "starAscended",
        need = 1,
        icon = 6440
    },
    {
        id = "descended",
        name = "Descended",
        desc = "Land on a planet in The Desolate Waste.",
        division = "Ruby",
        stat = "starDescended",
        need = 1,
        icon = 6476
    },
    {
        id = "ascended_universe",
        name = "Ascended Universe",
        desc = "Make 500 landings in the Heart of the Galaxy.",
        division = "Sapphire",
        stat = "starAscended",
        need = 500,
        icon = 6498
    },
    {
        id = "descended_universe",
        name = "Descended Universe",
        desc = "Make 500 landings in The Desolate Waste.",
        division = "Sapphire",
        stat = "starDescended",
        need = 500,
        icon = 6480
    },
    {
        id = "interstellar_tycoon",
        name = "Interstellar Tycoon",
        desc = "Make 500 landings in each of the two final sectors.",
        division = "Sapphire",
        stat = "starAscended",
        need = 500,
        icon = 6418,
        also = {
            stat = "starDescended",
            need = 500
        }
    },
    {
        id = "big_showoff",
        name = "Big Showoff",
        desc = "Reach level 75 and lock a world with a Blue Gem Lock.",
        division = "Sapphire",
        stat = "blueGemLock",
        need = 1,
        icon = 7188,
        also = {
            stat = "level",
            need = 75
        }
    },
    {
        id = "boss_ghost_toast",
        name = "Boss Ghost: Toast",
        desc = "Help bust 10 Boss Ghosts.",
        division = "Sapphire",
        stat = "bossGhosts",
        need = 10,
        icon = 6060
    },
    {
        id = "ghost_lord",
        name = "Lord of the Dead",
        desc = "Reach Ghost Hunter level 60.",
        division = "Sapphire",
        stat = "ghostLevel",
        need = 60,
        icon = 8496
    }
};

for _, v in ipairs(v3) do
    if v.also then
        table.freeze(v.also);
    end;

    table.freeze(v);
end;

u1.LIST = table.freeze(v3);
local v4 = {};
local v5 = {};

for _, v in ipairs(v3) do
    assert(u2[v.division], v.id);
    v4[v.id] = v;
    local v6 = {};
    local v7;

    if v.also then
        v7 = v.also.stat;
    else
        v7 = nil;
    end;

    v6[1], v6[2] = v.stat, v7;
    local v8 = v;

    for _, v2 in ipairs(v6) do
        v5[v2] = v5[v2] or {};
        table.insert(v5[v2], v8);
    end;
end;

u1.BY_ID = v4;
u1.BY_STAT = v5;

function u1.Division(p9: table) -- Line: 153
    -- upvalues: u2 (copy)
    return u2[p9.division];
end;

function u1.Reward(p10: table) -- Line: 157
    -- upvalues: u2 (copy)
    return u2[p10.division].reward;
end;

function u1.Lunarium(p11: table) -- Line: 161
    -- upvalues: u2 (copy)
    return u2[p11.division].lunarium;
end;

function u1.Decode(u12) -- Line: 168
    local v13 = {
        s = {},
        u = {},
        c = {}
    };

    if typeof(u12) ~= "string" or u12 == "" then
        return v13;
    end;

    local success, result = pcall(function() -- Line: 171
        -- upvalues: u12 (copy)
        return game:GetService("HttpService"):JSONDecode(u12);
    end);

    if not success or typeof(result) ~= "table" then
        return v13;
    end;

    for _, v in ipairs({ "s", "u" }) do
        local v14 = result[v];

        if typeof(v14) == "table" then
            local v15 = v;

            for i, v2 in pairs(v14) do
                if typeof(i) == "string" and (typeof(v2) == "number" and v2 == v2) then
                    v13[v15][i] = math.max(0, v2);
                end;
            end;
        end;
    end;

    if typeof(result.c) == "table" then
        for i, v in pairs(result.c) do
            if typeof(i) == "string" and (v == true and v13.u[i]) then
                v13.c[i] = true;
            end;
        end;
    end;

    return v13;
end;

function u1.Progress(p16: table, p17: table) -- Line: 192
    return math.min(p16.s[p17.stat] or 0, p17.need), p17.need;
end;

function u1.Met(p18: table, p19: table) -- Line: 197
    if (p18.s[p19.stat] or 0) < p19.need then
        return false;
    end;

    local also = p19.also;

    return also == nil and true or (p18.s[also.stat] or 0) >= also.need;
end;

function u1.ClaimBlockReason(p20: table, p21: table, p22: number) -- Line: 203
    -- upvalues: u1 (copy)
    if u1.Reward(p21) >= u1.HIGH_DIVISION_REWARD then
        if p22 < u1.HIGH_DIVISION_MIN_LEVEL then
            return "Reach Lv. 25 to claim this high-tier reward.";
        end;

        if not u1.Met(p20, p21) then
            return "Complete all requirements to claim this reward.";
        end;
    elseif p21.also ~= nil and not u1.Met(p20, p21) then
        return "Complete all requirements to claim this reward.";
    end;

    return nil;
end;

function u1.Comma(p23: number) -- Line: 217
    local math_floor_ret = math.floor(p23);

    return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

return u1;