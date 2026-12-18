-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TileFeedCodec = require(script.Parent.TileFeedCodec);
local TileConfig = require(script.Parent.TileConfig);
local WorldNames = require(script.Parent.WorldNames);
local u1 = {};
local World = TileConfig.World;
local MinX = World.MinX;
local u2 = World.MinX + World.Width - 1;
local MinY = World.MinY;
local u3 = World.MinY + World.Height - 1;
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;
local u4 = {};
local u5 = nil;
local u6 = 0;
local u7 = 0;
local u8 = -1;
local LocalPlayer = Players.LocalPlayer;

local function listen(u9: table, u10: function) -- Line: 105
    u9[1] = table.clone(u9[1]);
    table.insert(u9[1], u10);

    return function() -- Line: 108
        -- upvalues: u9 (copy), u10 (copy)
        local table_clone_ret = table.clone(u9[1]);
        local table_find_ret = table.find(table_clone_ret, u10);

        if table_find_ret then
            table.remove(table_clone_ret, table_find_ret);
        end;

        u9[1] = table_clone_ret;
    end;
end;

local u11 = 0;

local function fire(p12: table, ...) -- Line: 117
    -- upvalues: u11 (ref)
    for _, v in ipairs(p12[1]) do
        local success, result = pcall(v, ...);

        if not success and u11 < 20 then
            u11 = u11 + 1;
            warn("[TileIndex] listener:", result);
        end;
    end;
end;

local u13 = { {} };
local u14 = { {} };
local u15 = { {} };
local u16 = { {} };
local u17 = { {} };
local u18 = { {} };
local u19 = { {} };

function u1.Added(u20: function) -- Line: 136
    -- upvalues: u13 (copy)
    local u21 = u13;
    u21[1] = table.clone(u21[1]);
    table.insert(u21[1], u20);

    return function() -- Line: 108
        -- upvalues: u21 (copy), u20 (copy)
        local table_clone_ret = table.clone(u21[1]);
        local table_find_ret = table.find(table_clone_ret, u20);

        if table_find_ret then
            table.remove(table_clone_ret, table_find_ret);
        end;

        u21[1] = table_clone_ret;
    end;
end;

function u1.Removed(u22: function) -- Line: 141
    -- upvalues: u14 (copy)
    local u23 = u14;
    u23[1] = table.clone(u23[1]);
    table.insert(u23[1], u22);

    return function() -- Line: 108
        -- upvalues: u23 (copy), u22 (copy)
        local table_clone_ret = table.clone(u23[1]);
        local table_find_ret = table.find(table_clone_ret, u22);

        if table_find_ret then
            table.remove(table_clone_ret, table_find_ret);
        end;

        u23[1] = table_clone_ret;
    end;
end;

function u1.Changed(u24: function) -- Line: 146
    -- upvalues: u15 (copy)
    local u25 = u15;
    u25[1] = table.clone(u25[1]);
    table.insert(u25[1], u24);

    return function() -- Line: 108
        -- upvalues: u25 (copy), u24 (copy)
        local table_clone_ret = table.clone(u25[1]);
        local table_find_ret = table.find(table_clone_ret, u24);

        if table_find_ret then
            table.remove(table_clone_ret, table_find_ret);
        end;

        u25[1] = table_clone_ret;
    end;
end;

function u1.WorldChanged(u26: function) -- Line: 151
    -- upvalues: u16 (copy)
    local u27 = u16;
    u27[1] = table.clone(u27[1]);
    table.insert(u27[1], u26);

    return function() -- Line: 108
        -- upvalues: u27 (copy), u26 (copy)
        local table_clone_ret = table.clone(u27[1]);
        local table_find_ret = table.find(table_clone_ret, u26);

        if table_find_ret then
            table.remove(table_clone_ret, table_find_ret);
        end;

        u27[1] = table_clone_ret;
    end;
end;

