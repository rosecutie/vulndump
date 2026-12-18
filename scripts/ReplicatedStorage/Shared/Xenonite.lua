-- Decompiled with Potassium's decompiler.

local u1 = {
    ITEM = 2072,
    ATTRIBUTE = "Xenonite",
    FLAGS = table.freeze({
        FORCE_DOUBLE_JUMP = 1,
        BLOCK_DOUBLE_JUMP = 2,
        FORCE_HIGH_JUMP = 4,
        BLOCK_HIGH_JUMP = 8,
        FORCE_SPEED = 16,
        BLOCK_SPEED = 32,
        FORCE_STRONG_PUNCH = 64,
        BLOCK_STRONG_PUNCH = 128,
        FORCE_LONG_PUNCH = 256,
        BLOCK_LONG_PUNCH = 512,
        FORCE_LONG_BUILD = 1024,
        BLOCK_LONG_BUILD = 2048,
        FORCE_HEAT_RESIST = 4096,
        BLOCK_HEAT_RESIST = 8192,
        BLOCK_POWERUPS = 16384
    }),
    ALL = 32767,
    POWERS = table.freeze({ { "FORCE_DOUBLE_JUMP", "BLOCK_DOUBLE_JUMP", "Force Double Jump", "Block Double Jump", "Double Jump" }, { "FORCE_HIGH_JUMP", "BLOCK_HIGH_JUMP", "Force High Jump (Low Gravity)", "Block High Jump", "High Jump" }, { "FORCE_SPEED", "BLOCK_SPEED", "Force Super Speed", "Block Super Speed", "Super Speed" }, { "FORCE_STRONG_PUNCH", "BLOCK_STRONG_PUNCH", "Force Strong Punch", "Block Strong Punch", "Strong Punch" }, { "FORCE_LONG_PUNCH", "BLOCK_LONG_PUNCH", "Force Long Punch", "Block Long Punch", "Long Punch" }, { "FORCE_LONG_BUILD", "BLOCK_LONG_BUILD", "Force Long Build", "Block Long Build", "Long Build" }, { "FORCE_HEAT_RESIST", "BLOCK_HEAT_RESIST", "Force Heat Resist (Lava Immunity)", "Block Heat Resist", "Heat Resist" } })
};

function u1.Flags(p2: userdata?) -- Line: 38
    -- upvalues: u1 (copy)
    if p2 then
        p2 = p2:GetAttribute(u1.ATTRIBUTE);
    end;

    return typeof(p2) ~= "number" and 0 or p2;
end;

function u1.HasFlag(p3: number, p4: string) -- Line: 43
    -- upvalues: u1 (copy)
    return bit32.band(p3, u1.FLAGS[p4]) ~= 0;
end;

function u1.Apply(p5: userdata?, p6: string, p7: boolean) -- Line: 50
    -- upvalues: u1 (copy)
    local v8 = u1.Flags(p5);

    if v8 == 0 then
        return p7;
    end;

    if bit32.band(v8, u1.FLAGS["FORCE_" .. p6]) ~= 0 then
        return true;
    end;

    if bit32.band(v8, u1.FLAGS["BLOCK_" .. p6]) ~= 0 then
        return false;
    end;

    return p7;
end;

function u1.PowerText(p9: number) -- Line: 59
    -- upvalues: u1 (copy)
    local v10 = {};

    for _, v in ipairs(u1.POWERS) do
        if bit32.band(p9, u1.FLAGS[v[1]]) ~= 0 then
            table.insert(v10, "`2" .. v[5] .. " granted!``");
        elseif bit32.band(p9, u1.FLAGS[v[2]]) ~= 0 then
            table.insert(v10, "`6" .. v[5] .. " blocked!``");
        end;
    end;

    if bit32.band(p9, u1.FLAGS.BLOCK_POWERUPS) ~= 0 then
        table.insert(v10, "`6Consumable powerups blocked!``");
    end;

    return table.concat(v10, " ");
end;

return table.freeze(u1);