-- Decompiled with Potassium's decompiler.

local u1 = {
    ORDER = table.freeze({ "Fire", "Water", "Earth", "Air", "Ice", "Lightning", "Nature", "Quantum" }),
    ID = table.freeze({
        Fire = 1,
        Water = 2,
        Earth = 3,
        Air = 4,
        Ice = 5,
        Lightning = 6,
        Nature = 7,
        Quantum = 8
    }),
    BY_ID = table.freeze({ "Fire", "Water", "Earth", "Air", "Ice", "Lightning", "Nature", "Quantum" }),
    INFO = table.freeze({
        Fire = {
            id = "Fire",
            numId = 1,
            name = "Fire",
            short = "FIR",
            auraElement = true,
            breakStatus = "Burn",
            breakLabel = "BURN",
            breakSummary = "Inflicts Burn DoT for 2 turns.",
            color = Color3.fromRGB(224, 90, 71),
            ink = Color3.fromRGB(255, 255, 255)
        },
        Water = {
            id = "Water",
            numId = 2,
            name = "Water",
            short = "WTR",
            auraElement = true,
            breakStatus = "Soak",
            breakLabel = "SOAK",
            breakSummary = "Drenches target (-15% SPD) and primes Water reactions for 2 turns.",
            color = Color3.fromRGB(72, 169, 230),
            ink = Color3.fromRGB(9, 31, 42)
        },
        Earth = {
            id = "Earth",
            numId = 3,
            name = "Earth",
            short = "ERT",
            auraElement = false,
            breakStatus = "DefDown",
            breakLabel = "SHATTER",
            breakSummary = "Deals extra Break damage and lowers DEF by 20% for 2 turns.",
            color = Color3.fromRGB(201, 151, 62),
            ink = Color3.fromRGB(9, 31, 42)
        },
        Air = {
            id = "Air",
            numId = 4,
            name = "Air",
            short = "AIR",
            auraElement = false,
            breakStatus = "WindShear",
            breakLabel = "WIND SHEAR",
            breakSummary = "Applies stackable Wind Shear DoT for 2 turns.",
            color = Color3.fromRGB(88, 196, 139),
            ink = Color3.fromRGB(9, 31, 42)
        },
        Ice = {
            id = "Ice",
            numId = 5,
            name = "Ice",
            short = "ICE",
            auraElement = true,
            breakStatus = "Freeze",
            breakLabel = "FREEZE",
            breakSummary = "Freezes target for 1 turn, then advances them 50% on thaw.",
            color = Color3.fromRGB(118, 224, 255),
            ink = Color3.fromRGB(9, 31, 42)
        },
        Lightning = {
            id = "Lightning",
            numId = 6,
            name = "Lightning",
            short = "LTG",
            auraElement = true,
            breakStatus = "Shock",
            breakLabel = "SHOCK",
            breakSummary = "Inflicts high-voltage Shock DoT for 2 turns.",
            color = Color3.fromRGB(178, 108, 255),
            ink = Color3.fromRGB(255, 255, 255)
        },
        Nature = {
            id = "Nature",
            numId = 7,
            name = "Nature",
            short = "NAT",
            auraElement = true,
            breakStatus = "Entwine",
            breakLabel = "ENTWINE",
            breakSummary = "Vines deal Nature DoT and slow the target by 12% for 2 turns.",
            color = Color3.fromRGB(84, 212, 92),
            ink = Color3.fromRGB(9, 31, 42)
        },
        Quantum = {
            id = "Quantum",
            numId = 8,
            name = "Quantum",
            short = "QTM",
            auraElement = true,
            breakStatus = "Entangled",
            breakLabel = "ENTANGLE",
            breakSummary = "Delays target action and stacks DEF-ignoring Quantum Collapse.",
            color = Color3.fromRGB(112, 106, 255),
            ink = Color3.fromRGB(255, 255, 255)
        }
    }),
    REACTIONS = table.freeze({
        Melt = {
            key = "Melt",
            numId = 1,
            label = "MELT!",
            category = "amp",
            summary = "Fire + Ice amplifies hit damage (1.85x Fire on Ice, 1.50x Ice on Fire).",
            color = Color3.fromRGB(255, 148, 82)
        },
        Vaporize = {
            key = "Vaporize",
            numId = 2,
            label = "VAPORIZE!",
            category = "amp",
            summary = "Water + Fire amplifies hit damage (1.65x Water on Fire, 1.45x Fire on Water).",
            color = Color3.fromRGB(255, 192, 106)
        },
        Freeze = {
            key = "Freeze",
            numId = 3,
            label = "FREEZE!",
            category = "control",
            summary = "Water + Ice freezes target solid (prime for Earth Shatter or Fire Melt).",
            color = Color3.fromRGB(138, 238, 255)
        },
        Overload = {
            key = "Overload",
            numId = 4,
            label = "OVERLOAD!",
            category = "burst",
            summary = "Fire + Lightning triggers an explosive AoE blast with heavy Toughness shred.",
            color = Color3.fromRGB(255, 106, 154)
        },
        ElectroCharged = {
            key = "ElectroCharged",
            numId = 5,
            label = "ELECTRO-CHARGED!",
            category = "burst",
            summary = "Water + Lightning chains shock damage across nearby enemies.",
            color = Color3.fromRGB(204, 140, 255)
        },
        Superconduct = {
            key = "Superconduct",
            numId = 6,
            label = "SUPERCONDUCT!",
            category = "burst",
            summary = "Ice + Lightning chills in an area and lowers target DEF (-30% / +30% DMG taken).",
            color = Color3.fromRGB(154, 212, 255)
        },
        Burning = {
            key = "Burning",
            numId = 7,
            label = "BURNING!",
            category = "dot",
            summary = "Nature + Fire ignites intense continuous Fire DoT.",
            color = Color3.fromRGB(255, 122, 56)
        },
        Quicken = {
            key = "Quicken",
            numId = 8,
            label = "QUICKEN!",
            category = "dot",
            summary = "Nature + Lightning charges target, boosting incoming damage (+25%, +35% Nature/Lightning).",
            color = Color3.fromRGB(184, 255, 110)
        },
        Bloom = {
            key = "Bloom",
            numId = 9,
            label = "BLOOM!",
            category = "core",
            summary = "Water + Nature spawns a Bloom Core. Hit with Lightning (Hyperbloom) or Fire (Burgeon).",
            color = Color3.fromRGB(92, 232, 138)
        },
        Hyperbloom = {
            key = "Hyperbloom",
            numId = 10,
            label = "HYPERBLOOM!",
            category = "burst",
            summary = "Lightning detonates Bloom Cores into high-damage homing bolts.",
            color = Color3.fromRGB(116, 255, 186)
        },
        Burgeon = {
            key = "Burgeon",
            numId = 11,
            label = "BURGEON!",
            category = "burst",
            summary = "Fire detonates Bloom Cores in a massive fiery AoE blast.",
            color = Color3.fromRGB(255, 170, 74)
        },
        Swirl = {
            key = "Swirl",
            numId = 12,
            label = "SWIRL!",
            category = "burst",
            summary = "Air bursts and spreads Fire, Water, Ice, or Lightning aura to nearby enemies.",
            color = Color3.fromRGB(112, 245, 200)
        },
        Shatter = {
            key = "Shatter",
            numId = 13,
            label = "SHATTER!",
            category = "burst",
            summary = "Earth shatters a Frozen enemy for massive burst and Toughness shred.",
            color = Color3.fromRGB(248, 212, 122)
        },
        Crystallize = {
            key = "Crystallize",
            numId = 14,
            label = "CRYSTALLIZE!",
            category = "shield",
            summary = "Earth crystallizes an active aura into a protective Elemental Shield.",
            color = Color3.fromRGB(255, 216, 118)
        },
        QuantumCollapse = {
            key = "QuantumCollapse",
            numId = 15,
            label = "QUANTUM COLLAPSE!",
            category = "burst",
            summary = "Quantum collapses an aura, delaying foes and stacking DEF-ignoring burst.",
            color = Color3.fromRGB(148, 138, 255)
        }
    })
};
local v2 = {};

