-- Decompiled with Potassium's decompiler.

local u5 = {
    DAY = 86400,
    SLOTS = 6,
    GOAL = 500,
    WAITING_ATTRIBUTE = "TrainingWaiting",
    TASKS = {
        {
            key = "checkin",
            group = "fixed",
            text = "Check in",
            target = 1,
            sparks = 100,
            event = "checkin",
            icon = 1066
        },
        {
            key = "break",
            group = "build",
            text = "Break 150 blocks",
            target = 150,
            sparks = 100,
            event = "break",
            icon = 98
        },
        {
            key = "place",
            group = "build",
            text = "Place 100 blocks",
            target = 100,
            sparks = 100,
            event = "place",
            icon = 2
        },
        {
            key = "plant",
            group = "farm",
            text = "Plant 25 seeds",
            target = 25,
            sparks = 100,
            event = "plant",
            icon = 3
        },
        {
            key = "harvest",
            group = "farm",
            text = "Harvest 10 trees",
            target = 10,
            sparks = 100,
            event = "harvest",
            icon = 676
        },
        {
            key = "splice",
            group = "farm",
            text = "Splice 3 seeds",
            target = 3,
            sparks = 100,
            event = "splice",
            icon = 7046
        },
        {
            key = "provider",
            group = "farm",
            text = "Collect from 5 providers",
            target = 5,
            sparks = 100,
            event = "provider",
            icon = 866,
            note = "Cows, chickens and other providers"
        },
        {
            key = "xp",
            group = "xp",
            text = "Earn 1,500 XP",
            target = 1500,
            sparks = 100,
            event = "xp",
            icon = 1488,

            count = function(p1: number?, p2: number?) -- Line: 28, Name: amountOf
                return (typeof(p2) ~= "number" or p2 <= 0) and 0 or p2;
            end
        },
        {
            key = "lifegoal",
            group = "goals",
            text = "Turn in a Life Goal",
            target = 1,
            sparks = 100,
            event = "lifegoal",
            icon = 1486,
            note = "Life Goals are in the Quests tab"
        },
        {
            key = "dailyquest",
            group = "goals",
            text = "Finish Crazy Jim\'s Daily Quest",
            target = 1,
            sparks = 200,
            event = "dailyquest",
            icon = 3898,
            note = "Quests tab, or dial 12345 on a Telephone"
        },
        {
            key = "fish1",
            group = "fish",
            text = "Catch a fish",
            target = 1,
            sparks = 100,
            event = "fish",
            icon = 2912,
            note = "Needs a Fishing Rod and bait"
        },
        {
            key = "fish5",
            group = "fish",
            text = "Catch 5 fish",
            target = 5,
            sparks = 200,
            event = "fish",
            icon = 2912,
            note = "Needs a Fishing Rod and bait"
        },
        {
            key = "geiger",
            group = "science",
            text = "Find a Geiger crystal",
            target = 1,
            sparks = 200,
            event = "geiger",
            icon = 2204,
            note = "Needs a charged Geiger Counter"
        },
        {
            key = "surgery",
            group = "science",
            text = "Finish a surgery",
            target = 1,
            sparks = 200,
            event = "surgery",
            icon = 1260,
            note = "Needs surgical tools and a patient"
        },
        {
            key = "cook",
            group = "cook",
            text = "Cook a dish",
            target = 1,
            sparks = 100,
            event = "cook",
            icon = 4618,
            note = "Any real recipe that isn\'t ruined"
        },
        {
            key = "cook80",
            group = "cook",
            text = "Cook a dish at 80% or better",
            target = 1,
            sparks = 200,
            event = "cook",
            icon = 966,
            note = "Watch the heat and the timer",

            count = function(p3, p4) -- Line: 59, Name: count
                return typeof(p4) == "number" and p4 >= 80 and 1 or 0;
            end
        },
        {
            key = "petwin",
            group = "pets",
            text = "Win a pet battle",
            target = 1,
            sparks = 200,
            event = "petwin",
            icon = 3552,
            note = "Trials, the Moonspire or the Pet Trainer"
        },
        {
            key = "petwin3",
            group = "pets",
            text = "Win 3 pet battles",
            target = 3,
            sparks = 200,
            event = "petwin",
            icon = 3672,
            note = "Trials, the Moonspire or the Pet Trainer"
        }
    },
    BY_KEY = {}
};

for _, v in ipairs(u5.TASKS) do
    u5.BY_KEY[v.key] = v;
end;

u5.MILESTONES = { {
        at = 100,
        kind = "gems",
        amount = 200,
        label = "200 Gems",
        icon = 112
    }, {
        at = 200,
        kind = "glow",
        amount = 20,
        label = "20 Glow",
        icon = 1066
    }, {
        at = 300,
        kind = "gems",
        amount = 300,
        label = "300 Gems",
        icon = 112
    }, {
        at = 400,
        kind = "xp",
        amount = 1500,
        label = "1,500 XP",
        icon = 1488
    }, {
        at = 500,
        kind = "lunarium",
        amount = 60,
        label = "60 Lunarium",
        icon = 9508
    } };
local u6 = { "build", "farm", "xp", "goals", "fish", "science", "cook", "pets" };

function u5.Today(p7: number?) -- Line: 80
    -- upvalues: u5 (copy)
    local v8 = p7 or os.time();

    return math.floor(v8) // u5.DAY;
end;

local function shuffle(p9: table, p10: userdata) -- Line: 84
    for i = #p9, 2, -1 do
        local v11 = p10:NextInteger(1, i);
        local v12 = p9[i];
        p9[i] = p9[v11];
        p9[v11] = v12;
        local _ = i;
    end;
end;

function u5.Board(p13: number) -- Line: 93
    -- upvalues: u6 (copy), shuffle (copy), u5 (copy)
    local Random_new_ret = Random.new(p13 * 6271 + 40503);
    local table_clone_ret = table.clone(u6);
    shuffle(table_clone_ret, Random_new_ret);
    local v14 = { "checkin" };

    for i = 1, u5.SLOTS - 1 do
        local v15 = i;
        local v16 = {};

        for _, v in ipairs(u5.TASKS) do
            if v.group == table_clone_ret[v15] then
                table.insert(v16, v.key);
            end;
        end;

        local v17 = v16[Random_new_ret:NextInteger(1, #v16)];
        table.insert(v14, v17);
    end;

    return v14;
end;

function u5.SwapFor(p18: table, p19: userdata) -- Line: 109
    -- upvalues: u5 (copy)
    local v20 = {};

    for _, v in ipairs(p18) do
        local v21 = u5.BY_KEY[v];

        if v21 then
            v20[v21.group] = true;
        end;
    end;

    local v22 = {};

    for _, v in ipairs(u5.TASKS) do
        if not v20[v.group] then
            table.insert(v22, v.key);
        end;
    end;

    if #v22 == 0 then
        return nil;
    end;

    return v22[p19:NextInteger(1, #v22)];
end;

return table.freeze(u5);