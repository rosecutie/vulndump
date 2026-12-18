-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = { "afterimage", "tempo", "fracture" };
u1.FAMILIES = table.freeze({
    afterimage = table.freeze({
        name = "Afterimage",
        desc = "First basic within 2s of a dodge deals +15% Toughness damage. 4s cooldown."
    }),
    tempo = table.freeze({
        name = "Tempo",
        desc = "Land all three combo steps in order. Your next opener deals +15% damage."
    }),
    fracture = table.freeze({
        name = "Fracture",
        desc = "Break a foe to gain a 5% ward for 4s. 8s cooldown."
    }),
    wardcraft = table.freeze({
        name = "Wardcraft",
        desc = "Use a flask below half HP for an 8% ward for 4s. Once per room."
    }),
    catalyst = table.freeze({
        name = "Catalyst",
        desc = "First basic within 3s of your reaction deals +15% Toughness. 4s cooldown."
    }),
    kinship = table.freeze({
        name = "Kinship",
        desc = "Land a basic within 2s of a pet hit for a 4% ward for 3s. 8s cooldown."
    })
});
local u3 = {};
local u4 = {};

local function card(p5: string, p6: string, p7: string, p8: string, p9: number, p10: number, u11: boolean?, p12: table?) -- Line: 42
    -- upvalues: u3 (copy), u4 (copy)
    local function label(p13: number) -- Line: 44
        -- upvalues: u11 (copy)
        if u11 then
            return string.format("%.1fs", p13);
        end;

        return string.format("%d%%", (math.round(p13 * 100)));
    end;

    local table_freeze = table.freeze;
    local v14 = {
        id = p5,
        name = p6,
        family = p7,
        value = p9,
        enhancedValue = p10
    };
    local v15;

    if p12 then
        local string_format = string.format;
        local v16;

        if u11 then
            v16 = string.format("%.1fs", p9);
        else
            v16 = string.format("%d%%", (math.round(p9 * 100)));
        end;

        local v17 = p12[1];
        local v18;

        if u11 then
            v18 = string.format("%.1fs", v17);
        else
            v18 = string.format("%d%%", (math.round(v17 * 100)));
        end;

        v15 = string_format(p8, v16, v18);
    else
        local string_format = string.format;
        local v19;

        if u11 then
            v19 = string.format("%.1fs", p9);
        else
            v19 = string.format("%d%%", (math.round(p9 * 100)));
        end;

        v15 = string_format(p8, v19);
    end;

    v14.desc = v15;
    local v20;

    if p12 then
        local string_format = string.format;
        local v21;

        if u11 then
            v21 = string.format("%.1fs", p10);
        else
            v21 = string.format("%d%%", (math.round(p10 * 100)));
        end;

        local v22 = p12[2];
        local v23;

        if u11 then
            v23 = string.format("%.1fs", v22);
        else
            v23 = string.format("%d%%", (math.round(v22 * 100)));
        end;

        v20 = string_format(p8, v21, v23);
    else
        local string_format = string.format;
        local v24;

        if u11 then
            v24 = string.format("%.1fs", p10);
        else
            v24 = string.format("%d%%", (math.round(p10 * 100)));
        end;

        v20 = string_format(p8, v24);
    end;

    v14.enhanced = v20;
    u3[p5] = table_freeze(v14);
    table.insert(u4, p5);
end;