function u1.PileAdded(u28: function) -- Line: 156
    -- upvalues: u17 (copy)
    local u29 = u17;
    u29[1] = table.clone(u29[1]);
    table.insert(u29[1], u28);

    return function() -- Line: 108
        -- upvalues: u29 (copy), u28 (copy)
        local table_clone_ret = table.clone(u29[1]);
        local table_find_ret = table.find(table_clone_ret, u28);

        if table_find_ret then
            table.remove(table_clone_ret, table_find_ret);
        end;

        u29[1] = table_clone_ret;
    end;
end;

function u1.PileChanged(u30: function) -- Line: 161
    -- upvalues: u18 (copy)
    local u31 = u18;
    u31[1] = table.clone(u31[1]);
    table.insert(u31[1], u30);

    return function() -- Line: 108
        -- upvalues: u31 (copy), u30 (copy)
        local table_clone_ret = table.clone(u31[1]);
        local table_find_ret = table.find(table_clone_ret, u30);

        if table_find_ret then
            table.remove(table_clone_ret, table_find_ret);
        end;

        u31[1] = table_clone_ret;
    end;
end;

function u1.PileRemoved(u32: function) -- Line: 166
    -- upvalues: u19 (copy)
    local u33 = u19;
    u33[1] = table.clone(u33[1]);
    table.insert(u33[1], u32);

    return function() -- Line: 108
        -- upvalues: u33 (copy), u32 (copy)
        local table_clone_ret = table.clone(u33[1]);
        local table_find_ret = table.find(table_clone_ret, u32);

        if table_find_ret then
            table.remove(table_clone_ret, table_find_ret);
        end;

        u33[1] = table_clone_ret;
    end;
end;

local u34 = {};
u34.__index = u34;

function u34.GetAttribute(p35: table, p36: string) -- Line: 177
    local v37 = p35.attributes[p36];
    local v38 = v37 == nil and p35.own;

    if v38 then
        return v38[p36];
    end;

    return v37;
end;

function u34.SetAttribute(p39: table, p40: string, p41: any) -- Line: 186
    -- upvalues: u5 (ref), fire (copy), u15 (copy)
    local own = p39.own;

    if not own then
        own = {};
        p39.own = own;
    end;

    own[p40] = p41;

    if p39.alive and p39.world == u5 then
        fire(u15, p39, p40);
    end;
end;

local function place(p42: table, p43: number, p44: number, p45: number, p46: number?) -- Line: 196
    -- upvalues: TileConfig (copy), TileFeedCodec (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy)
    local v47, v48;

    if p43 == 1 then
        v47 = p42.planeZ + TileConfig.BACKGROUND_Z_OFFSET;
        v48 = TileConfig.BACKGROUND_DEPTH;
    elseif p43 == 2 then
        v47 = p42.planeZ + TileFeedCodec.WATER_Z;
        v48 = TileFeedCodec.WATER_DEPTH;
    else
        v47 = p42.planeZ;
        v48 = TileConfig.FOREGROUND_DEPTH;

        if p46 == TileFeedCodec.DISPLAY_BOX then
            v47 = v47 + TileFeedCodec.DISPLAY_BOX_Z;
        end;
    end;

    return Vector3.new(p44 * TILE_SIZE_X, p45 * TILE_SIZE_Y, v47), math.round((v47 + v48 / 2) * 1000) / 1000;
end;

local function makeTile(p49: table, p50: number, p51: number, p52: table, p53: table) -- Line: 209
    -- upvalues: TileFeedCodec (copy), place (copy), u34 (copy)
    local v54, v55, v56 = TileFeedCodec.Split(p50);
    local v57 = {};

    for i = 1, p51 do
        local v58 = p53[i];
        local v59;

        if v58 == nil then
            v59 = i;
        else
            v57[p52[i]] = v58;
            v59 = i;
        end;
    end;

    local ItemId = v57.ItemId;

    if typeof(ItemId) ~= "number" then
        ItemId = nil;
    end;

    local v60, v61 = place(p49, v54, v55, v56, ItemId);
    local v62 = {
        alive = true,
        own = nil,
        Name = `Tile_{v55}_{v56}`,
        layer = TileFeedCodec.LAYERS[v54 + 1],
        code = v54,
        x = v55,
        y = v56,
        cell = p50,
        id = ItemId,
        Position = v60,
        faceZ = v61,
        world = p49,
        attributes = v57
    };

    return setmetatable(v62, u34);
