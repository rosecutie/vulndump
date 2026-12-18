-- Decompiled with Potassium's decompiler.

local Vars = require(script.Parent.Vars);
local u1 = {};
local u2 = {
    HAT = "Hat",
    SHIRT = "Shirt",
    PANTS = "Pants",
    FEET = "Feet",
    SHOES = "Feet",
    FACEITEM = "FaceItem",
    FACE = "FaceItem",
    HAND = "Hand",
    BACK = "Back",
    HAIR = "Hair",
    CHEST = "Chest",
    CHESTITEM = "Chest",
    ANCES = "Ances"
};

local function compareFloat(p3: number, p4: number, p5: string?) -- Line: 25
    if p5 == "Less" then
        return p3 < p4;
    end;

    if p5 == "LessOrEqual" then
        return p3 <= p4;
    end;

    if p5 == "Greater" then
        return p4 < p3;
    end;

    if p5 == "GreaterOrEqual" then
        return p4 <= p3;
    end;

    if p5 == "NotEqual" then
        return math.abs(p3 - p4) > 0.00001;
    end;

    return math.abs(p3 - p4) <= 0.00001;
end;

local function matchesAction(p6: any, p7: string) -- Line: 35
    return p7 == p6.action and true or (p7 == "PUNCH" and p6.punching and true or (p7 == "BUILD" and p6.building and true or (p7 == "SLEEP" and p6.sleeping and true or (p7 == "DIE" and p6.dead and true or (p7 == "DANCE" and p6.dancing and true or false)))));
end;