for _, v in pairs(u1.REACTIONS) do
    v2[v.numId] = v;
end;

u1.REACTION_BY_ID = table.freeze(v2);
local u3 = {
    Fire = true,
    Water = true,
    Ice = true,
    Lightning = true
};
local u4 = {
    Fire = true,
    Water = true,
    Ice = true,
    Lightning = true,
    Nature = true
};

function u1.IsValid(p5) -- Line: 364
    -- upvalues: u1 (copy)
    local v6;

    if typeof(p5) == "string" then
        v6 = u1.ID[p5] ~= nil;
    else
        v6 = false;
    end;

    return v6;
end;

function u1.ToId(p7: string?) -- Line: 368
    -- upvalues: u1 (copy)
    return p7 and (u1.ID[p7] or 0) or 0;
end;

function u1.FromId(p8: number?) -- Line: 373
    -- upvalues: u1 (copy)
    if p8 and p8 > 0 then
        return u1.BY_ID[p8];
    end;

    return nil;
end;

function u1.ReactionFromId(p9: number?) -- Line: 378
    -- upvalues: u1 (copy)
    if p9 and p9 > 0 then
        return u1.REACTION_BY_ID[p9];
    end;

    return nil;
end;

function u1.IsAuraElement(p10: string?) -- Line: 383
    -- upvalues: u1 (copy)
    if not p10 then
        return false;
    end;

    local v11 = u1.INFO[p10];
    local v12;

    if v11 == nil then
        v12 = false;
    else
        v12 = v11.auraElement == true;
    end;

    return v12;
