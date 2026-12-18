-- Decompiled with Potassium's decompiler.

local Zombie = require(script.Parent.Zombie);
local BowLevels = require(script.Parent.BowLevels);
local u1 = {
    ITEM = 5480,
    PUNCH_WHITE = 80,
    PUNCH_GOLD = 81,
    STAGE_1 = 0.5,
    STAGE_2 = 1,
    STAGE_3 = 1.5,
    GOLD_TIME = 1,
    SERVER_SLACK = 0.15,
    MAX_HOLD = 10,
    FLY_TIME = 0.2,
    ATTRIBUTE = "RaymanChargeAt",
    REMOTE = "RaymanCharge",
    BOW = 17034,
    BOW_ARROW = 105,
    BOW_FULL = 106,
    BOW_FULL_TIME = 1.5,
    BOW_STAGE_HITS = {
        [2] = 1,
        [3] = 2
    }
};

function u1.BowBonusHits(p2: number, p3: userdata?) -- Line: 40
    -- upvalues: u1 (copy), BowLevels (copy)
    return not (p3 and u1.WornBow(p3)) and (u1.BOW_STAGE_HITS[p2] or 0) or BowLevels.StageBonus(p3, p2);
end;

function u1.BowOneHit(p4: number, p5: userdata?) -- Line: 47
    -- upvalues: u1 (copy), BowLevels (copy)
    local v6;

    if p5 == nil then
        v6 = false;
    else
        v6 = u1.WornBow(p5) and BowLevels.IsFullDrawOneHit(p5, p4);
    end;

    return v6;
end;

function u1.BowResonanceSplash(p7: number, p8: userdata?) -- Line: 51
    -- upvalues: u1 (copy), BowLevels (copy)
    local v9;

    if p8 == nil then
        v9 = false;
    else
        v9 = u1.Resonant(p8) and BowLevels.HasResonanceSplash(p8, p7);
    end;

    return v9;
end;

u1.AIM_ATTRIBUTE = "BowAimCell";

function u1.IsItem(p10) -- Line: 57
    -- upvalues: u1 (copy), BowLevels (copy)
    return p10 == u1.ITEM and true or BowLevels.IsBow(p10);
end;

function u1.Worn(p11: userdata?) -- Line: 61
    -- upvalues: u1 (copy), Zombie (copy)
    local v12;

    if p11 == nil then
        v12 = false;
    else
        v12 = u1.IsItem(Zombie.Worn(p11, "HandId"));
    end;

    return v12;
end;

function u1.WornBow(p13: userdata?) -- Line: 65
    -- upvalues: BowLevels (copy), Zombie (copy)
    local v14;

    if p13 == nil then
        v14 = false;
    else
        v14 = BowLevels.IsBow(Zombie.Worn(p13, "HandId"));
    end;

    return v14;
end;

u1.RESONANCE_ATTRIBUTE = "BowResonanceUntil";
u1.RESONANCE_CHARGE = 0.6;

function u1.Resonant(p15: userdata?) -- Line: 74
    -- upvalues: u1 (copy)
    if not (p15 and u1.WornBow(p15)) then
        return false;
    end;

    local Attribute = p15:GetAttribute(u1.RESONANCE_ATTRIBUTE);
    local v16;

    if typeof(Attribute) == "number" then
        v16 = workspace:GetServerTimeNow() < Attribute;
    else
        v16 = false;
    end;

    return v16;
end;

function u1.ChargeScale(p17: userdata?) -- Line: 82
    -- upvalues: u1 (copy), BowLevels (copy)
    local v18 = not u1.WornBow(p17) and 1 or BowLevels.ChargeMult(p17);

    if u1.Resonant(p17) then
        v18 = v18 * u1.RESONANCE_CHARGE;
    end;

    return v18;
end;

function u1.GoldTime(p19: userdata?) -- Line: 89
    -- upvalues: u1 (copy)
    if u1.WornBow(p19) then
        return u1.BOW_FULL_TIME * u1.ChargeScale(p19);
    end;

    return u1.GOLD_TIME;
end;

function u1.GoldEffect(p20: userdata?) -- Line: 95
    -- upvalues: u1 (copy)
    if u1.WornBow(p20) then
        return u1.BOW_FULL;
    end;

    return u1.PUNCH_GOLD;
end;

function u1.Stage(p21: number, p22: number, p23: number?) -- Line: 101
    -- upvalues: u1 (copy)
    local v24 = (p22 - p21) / (p23 or 1);

    return u1.STAGE_3 <= v24 and 3 or (u1.STAGE_2 <= v24 and 2 or (u1.STAGE_1 <= v24 and 1 or 0));
end;

return u1;