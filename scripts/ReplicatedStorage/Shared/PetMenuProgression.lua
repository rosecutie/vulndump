-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local BattleHudSprites = require(script_Parent.BattleHudSprites);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PetStats = require(script_Parent.PetStats);
local SEED_NAMES = require(script_Parent.TrialsConfig).SEED_NAMES;
local PetMenuTheme = require(script_Parent.PetMenuTheme);
local v1 = {};
local MATS = PetMenuTheme.MATS;
local u2 = {
    AtkUp = "ATK",
    SpdUp = "SPD",
    CritDmgUp = "CRIT DMG",
    Heartstring = "hit damage"
};
local u3 = {
    enemy_single = "1 enemy",
    enemy_all = "all enemies",
    ally_single = "1 ally",
    ally_all = "all allies",
    self = "itself"
};
local u4 = {
    Fire = "it Burns for 2 turns",
    Water = "it Freezes for 1 turn",
    Earth = "it takes extra damage and its DEF drops for 2 turns",
    Air = "it gets Wind Shear for 2 turns"
};

local function traceRows(p5: any, p6: number) -- Line: 77
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), PetStats (copy)
    local Pet = PetBattleConfig.GetPet(p6);
    local u7 = PetMenuTheme.StatsOf(p5, p6);

    local function ability(p8: any, p9: string, p10: any, p11: number, p12: number) -- Line: 80
        -- upvalues: u7 (copy)
        return {
            key = p8,
            tag = p9,
            name = p10.name,
            lv = u7.traces[p8],
            ability = p10,
            scale = p11,
            step = p12,
            damage = (p10.mult or 0) > 0
        };
    end;

    local v13 = {};
    local basic = Pet.basic;
    local v14 = {
        key = "basic",
        tag = "Basic Attack",
        name = basic.name,
        lv = u7.traces.basic,
        ability = basic,
        scale = u7.basicScale,
        step = PetStats.BASIC_TRACE_STEP,
        damage = (basic.mult or 0) > 0
    };
    local skill = Pet.skill;
    local v15 = {
        key = "skill",
        tag = "Skill",
        name = skill.name,
        lv = u7.traces.skill,
        ability = skill,
        scale = u7.skillScale,
        step = PetStats.SKILL_TRACE_STEP,
        damage = (skill.mult or 0) > 0
    };
    local ultimate = Pet.ultimate;
    v13[1], v13[2], v13[3], v13[4] = v14, v15, {
    key = "ultimate",
    tag = "Ultimate",
    name = ultimate.name,
    lv = u7.traces.ultimate,
    ability = ultimate,
    scale = u7.ultScale,
    step = PetStats.ULT_TRACE_STEP,
    damage = (ultimate.mult or 0) > 0
}, {
    key = "passive",
    tag = "Talent",
    ability = nil,
    scale = 1,
    step = 0,
    damage = false,
    name = Pet.talentName,
    lv = u7.traces.passive
};

    return v13;
end;

local function hasSupportScaling(p16: any, p17: table) -- Line: 100
    -- upvalues: u2 (copy)
    local ability = p17.ability;

    if ability then
        return ((ability.shieldPct or 0) > 0 or ((ability.healPct or 0) > 0 or (ability.allyEnergy or 0) > 0)) and true or (ability.status and (u2[ability.status] and (ability.statusValue or 0) > 0) and true or p17.key == "ultimate" and (p16.id == 17106 or p16.id == 17108));
    end;

    return false;
end;

local function traceUseful(p18: any, p19: table) -- Line: 115
    -- upvalues: hasSupportScaling (copy)
    return p19.key == "passive" and true or (p19.damage or hasSupportScaling(p18, p19));
end;

local function traceCost(p20: any, p21: any, p22: table) -- Line: 119
    -- upvalues: PetMenuTheme (copy), PetStats (copy)
    local v23 = PetMenuTheme.MaterialsOf(p20);
    local v24 = PetStats.TraceSeedCost(p22.lv);
    local v25 = PetStats.TraceCrestCost(p22.lv);
    local v26;

    if v24 <= (v23.seeds[p21.element] or 0) then
        v26 = v25 <= v23.crests;
    else
        v26 = false;
    end;

    return v24, v25, v26;
end;

local function canRaise(p27: any, p28: any, p29: table, p30: number) -- Line: 126
    -- upvalues: PetStats (copy), hasSupportScaling (copy), PetMenuTheme (copy)
    if not (p29.lv < PetStats.MAX_TRACE_LEVEL and p30 > p29.lv and (p29.key == "passive" or (p29.damage or hasSupportScaling(p28, p29)))) then
        return false;
    end;

    local v31 = PetMenuTheme.MaterialsOf(p27);
    local v32 = PetStats.TraceSeedCost(p29.lv);
    local v33 = PetStats.TraceCrestCost(p29.lv);
    local v34;

    if v32 <= (v31.seeds[p28.element] or 0) then
        v34 = v33 <= v31.crests;
    else
        v34 = false;
    end;

    return v34;
end;

function v1.CanRaiseAnyTrace(p35: any, p36: number) -- Line: 134
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), traceRows (copy), PetStats (copy), hasSupportScaling (copy)
    local Pet = PetBattleConfig.GetPet(p36);

    if not Pet then
        return false;
    end;

    local v37 = PetMenuTheme.StatsOf(p35, p36);

    for _, v in ipairs((traceRows(p35, p36))) do
        local v38;

        if v.lv < PetStats.MAX_TRACE_LEVEL and v37.traceCap > v.lv and (v.key == "passive" or (v.damage or hasSupportScaling(Pet, v))) then
            local v39 = PetMenuTheme.MaterialsOf(p35);
            local v40 = PetStats.TraceSeedCost(v.lv);
            local v41 = PetStats.TraceCrestCost(v.lv);

            if v40 <= (v39.seeds[Pet.element] or 0) then
                v38 = v41 <= v39.crests;
            else
                v38 = false;
            end;
        else
            v38 = false;
        end;

        if v38 then
            return true;
        end;
    end;

    return false;
end;

local function glossary(p42: any, p43: table) -- Line: 146
    -- upvalues: u4 (copy)
    local u44 = {};

    local function add(p45: string) -- Line: 148
        -- upvalues: u44 (copy)
        if not table.find(u44, p45) then
            table.insert(u44, p45);
        end;
    end;

    local ability = p43.ability;

    if not ability then
        local talentId = p42.talentId;

        if talentId == "dragon_burn_amp" then
            if not table.find(u44, "Burn: the enemy takes Fire damage (half the burner\'s ATK) at the start of each of its turns.") then
                table.insert(u44, "Burn: the enemy takes Fire damage (half the burner\'s ATK) at the start of each of its turns.");

                return u44;
            end;
        elseif talentId == "ice_freeze_crit" then
            if not table.find(u44, "Freeze: the enemy skips its next turn, then acts a little sooner once it thaws.") then
                table.insert(u44, "Freeze: the enemy skips its next turn, then acts a little sooner once it thaws.");

                return u44;
            end;
        elseif talentId == "axolotl_heal_energy" or talentId == "sunpaw_loyal" then
            if not table.find(u44, "Energy: fills as a pet acts. A full bar lets it use its Ultimate.") then
                table.insert(u44, "Energy: fills as a pet acts. A full bar lets it use its Ultimate.");

                return u44;
            end;
        elseif talentId == "rock_shield_counter" then
            if not table.find(u44, "Shield: soaks up damage before HP does.") then
                table.insert(u44, "Shield: soaks up damage before HP does.");

                return u44;
            end;
        elseif talentId == "butterfly_opener" then
            if not table.find(u44, "Moving up the turn order: that pet acts sooner.") then
                table.insert(u44, "Moving up the turn order: that pet acts sooner.");

                return u44;
            end;
        elseif talentId == "cat_debuff_crit" then
            if not table.find(u44, "Debuffed: has a bad status such as Burn, Freeze, Wind Shear or lowered DEF.") then
                table.insert(u44, "Debuffed: has a bad status such as Burn, Freeze, Wind Shear or lowered DEF.");

                return u44;
            end;
        elseif talentId == "fox_burn_crit" then
            if not table.find(u44, "Burn: the enemy takes Fire damage (half the burner\'s ATK) at the start of each of its turns.") then
                table.insert(u44, "Burn: the enemy takes Fire damage (half the burner\'s ATK) at the start of each of its turns.");

                return u44;
            end;
        elseif talentId == "turtle_shield_guard" then
            if not table.find(u44, "Shield: soaks up damage before HP does.") then
                table.insert(u44, "Shield: soaks up damage before HP does.");

                return u44;
            end;
        elseif talentId == "hawk_shear_amp" then
            if not table.find(u44, "Wind Shear: the enemy takes Air damage at the start of each of its turns. It stacks.") then
                table.insert(u44, "Wind Shear: the enemy takes Air damage at the start of each of its turns. It stacks.");

                return u44;
            end;
        elseif talentId == "moth_opening_energy" then
            if not table.find(u44, "Energy: fills as a pet acts. A full bar lets it use its Ultimate.") then
                table.insert(u44, "Energy: fills as a pet acts. A full bar lets it use its Ultimate.");

                return u44;
            end;
        elseif not (talentId ~= "fyrefly_pyronexus" and (talentId ~= "raccoon_curtain_call" and talentId ~= "ice_cake_chilled_layers") or table.find(u44, "Super Break: hitting a Weakness Broken enemy converts Toughness damage into extra Break DMG that ignores CRIT and scales with Break DMG.")) then
            table.insert(u44, "Super Break: hitting a Weakness Broken enemy converts Toughness damage into extra Break DMG that ignores CRIT and scales with Break DMG.");
        end;

        return u44;
    end;

    local status = ability.status;

    if not (status ~= "Burn" and not ability.detonateBurn or table.find(u44, "Burn: the enemy takes Fire damage (half the burner\'s ATK) at the start of each of its turns.")) then
        table.insert(u44, "Burn: the enemy takes Fire damage (half the burner\'s ATK) at the start of each of its turns.");
    end;

    if ability.detonateBurn and not table.find(u44, "Detonate: a Burn on the target goes off all at once.") then
        table.insert(u44, "Detonate: a Burn on the target goes off all at once.");
    end;

    if status == "Freeze" and not table.find(u44, "Freeze: the enemy skips its next turn, then acts a little sooner once it thaws.") then
        table.insert(u44, "Freeze: the enemy skips its next turn, then acts a little sooner once it thaws.");
    end;

    if status == "DefDown" and not table.find(u44, "Lowered DEF: the enemy takes more damage from every hit.") then
        table.insert(u44, "Lowered DEF: the enemy takes more damage from every hit.");
    end;

    if status == "Regen" and not table.find(u44, "Regen: heals 12% of Max HP at the start of each of its turns.") then
        table.insert(u44, "Regen: heals 12% of Max HP at the start of each of its turns.");
    end;

    if status == "AtkUp" and not table.find(u44, "ATK up: hits harder while it lasts.") then
        table.insert(u44, "ATK up: hits harder while it lasts.");
    end;

    if status == "SpdUp" and not table.find(u44, "SPD up: gets its turns more often.") then
        table.insert(u44, "SPD up: gets its turns more often.");
    end;

    if ability.summary:find("Wind Shear") and not table.find(u44, "Wind Shear: the enemy takes Air damage at the start of each of its turns. It stacks.") then
        table.insert(u44, "Wind Shear: the enemy takes Air damage at the start of each of its turns. It stacks.");
    end;

    if ability.tauntTurns and not table.find(u44, "Taunt: enemies aim their single-target attacks at this pet.") then
        table.insert(u44, "Taunt: enemies aim their single-target attacks at this pet.");
    end;

    if ability.shieldPct and not table.find(u44, "Shield: soaks up damage before HP does.") then
        table.insert(u44, "Shield: soaks up damage before HP does.");
    end;

    if ability.cleanse and not table.find(u44, "Removes a debuff: clears one bad status such as Burn or Freeze.") then
        table.insert(u44, "Removes a debuff: clears one bad status such as Burn or Freeze.");
    end;

    if ability.advancePct and not table.find(u44, "Moving up the turn order: that pet acts sooner.") then
        table.insert(u44, "Moving up the turn order: that pet acts sooner.");
    end;

    if ability.delayPct and not table.find(u44, "Delay: the enemy\'s next turn comes later.") then
        table.insert(u44, "Delay: the enemy\'s next turn comes later.");
    end;

    if (ability.allyEnergy or ability.breakEnergyRefund) and not table.find(u44, "Energy: fills as a pet acts. A full bar lets it use its Ultimate.") then
        table.insert(u44, "Energy: fills as a pet acts. A full bar lets it use its Ultimate.");
    end;

    if ability.summary:find("Super Break") and not table.find(u44, "Super Break: hitting a Weakness Broken enemy converts Toughness damage into extra Break DMG that ignores CRIT and scales with Break DMG.") then
        table.insert(u44, "Super Break: hitting a Weakness Broken enemy converts Toughness damage into extra Break DMG that ignores CRIT and scales with Break DMG.");
    end;

    if ability.summary:find("Toughness") or ability.summary:find("Break") then
        local string_format_ret = string.format("Break: hits wear down an enemy\'s Toughness bar. Empty it and %s.", u4[p42.element] or "it\'s stunned");

        if not table.find(u44, string_format_ret) then
            table.insert(u44, string_format_ret);
        end;
    end;

    if not (p43.key == "ultimate" and (ability.spDelta or 0) <= 0 or table.find(u44, "Skill Points: the team shares up to 5. Basic attacks make them, Skills spend them.")) then
        table.insert(u44, "Skill Points: the team shares up to 5. Basic attacks make them, Skills spend them.");
    end;

    if p43.key == "ultimate" and not table.find(u44, "Energy: fills as a pet acts. A full bar lets it use its Ultimate.") then
        table.insert(u44, "Energy: fills as a pet acts. A full bar lets it use its Ultimate.");
    end;

    return u44;
