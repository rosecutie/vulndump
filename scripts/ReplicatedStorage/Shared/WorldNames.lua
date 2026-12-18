-- Decompiled with Potassium's decompiler.

local u1 = {
    Start = "START",
    Delve = "DELVE",
    Rift = "STARLIGHT",
    Hubs = table.freeze({ "START", "DELVE", "STARLIGHT", "TRADE", "FARM", "WOTD" }),
    EventWorlds = table.freeze({ "BONFIRE", "GLOOMMANOR", "CARNIVAL", "GROWCH", "GROWGANOTH" })
};
local u2 = {};

for _, v in ipairs(u1.EventWorlds) do
    u2[v] = true;
end;

function u1.Clean(p3: string) -- Line: 16
    return p3:upper():gsub("[^A-Z0-9]", ""):sub(1, 24);
end;

function u1.Valid(p4) -- Line: 20
    local v5;

    if typeof(p4) == "string" and (#p4 > 0 and #p4 <= 24) then
        v5 = p4:match("^[A-Z0-9]+$") ~= nil;
    else
        v5 = false;
    end;

    return v5;
end;

function u1.IsEventWorld(p6) -- Line: 24
    -- upvalues: u2 (copy)
    local v7;

    if typeof(p6) == "string" then
        v7 = u2[p6] == true;
    else
        v7 = false;
    end;

    return v7;
end;

function u1.SplitShard(p8) -- Line: 28
    -- upvalues: u2 (copy)
    if typeof(p8) ~= "string" then
        return nil, nil;
    end;

    local v9, v10 = p8:match("^([A-Z0-9]+)_(%d+)$");

    if not (v9 and (v10 and u2[v9])) then
        return nil, nil;
    end;

    if v10:sub(1, 1) == "0" or #v10 > 4 then
        return nil, nil;
    end;

    return v9, tonumber(v10);
end;

function u1.IsEventShard(p11) -- Line: 36
    -- upvalues: u1 (copy)
    return u1.SplitShard(p11) ~= nil;
end;

function u1.Base(p12) -- Line: 40
    -- upvalues: u1 (copy)
    return typeof(p12) ~= "string" and "" or (u1.SplitShard(p12) or p12);
end;

function u1.Enterable(p13) -- Line: 46
    -- upvalues: u1 (copy)
    return u1.Valid(p13) or u1.IsEventShard(p13);
end;

function u1.CleanInput(p14: string) -- Line: 50
    -- upvalues: u2 (copy), u1 (copy)
    local v15 = p14:upper();

    if v15:find("_", 1, true) then
        local v16, v17 = v15:match("^([^_]*)_(.*)$");

        if v16 then
            local v18 = v16:gsub("[^A-Z0-9]", "");

            if u2[v18] then
                return (v18 .. "_" .. (v17 or ""):gsub("[^0-9]", ""):gsub("^0+", ""):sub(1, 4)):sub(1, 24);
            end;
        end;
    end;

    return u1.Clean(p14);
end;

function u1.IsRiftRoom(p19) -- Line: 67
    local v20;

    if typeof(p19) == "string" then
        v20 = string.sub(p19, 1, 14) == "STARLIGHTRIFT_" and true or string.sub(p19, 1, 5) == "RIFT_";
    else
        v20 = false;
    end;

    return v20;
end;

function u1.IsDinerWorld(p21) -- Line: 72
    local v22;

    if typeof(p21) == "string" then
        v22 = string.sub(p21, 1, 13) == "FIREFLYDINER_";
    else
        v22 = false;
    end;

    return v22;
end;

function u1.IsGloomAttic(p23) -- Line: 77
    local v24;

    if typeof(p23) == "string" then
        v24 = string.sub(p23, 1, 11) == "GLOOMATTIC_";
    else
        v24 = false;
    end;

    return v24;
end;

function u1.IsTutorialWorld(p25) -- Line: 84
    local v26;

    if typeof(p25) == "string" then
        v26 = string.match(p25, "^TUTORIAL%d?_") ~= nil;
    else
        v26 = false;
    end;

    return v26;
end;

function u1.IsDungeon(p27) -- Line: 89
    local v28;

    if typeof(p27) == "string" then
        v28 = string.sub(p27, 1, 8) == "DUNGEON_";
    else
        v28 = false;
    end;

    return v28;
end;

function u1.IsTrial(p29) -- Line: 96
    local v30;

    if p29 == "ZOMBIE" then
        v30 = true;
    elseif typeof(p29) == "string" then
        v30 = p29:match("^WW[1-8]$") ~= nil and true or p29:match("^WOLFMAZE[1-9]%d%d%d%d$") ~= nil;
    else
        v30 = false;
    end;

    return v30;
end;

function u1.IsPocket(p31) -- Line: 101
    -- upvalues: u1 (copy)
    return u1.IsTrial(p31) or u1.IsRiftRoom(p31) or (u1.IsDinerWorld(p31) or u1.IsGloomAttic(p31) or (u1.IsTutorialWorld(p31) or u1.IsDungeon(p31)));
end;

function u1.Display(p32: string) -- Line: 107
    -- upvalues: u1 (copy)
    return p32:match("^WOLFMAZE[1-9]%d%d%d%d$") and "WOLF MAZE" or (p32 == u1.Delve and "Delve" or (u1.IsRiftRoom(p32) and "STARLIGHT RIFT" or (u1.IsDinerWorld(p32) and "FIREFLY DINER" or (u1.IsGloomAttic(p32) and "THE ATTIC" or (u1.IsDungeon(p32) and "DUNGEON" or p32)))));
end;

function u1.Current(p33: userdata) -- Line: 117
    local Character = p33.Character;

    if Character then
        Character = Character:GetAttribute("WorldName");
    end;

    if typeof(Character) == "string" then
        return Character;
    end;

    return nil;
end;

function u1.Folder(p34: userdata) -- Line: 123
    -- upvalues: u1 (copy)
    local v35 = u1.Current(p34);
    local Worlds = workspace:FindFirstChild("Worlds");

    if v35 and Worlds then
        return Worlds:FindFirstChild(v35);
    end;

    return nil;
end;

return u1;