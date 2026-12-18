-- Decompiled with Potassium's decompiler.

local u1 = {};
local World = require(script.Parent.TileConfig).World;
local Width = World.Width;
local MinX = World.MinX;
local MinY = World.MinY;
local u2 = World.Width * World.Height;
local math_ceil_ret = math.ceil(World.Width / 8);
u1.CELLS = u2;
u1.CHUNK = 8;
u1.CHUNKS_X = math_ceil_ret;
u1.CHUNKS_Y = math.ceil(World.Height / 8);
u1.CHUNK_COUNT = u1.CHUNKS_X * u1.CHUNKS_Y;
u1.DELTA = 65535;
u1.LAYERS = table.freeze({ "Foreground", "Background", "Water" });
u1.LAYER_CODE = table.freeze({
    Foreground = 0,
    Background = 1,
    Water = 2
});
u1.CLEAR = 0;
u1.SET = 1;
u1.CHANGE = 2;
u1.WATER_Z = 0.15;
u1.WATER_DEPTH = 0.02;
u1.DISPLAY_BOX = 1422;
u1.DISPLAY_BOX_Z = 0.11;

function u1.Cell(p3: number, p4: number, p5: number) -- Line: 64
    -- upvalues: u2 (copy), MinX (copy), MinY (copy), Width (copy)
    return p3 * u2 + (p4 - MinX) + (p5 - MinY) * Width;
end;

function u1.Split(p6: number) -- Line: 69
    -- upvalues: u2 (copy), Width (copy), MinX (copy), MinY (copy)
    local v7 = p6 // u2;
    local v8 = p6 - v7 * u2;
    local v9 = v8 // Width;

    return v7, v8 - v9 * Width + MinX, v9 + MinY;
end;

function u1.ChunkOf(p10: number) -- Line: 76
    -- upvalues: u2 (copy), Width (copy), math_ceil_ret (copy)
    local v11 = p10 % u2;
    local v12 = v11 // Width;

    return (v11 - v12 * Width) // 8 + v12 // 8 * math_ceil_ret;
end;

function u1.ChunkCenter(p13: number) -- Line: 83
    -- upvalues: math_ceil_ret (copy), MinX (copy), MinY (copy)
    return p13 % math_ceil_ret * 8 + 4 - 0.5 + MinX, p13 // math_ceil_ret * 8 + 4 - 0.5 + MinY;
end;

function u1.ForChunkCells(p14: number, p15: number, p16: function) -- Line: 89
    -- upvalues: math_ceil_ret (copy), u2 (copy), World (copy), Width (copy)
    local v17 = p14 % math_ceil_ret;
    local v18 = p14 // math_ceil_ret;
    local v19 = p15 * u2;

    for i = v18 * 8, math.min(v18 * 8 + 8, World.Height) - 1 do
        local v20 = i;

        for i2 = v17 * 8, math.min(v17 * 8 + 8, Width) - 1 do
            p16(v19 + i2 + v20 * Width);
            local _ = i2;
        end;
    end;
end;

local function ensure(p21: table, p22: number) -- Line: 111
    local buffer_len_ret = buffer.len(p21.buf);

    if p21.pos + p22 <= buffer_len_ret then
        return;
    end;

    local buffer_create_ret = buffer.create((math.max(buffer_len_ret * 2, p21.pos + p22)));
    buffer.copy(buffer_create_ret, 0, p21.buf, 0, p21.pos);
    p21.buf = buffer_create_ret;
end;

local function writeU8(p23: table, p24: number) -- Line: 119
    -- upvalues: ensure (copy)
    ensure(p23, 1);
    buffer.writeu8(p23.buf, p23.pos, p24);
    p23.pos = p23.pos + 1;
end;

local function writeVarint(p25: table, p26: number) -- Line: 125
    -- upvalues: ensure (copy)
    while p26 >= 128 do
        ensure(p25, 1);
        buffer.writeu8(p25.buf, p25.pos, p26 % 128 + 128);
        p25.pos = p25.pos + 1;
        p26 = p26 // 128;
    end;

    ensure(p25, 1);
    buffer.writeu8(p25.buf, p25.pos, p26);
    p25.pos = p25.pos + 1;
end;

local function writeString(p27: table, p28: string) -- Line: 133
    -- upvalues: writeVarint (copy)
    local v29 = p27.intern(p28);
    p27.refs[v29] = true;
    writeVarint(p27, v29);
end;

local u30 = {};

