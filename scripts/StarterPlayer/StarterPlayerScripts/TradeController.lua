-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local ItemAtlas = require(Shared:WaitForChild("ItemAtlas"));
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local ItemIcon = require(Shared:WaitForChild("ItemIcon"));
local TradePanel = require(Shared:WaitForChild("TradePanel"));
require(Shared:WaitForChild("TradeConfig"));
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local Events = ReplicatedStorage:WaitForChild("Events");
local TradeState = Events:WaitForChild("TradeState");
local TradeAction = Events:WaitForChild("TradeAction");
local TradeFx = Events:WaitForChild("TradeFx");
local u1 = nil;
u1 = TradePanel.new(PlayerGui, {
    add = function(p2: number) -- Line: 25, Name: add
        -- upvalues: GameAudio (copy), u1 (ref), TradeAction (copy), PlayerGui (copy), ItemAtlas (copy)
        GameAudio.Play("InventorySelect");
        local v3 = u1.State();

        if v3 then
            v3 = v3.mine.items[p2];
        end;

        if v3 then
            TradeAction:FireServer(v3.pet and "AddPet" or "Add", v3.id);

            return;
        end;

        local Attribute = PlayerGui:GetAttribute("SelectedItem");
        local v4;

        if typeof(Attribute) == "number" then
            v4 = ItemAtlas[Attribute];
        else
            v4 = false;
        end;

        if not v4 or v4.kind <= 1 then
            return;
        end;

        TradeAction:FireServer("Add", Attribute);
    end,

    gems = function() -- Line: 39, Name: gems
        -- upvalues: GameAudio (copy), TradeAction (copy)
        GameAudio.Play("InventorySelect");
        TradeAction:FireServer("Gems");
    end,

    pets = function() -- Line: 43, Name: pets
        -- upvalues: GameAudio (copy), TradeAction (copy)
        GameAudio.Play("InventorySelect");
        TradeAction:FireServer("Pets");
    end,

    accept = function() -- Line: 47, Name: accept
        -- upvalues: TradeAction (copy)
        TradeAction:FireServer("Accept");
    end,

    cancel = function() -- Line: 48, Name: cancel
        -- upvalues: TradeAction (copy)
        TradeAction:FireServer("Cancel");
    end,

    confirm = function() -- Line: 49, Name: confirm
        -- upvalues: TradeAction (copy)
        TradeAction:FireServer("Confirm");
    end,

    unconfirm = function() -- Line: 50, Name: unconfirm
        -- upvalues: TradeAction (copy)
        TradeAction:FireServer("Unconfirm");
    end
});
local u5 = {};

local function setFocus(p6: boolean) -- Line: 55
    -- upvalues: u5 (copy), PlayerGui (copy)
    if p6 and #u5 == 0 then
        for _, child in ipairs(PlayerGui:GetChildren()) do
            if child:IsA("ScreenGui") and (child.Enabled and child.Name ~= "TradeGui") then
                child.Enabled = false;

                if child.Name ~= "WorldPauseMenu" and child:GetAttribute("TransientModal") ~= true then
                    table.insert(u5, child);
                end;
            end;
        end;

        return;
    end;

    if not p6 and #u5 > 0 then
        for _, v in ipairs(u5) do
            if v.Parent and (v.Name ~= "WorldPauseMenu" and v:GetAttribute("TransientModal") ~= true) then
                v.Enabled = true;
            end;
        end;

        table.clear(u5);
    end;
end;

TradeState.OnClientEvent:Connect(function(p7) -- Line: 75
    -- upvalues: u1 (ref), setFocus (copy), PlayerGui (copy)
    u1.Render(p7);
    local v8;

    if p7 == nil then
        v8 = false;
    else
        v8 = p7.phase == "Confirm";
    end;

    setFocus(v8);
    PlayerGui:SetAttribute("Trading", p7 and true or nil);
end);
local Folder = Instance.new("Folder");
Folder.Name = "TradeFx";
Folder.Parent = PlayerGui;

local function rootOf(p9: number) -- Line: 88
    -- upvalues: Players (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p9);

    if PlayerByUserId then
        PlayerByUserId = PlayerByUserId.Character;
    end;

    if PlayerByUserId then
        PlayerByUserId = PlayerByUserId:FindFirstChild("HumanoidRootPart");
    end;

    if PlayerByUserId and PlayerByUserId:IsA("BasePart") then
        return PlayerByUserId;
    end;

    return nil;
