-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedFirst = game:GetService("ReplicatedFirst");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TeleportService = game:GetService("TeleportService");
local u1 = 0;
local u2 = 0;

local function preloadItems() -- Line: 18
    -- upvalues: ReplicatedStorage (copy), u1 (ref), u2 (ref)
    local Shared = ReplicatedStorage:WaitForChild("Shared", 30);

    if Shared then
        Shared = Shared:WaitForChild("ItemRenderer", 30);
    end;

    if not (Shared and Shared:IsA("ModuleScript")) then
        return;
    end;

    local success, result = pcall(require, Shared);

    if not (success and (typeof(result) == "table" and typeof(result.PreloadNext) == "function")) then
        return;
    end;

    while true do
        local v3, v4, v5 = pcall(result.PreloadNext);

        if not (v3 and (typeof(v4) == "number" and typeof(v5) == "number")) then
            break;
        end;

        u1 = v4;
        u2 = v5;

        if v5 <= v4 then
            return;
        end;

        task.wait();
    end;
end;

if (function() -- Line: 33, Name: isServerHopArrival
    -- upvalues: TeleportService (copy), Players (copy)
    local success, result = pcall(function() -- Line: 34
        -- upvalues: TeleportService (ref)
        return TeleportService:GetArrivingTeleportGui();
    end);

    if success and result then
        return true;
    end;

    local success2, result2 = pcall(function() -- Line: 36
        -- upvalues: TeleportService (ref)
        return TeleportService:GetLocalPlayerTeleportData();
    end);

    if success2 and (typeof(result2) == "table" and (result2.world or (result2.staffWorld or (result2.refreshed or (result2.gathered or (result2.overflow or result2.host)))))) then
        return true;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    return LocalPlayer and LocalPlayer:FindFirstChild("ServerHopCover") and true or false;
end)() then
    task.spawn(function() -- Line: 49
        -- upvalues: preloadItems (copy)
        if not game:IsLoaded() then
            game.Loaded:Wait();
        end;

        preloadItems();
    end);

    return;
end;

local Color3_fromRGB_ret = Color3.fromRGB(7, 13, 20);
local Color3_fromRGB_ret2 = Color3.fromRGB(245, 196, 105);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "BootScreen";
ScreenGui.DisplayOrder = 100;
ScreenGui.ResetOnSpawn = false;
ScreenGui.IgnoreGuiInset = true;
ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
ScreenGui.ClipToDeviceSafeArea = false;
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
local Frame = Instance.new("Frame");
Frame.Name = "Night";
Frame.BackgroundColor3 = Color3_fromRGB_ret;
Frame.BorderSizePixel = 0;
Frame.Size = UDim2.fromScale(1, 1);
Frame.Active = true;
Frame.Parent = ScreenGui;
local ImageLabel = Instance.new("ImageLabel");
ImageLabel.Name = "FireflyCrest";
ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
ImageLabel.BackgroundTransparency = 1;
ImageLabel.Image = "rbxassetid://125210767219401";
ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel.ScaleType = Enum.ScaleType.Fit;
ImageLabel.Parent = ScreenGui;
local Frame2 = Instance.new("Frame");
Frame2.Name = "Firefly";
Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
Frame2.BackgroundColor3 = Color3_fromRGB_ret2;
Frame2.BorderSizePixel = 0;
Frame2.Size = UDim2.fromOffset(6, 6);
Frame2.ZIndex = 2;
Frame2.Parent = ScreenGui;
local Frame3 = Instance.new("Frame");
Frame3.Name = "Light";
Frame3.BackgroundColor3 = Color3.fromRGB(255, 248, 214);
Frame3.BorderSizePixel = 0;
Frame3.Position = UDim2.fromOffset(1, 1);
Frame3.Size = UDim2.fromOffset(4, 4);
Frame3.Parent = Frame2;
local ImageLabel2 = Instance.new("ImageLabel");
ImageLabel2.Name = "Loading";
ImageLabel2:SetAttribute("WinterCap", false);
ImageLabel2.AnchorPoint = Vector2.new(0.5, 0);
ImageLabel2.BackgroundTransparency = 1;
ImageLabel2.Image = "rbxassetid://91341236385036";
ImageLabel2.ImageRectSize = Vector2.new(30, 30);
ImageLabel2.ScaleType = Enum.ScaleType.Slice;
ImageLabel2.SliceCenter = Rect.new(8, 8, 21, 21);
ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel2.Parent = ScreenGui;
local Frame4 = Instance.new("Frame");
Frame4.Name = "ChatFill";
Frame4.BackgroundColor3 = Color3.fromRGB(13, 30, 44);
Frame4.BorderSizePixel = 0;
Frame4.Position = UDim2.fromOffset(7, 8);
Frame4.Size = UDim2.new(1, -17, 1, -18);
Frame4.Parent = ImageLabel2;

