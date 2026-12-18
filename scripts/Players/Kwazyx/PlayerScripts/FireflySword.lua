-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local FireflyRelease = require(Shared:WaitForChild("FireflyRelease"));

if not FireflyRelease.Enabled then
    return;
end;

local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local InventoryConfig = require(Shared.InventoryConfig);
local FireflySwordLevels = require(Shared.FireflySwordLevels);
local FireflyActions = require(Shared.FireflyActions);
local Keybinds = require(Shared.Keybinds);
local FireflyAction = ReplicatedStorage:WaitForChild("FireflyAction");
local GameConsole = require(Shared.GameConsole);
local InventoryChrome = require(Shared.InventoryChrome);
require(ReplicatedStorage.Character.FireflyGrace).Start();

local function notify(p1: string) -- Line: 21
    -- upvalues: PlayerGui (copy), GameConsole (copy), InventoryChrome (copy)
    local FireflyNotice = PlayerGui:FindFirstChild("FireflyNotice");

    if FireflyNotice then
        FireflyNotice:Destroy();
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "FireflyNotice";
    ScreenGui.DisplayOrder = 25;
    ScreenGui.ResetOnSpawn = false;
    local v2 = GameConsole.Box("ImageLabel", ScreenGui, "Message", Color3.fromRGB(12, 45, 66), 0.04);
    local Vector2_new_ret = Vector2.new(0.5, 0);
    local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.17);
    v2.AnchorPoint = Vector2_new_ret;
    v2.Position = UDim2_fromScale_ret;
    v2.Size = UDim2.new(0.92, 0, 0, 60);
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MaxSize = Vector2.new(420, 60);
    UISizeConstraint.Parent = v2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.TextWrapped = true;
    local Color3_fromRGB_ret = Color3.fromRGB(202, 255, 237);
    local FONT_SEMI = InventoryChrome.FONT_SEMI;
    TextLabel.TextSize = 14;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.FontFace = FONT_SEMI;
    local UDim2_fromOffset_ret = UDim2.fromOffset(10, 5);
    local UDim2_new_ret = UDim2.new(1, -20, 1, -10);
    TextLabel.Position = UDim2_fromOffset_ret;
    TextLabel.Size = UDim2_new_ret;
    TextLabel.Text = p1;
    TextLabel.Parent = v2;
    ScreenGui.Parent = PlayerGui;
    game:GetService("Debris"):AddItem(ScreenGui, 2.6);
end;

FireflyAction.OnClientEvent:Connect(notify);
local u3 = 0;
local u4 = 0;

local function unavailable() -- Line: 43
    -- upvalues: UserInputService (copy), GuiService (copy), FireflyActions (copy), PlayerGui (copy)
    if UserInputService:GetFocusedTextBox() or (GuiService.MenuIsOpen or FireflyActions.Blocked(PlayerGui)) then
        return true;
    end;

    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");
    local v5;

    if FireflyTopia_HUD then
        v5 = FireflyTopia_HUD:FindFirstChild("FireflyFormPicker");
    else
        v5 = FireflyTopia_HUD;
    end;

    local v6;

    if FireflyTopia_HUD == nil or FireflyTopia_HUD:GetAttribute("InventoryOpen") ~= true then
        if v5 == nil then
            v6 = false;
        else
            v6 = v5:IsA("GuiObject") and v5.Visible;
        end;
    else
        v6 = true;
    end;

    return v6;
end;

UserInputService.InputBegan:Connect(function(p7) -- Line: 52
    -- upvalues: LocalPlayer (copy), Keybinds (copy), unavailable (copy), u3 (ref), u4 (ref), FireflyActions (copy)
    local Character = LocalPlayer.Character;

    if not Character or Character:GetAttribute("FireflyForm") ~= "SAM" then
        return;
    end;

    local KeyCode = p7.KeyCode;
    local v8 = (KeyCode == Enum.KeyCode.DPadRight or Keybinds.Matches("Right", KeyCode)) and 1 or ((KeyCode == Enum.KeyCode.DPadLeft or Keybinds.Matches("Left", KeyCode)) and -1 or 0);

    if v8 == 0 then
        return;
    end;

    if unavailable() then
        u3 = 0;

        return;
    end;

    local os_clock_ret = os.clock();
    local Attribute = Character:GetAttribute("TopianMotion");

    if u3 == v8 and (os_clock_ret - u4 < 0.32 and (Attribute == "Jump" or Attribute == "Fall")) then
        FireflyActions.Send("Dash");
        u3 = 0;
    else
        u3 = v8;
    end;

    u4 = os_clock_ret;
end);

if not LocalPlayer:GetAttribute("InventoryReady") then
    LocalPlayer:GetAttributeChangedSignal("InventoryReady"):Wait();
end;

local function ownsSword() -- Line: 73
    -- upvalues: FireflySwordLevels (copy), InventoryConfig (copy), LocalPlayer (copy)
    for _, v in ipairs(FireflySwordLevels.IDS) do
        if InventoryConfig.Count(LocalPlayer, v) > 0 then
            return true;
        end;
    end;

    return false;
end;

local u9 = ownsSword();

local function onSwordChanged() -- Line: 81
    -- upvalues: u9 (ref), ownsSword (copy), LocalPlayer (copy), unavailable (copy), Shared (copy)
    if u9 or not ownsSword() then
        return;
    end;

    u9 = true;
    task.spawn(function() -- Line: 85
        -- upvalues: ownsSword (ref), LocalPlayer (ref), unavailable (ref), Shared (ref)
        local v10 = os.clock() + 100;

        while true do
            task.wait(0.55);

            if not ownsSword() or v10 <= os.clock() then
                break;
            end;

            if LocalPlayer.Character and (LocalPlayer.Character:GetAttribute("WorldName") and not unavailable()) then
                require(Shared.FireflyShowcase).Open("Acquired");

                return;
            end;
        end;
    end);
end;

if not u9 then
    for _, v in ipairs(FireflySwordLevels.IDS) do
        LocalPlayer:GetAttributeChangedSignal(InventoryConfig.Key(v)):Connect(onSwordChanged);
    end;
end;

LocalPlayer:GetAttributeChangedSignal("FireflyMastery"):Connect(function() -- Line: 100
    -- upvalues: LocalPlayer (copy), FireflyRelease (copy), notify (copy)
    local Attribute = LocalPlayer:GetAttribute("FireflyMastery");

    if table.find(FireflyRelease.Milestones, Attribute) then
        notify(tostring(Attribute) .. " blocks broken! Your firefly field has grown.");
    end;
end);