local function writeValue(p31: table, p32: string, p33: any) -- Line: 141
    -- upvalues: writeVarint (copy), ensure (copy), u30 (copy)
    local v34 = p31.intern(p32);
    p31.refs[v34] = true;
    writeVarint(p31, v34);
    local v35 = typeof(p33);

    if p33 == nil then
        ensure(p31, 1);
        buffer.writeu8(p31.buf, p31.pos, 0);
        p31.pos = p31.pos + 1;

        return;
    end;

    if v35 == "boolean" then
        ensure(p31, 1);
        buffer.writeu8(p31.buf, p31.pos, p33 and 1 or 2);
        p31.pos = p31.pos + 1;

        return;
    end;

    if v35 == "number" then
        if p33 == math.floor(p33) and math.abs(p33) < 2147483648 then
            if p33 >= 0 then
                ensure(p31, 1);
                buffer.writeu8(p31.buf, p31.pos, 3);
                p31.pos = p31.pos + 1;
                writeVarint(p31, p33);

                return;
            end;

            ensure(p31, 1);
            buffer.writeu8(p31.buf, p31.pos, 4);
            p31.pos = p31.pos + 1;
            writeVarint(p31, -p33);

            return;
        end;

        ensure(p31, 1);
        buffer.writeu8(p31.buf, p31.pos, 5);
        p31.pos = p31.pos + 1;
        ensure(p31, 8);
        buffer.writef64(p31.buf, p31.pos, p33);
        p31.pos = p31.pos + 8;

        return;
    end;

    if v35 ~= "string" then
        if not u30[p32] then
            u30[p32] = true;
            warn((`[TileFeed] attribute {p32} is a {v35}; clients do not get it`));
        end;

        ensure(p31, 1);
        buffer.writeu8(p31.buf, p31.pos, 0);
        p31.pos = p31.pos + 1;

        return;
    end;

    ensure(p31, 1);
    buffer.writeu8(p31.buf, p31.pos, 6);
    p31.pos = p31.pos + 1;
    local v36 = p31.intern(p33);
    p31.refs[v36] = true;
    writeVarint(p31, v36);
end;

function u1.Writer(p37: number?, p38: function) -- Line: 176
    -- upvalues: u1 (copy)
    local v39 = {
        pos = 4,
        count = 0,
        buf = buffer.create(256),
        intern = p38,
        refs = {}
    };
    buffer.writeu16(v39.buf, 0, p37 or u1.DELTA);

    return v39;
end;

local function writeHead(p40: table, p41: number, p42: number) -- Line: 182
    -- upvalues: ensure (copy)
    ensure(p40, 3);
    buffer.writeu16(p40.buf, p40.pos, p41);
    buffer.writeu8(p40.buf, p40.pos + 2, p42);
    p40.pos = p40.pos + 3;
    p40.count = p40.count + 1;
end;

function u1.WriteClear(p43: table, p44: number) -- Line: 190
    -- upvalues: u1 (copy), ensure (copy)
    local CLEAR = u1.CLEAR;
    ensure(p43, 3);
    buffer.writeu16(p43.buf, p43.pos, p44);
    buffer.writeu8(p43.buf, p43.pos + 2, CLEAR);
    p43.pos = p43.pos + 3;
    p43.count = p43.count + 1;
end;

function u1.WriteSet(p45: table, p46: number, p47: table) -- Line: 195
    -- upvalues: u1 (copy), ensure (copy), writeVarint (copy), writeValue (copy)
    local SET = u1.SET;
    ensure(p45, 3);
    buffer.writeu16(p45.buf, p45.pos, p46);
    buffer.writeu8(p45.buf, p45.pos + 2, SET);
    p45.pos = p45.pos + 3;
    p45.count = p45.count + 1;
    local v48 = 0;

    for _ in pairs(p47) do
        v48 = v48 + 1;
    end;

    writeVarint(p45, v48);

    for i, v in pairs(p47) do
        writeValue(p45, i, v);
    end;
end;

function u1.WriteChange(p49: table, p50: number, p51: userdata, p52: table) -- Line: 204
    -- upvalues: u1 (copy), ensure (copy), writeVarint (copy), writeValue (copy)
    local CHANGE = u1.CHANGE;
    ensure(p49, 3);
    buffer.writeu16(p49.buf, p49.pos, p50);
    buffer.writeu8(p49.buf, p49.pos + 2, CHANGE);
    p49.pos = p49.pos + 3;
    p49.count = p49.count + 1;
    local v53 = 0;

    for _ in pairs(p52) do
        v53 = v53 + 1;
    end;

    writeVarint(p49, v53);

    for i in pairs(p52) do
        writeValue(p49, i, p51:GetAttribute(i));
    end;
end;

function u1.Finish(p54: table) -- Line: 213
    buffer.writeu16(p54.buf, 2, p54.count);
    local buffer_create_ret = buffer.create(p54.pos);
    buffer.copy(buffer_create_ret, 0, p54.buf, 0, p54.pos);

    return buffer_create_ret;
end;