local function label(p6: string, p7: string, p8) -- Line: 126
    -- upvalues: Font_new_ret (copy), Frame4 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p6;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.Text = p7;
    TextLabel.TextColor3 = p8;
    TextLabel.TextSize = 16;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Parent = Frame4;

    return TextLabel;
end;

local Color3_fromRGB_ret3 = Color3.fromRGB(246, 250, 255);
local TextLabel = Instance.new("TextLabel");
TextLabel.Name = "Status";
TextLabel.BackgroundTransparency = 1;
TextLabel.FontFace = Font_new_ret;
TextLabel.Text = "Loading FireflyTopia";
TextLabel.TextColor3 = Color3_fromRGB_ret3;
TextLabel.TextSize = 16;
TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel.Parent = Frame4;
TextLabel.Position = UDim2.fromOffset(12, 4);
TextLabel.Size = UDim2.new(1, -80, 0, 24);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 233, 172);
local TextLabel2 = Instance.new("TextLabel");
TextLabel2.Name = "Percent";
TextLabel2.BackgroundTransparency = 1;
TextLabel2.FontFace = Font_new_ret;
TextLabel2.Text = "";
TextLabel2.TextColor3 = Color3_fromRGB_ret4;
TextLabel2.TextSize = 16;
TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel2.Parent = Frame4;
TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
TextLabel2.Position = UDim2.new(1, -64, 0, 4);
TextLabel2.Size = UDim2.fromOffset(52, 24);
local Frame5 = Instance.new("Frame");
Frame5.Name = "Track";
Frame5.BackgroundColor3 = Color3_fromRGB_ret;
Frame5.BorderSizePixel = 0;
Frame5.Position = UDim2.fromOffset(12, 34);
Frame5.Size = UDim2.new(1, -24, 0, 8);
Frame5.Parent = Frame4;
local Frame6 = Instance.new("Frame");
Frame6.Name = "Fill";
Frame6.BackgroundColor3 = Color3_fromRGB_ret2;
Frame6.BorderSizePixel = 0;
Frame6.Size = UDim2.fromScale(0, 1);
Frame6.Parent = Frame5;
local Color3_fromRGB_ret5 = Color3.fromRGB(166, 191, 208);
local TextLabel3 = Instance.new("TextLabel");
TextLabel3.Name = "Version";
TextLabel3.BackgroundTransparency = 1;
TextLabel3.FontFace = Font_new_ret;
TextLabel3.Text = "";
TextLabel3.TextColor3 = Color3_fromRGB_ret5;
TextLabel3.TextSize = 16;
TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel3.Parent = Frame4;
TextLabel3.AnchorPoint = Vector2.new(0, 1);
TextLabel3.Size = UDim2.fromOffset(220, 20);
TextLabel3.TextSize = 12;
TextLabel3.Parent = ScreenGui;

