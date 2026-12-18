-- Decompiled with Potassium's decompiler.

return table.freeze({
    ITEM = 15882,

    Fit = function(p1) -- Line: 9, Name: Fit
        local v2 = 1.05 * p1.X / math.max(1, p1.Y);

        return math.clamp(v2, 0.45, 1);
    end,

    new = function(p3: number) -- Line: 20, Name: new
        return {
            jumped = (-1 / 0),
            burst = (-1 / 0),
            idle = 0,
            pose = 8,
            windup = 8,
            updated = p3,
            equipped = p3
        };
    end,

    Step = function(p4: table, p5: number, p6: string, p7: boolean, p8: boolean) -- Line: 27, Name: Step
        local math_clamp_ret = math.clamp(p5 - p4.updated, 0, 0.12);
        p4.updated = p5;

        if p7 then
            p4.jumped = p5;
        end;

        if p8 then
            p4.burst = p5;
            p4.windup = p4.pose;
        end;

        local v9 = p5 - p4.equipped;
        local v10 = p5 - p4.jumped;
        local v11 = p5 - p4.burst;
        local v12 = p6 == "Jump" and true or p6 == "Fall";

        if v11 < 0.15 then
            p4.pose = p4.windup + (15 - p4.windup) * (v11 / 0.15);
        elseif v11 < 0.43 then
            p4.pose = (v11 - 0.15) * 8 / 0.28 + 15;
        elseif v11 < 0.5 then
            p4.pose = 23;
        else
            local v13 = 8;
            local v14;

            if v12 then
                v14 = v10 < 0.3 and v10 < v11 and 15 or (p6 == "Jump" and 19 or math.sin(v9 * 7) * 1.6 + 16);
            else
                v14 = v9 < 0.38 and (v9 < v10 and (v9 < v11 and p6 ~= "Sit")) and 15 or v13;
            end;

            local v15 = v14 == 8 and 17 or (v14 == 19 and 14 or 26);
            p4.pose = p4.pose + math.clamp(v14 - p4.pose, -v15 * math_clamp_ret, v15 * math_clamp_ret);
        end;

        if p4.pose <= 8 and not v12 then
            p4.idle = (p4.idle + math_clamp_ret * (p6 == "Walk" and 9 or 5.5)) % 8;

            return math.floor(p4.idle);
        end;

        p4.idle = 0;
        local math_round_ret = math.round(p4.pose);

        return math.clamp(math_round_ret, 8, 23);
    end
});