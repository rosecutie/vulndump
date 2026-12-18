-- Decompiled with Potassium's decompiler.

local u3 = {
    PACK = 5,
    MAX_BAIT = 500,
    MAX_TOKENS = 99999999,
    Exchange = table.freeze({
        price = 500,
        amount = 40,
        limit = 4,
        itemId = 9508
    }),

    ExchangeReset = function(p1: number) -- Line: 10, Name: ExchangeReset
        local v2 = p1 // 86400;

        return (v2 + 7 - (v2 - 4) % 7) * 86400;
    end,

    Shop = { {
            key = "bait",
            name = "Dredge Bait",
            price = 75,
            itemId = 3020,
            description = "5 casts for Reel Parts only. Perfect reels bring up 2 parts."
        }, {
            key = "lagoon",
            name = "Lagoon Float",
            price = 450,
            itemId = 3000,
            description = "A mint cap and a deep blue belly. Visible to everyone at the water."
        }, {
            key = "sunset",
            name = "Sunset Float",
            price = 900,
            itemId = 3034,
            description = "A coral float with a golden tip and a violet belly."
        } },
    Upgrades = { {
            name = "Brass Reel",
            price = 125,
            parts = 4,
            itemId = 2912,
            bonus = 0.04,
            lunarium = 20,
            description = "+4% reel speed and green zone width on all rods."
        }, {
            name = "Tide Reel",
            price = 500,
            parts = 12,
            itemId = 6256,
            bonus = 0.08,
            lunarium = 40,
            description = "+8% total reel speed and green zone width."
        }, {
            name = "Pearl Reel",
            price = 1500,
            parts = 30,
            itemId = 6932,
            bonus = 0.12,
            lunarium = 100,
            description = "+12% total reel speed and green zone width."
        } }
};
local Color3_fromRGB = Color3.fromRGB;
u3.Floats = {
    {
        key = "classic",
        name = "Classic Float",
        colors = { Color3_fromRGB(255, 214, 64), Color3_fromRGB(246, 86, 60), Color3_fromRGB(252, 252, 252) }
    },
    {
        key = "lagoon",
        name = "Lagoon Float",
        colors = { Color3_fromRGB(255, 247, 154), Color3_fromRGB(74, 255, 214), Color3_fromRGB(66, 148, 255) }
    },
    {
        key = "sunset",
        name = "Sunset Float",
        colors = { Color3_fromRGB(255, 223, 84), Color3_fromRGB(255, 121, 98), Color3_fromRGB(195, 121, 255) }
    },
    {
        key = "crown",
        name = "Crown Float",
        colors = { Color3_fromRGB(166, 255, 249), Color3_fromRGB(255, 204, 52), Color3_fromRGB(78, 245, 212) }
    },
    {
        key = "coral",
        name = "Coral Float",
        colors = { Color3_fromRGB(255, 236, 214), Color3_fromRGB(255, 112, 128), Color3_fromRGB(255, 176, 120) }
    },
    {
        key = "pearl",
        name = "Pearl Float",
        colors = { Color3_fromRGB(255, 255, 255), Color3_fromRGB(226, 220, 255), Color3_fromRGB(160, 228, 246) }
    }
};
u3.Lines = { {
        key = "plain",
        name = "Plain Line"
    }, {
        key = "aurora",
        name = "Aurora Line"
    } };
u3.AURORA = {
    Color3_fromRGB(132, 255, 236),
    Color3_fromRGB(150, 170, 255),
    Color3_fromRGB(235, 140, 255),
    Color3_fromRGB(255, 214, 92)
};
u3.MedalShop = { {
        key = "coral",
        kind = "float",
        name = "Coral Float",
        medals = 2,
        description = "A coral cap with a peach belly."
    }, {
        key = "pearl",
        kind = "float",
        name = "Pearl Float",
        medals = 4,
        description = "A pearl white float with a lilac sheen."
    }, {
        key = "aurora",
        kind = "line",
        name = "Aurora Line",
        medals = 8,
        description = "A rainbow fishing line on any rod."
    } };
u3.PERFECT_BONUS = 0.5;
u3.TakePart = table.freeze({
    score = 200,
    gems = 100,
    perDay = 3,
    level = 10
});
u3.Treasure = { {
        id = 9752,
        name = "Message in a Bottle",
        chance = 300,
        tokens = 300
    }, {
        id = 12182,
        name = "Pearl Tiki Crown",
        chance = 3000,
        tokens = 4000
    } };
u3.League = {
    size = 50,
    claimDays = 7,
    prizes = { {
            from = 1,
            to = 1,
            gems = 10000,
            medals = 3
        }, {
            from = 2,
            to = 3,
            gems = 6000,
            medals = 2
        }, {
            from = 4,
            to = 10,
            gems = 3000,
            medals = 1
        }, {
            from = 11,
            to = 50,
            gems = 1000,
            medals = 0
        } }
};

function u3.LeaguePrize(p4: number) -- Line: 78
    -- upvalues: u3 (copy)
    for _, v in u3.League.prizes do
        if v.from <= p4 and p4 <= v.to then
            return v.gems, v.medals;
        end;
    end;

    return 0, 0;
end;

function u3.LeagueWeek(p5: number) -- Line: 85
    -- upvalues: u3 (copy)
    return u3.ExchangeReset(p5) - 604800;
end;

u3.Rods = { {
        key = "base",
        name = "Standard Rod",
        itemId = 2912,
        description = "Use your equipped rod and crafted reel."
    }, {
        key = "rod",
        name = "Crown Rod",
        itemId = 3040,
        description = "Champion fitting. Golden line and 10% shorter bite waits."
    } };

return table.freeze(u3);