function u1.Varints(p55: table) -- Line: 221
    -- upvalues: writeVarint (copy)
    local v56 = {
        pos = 0,
        count = 0,
        buf = buffer.create(#p55 * 2 + 1),

        intern = function() -- Line: 222, Name: intern
            return 0;
        end,

        refs = {}
    };

    for _, v in ipairs(p55) do
        writeVarint(v56, v);
    end;

    local buffer_create_ret = buffer.create(v56.pos);
    buffer.copy(buffer_create_ret, 0, v56.buf, 0, v56.pos);

    return buffer_create_ret;
end;

local function readVarint(p57: buffer, p58: number) -- Line: 233
    local v59 = 1;
    local v60 = 0;

    while true do
        local buffer_readu8_ret = buffer.readu8(p57, p58);
        p58 = p58 + 1;
        v60 = v60 + buffer_readu8_ret % 128 * v59;

        if buffer_readu8_ret < 128 then
            break;
        end;

        v59 = v59 * 128;
    end;

    return v60, p58;
end;

function u1.ReadStrings(p61: table, p62: table?, p63: buffer?) -- Line: 245
    if not (p62 and p63) then
        return;
    end;

    local v64 = 0;

    for _, v in ipairs(p62) do
        local v65 = 1;
        local v66 = 0;

        while true do
            local buffer_readu8_ret = buffer.readu8(p63, v64);
            v64 = v64 + 1;
            v66 = v66 + buffer_readu8_ret % 128 * v65;

            if buffer_readu8_ret < 128 then
                break;
            end;

            v65 = v65 * 128;
        end;

        p61[v66] = v;
    end;
end;

function u1.ReadHeader(p67: buffer) -- Line: 256
    return buffer.readu16(p67, 0), buffer.readu16(p67, 2);
end;

function u1.Read(p68: buffer, p69: table, p70: function) -- Line: 262
    -- upvalues: u1 (copy)
    local v71 = 4;
    local v72 = {};
    local v73 = {};

    for i = 1, buffer.readu16(p68, 2) do
        local buffer_readu16_ret = buffer.readu16(p68, v71);
        local buffer_readu8_ret = buffer.readu8(p68, v71 + 2);
        v71 = v71 + 3;
        local v74, v75;

        if buffer_readu8_ret == u1.CLEAR then
            v74 = i;
            v75 = 0;
        else
            v74 = i;
            local v76 = 1;
            v75 = 0;

            while true do
                local buffer_readu8_ret2 = buffer.readu8(p68, v71);
                v71 = v71 + 1;
                v75 = v75 + buffer_readu8_ret2 % 128 * v76;

                if buffer_readu8_ret2 < 128 then
                    break;
                end;

                v76 = v76 * 128;
            end;

            for i2 = 1, v75 do
                local v77 = i2;
                local v78 = 0;
                local v79 = 1;

                while true do
                    local buffer_readu8_ret2 = buffer.readu8(p68, v71);
                    v71 = v71 + 1;
                    v78 = v78 + buffer_readu8_ret2 % 128 * v79;

                    if buffer_readu8_ret2 < 128 then
                        break;
                    end;

                    v79 = v79 * 128;
                end;

                v72[v77] = p69[v78] or "";
                local buffer_readu8_ret2 = buffer.readu8(p68, v71);
                v71 = v71 + 1;
                local v80 = nil;

                if buffer_readu8_ret2 == 1 then
                    v80 = true;
                elseif buffer_readu8_ret2 == 2 then
                    v80 = false;
                elseif buffer_readu8_ret2 == 3 then
                    local v81 = 1;
                    v80 = 0;

                    while true do
                        local buffer_readu8_ret3 = buffer.readu8(p68, v71);
                        v71 = v71 + 1;
                        v80 = v80 + buffer_readu8_ret3 % 128 * v81;

                        if buffer_readu8_ret3 < 128 then
                            break;
                        end;

                        v81 = v81 * 128;
                    end;
                elseif buffer_readu8_ret2 == 4 then
                    local v82 = 1;
                    local v83 = 0;

                    while true do
                        local buffer_readu8_ret3 = buffer.readu8(p68, v71);
                        v71 = v71 + 1;
                        v83 = v83 + buffer_readu8_ret3 % 128 * v82;

                        if buffer_readu8_ret3 < 128 then
                            break;
                        end;

                        v82 = v82 * 128;
                    end;

                    v80 = -v83;
                elseif buffer_readu8_ret2 == 5 then
                    v80 = buffer.readf64(p68, v71);
                    v71 = v71 + 8;
                elseif buffer_readu8_ret2 == 6 then
                    local v84 = 1;
                    local v85 = 0;

                    while true do
                        local buffer_readu8_ret3 = buffer.readu8(p68, v71);
                        v71 = v71 + 1;
                        v85 = v85 + buffer_readu8_ret3 % 128 * v84;

                        if buffer_readu8_ret3 < 128 then
                            break;
                        end;

                        v84 = v84 * 128;
                    end;

                    v80 = p69[v85];
                end;

                v73[v77] = v80;
            end;
        end;

        p70(buffer_readu16_ret, buffer_readu8_ret, v75, v72, v73);
    end;
end;

return u1;