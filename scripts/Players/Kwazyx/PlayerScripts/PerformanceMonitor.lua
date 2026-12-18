-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local ContentProvider = game:GetService("ContentProvider");
local Stats = game:GetService("Stats");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local ClientSettings = require(Shared:WaitForChild("ClientSettings"));
local GameConsole = require(Shared:WaitForChild("GameConsole"));
local GameVersion = require(Shared:WaitForChild("GameVersion"));
local GraphicsSettings = require(Shared:WaitForChild("GraphicsSettings"));
local TileIndex = require(Shared:WaitForChild("TileIndex"));
local WorldNames = require(Shared:WaitForChild("WorldNames"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "PerformanceOverlay";
ScreenGui.ResetOnSpawn = false;
ScreenGui.DisplayOrder = 11;
ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
ScreenGui.Enabled = false;
ScreenGui.Parent = PlayerGui;
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
local TextLabel = Instance.new("TextLabel");
TextLabel.Name = "Fps";
TextLabel.AutomaticSize = Enum.AutomaticSize.XY;
TextLabel.Size = UDim2.fromOffset(0, 22);
TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel.AnchorPoint = Vector2.new(0, 1);
TextLabel.Position = UDim2.new(0, 8, 1, -8);
TextLabel.BackgroundColor3 = Color3.fromRGB(8, 26, 38);
TextLabel.BackgroundTransparency = 0.3;
TextLabel.BorderSizePixel = 0;
TextLabel.FontFace = Font_new_ret;
TextLabel.TextSize = 15;
TextLabel.TextColor3 = Color3.new(1, 1, 1);
TextLabel.TextStrokeTransparency = 1;
TextLabel.Text = "-- FPS";
TextLabel.Parent = ScreenGui;
local UICorner = Instance.new("UICorner");
UICorner.CornerRadius = UDim.new(0, 5);
UICorner.Parent = TextLabel;
local UIPadding = Instance.new("UIPadding");
UIPadding.PaddingLeft = UDim.new(0, 7);
UIPadding.PaddingRight = UDim.new(0, 7);
UIPadding.Parent = TextLabel;
local ScreenGui2 = Instance.new("ScreenGui");
ScreenGui2.Name = "VersionCorner";
ScreenGui2.ResetOnSpawn = false;
ScreenGui2.DisplayOrder = 11;
ScreenGui2.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
ScreenGui2.Parent = PlayerGui;
local TextLabel2 = Instance.new("TextLabel");
TextLabel2.Name = "Version";
TextLabel2.AutomaticSize = Enum.AutomaticSize.XY;
TextLabel2.Size = UDim2.fromOffset(0, 0);
TextLabel2.AnchorPoint = Vector2.new(1, 1);
TextLabel2.Position = UDim2.new(1, -8, 1, -8);
TextLabel2.BackgroundTransparency = 1;
TextLabel2.FontFace = Font_new_ret;
TextLabel2.TextSize = 14;
TextLabel2.TextColor3 = Color3.new(1, 1, 1);
TextLabel2.TextTransparency = 0.25;
TextLabel2.Text = GameVersion.LABEL;
TextLabel2.Parent = ScreenGui2;
local UIStroke = Instance.new("UIStroke");
UIStroke.Color = Color3.fromRGB(8, 26, 38);
UIStroke.Thickness = 1;
UIStroke.Transparency = 0.78;
UIStroke.Parent = TextLabel2;
local Color3_fromRGB_ret = Color3.fromRGB(150, 240, 130);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 220, 110);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 130, 120);

local function isShown(p1: userdata) -- Line: 106
    while p1 and p1:IsA("GuiObject") do
        if not p1.Visible then
            return false;
        end;

        p1 = p1.Parent;
    end;

    local v2;

    if p1 == nil then
        v2 = false;
    else
        v2 = p1:IsA("ScreenGui") and p1.Enabled;
    end;

    return v2;
end;