local function layout() -- Line: 168
    -- upvalues: ScreenGui (copy), GuiService (copy), ImageLabel (copy), Frame2 (copy), ImageLabel2 (copy), TextLabel (copy), TextLabel2 (copy), TextLabel3 (copy)
    local AbsoluteSize = ScreenGui.AbsoluteSize;
    local GuiInset, v9 = GuiService:GetGuiInset();
    local math_max_ret = math.max(0, AbsoluteSize.X - GuiInset.X - v9.X);
    local v10 = AbsoluteSize.Y < 430;
    local v11 = v10 and 48 or 96;
    local v12 = v10 and 8 or 14;
    local math_clamp_ret = math.clamp(math_max_ret - 32, 0, 352);
    local math_round_ret = math.round(GuiInset.X + math_max_ret * 0.5);
    local math_round_ret2 = math.round((AbsoluteSize.Y - v11 - v12 - 70) * 0.5);
    ImageLabel.Size = UDim2.fromOffset(v11, v11);
    ImageLabel.Position = UDim2.fromOffset(math_round_ret, math_round_ret2 + v11 * 0.5);
    Frame2.Position = ImageLabel.Position;
    ImageLabel2.Size = UDim2.fromOffset(math_clamp_ret, 70);
    ImageLabel2.Position = UDim2.fromOffset(math_round_ret, math_round_ret2 + v11 + v12);
    TextLabel.TextSize = math_clamp_ret < 296 and 14 or 16;
    TextLabel2.TextSize = TextLabel.TextSize;
    TextLabel3.Position = UDim2.new(0, GuiInset.X + 16, 1, -v9.Y - 12);
end;

ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
ScreenGui.Parent = PlayerGui;
layout();
ReplicatedFirst:RemoveDefaultLoadingScreen();
local u13 = 0;
local u14 = 0;
local u15 = 0;
local os_clock_ret = os.clock();
local u19 = RunService.PreRender:Connect(function(p16) -- Line: 199
    -- upvalues: GuiService (copy), Frame3 (copy), os_clock_ret (copy), u14 (ref), u13 (ref), Frame6 (copy), u15 (ref), TextLabel2 (copy)
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v17;

    if ReducedMotionEnabled then
        v17 = 0;
    else
        local v18 = (os.clock() - os_clock_ret) * 4;
        v17 = math.sin(v18) * 0.25 + 0.25;
    end;

    Frame3.BackgroundTransparency = v17;

    if u14 == u13 then
        return;
    end;

    u14 = u14 + (u13 - u14) * (1 - math.exp(-p16 * 16));

    if ReducedMotionEnabled or u13 - u14 < 0.002 then
        u14 = u13;
    end;

    Frame6.Size = UDim2.fromScale(u14, 1);
    local math_floor_ret = math.floor(u14 * 100);

    if math_floor_ret ~= u15 then
        u15 = math_floor_ret;
        TextLabel2.Text = tostring(math_floor_ret) .. "%";
    end;
end);
ScreenGui.Destroying:Once(function() -- Line: 212
    -- upvalues: u19 (copy)
    u19:Disconnect();
end);

if not game:IsLoaded() then
    game.Loaded:Wait();
end;

u13 = 0.12;