card(
    "riposte",
    "Riposte",
    "afterimage",
    "Dodge a hit. Your next basic within 4s deals +%s damage.",
    0.25,
    0.3
);
card(
    "slipstream",
    "Slipstream",
    "afterimage",
    "Dash after hit 1 or 2 to extend the combo by %s. Once per combo.",
    0.6,
    0.9,
    true
);
card(
    "passing_light",
    "Passing Light",
    "afterimage",
    "Dash through a foe. Your next basic on it grants a %s ward for 3s. 6s cooldown.",
    0.04,
    0.06
);
card(
    "turnabout",
    "Turnabout",
    "afterimage",
    "Attack opposite your last Dash within 1.5s for +%s damage.",
    0.15,
    0.2
);
card(
    "third_bell",
    "Third Bell",
    "tempo",
    "Land all three combo steps on one foe for +%s finisher damage.",
    0.2,
    0.25
);
card(
    "crosscut",
    "Crosscut",
    "tempo",
    "Switch targets mid-combo for +%s Toughness damage. Swap sides on a lone boss.",
    0.2,
    0.25
);
card(
    "second_wind",
    "Second Wind",
    "tempo",
    "Land a finisher to cut Dash cooldown by %s. 4s cooldown.",
    0.2,
    0.3,
    true
);
card(
    "measured_beat",
    "Measured Beat",
    "tempo",
    "Lose no HP between hits 1 and 2 to gain a %s ward for 3s. 6s cooldown.",
    0.04,
    0.06
);
card(
    "fault_line",
    "Fault Line",
    "fracture",
    "Your first basic on each fresh Toughness bar deals +%s Toughness damage.",
    0.2,
    0.25
);
card(
    "seam_ripper",
    "Seam Ripper",
    "fracture",
    "Your finisher deals +%s damage to a Broken foe.",
    0.25,
    0.3
);
card(
    "hammerfall",
    "Hammerfall",
    "fracture",
    "First basic within 1s of landing a jump deals +%s Toughness damage.",
    0.15,
    0.2
);
card(
    "clean_split",
    "Clean Split",
    "fracture",
    "Break a foe. Next basic on another foe or the lone boss deals +%s damage.",
    0.2,
    0.25
);
local u25 = #u4;
card(
    "safe_landing",
    "Safe Landing",
    "afterimage",
    "After an air Dash, land and hit within 1.5s to heal %s HP. 8s cooldown.",
    0.02,
    0.03
);
card(
    "needle_thread",
    "Needle Thread",
    "afterimage",
    "Dodge a projectile to cut Dash cooldown by %s. 5s cooldown.",
    0.2,
    0.3,
    true
);
card(
    "follow_through",
    "Follow Through",
    "tempo",
    "Nonlethal %s finisher echo within 3 tiles. Lone boss gives +%s to next opener.",
    0.3,
    0.4,
    false,
    { 0.1, 0.15 }
);
card(
    "high_note",
    "High Note",
    "tempo",
    "Hit in midair, then finish on the ground for +%s Toughness in that combo.",
    0.25,
    0.3
);
card(
    "exposed_core",
    "Exposed Core",
    "fracture",
    "Counter and break an elemental shield. Next basic on that foe deals +%s damage.",
    0.25,
    0.3
);
card(
    "last_wedge",
    "Last Wedge",
    "fracture",
    "Below 25%% enemy Toughness, combo hits 1 and 2 deal +%s Toughness damage.",
    0.15,
    0.2
);
card(
    "brace",
    "Brace",
    "wardcraft",
    "Land a grounded finisher for a %s ward for 3s. 7s cooldown.",
    0.04,
    0.06
);
card(
    "reservoir",
    "Reservoir",
    "wardcraft",
    "Excess flask healing becomes a ward for 5s, up to %s of max HP.",
    0.08,
    0.12
);
card(
    "return_fire",
    "Return Fire",
    "wardcraft",
    "After a shield absorbs a hit, your next basic deals +%s damage. 5s cooldown.",
    0.2,
    0.25
);
card(
    "rally_point",
    "Rally Point",
    "wardcraft",
    "Orb grants a %s ward for 4s to nearest hurt ally within 5 tiles, or you if solo.",
    0.04,
    0.06
);
card(
    "breathe",
    "Breathe",
    "wardcraft",
    "Fight 6s without losing HP. Land a finisher to heal %s HP. 10s cooldown.",
    0.03,
    0.04
);
card(
    "last_lantern",
    "Last Lantern",
    "wardcraft",
    "Survive a hit below 30%% HP for a %s ward for 5s. Once per room.",
    0.1,
    0.14
);
card(
    "kindling",
    "Kindling",
    "catalyst",
    "Your reaction marks a foe for 3s. Your next basic on it deals +%s damage.",
    0.15,
    0.2
);
card(
    "equal_exchange",
    "Equal Exchange",
    "catalyst",
    "Trigger two different reactions within 5s to heal %s HP. 10s cooldown.",
    0.03,
    0.04
);
card(
    "weather_eye",
    "Weather Eye",
    "catalyst",
    "Trigger a reaction favored by the leyline for a %s ward for 4s. 8s cooldown.",
    0.06,
    0.08
);
card(
    "prism_step",
    "Prism Step",
    "catalyst",
    "Dash through a foe with an aura. Your next reaction on it deals +%s damage.",
    0.15,
    0.2
);
card(
    "temper",
    "Temper",
    "catalyst",
    "Break a foe with an elemental aura. Your next opener deals +%s damage.",
    0.2,
    0.25
);
card(
    "flashover",
    "Flashover",
    "catalyst",
    "React on a foe, then finish on it in the same combo for +%s Toughness damage.",
    0.2,
    0.25
);
card(
    "follow_my_lead",
    "Follow My Lead",
    "kinship",
    "Your finisher marks a foe. The next pet basic on it deals +%s damage.",
    0.2,
    0.25
);
card(
    "hand_off",
    "Hand Off",
    "kinship",
    "Deal damage with a pet swap. Your next basic deals +%s damage.",
    0.2,
    0.25
);
card(
    "pounce",
    "Pounce",
    "kinship",
    "Dodge a hit. Your next pet basic deals +%s Toughness damage.",
    0.15,
    0.2
);
card(
    "side_by_side",
    "Side by Side",
    "kinship",
    "Hit the same foe within 1.5s of a pet basic to heal %s HP. 8s cooldown.",
    0.02,
    0.03
);
card(
    "guard_call",
    "Guard Call",
    "kinship",
    "Deal damage with a pet burst for a %s ward for 4s. 10s cooldown.",
    0.07,
    0.09
);
card(
    "passing_spark",
    "Passing Spark",
    "kinship",
    "React within 4s of a swap hit. Nearest hurt ally in 5 tiles or you solo gets %s ward.",
    0.06,
    0.08
);
u1.CARDS = table.freeze(u3);
u1.CARD_COUNT = #u4;