end;

local function costText(p46: any, p47: table) -- Line: 194
    -- upvalues: u3 (copy)
    local ability = p47.ability;

    if not ability then
        return "Always active in battle.";
    end;

    local v48 = u3[ability.target] or ability.target;

    if p47.key == "ultimate" then
        return string.format("Ready at %d Energy. Costs 0 SP%s. Targets %s.", p46.maxEnergy, (ability.spDelta or 0) > 0 and " and restores +1 SP" or "", v48);
    end;

    if (ability.spDelta or 0) < 0 then
        return string.format("Costs 1 SP, gains %d Energy. Targets %s.", ability.energyGain or 0, v48);
    end;

    return string.format("Restores +1 SP, gains %d Energy. Targets %s.", ability.energyGain or 0, v48);
end;

local function describe(p49: any, p50: table) -- Line: 207
    -- upvalues: PetStats (copy), PetMenuTheme (copy), u2 (copy)
    local ability = p50.ability;

    if not ability then
        return "";
    end;

    local summary = ability.summary;

    if ability.status == "Heartstring" and ability.statusValue then
        local v51 = ability.statusValue * PetStats.SupportTraceScale(p50.key, p50.lv) * 100;

        return summary:gsub("20%%", PetMenuTheme.Short(v51) .. "%%", 1);
    end;

    if p50.key == "ultimate" and p49.id == 17114 then
        if p50.lv > 1 then
            return summary .. string.format(" Other allies gain %d Energy.", p50.lv - 1);
        end;

        return summary;
    end;

    if p50.damage then
        if ability.teamEnergy then
            local v52 = ability.teamEnergy * PetStats.SupportTraceScale(p50.key, p50.lv);
            local math_round_ret = math.round(v52);
            summary = summary:gsub("%d+ Energy", tostring(math_round_ret) .. " Energy", 1);
        end;

        local math_round_ret = math.round(ability.mult * 100);
        local math_round_ret2 = math.round(ability.mult * p50.scale * 100);

        if math_round_ret2 ~= math_round_ret then
            summary = summary:gsub(tostring(math_round_ret) .. "%%", tostring(math_round_ret2) .. "%%", 1);
        end;

        return summary;
    end;

    local v53 = PetStats.SupportTraceScale(p50.key, p50.lv);

    if ability.shieldPct and ability.shieldPct > 0 then
        local math_round_ret = math.round(ability.shieldPct * 100);
        local math_round_ret2 = math.round(ability.shieldPct * v53 * 100);

        if math_round_ret2 ~= math_round_ret then
            summary = summary:gsub(tostring(math_round_ret) .. "%%", tostring(math_round_ret2) .. "%%", 1);
        end;
    end;

    if ability.healPct and ability.healPct > 0 then
        local math_round_ret = math.round(ability.healPct * 100);
        local v54 = PetMenuTheme.Short(ability.healPct * v53 * 100);

        if v54 ~= tostring(math_round_ret) then
            summary = summary:gsub(tostring(math_round_ret) .. "%%", v54 .. "%%", 1);
        end;
    end;

    if ability.status and (u2[ability.status] and (ability.statusValue and ability.statusValue > 0)) then
        local math_round_ret = math.round(ability.statusValue * 100);
        local v55 = PetMenuTheme.Short(ability.statusValue * v53 * 100);

        if v55 ~= tostring(math_round_ret) then
            summary = summary:gsub("%+" .. tostring(math_round_ret) .. "%%", "+" .. v55 .. "%%", 1);
        end;
    end;

    if ability.allyEnergy and ability.allyEnergy > 0 then
        local math_round_ret = math.round(ability.allyEnergy);
        local math_round_ret2 = math.round(ability.allyEnergy * v53);

        if math_round_ret2 ~= math_round_ret then
            summary = summary:gsub(tostring(math_round_ret) .. " Energy", tostring(math_round_ret2) .. " Energy", 1);
        end;
    end;

    if p50.key == "ultimate" and p49.id == 17106 then
        local v56, v57 = PetStats.CombustionBonus(p50.lv);

        if v56 ~= 60 then
            summary = summary:gsub("%+60 SPD", "+" .. tostring(v56) .. " SPD", 1);
        end;

        local math_round_ret = math.round(v57 * 100);

        if math_round_ret ~= 20 then
            return summary:gsub("%+20%% Break DMG dealt", "+" .. tostring(math_round_ret) .. "%% Break DMG dealt", 1);
        end;
    else
        if p50.key == "ultimate" and p49.id == 17108 then
            return summary:gsub("%+35%%%.%.50%% Break DMG", "+" .. PetMenuTheme.Short(PetStats.EncoreBreakBonus(p50.lv) * 100) .. "%% Break DMG", 1);
        end;

        if p50.key == "ultimate" and p49.id == 17110 then
            summary = summary:gsub("%+25%% to %+40%% Super Break DMG", "+" .. PetMenuTheme.Short(PetStats.FrostingSuperBreakBonus(p50.lv) * 100) .. "%% Super Break DMG", 1);
        end;
    end;

    return summary;
end;