local function bottomGap(p3: userdata, p4: string) -- Line: 116
    -- upvalues: PlayerGui (copy), isShown (copy)
    local TopianTouchControls = PlayerGui:FindFirstChild("TopianTouchControls");

    if TopianTouchControls then
        TopianTouchControls = TopianTouchControls:FindFirstChild(p4);
    end;

    return not (TopianTouchControls and (TopianTouchControls:IsA("GuiObject") and (isShown(TopianTouchControls) and TopianTouchControls.AbsoluteSize.Y > 0))) and 8 or math.max(8, p3.AbsolutePosition.Y + p3.AbsoluteSize.Y - TopianTouchControls.AbsolutePosition.Y + 6);
end;

local function placeLabel() -- Line: 126
    -- upvalues: TextLabel (copy), bottomGap (copy), ScreenGui (copy)
    TextLabel.Position = UDim2.new(0, 8, 1, -bottomGap(ScreenGui, "MovePad"));
end;

local function placeVersion() -- Line: 130
    -- upvalues: TextLabel2 (copy), bottomGap (copy), ScreenGui2 (copy)
    TextLabel2.Position = UDim2.new(1, -8, 1, -bottomGap(ScreenGui2, "Jump"));
end;

TextLabel2.Position = UDim2.new(1, -8, 1, -bottomGap(ScreenGui2, "Jump"));
GraphicsSettings.Changed:Connect(function() -- Line: 135, Name: syncVisible
    -- upvalues: ScreenGui (copy), GraphicsSettings (copy), TextLabel (copy), bottomGap (copy)
    ScreenGui.Enabled = GraphicsSettings.ShowFps();

    if ScreenGui.Enabled then
        TextLabel.Position = UDim2.new(0, 8, 1, -bottomGap(ScreenGui, "MovePad"));
    end;
end);
ScreenGui.Enabled = GraphicsSettings.ShowFps();

if ScreenGui.Enabled then
    TextLabel.Position = UDim2.new(0, 8, 1, -bottomGap(ScreenGui, "MovePad"));
end;

local u5 = true;
UserInputService.WindowFocused:Connect(function() -- Line: 143
    -- upvalues: u5 (ref)
    u5 = true;
end);
UserInputService.WindowFocusReleased:Connect(function() -- Line: 144
    -- upvalues: u5 (ref)
    u5 = false;
end);
local u6 = {};
local u7 = {};
local u8 = RunService:IsStudio();
local u9 = nil;
local u10 = nil;

local function considerAutoBoost(p11: number, p12: boolean) -- Line: 154
    -- upvalues: u8 (ref), GraphicsSettings (copy), WorldNames (copy), LocalPlayer (copy), u10 (ref), u9 (ref), u6 (copy), u7 (copy), u5 (ref), PlayerGui (copy), GameConsole (copy)
    if u8 then
        return;
    end;

    if GraphicsSettings.HasChoice() or GraphicsSettings.Boost() then
        u8 = true;

        return;
    end;

    local v13 = WorldNames.Folder(LocalPlayer);

    if v13 ~= u10 then
        u10 = v13;
        local v14;

        if v13 then
            v14 = os.clock();
        else
            v14 = nil;
        end;

        u9 = v14;
        table.clear(u6);
        table.clear(u7);
    end;

    local v15 = u9;

    if not (v13 and (v15 and (u5 and (PlayerGui:GetAttribute("WorldMenuOpen") ~= true and os.clock() - v15 >= 6)))) then
        return;
    end;

    table.insert(u6, p11);
    table.insert(u7, p12);

    if #u6 > 24 then
        table.remove(u6, 1);
    end;

    if #u7 > 24 then
        table.remove(u7, 1);
    end;

    if #u6 < 24 then
        return;
    end;

    local v16 = 0;
    local v17 = 0;

    for _, v in ipairs(u6) do
        v16 = v16 + v;
    end;

    for _, v in ipairs(u7) do
        if v then
            v17 = v17 + 1;
        end;
    end;

    if v16 / #u6 >= 27 and v17 < 6 then
        return;
    end;

    u8 = true;
    GraphicsSettings.Set("boost", true);

    if GraphicsSettings.Detail() > 0.6 then
        GraphicsSettings.Set("detail", 0.6);
    end;

    task.spawn(function() -- Line: 185
        -- upvalues: GameConsole (ref)
        GameConsole.WaitForMount().Write("`5Performance Boost`` is now on to keep the game smooth. Change it in `wMenu > Options``.");
    end);
