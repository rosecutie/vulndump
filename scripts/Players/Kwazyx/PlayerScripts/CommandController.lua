-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local GameConsole = require(Shared:WaitForChild("GameConsole"));
local CommandHelpPanel = require(Shared:WaitForChild("CommandHelpPanel"));
local CommandSuggest = require(Shared:WaitForChild("CommandSuggest"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Events = ReplicatedStorage:WaitForChild("Events");
local CommandHelp = Events:WaitForChild("CommandHelp");
local ChatCommand = Events:WaitForChild("ChatCommand");
local u1 = GameConsole.WaitForMount();
local u2 = nil;
local u3 = false;
local u4 = nil;

local function pick(p5) -- Line: 33
    -- upvalues: u1 (copy), ChatCommand (copy)
    if p5.instant and (p5.usage == "" and not p5.client) then
        u1.Write("`o/" .. p5.name);
        ChatCommand:FireServer("/" .. p5.name);

        return;
    end;

    local Input = u1.Input;
    Input.Text = "/" .. p5.name .. (p5.usage == "" and "" or " ");
    u1.SetComposerOpen(true);
    task.defer(function() -- Line: 42
        -- upvalues: Input (copy)
        Input.CursorPosition = #Input.Text + 1;
    end);
end;

local u6 = CommandSuggest.mount(u1, function() -- Line: 45
    -- upvalues: u2 (ref)
    return u2;
end, function() -- Line: 25, Name: requestList
    -- upvalues: u3 (ref), CommandHelp (copy)
    if u3 then
        return;
    end;

    u3 = true;
    CommandHelp:FireServer("List");
end);
CommandHelp.OnClientEvent:Connect(function(p7, p8, p9, p10) -- Line: 47
    -- upvalues: u2 (ref), u4 (ref), CommandHelpPanel (copy), PlayerGui (copy), pick (copy), u6 (copy)
    if typeof(p8) ~= "table" then
        return;
    end;

    u2 = p8;

    if p7 == "Open" then
        if u4 then
            u4();
        end;

        u4 = CommandHelpPanel.open(PlayerGui, p8, typeof(p9) ~= "string" and "Player" or p9, typeof(p10) ~= "string" and "" or p10, pick);
    end;

    u6.Refresh();
end);
LocalPlayer:GetAttributeChangedSignal("StaffRole"):Connect(function() -- Line: 58
    -- upvalues: u2 (ref), u3 (ref)
    u2 = nil;
    u3 = false;
end);