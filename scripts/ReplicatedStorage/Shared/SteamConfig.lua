-- Decompiled with Potassium's decompiler.

local ItemAtlas = require(script.Parent.ItemAtlas);
local u1 = {
    STOMPER = 3270,
    REVOLVER = 3496,
    TUBES = 3260,
    PIPE = 3592,
    FUNNEL = 3752,
    FUNNEL_UP = 3754,
    FUNNEL_DOWN = 3756,
    SCRAMBLER = 3414,
    CROSSOVER = 3766,
    CRANK = 3768,
    VENT = 3284,
    DOOR = 3286,
    LAUNCHER = 3498,
    LAMP = 3770,
    SPIKES = 3772,
    SPIRIT_STORAGE = 3724,
    SPIRIT_STORAGE_DESTROYED = 3726,
    GHOST_JAR = 3722,
    FLIPPED = 32,
    OPEN = 64,
    STEAMPUNK_KIND = 69,
    VENT_KIND = 70,
    ORGAN_KIND = 71,
    STEP_MS = 230,
    MAX_STEPS = 49,
    REVOLVER_MS = 2000,
    STOMPER_MS = 2000,
    LAMP_MS = 10000,
    RIGHT = 0,
    DOWN = 1,
    LEFT = 2,
    UP = 3
};
local u2 = {
    [0] = 1,
    [1] = 0,
    [2] = -1,
    [3] = 0
};
local u3 = {
    [0] = 0,
    [1] = -1,
    [2] = 0,
    [3] = 1
};
u1.DX = u2;
u1.DY = u3;
local u4 = {
    [u1.TUBES] = true,
    [u1.PIPE] = true,
    [u1.FUNNEL] = true,
    [u1.FUNNEL_UP] = true,
    [u1.FUNNEL_DOWN] = true,
    [u1.SCRAMBLER] = true,
    [u1.CROSSOVER] = true,
    [u1.CRANK] = true
};
local u5 = {
    [u1.VENT] = true,
    [u1.DOOR] = true,
    [u1.LAUNCHER] = true,
    [u1.LAMP] = true,
    [u1.SPIKES] = true,
    [u1.SPIRIT_STORAGE] = true
};

function u1.Conductor(p6: number?) -- Line: 57
    -- upvalues: u4 (copy)
    local v7;

    if p6 == nil then
        v7 = false;
    else
        v7 = u4[p6] == true;
    end;

    return v7;
end;

function u1.Powered(p8: number?) -- Line: 61
    -- upvalues: u5 (copy)
    local v9;

    if p8 == nil then
        v9 = false;
    else
        v9 = u5[p8] == true;
    end;

    return v9;
end;

function u1.Generator(p10: number?) -- Line: 65
    -- upvalues: u1 (copy)
    return p10 == u1.STOMPER and true or p10 == u1.REVOLVER;
end;

function u1.AcceptsSteam(p11: number?) -- Line: 70
    -- upvalues: ItemAtlas (copy), u1 (copy)
    local v12;

    if p11 == nil then
        v12 = nil;
    else
        v12 = ItemAtlas[p11];
    end;

    if not v12 or v12.seed ~= nil then
        return false;
    end;

    local kind = v12.kind;

    return (kind == u1.STEAMPUNK_KIND or (kind == u1.VENT_KIND or (kind == u1.ORGAN_KIND or (p11 == u1.DOOR or (p11 == u1.LAUNCHER or (p11 == u1.PIPE or (p11 == u1.SPIRIT_STORAGE or p11 == u1.LAMP))))))) and true or p11 == u1.SPIKES;
end;

function u1.Steampunk(p13: number?) -- Line: 80
    -- upvalues: ItemAtlas (copy), u1 (copy)
    local v14;

    if p13 == nil then
        v14 = nil;
    else
        v14 = ItemAtlas[p13];
    end;

    local v15;

    if v14 == nil or v14.seed ~= nil then
        v15 = false;
    else
        v15 = v14.kind == u1.STEAMPUNK_KIND and true or v14.kind == u1.ORGAN_KIND;
    end;

    return v15;
end;

function u1.RevolverSpin(p16: number, p17: boolean) -- Line: 86
    -- upvalues: u1 (copy)
    if p16 <= 0 then
        return p17, 1;
    end;

    local v18 = p16 / (u1.REVOLVER_MS / 1000) * 8;

    while v18 > 2 do
        v18 = v18 - 2;
    end;

    local v19;

    if v18 > 0.5 then
        v19 = v18 <= 1.5;
    else
        v19 = false;
    end;

    local v20;

    if v18 > 1.5 then
        v20 = v18 - 1.5;
    elseif v18 > 1 then
        v20 = 1.5 - v18;
    elseif v18 <= 0.5 then
        v20 = 0.5 - v18;
    else
        v20 = v18 - 0.5;
    end;

    return p17 ~= v19, math.clamp(v20 * 2.1, 0.1, 1);
end;

function u1.StomperSquash(p21: number) -- Line: 103
    -- upvalues: u1 (copy)
    local v22 = p21 / (u1.STOMPER_MS / 1000);

    if v22 <= 0 or v22 > 1 then
        return 1;
    end;

    if v22 > 0.9 then
        return math.max(0, 1 - 10 * (1 - v22));
    end;

    return 1 - v22;
end;

u1.LOOM_MS = 3000;
u1.LOOMING = table.freeze({
    [5666] = {
        idle = 7,
        cue = "Switch2"
    },
    [5238] = {
        idle = 7
    },
    [6402] = {
        idle = 7
    },
    [7116] = {
        idle = 7
    },
    [8526] = {
        idle = 5
    },
    [8712] = {
        idle = 7
    }
});