end;

local u18 = 0;
local u19 = 0;
local u20 = 0;
RunService:BindToRenderStep("PerformanceMonitorFirst", Enum.RenderPriority.First.Value, function() -- Line: 195
    -- upvalues: u18 (ref)
    u18 = os.clock();
end);
RunService:BindToRenderStep("PerformanceMonitorLast", Enum.RenderPriority.Last.Value, function() -- Line: 198
    -- upvalues: u19 (ref), u18 (ref), u20 (ref)
    u19 = os.clock() - u18;

    if u20 < u19 then
        u20 = u19;
    end;
end);
local u21 = {};
local u22 = nil;
local u23 = 0;
local u24 = 0;
local u25 = 0;
local u26 = 0;

local function renderStats() -- Line: 214
    -- upvalues: Stats (copy)
    local u27 = 0;
    local u28 = 0;
    local u29 = 0;
    local u30 = 0;
    pcall(function() -- Line: 216
        -- upvalues: Stats (ref), u27 (ref), u28 (ref), u29 (ref), u30 (ref)
        local v31 = Stats;
        u27 = v31.RenderCPUFrameTime * 1000;
        u28 = v31.RenderGPUFrameTime * 1000;
        u29 = v31.SceneDrawcallCount;
        u30 = v31.UI3DDrawcallCount + v31.UI2DDrawcallCount;
    end);

    return u27, u28, u29, u30;
end;

local function instanceCount() -- Line: 224
    -- upvalues: Stats (copy)
    return Stats.InstanceCount;
end;

local u32 = {
    world = 0,
    art = 0,
    gui = 0
};
local u33 = {};
local u34 = {};

local function worldOf(p35: userdata, p36: userdata) -- Line: 238
    while p35.Parent and p35.Parent ~= p36 do
        p35 = p35.Parent;
    end;

    if p35.Parent == p36 then
        return p35.Name;
    end;

    return nil;
end;

local function watchTally(p37: boolean) -- Line: 243
    -- upvalues: u33 (copy), u32 (copy), u34 (ref), PlayerGui (copy)
    for _, v in ipairs(u33) do
        v:Disconnect();
    end;

    table.clear(u33);

    if not p37 then
        return;
    end;

    local Worlds = workspace:FindFirstChild("Worlds");

    local function track(p38: userdata, u39: string, u40: userdata?) -- Line: 248
        -- upvalues: u33 (ref), u32 (ref)
        table.insert(u33, p38.DescendantAdded:Connect(function(p41) -- Line: 249
            -- upvalues: u40 (copy), u32 (ref), u39 (copy)
            if u40 and p41:IsDescendantOf(u40) then
                return;
            end;

            local v42 = u32;
            local v43 = u39;
            v42[v43] = v42[v43] + 1;
        end));
        table.insert(u33, p38.DescendantRemoving:Connect(function(p44) -- Line: 253
            -- upvalues: u40 (copy), u32 (ref), u39 (copy)
            if u40 and p44:IsDescendantOf(u40) then
                return;
            end;

            local v45 = u32;
            local v46 = u39;
            v45[v46] = v45[v46] - 1;
        end));
    end;

    if Worlds then
        track(Worlds, "world");
        table.insert(u33, Worlds.DescendantAdded:Connect(function(p47) -- Line: 261
            -- upvalues: Worlds (copy), u34 (ref)
            local v48 = Worlds;

            while p47.Parent and p47.Parent ~= v48 do
                p47 = p47.Parent;
            end;

            local v49;

            if p47.Parent == v48 then
                v49 = p47.Name;
            else
                v49 = nil;
            end;

            if v49 then
                u34[v49] = (u34[v49] or 0) + 1;
            end;
        end));
        table.insert(u33, Worlds.DescendantRemoving:Connect(function(p50) -- Line: 265
            -- upvalues: Worlds (copy), u34 (ref)
            local v51 = Worlds;

            while p50.Parent and p50.Parent ~= v51 do
                p50 = p50.Parent;
            end;

            local v52;

            if p50.Parent == v51 then
                v52 = p50.Name;
            else
                v52 = nil;
            end;

            if v52 then
                u34[v52] = (u34[v52] or 0) - 1;
            end;
        end));
    end;

    track(workspace, "art", Worlds);
    track(PlayerGui, "gui");