local function supportPreview(p58: any, p59: table, p60: boolean) -- Line: 278
    -- upvalues: PetStats (copy), PetMenuTheme (copy), u2 (copy)
    local ability = p59.ability;

    if not ability then
        return nil;
    end;

    if p59.key == "ultimate" and p58.id == 17114 then
        local string_format_ret = string.format("+15%% Max HP, heal to 70%%. Other allies gain %d Energy.", p59.lv - 1);

        if p60 then
            return string_format_ret;
        end;

        return string_format_ret .. string.format(" <font color=\"#6ce894\">Next Lv.%d grants %d Energy.</font>", p59.lv + 1, p59.lv);
    end;

    if p59.key == "ultimate" and p58.id == 17106 then
        local v61, v62 = PetStats.CombustionBonus(p59.lv);

        if p60 then
            return string.format("Combustion: +%d SPD, +%d%% Break DMG dealt.", v61, (math.round(v62 * 100)));
        end;

        local v63, v64 = PetStats.CombustionBonus(p59.lv + 1);

        return string.format("Combustion: +%d SPD, +%d%% Break DMG dealt. <font color=\"#6ce894\">Next Lv.%d: +%d SPD, +%d%%.</font>", v61, math.round(v62 * 100), p59.lv + 1, v63, (math.round(v64 * 100)));
    end;

    if p59.key == "ultimate" and p58.id == 17108 then
        local v65 = PetMenuTheme.Short(PetStats.EncoreBreakBonus(p59.lv) * 100);

        if p60 then
            return string.format("Encore Stage: +%s%% Break DMG.", v65);
        end;

        local v66 = PetMenuTheme.Short(PetStats.EncoreBreakBonus(p59.lv + 1) * 100);

        return string.format("Encore Stage: +%s%% Break DMG. <font color=\"#6ce894\">Next Lv.%d: +%s%%.</font>", v65, p59.lv + 1, v66);
    end;

    local v67 = {};
    local v68 = {};
    local v69 = PetStats.SupportTraceScale(p59.key, p59.lv);
    local v70 = PetStats.SupportTraceScale(p59.key, p59.lv + 1);

    if ability.shieldPct and ability.shieldPct > 0 then
        local string_format = string.format;
        local math_round_ret = math.round(ability.shieldPct * v69 * 100);
        table.insert(v67, string_format("Shield: %d%% DEF", math_round_ret));
        local string_format2 = string.format;
        local math_round_ret2 = math.round(ability.shieldPct * v70 * 100);
        table.insert(v68, string_format2("%d%%", math_round_ret2));
    end;

    if p59.key == "ultimate" and p58.id == 17110 then
        local v71 = "+" .. PetMenuTheme.Short(PetStats.FrostingSuperBreakBonus(p59.lv) * 100) .. "% Super Break DMG";
        table.insert(v67, v71);
        local v72 = "+" .. PetMenuTheme.Short(PetStats.FrostingSuperBreakBonus(p59.lv + 1) * 100) .. "%";
        table.insert(v68, v72);
    end;

    if ability.healPct and ability.healPct > 0 then
        local v73 = p58.id == 17114 and "of Lunara\'s Max HP" or "Max HP";
        local string_format = string.format;
        local v74 = PetMenuTheme.Short(ability.healPct * v69 * 100);
        table.insert(v67, string_format("Heal: %s%% %s", v74, v73));
        table.insert(v68, string.format("%s%%", PetMenuTheme.Short(ability.healPct * v70 * 100)));
    end;

    local v75;

    if ability.status then
        v75 = u2[ability.status];
    else
        v75 = nil;
    end;

    if v75 and (ability.statusValue and ability.statusValue > 0) then
        local string_format = string.format;
        local v76 = PetMenuTheme.Short(ability.statusValue * v69 * 100);
        table.insert(v67, string_format("%s+%s%% %s", #v67 == 0 and "Buff: " or "", v76, v75));
        table.insert(v68, string.format("+%s%%", PetMenuTheme.Short(ability.statusValue * v70 * 100)));
    end;

    if ability.allyEnergy and ability.allyEnergy > 0 then
        local string_format = string.format;
        local math_round_ret = math.round(ability.allyEnergy * v69);
        table.insert(v67, string_format("%s+%d Energy", #v67 == 0 and "Energy: " or "", math_round_ret));
        local string_format2 = string.format;
        local math_round_ret2 = math.round(ability.allyEnergy * v70);
        table.insert(v68, string_format2("+%d", math_round_ret2));
    end;

    if #v67 == 0 then
        return nil;
    end;

    local v77 = table.concat(v67, ", ") .. ".";

    if p60 then
        return v77;
    end;

    return string.format("%s <font color=\"#6ce894\">Next Lv.%d: %s.</font>", v77, p59.lv + 1, table.concat(v68, " / "));
end;

local function drawLine(p78: userdata, p79: number, p80: number, p81: number, p82: number, p83: number, p84, p85: number, p86: number) -- Line: 341
    -- upvalues: PetMenuTheme (copy)
    local v87 = p81 - p79;
    local v88 = p82 - p80;
    local math_sqrt_ret = math.sqrt(v87 * v87 + v88 * v88);

    if math_sqrt_ret < 2 then
        return;
    end;

    local v89 = PetMenuTheme.Solid(p78, "StarLine", p84, p85, p86);
    v89.AnchorPoint = Vector2.new(0.5, 0.5);
    v89.Position = UDim2.fromOffset(math.round((p79 + p81) / 2), (math.round((p80 + p82) / 2)));
    v89.Size = UDim2.fromOffset(math.round(math_sqrt_ret), p83);
    local math_atan2_ret = math.atan2(v88, v87);
    v89.Rotation = math.deg(math_atan2_ret);
end;

local function makeDrawerScroller(p90: userdata, p91: string, p92: number, p93: number, p94: number, p95: number) -- Line: 366
    -- upvalues: PetMenuTheme (copy)
    local PANEL_EDGE = PetMenuTheme.PANEL_EDGE;
    local v96 = PetMenuTheme.PANEL_EDGE + PetMenuTheme.PANEL_SHADOW;
    local math_max_ret = math.max(p92, PANEL_EDGE);
    local math_max_ret2 = math.max(p93, v96);
    local v97 = PetMenuTheme.Scroller(p90, p91, false, 7);
    v97.Position = UDim2.fromOffset(PANEL_EDGE, math_max_ret);
    v97.Size = UDim2.new(1, -(PANEL_EDGE + v96), 1, -(math_max_ret + math_max_ret2));
    v97.ClipsDescendants = true;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, (math.max(4, p94 - PANEL_EDGE)));
    UIPadding.PaddingRight = UDim.new(0, (math.max(4, p94 + 6 - v96)));
    UIPadding.PaddingTop = UDim.new(0, p92 >= PANEL_EDGE and 10 or 10 - PANEL_EDGE);
    UIPadding.PaddingBottom = UDim.new(0, 12);
    UIPadding.Parent = v97;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, p95);
    UIListLayout.Parent = v97;

    return v97;
end;

local function addAutoWrap(p98: userdata, p99: number, p100: string, p101: string, p102, p103: number, p104: boolean?, p105: boolean?) -- Line: 392
    -- upvalues: PetMenuTheme (copy)
    local v106 = PetMenuTheme.Wrapped(p98, p100, p101, p102, p103, p104, 9);
    v106.LayoutOrder = p99;
    v106.Size = UDim2.new(1, 0, 0, 0);
    v106.AutomaticSize = Enum.AutomaticSize.Y;

    if p105 then
        v106.RichText = true;
    end;

    return v106;
end;

local function addDivider(p107: userdata, p108: number) -- Line: 403
    -- upvalues: PetMenuTheme (copy)
    local v109 = PetMenuTheme.Solid(p107, "Div_" .. p108, PetMenuTheme.LINE, 0.78, 7);
    v109.LayoutOrder = p108;
    v109.Size = UDim2.new(1, 0, 0, 1);
end;

local function renderSlideTopBar(p110: userdata, p111: number, p112: string, p113: string, p114: number, p115: number, p116: number, p117: function, p118: function) -- Line: 409
    -- upvalues: PetMenuTheme (copy)
    local v119 = p116 + PetMenuTheme.PANEL_SHADOW;
    local v120 = PetMenuTheme.PANEL_EDGE + 4;
    local v121 = v120 + p115 + 6;
    local v122 = PetMenuTheme.Blank(p110, "DrawerTop", 9);
    v122.Size = UDim2.new(1, 0, 0, v121);
    local math_max_ret = math.max(96, #p112 * 8 + 26);
    local v123 = PetMenuTheme.Button(v122, "CloseDrawerBtn", p112, "ghost", math.max(12, p114 - 1), p117, 6);
    v123.Position = UDim2.fromOffset(p116, v120);
    v123.Size = UDim2.fromOffset(math_max_ret, p115);
    v123.Activated:Connect(p118);
    local v124 = PetMenuTheme.Label(v122, "Title", p113, PetMenuTheme.MUTED, p114, true, 9);
    v124.TextXAlignment = Enum.TextXAlignment.Right;
    v124.Position = UDim2.fromOffset(p116 + math_max_ret + 8, v120);
    v124.Size = UDim2.new(1, -(p116 + v119 + math_max_ret + 8), 0, p115 - PetMenuTheme.BTN_SHADOW);
    PetMenuTheme.Hairline(v122, p116, v121 - 1, p111 - p116 - v119, 1, PetMenuTheme.LINE, 0.78, 9);

    return v121;
end;

local function stateKey(p125: userdata, p126: string, p127: string, p128: number, p129: boolean, p130: function) -- Line: 432
    -- upvalues: PetMenuTheme (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p126;
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Text = "";
    TextButton.Selectable = true;
    TextButton.ZIndex = 7;
    TextButton.Parent = p125;
    local v131 = PetMenuTheme.Label(TextButton, "Label", p127, PetMenuTheme.WHITE, p128, true, 9);
    v131.TextXAlignment = Enum.TextXAlignment.Center;
    v131.Position = UDim2.fromOffset(8, 0);
    v131.Size = UDim2.new(1, -(16 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
    PetMenuTheme.TextShadow(v131);
    local Chrome = PetMenuTheme.Chrome;
    local v132 = {};
    local v133;

    if p129 then
        v133 = PetMenuTheme.KEY_TINT_ON;
    else
        v133 = PetMenuTheme.KEY_TINT;
    end;

    v132.tint = v133;
    v132.hoverFn = p130;
    Chrome(TextButton, "raised", v132);

    return TextButton;
end;

local function footerStrip(p134: userdata, p135: string, p136: string, p137, p138, p139: number, p140: number, p141: number, p142: number) -- Line: 454
    -- upvalues: PetMenuTheme (copy)
    local v143 = PetMenuTheme.Slot(p134, p135, p138, 9);
    v143.Position = UDim2.fromOffset(p140, 8);
    v143.Size = UDim2.new(1, -(p140 + p141), 0, p142);
    local v144 = PetMenuTheme.Label(v143, "Text", p136, p137, p139, true, 10);
    v144.TextXAlignment = Enum.TextXAlignment.Center;
    v144.Position = UDim2.fromOffset(10, 0);
    v144.Size = UDim2.new(1, -20, 1, 0);
end;

local function makeFooter(p145: userdata, p146: string, p147: number, p148: number, p149: number) -- Line: 466
    -- upvalues: PetMenuTheme (copy)
    local v150 = p147 + 8 + PetMenuTheme.PANEL_EDGE + PetMenuTheme.PANEL_SHADOW + 4;
    local v151 = PetMenuTheme.Blank(p145, p146, 9);
    v151.Position = UDim2.new(0, 0, 1, -v150);
    v151.Size = UDim2.new(1, 0, 0, v150);
    local v152 = PetMenuTheme.Solid(v151, "Div", PetMenuTheme.LINE, 0.76, 9);
    v152.Position = UDim2.fromOffset(p148, 0);
    v152.Size = UDim2.new(1, -(p148 + p149), 0, 1);

    return v151, v150;
end;

local function statCell(p153: userdata, p154: string, p155: string, p156: string, p157: string?, p158: number, p159: number, p160: number, p161: number, p162: boolean) -- Line: 478
    -- upvalues: PetMenuTheme (copy)
    if p162 then
        PetMenuTheme.StatRow(p153, p154, nil, p155, p156, p157, p158, p159, p160, p161, true, false, 9);

        return;
    end;

    local v163 = PetMenuTheme.Slot(p153, p154 .. "Cell", PetMenuTheme.SLOT_TINT, 8);
    v163.Position = UDim2.fromOffset(0, p158);
    v163.Size = UDim2.fromOffset(p159, p160);
    PetMenuTheme.StatRow(v163, p154, nil, p155, p156, p157, 0, p159 - 16, p160, p161, false, false, 9).Position = UDim2.fromOffset(8, 0);
end;

local function renderTraceDrawer(p164: userdata, p165: number, u166: any, u167: any, p168: any, p169: table, p170: boolean) -- Line: 494
    -- upvalues: PetMenuTheme (copy), renderSlideTopBar (copy), PetStats (copy), supportPreview (copy), SEED_NAMES (copy), makeFooter (copy), footerStrip (copy), makeDrawerScroller (copy), BattleHudSprites (copy), costText (copy), describe (copy), PetBattleConfig (copy), MATS (copy), glossary (copy), stateKey (copy)
    local size = u166.size;
    local text = size.text;
    local head = size.head;
    local petId = u166.petId;
    local v171 = size.compact and 12 or 16;
    local v172 = v171 + PetMenuTheme.PANEL_SHADOW;
    local v173 = p169[2] or p169[1];

    for _, v in ipairs(p169) do
        if v.key == u166.state.selectedTrace then
            v173 = v;
            break;
        end;
    end;

    local v174 = not p170 and 0 or renderSlideTopBar(p164, p165, "< Tree", "Trace Details", text, size.button, v171, u166.hoverTick, function() -- Line: 520
        -- upvalues: PetMenuTheme (ref), u166 (copy)
        PetMenuTheme.PlayClick();
        u166.state.traceDrawerOpen = false;
        u166.render();
    end);
    local v175 = v173.lv >= PetStats.MAX_TRACE_LEVEL;
    local v176 = true;
    local v177 = nil;
    local v178 = nil;

    if v173.key == "passive" then
        local function bonus(p179: number) -- Line: 533
            -- upvalues: PetMenuTheme (ref), u167 (copy)
            local v180 = p179 - 1;
            local string_format_ret = string.format("+%s%% ATK & HP, +%s%% CRIT Rate", PetMenuTheme.Short(v180 * 1.5), PetMenuTheme.Short(v180 * 0.5));

            if u167.id == 17116 then
                return string_format_ret .. string.format(", Scarlet Echo deals %s%% Max HP per spend", PetMenuTheme.Short(v180 * 0.5 + 8));
            end;

            if u167.id == 17114 then
                return string_format_ret .. string.format(", %d%% Max HP rescue shield", v180);
            end;

            return string_format_ret;
        end;

        v177 = string.format("Current: %s.%s", bonus(v173.lv), v175 and "" or string.format(" <font color=\"#6ce894\">Next Lv.%d: %s.</font>", v173.lv + 1, (bonus(v173.lv + 1))));
    elseif v173.damage then
        local ability = v173.ability;
        local v181 = ability.scaleStat == "hp" and "Max HP" or (ability.scaleStat == "def" and "DEF" or "ATK");
        v177 = string.format("Damage: %d%% %s.%s", math.round(ability.mult * v173.scale * 100), v181, v175 and "" or string.format(" <font color=\"#6ce894\">Next Lv.%d: %d%%.</font>", v173.lv + 1, (math.round(ability.mult * (v173.scale + v173.step) * 100))));

        if ability.teamEnergy then
            local v182 = ability.teamEnergy * PetStats.SupportTraceScale(v173.key, v173.lv);
            local math_round_ret = math.round(v182);
            local v183 = ability.teamEnergy * PetStats.SupportTraceScale(v173.key, v173.lv + 1);
            local math_round_ret2 = math.round(v183);
            v177 = v177 .. string.format(" Other allies gain %d Energy.", math_round_ret);

            if not v175 and math_round_ret2 ~= math_round_ret then
                v177 = v177 .. string.format(" <font color=\"#6ce894\">Next Lv.%d grants %d.</font>", v173.lv + 1, math_round_ret2);
            end;
        end;
    else
        local v184 = supportPreview(u167, v173, v175);

        if v184 then
            v177 = v184;
        else
            v178 = string.format("Trace levels scale damage, heals, shields, and buffs, and %s has none yet.", v173.name);
            v176 = false;
        end;
    end;

    local v185 = SEED_NAMES[u167.element] or u167.element;
    local v186 = PetMenuTheme.MaterialsOf(u166.data);
    local v187 = PetStats.TraceSeedCost(v173.lv);
    local v188 = PetStats.TraceCrestCost(v173.lv);
    local v189;

    if v187 <= (v186.seeds[u167.element] or 0) then
        v189 = v188 <= v186.crests;
    else
        v189 = false;
    end;

    local v190 = PetMenuTheme.MaterialsOf(u166.data);
    local v191 = (v190.seeds[u167.element] or 0) < v187;
    local v192;

    if v176 then
        local v193;
        v193, v192 = makeFooter(p164, "TraceFooter", size.button, v171, v172);

        if v175 then
            footerStrip(v193, "MaxedStrip", string.format("Maxed at Lv.%d", PetStats.MAX_TRACE_LEVEL), PetMenuTheme.GOLD, PetMenuTheme.KEY_TINT_GOLD, text, v171, v172, size.button);
        elseif v173.lv >= p168.traceCap then
            local v194 = PetMenuTheme.Button(v193, "AscendDetailsBtn", "Ascend on Details", "primary", text, u166.hoverTick, 6);
            v194.Position = UDim2.fromOffset(v171, 8);
            v194.Size = UDim2.new(1, -(v171 + v172), 0, size.button);
            v194.Activated:Connect(function() -- Line: 594
                -- upvalues: PetMenuTheme (ref), u166 (copy)
                PetMenuTheme.PlayClick();
                u166.state.traceDrawerOpen = false;
                u166.state.detailsLevelDrawer = true;
                u166.goSection("details");
            end);
        elseif v189 then
            local key = v173.key;
            local v195 = PetMenuTheme.Button(v193, "UpgradeTraceBtn", string.format("Upgrade to Lv.%d", v173.lv + 1), "go", text, u166.hoverTick, 6);
            v195.Position = UDim2.fromOffset(v171, 8);
            v195.Size = UDim2.new(1, -(v171 + v172), 0, size.button);
            v195.Activated:Connect(function() -- Line: 605
                -- upvalues: PetMenuTheme (ref), u166 (copy), petId (copy), key (copy)
                PetMenuTheme.PlayClick();
                u166.send("MenuTraceUp", petId, key);
            end);
        else
            local v196 = not v191 and "Get Warden Crests in Trials" or string.format("Get %s Tomes in Trials", v185);
            local v197 = PetMenuTheme.Button(v193, "FarmTraceBtn", v196, "dark", math.max(12, text - 1), u166.hoverTick, 6);
            v197.Position = UDim2.fromOffset(v171, 8);
            v197.Size = UDim2.new(1, -(v171 + v172), 0, size.button);
            v197.Activated:Connect(function() -- Line: 616
                -- upvalues: PetMenuTheme (ref), u166 (copy)
                PetMenuTheme.PlayClick();
                u166.openTrials();
            end);
        end;
    else
        v192 = 0;
    end;

    local math_max_ret = math.max(120, p165 - v171 * 2 - 6);
    local v198 = makeDrawerScroller(p164, "TraceScroll", v174, v192 + 1, v171, 8);
    local v199 = 1;
    local v200 = PetMenuTheme.Blank(v198, "AbilityHead", 8);
    v200.LayoutOrder = v199;
    local v201 = v199 + 1;
    v200.Size = UDim2.new(1, 0, 0, (math.max(44, head + text + 10)));
    local v202 = PetMenuTheme.Slot(v200, "IconPlate", PetMenuTheme.SLOT_TINT, 8);
    v202.Position = UDim2.fromOffset(0, 2);
    v202.Size = UDim2.fromOffset(40, 40);
    local v203;

    if v173.ability then
        v203 = BattleHudSprites.ABILITY[v173.name];
    else
        v203 = nil;
    end;

    if v173.ability and v203 then
        local v204 = PetMenuTheme.AbilityIcon(v202, v173.name, 28, 9);
        v204.AnchorPoint = Vector2.new(0.5, 0.5);
        v204.Position = UDim2.fromScale(0.5, 0.5);
    else
        local v205 = PetMenuTheme.PetIcon(v202, u167.element, 26, 9);

        if v205 then
            v205.AnchorPoint = Vector2.new(0.5, 0.5);
            v205.Position = UDim2.fromScale(0.5, 0.5);
        end;
    end;

    local v206 = PetMenuTheme.Label(v200, "Name", v173.name, PetMenuTheme.WHITE, head, true, 9);
    v206.Position = UDim2.fromOffset(50, 0);
    v206.Size = UDim2.new(1, -53, 0, head + 4);
    PetMenuTheme.TextShadow(v206);
    local v207 = PetMenuTheme.ElementChip(v200, u167.element, math.max(10, text - 2), 9);
    v207.Position = UDim2.new(1, -v207.Size.X.Offset, 0, head + 5);
    local v208 = PetMenuTheme.Label(v200, "Kind", string.format("%s · Lv.%d / %d", v173.tag, v173.lv, PetStats.MAX_TRACE_LEVEL), PetMenuTheme.MUTED, math.max(11, text - 1), true, 9);
    v208.Position = UDim2.fromOffset(50, head + 5);
    v208.Size = UDim2.new(1, -(50 + v207.Size.X.Offset + 6), 0, text + 4);
    local v209 = costText(u167, v173);
    local MUTED = PetMenuTheme.MUTED;
    local math_max_ret2 = math.max(11, text - 1);
    local v210 = PetMenuTheme.Wrapped(v198, "CostLine", v209, MUTED, math_max_ret2, false, 9);
    v210.LayoutOrder = v201;
    v210.Size = UDim2.new(1, 0, 0, 0);
    v210.AutomaticSize = Enum.AutomaticSize.Y;
    local v211 = v201 + 1;
    local v212;

    if v173.ability then
        v212 = describe(u167, v173);
    else
        v212 = u167.talentSummary;
    end;

    local v213 = PetMenuTheme.Wrapped(v198, "AbilityDesc", v212, PetMenuTheme.TEXT, text, false, 9);
    v213.LayoutOrder = v211;
    v213.Size = UDim2.new(1, 0, 0, 0);
    v213.AutomaticSize = Enum.AutomaticSize.Y;
    local v214 = v211 + 1;

    if v173.key == "basic" and u167.enhancedBasic then
        local string_format_ret = string.format("Complete Combustion (%s): %s", u167.enhancedBasic.name, u167.enhancedBasic.summary);
        local Color3_fromRGB_ret = Color3.fromRGB(190, 255, 232);
        local math_max_ret3 = math.max(11, text - 1);
        local v215 = PetMenuTheme.Wrapped(v198, "EnhancedBasic", string_format_ret, Color3_fromRGB_ret, math_max_ret3, false, 9);
        v215.LayoutOrder = v214;
        v215.Size = UDim2.new(1, 0, 0, 0);
        v215.AutomaticSize = Enum.AutomaticSize.Y;
        v214 = v214 + 1;
    elseif v173.key == "skill" and u167.enhancedSkill then
        local string_format_ret = string.format("Complete Combustion (%s): %s", u167.enhancedSkill.name, u167.enhancedSkill.summary);
        local Color3_fromRGB_ret = Color3.fromRGB(190, 255, 232);
        local math_max_ret3 = math.max(11, text - 1);
        local v216 = PetMenuTheme.Wrapped(v198, "EnhancedSkill", string_format_ret, Color3_fromRGB_ret, math_max_ret3, false, 9);
        v216.LayoutOrder = v214;
        v216.Size = UDim2.new(1, 0, 0, 0);
        v216.AutomaticSize = Enum.AutomaticSize.Y;
        v214 = v214 + 1;
    end;

    local v217 = PetMenuTheme.Solid(v198, "Div_" .. v214, PetMenuTheme.LINE, 0.78, 7);
    v217.LayoutOrder = v214;
    v217.Size = UDim2.new(1, 0, 0, 1);
    local v218 = v214 + 1;

    if v177 then
        local TEXT = PetMenuTheme.TEXT;
        local math_max_ret3 = math.max(12, text - 1);
        local v219 = PetMenuTheme.Wrapped(v198, "ScalePreview", v177, TEXT, math_max_ret3, false, 9);
        v219.LayoutOrder = v218;
        v219.Size = UDim2.new(1, 0, 0, 0);
        v219.AutomaticSize = Enum.AutomaticSize.Y;
        v219.RichText = true;
        v218 = v218 + 1;
    elseif v178 then
        local MUTED2 = PetMenuTheme.MUTED;
        local math_max_ret3 = math.max(11, text - 1);
        local v220 = PetMenuTheme.Wrapped(v198, "NoScale", v178, MUTED2, math_max_ret3, false, 9);
        v220.LayoutOrder = v218;
        v220.Size = UDim2.new(1, 0, 0, 0);
        v220.AutomaticSize = Enum.AutomaticSize.Y;
        v218 = v218 + 1;
    end;

    if v176 and not v175 then
        if v173.lv >= p168.traceCap then
            local string_format_ret = string.format("Trace Cap Reached (Lv.%d)", p168.traceCap);
            local GOLD = PetMenuTheme.GOLD;
            local math_max_ret3 = math.max(12, text - 1);
            local v221 = PetMenuTheme.Wrapped(v198, "CapTitle", string_format_ret, GOLD, math_max_ret3, true, 9);
            v221.LayoutOrder = v218;
            v221.Size = UDim2.new(1, 0, 0, 0);
            v221.AutomaticSize = Enum.AutomaticSize.Y;
            local v222 = v218 + 1;
            local v223;

            if p168.level < p168.levelCap then
                v223 = string.format("Level %s to Lv. %d, then Ascend to Tier %d on Details to raise Traces up to Lv. %d.", PetMenuTheme.PetName(u166.data, petId), p168.levelCap, p168.ascension + 1, PetStats.TraceCap(p168.ascension + 1));
            else
                v223 = string.format("Ascend %s to Tier %d on Details to raise Traces up to Lv. %d.", PetMenuTheme.PetName(u166.data, petId), p168.ascension + 1, PetStats.TraceCap(p168.ascension + 1));
            end;

            local MUTED2 = PetMenuTheme.MUTED;
            local math_max_ret4 = math.max(11, text - 1);
            local v224 = PetMenuTheme.Wrapped(v198, "CapHint", v223, MUTED2, math_max_ret4, false, 9);
            v224.LayoutOrder = v222;
            v224.Size = UDim2.new(1, 0, 0, 0);
            v224.AutomaticSize = Enum.AutomaticSize.Y;
            v218 = v222 + 1;
        else
            local v225 = {
                {
                    id = PetBattleConfig.TOME_BY_ELEMENT[u167.element] or MATS.TOME_FIRE,
                    label = v185 .. " Tome",
                    have = v190.seeds[u167.element] or 0,
                    need = v187
                }
            };

            if v188 > 0 then
                table.insert(v225, {
                    label = "Warden Crest",
                    id = MATS.CREST,
                    have = v190.crests,
                    need = v188
                });
            end;

            local v226 = PetMenuTheme.Blank(v198, "TraceMatWrap", 8);
            v226.LayoutOrder = v218;
            v218 = v218 + 1;
            local _, v227 = PetMenuTheme.MaterialRow(v226, "TraceMats", v225, 0, math_max_ret, text, 9);
            v226.Size = UDim2.new(1, 0, 0, v227);
        end;
    end;

    local v228 = glossary(u167, v173);

    if #v228 > 0 then
        local v229 = PetMenuTheme.Solid(v198, "Div_" .. v218, PetMenuTheme.LINE, 0.78, 7);
        v229.LayoutOrder = v218;
        v229.Size = UDim2.new(1, 0, 0, 1);
        local v230 = v218 + 1;
        local v231 = PetMenuTheme.Blank(v198, "TermsToggleWrap", 8);
        v231.LayoutOrder = v230;
        local v232 = v230 + 1;
        v231.Size = UDim2.new(1, 0, 0, size.button);
        local u233 = u166.state.showTraceTerms == true;
        local v234 = stateKey(v231, "TermsToggleBtn", u233 and "Hide Terms" or string.format("Show Terms (%d)", #v228), math.max(12, text - 1), u233, u166.hoverTick);
        v234.Size = UDim2.fromScale(1, 1);
        v234.Activated:Connect(function() -- Line: 769
            -- upvalues: PetMenuTheme (ref), u166 (copy), u233 (copy)
            PetMenuTheme.PlayClick();
            u166.state.showTraceTerms = not u233;
            u166.render();
        end);

        if u233 then
            local v235 = PetMenuTheme.Slot(v198, "TermsList", PetMenuTheme.SLOT_TINT, 8);
            v235.LayoutOrder = v232;
            local _ = v232 + 1;
            v235.Size = UDim2.new(1, 0, 0, 0);
            v235.AutomaticSize = Enum.AutomaticSize.Y;
            local v236 = PetMenuTheme.Blank(v235, "Terms", 9);
            v236.Size = UDim2.new(1, 0, 0, 0);
            v236.AutomaticSize = Enum.AutomaticSize.Y;
            local UIPadding = Instance.new("UIPadding");
            UIPadding.PaddingLeft = UDim.new(0, 12);
            UIPadding.PaddingRight = UDim.new(0, 12);
            UIPadding.PaddingTop = UDim.new(0, 10);
            UIPadding.PaddingBottom = UDim.new(0, 10);
            UIPadding.Parent = v236;
            local UIListLayout = Instance.new("UIListLayout");
            UIListLayout.FillDirection = Enum.FillDirection.Vertical;
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
            UIListLayout.Padding = UDim.new(0, 6);
            UIListLayout.Parent = v236;

            for i, v in ipairs(v228) do
                local MUTED2 = PetMenuTheme.MUTED;
                local math_max_ret3 = math.max(11, text - 2);
                local v237 = PetMenuTheme.Wrapped(v236, "Term_" .. i, v, MUTED2, math_max_ret3, false, 9);
                v237.LayoutOrder = i;
                v237.Size = UDim2.new(1, 0, 0, 0);
                v237.AutomaticSize = Enum.AutomaticSize.Y;
            end;
        end;
    end;
end;

function v1.RenderTraces(p238: userdata, u239: any, p240: number, p241: number) -- Line: 807
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), traceRows (copy), drawLine (copy), PetStats (copy), hasSupportScaling (copy), BattleHudSprites (copy), renderTraceDrawer (copy)
    local size = u239.size;
    local tier = size.tier;
    local text = size.text;
    local petId = u239.petId;
    local Pet = PetBattleConfig.GetPet(petId);

    if not Pet then
        return;
    end;

    local v242 = PetMenuTheme.StatsOf(u239.data, petId);
    local v243 = traceRows(u239.data, petId);
    local u244 = tier == "phoneLandscape" and true or tier == "phonePortrait";
    local v245, v246;

    if u244 then
        v245 = p240;
        v246 = 0;
    else
        if tier == "desktop" then
            local math_round_ret = math.round(p240 * 0.42);
            v246 = math.clamp(math_round_ret, 344, 432);
        else
            local math_round_ret = math.round(p240 * 0.46);
            v246 = math.clamp(math_round_ret, 300, 350);
        end;

        v245 = math.max(220, p240 - v246 - 12);
    end;

    local v247 = PetMenuTheme.Blank(p238, "TraceStage", 5);
    v247.Size = UDim2.fromOffset(v245, p241);
    local v248 = p241 < 260 and 4 or 10;
    local v249 = u244 and not u239.state.traceDrawerOpen and p241 >= 252;
    local math_max_ret = math.max(190, p241 - (v249 and 22 or 0));
    local math_max_ret2 = math.max(16, text + 2);
    local math_min_ret = math.min((v245 - 64) / 3.9, (math_max_ret - math_max_ret2 * 2 - 24) / 3.2);
    local math_floor_ret = math.floor(math_min_ret);
    local math_clamp_ret = math.clamp(math_floor_ret, 52, tier == "desktop" and 70 or 64);
    local math_round_ret = math.round(v245 / 2);
    local v250 = v248 + math.round(math_clamp_ret / 2);
    local v251 = math_max_ret - v248 - math_max_ret2 - math.round(math_clamp_ret / 2);
    local math_max_ret3 = math.max(v250 + math_clamp_ret + math_max_ret2 + 20, v251);
    local math_round_ret2 = math.round((v250 + math_clamp_ret / 2 + math_max_ret2 + (math_max_ret3 - math_clamp_ret / 2)) / 2);
    local math_round_ret3 = math.round((math_clamp_ret + 52) / 2);
    local v252 = math.floor(v245 / 2) - math_round_ret3 - 4;
    local math_max_ret4 = math.max(math_clamp_ret + 12, v252);
    local math_min_ret2 = math.min(v245 * 0.34, math_max_ret * 0.36);
    local math_round_ret4 = math.round(math_min_ret2);
    local math_min_ret3 = math.min(math_max_ret4, math_clamp_ret + 18);
    local math_clamp_ret2 = math.clamp(math_round_ret4, math_min_ret3, math_max_ret4);
    local v253 = {
        ultimate = Vector2.new(math_round_ret, v250),
        basic = Vector2.new(math_round_ret - math_clamp_ret2, math_round_ret2),
        skill = Vector2.new(math_round_ret + math_clamp_ret2, math_round_ret2),
        passive = Vector2.new(math_round_ret, math_max_ret3)
    };

    for _, v in ipairs(v243) do
        local v254 = v253[v.key];
        local v255 = v.key == u239.state.selectedTrace;
        local v256;

        if v255 then
            v256 = PetMenuTheme.GOLD;
        else
            v256 = PetMenuTheme.LINE;
        end;

        drawLine(v247, math_round_ret, math_round_ret2, v254.X, v254.Y, v255 and 3 or 2, v256, v255 and 0.2 or 0.64, 4);
    end;

    local v257 = math_max_ret3 - math_clamp_ret / 2 - (v250 + math_clamp_ret / 2 + math_max_ret2) - 4;
    local math_max_ret5 = math.max(36, math_clamp_ret2 * 2 - math_clamp_ret - 14);
    local math_min_ret4 = math.min(v257, math_max_ret5);
    local math_floor_ret2 = math.floor(math_min_ret4);
    local math_clamp_ret3 = math.clamp(math_floor_ret2, 0, 152);

    if math_clamp_ret3 >= 40 then
        local v258 = PetMenuTheme.OrbitRing(v247, math_clamp_ret3, 5);
        v258.AnchorPoint = Vector2.new(0.5, 0.5);
        v258.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);
    end;

    local v259 = math.max(32, math_clamp_ret3) * 0.7 / 8;
    local v260 = math.floor(v259) * 8;
    local math_clamp_ret4 = math.clamp(v260, 24, 96);

    if v257 >= 28 then
        local v261 = PetMenuTheme.PetSprite(v247, petId, math_clamp_ret4, u239.animated, 6);
        v261.AnchorPoint = Vector2.new(0.5, 0.5);
        v261.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);

        if u239.transition == "pet" then
            PetMenuTheme.Pop(v261, 0.8);
        end;
    end;

    local v262 = math_clamp_ret >= 64 and 38 or 32;

    for _, v in ipairs(v243) do
        local v263 = v253[v.key];
        local v264 = v.key == u239.state.selectedTrace;
        local v265 = v.lv >= PetStats.MAX_TRACE_LEVEL;
        local data = u239.data;
        local v266;

        if v.lv < PetStats.MAX_TRACE_LEVEL and v242.traceCap > v.lv and (v.key == "passive" or (v.damage or hasSupportScaling(Pet, v))) then
            local v267 = PetMenuTheme.MaterialsOf(data);
            local v268 = PetStats.TraceSeedCost(v.lv);
            local v269 = PetStats.TraceCrestCost(v.lv);

            if v268 <= (v267.seeds[Pet.element] or 0) then
                v266 = v269 <= v267.crests;
            else
                v266 = false;
            end;
        else
            v266 = false;
        end;

        local v270;

        if v265 then
            v270 = PetMenuTheme.KEY_TINT_GOLD;
        elseif v264 then
            v270 = PetMenuTheme.KEY_TINT_ON;
        else
            v270 = PetMenuTheme.KEY_TINT;
        end;

        local TextButton = Instance.new("TextButton");
        TextButton.Name = "TraceNode_" .. v.key;
        TextButton.AutoButtonColor = false;
        TextButton.BackgroundTransparency = 1;
        TextButton.BorderSizePixel = 0;
        TextButton.Text = "";
        TextButton.Selectable = true;
        TextButton.AnchorPoint = Vector2.new(0.5, 0.5);
        TextButton.Position = UDim2.fromOffset(math.round(v263.X), (math.round(v263.Y)));
        TextButton.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
        TextButton.ZIndex = 7;
        TextButton.Parent = v247;
        PetMenuTheme.Chrome(TextButton, "ring", {
            tint = v270,
            active = v264,
            hoverFn = u239.hoverTick
        });
        local v271;

        if v.ability == nil then
            v271 = false;
        else
            v271 = BattleHudSprites.ABILITY[v.name] ~= nil;
        end;

        if v271 then
            local v272 = PetMenuTheme.AbilityIcon(TextButton, v.name, v262, 8);
            v272.AnchorPoint = Vector2.new(0.5, 0.5);
            v272.Position = UDim2.new(0.5, -2, 0.5, -2);
        else
            local v273 = PetMenuTheme.PetIcon(TextButton, Pet.element, v262, 8);

            if v273 then
                v273.AnchorPoint = Vector2.new(0.5, 0.5);
                v273.Position = UDim2.new(0.5, -2, 0.5, -2);
            end;
        end;

        if v266 then
            local v274 = PetMenuTheme.Solid(TextButton, "ReadySquare", PetMenuTheme.SCRIM_DEEP, 0, 10);
            v274.Size = UDim2.fromOffset(12, 12);
            v274.Position = UDim2.new(1, -14, 0, 0);
            local v275 = PetMenuTheme.Solid(v274, "Lime", PetMenuTheme.LIME, 0, 11);
            v275.Position = UDim2.fromOffset(2, 2);
            v275.Size = UDim2.fromOffset(8, 8);
        end;

        local v276 = v.key == "basic" and "Basic" or (v.key == "passive" and "Talent" or v.tag);
        local v277;

        if v.lv > v242.traceCap then
            v277 = string.format("%s Lv.%d", v276, v.lv);
        else
            v277 = string.format("%s %d/%d", v276, v.lv, v242.traceCap);
        end;

        local v278 = math_clamp_ret + 52;
        local math_round_ret5 = math.round(v263.X - v278 / 2);
        local math_max_ret6 = math.max(2, v245 - v278 - 2);
        local math_clamp_ret5 = math.clamp(math_round_ret5, 2, math_max_ret6);
        local math_round_ret6 = math.round(v263.Y + math_clamp_ret / 2 + 3);
        local v279;

        if v265 then
            v279 = PetMenuTheme.GOLD;
        elseif v264 then
            v279 = PetMenuTheme.WHITE;
        else
            v279 = PetMenuTheme.MUTED;
        end;

        local v280 = PetMenuTheme.Label(v247, "Lv_" .. v.key, v277, v279, math.max(11, text - 2), true, 8);
        v280.TextXAlignment = Enum.TextXAlignment.Center;
        v280.Position = UDim2.fromOffset(math_clamp_ret5, math_round_ret6);
        v280.Size = UDim2.fromOffset(v278, math_max_ret2);
        PetMenuTheme.TextShadow(v280);

        if v264 and u239.transition == "pick" then
            PetMenuTheme.Pop(TextButton, 0.88);
        end;

        TextButton.Activated:Connect(function() -- Line: 972
            -- upvalues: u239 (copy), v (copy), u244 (copy), PetMenuTheme (ref)
            if u239.state.selectedTrace == v.key and (not u244 or u239.state.traceDrawerOpen) then
                return;
            end;

            PetMenuTheme.PlayClick();
            u239.state.selectedTrace = v.key;
            u239.state.traceDrawerOpen = true;
            u239.setTransition("pick");
            u239.render();
        end);
    end;

    if v249 then
        local v281 = PetMenuTheme.Label(v247, "TapHint", "Tap any Trace node to view and upgrade", PetMenuTheme.MUTED, math.max(11, text - 2), false, 8);
        v281.TextXAlignment = Enum.TextXAlignment.Center;
        v281.Position = UDim2.fromOffset(8, p241 - 20);
        v281.Size = UDim2.fromOffset(math.max(40, v245 - 16), 18);

        return;
    end;

    if u244 and not u239.state.traceDrawerOpen then
        return;
    end;

    if u244 then
        if u239.state.traceDrawerOpen then
            if tier == "phoneLandscape" then
                local TextButton = Instance.new("TextButton");
                TextButton.Name = "TraceDrawerBackdrop";
                TextButton.AutoButtonColor = false;
                TextButton.BackgroundColor3 = PetMenuTheme.SKY_BOT;
                TextButton.BackgroundTransparency = 0.46;
                TextButton.BorderSizePixel = 0;
                TextButton.Text = "";
                TextButton.Selectable = false;
                TextButton.Size = UDim2.fromOffset(p240, p241);
                TextButton.ZIndex = 12;
                TextButton.Parent = p238;
                TextButton.Activated:Connect(function() -- Line: 1014
                    -- upvalues: PetMenuTheme (ref), u239 (copy)
                    PetMenuTheme.PlayClick();
                    u239.state.traceDrawerOpen = false;
                    u239.render();
                end);
                local math_round_ret5 = math.round(p240 * 0.64);
                local math_clamp_ret5 = math.clamp(math_round_ret5, 300, p240 - 16);
                local v282 = PetMenuTheme.Scrim(p238, "TraceDrawerSlide", 6, 0.1, 14);
                v282.Position = UDim2.fromOffset(p240 - math_clamp_ret5, 0);
                v282.Size = UDim2.fromOffset(math_clamp_ret5, p241);
                renderTraceDrawer(v282, math_clamp_ret5, u239, Pet, v242, v243, true);

                return;
            end;

            local v283 = PetMenuTheme.Scrim(p238, "TraceDrawerSheet", 6, 0.1, 14);
            v283.Size = UDim2.fromOffset(p240, p241);
            renderTraceDrawer(v283, p240, u239, Pet, v242, v243, true);
        end;

        return;
    end;

    local v284 = PetMenuTheme.Scrim(p238, "TraceDrawer", 6, 0.16, 8);
    v284.Position = UDim2.fromOffset(p240 - v246, 0);
    v284.Size = UDim2.fromOffset(v246, p241);
    renderTraceDrawer(v284, v246, u239, Pet, v242, v243, false);
end;

local function currentRankFor(p285, p286) -- Line: 1037
    -- upvalues: PetStats (copy)
    local v287 = p285.state.selectedRank or math.min(PetStats.MAX_RESONANCE, p286.resonance + 1);

    return math.clamp(v287, 1, PetStats.MAX_RESONANCE);
end;

local function renderResonanceDrawer(p288: userdata, p289: number, u290: any, p291: any, p292: table?, p293: any, p294: number, p295: boolean) -- Line: 1042
    -- upvalues: PetMenuTheme (copy), PetStats (copy), renderSlideTopBar (copy), makeFooter (copy), footerStrip (copy), makeDrawerScroller (copy), statCell (copy)
    local size = u290.size;
    local text = size.text;
    local head = size.head;
    local petId = u290.petId;
    local v296 = size.compact and 12 or 16;
    local v297 = v296 + PetMenuTheme.PANEL_SHADOW;
    local v298 = PetStats.ResonanceNodesFor(petId)[p294];
    local v299 = p294 <= p293.resonance;
    local v300 = p294 == p293.resonance + 1;
    local v301;

    if p292 then
        local v302 = tonumber(p292.copies) or 0;
        local math_floor_ret = math.floor(v302);
        v301 = math.max(0, math_floor_ret);
    else
        v301 = 0;
    end;

    local v303 = p293.resonance >= PetStats.MAX_RESONANCE;
    local u304 = "resonate_" .. tostring(petId);
    local v305 = not v303;

    if v305 then
        if v301 >= 1 then
            v305 = u290.isArmed(u304);
        else
            v305 = false;
        end;
    end;

    local v306 = not p295 and 0 or renderSlideTopBar(p288, p289, "< Nodes", "Resonance Rank", text, size.button, v296, u290.hoverTick, function() -- Line: 1069
        -- upvalues: PetMenuTheme (ref), u290 (copy)
        PetMenuTheme.PlayClick();
        u290.state.resDrawerOpen = false;
        u290.render();
    end);
    local v307, v308 = makeFooter(p288, "ResFooter", size.button, v296, v297);

    if v303 then
        footerStrip(v307, "MaxResStrip", "Max Resonance (R6)", PetMenuTheme.GOLD, PetMenuTheme.KEY_TINT_GOLD, text, v296, v297, size.button);
    elseif v301 >= 1 then
        local v309;

        if v305 then
            v309 = string.format("Tap Again: Use 1 %s Copy", p291.name);
        else
            v309 = string.format("Resonate to R%d", p293.resonance + 1);
        end;

        local v310 = PetMenuTheme.Button(v307, "ResonateBtn", v309, v305 and "danger" or "go", math.max(12, text - 1), u290.hoverTick, 6);
        v310.Position = UDim2.fromOffset(v296, 8);
        v310.Size = UDim2.new(1, -(v296 + v297), 0, size.button);
        v310.Activated:Connect(function() -- Line: 1096
            -- upvalues: PetMenuTheme (ref), u290 (copy), u304 (copy), petId (copy)
            PetMenuTheme.PlayClick();

            if u290.confirmTap(u304) then
                u290.send("MenuResonate", petId);

                return;
            end;

            u290.render();
        end);
    else
        footerStrip(v307, "NeedCopyStrip", "Need 1 Spare Copy to Resonate", PetMenuTheme.MUTED, PetMenuTheme.SLOT_TINT, math.max(12, text - 1), v296, v297, size.button);
    end;

    local math_max_ret = math.max(120, p289 - v296 * 2 - 6);
    local v311 = makeDrawerScroller(p288, "ResScroll", v306, v308 + 1, v296, 8);
    local v312 = 1;
    local v313 = PetMenuTheme.Blank(v311, "RankTitleWrap", 8);
    v313.LayoutOrder = v312;
    local v314 = v312 + 1;
    v313.Size = UDim2.new(1, 0, 0, 0);
    v313.AutomaticSize = Enum.AutomaticSize.Y;
    local v315;

    if v299 then
        v315 = PetMenuTheme.GOLD;
    else
        v315 = PetMenuTheme.WHITE;
    end;

    local v316 = PetMenuTheme.Wrapped(v313, "RankTitle", v298.title, v315, head + 1, true, 9);
    v316.Size = UDim2.new(1, -3, 0, 0);
    v316.AutomaticSize = Enum.AutomaticSize.Y;
    PetMenuTheme.TextShadow(v316);
    local v317 = PetMenuTheme.Blank(v311, "StateRow", 8);
    v317.LayoutOrder = v314;
    local v318 = v314 + 1;
    v317.Size = UDim2.new(1, 0, 0, 30);
    local v319;

    if v299 then
        v319 = PetMenuTheme.GOLD;
    elseif v300 then
        v319 = PetMenuTheme.LIME;
    else
        v319 = PetMenuTheme.MUTED;
    end;

    local v320 = v299 and "Unlocked · Active in Battle" or (v300 and "Next Resonance Rank" or string.format("Locked · Unlocks after R%d", p294 - 1));
    local v321;

    if v299 then
        v321 = PetMenuTheme.KEY_TINT_GOLD;
    else
        v321 = PetMenuTheme.SLOT_TINT;
    end;

    local v322 = PetMenuTheme.Slot(v317, "StatePill", v321, 8);
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_max_ret2 = math.max(160, #v320 * 7 + 32);
    v322.Size = UDim2_fromOffset(math.min(math_max_ret, math_max_ret2), 30);
    v322.Position = UDim2.fromOffset(0, 0);
    local v323 = PetMenuTheme.Label(v322, "Text", v320, v319, math.max(11, text - 2), true, 9);
    v323.TextXAlignment = Enum.TextXAlignment.Center;
    v323.Position = UDim2.fromOffset(8, 0);
    v323.Size = UDim2.new(1, -16, 1, 0);
    local v324 = PetMenuTheme.Wrapped(v311, "EffectDesc", v298.desc, PetMenuTheme.TEXT, text, false, 9);
    v324.LayoutOrder = v318;
    v324.Size = UDim2.new(1, 0, 0, 0);
    v324.AutomaticSize = Enum.AutomaticSize.Y;
    local v325 = v318 + 1;
    local v326 = PetMenuTheme.Solid(v311, "Div_" .. v325, PetMenuTheme.LINE, 0.78, 7);
    v326.LayoutOrder = v325;
    v326.Size = UDim2.new(1, 0, 0, 1);
    local v327 = v325 + 1;
    local math_max_ret3 = math.max(30, text + 14);
    local v328 = PetMenuTheme.Blank(v311, "ResSummary", 8);
    v328.LayoutOrder = v327;
    local v329 = v327 + 1;
    v328.Size = UDim2.new(1, 0, 0, math_max_ret3 * 2 + 4);
    statCell(v328, "ResProgress", "Resonance", string.format("%d / %d", p293.resonance, PetStats.MAX_RESONANCE), nil, 0, math_max_ret, math_max_ret3, text, v303);
    statCell(v328, "SpareCopies", "Spare copies", tostring(v301), v301 >= 1 and not v303 and "Ready" or nil, math_max_ret3 + 4, math_max_ret, math_max_ret3, text, false);
    local v330;

    if v303 then
        local string_format_ret = string.format("Resonance R6 (max): %s is fully resonated.", p291.name);
        local GOLD = PetMenuTheme.GOLD;
        local math_max_ret4 = math.max(12, text - 1);
        local v331 = PetMenuTheme.Wrapped(v311, "MaxDesc", string_format_ret, GOLD, math_max_ret4, false, 9);
        v331.LayoutOrder = v329;
        v331.Size = UDim2.new(1, 0, 0, 0);
        v331.AutomaticSize = Enum.AutomaticSize.Y;
        v330 = v329 + 1;
    else
        local string_format_ret = string.format("Uses 1 spare %s copy from your Pet Roster to reach R%d.", p291.name, p293.resonance + 1);
        local TEXT = PetMenuTheme.TEXT;
        local math_max_ret4 = math.max(11, text - 1);
        local v332 = PetMenuTheme.Wrapped(v311, "HowResonate", string_format_ret, TEXT, math_max_ret4, false, 9);
        v332.LayoutOrder = v329;
        v332.Size = UDim2.new(1, 0, 0, 0);
        v332.AutomaticSize = Enum.AutomaticSize.Y;
        v330 = v329 + 1;

        if v301 < 1 then
            local string_format_ret2 = string.format("No spare %s copies yet. Duplicate pulls add Resonance copies directly to your Pet Roster.", p291.name);
            local MUTED = PetMenuTheme.MUTED;
            local math_max_ret5 = math.max(11, text - 1);
            local v333 = PetMenuTheme.Wrapped(v311, "NoSpare", string_format_ret2, MUTED, math_max_ret5, false, 9);
            v333.LayoutOrder = v330;
            v333.Size = UDim2.new(1, 0, 0, 0);
            v333.AutomaticSize = Enum.AutomaticSize.Y;
            v330 = v330 + 1;
        elseif v305 then
            local SHORT = PetMenuTheme.SHORT;
            local math_max_ret5 = math.max(11, text - 1);
            local v334 = PetMenuTheme.Wrapped(v311, "ArmWarn", "Consumes 1 duplicate copy permanently.", SHORT, math_max_ret5, true, 9);
            v334.LayoutOrder = v330;
            v334.Size = UDim2.new(1, 0, 0, 0);
            v334.AutomaticSize = Enum.AutomaticSize.Y;
            v330 = v330 + 1;
        end;
    end;

    local v335 = PetMenuTheme.Solid(v311, "Div_" .. v330, PetMenuTheme.LINE, 0.78, 7);
    v335.LayoutOrder = v330;
    v335.Size = UDim2.new(1, 0, 0, 1);
    local v336;

    if p292 == nil then
        v336 = false;
    else
        v336 = p292.starter == true;
    end;

    local MUTED = PetMenuTheme.MUTED;
    local math_max_ret4 = math.max(10, text - 2);
    local v337 = PetMenuTheme.Wrapped(v311, "RosterNote", v336 and "Account-Bound Starter Pet: permanently tied to your account to keep Resonance fair. Battle Pets live in your Pet Roster, separate from regular inventory." or "Battle Pets live in your Pet Roster (never regular inventory). Offer them from a trade window with the Battle Pet button.", MUTED, math_max_ret4, false, 9);
    v337.LayoutOrder = v330 + 1;
    v337.Size = UDim2.new(1, 0, 0, 0);
    v337.AutomaticSize = Enum.AutomaticSize.Y;
end;

function v1.RenderResonance(p338: userdata, u339: any, p340: number, p341: number) -- Line: 1224
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), PetStats (copy), drawLine (copy), renderResonanceDrawer (copy)
    local size = u339.size;
    local tier = size.tier;
    local text = size.text;
    local head = size.head;
    local petId = u339.petId;
    local Pet = PetBattleConfig.GetPet(petId);

    if not Pet then
        return;
    end;

    local v342 = PetMenuTheme.RosterEntryOf(u339.data, petId);
    local v343 = PetMenuTheme.StatsOf(u339.data, petId);
    local v344 = u339.state.selectedRank or math.min(PetStats.MAX_RESONANCE, v343.resonance + 1);
    local math_clamp_ret = math.clamp(v344, 1, PetStats.MAX_RESONANCE);
    local v345 = tier == "phoneLandscape" and true or tier == "phonePortrait";
    local v346, v347;

    if v345 then
        v346 = p340;
        v347 = 0;
    else
        if tier == "desktop" then
            local math_round_ret = math.round(p340 * 0.4);
            v347 = math.clamp(math_round_ret, 340, 424);
        else
            local math_round_ret = math.round(p340 * 0.44);
            v347 = math.clamp(math_round_ret, 296, 344);
        end;

        v346 = math.max(220, p340 - v347 - 12);
    end;

    local v348 = PetMenuTheme.Blank(p338, "ResStage", 5);
    v348.Size = UDim2.fromOffset(v346, p341);
    local math_max_ret = math.max(200, p341 - (v345 and not u339.state.resDrawerOpen and 22 or 0));
    local math_max_ret2 = math.max(16, text + 2);
    local math_min_ret = math.min((v346 - 60) / 4.6, (math_max_ret - 56) / 4.1);
    local math_floor_ret = math.floor(math_min_ret);
    local math_clamp_ret2 = math.clamp(math_floor_ret, 52, tier == "desktop" and 66 or 60);
    local math_round_ret = math.round(v346 / 2);
    local math_round_ret2 = math.round((math_max_ret - math_max_ret2) / 2);
    local math_round_ret3 = math.round((math_clamp_ret2 + 30) / 2);
    local v349 = math.floor(v346 / 2) - math_round_ret3 - 4;
    local math_max_ret3 = math.max(math_clamp_ret2 + 12, v349);
    local v350 = math.floor((math_max_ret - math_max_ret2) / 2) - math.ceil(math_clamp_ret2 / 2) - 10;
    local math_max_ret4 = math.max(math_clamp_ret2 + 8, v350);
    local math_round_ret4 = math.round(math_clamp_ret2 * 1.45);
    local math_round_ret5 = math.round(v346 * 0.36);
    local math_max_ret5 = math.max(math_round_ret4, math_round_ret5);
    local math_min_ret2 = math.min(math_max_ret3, math_max_ret5);
    local math_round_ret6 = math.round(math_clamp_ret2 * 1.32);
    local math_round_ret7 = math.round(math_max_ret * 0.37);
    local math_max_ret6 = math.max(math_round_ret6, math_round_ret7);
    local math_min_ret3 = math.min(math_max_ret4, math_max_ret6);
    local v351 = {
        Vector2.new(math_min_ret2 * -0.76, math_min_ret3 * -0.94),
        Vector2.new(math_min_ret2 * -1, 0),
        Vector2.new(math_min_ret2 * -0.68, math_min_ret3 * 0.94),
        Vector2.new(math_min_ret2 * 0.68, math_min_ret3 * 0.94),
        Vector2.new(math_min_ret2 * 1, 0),
        Vector2.new(math_min_ret2 * 0.76, math_min_ret3 * -0.94)
    };
    local v352 = {};

    for i = 1, PetStats.MAX_RESONANCE do
        local v353 = v351[i];
        v352[i] = Vector2.new(math.round(math_round_ret + v353.X), (math.round(math_round_ret2 + v353.Y)));
        local _ = i;
    end;

    for i = 1, PetStats.MAX_RESONANCE - 1 do
        local v354 = v352[i];
        local v355 = v352[i + 1];
        local v356 = v343.resonance >= i + 1;
        local v357;

        if v356 then
            v357 = PetMenuTheme.GOLD;
        else
            v357 = PetMenuTheme.LINE;
        end;

        drawLine(v348, v354.X, v354.Y, v355.X, v355.Y, v356 and 3 or 2, v357, v356 and 0.16 or 0.64, 4);
        local _ = i;
    end;

    local v358 = math.min(math_min_ret2 * 1.45, math_min_ret3 * 1.45) - math_clamp_ret2 * 0.45;
    local math_floor_ret2 = math.floor(v358);
    local math_clamp_ret3 = math.clamp(math_floor_ret2, 76, 176);
    local v359 = PetMenuTheme.OrbitRing(v348, math_clamp_ret3, 5);
    v359.AnchorPoint = Vector2.new(0.5, 0.5);
    v359.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);
    local v360 = math.floor(math_clamp_ret3 * 0.64 / 16) * 16;
    local math_clamp_ret4 = math.clamp(v360, 48, 96);
    local v361 = PetMenuTheme.PetSprite(v348, petId, math_clamp_ret4, u339.animated, 6);
    v361.AnchorPoint = Vector2.new(0.5, 0.5);
    v361.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);

    if u339.transition == "pet" then
        PetMenuTheme.Pop(v361, 0.8);
    end;

    local v362 = PetStats.ResonanceNodesFor(petId);

    for i, v in ipairs(v362) do
        local v363 = v352[i];
        local v364 = v343.resonance >= v.rank;
        local v365 = v.rank == v343.resonance + 1;
        local v366 = v.rank == math_clamp_ret;
        local v367;

        if v364 then
            v367 = PetMenuTheme.KEY_TINT_GOLD;
        elseif v366 then
            v367 = PetMenuTheme.KEY_TINT_ON;
        else
            v367 = PetMenuTheme.SLOT_TINT;
        end;

        local TextButton = Instance.new("TextButton");
        TextButton.Name = "ResNode_R" .. tostring(v.rank);
        TextButton.AutoButtonColor = false;
        TextButton.BackgroundTransparency = 1;
        TextButton.BorderSizePixel = 0;
        TextButton.Text = "";
        TextButton.Selectable = true;
        TextButton.AnchorPoint = Vector2.new(0.5, 0.5);
        TextButton.Position = UDim2.fromOffset(v363.X, v363.Y);
        TextButton.Size = UDim2.fromOffset(math_clamp_ret2, math_clamp_ret2);
        TextButton.ZIndex = 7;
        TextButton.Parent = v348;
        PetMenuTheme.Chrome(TextButton, "ring", {
            tint = v367,
            active = v366,
            hoverFn = u339.hoverTick
        });
        local Label = PetMenuTheme.Label;
        local v368 = "R" .. tostring(v.rank);
        local v369;

        if v364 then
            v369 = PetMenuTheme.GOLD;
        else
            v369 = PetMenuTheme.WHITE;
        end;

        local v370 = Label(TextButton, "Rank", v368, v369, math.max(15, head), true, 8);
        v370.TextXAlignment = Enum.TextXAlignment.Center;
        v370.Position = UDim2.fromOffset(-2, -2);
        v370.Size = UDim2.fromScale(1, 1);
        PetMenuTheme.TextShadow(v370);

        if not v364 then
            local v371 = PetMenuTheme.V3Icon(TextButton, "lock", 16, 10);
            v371.Name = "LockMark";
            v371.AnchorPoint = Vector2.new(1, 1);
            v371.Position = UDim2.new(1, -2, 1, -2);
        end;

        local v372;

        if v364 then
            v372 = PetMenuTheme.GOLD;
        elseif v365 then
            v372 = PetMenuTheme.LIME;
        else
            v372 = PetMenuTheme.MUTED;
        end;

        local v373 = math_clamp_ret2 + 30;
        local math_round_ret8 = math.round(v363.X - v373 / 2);
        local math_max_ret7 = math.max(2, v346 - v373 - 2);
        local math_clamp_ret5 = math.clamp(math_round_ret8, 2, math_max_ret7);
        local math_round_ret9 = math.round(v363.Y + math_clamp_ret2 / 2 + 2);
        local v374 = PetMenuTheme.Label(v348, "State_" .. i, v364 and "Unlocked" or (v365 and "Next" or "Locked"), v372, math.max(10, text - 2), true, 8);
        v374.TextXAlignment = Enum.TextXAlignment.Center;
        v374.Position = UDim2.fromOffset(math_clamp_ret5, math_round_ret9);
        v374.Size = UDim2.fromOffset(v373, math_max_ret2);
        PetMenuTheme.TextShadow(v374);

        if v366 and u339.transition == "pick" then
            PetMenuTheme.Pop(TextButton, 0.88);
        end;

        TextButton.Activated:Connect(function() -- Line: 1379
            -- upvalues: PetMenuTheme (ref), u339 (copy), v (copy)
            PetMenuTheme.PlayClick();
            u339.state.selectedRank = v.rank;
            u339.state.resDrawerOpen = true;
            u339.setTransition("pick");
            u339.render();
        end);
    end;

    if v345 and not u339.state.resDrawerOpen then
        local v375 = PetMenuTheme.Label(v348, "TapHint", "Tap any Resonance rank (R1-R6) to inspect", PetMenuTheme.MUTED, math.max(11, text - 2), false, 8);
        v375.TextXAlignment = Enum.TextXAlignment.Center;
        v375.Position = UDim2.fromOffset(8, p341 - 20);
        v375.Size = UDim2.fromOffset(math.max(40, v346 - 16), 18);

        return;
    end;

    if v345 then
        if u339.state.resDrawerOpen then
            if tier == "phoneLandscape" then
                local TextButton = Instance.new("TextButton");
                TextButton.Name = "ResDrawerBackdrop";
                TextButton.AutoButtonColor = false;
                TextButton.BackgroundColor3 = PetMenuTheme.SKY_BOT;
                TextButton.BackgroundTransparency = 0.46;
                TextButton.BorderSizePixel = 0;
                TextButton.Text = "";
                TextButton.Selectable = false;
                TextButton.Size = UDim2.fromOffset(p340, p341);
                TextButton.ZIndex = 12;
                TextButton.Parent = p338;
                TextButton.Activated:Connect(function() -- Line: 1416
                    -- upvalues: PetMenuTheme (ref), u339 (copy)
                    PetMenuTheme.PlayClick();
                    u339.state.resDrawerOpen = false;
                    u339.render();
                end);
                local math_round_ret8 = math.round(p340 * 0.62);
                local math_clamp_ret5 = math.clamp(math_round_ret8, 296, p340 - 16);
                local v376 = PetMenuTheme.Scrim(p338, "ResDrawerSlide", 6, 0.1, 14);
                v376.Position = UDim2.fromOffset(p340 - math_clamp_ret5, 0);
                v376.Size = UDim2.fromOffset(math_clamp_ret5, p341);
                renderResonanceDrawer(v376, math_clamp_ret5, u339, Pet, v342, v343, math_clamp_ret, true);

                return;
            end;

            local v377 = PetMenuTheme.Scrim(p338, "ResDrawerSheet", 6, 0.1, 14);
            v377.Size = UDim2.fromOffset(p340, p341);
            renderResonanceDrawer(v377, p340, u339, Pet, v342, v343, math_clamp_ret, true);
        end;

        return;
    end;

    local v378 = PetMenuTheme.Scrim(p338, "ResDrawer", 6, 0.16, 8);
    v378.Position = UDim2.fromOffset(p340 - v347, 0);
    v378.Size = UDim2.fromOffset(v347, p341);
    renderResonanceDrawer(v378, v347, u339, Pet, v342, v343, math_clamp_ret, false);
end;

return v1;