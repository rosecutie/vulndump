-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local InventoryChrome = require(Shared.InventoryChrome);
local ClientSettings = require(Shared.ClientSettings);
local GameAudio = require(Shared.GameAudio);
local GameConsole = require(Shared.GameConsole);
local StoryDialogue = require(Shared.StoryDialogue);
local StoryNpc = require(Shared.StoryNpc);
local StoryQuests = require(Shared.StoryQuests);
local TileConfig = require(Shared.TileConfig);
local TileIndex = require(Shared.TileIndex);
local TileMath = require(Shared.TileMath);
local WorldNames = require(Shared.WorldNames);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Story = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Story");
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;
local u1 = {};

local function questFor(p2: string) -- Line: 51
    -- upvalues: u1 (ref)
    for _, v in ipairs(u1) do
        if v.npc == p2 then
            return v;
        end;
    end;

    return nil;
end;

local function hasNews(p3: table?) -- Line: 58
    local v4;

    if p3 == nil then
        v4 = false;
    else
        v4 = not (p3.done or p3.locked) and (p3.stage == "intro" and true or p3.stage == "outro");
    end;

    return v4;
end;

local function dinerOpen(p5: table?) -- Line: 62
    if not p5 or p5.key ~= "chef" then
        return false;
    end;

    local v6;

    if p5.done == true then
        v6 = true;
    elseif p5.stage == "task" then
        v6 = p5.chapter == p5.chapters;
    else
        v6 = false;
    end;

    return v6;
end;

local function actionOpen(p7: table?) -- Line: 68
    -- upvalues: StoryQuests (copy)
    if not p7 then
        return false;
    end;

    local v8 = StoryQuests.Get(p7.key);

    if v8 then
        v8 = v8.action;
    end;

    if not v8 then
        return false;
    end;

    local v9;

    if p7.done == true then
        v9 = true;
    elseif (p7.chapter or 0) >= v8.chapter then
        v9 = p7.stage ~= "intro";
    else
        v9 = false;
    end;

    return v9;
end;

local Folder = Instance.new("Folder");
Folder.Name = "StoryNpcs";
Folder.Parent = workspace;
local u10 = {};
local u11 = {};
local u12 = nil;
local u13 = nil;
local u14 = nil;

local function ask(p15: string, ...) -- Line: 97
    -- upvalues: Story (copy)
    Story:FireServer(p15, ...);
end;

local function makeButton(p16: userdata, p17: string, p18: string, p19) -- Line: 101
    -- upvalues: GameConsole (copy)
    local v20, v21 = GameConsole.PixelButton(p16, p17, p19);
    v20.Size = UDim2.new(1, 0, 0, 30);
    v21.Text = p18;
    v21.TextSize = 15;

    return v20;
end;

local function despawn(p22: string) -- Line: 109
    -- upvalues: u10 (copy), u11 (copy)
    local v23 = u10[p22];

    if v23 then
        u10[p22] = nil;
        v23.figure:Destroy();
        v23.gui:Destroy();
    end;

    for i, v in pairs(u11) do
        if v.owner == p22 then
            u11[i] = nil;
            v.figure:Destroy();
            v.gui:Destroy();
        end;
    end;
end;

local function spawnMate(p24: string, p25: any) -- Line: 125
    -- upvalues: u11 (copy), TileMath (copy), StoryNpc (copy), Folder (copy), TILE_SIZE_Y (copy), PlayerGui (copy), FONT (copy), InventoryChrome (copy)
    if u11[p25.key] then
        return;
    end;

    local v26 = TileMath.GridToWorld(p25.x, p25.y);
    local v27 = StoryNpc.Spawn(Folder, p25.outfit, v26, p25.facing, p25.skin, p25.tint);
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "StoryCastLabel";
    BillboardGui.AlwaysOnTop = false;
    BillboardGui.LightInfluence = 0;
    BillboardGui.ResetOnSpawn = false;
    BillboardGui.Size = UDim2.fromOffset(120, 20);
    BillboardGui.SizeOffset = Vector2.new(0, 0.5);
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, TILE_SIZE_Y * 0.95, 0.3);
    BillboardGui.Adornee = v27.anchor;
    BillboardGui.Parent = PlayerGui;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = p25.name;
    TextLabel.TextSize = 15;
    TextLabel.TextColor3 = p25.color;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.Parent = BillboardGui;
    InventoryChrome.Shadow(TextLabel);
    u11[p25.key] = {
        mate = p25,
        owner = p24,
        figure = v27,
        gui = BillboardGui
    };
