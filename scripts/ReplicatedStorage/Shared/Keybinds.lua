-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local ClientSettings = require(script.Parent.ClientSettings);
local Enum_KeyCode = Enum.KeyCode;
local u1 = {
    {
        id = "Left",
        code = "L",
        name = "Move left",
        defaults = { Enum_KeyCode.A, Enum_KeyCode.Left }
    },
    {
        id = "Right",
        code = "R",
        name = "Move right",
        defaults = { Enum_KeyCode.D, Enum_KeyCode.Right }
    },
    {
        id = "Jump",
        code = "J",
        name = "Jump",
        defaults = { Enum_KeyCode.Space, Enum_KeyCode.W, Enum_KeyCode.Up }
    },
    {
        id = "Down",
        code = "B",
        name = "Move down",
        defaults = { Enum_KeyCode.S, Enum_KeyCode.Down }
    },
    {
        id = "Sit",
        code = "S",
        name = "Sit",
        defaults = { Enum_KeyCode.LeftShift, Enum_KeyCode.RightShift }
    },
    {
        id = "Punch",
        code = "P",
        name = "Punch",
        defaults = { Enum_KeyCode.F }
    },
    {
        id = "Door",
        code = "D",
        name = "Enter door",
        defaults = { Enum_KeyCode.E, Enum_KeyCode.Return, Enum_KeyCode.KeypadEnter }
    },
    {
        id = "Inventory",
        code = "I",
        name = "Inventory",
        defaults = { Enum_KeyCode.I }
    },
    {
        id = "Wrench",
        code = "W",
        name = "Fist / wrench",
        defaults = { Enum_KeyCode.Tab }
    },
    {
        id = "Layer",
        code = "Y",
        name = "Switch layer",
        defaults = { Enum_KeyCode.Q }
    },
    {
        id = "ZoomIn",
        code = "Z",
        name = "Zoom in",
        defaults = { Enum_KeyCode.Equals, Enum_KeyCode.KeypadPlus }
    },
    {
        id = "ZoomOut",
        code = "X",
        name = "Zoom out",
        defaults = { Enum_KeyCode.Minus, Enum_KeyCode.KeypadMinus }
    },
    {
        id = "Talk",
        code = "T",
        name = "Push to talk",
        defaults = { Enum_KeyCode.V }
    },
    {
        id = "FireflyForm",
        code = "M",
        name = "Firefly form",
        defaults = { Enum_KeyCode.G }
    },
    {
        id = "DAttack",
        code = "a",
        name = "Attack",
        group = "Dungeon",
        defaults = { Enum_KeyCode.F, Enum_KeyCode.J }
    },
    {
        id = "DDash",
        code = "h",
        name = "Dash",
        group = "Dungeon",
        defaults = { Enum_KeyCode.LeftShift, Enum_KeyCode.RightShift, Enum_KeyCode.Q }
    },
    {
        id = "DSpecial",
        code = "u",
        name = "Special skill",
        group = "Dungeon",
        defaults = { Enum_KeyCode.R }
    },
    {
        id = "DFlask",
        code = "f",
        name = "Flask",
        group = "Dungeon",
        defaults = { Enum_KeyCode.H, Enum_KeyCode.G }
    },
    {
        id = "DPetSkill",
        code = "k",
        name = "Pet skill",
        group = "Dungeon",
        defaults = { Enum_KeyCode.E }
    },
    {
        id = "DPetBurst",
        code = "b",
        name = "Pet burst",
        group = "Dungeon",
        defaults = { Enum_KeyCode.T }
    },
    {
        id = "DPet1",
        code = "o",
        name = "Pet 1",
        group = "Dungeon",
        defaults = { Enum_KeyCode.One }
    },
    {
        id = "DPet2",
        code = "w",
        name = "Pet 2",
        group = "Dungeon",
        defaults = { Enum_KeyCode.Two }
    },
    {
        id = "DPet3",
        code = "e",
        name = "Pet 3",
        group = "Dungeon",
        defaults = { Enum_KeyCode.Three }
    },
    {
        id = "DPetCycle",
        code = "c",
        name = "Next pet",
        group = "Dungeon",
        defaults = { Enum_KeyCode.X }
    },
    {
        id = "DFireflyUlt",
        code = "z",
        name = "Firefly Ignite",
        group = "Dungeon",
        defaults = { Enum_KeyCode.Z }
    }
};

