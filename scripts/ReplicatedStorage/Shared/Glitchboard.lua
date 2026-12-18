-- Decompiled with Potassium's decompiler.

return table.freeze({
    ITEM = 17450,
    SHEET = "zzz_x_glitchboard.png",
    FX = "zzz_x_glitchboard_fx.png",

    new = function(p1: number, p2: number) -- Line: 15, Name: new
        return {
            jumped = (-1 / 0),
            flipped = (-1 / 0),
            landed = (-1 / 0),
            turned = (-1 / 0),
            airborne = false,
            boost = 0,
            pitch = 0,
            frame = 0,
            tilt = 0,
            tuck = 0,
            equipped = p1,
            updated = p1,
            facing = p2
        };
    end,

    Step = function(p3: table, p4: number, p5: string, p6: number, p7: number, p8: boolean, p9: boolean, p10: boolean) -- Line: 23, Name: Step
        local math_clamp_ret = math.clamp(p4 - p3.updated, 0, 0.12);
        local v11 = p5 == "Jump" and true or p5 == "Fall";
        local v12;

        if p5 == "Walk" then
            v12 = true;
        elseif v11 then
            v12 = math.abs(p7) > 20;
        else
            v12 = v11;
        end;

        if v12 and p6 ~= p3.facing then
            p3.turned = p4;
        end;

        if not v11 and p3.airborne then
            p3.landed = p4;
            p3.flipped = (-1 / 0);
        end;

        if p8 then
            p3.jumped = p4;
        end;

        if p9 then
            p3.flipped = p4;
        end;

        p3.updated = p4;
        p3.airborne = v11;
        p3.facing = p6;
        local v13 = p4 - p3.equipped;
        local v14 = p4 - p3.flipped;
        local v15 = p4 - p3.landed;
        local v16 = p4 - p3.turned;
        p3.boost = math.clamp(v12 and 1 or 0, p3.boost - math_clamp_ret * 5, p3.boost + math_clamp_ret * 7);
        local v17 = p5 == "Jump" and -10 or (p5 == "Fall" and 6 or p3.boost * -2);

        if v16 < 0.26 then
            v17 = v17 - math.sin(3.141592653589793 * v16 / 0.26) * 7;
        end;

        if v15 < 0.24 then
            v17 = v17 + math.sin(3.141592653589793 * v15 / 0.24) * 4;
        end;

        p3.pitch = p3.pitch + ((v14 < 0.5 and 0 or v17) - p3.pitch) * (1 - math.exp(math_clamp_ret * -20));
        p3.tilt = p10 and 0 or math.round(p3.pitch);
        local v18;

        if p10 then
            v18 = 0;
        elseif v14 < 0.5 then
            v18 = math.sin(v14 * 3.141592653589793 * 2);
        else
            v18 = p4 - p3.jumped >= 0.32 and 0 or math.sin((p4 - p3.jumped) * 3.141592653589793 / 0.32) * 0.5;
        end;

        p3.tuck = v18;

        if not p10 and v14 < 0.5 then
            p3.frame = math.floor(v14 * 16) + 16;

            return;
        end;

        if not (p10 or (v13 >= 0.4 or (p3.jumped >= p3.equipped or p3.flipped >= p3.equipped))) then
            p3.frame = math.floor(v13 * 20) + 24;

            return;
        end;

        if v12 and not p10 then
            p3.frame = math.floor(v13 * 15) % 8 + 8;

            return;
        end;

        p3.frame = math.floor(v13 * (p10 and 4 or 10)) % 8;
    end
});