end;

local function behindPlayer() -- Line: 152
    -- upvalues: LocalPlayer (copy), TILE_SIZE_X (copy)
    local Character = LocalPlayer.Character;
    local v28;

    if Character then
        v28 = Character.PrimaryPart;
    else
        v28 = Character;
    end;

    if not (Character and v28) then
        return nil;
    end;

    local v29 = Character:GetAttribute("TopianFacing") == -1 and 1 or -1;

    return Vector3.new(v28.Position.X + v29 * TILE_SIZE_X * 1.5, v28.Position.Y, v28.Position.Z);
end;

local function spawnNpc(u30) -- Line: 160
    -- upvalues: u10 (copy), LocalPlayer (copy), TILE_SIZE_X (copy), TileMath (copy), StoryQuests (copy), StoryNpc (copy), Folder (copy), TILE_SIZE_Y (copy), PlayerGui (copy), FONT (copy), InventoryChrome (copy), GameConsole (copy), StoryDialogue (copy), GameAudio (copy), ask (copy), spawnMate (copy)
    if u30.customNpc then
        return;
    end;

    if u10[u30.key] then
        return;
    end;

    local v31;

    if u30.follow then
        local Character = LocalPlayer.Character;
        local v32;

        if Character then
            v32 = Character.PrimaryPart;
        else
            v32 = Character;
        end;

        local v33;

        if Character and v32 then
            local v34 = Character:GetAttribute("TopianFacing") == -1 and 1 or -1;
            v33 = Vector3.new(v32.Position.X + v34 * TILE_SIZE_X * 1.5, v32.Position.Y, v32.Position.Z);
        else
            v33 = nil;
        end;

        v31 = v33 or TileMath.GridToWorld(u30.x, u30.y);
    else
        v31 = TileMath.GridToWorld(u30.x, u30.y);
    end;

    local outfit = u30.outfit;
    local LAVINIA_LANTERN = StoryQuests.LAVINIA_LANTERN;

    if u30.follow and LAVINIA_LANTERN then
        outfit = table.clone(outfit);
        outfit.Hand = LAVINIA_LANTERN;
    end;

    local v35 = StoryNpc.Spawn(Folder, outfit, v31, u30.facing, u30.skin, u30.tint);
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "StoryNpcLabel";
    BillboardGui.AlwaysOnTop = false;
    BillboardGui.LightInfluence = 0;
    BillboardGui.ResetOnSpawn = false;
    BillboardGui.Size = UDim2.fromOffset(170, 120);
    BillboardGui.SizeOffset = Vector2.new(0, 0.5);
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, TILE_SIZE_Y * 0.95, 0.3);
    BillboardGui.Adornee = v35.anchor;
    BillboardGui.Active = true;
    BillboardGui.Parent = PlayerGui;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = u30.name;
    TextLabel.TextSize = 15;
    TextLabel.TextColor3 = u30.color;
    TextLabel.AnchorPoint = Vector2.new(0.5, 1);
    TextLabel.Position = UDim2.new(0.5, 0, 1, 0);
    TextLabel.Size = UDim2.new(1, 0, 0, 18);
    TextLabel.Parent = BillboardGui;
    InventoryChrome.Shadow(TextLabel);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = "!";
    TextLabel2.TextSize = 30;
    TextLabel2.TextColor3 = Color3.fromRGB(255, 220, 90);
    TextLabel2.AnchorPoint = Vector2.new(0.5, 1);
    TextLabel2.Position = UDim2.new(0.5, 0, 1, -18);
    TextLabel2.Size = UDim2.fromOffset(30, 32);
    TextLabel2.Visible = false;
    TextLabel2.Parent = BillboardGui;
    InventoryChrome.Shadow(TextLabel2);
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 1);
    Frame.Position = UDim2.new(0.5, 0, 1, -20);
    Frame.Size = UDim2.new(1, -10, 0, 66);
    Frame.Visible = false;
    Frame.Parent = BillboardGui;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Padding = UDim.new(0, 4);
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame;
    local v36, v37 = GameConsole.PixelButton(Frame, "Talk", GameConsole.ACCENT);
    v36.Size = UDim2.new(1, 0, 0, 30);
    v37.Text = "Talk";
    v37.TextSize = 15;
    v36.LayoutOrder = 2;
    local v38, v39 = GameConsole.PixelButton(Frame, "Diner", InventoryChrome.ButtonColors.Secondary);
    v38.Size = UDim2.new(1, 0, 0, 30);
    v39.Text = "Open the Diner";
    v39.TextSize = 15;
    v38.LayoutOrder = 1;
    v36.Activated:Connect(function() -- Line: 222
        -- upvalues: StoryDialogue (ref), GameAudio (ref), ask (ref), u30 (copy)
        if StoryDialogue.Playing() then
            return;
        end;

        GameAudio.Play("DialogConfirm");
        ask("Talk", u30.key);
    end);
    local _, v40 = StoryQuests.Npc(u30.key);
    local v41;

    if v40 and v40.action then
        local label = v40.action.label;
        local v42;
        v41, v42 = GameConsole.PixelButton(Frame, "Action", InventoryChrome.ButtonColors.Secondary);
        v41.Size = UDim2.new(1, 0, 0, 30);
        v42.Text = label;
        v42.TextSize = 15;
        v41.LayoutOrder = 0;
        v41.Visible = false;
        local key = v40.key;
        v41.Activated:Connect(function() -- Line: 234
            -- upvalues: StoryDialogue (ref), GameAudio (ref), ask (ref), key (copy)
            if StoryDialogue.Playing() then
                return;
            end;

            GameAudio.Play("DialogConfirm");
            ask("Action", key);
        end);
        Frame.Size = UDim2.new(1, -10, 0, 100);
    else
        v41 = nil;
    end;

    v38.Activated:Connect(function() -- Line: 242
        -- upvalues: StoryDialogue (ref), GameAudio (ref), ask (ref)
        if StoryDialogue.Playing() then
            return;
        end;

        GameAudio.Play("DialogConfirm");
        ask("Diner");
    end);
    u10[u30.key] = {
        near = false,
        npc = u30,
        figure = v35,
        gui = BillboardGui,
        mark = TextLabel2,
        buttons = Frame,
        talk = v36,
        diner = v38,
        action = v41
    };

    for _, v in ipairs(v40 and v40.cast or {}) do
        spawnMate(u30.key, v);
    end;
