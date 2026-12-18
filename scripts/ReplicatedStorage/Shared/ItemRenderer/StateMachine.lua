-- Decompiled with Potassium's decompiler.

local Conditions = require(script.Parent.Conditions);
require(script.Parent.Vars);
local v1 = {};

local function pipeContains(p2: string, p3: string) -- Line: 14
    if p2 == "" or p2 == p3 then
        return true;
    end;

    for i in string.gmatch(p2, "[^|]+") do
        if i == p3 then
            return true;
        end;
    end;

    return false;
end;

function v1.New(p4: table?, p5: number) -- Line: 22
    local v6 = {};
    local v7 = {};

    if p4 then
        for _, v in ipairs(p4) do
            local name = v.name;
            v6[name] = not (v.states and v.states[1]) and "Idle" or v.states[1];
            v7[name] = p5;
        end;
    end;

    return {
        current = v6,
        changedAt = v7
    };
end;

function v1.Update(p8: table, p9: table?, p10: any, p11: table, p12: table) -- Line: 36
    -- upvalues: Conditions (copy)
    if not p9 then
        return;
    end;

    for _, v in ipairs(p9) do
        local name = v.name;
        local v13 = p8.current[name];
        local tr = v.tr;

        if tr then
            for _, v2 in ipairs(tr) do
                if v2.to ~= v13 then
                    local v14 = v2.from or "";
                    local v15, v16;

                    if v14 == "" or v14 == v13 then
                        v15 = v2;
                        v16 = true;
                    else
                        v15 = v2;
                        v16 = false;

                        for i in string.gmatch(v14, "[^|]+") do
                            if i == v13 then
                                v16 = true;
                                break;
                            end;
                        end;
                    end;

                    if v16 and Conditions.Eval(v15.cond, p10, p11, p12, p8.current) then
                        p8.current[name] = v15.to;
                        p8.changedAt[name] = p10.now;
                    end;
                end;
            end;
        end;
    end;
end;

function v1.Matches(p17: table, p18: string?) -- Line: 61
    if not p18 or p18 == "" then
        return true;
    end;

    local current = p17.current;

    for i in string.gmatch(p18, "[^|]+") do
        local string_find_ret = string.find(i, ".", 1, true);

        if string_find_ret then
            local string_sub_ret = string.sub(i, 1, string_find_ret - 1);

            if string.sub(i, string_find_ret + 1) == current[string_sub_ret] then
                return true;
            end;
        else
            local v19 = i;

            for _, v in pairs(current) do
                if v == v19 then
                    return true;
                end;
            end;
        end;
    end;

    return false;
end;

function v1.MatchesAction(p20: any, p21: string?) -- Line: 79
    if not p21 or p21 == "" then
        return true;
    end;

    for i in string.gmatch(p21, "[^|]+") do
        if i == p20.action then
            return true;
        end;

        if i == "PUNCH" and p20.punching then
            return true;
        end;

        if i == "BUILD" and p20.building then
            return true;
        end;

        if i == "SLEEP" and p20.sleeping then
            return true;
        end;

        if i == "DIE" and p20.dead then
            return true;
        end;

        if i == "DANCE" and p20.dancing then
            return true;
        end;
    end;

    return false;
end;

return v1;