local function collectTitleArt() -- Line: 218
    -- upvalues: ReplicatedStorage (copy), TextLabel3 (copy)
    local Shared = ReplicatedStorage:WaitForChild("Shared", 10);

    if not Shared then
        return {};
    end;

    local GameVersion = Shared:FindFirstChild("GameVersion");

    if GameVersion and GameVersion:IsA("ModuleScript") then
        local success, result = pcall(require, GameVersion);

        if success and (typeof(result) == "table" and typeof(result.LABEL) == "string") then
            TextLabel3.Text = "FireflyTopia " .. result.LABEL;
        end;
    end;

    local AssetImages = Shared:WaitForChild("AssetImages", 10);

    if not (AssetImages and AssetImages:IsA("ModuleScript")) then
        return {};
    end;

    local v20 = require(AssetImages);
    local WinterSeason = Shared:FindFirstChild("WinterSeason");
    local v21 = "fireflytopialogo-transparent.png";
    local v22 = "fireflytopialogo-glint.png";

    if WinterSeason and WinterSeason:IsA("ModuleScript") then
        local success, result = pcall(require, WinterSeason);

        if success and typeof(result) == "table" then
            v21 = result.Logo();
            v22 = result.LogoGlint();
        end;
    end;

    local v23 = {};

    for _, v in ipairs({
        "fyreflyteam-light.png",
        v21,
        v22,
        "gui_box.png",
        "gui_box_starlight.png",
        "gui_box_frost.png",
        "gui_box_upwhite.png",
        "starlight_title_icons.png",
        "starlight_crest.png",
        "starlight_winter_bg.png",
        "starlight_loading_panes.png",
        "starlight_lantern.png",
        "snowcap_left.png",
        "snowcap_mid.png",
        "snowcap_right.png",
        "snowflake.png"
    }) do
        local v24 = v20.Get(v);

        if typeof(v24) == "string" and v24 ~= "" then
            table.insert(v23, v24);
        end;
    end;

    return v23;
end;

local u25 = false;
task.spawn(function() -- Line: 266
    -- upvalues: preloadItems (copy), u25 (ref)
    pcall(preloadItems);
    u25 = true;
end);
local u26 = false;
local u27 = 0;
task.spawn(function() -- Line: 273
    -- upvalues: collectTitleArt (copy), ContentProvider (copy), u27 (ref), u26 (ref)
    local success, result = pcall(collectTitleArt);

    if success and #result > 0 then
        local u28 = 0;
        pcall(function() -- Line: 277
            -- upvalues: ContentProvider (ref), result (copy), u28 (ref), u27 (ref)
            ContentProvider:PreloadAsync(result, function() -- Line: 278
                -- upvalues: u28 (ref), u27 (ref), result (ref)
                u28 = u28 + 1;
                u27 = math.min(1, u28 / #result);
            end);
        end);
    end;

    u27 = 1;
    u26 = true;
end);
local v29 = os.clock() + 12;

while ScreenGui.Parent and not (u26 and u25) and os.clock() < v29 do
    local math_min_ret = math.min(0.99, (u27 + (u25 and 1 or (u2 <= 0 and 0 or u1 / u2))) * 0.44 + 0.12);
    u13 = math.max(u13, math_min_ret);

    if u26 and os.clock() - os_clock_ret > 1 then
        TextLabel.Text = "Loading items";
    end;

    task.wait(0.05);
end;

if not ScreenGui.Parent then
    return;
end;

u13 = 1;

while u14 < 1 and ScreenGui.Parent do
    task.wait();
end;

if not ScreenGui.Parent then
    return;
end;

u19:Disconnect();
Frame3.BackgroundTransparency = 0;
local os_clock_ret2 = os.clock();
local v30 = 0;

while v30 < 1 and ScreenGui.Parent do
    RunService.PreRender:Wait();
    local v31 = (os.clock() - os_clock_ret2) / 0.2;
    v30 = math.min(1, v31);
    ImageLabel.ImageTransparency = v30;
    ImageLabel2.ImageTransparency = v30;
    Frame4.BackgroundTransparency = v30;
    TextLabel.TextTransparency = v30;
    TextLabel2.TextTransparency = v30;
    TextLabel3.TextTransparency = v30;
    Frame5.BackgroundTransparency = v30;
    Frame6.BackgroundTransparency = v30;
end;

if not ScreenGui.Parent then
    return;
end;

ScreenGui:SetAttribute("Ready", true);
task.delay(20, function() -- Line: 321
    -- upvalues: ScreenGui (copy)
    if ScreenGui.Parent then
        ScreenGui:Destroy();
    end;
end);