end;

local u43 = nil;

local function syncFollowers() -- Line: 255
    -- upvalues: StoryQuests (copy), u1 (ref), u43 (ref), WorldNames (copy), u10 (copy), spawnNpc (copy), despawn (copy)
    for _, v in ipairs(StoryQuests.ORDER) do
        local v44 = StoryQuests.Get(v);

        if v44 and (v44.npc.follow and not v44.npc.customNpc) then
            local key = v44.npc.key;
            local v45 = nil;

            for _, v2 in ipairs(u1) do
                if v2.npc == key then
                    v45 = v2;
                    break;
                end;
            end;

            local v46;

            if u43 == nil then
                v46 = false;
            else
                v46 = not WorldNames.IsPocket(u43);

                if v46 then
                    if v45 == nil then
                        v46 = false;
                    else
                        v46 = not v45.done;
                    end;
                end;
            end;

            if v46 and not u10[v44.npc.key] then
                spawnNpc(v44.npc);
            elseif not v46 and u10[v44.npc.key] then
                despawn(v44.npc.key);
            end;
        end;
    end;
end;

local function follow(p47) -- Line: 269
    -- upvalues: u43 (ref), u10 (copy), despawn (copy), StoryQuests (copy), WorldNames (copy), spawnNpc (copy), syncFollowers (copy)
    local v48;

    if p47 then
        v48 = p47.Name;
    else
        v48 = nil;
    end;

    if v48 == u43 then
        return;
    end;

    u43 = v48;

    for i in pairs(u10) do
        despawn(i);
    end;

    if not v48 then
        return;
    end;

    for _, v in ipairs(StoryQuests.ORDER) do
        local v49 = StoryQuests.Get(v);

        if v49 and not (v49.npc.follow or (v49.npc.customNpc or (v49.npc.world ~= WorldNames.Base(v48) or not StoryQuests.InSeason(v49)))) then
            spawnNpc(v49.npc);
        end;
    end;

    syncFollowers();
end;