function u1.LoomStep(p23: number) -- Line: 127
    -- upvalues: u1 (copy)
    local v24 = u1.LOOM_MS - p23 * 1000;

    if p23 < 0 or v24 <= 0 then
        return 0;
    end;

    if u1.LOOM_MS / 2 < v24 then
        v24 = u1.LOOM_MS - v24;
    end;

    local math_floor_ret = math.floor(v24 / 188);

    return math.clamp(math_floor_ret, 0, 7);
end;

local function rotate(p25: number, p26: boolean) -- Line: 142
    if p26 then
        return (p25 + 3) % 4;
    end;

    return (p25 + 1) % 4;
end;

local function move(p27: function, p28: number, p29: number, p30: number) -- Line: 150
    -- upvalues: u2 (copy), u3 (copy), u1 (copy)
    local v31 = p28 + u2[p30];
    local v32 = p29 + u3[p30];

    if u1.Conductor((p27(v31, v32))) then
        return v31, v32, p30;
    end;

    for _, v in ipairs({ (p30 + 1) % 4, (p30 + 3) % 4 }) do
        local v33 = p28 + u2[v];
        local v34 = p29 + u3[v];

        if u1.Conductor((p27(v33, v34))) then
            return v33, v34, v;
        end;
    end;

    return nil, nil, nil;
end;

local function scramble(p35: function, p36: number, p37: number, p38: number, p39: userdata) -- Line: 161
    -- upvalues: u1 (copy), u2 (copy), u3 (copy)
    local v40 = {};

    for _, v in ipairs({
        u1.DOWN,
        u1.LEFT,
        u1.RIGHT,
        u1.UP
    }) do
        if v ~= (p38 + 2) % 4 and u1.Conductor((p35(p36 + u2[v], p37 + u3[v]))) then
            table.insert(v40, v);
        end;
    end;

    if #v40 == 0 then
        return p38;
    end;

    return v40[p39:NextInteger(1, #v40)];
end;

local function nearby(p41: function, p42: number, p43: number, p44: number, p45: table) -- Line: 173
    -- upvalues: u1 (copy), u2 (copy), u3 (copy)
    for _, v in ipairs({
        u1.DOWN,
        u1.LEFT,
        u1.RIGHT,
        u1.UP
    }) do
        local v46 = p42 + u2[v];
        local v47 = p43 + u3[v];
        local v48 = p41(v46, v47);

        if u1.Powered(v48) then
            table.insert(p45, {
                x = v46,
                y = v47,
                id = v48,
                t = p44
            });
        end;
    end;
end;

function u1.Pulse(p49: function, p50: number, p51: number, p52: number, p53: userdata) -- Line: 182
    -- upvalues: u1 (copy), move (copy), scramble (copy), nearby (copy)
    local v54 = {
        steps = {},
        turns = {},
        devices = {}
    };
    local v55 = 0;

    for i = 1, u1.MAX_STEPS do
        local v56, v57;
        v56, v57, p52 = move(p49, p50, p51, p52);

        if not v56 then
            break;
        end;

        local v58, v59 = p49(v56, v57);

        if v58 == u1.FUNNEL_DOWN then
            p52 = u1.DOWN;
        elseif v58 == u1.FUNNEL_UP then
            p52 = u1.UP;
        elseif v58 == u1.FUNNEL then
            if bit32.band(v59, u1.FLIPPED) == 0 then
                p52 = u1.RIGHT;
            else
                p52 = u1.LEFT;
            end;
        elseif v58 == u1.CROSSOVER then
            if bit32.band(v59, u1.FLIPPED) ~= 0 then
                p52 = (p52 + 3) % 4;
            else
                p52 = (p52 + 1) % 4;
            end;
        elseif v58 == u1.SCRAMBLER then
            p52 = scramble(p49, v56, v57, p52, p53);
            table.insert(v54.turns, {
                x = v56,
                y = v57,
                dir = p52,
                t = v55
            });
        elseif v58 == u1.CRANK and (p52 == u1.DOWN and true or p52 == u1.UP) == (bit32.band(v59, u1.OPEN) ~= 0) then
            p51 = v57;
            p50 = v56;
            break;
        end;

        table.insert(v54.steps, {
            x = v56,
            y = v57,
            t = v55
        });
        v55 = v55 + u1.STEP_MS;
        p51 = v57;
        p50 = v56;
        local _ = i;
    end;

    nearby(p49, p50, p51, v55, v54.devices);

    return v54;
end;

function u1.Fire(p60: function, p61: number, p62: number, p63: number, p64: userdata) -- Line: 216
    -- upvalues: u1 (copy), u2 (copy), u3 (copy)
    local v65;

    if p63 == u1.REVOLVER then
        v65 = { u1.DOWN, u1.UP };
    else
        v65 = { u1.DOWN, u1.LEFT, u1.RIGHT };
    end;

    for _, v in ipairs(v65) do
        if u1.Conductor((p60(p61 + u2[v], p62 + u3[v]))) then
            return u1.Pulse(p60, p61, p62, v, p64);
        end;
    end;

    local v66 = {
        steps = {},
        turns = {},
        devices = {}
    };

    for _, v in ipairs(v65) do
        local v67 = p61 + u2[v];
        local v68 = p62 + u3[v];
        local v69 = p60(v67, v68);

        if u1.Powered(v69) then
            table.insert(v66.devices, {
                t = 0,
                x = v67,
                y = v68,
                id = v69
            });

            return v66;
        end;
    end;

    return v66;
end;

return u1;