for _, v in ipairs(u1) do
    if v.group == nil then
        v.group = "World";
    end;
end;

local u2 = {
    [Enum_KeyCode.Escape] = "Escape opens the Roblox menu.",
    [Enum_KeyCode.Backspace] = "Backspace clears a key.",
    [Enum_KeyCode.Delete] = "Delete clears a key.",
    [Enum_KeyCode.F9] = "F9 is the developer console.",
    [Enum_KeyCode.F11] = "F11 is fullscreen.",
    [Enum_KeyCode.F12] = "F12 is taken by Roblox.",
    [Enum_KeyCode.Unknown] = "That key can\'t be used."
};
local u3 = {};
local u4 = { "Left", "Right", "Jump", "Down" };

for i = Enum_KeyCode.One.Value, Enum_KeyCode.Nine.Value do
    local v5 = i;

    for _, v in ipairs(Enum.KeyCode:GetEnumItems()) do
        if v.Value == v5 then
            u3[v] = true;
        end;
    end;
end;

local function reservedFor(p6: string, p7: any) -- Line: 76
    -- upvalues: u2 (copy), u3 (copy)
    if u2[p7] then
        return u2[p7];
    end;

    return p6 == "World" and u3[p7] and "1-9 pick hotbar slots." or nil;
end;

local u8 = {};
local u9 = {};
local u10 = {
    Space = "Space",
    Return = "Enter",
    KeypadEnter = "Num Enter",
    Tab = "Tab",
    Left = "Left Arrow",
    Right = "Right Arrow",
    Up = "Up Arrow",
    Down = "Down Arrow",
    Equals = "=",
    Minus = "-",
    KeypadPlus = "Num +",
    KeypadMinus = "Num -",
    KeypadMultiply = "Num *",
    KeypadDivide = "Num /",
    KeypadPeriod = "Num .",
    LeftShift = "L Shift",
    RightShift = "R Shift",
    LeftControl = "L Ctrl",
    RightControl = "R Ctrl",
    LeftAlt = "L Alt",
    RightAlt = "R Alt",
    CapsLock = "Caps Lock",
    Backquote = "`",
    Comma = ",",
    Period = ".",
    Slash = "/",
    Semicolon = ";",
    Quote = "\'",
    LeftBracket = "[",
    RightBracket = "]",
    BackSlash = "\\",
    PageUp = "Page Up",
    PageDown = "Page Down",
    Insert = "Insert",
    Home = "Home",
    End = "End",
    Zero = "0",
    One = "1",
    Two = "2",
    Three = "3",
    Four = "4",
    Five = "5",
    Six = "6",
    Seven = "7",
    Eight = "8",
    Nine = "9"
};
local u11 = {
    Actions = u1,
    MAX_KEYS = 3
};

for _, v in ipairs(u1) do
    u8[v.id] = v;
    u9[v.code] = v;
end;

local u12 = {};

for _, v in ipairs(Enum.KeyCode:GetEnumItems()) do
    u12[v.Value] = v;
end;

local u13 = {};
local u14 = {
    World = {},
    Dungeon = {}
};
local World = u14.World;
local BindableEvent = Instance.new("BindableEvent");
u11.Changed = BindableEvent.Event;

local function rebuildOwners() -- Line: 117
    -- upvalues: u14 (copy), u1 (copy), u13 (copy)
    table.clear(u14.World);
    table.clear(u14.Dungeon);

    for _, v in ipairs(u1) do
        local v15 = u13[v.id];
        local v16 = u14[v.group];
        local v17 = v;
        local v18 = 1;

        while v18 <= #v15 do
            if v16[v15[v18]] then
                table.remove(v15, v18);
            else
                v16[v15[v18]] = v17.id;
                v18 = v18 + 1;
            end;
        end;
    end;
end;

