-- Decompiled with Potassium's decompiler.

local u1 = {};

local function xp(p2: number, p3: number, p4: string?) -- Line: 21
    return {
        name = "Food: Extra XP",
        seconds = 1800,
        added = string.format("%d%% chance of %s XP%s!", p2, p3 == 3 and "triple" or "double", p4 or ""),
        xp = { p2, p3 }
    };
end;

local function gems(p5: number) -- Line: 26
    return {
        name = "Food: Breaking Gems",
        seconds = 1800,
        added = string.format("%d%% chance of an extra gem when you break a block!", p5),
        gems = p5
    };
end;

local function grow(p6: number) -- Line: 30
    return {
        name = "Food: Green Thumb",
        seconds = 1800,
        added = string.format("Trees you plant grow %d%% faster!", p6),
        grow = p6
    };
end;

local function skill(p7: string, p8: string, p9: number) -- Line: 34
    return {
        seconds = 1800,
        name = "Food: " .. p8 .. " XP",
        added = string.format("Gain %d%% more %s XP!", p9, p8),
        [p7] = p9
    };
end;

local function move(p10: string, p11: string, p12: string) -- Line: 39
    return {
        seconds = 1800,
        name = "Food: " .. p11,
        added = p12,
        move = p10
    };
end;

local v13 = {
    name = "Food Poisoning",
    added = "Ugh... that was NOT food.",
    seconds = 120,
    poison = true
};
u1.DISHES = {
    [1474] = xp(25, 2),
    [4594] = {
        name = "Food: Green Thumb",
        seconds = 1800,
        grow = 5,
        added = string.format("Trees you plant grow %d%% faster!", 5)
    },
    [4604] = {
        name = "Food: Breaking Gems",
        seconds = 1800,
        gems = 10,
        added = string.format("%d%% chance of an extra gem when you break a block!", 10)
    },
    [5452] = xp(10, 3),
    [7056] = xp(25, 2),
    [5984] = {
        name = "Food: High Jump",
        added = "Your feet spring to life!",
        seconds = 1800,
        move = "HIGH_JUMP"
    },
    [6914] = {
        name = "Food: Breaking Gems",
        seconds = 1800,
        gems = 15,
        added = string.format("%d%% chance of an extra gem when you break a block!", 15)
    },
    [4596] = {
        name = "Food: Surgery XP",
        seconds = 1800,
        added = string.format("Gain %d%% more %s XP!", 30, "Surgery"),
        surgeryXp = 30
    },
    [3240] = xp(10, 2),
    [10988] = {
        name = "Food: Breaking Gems",
        seconds = 1800,
        gems = 10,
        added = string.format("%d%% chance of an extra gem when you break a block!", 10)
    },
    [4592] = {
        name = "Food: Fishing XP",
        seconds = 1800,
        added = string.format("Gain %d%% more %s XP!", 25, "Fishing"),
        fishXp = 25
    },
    [4598] = xp(15, 2),
    [4600] = {
        name = "Food: Fishing XP",
        seconds = 1800,
        added = string.format("Gain %d%% more %s XP!", 40, "Fishing"),
        fishXp = 40
    },
    [4674] = {
        name = "Food: Speedy",
        added = "You feel zippy!",
        seconds = 1800,
        move = "SPEEDY"
    },
    [4768] = {
        name = "Food: Green Thumb",
        seconds = 1800,
        grow = 8,
        added = string.format("Trees you plant grow %d%% faster!", 8)
    },
    [6046] = {
        name = "Food: Breaking Gems",
        seconds = 1800,
        gems = 10,
        added = string.format("%d%% chance of an extra gem when you break a block!", 10)
    },
    [6048] = {
        name = "Food: Breaking Gems",
        seconds = 1800,
        gems = 15,
        added = string.format("%d%% chance of an extra gem when you break a block!", 15)
    },
    [6050] = {
        name = "Food: Breaking Gems",
        seconds = 1800,
        gems = 25,
        added = string.format("%d%% chance of an extra gem when you break a block!", 25)
    },
    [6316] = {
        name = "Food: High Jump",
        added = "Brain freeze! Your legs go springy!",
        seconds = 1800,
        move = "HIGH_JUMP"
    },
    [6906] = {
        name = "Food: Double Jump",
        added = "You feel light as a note!",
        seconds = 1800,
        move = "DOUBLE_JUMP"
    },
    [6908] = xp(20, 2),
    [6910] = {
        name = "Food: Green Thumb",
        seconds = 1800,
        grow = 10,
        added = string.format("Trees you plant grow %d%% faster!", 10)
    },
    [6912] = {
        name = "Food: Surgery XP",
        seconds = 1800,
        added = string.format("Gain %d%% more %s XP!", 50, "Surgery"),
        surgeryXp = 50
    },
    [6916] = {
        name = "Food: Chef XP",
        seconds = 1800,
        added = string.format("Gain %d%% more %s XP!", 50, "Chef"),
        chefXp = 50
    },
    [7464] = {
        name = "Food: Green Thumb",
        seconds = 1800,
        grow = 6,
        added = string.format("Trees you plant grow %d%% faster!", 6)
    },
    [7466] = {
        name = "Food: Speedy",
        added = "Festive zoomies!",
        seconds = 1800,
        move = "SPEEDY"
    },
    [9456] = {
        name = "Food: Double Jump",
        added = "Hop like a bilby!",
        seconds = 1800,
        move = "DOUBLE_JUMP"
    },
    [10218] = {
        name = "Food: Fishing XP",
        seconds = 1800,
        added = string.format("Gain %d%% more %s XP!", 60, "Fishing"),
        fishXp = 60
    },
    [10270] = {
        name = "Food: Breaking Gems",
        seconds = 1800,
        gems = 12,
        added = string.format("%d%% chance of an extra gem when you break a block!", 12)
    },
    [10744] = xp(15, 3),
    [12154] = {
        name = "Food: Chef XP",
        seconds = 1800,
        added = string.format("Gain %d%% more %s XP!", 30, "Chef"),
        chefXp = 30
    },
    [12156] = {
        name = "Food: Surgery XP",
        seconds = 1800,
        added = string.format("Gain %d%% more %s XP!", 40, "Surgery"),
        surgeryXp = 40
    },
    [14246] = xp(25, 2),
    [17256] = {
        name = "Food: Chef XP",
        seconds = 1800,
        added = string.format("Gain %d%% more %s XP!", 40, "Chef"),
        chefXp = 40
    },
    [8400] = v13,
    [8402] = v13,
    [8404] = v13,
    [8406] = v13
};