end;

local function removeTile(p63: table, p64: table) -- Line: 227
    -- upvalues: u5 (ref), u6 (ref), fire (copy), u14 (copy)
    p64.alive = false;
    p63.tiles[p64.cell] = nil;
    p63.count = p63.count - 1;

    if p63 == u5 then
        u6 = u6 + 1;
        fire(u14, p64);
    end;
end;

local function applyCell(p65: table, p66: boolean, p67: number, p68: number, p69: number, p70: table, p71: table) -- Line: 237
    -- upvalues: TileFeedCodec (copy), u5 (ref), fire (copy), u15 (copy), u6 (ref), u14 (copy), makeTile (copy), u13 (copy)
    if p66 and not (p65.complete or p65.received[TileFeedCodec.ChunkOf(p67)]) then
        return;
    end;

    local tiles = p65.tiles;
    local v72 = tiles[p67];

    if p68 ~= TileFeedCodec.CHANGE then
        if v72 then
            v72.alive = false;
            p65.tiles[v72.cell] = nil;
            p65.count = p65.count - 1;

            if p65 == u5 then
                u6 = u6 + 1;
                fire(u14, v72);
            end;
        end;

        if p68 == TileFeedCodec.SET then
            local v73 = makeTile(p65, p67, p69, p70, p71);
            tiles[p67] = v73;
            p65.count = p65.count + 1;

            if p65 == u5 then
                u6 = u6 + 1;
                fire(u13, v73);
            end;
        end;

        return;
    end;

    if not v72 then
        return;
    end;

    v72.predicted = nil;
    local attributes = v72.attributes;

    for i = 1, p69 do
        local v74 = p70[i];
        attributes[v74] = p71[i];
        local v75;

        if v74 == "ItemId" then
            local v76 = p71[i];

            if typeof(v76) ~= "number" then
                v76 = nil;
            end;

            v72.id = v76;
            v75 = i;
        else
            v75 = i;
        end;
    end;

    if p65 == u5 then
        for i = 1, p69 do
            fire(u15, v72, p70[i]);
            local _ = i;
        end;
    end;
end;

local u77 = {};
u77.__index = u77;

function u77.GetAttribute(p78: table, p79: string) -- Line: 281
    return p78.attributes[p79];
end;

local function applyPiles(p80: table, p81: table) -- Line: 288
    -- upvalues: u5 (ref), fire (copy), u18 (copy), u77 (copy), u17 (copy), u19 (copy)
    local piles = p80.piles;
    local v82 = p80 == u5;

    for _, v in ipairs(p81) do
        if typeof(v) == "table" and typeof(v[2]) == "number" then
            local v83 = v[1];
            local v84 = v[2];
            local v85 = piles[v84];

            if v83 == "a" then
                local v86 = typeof(v[7]) ~= "table" and {} or v[7];

                if v85 then
                    local v87 = v[6];
                    v85.Position = v[5];
                    v85.Size = v87;
                    local attributes = v85.attributes;
                    v85.attributes = v86;

                    if v82 then
                        for i in pairs(attributes) do
                            if v86[i] == nil then
                                fire(u18, v85, i);
                            end;
                        end;

                        for i, v2 in pairs(v86) do
                            if attributes[i] ~= v2 then
                                fire(u18, v85, i);
                            end;
                        end;
                    end;
                elseif typeof(v[5]) == "Vector3" and typeof(v[6]) == "Vector3" then
                    local v88 = {
                        alive = true,
                        uid = v84,
                        kind = tostring(v[3]),
                        Name = tostring(v[4]),
                        Position = v[5],
                        Size = v[6],
                        attributes = v86
                    };
                    local v89 = setmetatable(v88, u77);
                    piles[v84] = v89;

                    if v82 then
                        fire(u17, v89);
                    end;
                end;
            elseif v83 == "s" then
                if v85 and (typeof(v[3]) == "string" and v85.attributes[v[3]] ~= v[4]) then
                    v85.attributes[v[3]] = v[4];

                    if v82 then
                        fire(u18, v85, v[3]);
                    end;
                end;
            elseif v83 == "r" and v85 then
                piles[v84] = nil;
                v85.alive = false;

                if v82 then
                    fire(u19, v85);
                end;
            end;
        end;
    end;