function u1.Value(p26: string, p27: number?) -- Line: 140
    -- upvalues: u3 (copy)
    local v28 = u3[p26];

    if not v28 then
        return 0;
    end;

    if p27 == 2 then
        return v28.enhancedValue;
    end;

    return p27 ~= 1 and 0 or v28.value;
end;

function u1.Count(p29: table, p30: string) -- Line: 147
    -- upvalues: u3 (copy)
    local v31 = 0;

    for i, v in p29 do
        local v32 = u3[i];

        if v32 and (v32.family == p30 and v > 0) then
            v31 = v31 + 1;
        end;
    end;

    return v31;
end;

local function shuffle(p33: table) -- Line: 156
    for i = #p33, 2, -1 do
        local math_random_ret = math.random(i);
        local v34 = p33[i];
        p33[i] = p33[math_random_ret];
        p33[math_random_ret] = v34;
        local _ = i;
    end;
end;

function u1.Hand(u35: table, p36: number, p37: table?, p38: table?, u39: string?) -- Line: 165
    -- upvalues: u4 (copy), u25 (copy), shuffle (copy), u3 (copy), u2 (copy), u1 (copy)
    local v40 = {};
    local v41 = {};

    for i, v in u4 do
        if p38 == nil and u25 < i then
            break;
        end;

        if (not p38 or p38[v]) and (u35[v] or 0) <= 0 then
            local v42;

            if p37 and table.find(p37, v) then
                v42 = v41;
            else
                v42 = v40;
            end;

            table.insert(v42, v);
        end;
    end;

    shuffle(v40);
    shuffle(v41);
    local u43 = {};
    local u44 = {};
    local u45 = false;

    local function take(p46: table, p47: string?, p48: boolean?) -- Line: 180
        -- upvalues: u3 (ref), u44 (copy), u2 (ref), u43 (copy), u45 (ref)
        for i, v in p46 do
            local family = u3[v].family;

            if not (p47 and family ~= p47 or u44[family]) then
                local v49 = (table.find(u2, family) ~= nil and v ~= "exposed_core" or v == "brace") and true or v == "breathe";

                if not p48 or v49 then
                    table.remove(p46, i);
                    table.insert(u43, v);
                    u44[family] = true;
                    u45 = u45 or v49;

                    return true;
                end;
            end;
        end;

        return false;
    end;

    if p38 then
        local function pair(p50: table) -- Line: 199
            -- upvalues: u39 (copy), u1 (ref), u35 (copy), take (copy), u3 (ref)
            if u39 and (u1.Count(u35, u39) == 1 and take(p50, u39)) then
                return true;
            end;

            for _, v in p50 do
                local family = u3[v].family;

                if u1.Count(u35, family) == 1 then
                    return take(p50, family);
                end;
            end;

            return false;
        end;

        if p36 > 0 and not pair(v40) then
            pair(v41);
        end;

        if #u43 < p36 and not (u45 or take(v40, nil, true)) then
            take(v41, nil, true);
        end;

        local v51;

        if next(u35) then
            v51 = 2;
        else
            v51 = 3;
        end;

        while #u43 < p36 and (take(v40, nil) or #u43 < v51 and take(v41, nil)) do

        end;
    else
        for _, v in u2 do
            if p36 <= #u43 then
                break;
            end;

            if not take(v40, v) and u1.Count(u35, v) == 1 then
                take(v41, v);
            end;
        end;
    end;

    for _, v in { v40, v41 } do
        for _, v2 in v do
            if p36 <= #u43 then
                break;
            end;

            table.insert(u43, v2);
        end;
    end;

    shuffle(u43);

    return u43;