local function evalSingle(p8: any, p9: any, p10: table, p11: table?, p12: table?) -- Line: 45
    -- upvalues: u1 (copy), Vars (copy), u2 (copy)
    local t = p8.t;

    if t == "SubCondition" then
        return u1.Eval(p8.sub, p9, p10, p11, p12);
    end;

    if t == "IsVariableBool" then
        local Bool = Vars.GetBool(p8.n or "", p9, p10);
        local v13 = p8.v == true and true or p8.v == "true";

        if p8.op == "NotEqual" then
            return Bool ~= v13;
        end;

        return Bool == v13;
    end;

    if t == "IsVariableFloat" then
        local Float = Vars.GetFloat(p8.n or "", p9, p10);

        if p8.abs then
            Float = math.abs(Float);
        end;

        local v14;

        if type(p8.v) == "number" then
            v14 = p8.v;
        else
            v14 = tonumber(p8.v) or 0;
        end;

        local op = p8.op;

        if op == "Less" then
            return Float < v14;
        end;

        if op == "LessOrEqual" then
            return Float <= v14;
        end;

        if op == "Greater" then
            return v14 < Float;
        end;

        if op == "GreaterOrEqual" then
            return v14 <= Float;
        end;

        if op == "NotEqual" then
            return math.abs(Float - v14) > 0.00001;
        end;

        return math.abs(Float - v14) <= 0.00001;
    end;

    if t == "IsAction" then
        local v15 = tostring(p8.v or "");
        local v16 = v15 == p9.action and true or (v15 == "PUNCH" and p9.punching and true or (v15 == "BUILD" and p9.building and true or (v15 == "SLEEP" and p9.sleeping and true or (v15 == "DIE" and p9.dead and true or (v15 == "DANCE" and p9.dancing and true or false)))));

        if p8.op == "NotEqual" then
            return not v16;
        end;

        return v16;
    end;

    if t == "IsZombified" then
        return (p8.v == true and true or p8.v == "true") == p9.zombie;
    end;

    if t == "IsFacingLeft" then
        return (p8.v == true and true or p8.v == "true") == (p9.facing < 0);
    end;

    if t == "IsSitting" then
        return (p8.v == true and true or p8.v == "true") == p9.sitting;
    end;

    if t == "IsSleepingOnaBed" then
        return (p8.v == true and true or p8.v == "true") == p9.sleeping;
    end;

    if t == "IsDancing" then
        return (p8.v == true and true or p8.v == "true") == p9.dancing;
    end;

    if t == "IsHoldingJumpKey" then
        return (p8.v == true and true or p8.v == "true") == p9.holdingJump;
    end;

    if t == "IsDarkTile" then
        return (p8.v == true and true or p8.v == "true") == false;
    end;

    if t == "IsTrnsformed" or t == "IsItemTransformed" then
        return (p8.v == true and true or p8.v == "true") == (p9.transformed == true);
    end;

    if t == "IsRenderMod" then
        local v17 = tostring(p8.v or "");

        if v17 == "RENDER_MOD_PORTRAIT" then
            return p9.headOnly;
        end;

        if v17 == "RENDER_MOD_MANNEQUIN" then
            return p9.isMannequin == true;
        end;

        return false;
    end;

    if t ~= "IsWearing" then
        if t == "CompareCustomVariable" then
            local v18 = p10[p8.n or ""];
            local v = p8.v;
            local op = p8.op;

            if type(v18) ~= "number" or type(v) ~= "number" then
                local v19 = v18 == v;

                if op == "NotEqual" then
                    return not v19;
                end;

                return v19;
            end;

            if op == "Less" then
                return v18 < v;
            end;

            if op == "LessOrEqual" then
                return v18 <= v;
            end;

            if op == "Greater" then
                return v < v18;
            end;

            if op == "GreaterOrEqual" then
                return v <= v18;
            end;

            if op == "NotEqual" then
                return math.abs(v18 - v) > 0.00001;
            end;

            return math.abs(v18 - v) <= 0.00001;
        end;

        if t == "IsAnimationFinished" then
            local v20 = tostring(p8.v or (p8.n or ""));
            local v21;

            if p11 then
                v21 = p11[v20] == true;
            else
                v21 = false;
            end;

            if p8.op == "NotEqual" then
                return not v21;
            end;

            return v21;
        end;

        if t == "IsState" then
            local v22 = tostring(p8.v or "");

            if not p12 then
                return false;
            end;

            local string_find_ret = string.find(v22, ".", 1, true);

            if string_find_ret then
                local string_sub_ret = string.sub(v22, 1, string_find_ret - 1);

                return string.sub(v22, string_find_ret + 1) == p12[string_sub_ret];
            end;

            for _, v in pairs(p12) do
                if v == v22 then
                    return true;
                end;
            end;

            return false;
        end;

        if t == "CheckRandomRangeNumber" and (type(p8.EndNumber) == "number" and p8.EndNumber >= 1) then
            local v23 = math.random(0, math.floor(p8.EndNumber) - 1) == (type(p8.v) ~= "number" and 0 or p8.v);

            if p8.op == "NotEqual" then
                return not v23;
            end;

            return v23;
        end;

        if t ~= "CheckRandomRangeNumber" then
            if t ~= "ItemHasTag" then
                return false;
            end;

            local __tags = p10.__tags;

            if type(__tags) ~= "table" then
                return false;
            end;

            local v24 = __tags[tostring(p8.v or "")] == true;

            if p8.op == "NotEqual" then
                return not v24;
            end;

            return v24;
        end;

        local v25 = type(p8.min) ~= "number" and 0 or p8.min;
        local v26 = type(p8.max) ~= "number" and 100 or p8.max;
        local v27 = type(p8.v) ~= "number" and 0 or p8.v;
        local v28 = v25 + math.random() * (v26 - v25);
        local v29 = p8.op or "Less";

        if v29 == "Less" then
            return v28 < v27;
        end;

        if v29 == "LessOrEqual" then
            return v28 <= v27;
        end;

        if v29 == "Greater" then
            return v27 < v28;
        end;

        if v29 == "GreaterOrEqual" then
            return v27 <= v28;
        end;

        if v29 == "NotEqual" then
            return math.abs(v28 - v27) > 0.00001;
        end;

        return math.abs(v28 - v27) <= 0.00001;
    end;

    local v30 = u2[string.upper((tostring(p8.slot or "")))];
    local v31 = tonumber(p8.v);
    local v32 = false;

    if v31 then
        if v30 then
            v32 = (p9.slots[v30] or 0) == v31;
        else
            for _, v in pairs(p9.slots) do
                if v == v31 then
                    v32 = true;
                    break;
                end;
            end;
        end;
    end;

    if p8.op == "NotEqual" then
        return not v32;
    end;

    return v32;
end;

function u1.Eval(p33: any, p34: any, p35: table, p36: table?, p37: table?) -- Line: 169
    -- upvalues: evalSingle (copy)
    if not (p33 and p33.list) then
        return true;
    end;

    local list = p33.list;
    local v38 = #list;

    if v38 == 0 then
        return true;
    end;

    if p33.mode == "and" then
        for i = 1, v38 do
            if not evalSingle(list[i], p34, p35, p36, p37) then
                return false;
            end;

            local _ = i;
        end;

        return true;
    end;

    for i = 1, v38 do
        if evalSingle(list[i], p34, p35, p36, p37) then
            return true;
        end;

        local _ = i;
    end;

    return false;
end;

return u1;