end;

local u53 = false;
GraphicsSettings.Changed:Connect(function() -- Line: 274, Name: syncTally
    -- upvalues: ScreenGui (copy), u53 (ref), watchTally (copy)
    if ScreenGui.Enabled == u53 then
        return;
    end;

    u53 = ScreenGui.Enabled;
    watchTally(u53);
end);

if ScreenGui.Enabled ~= u53 then
    u53 = ScreenGui.Enabled;
    watchTally(u53);
end;

task.spawn(function() -- Line: 282
    -- upvalues: u53 (ref), watchTally (copy)
    workspace:WaitForChild("Worlds");

    if u53 then
        watchTally(true);
    end;
end);
local u54 = {};
local u55 = nil;

local function addWorlds(p56: table, p57: table) -- Line: 297
    local byWorld = p57.byWorld;

    if not byWorld then
        return;
    end;

    local v58 = p56.byWorld or {};

    for i, v in pairs(byWorld) do
        v58[i] = (v58[i] or 0) + v;
    end;

    p56.byWorld = v58;
end;

local function mostMoved(p59: table) -- Line: 306
    -- upvalues: WorldNames (copy), LocalPlayer (copy)
    local v60 = 0;
    local v61 = nil;

    for i, v in pairs(p59.byWorld or {}) do
        if math.abs(v) > math.abs(v60) then
            v61 = i;
            v60 = v;
        end;
    end;

    if not v61 or math.abs(v60) < 50 then
        return "";
    end;

    local v62 = WorldNames.Current(LocalPlayer) == v61;

    return string.format(" %s %+d (%s)", v61, v60, v62 and "yours" or "another world");
end;

local function finishHitch(p63: table) -- Line: 316
    -- upvalues: mostMoved (copy), u22 (ref), u55 (ref)
    local sum = p63.sum;
    local math_abs_ret = math.abs(sum.made);
    local math_abs_ret2 = math.abs(sum.world);
    local math_abs_ret3 = math.abs(sum.art);
    local math_abs_ret4 = math.abs(sum.gui);
    local math_max_ret = math.max(math_abs_ret, math_abs_ret2, math_abs_ret3, math_abs_ret4);
    local v64 = mostMoved(sum);
    u22 = p63.line .. (math_max_ret < 50 and "" or string.format(", %+d obj (world %+d art %+d gui %+d other %+d)", sum.made, sum.world, sum.art, sum.gui, sum.made - sum.world - sum.art - sum.gui)) .. (math.abs(sum.tiles) < 50 and "" or string.format(", %+d tiles", sum.tiles)) .. v64;

    if v64 ~= "" then
        print(string.format("[FPS] %s hitch %s:%s", os.date("%H:%M:%S"), p63.line, v64));
    end;

    u55 = nil;
end;

