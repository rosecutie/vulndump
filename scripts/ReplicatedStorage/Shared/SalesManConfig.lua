-- Decompiled with Potassium's decompiler.

local v1 = {
    {
        key = "surgery",
        name = "Surgery",
        currency = "Caducei",
        currencyId = 4298,
        bundleId = 4300,
        items = { {
                id = 1486,
                price = 100
            }, {
                id = 2976,
                price = 200
            }, {
                id = 4176,
                price = 200
            }, {
                id = 4322,
                price = 200
            }, {
                id = 3790,
                price = 500
            }, {
                id = 4080,
                price = 500
            }, {
                id = 4990,
                price = 500
            }, {
                id = 1506,
                price = 800
            }, {
                id = 8954,
                price = 800
            }, {
                id = 1274,
                price = 1300
            }, {
                id = 10112,
                price = 2600
            }, {
                id = 12450,
                price = 2600
            }, {
                id = 1252,
                price = 13000
            }, {
                id = 8284,
                price = 13000
            } }
    },
    {
        key = "wolf",
        name = "Wolfworld",
        currency = "Wolf Tickets",
        currencyId = 4354,
        bundleId = 4356,
        items = { {
                id = 7146,
                price = 840
            }, {
                id = 4344,
                price = 560
            }, {
                id = 3176,
                price = 560
            }, {
                id = 3774,
                price = 280
            }, {
                id = 6842,
                price = 240
            }, {
                id = 4350,
                price = 210
            }, {
                id = 4348,
                price = 120
            }, {
                id = 2992,
                price = 100
            }, {
                id = 2986,
                price = 100
            }, {
                id = 2984,
                price = 100
            }, {
                id = 4352,
                price = 20
            }, {
                id = 3538,
                price = 20
            }, {
                id = 1486,
                price = 20
            }, {
                id = 8268,
                price = 1
            }, {
                id = 8266,
                price = 1
            }, {
                id = 8264,
                price = 1
            }, {
                id = 8262,
                price = 1
            } }
    },
    {
        key = "zombie",
        name = "Zombie Defense",
        currency = "Zombie Brains",
        currencyId = 4450,
        bundleId = 4452,
        items = { {
                id = 4492,
                price = 25
            }, {
                id = 4494,
                price = 30
            }, {
                id = 4482,
                price = 50
            }, {
                id = 4466,
                price = 65
            }, {
                id = 4472,
                price = 65
            }, {
                id = 8980,
                price = 65
            }, {
                id = 4460,
                price = 85
            }, {
                id = 4456,
                price = 130
            }, {
                id = 4458,
                price = 130
            }, {
                id = 4462,
                price = 260
            }, {
                id = 1486,
                price = 300
            }, {
                id = 4464,
                price = 520
            }, {
                id = 4538,
                price = 520
            }, {
                id = 8950,
                price = 1305
            }, {
                id = 4478,
                price = 2615
            }, {
                id = 9500,
                price = 3000
            } }
    },
    {
        key = "cooking",
        name = "Cooking",
        currency = "Mac n\' Cheese Stars",
        currencyId = 4612,
        bundleId = 4614,
        items = { {
                id = 12280,
                price = 500
            }, {
                id = 4506,
                price = 100
            }, {
                id = 4498,
                price = 50
            }, {
                id = 4502,
                price = 30
            }, {
                id = 4500,
                price = 20
            }, {
                id = 4504,
                price = 10
            }, {
                id = 4616,
                price = 1
            } }
    },
    {
        key = "startopia",
        name = "Startopia",
        currency = "Buckazoids",
        currencyId = 6418,
        bundleId = 6734,
        items = { {
                id = 8834,
                price = 10000
            }, {
                id = 6376,
                price = 10000
            }, {
                id = 6382,
                price = 10000
            }, {
                id = 8586,
                price = 9000
            }, {
                id = 6372,
                price = 6000
            }, {
                id = 6374,
                price = 600
            }, {
                id = 12504,
                price = 500
            }, {
                id = 6426,
                price = 300
            }, {
                id = 6384,
                price = 120
            }, {
                id = 6358,
                price = 120
            }, {
                id = 1486,
                price = 100
            }, {
                id = 6344,
                price = 60
            }, {
                id = 6348,
                price = 60
            }, {
                id = 6346,
                price = 60
            } }
    }
};
local v2 = {
    PHONE_NUMBER = "53785",
    ICON = 4358,
    GREETING = "It is I, Sales-Man, savior of the wealthy! Let me rescue you from your riches. What would you like to buy today?",
    BUNDLE_SIZE = 100
};

for _, v in v1 do
    local v3 = v;

    for _, v4 in v.items do
        table.freeze(v4);
    end;

    table.freeze(v3.items);
    table.freeze(v3);
end;

v2.CATEGORIES = table.freeze(v1);

return table.freeze(v2);