end;

local u52 = { "combat", "respite", "reward", "occurrence", "elite" };

function u1.Doors(p53: table, p54: table?, p55: boolean, p56: boolean, p57: boolean?, p58: boolean?) -- Line: 237
    -- upvalues: u52 (copy)
    local v59 = p57 ~= nil and true or p58 ~= nil;
    local v60 = {};

    for _, v in u52 do
        if not (v ~= "combat" and p53[v] or (v == "elite" and not p55 or (v == "occurrence" and not v59 or v == "respite" and not (p57 or p58)))) then
            table.insert(v60, v);
        end;
    end;

    local v61 = {};
    local v62 = {};

    if p56 then
        if p55 then
            p55 = not p53.elite;
        end;
    else
        p55 = p56;
    end;

    for i, v in v60 do
        local v63 = v;

        for i2 = i + 1, #v60 do
            local v64 = v60[i2];
            local v65;

            if p55 and v64 ~= "elite" or p54 and (table.find(p54, v63) and table.find(p54, v64)) then
                v65 = i2;
            else
                local v66 = { v63, v64 };
                table.insert(v61, v66);

                if p58 and (v63 == "respite" or v64 == "respite") then
                    table.insert(v62, v66);
                    v65 = i2;
                else
                    v65 = i2;
                end;
            end;
        end;
    end;

    if #v62 <= 0 then
        v62 = v61;
    end;

    return #v62 == 0 and {} or v62[math.random(#v62)];
end;

function u1.Resolve(p67: number, p68: number, p69: number?) -- Line: 266
    return p67 == p68 and (p67 > 0 and p69 == 2 and 2 or 1) or (p68 < p67 and 1 or 2);
end;

return table.freeze(u1);