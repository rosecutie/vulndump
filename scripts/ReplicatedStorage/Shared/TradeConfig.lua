-- Decompiled with Potassium's decompiler.

local u1 = {
    SLOTS = 4,
    INVITE_TIMEOUT = 15,
    COUNTDOWN = 3,
    ACCEPT_LOCK = 2,
    MAX_DISTANCE_TILES = 12,
    STACK_LIMIT = 200,
    MAX_GEMS = 1000000000,
    GEMS = true,
    GEM_SEND_LEVEL = 50,
    GEM_RECEIVE_LEVEL = 40
};

function u1.GemProblem(p2: number, p3: number, p4: string) -- Line: 22
    -- upvalues: u1 (copy)
    if p2 < u1.GEM_SEND_LEVEL then
        return string.format("Trading gems unlocks at level %d (you\'re level %d).", u1.GEM_SEND_LEVEL, p2);
    end;

    if p3 < u1.GEM_RECEIVE_LEVEL then
        return string.format("%s must be level %d to receive gems (they\'re level %d).", p4, u1.GEM_RECEIVE_LEVEL, p3);
    end;

    return nil;
end;

u1.PETS = true;

return table.freeze(u1);