local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 140);
local ACCENT = GameConsole.ACCENT;
local TextButton = Instance.new("TextButton");
TextButton.Name = "StoryTracker";
TextButton.Text = "";
TextButton.AutoButtonColor = false;
TextButton.BackgroundColor3 = Color3.fromRGB(12, 48, 64);
TextButton.BackgroundTransparency = 0.3;
TextButton.BorderSizePixel = 0;
TextButton.AutomaticSize = Enum.AutomaticSize.XY;
TextButton.Size = UDim2.new();
TextButton.Visible = false;
TextButton.ZIndex = 4;
local UICorner = Instance.new("UICorner");
UICorner.CornerRadius = UDim.new(0, 6);
UICorner.Parent = TextButton;
local UIPadding = Instance.new("UIPadding");
UIPadding.PaddingLeft = UDim.new(0, 24);
UIPadding.PaddingRight = UDim.new(0, 12);
UIPadding.PaddingTop = UDim.new(0, 5);
UIPadding.PaddingBottom = UDim.new(0, 7);
UIPadding.Parent = TextButton;
local Frame = Instance.new("Frame");
Frame.Name = "Diamond";
Frame.BorderSizePixel = 0;
Frame.BackgroundColor3 = ACCENT;
Frame.AnchorPoint = Vector2.new(0.5, 0.5);
Frame.Rotation = 45;
Frame.Position = UDim2.fromOffset(-12, 8);
Frame.Size = UDim2.fromOffset(8, 8);
Frame.ZIndex = 5;
Frame.Parent = TextButton;
local Frame2 = Instance.new("Frame");
Frame2.Name = "Texts";
Frame2.BackgroundTransparency = 1;
Frame2.AutomaticSize = Enum.AutomaticSize.XY;
Frame2.Size = UDim2.new();
Frame2.ZIndex = 5;
Frame2.Parent = TextButton;
local UIListLayout = Instance.new("UIListLayout");
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout.Padding = UDim.new(0, 1);
UIListLayout.Parent = Frame2;

local function trackerLine(p50: string, p51: number, p52, p53: number, p54: userdata?) -- Line: 331
    -- upvalues: FONT (copy), Frame2 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p50;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p54 or FONT;
    TextLabel.TextSize = p51;
    TextLabel.TextColor3 = p52;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromOffset(0, p51 + 3);
    TextLabel.LayoutOrder = p53;
    TextLabel.ZIndex = 5;
    TextLabel.Parent = Frame2;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.Parent = TextLabel;

    return TextLabel, UISizeConstraint;
end;

local u55, u56 = trackerLine("Quest", 12, Color3_fromRGB_ret, 1, InventoryChrome.FONT_SEMI);
local u57, u58 = trackerLine("Step", 15, Color3_new_ret, 2, InventoryChrome.FONT_BODY);
local u59 = nil;
local u60 = nil;
local u61 = 0;
local u62 = "";

local function placeTracker() -- Line: 360
    -- upvalues: u59 (ref), u56 (copy), u58 (copy), ClientSettings (copy), GuiService (copy), TextButton (copy)
    local v63 = u59;

    if not v63 then
        return;
    end;

    local AbsoluteSize = v63.AbsoluteSize;
    local v64 = AbsoluteSize.X < 900 and 220 or 300;
    u56.MaxSize = Vector2.new(v64, 15);
    u58.MaxSize = Vector2.new(v64, 18);
    local Attribute = v63:GetAttribute("HudProfileLeft");
    local v65 = v63:GetAttribute("HudShortcutsBottom") or v63:GetAttribute("HudProfileBottom");

    if ClientSettings.Get("cp") ~= "left" then
        if typeof(Attribute) == "number" and typeof(v65) == "number" then
            TextButton.AnchorPoint = Vector2.zero;
            TextButton.Position = UDim2.fromOffset(Attribute, v65 + 8);

            return;
        end;

        TextButton.AnchorPoint = Vector2.zero;
        TextButton.Position = UDim2.fromOffset(10, (math.round(AbsoluteSize.Y * 0.3)));

        return;
    end;

    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
    local v66 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
    local math_round_ret = math.round(v66);
    local math_max_ret = math.max(0, math_round_ret);
    TextButton.AnchorPoint = Vector2.new(0.5, 0);
    TextButton.Position = UDim2.new(0.5, 0, 0, math_max_ret + 6);
end;

