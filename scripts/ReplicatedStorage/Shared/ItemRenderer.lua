-- Decompiled with Potassium's decompiler.

local script_Index = require(script.Index);
require(script.Vars);
local script_Instance = require(script.Instance);
require(script.Particles);
require(script.Actions);
local u1 = {};
local u2 = {};
local u3 = {};
local RunService = game:GetService("RunService");
local u4 = {};

local function preloadSheets(p5) -- Line: 28
    -- upvalues: RunService (copy), u4 (copy)
    if not (RunService:IsClient() and (type(p5) == "table" and type(p5.sp) == "table")) then
        return;
    end;

    local AssetImages = require(script.Parent.AssetImages);
    local u6 = {};

    for _, v in pairs(p5.sp) do
        local v7;

        if type(v) == "table" then
            v7 = v.s;
        else
            v7 = false;
        end;

        if type(v7) == "string" and not u4[v7] then
            u4[v7] = true;
            local v8 = AssetImages.Get(v7);

            if type(v8) == "string" and string.sub(v8, 1, 13) == "rbxassetid://" then
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.Image = v8;
                table.insert(u6, ImageLabel);
            end;
        end;
    end;

    if #u6 == 0 then
        return;
    end;

    task.spawn(function() -- Line: 45
        -- upvalues: u6 (copy)
        pcall(function() -- Line: 46
            -- upvalues: u6 (ref)
            game:GetService("ContentProvider"):PreloadAsync(u6);
        end);

        for _, v in u6 do
            v:Destroy();
        end;
    end);
end;

local function loadChunk(p9: number) -- Line: 51
    -- upvalues: u2 (copy)
    local v10 = u2[p9];

    if v10 then
        return v10;
    end;

    local v11 = script:FindFirstChild("Data" .. tostring(p9));

    if not (v11 and v11:IsA("ModuleScript")) then
        return nil;
    end;

    local v12 = require(v11);
    u2[p9] = v12;

    return v12;
end;

local u13 = {};

function u1.ChunkTotal() -- Line: 67
    local v14 = 0;

    for _, child in ipairs(script:GetChildren()) do
        if child:IsA("ModuleScript") and string.match(child.Name, "^Data%d+$") then
            v14 = v14 + 1;
        end;
    end;

    return v14;
end;

function u1.PreloadNext() -- Line: 76
    -- upvalues: u1 (copy), u2 (copy), u13 (copy), loadChunk (copy)
    local v15 = u1.ChunkTotal();

    for i = 1, v15 do
        if u2[i] == nil and not u13[i] then
            local success, result = pcall(loadChunk, i);

            if not success or result == nil then
                u13[i] = true;
            end;

            break;
        end;

        local _ = i;
    end;

    local v16 = 0;

    for i = 1, v15 do
        local v17;

        if u2[i] == nil and not u13[i] then
            v17 = i;
        else
            v16 = v16 + 1;
            v17 = i;
        end;
    end;

    return v16, v15;
end;

function u1.Has(p18: number?) -- Line: 95
    -- upvalues: script_Index (copy)
    if p18 and (p18 > 0 and p18 ~= 15882) then
        return script_Index.ITEMS[p18] ~= nil;
    end;

    return false;
end;

function u1.Get(p19: number?) -- Line: 100
    -- upvalues: u3 (copy), script_Index (copy), u2 (copy), preloadSheets (copy)
    if not (p19 and (p19 > 0 and p19 ~= 15882)) then
        return nil;
    end;

    local v20 = u3[p19];

    if v20 ~= nil then
        return v20;
    end;

    local v21 = script_Index.ITEMS[p19];

    if not v21 then
        return nil;
    end;

    local chunk = v21.chunk;
    local v22 = u2[chunk];

    if not v22 then
        local v23 = script:FindFirstChild("Data" .. tostring(chunk));

        if v23 and v23:IsA("ModuleScript") then
            v22 = require(v23);
            u2[chunk] = v22;
        else
            v22 = nil;
        end;
    end;

    if not v22 then
        return nil;
    end;

    local v24 = v22[v21.key];

    if v24 then
        u3[p19] = v24;
        preloadSheets(v24);
    end;

    return v24;
end;

function u1.Count() -- Line: 116
    -- upvalues: script_Index (copy), u1 (copy)
    local v25 = 0;

    for i in pairs(script_Index.ITEMS) do
        if u1.Has(i) then
            v25 = v25 + 1;
        end;
    end;

    return v25;
end;

local u26 = {
    ["audio/slash.wav"] = "Slash",
    ["audio/thousandslash.wav"] = "Slash",
    ["audio/laser.wav"] = "Laser",
    ["audio/shotgun.wav"] = "Shotgun",
    ["audio/machinegun.wav"] = "Gunshot",
    ["audio/arrow_thwip.wav"] = "ArrowThwip",
    ["audio/droar.wav"] = "DragonRoar"
};

function u1.GetPunchAudio(p27: table) -- Line: 134
    -- upvalues: u1 (copy), u26 (copy)
    for _, v in { "Hand", "Shirt", "Feet", "Hat", "Chest", "Back", "FaceItem", "Hair", "Pants", "Ances" } do
        local v28 = p27[v];

        if v28 and v28 > 0 then
            local v29 = u1.Get(v28);

            if v29 then
                v29 = v29.opt;
            end;

            if v29 then
                local v30 = type(v29.DefaultPunchSound) == "string" and v29.DefaultPunchSound ~= "" and u26[string.lower(v29.DefaultPunchSound)];

                if v30 then
                    return v30, v29.PlayDefaultPunchAudio ~= false;
                end;

                if v29.PlayDefaultPunchAudio == false then
                    return nil, false;
                end;
            end;
        end;
    end;

    return nil, nil;
end;

function u1.NewAvatar() -- Line: 152
    -- upvalues: script_Instance (copy)
    return script_Instance.NewAvatar();
end;

function u1.Update(p31: any, p32: any, p33) -- Line: 156
    -- upvalues: script_Instance (copy), u1 (copy)
    return script_Instance.Update(p31, u1.Get, p32, p33);
end;

return u1;