end;

local function readMessage(u90: table, p91: table) -- Line: 332
    -- upvalues: applyPiles (copy), TileFeedCodec (copy), applyCell (copy)
    local v92 = p91[1];

    if v92 == "piles" then
        applyPiles(u90, p91[2]);

        return;
    end;

    if v92 == "cells" then
        local v93 = p91[2];
        local v94 = TileFeedCodec.ReadHeader(v93);
        local u95 = v94 == TileFeedCodec.DELTA;
        TileFeedCodec.Read(v93, u90.strings, function(p96, p97, p98, p99, p100) -- Line: 340
            -- upvalues: applyCell (ref), u90 (copy), u95 (copy)
            applyCell(u90, u95, p96, p97, p98, p99, p100);
        end);

        if not (u95 or u90.received[v94]) then
            u90.received[v94] = true;
            u90.receivedCount = u90.receivedCount + 1;
        end;
    elseif v92 == "end" then
        u90.complete = true;
    end;
end;

local function forget(p101: table) -- Line: 356
    -- upvalues: u4 (copy)
    p101.dropped = true;
    u4[p101.id] = nil;
    table.clear(p101.queue);

    for _, v in pairs(p101.tiles) do
        v.alive = false;
    end;

    for _, v in pairs(p101.piles) do
        v.alive = false;
    end;
end;

local function newest(p102: string?) -- Line: 366
    -- upvalues: u4 (copy)
    if not p102 then
        return nil;
    end;

    local v103 = nil;

    for _, v in pairs(u4) do
        if v.Name == p102 and (v103 == nil or v.id > v103.id) then
            v103 = v;
        end;
    end;

    return v103;
end;

local function sync() -- Line: 376
    -- upvalues: u8 (ref), u7 (ref), newest (copy), WorldNames (copy), LocalPlayer (copy), u5 (ref), u6 (ref), fire (copy), u16 (copy)
    if u8 == u7 then
        return;
    end;

    u8 = u7;
    local v104 = newest(WorldNames.Current(LocalPlayer));

    if v104 ~= u5 then
        local v105 = u5;
        u5 = v104;
        u6 = u6 + 1;
        fire(u16, v104, v105);
    end;
end;

local function onFeed(p106: number, p107: string, p108: any, p109: any, p110: any) -- Line: 388
    -- upvalues: u4 (copy), forget (copy), u8 (ref), u7 (ref), newest (copy), WorldNames (copy), LocalPlayer (copy), u5 (ref), u6 (ref), fire (copy), u16 (copy), TileFeedCodec (copy)
    if typeof(p106) ~= "number" or typeof(p107) ~= "string" then
        return;
    end;

    if p107 ~= "begin" then
        if p107 == "drop" then
            local v111 = u4[p106];

            if v111 then
                forget(v111);
                u8 = -1;

                if u8 == u7 then
                    return;
                end;

                u8 = u7;
                local v112 = newest(WorldNames.Current(LocalPlayer));

                if v112 ~= u5 then
                    local v113 = u5;
                    u5 = v112;
                    u6 = u6 + 1;
                    fire(u16, v112, v113);

                    return;
                end;
            end;
        else
            local v114 = u4[p106];

            if not v114 then
                return;
            end;

            if p107 == "cells" then
                if typeof(p108) ~= "buffer" then
                    return;
                end;

                local ReadStrings = TileFeedCodec.ReadStrings;
                local strings = v114.strings;

                if typeof(p109) ~= "table" then
                    p109 = nil;
                end;

                if typeof(p110) ~= "buffer" then
                    p110 = nil;
                end;

                ReadStrings(strings, p109, p110);
                table.insert(v114.queue, { p107, p108 });

                return;
            end;

            if p107 == "end" then
                v114.ended = true;
                table.insert(v114.queue, { p107 });

                return;
            end;

            if p107 == "piles" and typeof(p108) == "table" then
                table.insert(v114.queue, { p107, p108 });
            end;
        end;

        return;
    end;

    local v115 = u4[p106];

    if v115 then
        forget(v115);
    end;

    u4[p106] = {
        count = 0,
        receivedCount = 0,
        ended = false,
        complete = false,
        dropped = false,
        id = p106,
        Name = tostring(p108),
        planeZ = tonumber(p109) or 0,
        tiles = {},
        received = {},
        strings = {},
        queue = {},
        piles = {}
    };
    u8 = -1;