local function paintTracker() -- Line: 385
    -- upvalues: StoryQuests (copy), u1 (ref), ClientSettings (copy), u59 (ref), PlayerGui (copy), u61 (ref), u60 (ref), TextButton (copy), u55 (copy), u57 (copy), u62 (ref), GameConsole (copy)
    local v67 = StoryQuests.Tracked(u1, ClientSettings.Get("st"));
    local v68 = u59;
    local v69 = (v68 == nil or (PlayerGui:GetAttribute("StoryScene") == true or (v68:GetAttribute("RiftMode") ~= nil or (v68:GetAttribute("DinerMode") ~= nil or v68:GetAttribute("DungeonMode") ~= nil)))) and true or v68:GetAttribute("HudHidden") == true;

    if os.clock() < u61 and (u60 and not v69) then
        TextButton.Visible = true;
        u55.Text = "Story";
        u57.Text = u60;

        return;
    end;

    if not (v67 and (not v69 and ClientSettings.Get("sq") ~= true)) then
        TextButton.Visible = false;

        return;
    end;

    local v70 = StoryQuests.Npc(v67.npc);
    local v71;

    if typeof(v67.legend) == "table" then
        v71 = v67.legend;
    else
        v71 = nil;
    end;

    local string_format = string.format;
    local v72;

    if v71 and v67.done then
        v72 = tostring(v71.label or "Quest");
    else
        v72 = tostring(v67.title);
    end;

    local v73;

    if v71 and v67.done then
        v73 = tostring(v71.title);
    else
        v73 = tostring(v67.ctitle or "");
    end;

    u55.Text = string_format("%s · %s", v72, v73);

    if v71 and v67.done then
        u57.Text = string.format("Step %d/%d: %s  %s/%s", v71.s or 1, v71.steps or 20, tostring(v71.text), tostring(v71.p or 0), (tostring(v71.need or 1)));
    elseif v67.stage == "task" then
        u57.Text = string.format("%s  %d/%d", tostring(v67.text), v67.p or 0, v67.need or 1);
    else
        u57.Text = not v70 and "Talk to them" or string.format("Talk to %s in %s", v70.name, v70.world);
    end;

    local string_format_ret = string.format("%s:%s:%s:%s:%s", tostring(v67.key), tostring(v67.chapter), tostring(v67.stage), tostring(v67.p), not v71 and "" or tostring(v71.s));
    local Visible = TextButton.Visible;
    TextButton.Visible = true;

    if Visible and (u62 ~= "" and string_format_ret ~= u62) then
        GameConsole.Pop(TextButton, 1.12);
    end;

    u62 = string_format_ret;
end;

local function openLog() -- Line: 421
    -- upvalues: Shared (copy), PlayerGui (copy), LocalPlayer (copy)
    local success, result = pcall(function() -- Line: 422
        -- upvalues: Shared (ref), PlayerGui (ref), LocalPlayer (ref)
        require(Shared.LanternPanel).Get(PlayerGui, LocalPlayer).Open("story");
    end);

    if not success then
        warn("[StoryPresentation] quest log: " .. tostring(result));
    end;
end;

TextButton.Activated:Connect(function() -- Line: 428
    -- upvalues: GameAudio (copy), Shared (copy), PlayerGui (copy), LocalPlayer (copy)
    GameAudio.Play("InventorySelect");
    local success, result = pcall(function() -- Line: 422
        -- upvalues: Shared (ref), PlayerGui (ref), LocalPlayer (ref)
        require(Shared.LanternPanel).Get(PlayerGui, LocalPlayer).Open("story");
    end);

    if not success then
        warn("[StoryPresentation] quest log: " .. tostring(result));
    end;
end);
PlayerGui:GetAttributeChangedSignal("StoryScene"):Connect(paintTracker);
ClientSettings.Changed:Connect(function(p74) -- Line: 433
    -- upvalues: placeTracker (copy), paintTracker (copy)
    if p74 == nil or (p74 == "cp" or (p74 == "sq" or p74 == "st")) then
        placeTracker();
        paintTracker();
    end;
end);
task.spawn(function() -- Line: 439
    -- upvalues: PlayerGui (copy), u59 (ref), TextButton (copy), paintTracker (copy), placeTracker (copy)
    local FireflyTopia_HUD = PlayerGui:WaitForChild("FireflyTopia_HUD", 60);

    if not (FireflyTopia_HUD and FireflyTopia_HUD:IsA("ScreenGui")) then
        return;
    end;

    u59 = FireflyTopia_HUD;
    TextButton.Parent = FireflyTopia_HUD;

    for _, v in ipairs({ "RiftMode", "DinerMode", "DungeonMode", "HudHidden" }) do
        FireflyTopia_HUD:GetAttributeChangedSignal(v):Connect(paintTracker);
    end;

    for _, v in ipairs({ "HudProfileLeft", "HudProfileBottom", "HudShortcutsBottom" }) do
        FireflyTopia_HUD:GetAttributeChangedSignal(v):Connect(placeTracker);
    end;

    FireflyTopia_HUD:GetPropertyChangedSignal("AbsoluteSize"):Connect(placeTracker);
    placeTracker();
    paintTracker();
end);

