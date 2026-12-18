-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};

local function clock() -- Line: 18
    return workspace:GetServerTimeNow();
end;

function v1.Note(p3: vector) -- Line: 23
    -- upvalues: u2 (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();

    for i = #u2, 1, -1 do
        local v4;

        if ServerTimeNow - u2[i].at > 1.5 then
            table.remove(u2, i);
            v4 = i;
        else
            v4 = i;
        end;
    end;

    for _, v in ipairs(u2) do
        if ServerTimeNow - v.at < 0.75 and (math.abs(v.pos.X - p3.X) < 1.5 and math.abs(v.pos.Y - p3.Y) < 1.5) then
            return;
        end;
    end;

    table.insert(u2, {
        pos = p3,
        at = ServerTimeNow
    });
end;

function v1.At(p5: any, p6: number) -- Line: 38
    -- upvalues: u2 (copy)
    if typeof(p5) ~= "Vector3" then
        return nil, nil;
    end;

    local v7 = nil;

    for _, v in ipairs(u2) do
        if p6 < v.at and (math.abs(v.pos.X - p5.X) < 1.5 and (math.abs(v.pos.Y - p5.Y) < 1.5 and (not v7 or v.at > v7.at))) then
            v7 = v;
        end;
    end;

    if v7 then
        return v7.pos, v7.at;
    end;

    return nil, nil;
end;

return v1;