end;

local function makeResult(p13: string, p14: table) -- Line: 389
    -- upvalues: u1 (copy)
    local v15 = u1.REACTIONS[p13];

    return {
        key = p13,
        numId = v15.numId,
        label = v15.label,
        color = v15.color,
        ampMult = p14.ampMult or 1,
        bonusMult = p14.bonusMult or 0,
        aoeRadius = p14.aoeRadius or 0,
        chainTargets = p14.chainTargets or 0,
        toughnessBonus = p14.toughnessBonus or 0,
        shieldRatio = p14.shieldRatio or 0,
        spreadElement = p14.spreadElement,
        status = p14.status,
        statusTurns = p14.statusTurns or 0,
        statusDuration = p14.statusDuration or 0,
        consumeAura = p14.consumeAura == nil and true or p14.consumeAura,
        nextAura = p14.nextAura,
        spawnBloomCore = p14.spawnBloomCore == true,
        consumeBloomCores = p14.consumeBloomCores == true,
        consumeFreeze = p14.consumeFreeze == true,
        defIgnore = p14.defIgnore or 0,
        entangleStackDelta = p14.entangleStackDelta or 0
    };
end;

function u1.Resolve(p16: string?, p17: string?, p18: table?) -- Line: 418
    -- upvalues: u1 (copy), makeResult (copy), u3 (copy), u4 (copy)
    if not (p17 and u1.IsValid(p17)) then
        return nil;
    end;

    local v19;

    if p18 == nil then
        v19 = false;
    else
        v19 = p18.isFrozen == true;
    end;

    local v20 = not (p18 and p18.entangleStacks) and 0 or p18.entangleStacks;

    if (not (p18 and p18.bloomCores) and 0 or p18.bloomCores) > 0 then
        if p17 == "Lightning" then
            return makeResult(
                "Hyperbloom",
                {
                    bonusMult = 0.95,
                    toughnessBonus = 8,
                    consumeAura = false,
                    consumeBloomCores = true,
                    defIgnore = 0.35
                }
            );
        end;

        if p17 == "Fire" then
            return makeResult(
                "Burgeon",
                {
                    bonusMult = 0.9,
                    aoeRadius = 4.6,
                    toughnessBonus = 10,
                    consumeAura = false,
                    consumeBloomCores = true,
                    defIgnore = 0.2
                }
            );
        end;
    end;

    if v19 then
        if p17 == "Earth" then
            return makeResult(
                "Shatter",
                {
                    bonusMult = 0.85,
                    toughnessBonus = 16,
                    consumeAura = true,
                    consumeFreeze = true,
                    defIgnore = 0.25
                }
            );
        end;

        if p17 == "Fire" then
            return makeResult("Melt", {
                ampMult = 1.85,
                toughnessBonus = 8,
                consumeAura = true,
                consumeFreeze = true
            });
        end;
    end;

    if p17 == "Quantum" and (v20 > 0 and (not p16 or p16 == "Quantum")) then
        return makeResult("QuantumCollapse", {
            toughnessBonus = 10,
            status = "Entangled",
            statusTurns = 2,
            statusDuration = 5,
            consumeAura = true,
            defIgnore = 0.5,
            entangleStackDelta = 1,
            bonusMult = math.min(5, v20 + 1) * 0.16 + 0.55
        });
    end;

    if not (p16 and (u1.IsValid(p16) and p16 ~= p17)) then
        return nil;
    end;

    if p17 == "Air" and u3[p16] then
        return makeResult("Swirl", {
            bonusMult = 0.45,
            aoeRadius = 4.5,
            toughnessBonus = 6,
            consumeAura = true,
            spreadElement = p16
        });
    end;

    if p17 == "Earth" and u4[p16] then
        return makeResult("Crystallize", {
            bonusMult = 0.25,
            shieldRatio = 0.22,
            toughnessBonus = 6,
            consumeAura = true
        });
    end;

    if p17 == "Quantum" or p16 == "Quantum" then
        return makeResult("QuantumCollapse", {
            toughnessBonus = 10,
            status = "Entangled",
            statusTurns = 2,
            statusDuration = 5,
            consumeAura = true,
            defIgnore = 0.5,
            entangleStackDelta = 1,
            bonusMult = math.min(5, v20 + 1) * 0.18 + 0.6
        });
    end;

    if p16 == "Ice" and p17 == "Fire" then
        return makeResult("Melt", {
            ampMult = 1.85,
            toughnessBonus = 8,
            consumeAura = true
        });
    end;

    if p16 == "Fire" and p17 == "Ice" then
        return makeResult("Melt", {
            ampMult = 1.5,
            toughnessBonus = 6,
            consumeAura = true
        });
    end;

    if p16 == "Fire" and p17 == "Water" then
        return makeResult("Vaporize", {
            ampMult = 1.65,
            toughnessBonus = 6,
            consumeAura = true
        });
    end;

    if p16 == "Water" and p17 == "Fire" then
        return makeResult("Vaporize", {
            ampMult = 1.45,
            toughnessBonus = 5,
            consumeAura = true
        });
    end;

    if p16 == "Water" and p17 == "Ice" or p16 == "Ice" and p17 == "Water" then
        return makeResult(
            "Freeze",
            {
                bonusMult = 0.25,
                toughnessBonus = 8,
                status = "Freeze",
                statusTurns = 1,
                statusDuration = 2.4,
                consumeAura = false,
                nextAura = "Ice"
            }
        );
    end;

    if p16 == "Fire" and p17 == "Lightning" or p16 == "Lightning" and p17 == "Fire" then
        return makeResult(
            "Overload",
            {
                bonusMult = 0.65,
                aoeRadius = 4.2,
                toughnessBonus = 15,
                consumeAura = true,
                defIgnore = 0.15
            }
        );
    end;

    if p16 == "Water" and p17 == "Lightning" or p16 == "Lightning" and p17 == "Water" then
        return makeResult(
            "ElectroCharged",
            {
                bonusMult = 0.45,
                chainTargets = 2,
                aoeRadius = 5,
                toughnessBonus = 8,
                status = "Shock",
                statusTurns = 2,
                statusDuration = 4.5,
                consumeAura = true
            }
        );
    end;

    if p16 == "Ice" and p17 == "Lightning" or p16 == "Lightning" and p17 == "Ice" then
        return makeResult(
            "Superconduct",
            {
                bonusMult = 0.4,
                aoeRadius = 4,
                toughnessBonus = 8,
                status = "Superconduct",
                statusTurns = 2,
                statusDuration = 6,
                consumeAura = true
            }
        );
    end;

    if p16 == "Nature" and p17 == "Fire" or p16 == "Fire" and p17 == "Nature" then
        return makeResult(
            "Burning",
            {
                bonusMult = 0.35,
                toughnessBonus = 6,
                status = "Burning",
                statusTurns = 2,
                statusDuration = 5,
                consumeAura = false,
                nextAura = "Fire"
            }
        );
    end;

    if p16 == "Nature" and p17 == "Lightning" or p16 == "Lightning" and p17 == "Nature" then
        return makeResult(
            "Quicken",
            {
                bonusMult = 0.35,
                toughnessBonus = 6,
                status = "Quicken",
                statusTurns = 2,
                statusDuration = 6.5,
                consumeAura = true
            }
        );
    end;

    if p16 == "Water" and p17 == "Nature" or p16 == "Nature" and p17 == "Water" then
        return makeResult("Bloom", {
            bonusMult = 0.3,
            toughnessBonus = 6,
            consumeAura = true,
            spawnBloomCore = true
        });
    end;

    return nil;
end;

return u1;