function u1.Describe(p14: number) -- Line: 88
    -- upvalues: u1 (copy)
    if p14 == 6916 then
        return "Recover a block", "Use on a plain block where you can build to put it back in your backpack.";
    end;

    local v15 = u1.DISHES[p14];

    if not v15 then
        return "No food buff", "This item has no food effect.";
    end;

    local v16;

    if v15.seconds % 60 == 0 then
        v16 = v15.seconds / 60 .. " min";
    else
        v16 = v15.seconds .. " sec";
    end;

    local xp2 = v15.xp;

    if v15.poison then
        return "Food poisoning", "Food poisoning slows you down for " .. v16 .. ".";
    end;

    if xp2 then
        local string_format_ret = string.format("%d%% chance of %dx XP", xp2[1], xp2[2]);

        return string_format_ret, string_format_ret .. " for " .. v16 .. ".";
    end;

    if v15.gems then
        local v17 = v15.gems .. "% chance";

        return v17 .. " of +1 gem", v17 .. " of +1 gem per block or +20% gems from mature roots for " .. v16 .. ".";
    end;

    if v15.grow then
        return v15.grow .. "% tree head start", "For " .. v16 .. ", trees you plant start " .. v15.grow .. "% grown.";
    end;

    if v15.move then
        if v15.move == "SPEEDY" then
            return "Move faster", "Move faster for " .. v16 .. ". Does not stack with Speedy gear.";
        end;

        if v15.move == "HIGH_JUMP" then
            return "High jump", "Jump higher for " .. v16 .. ".";
        end;

        if v15.move == "DOUBLE_JUMP" then
            return "Double jump", "Jump again in midair for " .. v16 .. ".";
        end;
    else
        if v15.chefXp then
            return "+" .. v15.chefXp .. "% cooking XP", "+" .. v15.chefXp .. "% account XP from cooking for " .. v16 .. ".";
        end;

        if v15.fishXp or v15.surgeryXp then
            local v18;

            if v15.fishXp then
                v18 = "+" .. v15.fishXp .. "% Fishing XP";
            else
                v18 = "+" .. tostring(v15.surgeryXp) .. "% Surgery XP";
            end;

            return v18, v18 .. " for " .. v16 .. ".";
        end;
    end;

    return v15.name, v15.added .. " Lasts " .. v16 .. ".";
end;

return u1;