end;

local function step() -- Line: 422
    -- upvalues: u7 (ref), u8 (ref), newest (copy), WorldNames (copy), LocalPlayer (copy), u5 (ref), u6 (ref), fire (copy), u16 (copy), u4 (copy), readMessage (copy)
    u7 = u7 + 1;

    if u8 ~= u7 then
        u8 = u7;
        local v116 = newest(WorldNames.Current(LocalPlayer));

        if v116 ~= u5 then
            local v117 = u5;
            u5 = v116;
            u6 = u6 + 1;
            fire(u16, v116, v117);
        end;
    end;

    local v118 = false;

    for _, v in pairs(u4) do
        if not v.complete then
            v118 = true;
        end;
    end;

    local u119 = os.clock() + (v118 and 0.008 or 0.002);
    local u120 = 0;

    local function drain(p121: table) -- Line: 431
        -- upvalues: u120 (ref), u119 (copy), readMessage (ref)
        local queue = p121.queue;
        local v122 = 1;

        while v122 <= #queue and (u120 == 0 or os.clock() < u119) do
            readMessage(p121, queue[v122]);
            v122 = v122 + 1;
            u120 = u120 + 1;

            if p121.dropped then
                return;
            end;
        end;

        if v122 > 1 then
            local v123 = #queue;
            table.move(queue, v122, v123, 1);

            for i = v123, v123 - v122 + 2, -1 do
                queue[i] = nil;
                local _ = i;
            end;
        end;
    end;

    local v124 = u5;

    if v124 and #v124.queue > 0 then
        drain(v124);
    end;

    for _, v in pairs(u4) do
        if v ~= v124 and (#v.queue > 0 and os.clock() < u119) then
            drain(v);
        end;
    end;
end;

if RunService:IsClient() then
    task.spawn(function() -- Line: 456
        -- upvalues: ReplicatedStorage (copy), onFeed (copy)
        ReplicatedStorage:WaitForChild("Events"):WaitForChild("TileFeed").OnClientEvent:Connect(onFeed);
    end);
    RunService.Heartbeat:Connect(step);
end;

local function inside(p125: number, p126: number) -- Line: 468
    -- upvalues: MinX (copy), u2 (copy), MinY (copy), u3 (copy)
    local v127;

    if MinX <= p125 and (p125 <= u2 and (MinY <= p126 and (p126 <= u3 and p125 % 1 == 0))) then
        v127 = p126 % 1 == 0;
    else
        v127 = false;
    end;

    return v127;
end;

function u1.Predict(p128: string, p129: number, p130: number, p131: table) -- Line: 476
    -- upvalues: u5 (ref), TileFeedCodec (copy), MinX (copy), u2 (copy), MinY (copy), u3 (copy), makeTile (copy), u6 (ref), fire (copy), u13 (copy)
    local v132 = u5;
    local v133 = TileFeedCodec.LAYER_CODE[p128];

    if v132 and v133 ~= nil then
        local v134;

        if MinX <= p129 and (p129 <= u2 and (MinY <= p130 and (p130 <= u3 and p129 % 1 == 0))) then
            v134 = p130 % 1 == 0;
        else
            v134 = false;
        end;

        if v134 then
            local v135 = TileFeedCodec.Cell(v133, p129, p130);

            if v132.tiles[v135] or not (v132.complete or v132.received[TileFeedCodec.ChunkOf(v135)]) then
                return nil;
            end;

            local v136 = {};
            local v137 = {};

            for i, v in pairs(p131) do
                table.insert(v136, i);
                table.insert(v137, v);
            end;

            local v138 = makeTile(v132, v135, #v136, v136, v137);
            v138.predicted = true;
            v132.tiles[v135] = v138;
            v132.count = v132.count + 1;
            u6 = u6 + 1;
            fire(u13, v138);

            return v138;
        end;
    end;

    return nil;
end;

function u1.Unpredict(p139: table) -- Line: 497
    -- upvalues: u5 (ref), u6 (ref), fire (copy), u14 (copy)
    local world = p139.world;

    if not (p139.predicted and (p139.alive and (not world.dropped and world.tiles[p139.cell] == p139))) then
        return false;
    end;

    p139.alive = false;
    world.tiles[p139.cell] = nil;
    world.count = world.count - 1;

    if world == u5 then
        u6 = u6 + 1;
        fire(u14, p139);
    end;

    return true;
end;

function u1.At(p140: string, p141: number, p142: number) -- Line: 505
    -- upvalues: u8 (ref), u7 (ref), newest (copy), WorldNames (copy), LocalPlayer (copy), u5 (ref), u6 (ref), fire (copy), u16 (copy), TileFeedCodec (copy), MinX (copy), u2 (copy), MinY (copy), u3 (copy)
    if u8 ~= u7 then
        u8 = u7;
        local v143 = newest(WorldNames.Current(LocalPlayer));

        if v143 ~= u5 then
            local v144 = u5;
            u5 = v143;
            u6 = u6 + 1;
            fire(u16, v143, v144);
        end;
    end;

    local v145 = u5;
    local v146 = TileFeedCodec.LAYER_CODE[p140];

    if v145 and v146 then
        local v147;

        if MinX <= p141 and (p141 <= u2 and (MinY <= p142 and (p142 <= u3 and p141 % 1 == 0))) then
            v147 = p142 % 1 == 0;
        else
            v147 = false;
        end;

        if v147 then
            return v145.tiles[TileFeedCodec.Cell(v146, p141, p142)];
        end;
    end;

    return nil;
end;

function u1.Get(p148: table, p149: string, p150: number, p151: number) -- Line: 514
    -- upvalues: TileFeedCodec (copy), MinX (copy), u2 (copy), MinY (copy), u3 (copy)
    local v152 = TileFeedCodec.LAYER_CODE[p149];

    if v152 then
        local v153;

        if MinX <= p150 and (p150 <= u2 and (MinY <= p151 and (p151 <= u3 and p150 % 1 == 0))) then
            v153 = p151 % 1 == 0;
        else
            v153 = false;
        end;

        if v153 then
            return p148.tiles[TileFeedCodec.Cell(v152, p150, p151)];
        end;
    end;

    return nil;
end;

function u1.Version() -- Line: 521
    -- upvalues: u8 (ref), u7 (ref), newest (copy), WorldNames (copy), LocalPlayer (copy), u5 (ref), u6 (ref), fire (copy), u16 (copy)
    if u8 ~= u7 then
        u8 = u7;
        local v154 = newest(WorldNames.Current(LocalPlayer));

        if v154 ~= u5 then
            local v155 = u5;
            u5 = v154;
            u6 = u6 + 1;
            fire(u16, v154, v155);
        end;
    end;

    return u6;
end;

function u1.Current() -- Line: 527
    -- upvalues: u8 (ref), u7 (ref), newest (copy), WorldNames (copy), LocalPlayer (copy), u5 (ref), u6 (ref), fire (copy), u16 (copy)
    if u8 ~= u7 then
        u8 = u7;
        local v156 = newest(WorldNames.Current(LocalPlayer));

        if v156 ~= u5 then
            local v157 = u5;
            u5 = v156;
            u6 = u6 + 1;
            fire(u16, v156, v157);
        end;
    end;

    return u5;
end;

function u1.World() -- Line: 534
    -- upvalues: u8 (ref), u7 (ref), newest (copy), WorldNames (copy), LocalPlayer (copy), u5 (ref), u6 (ref), fire (copy), u16 (copy)
    if u8 ~= u7 then
        u8 = u7;
        local v158 = newest(WorldNames.Current(LocalPlayer));

        if v158 ~= u5 then
            local v159 = u5;
            u5 = v158;
            u6 = u6 + 1;
            fire(u16, v158, v159);
        end;
    end;

    if u5 then
        return WorldNames.Folder(LocalPlayer);
    end;

    return nil;
end;

function u1.Find(p160: string) -- Line: 540
    -- upvalues: newest (copy)
    return newest(p160);
end;

function u1.Progress(p161: table) -- Line: 546
    -- upvalues: TileFeedCodec (copy)
    return p161.complete and 1 or math.min(p161.receivedCount / TileFeedCodec.CHUNK_COUNT, 0.99);
end;

function u1.Arrived(p162: table, p163: number, p164: number, p165: number, p166: number) -- Line: 553
    -- upvalues: MinX (copy), u2 (copy), MinY (copy), u3 (copy), TileFeedCodec (copy)
    if p162.complete then
        return true;
    end;

    local math_floor_ret = math.floor(p163);
    local math_max_ret = math.max(math_floor_ret, MinX);
    local math_ceil_ret = math.ceil(p164);
    local math_min_ret = math.min(math_ceil_ret, u2);
    local math_floor_ret2 = math.floor(p165);
    local math_max_ret2 = math.max(math_floor_ret2, MinY);
    local math_ceil_ret2 = math.ceil(p166);
    local math_min_ret2 = math.min(math_ceil_ret2, u3);

    if math_min_ret < math_max_ret or math_min_ret2 < math_max_ret2 then
        return true;
    end;

    for i = (math_max_ret - MinX) // TileFeedCodec.CHUNK, (math_min_ret - MinX) // TileFeedCodec.CHUNK do
        local v167 = i;

        for i2 = (math_max_ret2 - MinY) // TileFeedCodec.CHUNK, (math_min_ret2 - MinY) // TileFeedCodec.CHUNK do
            if not p162.received[v167 + i2 * TileFeedCodec.CHUNKS_X] then
                return false;
            end;

            local _ = i2;
        end;
    end;

    return true;
end;

function u1.Ready(p168: string?) -- Line: 566
    -- upvalues: newest (copy), u1 (copy)
    local v169;

    if p168 then
        v169 = newest(p168);
    else
        v169 = u1.Current();
    end;

    local v170;

    if v169 == nil then
        v170 = false;
    else
        v170 = v169.complete;
    end;

    return v170;
end;

function u1.ForEach(p171: function, p172: table?, p173: string?) -- Line: 572
    -- upvalues: u1 (copy), TileFeedCodec (copy)
    local v174 = p172 or u1.Current();

    if not v174 then
        return;
    end;

    local v175;

    if p173 then
        v175 = TileFeedCodec.LAYER_CODE[p173];
    else
        v175 = nil;
    end;

    for _, v in pairs(v174.tiles) do
        if v175 == nil or v.code == v175 then
            p171(v);
        end;
    end;
end;

function u1.Piles() -- Line: 583
    -- upvalues: u8 (ref), u7 (ref), newest (copy), WorldNames (copy), LocalPlayer (copy), u5 (ref), u6 (ref), fire (copy), u16 (copy)
    if u8 ~= u7 then
        u8 = u7;
        local v176 = newest(WorldNames.Current(LocalPlayer));

        if v176 ~= u5 then
            local v177 = u5;
            u5 = v176;
            u6 = u6 + 1;
            fire(u16, v176, v177);
        end;
    end;

    return not u5 and {} or u5.piles;
end;

function u1.Count() -- Line: 588
    -- upvalues: u4 (copy)
    local v178 = 0;

    for _, v in pairs(u4) do
        v178 = v178 + v.count;
    end;

    return v178;
end;

return u1;