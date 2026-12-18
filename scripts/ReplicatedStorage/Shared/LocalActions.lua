-- Decompiled with Potassium's decompiler.

local PunchEffects = require(script.Parent.PunchEffects);
local TileMath = require(script.Parent.TileMath);
local u1 = {
    ECHO_SECONDS = 1.5
};
local u2 = {};
local BindableEvent = Instance.new("BindableEvent");
u1.Made = BindableEvent.Event;

local function make(p3: string, p4: userdata, p5: vector, p6: vector, p7: number?, p8: number?) -- Line: 35
    -- upvalues: TileMath (copy), PunchEffects (copy), u2 (copy), BindableEvent (copy)
    local v9 = {
        kind = p3,
        character = p4,
        at = workspace:GetServerTimeNow(),
        target = p6,
        facing = TileMath.FacingToward(p5.X, p6.X, p8 or (p6.X >= p5.X and 1 or -1)),
        effect = p3 ~= "Punch" and 0 or (p7 or PunchEffects.Resolve(p4)),
        direction = p6.Y > p5.Y and 1 or -1
    };
    u2[p3] = v9;
    BindableEvent:Fire(v9, p5);

    return v9;
end;

function u1.Punch(p10: userdata, p11: vector, p12: vector, p13: number?, p14: number?) -- Line: 52
    -- upvalues: make (copy)
    return make("Punch", p10, p11, p12, p13, p14);
end;

function u1.Place(p15: userdata, p16: vector, p17: vector, p18: number?) -- Line: 56
    -- upvalues: make (copy)
    return make("Place", p15, p16, p17, nil, p18);
end;

local u19 = setmetatable({}, {
    __mode = "k"
});

function u1.Charge(p20: userdata?, p21: number?) -- Line: 63
    -- upvalues: u19 (copy)
    if p20 then
        u19[p20] = p21;
    end;
end;

function u1.Charging(p22: userdata) -- Line: 66
    -- upvalues: u19 (copy)
    return u19[p22];
end;

function u1.Own(p23: string, p24: userdata?, p25: number?) -- Line: 72
    -- upvalues: u2 (copy), u1 (copy)
    local v26 = u2[p23];

    if not v26 or v26.character ~= p24 then
        return nil;
    end;

    if (p25 or 0) > v26.at + u1.ECHO_SECONDS then
        return nil;
    end;

    return v26;
end;

return u1;