local function trackHitch(p65: number) -- Line: 330
    -- upvalues: instanceCount (copy), u24 (ref), TileIndex (copy), u32 (copy), u25 (ref), u34 (ref), u54 (copy), u55 (ref), addWorlds (copy), finishHitch (copy), u26 (ref), Stats (copy), u21 (copy), u23 (ref), u19 (ref), ContentProvider (copy), u22 (ref)
    local success, result = pcall(instanceCount);

    if not success then
        result = u24;
    end;

    local v66 = TileIndex.Count();
    local v67 = {
        made = result - u24,
        world = u32.world,
        art = u32.art,
        gui = u32.gui,
        tiles = v66 - u25
    };
    local v68;

    if next(u34) then
        v68 = u34;
    else
        v68 = nil;
    end;

    v67.byWorld = v68;

    if v67.byWorld then
        u34 = {};
    end;

    u24 = result;
    u25 = v66;
    u32.world = 0;
    u32.art = 0;
    u32.gui = 0;
    table.insert(u54, v67);

    if #u54 > 3 then
        table.remove(u54, 1);
    end;

    local v69 = u55;

    if v69 then
        local sum = v69.sum;
        sum.made = sum.made + v67.made;
        sum.world = sum.world + v67.world;
        sum.art = sum.art + v67.art;
        sum.gui = sum.gui + v67.gui;
        sum.tiles = sum.tiles + v67.tiles;
        addWorlds(sum, v67);
        v69.frames = v69.frames - 1;

        if v69.frames <= 0 then
            finishHitch(v69);
        end;
    end;

    if p65 < math.max(0.028, u26 * 1.6) then
        return;
    end;

    local u70 = 0;
    local u71 = 0;
    local u72 = 0;
    local u73 = 0;
    pcall(function() -- Line: 216
        -- upvalues: Stats (ref), u70 (ref), u71 (ref), u72 (ref), u73 (ref)
        local v74 = Stats;
        u70 = v74.RenderCPUFrameTime * 1000;
        u71 = v74.RenderGPUFrameTime * 1000;
        u72 = v74.SceneDrawcallCount;
        u73 = v74.UI3DDrawcallCount + v74.UI2DDrawcallCount;
    end);
    table.insert(u21, os.clock());
    u23 = os.clock();
    local v75 = u55;

    if v75 then
        finishHitch(v75);
    end;

    local v76 = {
        made = 0,
        world = 0,
        art = 0,
        gui = 0,
        tiles = 0
    };

    for _, v in ipairs(u54) do
        v76.made = v76.made + v.made;
        v76.world = v76.world + v.world;
        v76.art = v76.art + v.art;
        v76.gui = v76.gui + v.gui;
        v76.tiles = v76.tiles + v.tiles;
        addWorlds(v76, v);
    end;

    local v77 = string.format("%d ms: cpu %d gpu %d steps %d ms", math.round(p65 * 1000), math.round(u70), math.round(u71), (math.round(u19 * 1000))) .. (ContentProvider.RequestQueueSize > 0 and ", loading" or "");
    u22 = v77;
    u55 = {
        frames = 2,
        line = v77,
        sum = v76
    };
end;

local function announceLowEnd() -- Line: 379
    -- upvalues: GameConsole (copy)
    task.spawn(function() -- Line: 380
        -- upvalues: GameConsole (ref)
        local v78 = GameConsole.WaitForMount();
        v78.Write("Phones start on `5Low graphics`` with `5Performance Boost`` on, for smoother play. Raise them anytime in `wMenu > Options`` or `wSettings`` on the title screen.");
        v78.Reveal();
    end);
end;

if ClientSettings.AppliedLowEndDefaults() then
    task.spawn(function() -- Line: 380
        -- upvalues: GameConsole (copy)
        local v79 = GameConsole.WaitForMount();
        v79.Write("Phones start on `5Low graphics`` with `5Performance Boost`` on, for smoother play. Raise them anytime in `wMenu > Options`` or `wSettings`` on the title screen.");
        v79.Reveal();
    end);
else
    ClientSettings.LowEndDefaultsApplied:Once(announceLowEnd);
end;

local function musicCost() -- Line: 394
    -- upvalues: PlayerGui (copy)
    local Attribute = PlayerGui:GetAttribute("MusicStepMs");

    return typeof(Attribute) ~= "number" and "" or string.format("  music %.1f ms", Attribute);
end;

