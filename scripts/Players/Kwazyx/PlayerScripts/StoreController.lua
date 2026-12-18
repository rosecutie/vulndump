-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local PlayerPolicy = require(Shared:WaitForChild("PlayerPolicy"));
local PurchasePopup = require(Shared:WaitForChild("PurchasePopup"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Events = ReplicatedStorage:WaitForChild("Events");
local OnStoreRequest = Events:WaitForChild("OnStoreRequest");
local OnStorePurchaseResult = Events:WaitForChild("OnStorePurchaseResult");
local StoreAction = Events:WaitForChild("StoreAction");
local u1 = nil;
local StorePanel = require(Shared:WaitForChild("StorePanel"));
local u2 = false;
local u3 = false;

local function storeRequest(p4: string, p5: string, p6: number?) -- Line: 24
    -- upvalues: LocalPlayer (copy), StoreAction (copy)
    local Character = LocalPlayer.Character;

    if Character then
        StoreAction:FireServer(p4, p5, Character:GetAttribute("WorldEpoch"), p6);
    end;
end;

local u12 = StorePanel.mount(PlayerGui, LocalPlayer, {
    navigate = function(p7) -- Line: 29, Name: navigate
        -- upvalues: PlayerPolicy (copy), LocalPlayer (copy), StoreAction (copy)
        if p7 == "lunarium_menu" and PlayerPolicy.IsPaidRandomRestricted(LocalPlayer) then
            return;
        end;

        local Character = LocalPlayer.Character;

        if Character then
            StoreAction:FireServer("Navigate", p7, Character:GetAttribute("WorldEpoch"), nil);
        end;
    end,

    buy = function(p8, p9) -- Line: 33, Name: buy
        -- upvalues: u1 (ref), LocalPlayer (copy), StoreAction (copy)
        u1 = p8.itemId;
        local code = p8.code;
        local Character = LocalPlayer.Character;

        if Character then
            StoreAction:FireServer("Buy", code, Character:GetAttribute("WorldEpoch"), p9);
        end;
    end,

    gift = function(p10, p11) -- Line: 37, Name: gift
        -- upvalues: PlayerPolicy (copy), LocalPlayer (copy), StoreAction (copy)
        if PlayerPolicy.IsPaidTradeRestricted(LocalPlayer) then
            return;
        end;

        local Character = LocalPlayer.Character;

        if Character then
            StoreAction:FireServer("Gift", p10.code, Character:GetAttribute("WorldEpoch"), p11);
        end;
    end,

    opened = function() -- Line: 42, Name: opened
        -- upvalues: PlayerGui (copy), u2 (ref)
        if not PlayerGui:GetAttribute("DialogOpen") then
            u2 = true;
            PlayerGui:SetAttribute("DialogOpen", true);
            PlayerGui:SetAttribute("StoreOpen", true);
        end;
    end,

    closed = function() -- Line: 49, Name: closed
        -- upvalues: u3 (ref), u2 (ref), PlayerGui (copy)
        u3 = false;

        if u2 then
            u2 = false;
            PlayerGui:SetAttribute("DialogOpen", nil);
            PlayerGui:SetAttribute("StoreOpen", nil);
        end;
    end
});
OnStoreRequest.OnClientEvent:Connect(function(p13) -- Line: 59
    -- upvalues: PlayerGui (copy), u12 (copy)
    if typeof(p13) ~= "table" or typeof(p13.entries) ~= "table" then
        return;
    end;

    if PlayerGui:GetAttribute("WorldMenuOpen") then
        return;
    end;

    if not u12.IsOpen() and PlayerGui:GetAttribute("DialogOpen") then
        return;
    end;

    u12.Receive(p13);
end);
OnStorePurchaseResult.OnClientEvent:Connect(function(p14: boolean, p15: string, p16: number?) -- Line: 66
    -- upvalues: u12 (copy), PurchasePopup (copy), u1 (ref), GameAudio (copy), LocalPlayer (copy), StoreAction (copy), PlayerPolicy (copy), u3 (ref)
    u12.PurchaseResult(p14 == true);

    if typeof(p15) ~= "string" then
        return;
    end;

    local v17 = p15:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("\n\n", "\n");

    if p14 then
        local v18 = v17:gsub("Received:", "<font color=\"#ffd11d\">Received:</font>");
        PurchasePopup.Show(true, "Purchased!", v18, p16 or u1);
        GameAudio.Play("TradeComplete");

        if u12.IsOpen() then
            local Character = LocalPlayer.Character;

            if Character then
                StoreAction:FireServer("Navigate", "gems_menu", Character:GetAttribute("WorldEpoch"), nil);
            end;

            if PlayerPolicy.IsPaidRandomRestricted(LocalPlayer) then
                if not PlayerPolicy.IsLoaded(LocalPlayer) then
                    u3 = true;
                end;
            else
                u3 = false;
                local Character2 = LocalPlayer.Character;

                if Character2 then
                    StoreAction:FireServer("Navigate", "lunarium_menu", Character2:GetAttribute("WorldEpoch"), nil);
                end;
            end;
        end;
    else
        PurchasePopup.Show(false, "Purchase Failed", v17, u1);
        GameAudio.Play("DialogCancel");
    end;
end);

local function onPolicyChanged() -- Line: 90
    -- upvalues: u3 (ref), u12 (copy), PlayerPolicy (copy), LocalPlayer (copy), StoreAction (copy)
    if u3 and (u12.IsOpen() and (PlayerPolicy.IsLoaded(LocalPlayer) and not PlayerPolicy.IsPaidRandomRestricted(LocalPlayer))) then
        u3 = false;
        local Character = LocalPlayer.Character;

        if Character then
            StoreAction:FireServer("Navigate", "lunarium_menu", Character:GetAttribute("WorldEpoch"), nil);
        end;
    end;
end;

LocalPlayer:GetAttributeChangedSignal("PolicyLoaded"):Connect(onPolicyChanged);
LocalPlayer:GetAttributeChangedSignal("PaidRandomRestricted"):Connect(onPolicyChanged);
PlayerGui:GetAttributeChangedSignal("WorldMenuOpen"):Connect(function() -- Line: 99
    -- upvalues: PlayerGui (copy), u12 (copy)
    if PlayerGui:GetAttribute("WorldMenuOpen") then
        u12.Close();
    end;
end);
LocalPlayer.CharacterAdded:Connect(function() -- Line: 102
    -- upvalues: u12 (copy)
    u12.Close();
end);
task.delay(5, function() -- Line: 106
    -- upvalues: AssetImages (copy), ContentProvider (copy)
    local u19 = {};

    for _, v in ipairs({ "cash_icon_overlay.png", "gui_box_upwhite.png" }) do
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Image = AssetImages.Get(v);
        table.insert(u19, ImageLabel);
    end;

    pcall(function() -- Line: 113
        -- upvalues: ContentProvider (ref), u19 (copy)
        ContentProvider:PreloadAsync(u19);
    end);

    for _, v in ipairs(u19) do
        v:Destroy();
    end;
end);