local function flash() -- Line: 459
    -- upvalues: PlayerGui (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "WizardFlash";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 30;
    ScreenGui.ResetOnSpawn = false;
    local Frame3 = Instance.new("Frame");
    Frame3.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame3.BackgroundTransparency = 0.25;
    Frame3.BorderSizePixel = 0;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.Parent = ScreenGui;
    ScreenGui.Parent = PlayerGui;
    game:GetService("TweenService"):Create(Frame3, TweenInfo.new(0.45), {
        BackgroundTransparency = 1
    }):Play();
    task.delay(0.5, function() -- Line: 473
        -- upvalues: ScreenGui (copy)
        ScreenGui:Destroy();
    end);
end;

local function shout(p75: table, p76: string) -- Line: 476
    -- upvalues: u13 (ref), TILE_SIZE_Y (copy), PlayerGui (copy), FONT (copy), u14 (ref), GameConsole (copy)
    local v77 = u13;

    if not v77 then
        v77 = Instance.new("BillboardGui");
        v77.Name = "WizardShout";
        v77.AlwaysOnTop = false;
        v77.LightInfluence = 0;
        v77.ResetOnSpawn = false;
        v77.Size = UDim2.fromOffset(280, 64);
        v77.SizeOffset = Vector2.new(0, 0.5);
        v77.StudsOffsetWorldSpace = Vector3.new(0, TILE_SIZE_Y * 1.6, 0.3);
        v77.Parent = PlayerGui;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.TextSize = 22;
        TextLabel.TextWrapped = true;
        TextLabel.TextColor3 = Color3.fromRGB(255, 220, 90);
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.Parent = v77;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = Color3.fromRGB(60, 24, 90);
        UIStroke.Thickness = 1.5;
        UIStroke.Transparency = 0.78;
        UIStroke.Parent = TextLabel;
        u13 = v77;
        u14 = TextLabel;
    end;

    local v78 = u14;
    v77.Adornee = p75.figure.anchor;
    v77.Enabled = true;
    v78.Text = p76;
    GameConsole.Pop(v78, 1.5);
end;

local function gatePosition(p79: number) -- Line: 513
    -- upvalues: u12 (ref), TILE_SIZE_Y (copy)
    local v80 = u12;

    if not v80 then
        return nil, nil;
    end;

    local v81 = p79 - v80.started;
    local delay = v80.delay;
    local v82 = v80.delay + 0.6;

    if v82 + 0.9 <= v81 then
        u12 = nil;

        return nil, nil;
    end;

    local function arc(p83: vector, p84: vector, p85: number, p86: number) -- Line: 522
        local v87 = p85 * p85 * (3 - p85 * 2);
        local v88 = p83:Lerp(p84, v87);
        local v89 = math.sin(v87 * 3.141592653589793) * p86;

        return v88 + Vector3.new(0, v89, 0);
    end;

    if v81 < delay then
        local to = v80.to;
        local v90 = v81 / delay;
        local v91 = v90 * v90 * (3 - v90 * 2);
        local v92 = v80.from:Lerp(to, v91);
        local v93 = math.sin(v91 * 3.141592653589793) * (TILE_SIZE_Y * 3);
        local v94 = v92 + Vector3.new(0, v93, 0);

        if to.X >= v80.from.X then
            return v94, 1;
        end;

        return v94, -1;
    end;

    if v81 < v82 then
        local to = v80.to;
        local v95 = math.sin((v81 - delay) * 18) * 0.15;
        local v96 = to + Vector3.new(0, v95, 0);

        if v80.to.X >= v80.from.X then
            return v96, 1;
        end;

        return v96, -1;
    end;

    local v97 = (v81 - v82) / 0.9;
    local v98 = v97 * v97 * (3 - v97 * 2);
    local v99 = v80.to:Lerp(v80.from, v98);
    local v100 = math.sin(v98 * 3.141592653589793) * (TILE_SIZE_Y * 2);
    local v101 = v99 + Vector3.new(0, v100, 0);

    if v80.from.X >= v80.to.X then
        return v101, 1;
    end;

    return v101, -1;
end;

local function playGate(p102) -- Line: 537
    -- upvalues: u10 (copy), TileMath (copy), u12 (ref), GameAudio (copy), shout (copy), flash (copy), u13 (ref)
    local wizard = u10.wizard;

    if not (wizard and (typeof(p102.x) == "number" and typeof(p102.y) == "number")) then
        return;
    end;

    local v103 = TileMath.GridToWorld(wizard.npc.x, wizard.npc.y);
    local v104 = TileMath.GridToWorld(p102.x + (p102.x >= wizard.npc.x and -1 or 1), p102.y + 1);
    local v105 = typeof(p102.delay) ~= "number" and 0.7 or p102.delay;
    u12 = {
        started = os.clock(),
        from = v103,
        to = v104,
        delay = v105,
        line = tostring(p102.line or "")
    };
    GameAudio.Play("Spell1");
    shout(wizard, (tostring(p102.line or "YOU SHALL NOT PASS!")));
    task.delay(v105, flash);
    task.delay(2.6, function() -- Line: 549
        -- upvalues: u13 (ref), u12 (ref)
        local v106 = u13;

        if v106 and not u12 then
            v106.Enabled = false;
        end;
    end);
    task.delay(v105 + 0.6 + 0.9 + 0.2, function() -- Line: 553
        -- upvalues: u13 (ref)
        local v107 = u13;

        if v107 then
            v107.Enabled = false;
        end;
    end);
end;

Story.OnClientEvent:Connect(function(p108, p109) -- Line: 562
    -- upvalues: u1 (ref), paintTracker (copy), syncFollowers (copy), StoryDialogue (copy), ask (copy), u60 (ref), u61 (ref), Shared (copy), PlayerGui (copy), LocalPlayer (copy), playGate (copy)
    if p108 == "State" then
        if typeof(p109) == "table" and typeof(p109.quests) == "table" then
            u1 = p109.quests;
            paintTracker();
            syncFollowers();
        end;
    else
        if p108 == "Play" then
            if typeof(p109) ~= "table" or typeof(p109.lines) ~= "table" then
                return;
            end;

            local quest = p109.quest;
            local chapter = p109.chapter;
            local part = p109.part;
            StoryDialogue.Play({
                npc = p109.npc,
                title = p109.title,
                lines = p109.lines
            }, function() -- Line: 572
                -- upvalues: part (copy), ask (ref), quest (copy), chapter (copy), paintTracker (ref)
                if part == "intro" or part == "outro" then
                    ask("Seen", quest, chapter, part);
                end;

                paintTracker();
            end);

            return;
        end;

        if p108 == "Toast" then
            if typeof(p109) == "string" then
                local v110 = os.clock() + 3;
                u60 = p109;
                u61 = v110;
                paintTracker();
                task.delay(3.1, paintTracker);
            end;
        elseif p108 == "Open" then
            local success, result = pcall(function() -- Line: 422
                -- upvalues: Shared (ref), PlayerGui (ref), LocalPlayer (ref)
                require(Shared.LanternPanel).Get(PlayerGui, LocalPlayer).Open("story");
            end);

            if not success then
                warn("[StoryPresentation] quest log: " .. tostring(result));
            end;
        elseif p108 == "Gate" and typeof(p109) == "table" then
            playGate(p109);
        end;
    end;
end);
TileIndex.WorldChanged(function(p111) -- Line: 592
    -- upvalues: follow (copy)
    follow(p111);
end);
follow(TileIndex.Current());
ReplicatedStorage:GetAttributeChangedSignal("SeasonalEvents"):Connect(function() -- Line: 595
    -- upvalues: u43 (ref), follow (copy), TileIndex (copy)
    u43 = nil;
    follow(TileIndex.Current());
end);
local u112 = 0;
RunService.RenderStepped:Connect(function() -- Line: 601
    -- upvalues: u10 (copy), u11 (copy), u112 (ref), LocalPlayer (copy), u1 (ref), TILE_SIZE_X (copy), TILE_SIZE_Y (copy), StoryDialogue (copy), TileMath (copy), gatePosition (copy), StoryNpc (copy), StoryQuests (copy)
    if next(u10) == nil and next(u11) == nil then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - u112 < 0.03333333333333333 then
        return;
    end;

    u112 = os_clock_ret;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    for i, v in pairs(u10) do
        local npc = v.npc;
        local v113 = v;
        local v114 = i;
        local v115 = nil;

        for _, v2 in ipairs(u1) do
            if v2.npc == v114 then
                v115 = v2;
                break;
            end;
        end;

        local v116 = false;
        local facing = npc.facing;
        local x = npc.x;
        local y = npc.y;

        if npc.follow then
            x = v113.figure.position.X / TILE_SIZE_X;
            y = v113.figure.position.Y / TILE_SIZE_Y;
        end;

        if Character then
            local v117 = Character.Position.X / TILE_SIZE_X - x;
            local v118 = Character.Position.Y / TILE_SIZE_Y - y;

            if math.abs(v117) <= 4 then
                v116 = math.abs(v118) <= 3;
            else
                v116 = false;
            end;

            if math.abs(v117) <= 8 and math.abs(v118) <= 3 then
                if v117 < 0 then
                    facing = -1;
                else
                    facing = 1;
                end;
            end;
        end;

        local v119 = StoryDialogue.Playing();
        v113.figure.talking = v119;
        local v120 = TileMath.GridToWorld(npc.x, npc.y);

        if npc.follow then
            local Character2 = LocalPlayer.Character;
            local v121;

            if Character2 then
                v121 = Character2.PrimaryPart;
            else
                v121 = Character2;
            end;

            local v122;

            if Character2 and v121 then
                local v123 = Character2:GetAttribute("TopianFacing") == -1 and 1 or -1;
                v122 = Vector3.new(v121.Position.X + v123 * TILE_SIZE_X * 1.5, v121.Position.Y, v121.Position.Z);
            else
                v122 = nil;
            end;

            v120 = v122 or v113.figure.position;
            local position = v113.figure.position;

            if (v120 - position).Magnitude <= TILE_SIZE_X * 12 then
                v120 = position:Lerp(v120, 0.16);
            end;

            v116 = true;
        end;

        local v124, v125;

        if v114 == "wizard" then
            v124, v125 = gatePosition(os_clock_ret);
        else
            v124 = nil;
            v125 = nil;
        end;

        if v124 then
            v113.figure.talking = true;
            facing = v125 or facing;
        else
            v124 = v120;
        end;

        if (v124 - v113.figure.position).Magnitude > 0.01 then
            v113.figure.position = v124;
            v113.figure.anchor.Position = v124;
        end;

        StoryNpc.Step(v113.figure, v113.figure.position, facing);
        v113.near = v116;
        local v126 = v116 and not v119;

        if v126 then
            v126 = not npc.follow;

            if not v126 then
                if v115 == nil then
                    v126 = false;
                else
                    v126 = not (v115.done or v115.locked) and (v115.stage == "intro" and true or v115.stage == "outro");
                end;
            end;
        end;

        v113.buttons.Visible = v126;
        local v127;

        if v115 and v115.key == "chef" then
            if v115.done == true then
                v127 = true;
            elseif v115.stage == "task" then
                v127 = v115.chapter == v115.chapters;
            else
                v127 = false;
            end;
        else
            v127 = false;
        end;

        v113.diner.Visible = v127;

        if v113.action then
            local action = v113.action;
            local v128;

            if v115 then
                local v129 = StoryQuests.Get(v115.key);

                if v129 then
                    v129 = v129.action;
                end;

                if v129 then
                    if v115.done == true then
                        v128 = true;
                    elseif (v115.chapter or 0) >= v129.chapter then
                        v128 = v115.stage ~= "intro";
                    else
                        v128 = false;
                    end;
                else
                    v128 = false;
                end;
            else
                v128 = false;
            end;

            action.Visible = v128;
        end;

        local v130;

        if v115 == nil then
            v130 = false;
        else
            v130 = not (v115.done or v115.locked) and (v115.stage == "intro" and true or v115.stage == "outro");
        end;

        if v130 then
            if v116 then
                v116 = not v119;
            end;

            v130 = not v116;
        end;

        v113.mark.Visible = v130;
        local mark = v113.mark;
        local UDim2_new = UDim2.new;
        local math_sin_ret = math.sin(os_clock_ret * 3);
        local v131 = math.abs(math_sin_ret) * 3;
        mark.Position = UDim2_new(0.5, 0, 1, -18 - math.round(v131));
    end;

    local v132 = StoryDialogue.Playing();

    for _, v in pairs(u11) do
        local mate = v.mate;
        local facing = mate.facing;

        if Character then
            local v133 = Character.Position.X / TILE_SIZE_X - mate.x;
            facing = math.abs(v133) <= 8 and (v133 < 0 and -1 or 1) or facing;
        end;

        local v134 = TileMath.GridToWorld(mate.x, mate.y);

        if mate.float then
            local v135 = math.sin(os_clock_ret * 2) * TILE_SIZE_Y * 0.12;
            v134 = v134 + Vector3.new(0, v135, 0);
        end;

        v.figure.talking = v132;
        v.figure.position = v134;
        v.figure.anchor.Position = v134;
        StoryNpc.Step(v.figure, v134, facing);
    end;
end);
Story:FireServer("State");