local u80 = 0;
local u81 = 0;
local u82 = 0;
RunService.RenderStepped:Connect(function(p83: number) -- Line: 400
    -- upvalues: u80 (ref), u81 (ref), u82 (ref), ScreenGui (copy), trackHitch (copy), u26 (ref), TextLabel2 (copy), bottomGap (copy), ScreenGui2 (copy), ContentProvider (copy), Stats (copy), LocalPlayer (copy), u21 (copy), TextLabel (copy), TileIndex (copy), u20 (ref), PlayerGui (copy), u22 (ref), u23 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), considerAutoBoost (copy)
    u80 = u80 + 1;
    u81 = u81 + p83;

    if u82 < p83 then
        u82 = p83;
    end;

    if ScreenGui.Enabled then
        trackHitch(p83);
    end;

    if u81 < 0.5 then
        return;
    end;

    local v84 = u80 / u81;
    u26 = u81 / u80;
    TextLabel2.Position = UDim2.new(1, -8, 1, -bottomGap(ScreenGui2, "Jump"));
    local RequestQueueSize = ContentProvider.RequestQueueSize;

    if ScreenGui.Enabled then
        local u85 = 0;
        local u86 = 0;
        local u87 = 0;
        pcall(function() -- Line: 413
            -- upvalues: u85 (ref), Stats (ref), u86 (ref), u87 (ref)
            u85 = Stats:GetTotalMemoryUsageMb();
            u86 = Stats.InstanceCount;
            u87 = Stats.DataReceiveKbps;
        end);
        local u88 = 0;
        pcall(function() -- Line: 419
            -- upvalues: u88 (ref), LocalPlayer (ref)
            u88 = LocalPlayer:GetNetworkPing() * 1000;
        end);
        local u89 = 0;
        local u90 = 0;
        local u91 = 0;
        local u92 = 0;
        pcall(function() -- Line: 216
            -- upvalues: Stats (ref), u89 (ref), u90 (ref), u91 (ref), u92 (ref)
            local v93 = Stats;
            u89 = v93.RenderCPUFrameTime * 1000;
            u90 = v93.RenderGPUFrameTime * 1000;
            u91 = v93.SceneDrawcallCount;
            u92 = v93.UI3DDrawcallCount + v93.UI2DDrawcallCount;
        end);
        local os_clock_ret = os.clock();

        while u21[1] and os_clock_ret - u21[1] > 10 do
            table.remove(u21, 1);
        end;

        local string_format_ret = string.format("%d FPS  %d ms", math.round(v84), (math.round(u82 * 1000)));
        local v94 = RequestQueueSize <= 0 and "" or string.format("  %d loading", RequestQueueSize);
        local string_format_ret2 = string.format("\n%d MB  %.1fk obj  %.1fk tiles  %d KB/s  %d ms ping", math.round(u85), u86 / 1000, TileIndex.Count() / 1000, math.round(u87), (math.round(u88)));
        local string_format_ret3 = string.format("\ncpu %.1f  gpu %.1f  steps %.1f ms  %d+%d draws", u89, u90, u20 * 1000, u91, u92);
        local Attribute = PlayerGui:GetAttribute("MusicStepMs");
        TextLabel.Text = string_format_ret .. v94 .. string_format_ret2 .. string_format_ret3 .. (typeof(Attribute) ~= "number" and "" or string.format("  music %.1f ms", Attribute)) .. (not u22 and "" or string.format("\n%d hitches/%ds  last %ds ago %s", #u21, 10, math.floor(os_clock_ret - u23), u22));
        local v95;

        if v84 >= 50 then
            v95 = Color3_fromRGB_ret;
        elseif v84 >= 30 then
            v95 = Color3_fromRGB_ret2;
        else
            v95 = Color3_fromRGB_ret3;
        end;

        TextLabel.TextColor3 = v95;
        TextLabel.Position = UDim2.new(0, 8, 1, -bottomGap(ScreenGui, "MovePad"));
    end;

    local v96;

    if u82 > 0.1 then
        v96 = RequestQueueSize == 0;
    else
        v96 = false;
    end;

    considerAutoBoost(v84, v96);
    u80 = 0;
    u81 = 0;
    u82 = 0;
    u20 = 0;
end);