end;

local function easeInBack(p10: number) -- Line: 95
    return p10 * 2.4 * p10 * p10 - p10 * 1.4 * p10;
end;

local function fly(p11: number, p12: number, u13: number) -- Line: 100
    -- upvalues: ItemAtlas (copy), Players (copy), Folder (copy), ItemIcon (copy), RunService (copy)
    local v14 = ItemAtlas[p11];
    local PlayerByUserId = Players:GetPlayerByUserId(p12);

    if PlayerByUserId then
        PlayerByUserId = PlayerByUserId.Character;
    end;

    if PlayerByUserId then
        PlayerByUserId = PlayerByUserId:FindFirstChild("HumanoidRootPart");
    end;

    if not (PlayerByUserId and PlayerByUserId:IsA("BasePart")) then
        PlayerByUserId = nil;
    end;

    local PlayerByUserId2 = Players:GetPlayerByUserId(u13);

    if PlayerByUserId2 then
        PlayerByUserId2 = PlayerByUserId2.Character;
    end;

    if PlayerByUserId2 then
        PlayerByUserId2 = PlayerByUserId2:FindFirstChild("HumanoidRootPart");
    end;

    if not (PlayerByUserId2 and PlayerByUserId2:IsA("BasePart")) then
        PlayerByUserId2 = nil;
    end;

    if not (v14 and (PlayerByUserId and PlayerByUserId2)) then
        return;
    end;

    local Position = PlayerByUserId.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Adornee = Attachment;
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Size = UDim2.fromScale(2.2, 2.2);
    BillboardGui.Parent = Folder;
    ItemIcon.Draw(BillboardGui, v14, UDim2.fromScale(v14.seed and 0.6 or 1, v14.seed and 0.6 or 1), true);
    local os_clock_ret = os.clock();
    local u15 = nil;
    u15 = RunService.PreRender:Connect(function() -- Line: 117
        -- upvalues: os_clock_ret (copy), u13 (copy), Players (ref), PlayerByUserId2 (copy), Attachment (copy), Position (copy), BillboardGui (copy), u15 (ref)
        local v16 = (os.clock() - os_clock_ret) / 0.7;
        local math_clamp_ret = math.clamp(v16, 0, 1);
        local PlayerByUserId3 = Players:GetPlayerByUserId(u13);

        if PlayerByUserId3 then
            PlayerByUserId3 = PlayerByUserId3.Character;
        end;

        if PlayerByUserId3 then
            PlayerByUserId3 = PlayerByUserId3:FindFirstChild("HumanoidRootPart");
        end;

        if not (PlayerByUserId3 and PlayerByUserId3:IsA("BasePart")) then
            PlayerByUserId3 = nil;
        end;

        local v17 = Position:Lerp((PlayerByUserId3 or PlayerByUserId2).Position, math_clamp_ret * 2.4 * math_clamp_ret * math_clamp_ret - math_clamp_ret * 1.4 * math_clamp_ret);
        local v18 = math.sin(3.141592653589793 * math_clamp_ret) * 4;
        Attachment.WorldPosition = v17 + Vector3.new(0, v18, 0);
        local v19 = math_clamp_ret < 0.7 and 1 or 1 - (math_clamp_ret - 0.7) / 0.3;
        BillboardGui.Size = UDim2.fromScale(v19 * 2.2, v19 * 2.2);

        if math_clamp_ret >= 1 then
            u15:Disconnect();
            BillboardGui:Destroy();
            Attachment:Destroy();
        end;
    end);
end;

TradeFx.OnClientEvent:Connect(function(p20) -- Line: 133
    -- upvalues: fly (copy)
    if typeof(p20) ~= "table" then
        return;
    end;

    for _, v in ipairs(p20) do
        if typeof(v) == "table" and typeof(v.items) == "table" then
            local v21 = v;

            for i, v2 in ipairs(v.items) do
                if typeof(v2) == "number" then
                    task.delay((i - 1) * 0.12, fly, v2, v21.from, v21.to);
                end;
            end;
        end;
    end;
end);