local function load() -- Line: 135
    -- upvalues: u1 (copy), u13 (copy), ClientSettings (copy), u9 (copy), u12 (copy), u2 (copy), u3 (copy), u11 (copy), rebuildOwners (copy)
    for _, v in ipairs(u1) do
        u13[v.id] = table.clone(v.defaults);
    end;

    local v19 = ClientSettings.Get("k");

    if typeof(v19) == "string" then
        for i in v19:gmatch("[^,]+") do
            local v20 = u9[i:sub(1, 1)];

            if v20 then
                local v21 = {};

                for i2 in i:sub(2):gmatch("%d+") do
                    local v22 = u12[tonumber(i2)];

                    if v22 then
                        local group = v20.group;
                        local v23;

                        if u2[v22] then
                            v23 = u2[v22];
                        else
                            v23 = group == "World" and u3[v22] and "1-9 pick hotbar slots." or nil;
                        end;

                        if not (v23 or (#v21 >= u11.MAX_KEYS or table.find(v21, v22))) then
                            table.insert(v21, v22);
                        end;
                    end;
                end;

                u13[v20.id] = v21;
            end;
        end;
    end;

    rebuildOwners();
end;

local function sameKeys(p24: table, p25: table) -- Line: 155
    if #p24 ~= #p25 then
        return false;
    end;

    for i, v in ipairs(p24) do
        if p25[i] ~= v then
            return false;
        end;
    end;

    return true;
end;

local function save() -- Line: 163
    -- upvalues: rebuildOwners (copy), u1 (copy), u13 (copy), ClientSettings (copy)
    rebuildOwners();
    local v26 = {};

    for _, v in ipairs(u1) do
        local v27 = u13[v.id];
        local defaults = v.defaults;
        local v28, v29;

        if #v27 == #defaults then
            v28 = v;
            v29 = true;

            for i, v2 in ipairs(v27) do
                if defaults[i] ~= v2 then
                    v29 = false;
                    break;
                end;
            end;
        else
            v28 = v;
            v29 = false;
        end;

        if not v29 then
            local v30 = {};

            for _, v2 in ipairs(v27) do
                local v31 = tostring(v2.Value);
                table.insert(v30, v31);
            end;

            local v32 = v28.code .. table.concat(v30, ".");
            table.insert(v26, v32);
        end;
    end;

    ClientSettings.Set("k", table.concat(v26, ","));
end;

function u11.Info(p33: string) -- Line: 177
    -- upvalues: u8 (copy)
    return u8[p33];
end;

function u11.Keys(p34: string) -- Line: 182
    -- upvalues: u13 (copy)
    return u13[p34];
end;

function u11.Matches(p35: string, p36: any) -- Line: 186
    -- upvalues: u8 (copy), u14 (copy)
    local v37 = u8[p35];
    local v38;

    if v37 == nil then
        v38 = false;
    else
        v38 = u14[v37.group][p36] == p35;
    end;

    return v38;
end;

function u11.IsDefault(p39: string) -- Line: 192
    -- upvalues: u8 (copy), u13 (copy)
    local v40 = u8[p39];
    local v41;

    if v40 == nil then
        v41 = false;
    else
        local v42 = u13[p39];
        local defaults = v40.defaults;

        if #v42 ~= #defaults then
            return false;
        end;

        for i, v in ipairs(v42) do
            if defaults[i] ~= v then
                return false;
            end;
        end;

        v41 = true;
    end;

    return v41;
end;

local u43 = {
    LeftShift = "SHF",
    RightShift = "SHF",
    Space = "SPC",
    Tab = "TAB",
    Return = "ENT",
    KeypadEnter = "ENT",
    LeftControl = "CTL",
    RightControl = "CTL",
    LeftAlt = "ALT",
    RightAlt = "ALT",
    CapsLock = "CAP",
    Left = "<",
    Right = ">",
    Up = "UP",
    Down = "DN",
    PageUp = "PGU",
    PageDown = "PGD",
    Insert = "INS",
    Home = "HOM",
    End = "END"
};

function u11.Short(p44: string) -- Line: 204
    -- upvalues: u13 (copy), u43 (copy), u11 (copy)
    local v45 = u13[p44] and u13[p44][1];

    return not v45 and "" or (u43[v45.Name] or string.upper(u11.KeyName(v45)):gsub("^NUM ", "N"):sub(1, 3));
end;

function u11.KeyName(p46) -- Line: 212
    -- upvalues: u10 (copy), UserInputService (copy)
    local v47 = u10[p46.Name];

    if v47 then
        return v47;
    end;

    if #p46.Name == 1 then
        local success, result = pcall(UserInputService.GetStringForKeyCode, UserInputService, p46);

        if success and (typeof(result) == "string" and #result == 1) then
            return result:upper();
        end;

        return p46.Name;
    end;

    local v48 = p46.Name:match("^Keypad(%w+)$");

    if v48 then
        return "Num " .. (u10[v48] or v48);
    end;

    return p46.Name:gsub("(%l)(%u)", "%1 %2");
end;

function u11.Describe(p49: string, p50: number?) -- Line: 227
    -- upvalues: u13 (copy), u11 (copy)
    local v51 = {};

    for i, v in ipairs(u13[p49]) do
        if p50 and p50 < i then
            break;
        end;

        table.insert(v51, u11.KeyName(v));
    end;

    return #v51 <= 0 and "unbound" or table.concat(v51, " / ");
end;

function u11.Assign(p52: string, p53: number, p54: any) -- Line: 238
    -- upvalues: u13 (copy), save (copy), u8 (copy), u2 (copy), u3 (copy), u4 (copy), u11 (copy), u14 (copy)
    local v55 = u13[p52];

    if not v55 then
        return false, nil;
    end;

    if not p54 then
        if v55[p53] then
            table.remove(v55, p53);
            save();
        end;

        return true, nil;
    end;

    local group = u8[p52].group;
    local v56;

    if u2[p54] then
        v56 = u2[p54];
    else
        v56 = group == "World" and u3[p54] and "1-9 pick hotbar slots." or nil;
    end;

    if v56 then
        return false, v56;
    end;

    if group == "Dungeon" then
        for _, v in ipairs(u4) do
            if table.find(u13[v], p54) then
                return false, string.format("%s is %s. Pick another key.", u11.KeyName(p54), u8[v].name:lower());
            end;
        end;
    end;

    local v57 = u14[group][p54];
    local v58;

    if v57 and v57 ~= p52 then
        local v59 = u13[v57];
        table.remove(v59, (table.find(v59, p54)));
        v58 = string.format("%s was taken off %s.", u11.KeyName(p54), u8[v57].name);
    else
        v58 = nil;
    end;

    local table_find_ret = table.find(v55, p54);

    if table_find_ret then
        table.remove(v55, table_find_ret);
    end;

    if #v55 < p53 then
        if #v55 >= u11.MAX_KEYS then
            v55[u11.MAX_KEYS] = p54;
        else
            table.insert(v55, p54);
        end;
    elseif table_find_ret then
        table.insert(v55, p53, p54);
    else
        v55[p53] = p54;
    end;

    save();

    return true, v58;
end;

function u11.SpacePunch() -- Line: 280
    -- upvalues: World (copy), Enum_KeyCode (copy)
    return World[Enum_KeyCode.Space] == "Punch";
end;

function u11.SetSpacePunch(p60: boolean) -- Line: 284
    -- upvalues: u11 (copy), Enum_KeyCode (copy), u13 (copy), World (copy), rebuildOwners (copy), save (copy)
    if p60 == u11.SpacePunch() then
        return;
    end;

    if p60 then
        u11.Assign("Punch", 1, Enum_KeyCode.Space);

        return;
    end;

    local Punch = u13.Punch;
    local table_find_ret = table.find(Punch, Enum_KeyCode.Space);

    if table_find_ret then
        table.remove(Punch, table_find_ret);
    end;

    if World[Enum_KeyCode.Space] == nil or World[Enum_KeyCode.Space] == "Punch" then
        table.insert(u13.Jump, 1, Enum_KeyCode.Space);

        if #u13.Jump > u11.MAX_KEYS then
            table.remove(u13.Jump);
        end;
    end;

    if #Punch == 0 then
        rebuildOwners();

        if World[Enum_KeyCode.F] == nil then
            table.insert(Punch, Enum_KeyCode.F);
        end;
    end;

    save();
end;

function u11.Reset() -- Line: 304
    -- upvalues: u1 (copy), u13 (copy), save (copy)
    for _, v in ipairs(u1) do
        u13[v.id] = table.clone(v.defaults);
    end;

    save();
end;

ClientSettings.Changed:Connect(function(p61: string?) -- Line: 310
    -- upvalues: load (copy), BindableEvent (copy)
    if p61 == nil or p61 == "k" then
        load();
        BindableEvent:Fire();
    end;
end);
load();

return u11;