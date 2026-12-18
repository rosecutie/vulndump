-- Decompiled with Potassium's decompiler.

local u2 = {
    STEP = 0.016666666666666666,
    MAX_STEPS = 4800,
    MAX_TOGGLES = 4000,
    SNAP = 0.55,

    new = function(p1: table) -- Line: 39, Name: new
        local seed = p1.seed;

        return {
            step = 0,
            tension = 0.45,
            velocity = 0,
            zone = 0.5,
            zoneTarget = 0.5,
            retargetAt = 0,
            tight = 0,
            slack = 0,
            outside = 0,
            perfect = true,
            surged = 0,
            result = nil,
            params = p1,
            rng = Random.new(seed),
            noiseRng = Random.new(seed + 1),
            knots = {},
            progress = p1.start or 0.3
        };
    end
};

local function tug(p3: table, p4: number) -- Line: 55
    local v5 = p4 * 0.9;
    local math_floor_ret = math.floor(v5);
    local knots = p3.knots;

    while #knots < math_floor_ret + 2 do
        local v6 = p3.noiseRng:NextNumber() - 0.5;
        table.insert(knots, v6);
    end;

    local v7 = knots[math_floor_ret + 1];
    local v8 = v5 - math_floor_ret;

    return v7 + (knots[math_floor_ret + 2] - v7) * (v8 * v8 * (3 - v8 * 2));
end;

function u2.Step(p9: table, p10: boolean) -- Line: 66
    -- upvalues: u2 (copy), tug (copy)
    if p9.result then
        return;
    end;

    local params = p9.params;
    local STEP = u2.STEP;
    local v11 = p9.step * STEP;
    local v12 = v11 < 0.8;
    local v13 = params.pull or 0.6;
    local v14 = params.zone or 0.17;
    p9.velocity = p9.velocity + ((p10 and 1.7 or -1.35) + tug(p9, v11) * 1.8 * v13 - p9.velocity * 2.4) * STEP;
    p9.surged = 0;

    if not v12 and p9.rng:NextNumber() < (params.surge or 0.2) * STEP then
        local v15 = p9.rng:NextNumber() < 0.75;
        p9.velocity = p9.velocity + (v15 and 1 or -0.8) * v13 * (0.8 + p9.rng:NextNumber() * 0.5);
        p9.surged = v15 and 1 or -1;
    end;

    p9.tension = math.clamp(p9.tension + p9.velocity * STEP, 0, 1);

    if p9.tension <= 0 or p9.tension >= 1 then
        p9.velocity = 0;
    end;

    local v16 = params.dart or 0.3;

    if p9.retargetAt <= v11 then
        p9.retargetAt = v11 + 2.2 - 1.6 * v16 + p9.rng:NextNumber() * 0.6;
        local v17 = v14 + 0.05;

        if params.tier == "monster" then
            v17 = math.max(v17, 0.45);
        end;

        p9.zoneTarget = v17 + p9.rng:NextNumber() * math.max(0, 1 - v14 - 0.05 - v17);
    end;

    p9.zone = p9.zone + (p9.zoneTarget - p9.zone) * math.min(1, STEP * (0.6 + v16 * 3));

    if math.abs(p9.tension - p9.zone) <= v14 then
        p9.progress = p9.progress + (params.fill or 0.2) * STEP;
    elseif not v12 then
        p9.progress = p9.progress - (params.drain or 0.12) * STEP;
        p9.outside = p9.outside + STEP;
        p9.perfect = false;
    end;

    p9.tight = p9.tension < 0.985 and 0 or p9.tight + STEP;
    p9.slack = p9.tension > 0.015 and 0 or p9.slack + STEP;
    p9.step = p9.step + 1;

    if p9.progress >= 1 then
        p9.result = "landed";

        return;
    end;

    if p9.progress <= 0 or p9.slack > 2.2 then
        p9.result = "escape";

        return;
    end;

    if p9.tight > (params.snap or u2.SNAP) then
        p9.result = "snap";
    end;
end;

function u2.InZone(p18: table) -- Line: 118
    return math.abs(p18.tension - p18.zone) <= (p18.params.zone or 0.17);
end;

function u2.Replay(p19: table, p20: any, p21: any) -- Line: 125
    -- upvalues: u2 (copy)
    if typeof(p20) ~= "number" or (p20 % 1 ~= 0 or (p20 < 1 or u2.MAX_STEPS < p20)) then
        return nil;
    end;

    if typeof(p21) ~= "table" or #p21 > u2.MAX_TOGGLES then
        return nil;
    end;

    local v22 = -1;

    for _, v in ipairs(p21) do
        if typeof(v) ~= "number" or (v % 1 ~= 0 or (v <= v22 or p20 <= v)) then
            return nil;
        end;

        v22 = v;
    end;

    local v23 = u2.new(p19);
    local v24 = 1;
    local v25 = false;

    while v23.step < p20 and not v23.result do
        if p21[v24] == v23.step then
            v24 = v24 + 1;
            v25 = not v25;
        end;

        u2.Step(v23, v25);
    end;

    return v23;
end;

return u2;