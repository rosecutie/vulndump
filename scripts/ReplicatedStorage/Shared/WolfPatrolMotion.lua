-- Decompiled with Potassium's decompiler.

return table.freeze({
    Sample = function(p1: table, p2: number, p3: number) -- Line: 8, Name: Sample
        local v4 = p1.right - p1.left;
        local v5 = (p3 * p2 + p1.left * 0.41 + p1.y * 0.71) % (v4 * 2);

        if v5 < v4 then
            return p1.left + v5, 1;
        end;

        return p1.right - (v5 - v4), -1;
    end
});