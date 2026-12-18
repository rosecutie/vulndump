-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = newproxy(false);

local function define(p3: table, p4: table, p5: table?) -- Line: 49
    -- upvalues: u2 (copy), u1 (copy)
    for _, v in p3 do
        local table_clone_ret = table.clone(p4);

        for i, v2 in p5 or {} do
            local v6;

            if v2 == u2 then
                v6 = nil;
            else
                v6 = v2;
            end;

            table_clone_ret[i] = v6;
        end;

        u1[v] = table.freeze(table_clone_ret);
    end;
end;

local v7 = {
    shoeWithBody = false,
    kind = "board",
    shoeY = 2,
    shoeLeg = 0,
    bodyY = 0,
    bodyLeg = false,
    hover = 3,
    hoverPulse = true,
    wheel = nil,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "board",
    halfLegs = false
};
local v8 = {
    shoeWithBody = false,
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    bodyLeg = false,
    hover = 0,
    hoverPulse = false,
    wheel = "legs",
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = true,
    arms = "reins",
    halfLegs = false
};
local v9 = {
    shoeWithBody = false,
    kind = "flyer",
    shoeY = 3,
    shoeLeg = 0,
    bodyY = 0,
    bodyLeg = false,
    hover = 3,
    hoverPulse = true,
    wheel = nil,
    seated = true,
    legs = false,
    pants = "over",
    overShirt = true,
    arms = "reins",
    halfLegs = false
};
local v10 = {
    shoeWithBody = false,
    kind = "horse",
    shoeY = 0.5,
    shoeLeg = 0.5,
    bodyY = -0.5,
    bodyLeg = true,
    hover = 0,
    hoverPulse = false,
    wheel = "legs",
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = true,
    arms = "horse",
    halfLegs = true
};
define({ 1496, 1758 }, v7);
define({ 1740 }, v7, {
    shoeY = 3,
    hover = 4
});
define({ 2574 }, v7, {
    shoeY = 8,
    legs = false
});
define({ 4990 }, v7, {
    shoeY = 4,
    hoverPulse = false,
    wheel = "jump"
});
define({ 17450 }, v7, {
    wide = true,
    hover = 9,
    hoverAmp = 1.25,
    nameLift = 8
});
define({ 3230 }, v7, {
    shoeY = 0,
    hover = 0,
    hoverPulse = false,
    legs = false,
    pants = "hidden",
    arms = "reins"
});
define({ 766, 1274, 4262 }, v8, {
    bodyY = 1
});
define({ 1582, 2384, 2394 }, v8, {
    bodyY = 1,
    wheel = u2
});
define({ 4714 }, v8, {
    wheel = u2
});
define({ 898, 1272, 1830, 1966, 2220, 3068 }, v8);
define({ 9650, 10504 }, v8);
define({ 1950, 2230, 4152 }, v8, {
    pants = "moto"
});
define({ 3650, 3652, 3654, 3656, 3658, 3660, 3662, 3664, 3666 }, v8, {
    pants = "moto",
    wheel = u2
});
define({ 4168, 4628, 5022 }, v8, {
    seated = false,
    pants = "normal"
});
define({ 4948 }, v8);
define({ 2216 }, v8, {
    shoeY = 12,
    wheel = "pulse",
    hover = 3,
    hoverPulse = true
});
define({ 760 }, v8, {
    kind = "ship",
    bodyY = -2,
    bodyLeg = true,
    shoeWithBody = true,
    arms = "rest"
});
define({ 2974 }, v8, {
    kind = "bike",
    pants = "under"
});
define({ 2048, 2064 }, v9);
define({ 3788 }, v9, {
    pants = "under"
});
define({ 3442, 3696, 4184, 4412, 4414, 4536 }, v9);
define({ 4960 }, v9, {
    seated = false
});
define({ 5544, 5554, 5562, 5566, 5576, 5582 }, v9);
define({ 5558 }, v9, {
    shoeY = 5,
    hover = 4,
    wide = true
});
define({ 592, 1018, 1176, 1178, 1320, 1978, 2214, 2402, 2868, 2984, 3118, 3250, 4112, 4114, 4116, 4118, 4662, 5012, 5018 }, v10);
define({ 4998 }, v10, {
    shoeY = 5.5
});
define({ 1012 }, v10, {
    wheel = nil,
    pants = "over",
    halfLegs = false
});
define({ 7562, 7640, 7642 }, v10, {
    shoeY = 5.5,
    hover = 4,
    hoverPulse = false,
    wide = true
});
define({ 10066 }, v10, {
    shoeY = 8.5,
    hover = 8,
    hoverPulse = false,
    wide = true
});
define({ 7762 }, v9, {
    shoeY = 7,
    wide = true
});
define({ 6298, 7144 }, v9, {
    wide = true
});
define({ 9056 }, v9, {
    shoeY = 7,
    hover = 8,
    hoverPulse = false,
    wheel = "legs",
    wide = true
});
define({ 11168 }, v9, {
    shoeY = 4,
    hover = 5,
    hoverPulse = true,
    hoverAmp = 2,
    pants = "hidden"
});
define({ 15934, 15936 }, v9, {
    hover = 5,
    hoverPulse = true,
    hoverAmp = 2,
    pants = "hidden"
});
define({ 14048 }, v9, {
    shoeY = 0,
    hover = 22,
    hoverPulse = true,
    hoverAmp = 2,
    nameLift = 23,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "board"
});
define({ 5208 }, v8, {
    shoeY = 4,
    bodyY = 0,
    pants = "moto",
    wide = true
});
define({ 5210, 7348 }, v10, {
    shoeY = 0.5,
    hover = 0,
    hoverPulse = false
});
define({ 6040, 9208 }, v10, {
    shoeY = 4.5,
    hover = 4,
    hoverPulse = false
});
define({ 6196, 7906 }, v10, {
    shoeY = 5.5,
    hover = 4,
    hoverPulse = false,
    wide = true
});
define({ 6376 }, v9, {
    shoeY = 3,
    hover = 3,
    hoverPulse = false
});
define({ 6966 }, v10, {
    shoeY = 5,
    hover = 0,
    hoverPulse = false,
    wide = true
});
define({ 6996 }, v8, {
    shoeY = 3,
    bodyY = -3,
    pants = "hidden",
    wide = true,
    wheel = u2
});
define({ 7146, 7976 }, v10, {
    shoeY = 3,
    hover = 2.5,
    hoverPulse = false,
    wide = true
});
define({ 7296, 7298, 8952 }, v8, {
    shoeY = 2,
    bodyY = -2,
    pants = "hidden",
    wide = true
});
define({ 7518 }, v8, {
    shoeY = 0,
    bodyY = 0,
    pants = "moto",
    wide = true,
    wheel = u2
});
define({ 7756, 8494 }, v8, {
    shoeY = 1,
    bodyY = 0,
    pants = "moto",
    wide = true
});
define({ 7918 }, v7, {
    shoeY = 0,
    hover = 2,
    hoverPulse = false,
    wide = true,
    wheel = "legs"
});
define({ 8054 }, v10, {
    shoeY = 4.5,
    hover = 4,
    hoverPulse = false,
    wide = true
});
define({ 8314, 8356, 8368, 8608, 10236 }, v10, {
    shoeY = 5.5,
    hover = 5,
    hoverPulse = false,
    wide = true
});
define({ 8834 }, v7, {
    shoeY = 2,
    hover = 3,
    hoverPulse = true
});
define({ 8898, 8900, 8902, 8904 }, v8, {
    shoeY = 11,
    bodyY = 0,
    pants = "moto"
});
define({ 8948 }, v8, {
    shoeY = 2,
    bodyY = -3,
    pants = "hidden",
    wide = true,
    wheel = u2
});
define({ 9134 }, v9, {
    shoeY = 2,
    hover = 2,
    hoverPulse = true
});
define({ 9136, 9138 }, v8, {
    shoeY = 4,
    bodyY = -6,
    pants = "hidden",
    wide = true,
    wheel = u2
});
define({ 9360 }, v10, {
    shoeY = 8.5,
    hover = 8,
    hoverPulse = false,
    wide = true
});
define({ 9426 }, v9, {
    shoeY = 5,
    hover = 5,
    hoverPulse = false,
    wide = true
});
define({ 10404 }, v7, {
    shoeY = 10,
    hover = 8,
    hoverPulse = false,
    wide = true,
    wheel = "legs"
});
define({ 10720 }, v8, {
    shoeY = 4,
    bodyY = -4,
    pants = "hidden",
    wide = true
});
define({ 10878, 11904 }, v10, {
    shoeY = 4.5,
    hover = 1.5,
    hoverPulse = false,
    wide = true
});
define({ 10990 }, v8, {
    shoeY = 7,
    bodyY = -7,
    pants = "hidden",
    wide = true
});
define({ 11310 }, v10, {
    shoeY = 9,
    hover = 8,
    hoverPulse = false,
    wide = true
});
define({ 12050 }, v8, {
    shoeY = 5,
    bodyY = -5,
    pants = "hidden",
    wide = true
});
define({ 13334, 14024 }, v7, {
    shoeY = 6,
    hover = 2,
    hoverPulse = false
});
define({ 13564 }, v8, {
    shoeY = 2,
    bodyY = -2,
    pants = "hidden",
    wide = true,
    wheel = u2
});
define({ 14152 }, v8, {
    shoeY = 6,
    bodyY = -6,
    pants = "hidden"
});
define({ 3074 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 5,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = false,
    legs = true,
    pants = "hidden",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    wheel = u2
});
define({ 6038 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 4.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 6194 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 4.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 6338 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 3,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    nameLift = 14,
    wheel = u2
});
define({ 6372 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = false,
    legs = true,
    pants = "hidden",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    wheel = u2
});
define({ 6982 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 4,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 7100 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 0.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 7118 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 3,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 7384 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 6,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 7530 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 3,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 7908 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 9,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 7994 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 3,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 8018 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 0,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 8288 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 8290 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 8292 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 8294 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 8812 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 8958 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 0,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 9034 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 0,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 9184 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 3,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 9252 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 5,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    wheel = u2
});
define({ 9470 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 5.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 9648 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 4,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 26,
    wheel = u2
});
define({ 10390 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 3,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 1,
    seated = false,
    legs = true,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 10666 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 5,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 1,
    seated = false,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 70,
    wheel = u2
});
define({ 10688 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 21,
    wheel = u2
});
define({ 10890 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 1,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 11012 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 4,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 10,
    wheel = u2
});
define({ 11140 }, v9, {
    kind = "board",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 30,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 1,
    seated = false,
    legs = true,
    pants = "hidden",
    overShirt = false,
    arms = "board",
    halfLegs = false,
    nameLift = 3,
    wheel = u2
});
define({ 11306 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 14,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 16,
    wheel = u2
});
define({ 11308 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 14,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 16,
    wheel = u2
});
define({ 11356 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 5,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 1,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 11468 }, v9, {
    kind = "board",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 13,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 1,
    seated = false,
    legs = true,
    pants = "hidden",
    overShirt = false,
    arms = "board",
    halfLegs = false,
    nameLift = 20,
    wheel = u2
});
define({ 11532 }, v9, {
    kind = "board",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 13,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 1,
    seated = false,
    legs = true,
    pants = "hidden",
    overShirt = false,
    arms = "board",
    halfLegs = false,
    nameLift = 20,
    wheel = u2
});
define({ 11628 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 5,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    wheel = u2
});
define({ 11670 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 7,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    nameLift = 21,
    wheel = u2
});
define({ 11700 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 5,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    nameLift = 30,
    wheel = u2
});
define({ 11722 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    nameLift = 19,
    wheel = u2
});
define({ 12042 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 12,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 12238 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 12268 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 10,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 12636 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 12878 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 4,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 12890 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 6,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 13058 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 13120 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 7,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    wheel = u2
});
define({ 13162 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 9,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 13258 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 11.49,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 0.49,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 13260 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 11.5,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 0.5,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 13264 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 13322 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 4.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 13406 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 4,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 13498 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 5,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 7,
    wheel = u2
});
define({ 13604 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 5,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    nameLift = 25,
    wheel = u2
});
define({ 13642 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 12.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 13644 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 9,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 13684 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 6,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 13824 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 22.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    nameLift = 6,
    wheel = u2
});
define({ 13826 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 22.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    nameLift = 6,
    wheel = u2
});
define({ 13942 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 11,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 13966 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 6,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 14068 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 17.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 14070 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 17.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 14190 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 23.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    nameLift = 6,
    wheel = u2
});
define({ 14260 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 7.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 14300 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 36,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 14580 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 14,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 22,
    wheel = u2
});
define({ 15018 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 15,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 17,
    wheel = u2
});
define({ 15280 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 23,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    nameLift = 14,
    wheel = u2
});
define({ 15286 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 8,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 8,
    wheel = u2
});
define({ 15398 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 1.5,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    wheel = u2
});
define({ 15456 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 14,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    nameLift = 16,
    wheel = u2
});
define({ 15516 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 9,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    nameLift = 30,
    wheel = u2
});
define({ 15568 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 15,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    nameLift = 16,
    wheel = u2
});
define({ 15620 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 13,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    nameLift = 17,
    wheel = u2
});
define({ 15652 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 14,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    wheel = u2
});
define({ 15694 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 4,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = true,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 15782 }, v9, {
    kind = "horse",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 24,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = true,
    legs = false,
    pants = "horse",
    overShirt = false,
    arms = "horse",
    halfLegs = false,
    nameLift = 9,
    wheel = u2
});
define({ 15998 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 14,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    nameLift = 16,
    wheel = u2
});
define({ 16178 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 14,
    bodyLeg = false,
    hoverPulse = true,
    hoverAmp = 2,
    seated = false,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});
define({ 16214 }, v9, {
    kind = "flyer",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 0,
    bodyLeg = false,
    hoverPulse = false,
    seated = true,
    legs = false,
    pants = "hidden",
    overShirt = false,
    arms = "rest",
    halfLegs = false,
    nameLift = 30,
    wheel = u2
});
define({ 16366 }, v9, {
    kind = "car",
    shoeY = 0,
    shoeLeg = 0,
    bodyY = 0,
    hover = 6,
    bodyLeg = false,
    hoverPulse = false,
    seated = false,
    legs = false,
    pants = "normal",
    overShirt = false,
    arms = "reins",
    halfLegs = false,
    wheel = u2
});

return table.freeze(u1);