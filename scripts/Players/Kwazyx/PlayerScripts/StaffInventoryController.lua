-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local Events = ReplicatedStorage:WaitForChild("Events");

local function remoteNamed(p1: string) -- Line: 17
    -- upvalues: Events (copy)
    local v2 = Events:WaitForChild(p1, 120);

    if v2 and v2:IsA("RemoteEvent") then
        return v2;
    end;

    return nil;
end;

local u3 = nil;
local u4 = nil;
local u5 = nil;

local function validSnapshot(p6) -- Line: 26
    -- upvalues: Shared (copy)
    if typeof(p6) ~= "table" or typeof(p6.items) ~= "table" then
        return false;
    end;

    if typeof(p6.userId) ~= "number" or typeof(p6.name) ~= "string" then
        return false;
    end;

    local ItemAtlas = require(Shared:WaitForChild("ItemAtlas"));

    for _, v in ipairs(p6.items) do
        if typeof(v) ~= "table" or (typeof(v.id) ~= "number" or not ItemAtlas[v.id]) then
            return false;
        end;
    end;

    return true;
end;

local function validFile(p7) -- Line: 36
    local v8;

    if typeof(p7) == "table" and (typeof(p7.userId) == "number" and (typeof(p7.name) == "string" and (typeof(p7.assets) == "table" and (typeof(p7.assets.titles) == "table" and (typeof(p7.active) == "table" and (typeof(p7.cases) == "table" and (typeof(p7.takebacks) == "table" and (typeof(p7.can) == "table" and (typeof(p7.can.durations) == "table" and (typeof(p7.can.reverse) == "table" and (typeof(p7.command) == "string" and (typeof(p7.past) == "table" and (typeof(p7.presets) == "table" and (typeof(p7.staff) == "table" and (typeof(p7.staff.notes) == "table" and (typeof(p7.staff.flags) == "table" and (typeof(p7.assets.worlds) == "table" and typeof(p7.assets.worlds.recent) == "table"))))))))))))))))) then
        v8 = typeof(p7.assets.worlds.owned) == "table";
    else
        v8 = false;
    end;

    return v8;
end;

local function validHome(p9) -- Line: 47
    if typeof(p9) ~= "table" or typeof(p9.people) ~= "table" then
        return false;
    end;

    for _, v in ipairs(p9.people) do
        if typeof(v) ~= "table" or (typeof(v.id) ~= "number" or (typeof(v.name) ~= "string" or typeof(v.roblox) ~= "string")) then
            return false;
        end;
    end;

    local v10;

    if p9.log == nil or typeof(p9.log) == "table" then
        v10 = p9.watch == nil and true or typeof(p9.watch) == "table";
    else
        v10 = false;
    end;

    return v10;
end;

task.spawn(function() -- Line: 56
    -- upvalues: Events (copy), u3 (ref), validSnapshot (copy), u4 (ref), Shared (copy), PlayerGui (copy), u5 (ref)
    local StaffInventory = Events:WaitForChild("StaffInventory", 120);

    if not (StaffInventory and StaffInventory:IsA("RemoteEvent")) then
        StaffInventory = nil;
    end;

    if not StaffInventory then
        return;
    end;

    u3 = StaffInventory;

    local function send(p11: string, ...) -- Line: 61
        -- upvalues: StaffInventory (copy)
        StaffInventory:FireServer(p11, ...);
    end;

    StaffInventory.OnClientEvent:Connect(function(p12, p13) -- Line: 64
        -- upvalues: validSnapshot (ref), u4 (ref), Shared (ref), PlayerGui (ref), send (copy), u5 (ref)
        if p12 ~= "Show" then
            if p12 == "Problem" and (typeof(p13) == "string" and not (u4 and u4.IsOpen())) then
                if u5 and u5.IsOpen() then
                    u5.Result({
                        ok = false,
                        text = p13
                    });

                    return;
                end;
            else
                if not u4 then
                    return;
                end;

                if p12 == "Problem" and typeof(p13) == "string" then
                    u4.Problem(p13);

                    return;
                end;

                if p12 == "Checked" then
                    u4.Checked(p13);

                    return;
                end;

                if p12 == "CheckProblem" and typeof(p13) == "string" then
                    u4.CheckProblem(p13);

                    return;
                end;

                if p12 == "Moved" then
                    u4.Moved(p13);
                end;
            end;

            return;
        end;

        if not validSnapshot(p13) then
            return;
        end;

        if not u4 then
            u4 = require(Shared:WaitForChild("StaffInventoryPanel")).mount(PlayerGui, send);
        end;

        u4.Show(p13);
    end);
end);
task.spawn(function() -- Line: 89
    -- upvalues: Events (copy), u3 (ref), u5 (ref), Shared (copy), PlayerGui (copy), validFile (copy), validHome (copy)
    local ModPanel = Events:WaitForChild("ModPanel", 120);

    if not (ModPanel and ModPanel:IsA("RemoteEvent")) then
        ModPanel = nil;
    end;

    if not ModPanel then
        return;
    end;

    local function u17(p14: string, ...) -- Line: 92
        -- upvalues: u3 (ref), Events (ref), ModPanel (copy)
        if p14 ~= "Backpack" then
            ModPanel:FireServer(p14, ...);

            return;
        end;

        local v15 = ...;
        local v16 = u3 or Events:FindFirstChild("StaffInventory");

        if v16 and v16:IsA("RemoteEvent") then
            v16:FireServer("Refresh", v15);
        end;
    end;

    local function panel() -- Line: 103
        -- upvalues: u5 (ref), Shared (ref), PlayerGui (ref), u17 (copy)
        if not u5 then
            u5 = require(Shared:WaitForChild("ModPanelView")).mount(PlayerGui, u17);
        end;

        return u5;
    end;

    ModPanel.OnClientEvent:Connect(function(p18, p19) -- Line: 107
        -- upvalues: validFile (ref), u5 (ref), Shared (ref), PlayerGui (ref), u17 (copy), validHome (ref)
        if p18 == "File" then
            if validFile(p19) then
                if not u5 then
                    u5 = require(Shared:WaitForChild("ModPanelView")).mount(PlayerGui, u17);
                end;

                u5.File(p19);
            end;
        elseif p18 == "Home" then
            if validHome(p19) then
                if not u5 then
                    u5 = require(Shared:WaitForChild("ModPanelView")).mount(PlayerGui, u17);
                end;

                u5.Home(p19);
            end;
        elseif p18 == "Logs" then
            if typeof(p19) == "table" and typeof(p19.entries) == "table" then
                if not u5 then
                    u5 = require(Shared:WaitForChild("ModPanelView")).mount(PlayerGui, u17);
                end;

                u5.Logs(p19);
            end;
        else
            if p18 == "Search" then
                if not u5 then
                    u5 = require(Shared:WaitForChild("ModPanelView")).mount(PlayerGui, u17);
                end;

                u5.Search();

                return;
            end;

            if p18 == "Problem" and typeof(p19) == "string" then
                if not u5 then
                    u5 = require(Shared:WaitForChild("ModPanelView")).mount(PlayerGui, u17);
                end;

                u5.Problem(p19);

                return;
            end;

            if not u5 then
                return;
            end;

            if p18 == "Prepared" then
                u5.Prepared(p19);

                return;
            end;

            if p18 == "PrepareProblem" and typeof(p19) == "string" then
                u5.PrepareProblem(p19);

                return;
            end;

            if p18 == "Result" then
                u5.Result(p19);

                return;
            end;

            if p18 == "Busy" then
                u5.Busy();
            end;
        end;
    end);
end);