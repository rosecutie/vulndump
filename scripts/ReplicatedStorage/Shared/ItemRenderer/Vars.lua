-- Decompiled with Potassium's decompiler.

local u29 = {
    Clone = function(p1: table?) -- Line: 56, Name: Clone
        local v2 = {};

        if not p1 then
            return v2;
        end;

        for i, v in pairs(p1) do
            if type(v) == "table" then
                local table_create_ret = table.create(#v);
                local v3 = v;

                for i2 = 1, #v do
                    table_create_ret[i2] = v3[i2];
                    local _ = i2;
                end;

                v2[i] = table_create_ret;
            else
                v2[i] = v;
            end;
        end;

        return v2;
    end,

    GetFloat = function(p4: string, p5: table, p6: table) -- Line: 71, Name: GetFloat
        if p4 == "speed.length" then
            return math.sqrt(p5.vx * p5.vx + p5.vy * p5.vy);
        end;

        if p4 == "speed.x" then
            return p5.vx;
        end;

        if p4 == "speed.y" then
            return p5.vy;
        end;

        if p4 == "DeltaTime" or p4 == "deltaTime" then
            return p5.dt;
        end;

        if p4 == "pet.velocity.length" then
            local v7;

            if p5.petVx == nil then
                v7 = p5.vx;
            else
                v7 = p5.petVx;
            end;

            local v8;

            if p5.petVy == nil then
                v8 = p5.vy;
            else
                v8 = p5.petVy;
            end;

            return math.sqrt(v7 * v7 + v8 * v8);
        end;

        if p4 == "pet.velocity.x" then
            if p5.petVx == nil then
                return p5.vx;
            end;

            return p5.petVx;
        end;

        if p4 == "pet.velocity.y" then
            if p5.petVy == nil then
                return p5.vy;
            end;

            return p5.petVy;
        end;

        if p4 == "distanceToPet" then
            return p5.petDist or 0;
        end;

        if p4 ~= "target.direction" then
            local v9 = p6[p4];

            return type(v9) ~= "number" and (type(v9) == "boolean" and (v9 and 1 or 0) or (tonumber(p4) or 0)) or v9;
        end;

        local targetPx = p5.targetPx;
        local math_atan2_ret = math.atan2(targetPx.Y, targetPx.X);

        return math.deg(math_atan2_ret);
    end,

    GetBool = function(p10: string, p11: table, p12: table) -- Line: 102, Name: GetBool
        if p10 == "onGround" then
            return p11.onGround;
        end;

        if p10 == "isInvisible" then
            return p11.invisible;
        end;

        if p10 == "underWater" then
            return p11.underWater;
        end;

        if p10 == "isSurfing" then
            return p11.surfing;
        end;

        if p10 == "isAttacking" then
            return p11.punching;
        end;

        if p10 == "isFlying" then
            return p11.flying == true;
        end;

        if p10 == "isTransformed" then
            return p11.transformed == true;
        end;

        if p10 == "isMannequin" then
            return p11.isMannequin == true;
        end;

        if p10 == "isBattleLeash" or p10 == "isInPetBattle" then
            return false;
        end;

        if p10 == "pet.facingLeft" then
            return (p11.petFacing or p11.facing) < 0;
        end;

        if p10 == "pet.onGround" then
            if p11.petOnGround == nil then
                return p11.onGround;
            end;

            return p11.petOnGround;
        end;

        local v13 = p12[p10];

        if type(v13) == "boolean" then
            return v13;
        end;

        if type(v13) == "number" then
            return v13 ~= 0;
        end;

        return false;
    end,

    GetAny = function(p14: string, p15: table, p16: table) -- Line: 133, Name: GetAny
        if p14 == "true" then
            return true;
        end;

        if p14 == "false" then
            return false;
        end;

        if p14 == "DeltaTime" or p14 == "deltaTime" then
            return p15.dt;
        end;

        if p14 == "target.pos" then
            return { p15.targetPx.X, p15.targetPx.Y };
        end;

        if p14 == "target.direction" then
            local targetPx = p15.targetPx;
            local math_atan2_ret = math.atan2(targetPx.Y, targetPx.X);

            return math.deg(math_atan2_ret);
        end;

        if p14 == "playerPositionVariable" then
            return { 0, 0, 0 };
        end;

        local v17 = p16[p14];

        if v17 ~= nil then
            return v17;
        end;

        local v18 = tonumber(p14);

        if v18 == nil then
            return nil;
        end;

        return v18;
    end,

    EvalCurve = function(p19: table, p20: number) -- Line: 152, Name: EvalCurve
        local v21 = #p19;

        if v21 == 0 then
            return { 0 };
        end;

        if v21 == 1 or p20 <= p19[1][1] then
            local table_create_ret = table.create(#p19[1] - 1);

            for i = 2, #p19[1] do
                table_create_ret[i - 1] = p19[1][i];
                local _ = i;
            end;

            return table_create_ret;
        end;

        if p19[v21][1] <= p20 then
            local v22 = p19[v21];
            local table_create_ret = table.create(#v22 - 1);

            for i = 2, #v22 do
                table_create_ret[i - 1] = v22[i];
                local _ = i;
            end;

            return table_create_ret;
        end;

        for i = 1, v21 - 1 do
            local v23 = p19[i];
            local v24 = p19[i + 1];

            if v23[1] <= p20 and p20 <= v24[1] then
                local v25 = v24[1] - v23[1];
                local v26 = v25 <= 1e-6 and 0 or (p20 - v23[1]) / v25;
                local v27 = math.min(#v23, #v24) - 1;
                local table_create_ret = table.create(v27);

                for i2 = 1, v27 do
                    table_create_ret[i2] = v23[i2 + 1] + (v24[i2 + 1] - v23[i2 + 1]) * v26;
                    local _ = i2;
                end;

                return table_create_ret;
            end;

            local _ = i;
        end;

        local v28 = p19[v21];
        local table_create_ret = table.create(#v28 - 1);

        for i = 2, #v28 do
            table_create_ret[i - 1] = v28[i];
            local _ = i;
        end;

        return table_create_ret;
    end
};

function u29.EvalCurveScalar(p30: table, p31: number) -- Line: 185
    -- upvalues: u29 (copy)
    return u29.EvalCurve(p30, p31)[1] or 0;
end;

function u29.ApplyArithmetic(p32: string, p33: string, p34: string, p35: table, p36: table) -- Line: 190
    -- upvalues: u29 (copy)
    if p33 == "" then
        return;
    end;

    if p32 == "Randomize" then
        local __vr = p36.__vr;
        local v37;

        if type(__vr) == "table" then
            v37 = __vr[p33];
        else
            v37 = nil;
        end;

        local v38;

        if type(v37) == "table" and (type(v37[1]) == "number" and type(v37[2]) == "number") then
            v38 = v37[1] + math.random() * (v37[2] - v37[1]);
        else
            v38 = math.random();
        end;

        p36[p33] = v38;

        return;
    end;

    local Any = u29.GetAny(p34, p35, p36);

    if Any == nil then
        return;
    end;

    if p32 ~= "Set" then
        local v39 = p36[p33];

        if type(v39) == "number" and type(Any) == "number" then
            if p32 == "Add" then
                p36[p33] = v39 + Any;

                return;
            end;

            if p32 == "Substract" or p32 == "Subtract" then
                p36[p33] = v39 - Any;

                return;
            end;

            if p32 == "Multiply" then
                p36[p33] = v39 * Any;

                return;
            end;

            if p32 == "Divide" then
                p36[p33] = math.abs(Any) <= 1e-6 and 0 or v39 / Any;

                return;
            end;

            if p32 == "Modulo" then
                p36[p33] = math.abs(Any) <= 1e-6 and 0 or v39 % Any;

                return;
            end;
        elseif type(v39) == "table" and type(Any) == "table" then
            local table_create_ret = table.create(#v39);

            for i = 1, #v39 do
                local v40 = v39[i] or 0;
                local v41 = Any[i] or 0;
                local v42;

                if p32 == "Add" then
                    table_create_ret[i] = v40 + v41;
                    v42 = i;
                elseif p32 == "Substract" or p32 == "Subtract" then
                    table_create_ret[i] = v40 - v41;
                    v42 = i;
                elseif p32 == "Multiply" then
                    table_create_ret[i] = v40 * v41;
                    v42 = i;
                elseif p32 == "Divide" then
                    table_create_ret[i] = math.abs(v41) <= 1e-6 and 0 or v40 / v41;
                    v42 = i;
                else
                    table_create_ret[i] = v40;
                    v42 = i;
                end;
            end;

            p36[p33] = table_create_ret;
        end;

        return;
    end;

    if type(Any) ~= "table" then
        p36[p33] = Any;

        return;
    end;

    local table_create_ret = table.create(#Any);

    for i = 1, #Any do
        table_create_ret[i] = Any[i];
        local _ = i;
    end;

    p36[p33] = table_create_ret;
end;

return u29;