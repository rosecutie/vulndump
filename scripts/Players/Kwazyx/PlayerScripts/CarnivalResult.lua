-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local CarnivalTrack = require(Shared:WaitForChild("CarnivalTrack"));
local InventoryChrome = require(Shared:WaitForChild("InventoryChrome"));
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local GameConsole = require(Shared:WaitForChild("GameConsole"));
local GrowtopiaText = require(Shared:WaitForChild("GrowtopiaText"));
local ItemAtlas = require(Shared:WaitForChild("ItemAtlas"));
local ItemIcon = require(Shared:WaitForChild("ItemIcon"));
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(176, 210, 224);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 236, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 214, 130);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 150, 140);
local Color3_fromRGB_ret5 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret6 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret7 = Color3.fromRGB(50, 138, 170);
local ACCENT = GameConsole.ACCENT;
local u1 = { "common", "rare", "ULTIMATE", "mystery" };

local function grouped(p2: number) -- Line: 38
    return string.format("%d", (math.floor(p2))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function label(p3: userdata, p4: string, p5) -- Line: 43
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p4;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.TextColor3 = p5;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p3;
    InventoryChrome.Shadow(TextLabel);

    return TextLabel;
end;

local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "CarnivalResult";
ScreenGui.DisplayOrder = 14;
ScreenGui.ResetOnSpawn = false;
ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
ScreenGui.Enabled = false;
ScreenGui.Parent = PlayerGui;
local u6 = GameConsole.Box("ImageLabel", ScreenGui, "Card", Color3_fromRGB_ret5, 0.04);
u6.AnchorPoint = Vector2.new(0.5, 0);
local TextLabel = Instance.new("TextLabel");
TextLabel.Name = "Title";
TextLabel.BackgroundTransparency = 1;
TextLabel.FontFace = FONT;
TextLabel.TextColor3 = Color3_new_ret;
TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel.ZIndex = 3;
TextLabel.Parent = u6;
InventoryChrome.Shadow(TextLabel);
local TextLabel2 = Instance.new("TextLabel");
TextLabel2.Name = "Game";
TextLabel2.BackgroundTransparency = 1;
TextLabel2.FontFace = FONT;
TextLabel2.TextColor3 = Color3_fromRGB_ret;
TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel2.ZIndex = 3;
TextLabel2.Parent = u6;
InventoryChrome.Shadow(TextLabel2);
TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
local u7 = GameConsole.Box("ImageLabel", u6, "Prize", Color3_fromRGB_ret7, 0);
local Frame = Instance.new("Frame");
Frame.Name = "Icon";
Frame.BackgroundTransparency = 1;
Frame.ZIndex = 4;
Frame.Parent = u7;
local TextLabel3 = Instance.new("TextLabel");
TextLabel3.Name = "PrizeName";
TextLabel3.BackgroundTransparency = 1;
TextLabel3.FontFace = FONT;
TextLabel3.TextColor3 = Color3_fromRGB_ret2;
TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel3.ZIndex = 3;
TextLabel3.Parent = u6;
InventoryChrome.Shadow(TextLabel3);
local TextLabel4 = Instance.new("TextLabel");
TextLabel4.Name = "Detail";
TextLabel4.BackgroundTransparency = 1;
TextLabel4.FontFace = FONT;
TextLabel4.TextColor3 = Color3_fromRGB_ret;
TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel4.ZIndex = 3;
TextLabel4.Parent = u6;
InventoryChrome.Shadow(TextLabel4);
local TextLabel5 = Instance.new("TextLabel");
TextLabel5.Name = "Points";
TextLabel5.BackgroundTransparency = 1;
TextLabel5.FontFace = FONT;
TextLabel5.TextColor3 = Color3_new_ret;
TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel5.ZIndex = 3;
TextLabel5.Parent = u6;
InventoryChrome.Shadow(TextLabel5);
local u8 = GameConsole.Box("ImageLabel", u6, "Meter", Color3_fromRGB_ret6, 0);
local Frame2 = Instance.new("Frame");
Frame2.Name = "Done";
Frame2.BorderSizePixel = 0;
Frame2.BackgroundColor3 = ACCENT;
Frame2.ZIndex = 2;
Frame2.Parent = u8;
local TextLabel6 = Instance.new("TextLabel");
TextLabel6.Name = "Next";
TextLabel6.BackgroundTransparency = 1;
TextLabel6.FontFace = FONT;
TextLabel6.TextColor3 = Color3_fromRGB_ret2;
TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel6.ZIndex = 3;
TextLabel6.Parent = u6;
InventoryChrome.Shadow(TextLabel6);
TextLabel6.TextWrapped = true;
TextLabel6.TextTruncate = Enum.TextTruncate.None;
local u9, u10 = GameConsole.PixelButton(u6, "PlayAgain", InventoryChrome.ButtonColors.Primary);
u9.AnchorPoint = Vector2.new(0.5, 0.5);
local u11, u12 = GameConsole.PixelButton(u6, "Close", InventoryChrome.ButtonColors.Secondary);
u11.AnchorPoint = Vector2.new(0.5, 0.5);
u12.Text = "Close";
local u13 = nil;
local u14 = 0;
local u15 = 0;
local u16 = nil;
local u17 = false;
local u18 = false;

local function hide() -- Line: 104
    -- upvalues: u15 (ref), ScreenGui (copy), u17 (ref)
    u15 = u15 + 1;
    ScreenGui.Enabled = false;
    u17 = false;
end;

local function layout() -- Line: 111
    -- upvalues: ScreenGui (copy), TextLabel (copy), TextLabel2 (copy), u7 (copy), u18 (ref), Frame (copy), TextLabel3 (copy), TextLabel4 (copy), TextLabel5 (copy), u8 (copy), TextLabel6 (copy), u10 (copy), u12 (copy), u9 (copy), u11 (copy), u6 (copy)
    local AbsoluteSize = ScreenGui.AbsoluteSize;
    local math_min_ret = math.min(AbsoluteSize.X - 32, 420);
    local math_min_ret2 = math.min(AbsoluteSize.X / 36, AbsoluteSize.Y / 26);
    local math_round_ret = math.round(math_min_ret2);
    local math_clamp_ret = math.clamp(math_round_ret, 13, 18);
    local v19 = math_min_ret - 28 - 6;
    local v20 = 14;
    TextLabel.TextSize = math_clamp_ret + 6;
    TextLabel.Position = UDim2.fromOffset(14, v20 - 2);
    TextLabel.Size = UDim2.fromOffset(math.round(v19 * 0.6), math_clamp_ret + 10);
    TextLabel2.TextSize = math.max(12, math_clamp_ret - 3);
    TextLabel2.Position = UDim2.fromOffset(math.round(v19 * 0.6) + 14, v20);
    TextLabel2.Size = UDim2.fromOffset(v19 - math.round(v19 * 0.6), math_clamp_ret + 6);
    local v21 = v20 + (math_clamp_ret + 12);
    local math_round_ret2 = math.round(math_clamp_ret * 2.6);
    u7.Visible = u18;
    u7.Position = UDim2.fromOffset(14, v21);
    u7.Size = UDim2.fromOffset(math_round_ret2, math_round_ret2);
    local math_round_ret3 = math.round(math_round_ret2 * 0.18);
    Frame.Position = UDim2.fromOffset(math_round_ret3 - 1, math_round_ret3 - 2);
    Frame.Size = UDim2.fromOffset(math_round_ret2 - math_round_ret3 * 2, math_round_ret2 - math_round_ret3 * 2);
    local v22 = not u18 and 14 or math_round_ret2 + 14 + 10;
    TextLabel3.TextSize = math_clamp_ret;
    TextLabel3.Position = UDim2.fromOffset(v22, v21);
    TextLabel3.Size = UDim2.fromOffset(v19 - (v22 - 14), math_clamp_ret + 6);
    TextLabel4.TextSize = math.max(12, math_clamp_ret - 2);
    TextLabel4.Position = UDim2.fromOffset(v22, v21 + math_clamp_ret + 6);
    TextLabel4.Size = UDim2.fromOffset(v19 - (v22 - 14), math_clamp_ret + 4);
    local v23 = v21 + (math.max(math_round_ret2, (math_clamp_ret + 6) * 2) + 8);
    TextLabel5.TextSize = math_clamp_ret;
    TextLabel5.Position = UDim2.fromOffset(14, v23);
    TextLabel5.Size = UDim2.fromOffset(math.round(math_clamp_ret * 5), math_clamp_ret + 6);
    u8.Position = UDim2.fromOffset(math.round(math_clamp_ret * 5) + 14 + 6, v23 + 1);
    u8.Size = UDim2.fromOffset(v19 - math.round(math_clamp_ret * 5) - 6, math_clamp_ret + 6);
    local v24 = v23 + (math_clamp_ret + 12);
    TextLabel6.TextSize = math.max(12, math_clamp_ret - 3);
    TextLabel6.Position = UDim2.fromOffset(14, v24);
    TextLabel6.Size = UDim2.fromOffset(v19, (TextLabel6.TextSize + 3) * 2);
    local v25 = v24 + ((TextLabel6.TextSize + 3) * 2 + 8);
    u10.TextSize = math_clamp_ret;
    u12.TextSize = math_clamp_ret;
    local v26;

    if math_min_ret < 300 then
        u9.Size = UDim2.fromOffset(v19, 44);
        u9.Position = UDim2.fromOffset(math.round(v19 / 2) + 14, v25 + 22);
        local v27 = v25 + 52;
        u11.Size = UDim2.fromOffset(v19, 44);
        u11.Position = UDim2.fromOffset(math.round(v19 / 2) + 14, v27 + 22);
        v26 = v27 + 44;
    else
        local v28 = not u9.Visible and 0 or math.round(v19 * 0.62);
        local v29;

        if u9.Visible then
            v29 = v19 - v28 - 8;
        else
            v29 = v19;
        end;

        u9.Size = UDim2.fromOffset(v28, 44);
        u9.Position = UDim2.fromOffset(math.round(v28 / 2) + 14, v25 + 22);
        u11.Size = UDim2.fromOffset(v29, 44);
        u11.Position = UDim2.fromOffset(v19 + 14 - math.round(v29 / 2), v25 + 22);
        v26 = v25 + 44;
    end;

    u6.Size = UDim2.fromOffset(math_min_ret, v26 + 14 + 4);
    u6.Position = UDim2.new(0.5, 0, 0, 64);
end;

local function paintAgain() -- Line: 174
    -- upvalues: u9 (copy), u16 (ref), u17 (ref), InventoryChrome (copy), u10 (copy)
    u9.Visible = u16 ~= nil;
    local v30;

    if u17 then
        v30 = InventoryChrome.ButtonColors.Disabled;
    else
        v30 = InventoryChrome.ButtonColors.Primary;
    end;

    u9.ImageColor3 = v30;
    u10.Text = u17 and "..." or (u16 == "free" and "Play again (free)" or "Play again (1 ticket)");
end;

local function autoHide(p31: number) -- Line: 180
    -- upvalues: u15 (ref), ScreenGui (copy), u17 (ref)
    u15 = u15 + 1;
    local u32 = u15;
    task.delay(p31, function() -- Line: 183
        -- upvalues: u15 (ref), u32 (copy), ScreenGui (ref), u17 (ref)
        if u15 == u32 then
            u15 = u15 + 1;
            ScreenGui.Enabled = false;
            u17 = false;
        end;
    end);
end;

local function show(p33) -- Line: 188
    -- upvalues: u18 (ref), ItemAtlas (copy), TextLabel (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), TextLabel2 (copy), Frame (copy), ItemIcon (copy), u1 (copy), TextLabel3 (copy), GrowtopiaText (copy), Color3_fromRGB_ret2 (copy), grouped (copy), TextLabel4 (copy), TextLabel5 (copy), ACCENT (copy), Color3_fromRGB_ret (copy), CarnivalTrack (copy), Frame2 (copy), TextLabel6 (copy), Color3_fromRGB_ret4 (copy), u16 (ref), u17 (ref), u9 (copy), InventoryChrome (copy), u10 (copy), layout (copy), ScreenGui (copy), u14 (ref), GuiService (copy), u6 (copy), TweenService (copy), GameConsole (copy), u7 (copy), GameAudio (copy), u15 (ref)
    local outcome = p33.outcome;
    local v34;

    if typeof(p33.prize) == "number" then
        v34 = ItemAtlas[p33.prize] ~= nil;
    else
        v34 = false;
    end;

    u18 = v34;
    TextLabel.Text = outcome == "win" and "You win!" or (outcome == "draw" and "It\'s a draw!" or (outcome == "nocontest" and "No contest" or "No prize"));
    local v35;

    if outcome == "win" or outcome == "draw" then
        v35 = Color3_fromRGB_ret3;
    else
        v35 = Color3_new_ret;
    end;

    TextLabel.TextColor3 = v35;
    TextLabel2.Text = typeof(p33.game) ~= "string" and "" or p33.game;

    for _, child in ipairs(Frame:GetChildren()) do
        child:Destroy();
    end;

    if u18 then
        local v36 = ItemAtlas[p33.prize];
        ItemIcon.Draw(Frame, v36, UDim2.fromScale(1, 1));

        for _, child in ipairs(Frame:GetChildren()) do
            if child:IsA("GuiObject") then
                child.ZIndex = 4;
            end;
        end;

        local v37;

        if typeof(p33.tier) == "number" then
            v37 = u1[p33.tier];
        else
            v37 = nil;
        end;

        TextLabel3.Text = GrowtopiaText.Strip(v36.name) .. (not v37 and "" or "  (" .. v37 .. ")");
        local v38;

        if p33.tier == 3 then
            v38 = Color3_fromRGB_ret3;
        else
            v38 = Color3_fromRGB_ret2;
        end;

        TextLabel3.TextColor3 = v38;
    else
        TextLabel3.Text = typeof(p33.line) ~= "string" and "Better luck next time!" or p33.line;
        TextLabel3.TextColor3 = Color3_fromRGB_ret2;
    end;

    local v39 = {};

    if typeof(p33.seconds) == "number" then
        local math_floor_ret = math.floor(p33.seconds);
        table.insert(v39, string.format("%d:%02d", math_floor_ret // 60, math_floor_ret % 60));
    end;

    if u18 and typeof(p33.line) == "string" then
        table.insert(v39, p33.line);
    end;

    if typeof(p33.wins) == "number" and outcome == "win" then
        local v40 = grouped(p33.wins) .. " Carnival wins";
        table.insert(v39, v40);
    end;

    TextLabel4.Text = table.concat(v39, "  |  ");
    local v41 = typeof(p33.cp) ~= "number" and 0 or p33.cp;
    local v42 = typeof(p33.gained) ~= "number" and 0 or p33.gained;
    TextLabel5.Text = "+" .. v42 .. " CP";
    local v43;

    if v42 > 0 then
        v43 = ACCENT;
    else
        v43 = Color3_fromRGB_ret;
    end;

    TextLabel5.TextColor3 = v43;
    local nextCp = p33.nextCp;
    local v44 = 0;

    for _, v in ipairs(CarnivalTrack.TIERS) do
        if v.cp <= v41 then
            v44 = v.cp;
        end;
    end;

    if typeof(nextCp) == "number" and v44 < nextCp then
        Frame2.Size = UDim2.new(math.clamp((v41 - v44) / (nextCp - v44), 0, 1), 0, 1, 0);
        TextLabel6.Text = string.format("%s / %s CP. Next: %s. /carnival", grouped(v41), grouped(nextCp), typeof(p33.nextText) ~= "string" and "a reward" or p33.nextText);
    else
        Frame2.Size = UDim2.fromScale(1, 1);
        TextLabel6.Text = string.format("%s CP: the Prize Track is complete! /carnival", grouped(v41));
    end;

    if p33.idle then
        TextLabel6.Text = "You didn\'t move or punch, so this game earned no Carnival Points.";
        TextLabel6.TextColor3 = Color3_fromRGB_ret4;
    else
        TextLabel6.TextColor3 = Color3_fromRGB_ret2;
    end;

    local v45;

    if p33.again == "free" or p33.again == "ticket" then
        v45 = p33.again;
    else
        v45 = nil;
    end;

    u16 = v45;
    u17 = false;
    u9.Visible = u16 ~= nil;
    local v46;

    if u17 then
        v46 = InventoryChrome.ButtonColors.Disabled;
    else
        v46 = InventoryChrome.ButtonColors.Primary;
    end;

    u9.ImageColor3 = v46;
    u10.Text = u17 and "..." or (u16 == "free" and "Play again (free)" or "Play again (1 ticket)");
    layout();
    ScreenGui.Enabled = true;
    u14 = os.clock();

    if not GuiService.ReducedMotionEnabled then
        local Position = u6.Position;
        u6.Position = Position + UDim2.fromOffset(0, -12);
        TweenService:Create(u6, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = Position
        }):Play();

        if outcome == "win" or outcome == "draw" then
            GameConsole.Pop(u7, 1.3);
        end;
    end;

    if outcome == "win" then
        GameAudio.Play(p33.tier == 3 and "SpliceSuccess" or "DialogConfirm");
    end;

    u15 = u15 + 1;
    local u47 = u15;
    task.delay(8, function() -- Line: 183
        -- upvalues: u15 (ref), u47 (copy), ScreenGui (ref), u17 (ref)
        if u15 == u47 then
            u15 = u15 + 1;
            ScreenGui.Enabled = false;
            u17 = false;
        end;
    end);
end;

u9.Activated:Connect(function() -- Line: 257
    -- upvalues: u17 (ref), u16 (ref), u13 (ref), u9 (copy), InventoryChrome (copy), u10 (copy), u15 (ref), ScreenGui (copy)
    if u17 or not (u16 and u13) then
        return;
    end;

    u17 = true;
    u9.Visible = u16 ~= nil;
    local v48;

    if u17 then
        v48 = InventoryChrome.ButtonColors.Disabled;
    else
        v48 = InventoryChrome.ButtonColors.Primary;
    end;

    u9.ImageColor3 = v48;
    u10.Text = u17 and "..." or (u16 == "free" and "Play again (free)" or "Play again (1 ticket)");
    u13:FireServer("Again");
    local u49 = u15 + 1;
    u15 = u49;
    task.delay(1.2, function() -- Line: 266
        -- upvalues: u15 (ref), u49 (copy), ScreenGui (ref), u17 (ref)
        if u15 == u49 then
            u15 = u15 + 1;
            ScreenGui.Enabled = false;
            u17 = false;
        end;
    end);
end);
u11.Activated:Connect(hide);
ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 271
    -- upvalues: ScreenGui (copy), layout (copy)
    if ScreenGui.Enabled then
        layout();
    end;
end);
task.spawn(function() -- Line: 275
    -- upvalues: ReplicatedStorage (copy), u13 (ref), show (copy), ScreenGui (copy), u17 (ref), u16 (ref), u9 (copy), InventoryChrome (copy), u10 (copy), TextLabel6 (copy), Color3_fromRGB_ret4 (copy), layout (copy), u14 (ref), u15 (ref)
    local Carnival = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Carnival", 120);

    if not (Carnival and Carnival:IsA("RemoteEvent")) then
        return;
    end;

    u13 = Carnival;
    Carnival.OnClientEvent:Connect(function(p50, p51) -- Line: 279
        -- upvalues: show (ref), ScreenGui (ref), u17 (ref), u16 (ref), u9 (ref), InventoryChrome (ref), u10 (ref), TextLabel6 (ref), Color3_fromRGB_ret4 (ref), layout (ref), u14 (ref), u15 (ref)
        if typeof(p51) ~= "table" then
            return;
        end;

        if p50 == "Result" then
            show(p51);

            return;
        end;

        if p50 == "AgainFailed" and ScreenGui.Enabled then
            u17 = false;
            u16 = nil;
            u9.Visible = u16 ~= nil;
            local v52;

            if u17 then
                v52 = InventoryChrome.ButtonColors.Disabled;
            else
                v52 = InventoryChrome.ButtonColors.Primary;
            end;

            u9.ImageColor3 = v52;
            u10.Text = u17 and "..." or (u16 == "free" and "Play again (free)" or "Play again (1 ticket)");
            TextLabel6.Text = typeof(p51.message) ~= "string" and "That didn\'t work." or p51.message;
            TextLabel6.TextColor3 = Color3_fromRGB_ret4;
            layout();
            local v53 = 8 - (os.clock() - u14);
            local math_max_ret = math.max(4, v53);
            u15 = u15 + 1;
            local u54 = u15;
            task.delay(math_max_ret, function() -- Line: 183
                -- upvalues: u15 (ref), u54 (copy), ScreenGui (ref), u17 (ref)
                if u15 == u54 then
                    u15 = u15 + 1;
                    ScreenGui.Enabled = false;
                    u17 = false;
                end;
            end);
        end;
    end);
end);