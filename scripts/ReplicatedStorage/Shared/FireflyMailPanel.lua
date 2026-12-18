-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local FireflyMailConfig = require(script_Parent.FireflyMailConfig);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GrowtopiaText = require(script_Parent.GrowtopiaText);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local WorldNames = require(script_Parent.WorldNames);
local u1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local COUNT_FONT = InventoryChrome.COUNT_FONT;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(234, 247, 252);
local Color3_fromRGB_ret3 = Color3.fromRGB(216, 242, 250);
local Color3_fromRGB_ret4 = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret5 = Color3.fromRGB(198, 228, 240);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 216, 122);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 230, 158);
local Color3_fromRGB_ret8 = Color3.fromRGB(245, 196, 105);
local Color3_fromRGB_ret9 = Color3.fromRGB(242, 192, 76);
local Color3_fromRGB_ret10 = Color3.fromRGB(82, 62, 20);
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 216, 102);
local Color3_fromRGB_ret12 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret13 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret14 = Color3.fromRGB(8, 30, 40);
local Color3_fromRGB_ret15 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret16 = Color3.fromRGB(10, 38, 52);
local Color3_fromRGB_ret17 = Color3.fromRGB(24, 84, 112);
local Color3_fromRGB_ret18 = Color3.fromRGB(29, 98, 128);
local Color3_fromRGB_ret19 = Color3.fromRGB(17, 59, 79);
local Color3_fromRGB_ret20 = Color3.fromRGB(22, 64, 84);
local Primary = InventoryChrome.ButtonColors.Primary;
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Secondary2 = InventoryChrome.ButtonColors.Secondary;
local Hover = InventoryChrome.ButtonColors.Hover;
local Color3_fromRGB_ret21 = Color3.fromRGB(44, 78, 94);
local Color3_fromRGB_ret22 = Color3.fromRGB(201, 242, 101);
local Color3_fromRGB_ret23 = Color3.fromRGB(19, 38, 12);
local Color3_fromRGB_ret24 = Color3.fromRGB(184, 24, 56);
local Danger = InventoryChrome.ButtonColors.Danger;
local Color3_fromRGB_ret25 = Color3.fromRGB(196, 26, 66);
local Color3_fromRGB_ret26 = Color3.fromRGB(255, 180, 168);
local Color3_fromRGB_ret27 = Color3.fromRGB(255, 214, 208);
local Color3_fromRGB_ret28 = Color3.fromRGB(20, 86, 60);
local Color3_fromRGB_ret29 = Color3.fromRGB(176, 250, 208);
local Color3_fromRGB_ret30 = Color3.fromRGB(34, 76, 96);
local Color3_fromRGB_ret31 = Color3.fromRGB(220, 238, 245);
local Color3_fromRGB_ret32 = Color3.fromRGB(20, 75, 99);
local Color3_fromRGB_ret33 = Color3.fromRGB(24, 84, 112);
local Color3_fromRGB_ret34 = Color3.fromRGB(8, 30, 44);
local Color3_fromRGB_ret35 = Color3.fromRGB(4, 16, 24);
local Color3_fromRGB_ret36 = Color3.fromRGB(180, 192, 200);
local ICON_SHEET = FireflyMailConfig.ICON_SHEET;
local ICON_CELL = FireflyMailConfig.ICON_CELL;

local function uploadedUrl(p2: string) -- Line: 101
    -- upvalues: AssetImages (copy)
    local v3 = AssetImages.Get(p2);

    if string.find(v3, "^rbxassetid://") then
        return v3;
    end;

    return nil;
end;

local u4 = AssetImages.Get("options_button.png");

if not string.find(u4, "^rbxassetid://") then
    u4 = nil;
end;

local u5 = AssetImages.Get("options_track.png");

if not string.find(u5, "^rbxassetid://") then
    u5 = nil;
end;

local function moving() -- Line: 109
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function blank(p6: userdata, p7: string) -- Line: 113
    local Frame = Instance.new("Frame");
    Frame.Name = p7;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p6;

    return Frame;
end;

local function wellFrame(p8: userdata, p9: string, p10, p11, p12: number) -- Line: 122
    -- upvalues: Color3_fromRGB_ret14 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p9;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p10;
    Frame.BorderSizePixel = 2;
    Frame.BorderMode = Enum.BorderMode.Inset;
    Frame.BorderColor3 = p11 or Color3_fromRGB_ret14;
    Frame.ZIndex = p12;
    Frame.Parent = p8;

    return Frame;
end;

local function makeLabel(p13: userdata, p14: string, p15: string, p16: userdata, p17: number, p18, p19: number, p20: boolean?) -- Line: 135
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p14;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p16;
    TextLabel.Text = p15;
    TextLabel.TextSize = p17;
    TextLabel.TextColor3 = p18;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = p19;
    TextLabel.Parent = p13;

    if p20 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function makeMailIcon(p21: userdata, p22: string, p23: number, p24: number, p25: number) -- Line: 163
    -- upvalues: AssetImages (copy), ICON_SHEET (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p22;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(ICON_SHEET);
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ImageRectOffset = Vector2.new(p23 * 32, 0);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p24, p24);
    ImageLabel.ZIndex = p25;
    ImageLabel.Parent = p21;

    return ImageLabel;
end;

local function setMailIconCell(p26: userdata, p27: number) -- Line: 178
    p26.ImageRectOffset = Vector2.new(p27 * 32, 0);
end;

local function attachFocusRing(p28: userdata, p29: number) -- Line: 183
    -- upvalues: Color3_fromRGB_ret11 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "FocusRing";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p28;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p29;
    Frame.Visible = false;
    local v30 = {
        {
            name = "Top",
            pos = UDim2.fromOffset(0, 0),
            size = UDim2.new(1, 0, 0, 2)
        },
        {
            name = "Bottom",
            pos = UDim2.new(0, 0, 1, -2),
            size = UDim2.new(1, 0, 0, 2)
        },
        {
            name = "Left",
            pos = UDim2.fromOffset(0, 2),
            size = UDim2.new(0, 2, 1, -4)
        },
        {
            name = "Right",
            pos = UDim2.new(1, -2, 0, 2),
            size = UDim2.new(0, 2, 1, -4)
        }
    };

    for _, v in ipairs(v30) do
        local name = v.name;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = name;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = Color3_fromRGB_ret11;
        Frame2.Position = v.pos;
        Frame2.Size = v.size;
        Frame2.ZIndex = p29;
    end;

    p28.SelectionGained:Connect(function() -- Line: 204
        -- upvalues: Frame (copy)
        Frame.Visible = true;
    end);
    p28.SelectionLost:Connect(function() -- Line: 207
        -- upvalues: Frame (copy)
        Frame.Visible = false;
    end);
end;

local function makeCross(p31: userdata, p32: number) -- Line: 212
    -- upvalues: Color3_fromRGB_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "CrossBar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p31;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.42, 0, 0, 3);
        Frame.Rotation = v;
        Frame.ZIndex = p32;
    end;
end;

local function makeOptionsKey(p33: userdata, p34: string, p35, p36: number) -- Line: 226
    -- upvalues: u4 (copy), AssetImages (copy), FONT (copy), Color3_fromRGB_ret (copy), InventoryChrome (copy), GameConsole (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p34;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.AutoButtonColor = false;
    ImageButton.Selectable = true;
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.ScaleType = Enum.ScaleType.Slice;
    ImageButton.ImageColor3 = p35;

    if u4 then
        ImageButton.Image = u4;
        ImageButton.SliceCenter = Rect.new(2, 2, 14, 11);
        ImageButton.SliceScale = 2;
    else
        ImageButton.Image = AssetImages.Get("gui_box_upwhite.png");
        ImageButton.SliceCenter = Rect.new(9, 9, 22, 22);
        ImageButton.SliceScale = 1;
    end;

    ImageButton.ZIndex = p36;
    ImageButton.Parent = p33;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Caption";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Text = "";
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.Position = UDim2.fromOffset(0, u4 and -3 or -2);
    TextLabel.ZIndex = p36 + 2;
    TextLabel.Parent = ImageButton;
    InventoryChrome.Shadow(TextLabel);
    GameConsole.Pressable(ImageButton);

    return ImageButton, TextLabel;
end;

local function stylePixelButton(p37: userdata, p38, p39: boolean, p40: boolean) -- Line: 263
    -- upvalues: InventoryChrome (copy)
    local v41;

    if p40 then
        v41 = InventoryChrome.ButtonTint(p38);
    else
        v41 = InventoryChrome.ButtonColors.Disabled;
    end;

    p37.ImageColor3 = v41;
    p37.Active = p40;
    local CaptionShadow = p37:FindFirstChild("CaptionShadow");

    if CaptionShadow and CaptionShadow:IsA("TextLabel") then
        CaptionShadow.Visible = p39;
    end;
end;

local function formatCommas(p42: number) -- Line: 277
    local string_format = string.format;
    local math_floor_ret = math.floor(p42);

    return string_format("%d", (math.max(0, math_floor_ret))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function formatCompactCount(p43: number) -- Line: 282
    -- upvalues: formatCommas (copy)
    local math_floor_ret = math.floor(p43);
    local math_max_ret = math.max(0, math_floor_ret);

    if math_max_ret >= 1000000 then
        local v44 = math_max_ret / 1000000;

        if v44 == math.floor(v44) then
            return string.format("%dM", v44);
        end;

        return string.format("%.1fM", v44);
    end;

    if math_max_ret < 10000 then
        if math_max_ret >= 1000 then
            return formatCommas(math_max_ret);
        end;

        return tostring(math_max_ret);
    end;

    local v45 = math_max_ret / 1000;

    if v45 == math.floor(v45) then
        return string.format("%dK", v45);
    end;

    return string.format("%.1fK", v45);
end;

local function isPolicyAdjusted(p46) -- Line: 302
    return p46.policySubstituted == true and true or p46.policyAdjusted == true;
end;

local function entryCanClaim(p47) -- Line: 306
    local v48;

    if p47.eligible == true and (p47.hasRewards == true and p47.claimed ~= true) then
        v48 = p47.isKeepsakeOnly ~= true;
    else
        v48 = false;
    end;

    return v48;
end;

local function entryCanDelete(p49) -- Line: 310
    if p49.starred == true then
        return false;
    end;

    if p49.eligible == true then
        return p49.hasRewards ~= true or p49.claimed == true;
    end;

    return false;
end;

local function entryIsDeletableRead(p50) -- Line: 323
    local v51;

    if p50.starred == true or p50.eligible ~= true then
        v51 = false;
    else
        v51 = p50.hasRewards ~= true or p50.claimed == true;
    end;

    if v51 then
        v51 = p50.read == true and true or p50.claimed == true;
    end;

    return v51;
end;

local function iconCellForEntry(p52) -- Line: 327
    -- upvalues: ICON_CELL (copy)
    if p52.eligible ~= true then
        return ICON_CELL.LOCKED;
    end;

    local v53;

    if p52.eligible == true and (p52.hasRewards == true and p52.claimed ~= true) then
        v53 = p52.isKeepsakeOnly ~= true;
    else
        v53 = false;
    end;

    if v53 then
        return ICON_CELL.GIFT;
    end;

    if p52.read ~= true and p52.isKeepsakeOnly ~= true then
        return ICON_CELL.UNREAD;
    end;

    if p52.starred == true then
        return ICON_CELL.KEEPSAKE;
    end;

    return ICON_CELL.OPENED;
end;

local function sortPriority(p54) -- Line: 343
    local v55;

    if p54.eligible == true and (p54.hasRewards == true and p54.claimed ~= true) then
        v55 = p54.isKeepsakeOnly ~= true;
    else
        v55 = false;
    end;

    return v55 and 1 or (p54.eligible == true and (p54.read ~= true and p54.isKeepsakeOnly ~= true) and 2 or (p54.eligible == true and 4 or 3));
end;

local function sortEntries(p56: table, u57: boolean) -- Line: 354
    local table_clone_ret = table.clone(p56);
    table.sort(table_clone_ret, function(p58, p59) -- Line: 356
        -- upvalues: u57 (copy)
        if not u57 then
            local v60;

            if p58.eligible == true and (p58.hasRewards == true and p58.claimed ~= true) then
                v60 = p58.isKeepsakeOnly ~= true;
            else
                v60 = false;
            end;

            local v61 = v60 and 1 or (p58.eligible == true and (p58.read ~= true and p58.isKeepsakeOnly ~= true) and 2 or (p58.eligible == true and 4 or 3));
            local v62;

            if p59.eligible == true and (p59.hasRewards == true and p59.claimed ~= true) then
                v62 = p59.isKeepsakeOnly ~= true;
            else
                v62 = false;
            end;

            local v63 = v62 and 1 or (p59.eligible == true and (p59.read ~= true and p59.isKeepsakeOnly ~= true) and 2 or (p59.eligible == true and 4 or 3));

            if v61 ~= v63 then
                return v61 < v63;
            end;

            if v61 == 3 then
                local v64 = (not p58.expiresAt or p58.expiresAt <= 0) and (1 / 0) or p58.expiresAt;
                local v65 = (not p59.expiresAt or p59.expiresAt <= 0) and (1 / 0) or p59.expiresAt;

                if v64 ~= v65 then
                    return v64 < v65;
                end;
            end;
        end;

        local v66 = p58.createdAt or 0;
        local v67 = p59.createdAt or 0;

        if v66 == v67 then
            return (p58.id or "") < (p59.id or "");
        end;

        return v67 < v66;
    end);

    return table_clone_ret;
end;

local function expiryDisplay(p68) -- Line: 381
    -- upvalues: FireflyMailConfig (copy)
    if p68.starred == true then
        return "Keepsake", false;
    end;

    if typeof(p68.expiryLabel) == "string" and p68.expiryLabel ~= "" then
        return p68.expiryLabel, p68.isUrgent == true;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local math_floor_ret = math.floor(ServerTimeNow);

    if math_floor_ret <= 0 then
        math_floor_ret = os.time();
    end;

    return FireflyMailConfig.FormatExpiry(p68.expiresAt or 0, math_floor_ret);
end;

local function dateDisplay(p69) -- Line: 395
    -- upvalues: FireflyMailConfig (copy)
    if typeof(p69.dateLabel) == "string" and p69.dateLabel ~= "" then
        return p69.dateLabel;
    end;

    return FireflyMailConfig.FormatDate(p69.createdAt or 0);
end;

local function describeAttachment(p70) -- Line: 402
    -- upvalues: formatCommas (copy)
    local v71 = formatCommas(p70.count or 1);

    if p70.kind == "gems" then
        return string.format("%s x%s · %s", p70.name == "" and "Gems" or (p70.name or "Gems"), v71, p70.substituted == true and "Regional policy substitute (wallet)" or "Added directly to wallet");
    end;

    if p70.kind == "lunarium" then
        return string.format("Lunarium x%s · Added to Banner wallet", v71);
    end;

    if p70.kind == "gt" then
        return string.format("Galactic Token x%s · Added to Banner wallet", v71);
    end;

    if p70.kind == "gst" then
        return string.format("Galactic Special Token x%s · Added to Banner wallet", v71);
    end;

    if p70.kind == "xp" then
        return string.format("XP +%s · Applied to account level", v71);
    end;

    if p70.kind == "title" then
        return string.format("Title: %s · Unlocked on account", p70.name == "" and "Special Title" or (p70.name or "Special Title"));
    end;

    local v72;

    if p70.name == "" then
        v72 = "Item " .. tostring(p70.id);
    else
        v72 = p70.name;
    end;

    local v73 = {};

    if p70.bound == true then
        table.insert(v73, "Account-bound (Keepsake Pocket)");
    end;

    if p70.substituted == true then
        table.insert(v73, "Regional policy substitute");
    end;

    if #v73 == 0 then
        table.insert(v73, "Delivered to Backpack");
    end;

    return string.format("%s x%s · %s", v72, v71, table.concat(v73, " · "));
end;

local function isInPocketWorld(p74: userdata) -- Line: 433
    -- upvalues: Players (copy), WorldNames (copy)
    if p74:GetAttribute("RiftMode") == true or (p74:GetAttribute("DinerMode") == true or p74:GetAttribute("DungeonMode") == true) then
        return true;
    end;

    local LocalPlayer = Players.LocalPlayer;

    return LocalPlayer and WorldNames.IsPocket(WorldNames.Current(LocalPlayer)) and true or false;
end;

local function getActionRemote() -- Line: 446
    -- upvalues: ReplicatedStorage (copy)
    local Events = ReplicatedStorage:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild("FireflyMailAction");
    end;

    if Events and Events:IsA("RemoteFunction") then
        return Events;
    end;

    return nil;
end;

local u75 = nil;
local u76 = nil;
local u77 = nil;
local u78 = 0;

local function build(u79: userdata) -- Line: 489
    -- upvalues: Color3_fromRGB_ret34 (copy), GameConsole (copy), Color3_fromRGB_ret12 (copy), makeMailIcon (copy), ICON_CELL (copy), FONT (copy), Color3_fromRGB_ret (copy), InventoryChrome (copy), FONT_SEMI (copy), Color3_fromRGB_ret3 (copy), Secondary2 (copy), attachFocusRing (copy), makeOptionsKey (copy), makeCross (copy), Primary (copy), Secondary (copy), ItemAtlas (copy), ItemIcon (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret6 (copy), u5 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret26 (copy), Color3_fromRGB_ret28 (copy), Color3_fromRGB_ret29 (copy), Color3_fromRGB_ret22 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret35 (copy), Color3_fromRGB_ret33 (copy), Danger (copy), FireflyMailConfig (copy), GuiService (copy), ReplicatedStorage (copy), DialogMotion (copy), UserInputService (copy), GameAudio (copy), TweenService (copy), script_Parent (copy), describeAttachment (copy), Color3_fromRGB_ret36 (copy), AssetImages (copy), formatCompactCount (copy), COUNT_FONT (copy), Color3_fromRGB_ret10 (copy), expiryDisplay (copy), Color3_fromRGB_ret27 (copy), GrowtopiaText (copy), Color3_fromRGB_ret21 (copy), Color3_fromRGB_ret18 (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret19 (copy), Color3_fromRGB_ret23 (copy), Color3_fromRGB_ret24 (copy), Color3_fromRGB_ret30 (copy), Color3_fromRGB_ret31 (copy), isInPocketWorld (copy), Hover (copy), Color3_fromRGB_ret25 (copy), u76 (ref), u75 (ref)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "FireflyMailModal";
    ScreenGui.DisplayOrder = 22;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui:SetAttribute("TransientModal", true);
    ScreenGui.Parent = u79;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Backdrop";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret34;
    TextButton.BackgroundTransparency = 0.45;
    TextButton.BorderSizePixel = 0;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 1;
    TextButton.Parent = ScreenGui;
    local u80 = GameConsole.Box("ImageLabel", ScreenGui, "Shell", Color3_fromRGB_ret12, 0);
    u80.AnchorPoint = Vector2.new(0.5, 0.5);
    u80.Position = UDim2.fromScale(0.5, 0.5);
    u80.Active = true;
    u80.SelectionGroup = true;
    u80.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    u80.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    u80.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    u80.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    u80.ZIndex = 2;
    local ChatFill = u80:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 2;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Body";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u80;
    Frame.ZIndex = 3;
    Frame.ClipsDescendants = true;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Header";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.ZIndex = 4;
    local u81 = makeMailIcon(Frame2, "BrandIcon", ICON_CELL.UNREAD, 28, 5);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Firefly Mail";
    TextLabel.TextSize = 20;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = 5;
    TextLabel.Parent = Frame2;
    InventoryChrome.Shadow(TextLabel);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Capacity";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_SEMI;
    TextLabel2.Text = "0/100";
    TextLabel2.TextSize = 13;
    TextLabel2.TextColor3 = Color3_fromRGB_ret3;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.ZIndex = 5;
    TextLabel2.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "PortraitDetailBar";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame;
    Frame3.Visible = false;
    Frame3.ZIndex = 4;
    local u82, v83 = GameConsole.PixelButton(Frame3, "BackButton", Secondary2);
    u82.Selectable = true;
    u82.SelectionOrder = 50;
    u82.ZIndex = 6;
    v83.Text = "< Back";
    v83.TextSize = 14;
    v83.ZIndex = 8;
    attachFocusRing(u82, 10);
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "LetterCounter";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_SEMI;
    TextLabel3.Text = "Letter 1/1";
    TextLabel3.TextSize = 13;
    TextLabel3.TextColor3 = Color3_fromRGB_ret3;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel3.ZIndex = 5;
    TextLabel3.Parent = Frame3;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
    local u84, v85 = makeOptionsKey(Frame3, "DetailStar", Secondary2, 6);
    v85.Visible = false;
    local CaptionShadow = u84:FindFirstChild("CaptionShadow");

    if CaptionShadow and CaptionShadow:IsA("TextLabel") then
        CaptionShadow.Visible = false;
    end;

    u84.SelectionOrder = 51;
    local u86 = InventoryChrome.Icon(u84, "star_off", "StarIcon");
    u86.AnchorPoint = Vector2.new(0.5, 0.5);
    u86.Position = UDim2.new(0.5, 0, 0.5, -2);
    u86.Size = UDim2.fromOffset(22, 22);
    u86.ZIndex = 8;
    attachFocusRing(u84, 10);
    local u87, v88 = GameConsole.PixelButton(Frame3, "DetailClose", Secondary2);
    v88.Visible = false;
    local CaptionShadow2 = u87:FindFirstChild("CaptionShadow");

    if CaptionShadow2 and CaptionShadow2:IsA("TextLabel") then
        CaptionShadow2.Visible = false;
    end;

    u87.Selectable = true;
    u87.SelectionOrder = 52;
    u87.ZIndex = 6;
    makeCross(u87, 8);
    attachFocusRing(u87, 10);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Tabs";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = Frame;
    Frame4.ZIndex = 5;
    local u89, u90 = makeOptionsKey(Frame4, "InboxTab", Primary, 6);
    u89.SelectionOrder = 100;
    u90.Text = "Inbox";
    u90.TextSize = 14;
    attachFocusRing(u89, 10);
    local u91, u92 = makeOptionsKey(Frame4, "KeepsakesTab", Secondary, 6);
    u91.SelectionOrder = 101;
    u92.Text = "Keepsakes";
    u92.TextSize = 14;
    attachFocusRing(u91, 10);
    local u93, v94 = GameConsole.PixelButton(Frame2, "RedeemShortcut", Secondary2);
    u93.Selectable = true;
    u93.SelectionOrder = 102;
    u93.ZIndex = 6;
    v94.Visible = false;
    local CaptionShadow3 = u93:FindFirstChild("CaptionShadow");

    if CaptionShadow3 and CaptionShadow3:IsA("TextLabel") then
        CaptionShadow3.Visible = false;
    end;

    attachFocusRing(u93, 10);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "TicketIcon";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = u93;
    Frame5.ZIndex = 8;
    local v95 = ItemAtlas[1898];

    if v95 then
        ItemIcon.Draw(Frame5, v95, UDim2.fromScale(1, 1), true);
    end;

    for _, descendant in ipairs(Frame5:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = 8;
        end;
    end;

    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "RedeemText";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT;
    TextLabel4.Text = "Redeem";
    TextLabel4.TextSize = 14;
    TextLabel4.TextColor3 = Color3_fromRGB_ret;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel4.ZIndex = 8;
    TextLabel4.Parent = u93;
    InventoryChrome.Shadow(TextLabel4);
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    local u96, v97 = GameConsole.PixelButton(Frame2, "CloseButton", Secondary2);
    v97.Visible = false;
    local CaptionShadow4 = u96:FindFirstChild("CaptionShadow");

    if CaptionShadow4 and CaptionShadow4:IsA("TextLabel") then
        CaptionShadow4.Visible = false;
    end;

    u96.Selectable = true;
    u96.SelectionOrder = 103;
    u96.ZIndex = 6;
    makeCross(u96, 8);
    attachFocusRing(u96, 10);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "MainArea";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = Frame;
    Frame6.ClipsDescendants = true;
    Frame6.ZIndex = 4;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "ListWell";
    Frame7.BackgroundTransparency = 0;
    Frame7.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame7.BorderSizePixel = 2;
    Frame7.BorderMode = Enum.BorderMode.Inset;
    Frame7.BorderColor3 = Color3_fromRGB_ret14 or Color3_fromRGB_ret14;
    Frame7.ZIndex = 4;
    Frame7.Parent = Frame6;
    Frame7.ClipsDescendants = true;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "ListScroll";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Position = UDim2.fromOffset(6, 6);
    ScrollingFrame.Size = UDim2.new(1, -12, 1, -12);
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(158, 218, 240);
    ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar;
    ScrollingFrame.ZIndex = 5;
    ScrollingFrame.Parent = Frame7;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = ScrollingFrame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingBottom = UDim.new(0, 4);
    UIPadding.Parent = ScrollingFrame;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "ReaderWell";
    Frame8.BackgroundTransparency = 0;
    Frame8.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame8.BorderSizePixel = 2;
    Frame8.BorderMode = Enum.BorderMode.Inset;
    Frame8.BorderColor3 = Color3_fromRGB_ret14 or Color3_fromRGB_ret14;
    Frame8.ZIndex = 4;
    Frame8.Parent = Frame6;
    Frame8.ClipsDescendants = true;
    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.Name = "ReaderScroll";
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame2.ScrollBarThickness = 5;
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromRGB(158, 218, 240);
    ScrollingFrame2.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar;
    ScrollingFrame2.ZIndex = 5;
    ScrollingFrame2.Parent = Frame8;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "ReaderContent";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.Parent = ScrollingFrame2;
    Frame9.Size = UDim2.new(1, -4, 0, 0);
    Frame9.AutomaticSize = Enum.AutomaticSize.Y;
    Frame9.ZIndex = 5;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Padding = UDim.new(0, 8);
    UIListLayout2.Parent = Frame9;
    local UIPadding2 = Instance.new("UIPadding");
    UIPadding2.PaddingLeft = UDim.new(0, 2);
    UIPadding2.PaddingRight = UDim.new(0, 4);
    UIPadding2.PaddingTop = UDim.new(0, 2);
    UIPadding2.PaddingBottom = UDim.new(0, 8);
    UIPadding2.Parent = Frame9;
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "ReaderHead";
    Frame10.BackgroundTransparency = 1;
    Frame10.BorderSizePixel = 0;
    Frame10.Parent = Frame9;
    Frame10.LayoutOrder = 1;
    Frame10.Size = UDim2.new(1, 0, 0, 0);
    Frame10.AutomaticSize = Enum.AutomaticSize.Y;
    Frame10.ZIndex = 5;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MinSize = Vector2.new(0, 44);
    UISizeConstraint.Parent = Frame10;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Subject";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT;
    TextLabel5.Text = "";
    TextLabel5.TextSize = 18;
    TextLabel5.TextColor3 = Color3_fromRGB_ret;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel5.ZIndex = 6;
    TextLabel5.Parent = Frame10;
    InventoryChrome.Shadow(TextLabel5);
    TextLabel5.TextWrapped = true;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel5.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel5.Size = UDim2.new(1, -52, 0, 24);
    TextLabel5.Position = UDim2.fromOffset(0, 0);
    local u98, v99 = makeOptionsKey(Frame10, "StarToggle", Secondary2, 6);
    v99.Visible = false;
    local CaptionShadow5 = u98:FindFirstChild("CaptionShadow");

    if CaptionShadow5 and CaptionShadow5:IsA("TextLabel") then
        CaptionShadow5.Visible = false;
    end;

    u98.AnchorPoint = Vector2.new(1, 0);
    u98.Position = UDim2.new(1, 0, 0, 0);
    u98.Size = UDim2.fromOffset(44, 44);
    u98.SelectionOrder = 300;
    local u100 = InventoryChrome.Icon(u98, "star_off", "StarIcon");
    u100.AnchorPoint = Vector2.new(0.5, 0.5);
    u100.Position = UDim2.new(0.5, 0, 0.5, -2);
    u100.Size = UDim2.fromOffset(22, 22);
    u100.ZIndex = 8;
    attachFocusRing(u98, 10);
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "Meta";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = FONT_SEMI;
    TextLabel6.Text = "";
    TextLabel6.TextSize = 13;
    TextLabel6.TextColor3 = Color3_fromRGB_ret4;
    TextLabel6.TextStrokeTransparency = 1;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel6.ZIndex = 6;
    TextLabel6.Parent = Frame10;
    TextLabel6.TextWrapped = true;
    TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel6.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel6.Size = UDim2.new(1, -52, 0, 18);
    TextLabel6.Position = UDim2.fromOffset(0, 26);

    local function syncReaderHeadOffsets() -- Line: 745
        -- upvalues: u98 (copy), UISizeConstraint (copy), TextLabel5 (copy), TextLabel6 (copy)
        local v101 = u98.Visible and 52 or 0;
        UISizeConstraint.MinSize = Vector2.new(0, u98.Visible and 44 or 0);
        TextLabel5.Size = UDim2.new(1, -v101, 0, 0);
        local math_max_ret = math.max(22, TextLabel5.AbsoluteSize.Y);
        TextLabel6.Position = UDim2.fromOffset(0, math_max_ret + 4);
        TextLabel6.Size = UDim2.new(1, -v101, 0, 0);
    end;

    TextLabel5:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncReaderHeadOffsets);
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "LockStrip";
    Frame11.BackgroundTransparency = 0;
    Frame11.BackgroundColor3 = Color3_fromRGB_ret15;
    Frame11.BorderSizePixel = 2;
    Frame11.BorderMode = Enum.BorderMode.Inset;
    Frame11.BorderColor3 = Color3_fromRGB_ret14 or Color3_fromRGB_ret14;
    Frame11.ZIndex = 5;
    Frame11.Parent = Frame9;
    Frame11.LayoutOrder = 2;
    Frame11.Size = UDim2.new(1, 0, 0, 0);
    Frame11.AutomaticSize = Enum.AutomaticSize.Y;
    Frame11.Visible = false;
    local Frame12 = Instance.new("Frame");
    Frame12.Name = "GoldAccent";
    Frame12.BackgroundTransparency = 1;
    Frame12.BorderSizePixel = 0;
    Frame12.Parent = Frame11;
    Frame12.BackgroundTransparency = 0;
    Frame12.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame12.Position = UDim2.fromOffset(0, 0);
    Frame12.Size = UDim2.new(0, 3, 1, 0);
    Frame12.ZIndex = 6;
    local Frame13 = Instance.new("Frame");
    Frame13.Name = "LockInner";
    Frame13.BackgroundTransparency = 1;
    Frame13.BorderSizePixel = 0;
    Frame13.Parent = Frame11;
    Frame13.Position = UDim2.fromOffset(10, 8);
    Frame13.Size = UDim2.new(1, -18, 0, 0);
    Frame13.AutomaticSize = Enum.AutomaticSize.Y;
    Frame13.ZIndex = 6;
    local UIListLayout3 = Instance.new("UIListLayout");
    UIListLayout3.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout3.Padding = UDim.new(0, 6);
    UIListLayout3.Parent = Frame13;
    local UIPadding3 = Instance.new("UIPadding");
    UIPadding3.PaddingBottom = UDim.new(0, 8);
    UIPadding3.Parent = Frame13;
    local Frame14 = Instance.new("Frame");
    Frame14.Name = "LockTopRow";
    Frame14.BackgroundTransparency = 1;
    Frame14.BorderSizePixel = 0;
    Frame14.Parent = Frame13;
    Frame14.LayoutOrder = 1;
    Frame14.Size = UDim2.new(1, 0, 0, 0);
    Frame14.AutomaticSize = Enum.AutomaticSize.Y;
    Frame14.ZIndex = 6;
    makeMailIcon(Frame14, "LockIcon", ICON_CELL.LOCKED, 20, 7).Position = UDim2.fromOffset(0, 0);
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "LockHint";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT_SEMI;
    TextLabel7.Text = "";
    TextLabel7.TextSize = 13;
    TextLabel7.TextColor3 = Color3_fromRGB_ret6;
    TextLabel7.TextStrokeTransparency = 1;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel7.ZIndex = 7;
    TextLabel7.Parent = Frame14;
    TextLabel7.TextWrapped = true;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel7.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel7.Position = UDim2.fromOffset(26, 1);
    TextLabel7.Size = UDim2.new(1, -26, 0, 18);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "LockTrack";
    ImageLabel.LayoutOrder = 2;
    ImageLabel.Size = UDim2.new(1, 0, 0, 14);
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ZIndex = 6;

    if u5 then
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = u5;
        ImageLabel.ImageColor3 = Color3_fromRGB_ret16;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Slice;
        ImageLabel.SliceCenter = Rect.new(2, 2, 14, 10);
        ImageLabel.SliceScale = 2;
    else
        ImageLabel.BackgroundTransparency = 0;
        ImageLabel.BackgroundColor3 = Color3_fromRGB_ret16;
        ImageLabel.BorderSizePixel = 2;
        ImageLabel.BorderMode = Enum.BorderMode.Inset;
        ImageLabel.BorderColor3 = Color3_fromRGB_ret14;
    end;

    ImageLabel.Parent = Frame13;
    local Frame15 = Instance.new("Frame");
    Frame15.Name = "FillClip";
    Frame15.BackgroundTransparency = 1;
    Frame15.BorderSizePixel = 0;
    Frame15.Parent = ImageLabel;
    Frame15.Position = UDim2.fromOffset(3, 3);
    Frame15.Size = UDim2.new(1, -6, 1, -6);
    Frame15.ClipsDescendants = true;
    Frame15.ZIndex = 7;
    local Frame16 = Instance.new("Frame");
    Frame16.Name = "Fill";
    Frame16.BackgroundTransparency = 1;
    Frame16.BorderSizePixel = 0;
    Frame16.Parent = Frame15;
    Frame16.BackgroundTransparency = 0;
    Frame16.BackgroundColor3 = Color3_fromRGB_ret9;
    Frame16.Size = UDim2.fromScale(0, 1);
    Frame16.ZIndex = 7;
    local Frame17 = Instance.new("Frame");
    Frame17.Name = "ProseWell";
    Frame17.BackgroundTransparency = 0;
    Frame17.BackgroundColor3 = Color3_fromRGB_ret15;
    Frame17.BorderSizePixel = 2;
    Frame17.BorderMode = Enum.BorderMode.Inset;
    Frame17.BorderColor3 = Color3_fromRGB_ret14 or Color3_fromRGB_ret14;
    Frame17.ZIndex = 5;
    Frame17.Parent = Frame9;
    Frame17.LayoutOrder = 3;
    Frame17.Size = UDim2.new(1, 0, 0, 0);
    Frame17.AutomaticSize = Enum.AutomaticSize.Y;
    local UIPadding4 = Instance.new("UIPadding");
    UIPadding4.PaddingLeft = UDim.new(0, 12);
    UIPadding4.PaddingRight = UDim.new(0, 12);
    UIPadding4.PaddingTop = UDim.new(0, 10);
    UIPadding4.PaddingBottom = UDim.new(0, 10);
    UIPadding4.Parent = Frame17;
    local UISizeConstraint2 = Instance.new("UISizeConstraint");
    UISizeConstraint2.MinSize = Vector2.new(0, 72);
    UISizeConstraint2.Parent = Frame17;
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Prose";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT_SEMI;
    TextLabel8.Text = "";
    TextLabel8.TextSize = 14;
    TextLabel8.TextColor3 = Color3_fromRGB_ret2;
    TextLabel8.TextStrokeTransparency = 1;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel8.ZIndex = 6;
    TextLabel8.Parent = Frame17;
    TextLabel8.RichText = true;
    TextLabel8.TextWrapped = true;
    TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel8.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel8.Size = UDim2.new(1, 0, 0, 0);
    local Frame18 = Instance.new("Frame");
    Frame18.Name = "AttachmentsSection";
    Frame18.BackgroundTransparency = 1;
    Frame18.BorderSizePixel = 0;
    Frame18.Parent = Frame9;
    Frame18.LayoutOrder = 4;
    Frame18.Size = UDim2.new(1, 0, 0, 0);
    Frame18.AutomaticSize = Enum.AutomaticSize.Y;
    Frame18.Visible = false;
    Frame18.ZIndex = 5;
    local UIListLayout4 = Instance.new("UIListLayout");
    UIListLayout4.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout4.Padding = UDim.new(0, 6);
    UIListLayout4.Parent = Frame18;
    local TextLabel9 = Instance.new("TextLabel");
    TextLabel9.Name = "AttachHeading";
    TextLabel9.BackgroundTransparency = 1;
    TextLabel9.FontFace = FONT;
    TextLabel9.Text = "Attachments";
    TextLabel9.TextSize = 13;
    TextLabel9.TextColor3 = Color3_fromRGB_ret4;
    TextLabel9.TextStrokeTransparency = 1;
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel9.ZIndex = 6;
    TextLabel9.Parent = Frame18;
    TextLabel9.LayoutOrder = 1;
    TextLabel9.Size = UDim2.new(1, 0, 0, 18);
    local Frame19 = Instance.new("Frame");
    Frame19.Name = "PolicyStrip";
    Frame19.BackgroundTransparency = 0;
    Frame19.BackgroundColor3 = Color3_fromRGB_ret15;
    Frame19.BorderSizePixel = 2;
    Frame19.BorderMode = Enum.BorderMode.Inset;
    Frame19.BorderColor3 = Color3_fromRGB_ret14 or Color3_fromRGB_ret14;
    Frame19.ZIndex = 5;
    Frame19.Parent = Frame18;
    Frame19.LayoutOrder = 2;
    Frame19.Size = UDim2.new(1, 0, 0, 0);
    Frame19.AutomaticSize = Enum.AutomaticSize.Y;
    Frame19.Visible = false;
    local UIPadding5 = Instance.new("UIPadding");
    UIPadding5.PaddingLeft = UDim.new(0, 10);
    UIPadding5.PaddingRight = UDim.new(0, 10);
    UIPadding5.PaddingTop = UDim.new(0, 5);
    UIPadding5.PaddingBottom = UDim.new(0, 5);
    UIPadding5.Parent = Frame19;
    local TextLabel10 = Instance.new("TextLabel");
    TextLabel10.Name = "PolicyCaption";
    TextLabel10.BackgroundTransparency = 1;
    TextLabel10.FontFace = FONT_SEMI;
    TextLabel10.Text = "Rewards adjusted for regional policy.";
    TextLabel10.TextSize = 12;
    TextLabel10.TextColor3 = Color3_fromRGB_ret5;
    TextLabel10.TextStrokeTransparency = 1;
    TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel10.ZIndex = 6;
    TextLabel10.Parent = Frame19;
    TextLabel10.TextWrapped = true;
    TextLabel10.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel10.Size = UDim2.new(1, 0, 0, 0);
    local Frame20 = Instance.new("Frame");
    Frame20.Name = "SlotsGrid";
    Frame20.BackgroundTransparency = 1;
    Frame20.BorderSizePixel = 0;
    Frame20.Parent = Frame18;
    Frame20.LayoutOrder = 3;
    Frame20.Size = UDim2.new(1, 0, 0, 64);
    Frame20.ZIndex = 6;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left;
    UIGridLayout.CellSize = UDim2.fromOffset(64, 64);
    UIGridLayout.CellPadding = UDim2.fromOffset(6, 6);
    UIGridLayout.Parent = Frame20;
    local Frame21 = Instance.new("Frame");
    Frame21.Name = "InspectStrip";
    Frame21.BackgroundTransparency = 0;
    Frame21.BackgroundColor3 = Color3_fromRGB_ret15;
    Frame21.BorderSizePixel = 2;
    Frame21.BorderMode = Enum.BorderMode.Inset;
    Frame21.BorderColor3 = Color3_fromRGB_ret14 or Color3_fromRGB_ret14;
    Frame21.ZIndex = 5;
    Frame21.Parent = Frame18;
    Frame21.LayoutOrder = 4;
    Frame21.Size = UDim2.new(1, 0, 0, 0);
    Frame21.AutomaticSize = Enum.AutomaticSize.Y;
    local UIPadding6 = Instance.new("UIPadding");
    UIPadding6.PaddingLeft = UDim.new(0, 10);
    UIPadding6.PaddingRight = UDim.new(0, 10);
    UIPadding6.PaddingTop = UDim.new(0, 6);
    UIPadding6.PaddingBottom = UDim.new(0, 6);
    UIPadding6.Parent = Frame21;
    local TextLabel11 = Instance.new("TextLabel");
    TextLabel11.Name = "InspectText";
    TextLabel11.BackgroundTransparency = 1;
    TextLabel11.FontFace = FONT_SEMI;
    TextLabel11.Text = "Tap a reward slot to inspect details.";
    TextLabel11.TextSize = 12;
    TextLabel11.TextColor3 = Color3_fromRGB_ret4;
    TextLabel11.TextStrokeTransparency = 1;
    TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel11.ZIndex = 6;
    TextLabel11.Parent = Frame21;
    TextLabel11.TextWrapped = true;
    TextLabel11.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel11.Size = UDim2.new(1, 0, 0, 0);
    local Frame22 = Instance.new("Frame");
    Frame22.Name = "PortraitFeedback";
    Frame22.BackgroundTransparency = 0;
    Frame22.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame22.BorderSizePixel = 2;
    Frame22.BorderMode = Enum.BorderMode.Inset;
    Frame22.BorderColor3 = Color3_fromRGB_ret14 or Color3_fromRGB_ret14;
    Frame22.ZIndex = 7;
    Frame22.Parent = Frame;
    Frame22.Visible = false;
    local TextLabel12 = Instance.new("TextLabel");
    TextLabel12.Name = "Text";
    TextLabel12.BackgroundTransparency = 1;
    TextLabel12.FontFace = FONT_SEMI;
    TextLabel12.Text = "";
    TextLabel12.TextSize = 12;
    TextLabel12.TextColor3 = Color3_fromRGB_ret26;
    TextLabel12.TextStrokeTransparency = 1;
    TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel12.ZIndex = 8;
    TextLabel12.Parent = Frame22;
    TextLabel12.TextWrapped = true;
    TextLabel12.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel12.Position = UDim2.fromOffset(8, 2);
    TextLabel12.Size = UDim2.new(1, -16, 1, -4);
    local Frame23 = Instance.new("Frame");
    Frame23.Name = "ReaderActionBar";
    Frame23.BackgroundTransparency = 1;
    Frame23.BorderSizePixel = 0;
    Frame23.Parent = Frame8;
    Frame23.ZIndex = 6;
    local Frame24 = Instance.new("Frame");
    Frame24.Name = "Divider";
    Frame24.BackgroundTransparency = 1;
    Frame24.BorderSizePixel = 0;
    Frame24.Parent = Frame23;
    Frame24.BackgroundTransparency = 0.25;
    Frame24.BackgroundColor3 = Color3_fromRGB_ret14;
    Frame24.Position = UDim2.fromOffset(0, 0);
    Frame24.Size = UDim2.new(1, 0, 0, 2);
    Frame24.ZIndex = 6;
    local TextLabel13 = Instance.new("TextLabel");
    TextLabel13.Name = "ReaderStatus";
    TextLabel13.BackgroundTransparency = 1;
    TextLabel13.FontFace = FONT_SEMI;
    TextLabel13.Text = "";
    TextLabel13.TextSize = 12;
    TextLabel13.TextColor3 = Color3_fromRGB_ret4;
    TextLabel13.TextStrokeTransparency = 1;
    TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel13.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel13.ZIndex = 7;
    TextLabel13.Parent = Frame23;
    TextLabel13.TextWrapped = true;
    TextLabel13.TextTruncate = Enum.TextTruncate.AtEnd;
    local Frame25 = Instance.new("Frame");
    Frame25.Name = "ClaimedBadge";
    Frame25.BackgroundTransparency = 0;
    Frame25.BackgroundColor3 = Color3_fromRGB_ret28;
    Frame25.BorderSizePixel = 2;
    Frame25.BorderMode = Enum.BorderMode.Inset;
    Frame25.BorderColor3 = Color3_fromRGB_ret14 or Color3_fromRGB_ret14;
    Frame25.ZIndex = 6;
    Frame25.Parent = Frame23;
    Frame25.Visible = false;
    local TextLabel14 = Instance.new("TextLabel");
    TextLabel14.Name = "ClaimedText";
    TextLabel14.BackgroundTransparency = 1;
    TextLabel14.FontFace = FONT;
    TextLabel14.Text = "Claimed";
    TextLabel14.TextSize = 14;
    TextLabel14.TextColor3 = Color3_fromRGB_ret29;
    TextLabel14.TextStrokeTransparency = 1;
    TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel14.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel14.ZIndex = 7;
    TextLabel14.Parent = Frame25;
    TextLabel14.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel14.Size = UDim2.fromScale(1, 1);
    local u102, u103 = GameConsole.PixelButton(Frame23, "ClaimButton", Color3_fromRGB_ret22);
    u102.Selectable = true;
    u102.SelectionOrder = 350;
    u102.ZIndex = 7;
    u103.Text = "Claim Rewards";
    u103.TextSize = 15;
    u103.ZIndex = 9;
    u102.ImageColor3 = InventoryChrome.ButtonTint(Color3_fromRGB_ret22);
    u102.Active = true;
    local CaptionShadow6 = u102:FindFirstChild("CaptionShadow");

    if CaptionShadow6 and CaptionShadow6:IsA("TextLabel") then
        CaptionShadow6.Visible = false;
    end;

    attachFocusRing(u102, 11);
    local u104, v105 = GameConsole.PixelButton(Frame23, "DeleteButton", Secondary2);
    u104.Selectable = true;
    u104.SelectionOrder = 351;
    u104.ZIndex = 7;
    v105.Text = "Delete";
    v105.TextSize = 14;
    v105.ZIndex = 9;
    u104.Visible = false;
    attachFocusRing(u104, 11);
    local Frame26 = Instance.new("Frame");
    Frame26.Name = "StateCard";
    Frame26.BackgroundTransparency = 0;
    Frame26.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame26.BorderSizePixel = 2;
    Frame26.BorderMode = Enum.BorderMode.Inset;
    Frame26.BorderColor3 = Color3_fromRGB_ret14 or Color3_fromRGB_ret14;
    Frame26.ZIndex = 8;
    Frame26.Parent = Frame6;
    Frame26.Size = UDim2.fromScale(1, 1);
    Frame26.Visible = false;
    local Frame27 = Instance.new("Frame");
    Frame27.Name = "Center";
    Frame27.BackgroundTransparency = 1;
    Frame27.BorderSizePixel = 0;
    Frame27.Parent = Frame26;
    Frame27.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame27.Position = UDim2.fromScale(0.5, 0.5);
    Frame27.Size = UDim2.new(1, -32, 0, 0);
    Frame27.AutomaticSize = Enum.AutomaticSize.Y;
    Frame27.ZIndex = 9;
    local UIListLayout5 = Instance.new("UIListLayout");
    UIListLayout5.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout5.Padding = UDim.new(0, 8);
    UIListLayout5.Parent = Frame27;
    local u106 = makeMailIcon(Frame27, "StateIcon", ICON_CELL.UNREAD, 48, 9);
    u106.LayoutOrder = 1;
    local Frame28 = Instance.new("Frame");
    Frame28.Name = "StateTitleWrap";
    Frame28.BackgroundTransparency = 1;
    Frame28.BorderSizePixel = 0;
    Frame28.Parent = Frame27;
    Frame28.LayoutOrder = 2;
    Frame28.Size = UDim2.new(1, 0, 0, 0);
    Frame28.AutomaticSize = Enum.AutomaticSize.Y;
    Frame28.ZIndex = 9;
    local TextLabel15 = Instance.new("TextLabel");
    TextLabel15.Name = "StateTitle";
    TextLabel15.BackgroundTransparency = 1;
    TextLabel15.FontFace = FONT;
    TextLabel15.Text = "Loading your mailbox...";
    TextLabel15.TextSize = 18;
    TextLabel15.TextColor3 = Color3_fromRGB_ret;
    TextLabel15.TextStrokeTransparency = 1;
    TextLabel15.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel15.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel15.ZIndex = 10;
    TextLabel15.Parent = Frame28;
    InventoryChrome.Shadow(TextLabel15);
    TextLabel15.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel15.TextWrapped = true;
    TextLabel15.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel15.Size = UDim2.new(1, 0, 0, 0);
    local TextLabel16 = Instance.new("TextLabel");
    TextLabel16.Name = "StateSub";
    TextLabel16.BackgroundTransparency = 1;
    TextLabel16.FontFace = FONT_SEMI;
    TextLabel16.Text = "";
    TextLabel16.TextSize = 14;
    TextLabel16.TextColor3 = Color3_fromRGB_ret4;
    TextLabel16.TextStrokeTransparency = 1;
    TextLabel16.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel16.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel16.ZIndex = 9;
    TextLabel16.Parent = Frame27;
    TextLabel16.LayoutOrder = 3;
    TextLabel16.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel16.TextWrapped = true;
    TextLabel16.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel16.Size = UDim2.new(1, 0, 0, 0);
    local Frame29 = Instance.new("Frame");
    Frame29.Name = "StateCtaHolder";
    Frame29.BackgroundTransparency = 1;
    Frame29.BorderSizePixel = 0;
    Frame29.Parent = Frame27;
    Frame29.LayoutOrder = 4;
    Frame29.Size = UDim2.fromOffset(180, 44);
    Frame29.Visible = false;
    Frame29.ZIndex = 9;
    local u107, u108 = GameConsole.PixelButton(Frame29, "StateCta", Secondary2);
    u107.Size = UDim2.fromScale(1, 1);
    u107.Selectable = true;
    u107.SelectionOrder = 250;
    u107.ZIndex = 10;
    u108.TextSize = 14;
    u108.ZIndex = 12;
    attachFocusRing(u107, 14);
    local Frame30 = Instance.new("Frame");
    Frame30.Name = "Footer";
    Frame30.BackgroundTransparency = 1;
    Frame30.BorderSizePixel = 0;
    Frame30.Parent = Frame;
    Frame30.ZIndex = 5;
    local u109, v110 = GameConsole.PixelButton(Frame30, "DeleteRead", Secondary2);
    u109.Selectable = true;
    u109.SelectionOrder = 400;
    u109.ZIndex = 6;
    v110.Text = "Delete Read";
    v110.TextSize = 14;
    v110.ZIndex = 8;
    attachFocusRing(u109, 10);
    local Frame31 = Instance.new("Frame");
    Frame31.Name = "FooterStatusWell";
    Frame31.BackgroundTransparency = 0;
    Frame31.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame31.BorderSizePixel = 2;
    Frame31.BorderMode = Enum.BorderMode.Inset;
    Frame31.BorderColor3 = Color3_fromRGB_ret14 or Color3_fromRGB_ret14;
    Frame31.ZIndex = 5;
    Frame31.Parent = Frame30;
    Frame31.Visible = false;
    local TextLabel17 = Instance.new("TextLabel");
    TextLabel17.Name = "FooterStatus";
    TextLabel17.BackgroundTransparency = 1;
    TextLabel17.FontFace = FONT_SEMI;
    TextLabel17.Text = "";
    TextLabel17.TextSize = 13;
    TextLabel17.TextColor3 = Color3_fromRGB_ret4;
    TextLabel17.TextStrokeTransparency = 1;
    TextLabel17.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel17.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel17.ZIndex = 6;
    TextLabel17.Parent = Frame31;
    TextLabel17.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel17.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel17.Position = UDim2.fromOffset(8, 0);
    TextLabel17.Size = UDim2.new(1, -16, 1, 0);
    local TextLabel18 = Instance.new("TextLabel");
    TextLabel18.Name = "FooterSummary";
    TextLabel18.BackgroundTransparency = 1;
    TextLabel18.FontFace = FONT_SEMI;
    TextLabel18.Text = "";
    TextLabel18.TextSize = 13;
    TextLabel18.TextColor3 = Color3_fromRGB_ret7;
    TextLabel18.TextStrokeTransparency = 1;
    TextLabel18.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel18.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel18.ZIndex = 6;
    TextLabel18.Parent = Frame30;
    TextLabel18.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel18.TextTruncate = Enum.TextTruncate.AtEnd;
    local u111, u112 = GameConsole.PixelButton(Frame30, "ClaimAll", Color3_fromRGB_ret22);
    u111.Selectable = true;
    u111.SelectionOrder = 401;
    u111.ZIndex = 6;
    u112.Text = "Claim All";
    u112.TextSize = 15;
    u112.ZIndex = 8;
    u111.ImageColor3 = InventoryChrome.ButtonTint(Color3_fromRGB_ret22);
    u111.Active = true;
    local CaptionShadow7 = u111:FindFirstChild("CaptionShadow");

    if CaptionShadow7 and CaptionShadow7:IsA("TextLabel") then
        CaptionShadow7.Visible = false;
    end;

    attachFocusRing(u111, 10);
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "DeleteConfirmOverlay";
    TextButton2.Text = "";
    TextButton2.AutoButtonColor = false;
    TextButton2.Selectable = false;
    TextButton2.BackgroundColor3 = Color3_fromRGB_ret35;
    TextButton2.BackgroundTransparency = 0.45;
    TextButton2.BorderSizePixel = 0;
    TextButton2.Size = UDim2.fromScale(1, 1);
    TextButton2.Visible = false;
    TextButton2.ZIndex = 30;
    TextButton2.Parent = ScreenGui;
    local u113 = GameConsole.Box("ImageLabel", TextButton2, "ConfirmBox", Color3_fromRGB_ret33, 0);
    u113.AnchorPoint = Vector2.new(0.5, 0.5);
    u113.Position = UDim2.fromScale(0.5, 0.5);
    u113.Size = UDim2.fromOffset(356, 188);
    u113.Active = true;
    u113.SelectionGroup = true;
    u113.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    u113.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    u113.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    u113.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    u113.ZIndex = 31;
    local ChatFill2 = u113:FindFirstChild("ChatFill");

    if ChatFill2 then
        ChatFill2.ZIndex = 31;
    end;

    local TextLabel19 = Instance.new("TextLabel");
    TextLabel19.Name = "ConfirmTitle";
    TextLabel19.BackgroundTransparency = 1;
    TextLabel19.FontFace = FONT;
    TextLabel19.Text = "Delete read mail?";
    TextLabel19.TextSize = 18;
    TextLabel19.TextColor3 = Color3_fromRGB_ret;
    TextLabel19.TextStrokeTransparency = 1;
    TextLabel19.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel19.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel19.ZIndex = 32;
    TextLabel19.Parent = u113;
    InventoryChrome.Shadow(TextLabel19);
    TextLabel19.Position = UDim2.fromOffset(20, 18);
    TextLabel19.Size = UDim2.new(1, -44, 0, 24);
    local TextLabel20 = Instance.new("TextLabel");
    TextLabel20.Name = "ConfirmBody";
    TextLabel20.BackgroundTransparency = 1;
    TextLabel20.FontFace = FONT_SEMI;
    TextLabel20.Text = "";
    TextLabel20.TextSize = 13;
    TextLabel20.TextColor3 = Color3_fromRGB_ret3;
    TextLabel20.TextStrokeTransparency = 1;
    TextLabel20.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel20.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel20.ZIndex = 32;
    TextLabel20.Parent = u113;
    TextLabel20.TextWrapped = true;
    TextLabel20.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel20.Position = UDim2.fromOffset(20, 48);
    TextLabel20.Size = UDim2.new(1, -44, 0, 68);
    local u114, v115 = GameConsole.PixelButton(u113, "ConfirmCancel", Secondary2);
    u114.Selectable = true;
    u114.SelectionOrder = 1;
    u114.Size = UDim2.fromOffset(146, 44);
    u114.Position = UDim2.new(0, 20, 1, -62);
    u114.ZIndex = 33;
    v115.Text = "Cancel";
    v115.TextSize = 15;
    v115.ZIndex = 35;
    attachFocusRing(u114, 37);
    local u116, u117 = GameConsole.PixelButton(u113, "ConfirmDelete", Danger);
    u116.Selectable = true;
    u116.SelectionOrder = 2;
    u116.Size = UDim2.fromOffset(146, 44);
    u116.Position = UDim2.new(1, -169, 1, -62);
    u116.ZIndex = 33;
    u117.Text = "Delete";
    u117.TextSize = 15;
    u117.ZIndex = 35;
    attachFocusRing(u116, 37);
    local u118 = false;
    local u119 = false;
    local u120 = false;
    local u121 = nil;
    local u122 = "inbox";
    local u123 = "desktop";
    local u124 = "list";
    local u125 = nil;
    local u126 = false;
    local u127 = false;
    local u128 = nil;
    local u129 = false;
    local u130 = nil;
    local u131 = 0;
    local u132 = 0;
    local u133 = {};
    local u134 = {};
    local u135 = 0;
    local u136 = 0;
    local u137 = 0;
    local MAX_INBOX_DISPLAY = FireflyMailConfig.MAX_INBOX_DISPLAY;
    local u138 = 0;
    local MAX_KEEPSAKES = FireflyMailConfig.MAX_KEEPSAKES;
    local u139 = nil;
    local u140 = nil;
    local u141 = nil;
    local u142 = {};
    local u143 = {};
    local u144 = {};
    local u145 = "";
    local u146 = false;
    local u147 = nil;
    local u148 = 64;
    local u149 = 500;
    local u150 = 64;

    local function currentList() -- Line: 1183
        -- upvalues: u122 (ref), u134 (ref), u133 (ref)
        if u122 == "keepsakes" then
            return u134;
        end;

        return u133;
    end;

    local function findSelectedEntry() -- Line: 1187
        -- upvalues: u122 (ref), u134 (ref), u133 (ref), u139 (ref)
        local v151;

        if u122 == "keepsakes" then
            v151 = u134;
        else
            v151 = u133;
        end;

        if u139 then
            for i, v in ipairs(v151) do
                if v.id == u139 then
                    return v, i;
                end;
            end;
        end;

        if #v151 > 0 then
            u139 = v151[1].id;

            return v151[1], 1;
        end;

        u139 = nil;

        return nil, nil;
    end;

    local function countDeletableRead() -- Line: 1204
        -- upvalues: u133 (ref)
        local v152 = 0;

        for _, v in ipairs(u133) do
            local v153;

            if v.starred == true or v.eligible ~= true then
                v153 = false;
            else
                v153 = v.hasRewards ~= true or v.claimed == true;
            end;

            if v153 then
                v153 = v.read == true and true or v.claimed == true;
            end;

            if v153 then
                v152 = v152 + 1;
            end;
        end;

        return v152;
    end;

    local function countClaimableInbox() -- Line: 1214
        -- upvalues: u133 (ref)
        local v154 = 0;

        for _, v in ipairs(u133) do
            local v155;

            if v.eligible == true and (v.hasRewards == true and v.claimed ~= true) then
                v155 = v.isKeepsakeOnly ~= true;
            else
                v155 = false;
            end;

            if v155 then
                v154 = v154 + 1;
            end;
        end;

        return v154;
    end;

    local function setFeedback(p156: string, p157: boolean) -- Line: 1224
        -- upvalues: u145 (ref), u146 (ref)
        u145 = p156;
        u146 = p157;
    end;

    local function revealRow(p158: userdata) -- Line: 1229
        -- upvalues: ScrollingFrame (copy)
        local v159 = p158.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y + ScrollingFrame.CanvasPosition.Y;
        local v160 = v159 + p158.AbsoluteSize.Y;
        local Y = ScrollingFrame.CanvasPosition.Y;
        local v161 = Y + ScrollingFrame.AbsoluteSize.Y;

        if v159 < Y then
            ScrollingFrame.CanvasPosition = Vector2.new(0, (math.max(0, v159 - 4)));

            return;
        end;

        if v161 < v160 then
            ScrollingFrame.CanvasPosition = Vector2.new(0, (math.max(0, v160 - ScrollingFrame.AbsoluteSize.Y + 4)));
        end;
    end;

    local function setFocusSafe(u162: userdata?) -- Line: 1241
        -- upvalues: ScreenGui (copy), GuiService (ref)
        if u162 and (u162.Parent and (u162:IsDescendantOf(ScreenGui) and u162.Visible)) then
            pcall(function() -- Line: 1243
                -- upvalues: GuiService (ref), u162 (copy)
                GuiService.SelectedObject = u162;
            end);
        end;
    end;

    local function restoreSelection() -- Line: 1249
        -- upvalues: u121 (ref), GuiService (ref), ScreenGui (copy)
        local u163 = u121;
        u121 = nil;

        if u163 and (u163.Parent and u163:IsDescendantOf(game)) then
            pcall(function() -- Line: 1253
                -- upvalues: GuiService (ref), u163 (copy)
                GuiService.SelectedObject = u163;
            end);

            return;
        end;

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            pcall(function() -- Line: 1257
                -- upvalues: GuiService (ref)
                GuiService.SelectedObject = nil;
            end);
        end;
    end;

    local u164 = nil;
    local u165 = nil;
    local u166 = nil;
    local u167 = nil;
    local u168 = nil;

    local function invokeServerWithTimeout(u169: string, u170: table?, p171: number) -- Line: 1271
        -- upvalues: ReplicatedStorage (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");
        local u172 = Events and Events:FindFirstChild("FireflyMailAction");

        if not (u172 and u172:IsA("RemoteFunction")) then
            u172 = nil;
        end;

        if not u172 then
            return false, {
                ok = false,
                error = "Firefly Mail is not available right now."
            };
        end;

        local u173 = false;
        local u174 = false;
        local u175 = nil;
        local coroutine_running_ret = coroutine.running();
        task.spawn(function() -- Line: 1281
            -- upvalues: u172 (copy), u169 (copy), u170 (copy), u173 (ref), u174 (ref), u175 (ref), coroutine_running_ret (copy)
            local success, result = pcall(function() -- Line: 1282
                -- upvalues: u172 (ref), u169 (ref), u170 (ref)
                return u172:InvokeServer(u169, u170);
            end);

            if u173 then
                return;
            end;

            u173 = true;
            u174 = success;
            u175 = result;
            task.spawn(coroutine_running_ret);
        end);
        task.delay(p171, function() -- Line: 1292
            -- upvalues: u173 (ref), u174 (ref), u175 (ref), coroutine_running_ret (copy)
            if u173 then
                return;
            end;

            u173 = true;
            u174 = false;
            u175 = {
                ok = false,
                timeout = true,
                error = "The server did not answer. Try again in a moment."
            };
            task.spawn(coroutine_running_ret);
        end);

        if not u173 then
            coroutine.yield();
        end;

        return u174, u175;
    end;

    local function markReadIfNeeded(u176) -- Line: 1306
        -- upvalues: u144 (copy), u135 (ref), invokeServerWithTimeout (copy), u136 (ref), u118 (ref), u119 (ref), u166 (ref)
        if u176.read == true or (u176.eligible ~= true or u176.isKeepsakeOnly == true) then
            return;
        end;

        if u144[u176.id] then
            return;
        end;

        u144[u176.id] = true;
        u176.read = true;
        local u177 = false;
        local v178;

        if u176.eligible == true and (u176.hasRewards == true and u176.claimed ~= true) then
            v178 = u176.isKeepsakeOnly ~= true;
        else
            v178 = false;
        end;

        if not v178 and u135 > 0 then
            u135 = u135 - 1;
            u177 = true;
        end;

        task.spawn(function() -- Line: 1320
            -- upvalues: invokeServerWithTimeout (ref), u176 (copy), u135 (ref), u136 (ref), u118 (ref), u119 (ref), u166 (ref), u144 (ref), u177 (ref)
            local v179, v180 = invokeServerWithTimeout("Read", {
                id = u176.id
            }, 6);

            if v179 and (typeof(v180) == "table" and v180.ok == true) then
                if typeof(v180.unread) == "number" then
                    local math_floor_ret = math.floor(v180.unread);
                    u135 = math.max(0, math_floor_ret);
                end;

                if typeof(v180.unclaimed) == "number" then
                    local math_floor_ret = math.floor(v180.unclaimed);
                    u136 = math.max(0, math_floor_ret);
                end;

                if u118 and not u119 then
                    u166();
                end;
            else
                u144[u176.id] = nil;
                u176.read = false;

                if u177 then
                    u135 = u135 + 1;
                end;

                if u118 and not u119 then
                    u166();
                end;
            end;
        end);
    end;

    local function closeConfirmModal(p181: boolean?) -- Line: 1345
        -- upvalues: u126 (ref), DialogMotion (ref), u113 (copy), TextButton2 (copy), UserInputService (ref), u109 (copy), ScreenGui (copy), GuiService (ref)
        if not u126 then
            return;
        end;

        u126 = false;
        DialogMotion.Close(u113, {
            shade = TextButton2
        }, function() -- Line: 1348
            -- upvalues: u126 (ref), TextButton2 (ref)
            if not u126 then
                TextButton2.Visible = false;
            end;
        end);

        if p181 and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            local u182 = u109;

            if u182 and (u182.Parent and (u182:IsDescendantOf(ScreenGui) and u182.Visible)) then
                pcall(function() -- Line: 1243
                    -- upvalues: GuiService (ref), u182 (copy)
                    GuiService.SelectedObject = u182;
                end);
            end;
        end;
    end;

    local function openConfirmModal() -- Line: 1356
        -- upvalues: u129 (ref), u126 (ref), u122 (ref), u133 (ref), GameAudio (ref), u145 (ref), u146 (ref), u166 (ref), ScreenGui (copy), DialogMotion (ref), u113 (copy), u114 (copy), u116 (copy), TextLabel20 (copy), u117 (copy), TextButton2 (copy), GuiService (ref)
        if u129 or (u126 or u122 ~= "inbox") then
            return;
        end;

        local v183 = 0;

        for _, v in ipairs(u133) do
            local v184;

            if v.starred == true or v.eligible ~= true then
                v184 = false;
            else
                v184 = v.hasRewards ~= true or v.claimed == true;
            end;

            if v184 then
                v184 = v.read == true and true or v.claimed == true;
            end;

            if v184 then
                v183 = v183 + 1;
            end;
        end;

        if v183 <= 0 then
            GameAudio.Play("UiBlocked");
            u145 = "No read and claimed letters to delete.";
            u146 = false;
            u166();

            return;
        end;

        GameAudio.Play("Click");
        u126 = true;
        local math_clamp_ret = math.clamp(ScreenGui.AbsoluteSize.X - 32, 300, 380);

        if not DialogMotion.IsAnimating(u113) then
            u113.Size = UDim2.fromOffset(math_clamp_ret, 192);
        end;

        local math_floor_ret = math.floor((math_clamp_ret - 43 - 10) / 2);
        u114.Size = UDim2.fromOffset(math_floor_ret, 44);
        u114.Position = UDim2.new(0, 20, 1, -62);
        u116.Size = UDim2.fromOffset(math_floor_ret, 44);
        u116.Position = UDim2.new(1, -(math_floor_ret + 23), 1, -62);
        TextLabel20.Text = string.format("Remove %d read and claimed %s from your Inbox? Unclaimed rewards and Keepsakes will not be deleted.", v183, v183 == 1 and "letter" or "letters");
        u117.Text = string.format("Delete (%d)", v183);
        TextButton2.Visible = true;
        DialogMotion.Open(u113, {
            shadeAlpha = 0.45,
            shade = TextButton2
        });
        local u185 = u114;

        if u185 and (u185.Parent and (u185:IsDescendantOf(ScreenGui) and u185.Visible)) then
            pcall(function() -- Line: 1243
                -- upvalues: GuiService (ref), u185 (copy)
                GuiService.SelectedObject = u185;
            end);
        end;
    end;

    local function setPortraitView(p186: string, p187: boolean?) -- Line: 1387
        -- upvalues: u123 (ref), u124 (ref), u125 (ref), u164 (ref), GuiService (ref), Frame8 (copy), Frame7 (copy), TweenService (ref), UserInputService (ref), u102 (copy), u82 (copy), ScreenGui (copy), u142 (copy), u89 (copy)
        if u123 ~= "phonePortrait" then
            u124 = "list";

            return;
        end;

        if u124 == p186 and p187 ~= false then
            return;
        end;

        u124 = p186;

        if u125 then
            u125:Cancel();
            u125 = nil;
        end;

        u164(false);

        if p187 and not GuiService.ReducedMotionEnabled then
            local v188;

            if p186 == "detail" then
                v188 = Frame8;
            else
                v188 = Frame7;
            end;

            local Position = v188.Position;
            v188.Position = UDim2.fromOffset(Position.X.Offset + (p186 == "detail" and 40 or -40), Position.Y.Offset);
            local u189 = TweenService:Create(v188, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Position = Position
            });
            u125 = u189;
            u189.Completed:Once(function() -- Line: 1412
                -- upvalues: u125 (ref), u189 (copy)
                if u125 == u189 then
                    u125 = nil;
                end;
            end);
            u189:Play();
        end;

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            if p186 == "detail" then
                local u190;

                if u102.Visible and u102.Active then
                    u190 = u102;
                else
                    u190 = u82;
                end;

                if u190 and (u190.Parent and (u190:IsDescendantOf(ScreenGui) and u190.Visible)) then
                    pcall(function() -- Line: 1243
                        -- upvalues: GuiService (ref), u190 (copy)
                        GuiService.SelectedObject = u190;
                    end);
                end;
            else
                local u191;

                if #u142 > 0 then
                    u191 = u142[1].button;
                else
                    u191 = u89;
                end;

                if u191 and (u191.Parent and (u191:IsDescendantOf(ScreenGui) and u191.Visible)) then
                    pcall(function() -- Line: 1243
                        -- upvalues: GuiService (ref), u191 (copy)
                        GuiService.SelectedObject = u191;
                    end);
                end;
            end;
        end;
    end;

    local function beginBusy(p192: string) -- Line: 1428
        -- upvalues: u129 (ref), u130 (ref), u131 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref)
        u129 = true;
        u130 = p192;
        u131 = u131 + 1;
        local u193 = u131;
        task.delay(6.5, function() -- Line: 1433
            -- upvalues: u129 (ref), u131 (ref), u193 (copy), u130 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref)
            if u129 and u131 == u193 then
                u129 = false;
                u130 = nil;
                u145 = "The server did not answer. Try again in a moment.";
                u146 = true;

                if u118 and not u119 then
                    u166();
                end;
            end;
        end);

        return u193;
    end;

    local function endBusy(p194: number) -- Line: 1446
        -- upvalues: u131 (ref), u129 (ref), u130 (ref)
        if u131 == p194 then
            u129 = false;
            u130 = nil;
        end;
    end;

    local function applyServerCounts(p195: table) -- Line: 1453
        -- upvalues: u135 (ref), u136 (ref), u138 (ref), MAX_KEEPSAKES (ref)
        if typeof(p195.unread) == "number" then
            local math_floor_ret = math.floor(p195.unread);
            u135 = math.max(0, math_floor_ret);
        end;

        if typeof(p195.unclaimed) == "number" then
            local math_floor_ret = math.floor(p195.unclaimed);
            u136 = math.max(0, math_floor_ret);
        end;

        if typeof(p195.keepsakeCount) == "number" then
            local math_floor_ret = math.floor(p195.keepsakeCount);
            u138 = math.max(0, math_floor_ret);
        end;

        if typeof(p195.keepsakeMax) == "number" and p195.keepsakeMax > 0 then
            MAX_KEEPSAKES = math.floor(p195.keepsakeMax);
        end;
    end;

    local function doClaimSelected() -- Line: 1468
        -- upvalues: u129 (ref), findSelectedEntry (copy), GameAudio (ref), u130 (ref), u131 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref), invokeServerWithTimeout (copy), applyServerCounts (copy), GameConsole (ref), Frame25 (copy), u143 (copy), u167 (ref)
        if u129 then
            return;
        end;

        local u196 = findSelectedEntry();

        if u196 then
            local v197;

            if u196.eligible == true and (u196.hasRewards == true and u196.claimed ~= true) then
                v197 = u196.isKeepsakeOnly ~= true;
            else
                v197 = false;
            end;

            if v197 then
                GameAudio.Play("Click");
                u129 = true;
                u130 = "claim";
                u131 = u131 + 1;
                local u198 = u131;
                task.delay(6.5, function() -- Line: 1433
                    -- upvalues: u129 (ref), u131 (ref), u198 (copy), u130 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref)
                    if u129 and u131 == u198 then
                        u129 = false;
                        u130 = nil;
                        u145 = "The server did not answer. Try again in a moment.";
                        u146 = true;

                        if u118 and not u119 then
                            u166();
                        end;
                    end;
                end);
                u145 = "Delivering rewards...";
                u146 = false;
                u166();
                task.spawn(function() -- Line: 1480
                    -- upvalues: invokeServerWithTimeout (ref), u196 (copy), u118 (ref), u119 (ref), u131 (ref), u198 (copy), u129 (ref), u130 (ref), applyServerCounts (ref), GameAudio (ref), u145 (ref), u146 (ref), u166 (ref), GameConsole (ref), Frame25 (ref), u143 (ref), u167 (ref)
                    local v199, v200 = invokeServerWithTimeout("Claim", {
                        id = u196.id
                    }, 6);

                    if not (u118 and (not u119 and u131 == u198)) then
                        return;
                    end;

                    if u131 == u198 then
                        u129 = false;
                        u130 = nil;
                    end;

                    if not (v199 and (typeof(v200) == "table" and v200.ok == true)) then
                        GameAudio.Play("TradeError");
                        local v201 = "Could not claim rewards right now.";

                        if typeof(v200) == "table" then
                            if typeof(v200.needSlots) == "number" and v200.needSlots > 0 then
                                local math_ceil_ret = math.ceil(v200.needSlots);
                                v201 = string.format("Need %d free Backpack %s to claim. Clear space and try again.", math_ceil_ret, math_ceil_ret == 1 and "slot" or "slots");
                            elseif typeof(v200.error) == "string" and v200.error ~= "" then
                                v201 = v200.error;
                            end;
                        end;

                        u145 = v201;
                        u146 = true;
                        u166();

                        return;
                    end;

                    applyServerCounts(v200);
                    u196.claimed = true;
                    u196.read = true;
                    GameAudio.Play("TradeComplete");
                    u145 = (typeof(v200.summary) ~= "string" or v200.summary == "") and "Rewards claimed!" or v200.summary;
                    u146 = false;
                    u166();
                    GameConsole.Pop(Frame25, 1.18);

                    for _, v in ipairs(u143) do
                        if v.check.Visible then
                            GameConsole.Pop(v.check, 1.35);
                        end;
                    end;

                    u167(true);
                end);

                return;
            end;
        end;

        GameAudio.Play("UiBlocked");
    end;

    local function doClaimAll() -- Line: 1522
        -- upvalues: u129 (ref), u133 (ref), GameAudio (ref), u130 (ref), u131 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref), invokeServerWithTimeout (copy), applyServerCounts (copy), u167 (ref)
        if u129 then
            return;
        end;

        local v202 = 0;

        for _, v in ipairs(u133) do
            local v203;

            if v.eligible == true and (v.hasRewards == true and v.claimed ~= true) then
                v203 = v.isKeepsakeOnly ~= true;
            else
                v203 = false;
            end;

            if v203 then
                v202 = v202 + 1;
            end;
        end;

        if v202 <= 0 then
            GameAudio.Play("UiBlocked");

            return;
        end;

        GameAudio.Play("Click");
        u129 = true;
        u130 = "claimAll";
        u131 = u131 + 1;
        local u204 = u131;
        task.delay(6.5, function() -- Line: 1433
            -- upvalues: u129 (ref), u131 (ref), u204 (copy), u130 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref)
            if u129 and u131 == u204 then
                u129 = false;
                u130 = nil;
                u145 = "The server did not answer. Try again in a moment.";
                u146 = true;

                if u118 and not u119 then
                    u166();
                end;
            end;
        end);
        u145 = "Delivering rewards...";
        u146 = false;
        u166();
        task.spawn(function() -- Line: 1534
            -- upvalues: invokeServerWithTimeout (ref), u118 (ref), u119 (ref), u131 (ref), u204 (copy), u129 (ref), u130 (ref), applyServerCounts (ref), GameAudio (ref), u145 (ref), u146 (ref), u167 (ref), u166 (ref)
            local v205, v206 = invokeServerWithTimeout("ClaimAll", nil, 6);

            if not (u118 and (not u119 and u131 == u204)) then
                return;
            end;

            if u131 == u204 then
                u129 = false;
                u130 = nil;
            end;

            if not (v205 and (typeof(v206) == "table" and v206.ok == true)) then
                GameAudio.Play("TradeError");
                u145 = (typeof(v206) ~= "table" or (typeof(v206.error) ~= "string" or v206.error == "")) and "Could not claim all rewards right now." or v206.error;
                u146 = true;
                u166();

                return;
            end;

            applyServerCounts(v206);
            local v207 = typeof(v206.claimedCount) ~= "number" and 0 or math.floor(v206.claimedCount);
            local v208 = typeof(v206.skippedFull) ~= "number" and 0 or math.floor(v206.skippedFull);

            if v207 > 0 then
                GameAudio.Play("TradeComplete");

                if v208 > 0 then
                    u145 = string.format("Claimed %d %s. Clear Backpack space to claim %d remaining.", v207, v207 == 1 and "letter" or "letters", v208);
                    u146 = true;
                elseif typeof(v206.summary) == "string" and v206.summary ~= "" then
                    u145 = v206.summary;
                    u146 = false;
                else
                    u145 = string.format("Claimed rewards from %d %s.", v207, v207 == 1 and "letter" or "letters");
                    u146 = false;
                end;
            elseif v208 > 0 then
                GameAudio.Play("TradeError");
                u145 = "Clear Backpack space and try claiming again.";
                u146 = true;
            else
                u145 = "No unclaimed rewards waiting.";
                u146 = false;
            end;

            u167(true);
        end);
    end;

    local function doToggleStar() -- Line: 1580
        -- upvalues: u129 (ref), findSelectedEntry (copy), GameAudio (ref), u130 (ref), u131 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref), invokeServerWithTimeout (copy), applyServerCounts (copy), u167 (ref)
        if u129 then
            return;
        end;

        local u209 = findSelectedEntry();

        if not u209 then
            return;
        end;

        GameAudio.Play("Click");
        u129 = true;
        u130 = "star";
        u131 = u131 + 1;
        local u210 = u131;
        task.delay(6.5, function() -- Line: 1433
            -- upvalues: u129 (ref), u131 (ref), u210 (copy), u130 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref)
            if u129 and u131 == u210 then
                u129 = false;
                u130 = nil;
                u145 = "The server did not answer. Try again in a moment.";
                u146 = true;

                if u118 and not u119 then
                    u166();
                end;
            end;
        end);
        u166();
        task.spawn(function() -- Line: 1588
            -- upvalues: invokeServerWithTimeout (ref), u209 (copy), u118 (ref), u119 (ref), u131 (ref), u210 (copy), u129 (ref), u130 (ref), applyServerCounts (ref), u145 (ref), u146 (ref), u167 (ref), GameAudio (ref), u166 (ref)
            local v211, v212 = invokeServerWithTimeout("ToggleStar", {
                id = u209.id
            }, 6);

            if not (u118 and (not u119 and u131 == u210)) then
                return;
            end;

            if u131 == u210 then
                u129 = false;
                u130 = nil;
            end;

            if not (v211 and (typeof(v212) == "table" and v212.ok == true)) then
                GameAudio.Play("TradeError");
                u145 = (typeof(v212) ~= "table" or (typeof(v212.error) ~= "string" or v212.error == "")) and "Could not update Keepsakes right now." or v212.error;
                u146 = true;
                u166();

                return;
            end;

            applyServerCounts(v212);
            local v213 = v212.starred == true;
            u209.starred = v213;
            u145 = v213 and "Saved to Keepsakes. This letter will never expire." or "Removed from Keepsakes.";
            u146 = false;
            u167(true);
        end);
    end;

    local function doDeleteSelected() -- Line: 1613
        -- upvalues: u129 (ref), findSelectedEntry (copy), GameAudio (ref), u130 (ref), u131 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref), invokeServerWithTimeout (copy), applyServerCounts (copy), u139 (ref), u123 (ref), u124 (ref), setPortraitView (copy), u167 (ref)
        if u129 then
            return;
        end;

        local u214 = findSelectedEntry();

        if u214 then
            local v215;

            if u214.starred == true or u214.eligible ~= true then
                v215 = false;
            else
                v215 = u214.hasRewards ~= true or u214.claimed == true;
            end;

            if v215 then
                GameAudio.Play("Click");
                u129 = true;
                u130 = "delete";
                u131 = u131 + 1;
                local u216 = u131;
                task.delay(6.5, function() -- Line: 1433
                    -- upvalues: u129 (ref), u131 (ref), u216 (copy), u130 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref)
                    if u129 and u131 == u216 then
                        u129 = false;
                        u130 = nil;
                        u145 = "The server did not answer. Try again in a moment.";
                        u146 = true;

                        if u118 and not u119 then
                            u166();
                        end;
                    end;
                end);
                u166();
                task.spawn(function() -- Line: 1624
                    -- upvalues: invokeServerWithTimeout (ref), u214 (copy), u118 (ref), u119 (ref), u131 (ref), u216 (copy), u129 (ref), u130 (ref), applyServerCounts (ref), u145 (ref), u146 (ref), u139 (ref), u123 (ref), u124 (ref), setPortraitView (ref), u167 (ref), GameAudio (ref), u166 (ref)
                    local v217, v218 = invokeServerWithTimeout("Delete", {
                        id = u214.id
                    }, 6);

                    if not (u118 and (not u119 and u131 == u216)) then
                        return;
                    end;

                    if u131 == u216 then
                        u129 = false;
                        u130 = nil;
                    end;

                    if not (v217 and (typeof(v218) == "table" and v218.ok == true)) then
                        GameAudio.Play("TradeError");
                        u145 = (typeof(v218) ~= "table" or (typeof(v218.error) ~= "string" or v218.error == "")) and "Could not delete this letter." or v218.error;
                        u146 = true;
                        u166();

                        return;
                    end;

                    applyServerCounts(v218);
                    u145 = "Letter deleted.";
                    u146 = false;
                    u139 = nil;

                    if u123 == "phonePortrait" and u124 == "detail" then
                        setPortraitView("list", true);
                    end;

                    u167(true);
                end);

                return;
            end;
        end;

        GameAudio.Play("UiBlocked");
    end;

    local function doDeleteReadConfirmed() -- Line: 1647
        -- upvalues: u126 (ref), u129 (ref), DialogMotion (ref), u113 (copy), TextButton2 (copy), GameAudio (ref), u130 (ref), u131 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref), invokeServerWithTimeout (copy), applyServerCounts (copy), u167 (ref)
        if not u126 or u129 then
            return;
        end;

        if u126 then
            u126 = false;
            DialogMotion.Close(u113, {
                shade = TextButton2
            }, function() -- Line: 1348
                -- upvalues: u126 (ref), TextButton2 (ref)
                if not u126 then
                    TextButton2.Visible = false;
                end;
            end);
        end;

        GameAudio.Play("Click");
        u129 = true;
        u130 = "deleteRead";
        u131 = u131 + 1;
        local u219 = u131;
        task.delay(6.5, function() -- Line: 1433
            -- upvalues: u129 (ref), u131 (ref), u219 (copy), u130 (ref), u145 (ref), u146 (ref), u118 (ref), u119 (ref), u166 (ref)
            if u129 and u131 == u219 then
                u129 = false;
                u130 = nil;
                u145 = "The server did not answer. Try again in a moment.";
                u146 = true;

                if u118 and not u119 then
                    u166();
                end;
            end;
        end);
        u145 = "Clearing read mail...";
        u146 = false;
        u166();
        task.spawn(function() -- Line: 1655
            -- upvalues: invokeServerWithTimeout (ref), u118 (ref), u119 (ref), u131 (ref), u219 (copy), u129 (ref), u130 (ref), applyServerCounts (ref), u145 (ref), u146 (ref), u167 (ref), GameAudio (ref), u166 (ref)
            local v220, v221 = invokeServerWithTimeout("DeleteRead", nil, 6);

            if not (u118 and (not u119 and u131 == u219)) then
                return;
            end;

            if u131 == u219 then
                u129 = false;
                u130 = nil;
            end;

            if not (v220 and (typeof(v221) == "table" and v221.ok == true)) then
                GameAudio.Play("TradeError");
                u145 = (typeof(v221) ~= "table" or (typeof(v221.error) ~= "string" or v221.error == "")) and "Could not delete read mail right now." or v221.error;
                u146 = true;
                u166();

                return;
            end;

            applyServerCounts(v221);
            local v222 = typeof(v221.deletedCount) ~= "number" and 0 or math.floor(v221.deletedCount);
            u145 = string.format("Deleted %d read %s.", v222, v222 == 1 and "letter" or "letters");
            u146 = false;
            u167(true);
        end);
    end;

    local function openRedeemShortcut() -- Line: 1678
        -- upvalues: GameAudio (ref), script_Parent (ref), u168 (ref), u79 (copy), u145 (ref), u146 (ref), u166 (ref)
        GameAudio.Play("Click");
        local RedeemCodePanel = script_Parent:FindFirstChild("RedeemCodePanel");

        if RedeemCodePanel and RedeemCodePanel:IsA("ModuleScript") then
            local success, result = pcall(require, RedeemCodePanel);

            if success and (type(result) == "table" and type(result.Open) == "function") then
                u168(true);
                pcall(result.Open, u79);

                return;
            end;
        end;

        u145 = "Redeem Code is not available right now.";
        u146 = true;
        u166();
    end;

    local function updateSlotInspection(p223: number?) -- Line: 1696
        -- upvalues: u141 (ref), u143 (copy), TextLabel11 (copy), describeAttachment (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret4 (ref)
        u141 = p223;

        for i, v in ipairs(u143) do
            v.selection.Visible = p223 == i;
        end;

        if p223 and u143[p223] then
            TextLabel11.Text = describeAttachment(u143[p223].att);
            TextLabel11.TextColor3 = Color3_fromRGB_ret2;

            return;
        end;

        TextLabel11.Text = "Tap a reward slot to inspect details.";
        TextLabel11.TextColor3 = Color3_fromRGB_ret4;
    end;

    local function renderAttachments(p224) -- Line: 1710
        -- upvalues: Frame20 (copy), u143 (copy), u141 (ref), Frame18 (copy), Frame19 (copy), u148 (ref), u149 (ref), u123 (ref), UIGridLayout (copy), ItemIcon (ref), Color3_fromRGB_ret36 (ref), AssetImages (ref), FONT (ref), Color3_fromRGB_ret6 (ref), InventoryChrome (ref), ItemAtlas (ref), makeMailIcon (ref), ICON_CELL (ref), formatCompactCount (ref), COUNT_FONT (ref), Color3_fromRGB_ret (ref), attachFocusRing (ref), GameAudio (ref), updateSlotInspection (copy)
        for _, child in ipairs(Frame20:GetChildren()) do
            if not child:IsA("UIGridLayout") then
                child:Destroy();
            end;
        end;

        table.clear(u143);
        u141 = nil;
        local attachments = p224.attachments;

        if typeof(attachments) ~= "table" or #attachments == 0 then
            Frame18.Visible = false;

            return;
        end;

        Frame18.Visible = true;
        Frame19.Visible = p224.policySubstituted == true and true or p224.policyAdjusted == true;
        local v225 = u148;
        local v226 = (math.max(v225, u149 - 12) + 6) / (v225 + 6);
        local math_floor_ret = math.floor(v226);
        local math_max_ret = math.max(1, math_floor_ret);

        if u123 == "phonePortrait" then
            math_max_ret = math.min(4, math_max_ret);
        end;

        local math_ceil_ret = math.ceil(#attachments / math_max_ret);
        local math_max_ret2 = math.max(1, math_ceil_ret);
        UIGridLayout.CellSize = UDim2.fromOffset(v225, v225);
        UIGridLayout.CellPadding = UDim2.fromOffset(6, 6);
        Frame20.Size = UDim2.new(1, 0, 0, math_max_ret2 * v225 + math.max(0, math_max_ret2 - 1) * 6);
        local v227 = p224.claimed == true;
        local v228 = u123 == "phonePortrait" and 60 or 310;

        for i, v in ipairs(attachments) do
            local TextButton3 = Instance.new("TextButton");
            TextButton3.Name = "Attachment_" .. tostring(i);
            TextButton3.Text = "";
            TextButton3.AutoButtonColor = false;
            TextButton3.BackgroundTransparency = 1;
            TextButton3.BorderSizePixel = 0;
            TextButton3.Selectable = true;
            TextButton3.LayoutOrder = i;
            TextButton3.SelectionOrder = v228 + i;
            TextButton3.ZIndex = 6;
            TextButton3.Parent = Frame20;
            local v229 = ((v.kind == "lunarium" or (v.kind == "gst" or v.kind == "title")) and true or v.bound == true) and 4 or 1;
            local v230 = Vector2.new(v229 % 3, (math.floor(v229 / 3))) * 40;
            local v231 = ItemIcon.Sprite(TextButton3, "gui_itembox.png", v230, 40, UDim2.fromScale(1, 1));
            v231.Name = "SlotFrame";
            v231.ZIndex = 6;

            if v227 then
                v231.ImageColor3 = Color3_fromRGB_ret36;
            end;

            local Frame32 = Instance.new("Frame");
            Frame32.Name = "Art";
            Frame32.BackgroundTransparency = 1;
            Frame32.BorderSizePixel = 0;
            Frame32.Parent = TextButton3;
            Frame32.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame32.Position = UDim2.fromScale(0.5, 0.5);
            Frame32.Size = UDim2.fromScale(0.68, 0.68);
            Frame32.ZIndex = 7;
            local v232, u233;

            if v.kind == "gems" then
                local ImageLabel2 = Instance.new("ImageLabel");
                ImageLabel2.Name = "GemIcon";
                ImageLabel2.BackgroundTransparency = 1;
                ImageLabel2.Image = AssetImages.Get("cash_icon_overlay.png");
                ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
                ImageLabel2.ScaleType = Enum.ScaleType.Fit;
                ImageLabel2.Size = UDim2.fromScale(1, 1);
                ImageLabel2.ZIndex = 7;

                if v227 then
                    ImageLabel2.ImageColor3 = Color3_fromRGB_ret36;
                end;

                ImageLabel2.Parent = Frame32;
                v232 = v;
                u233 = i;
            elseif v.kind == "xp" then
                local math_floor_ret2 = math.floor(v225 * 0.34);
                local math_max_ret3 = math.max(14, math_floor_ret2);
                local TextLabel21 = Instance.new("TextLabel");
                TextLabel21.Name = "XpGlyph";
                TextLabel21.BackgroundTransparency = 1;
                TextLabel21.FontFace = FONT;
                TextLabel21.Text = "XP";
                TextLabel21.TextSize = math_max_ret3;
                TextLabel21.TextColor3 = Color3_fromRGB_ret6;
                TextLabel21.TextStrokeTransparency = 1;
                TextLabel21.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel21.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel21.ZIndex = 7;
                TextLabel21.Parent = Frame32;
                InventoryChrome.Shadow(TextLabel21);
                TextLabel21.Size = UDim2.fromScale(1, 1);
                TextLabel21.TextXAlignment = Enum.TextXAlignment.Center;

                if v227 then
                    TextLabel21.TextColor3 = Color3_fromRGB_ret36;
                    v232 = v;
                    u233 = i;
                else
                    v232 = v;
                    u233 = i;
                end;
            elseif v.kind == "title" then
                local v234 = InventoryChrome.Icon(Frame32, "star_on", "TitleIcon");
                v234.AnchorPoint = Vector2.new(0.5, 0.5);
                v234.Position = UDim2.fromScale(0.5, 0.5);
                v234.Size = UDim2.fromScale(0.82, 0.82);
                v234.ZIndex = 7;

                if v227 then
                    v234.ImageColor3 = Color3_fromRGB_ret36;
                    v232 = v;
                    u233 = i;
                else
                    v232 = v;
                    u233 = i;
                end;
            else
                local id = v.id;
                local v235;

                if id and id > 0 then
                    v235 = ItemAtlas[id];
                else
                    v235 = nil;
                end;

                if v235 then
                    ItemIcon.Draw(Frame32, v235, UDim2.fromScale(1, 1), true);
                    v232 = v;
                    u233 = i;

                    for _, descendant in ipairs(Frame32:GetDescendants()) do
                        if descendant:IsA("GuiObject") then
                            descendant.ZIndex = 7;
                        end;

                        if v227 and descendant:IsA("ImageLabel") then
                            local ImageColor3 = descendant.ImageColor3;
                            descendant.ImageColor3 = Color3.new(ImageColor3.R * Color3_fromRGB_ret36.R, ImageColor3.G * Color3_fromRGB_ret36.G, ImageColor3.B * Color3_fromRGB_ret36.B);
                        end;
                    end;
                else
                    local v236 = makeMailIcon(Frame32, "FallbackIcon", ICON_CELL.GIFT, math.floor(v225 * 0.56), 7);
                    v236.AnchorPoint = Vector2.new(0.5, 0.5);
                    v236.Position = UDim2.fromScale(0.5, 0.5);

                    if v227 then
                        v236.ImageColor3 = Color3_fromRGB_ret36;
                        v232 = v;
                        u233 = i;
                    else
                        v232 = v;
                        u233 = i;
                    end;
                end;
            end;

            if v232.bound == true then
                local v237 = InventoryChrome.Icon(TextButton3, "keepsake", "BoundMark");
                v237.AnchorPoint = Vector2.new(1, 0);
                v237.Position = UDim2.new(1, -4, 0, 4);
                v237.Size = UDim2.fromOffset(14, 14);
                v237.ZIndex = 9;
            end;

            if v232.kind ~= "title" and (v232.count or 0) > 0 then
                local v238 = formatCompactCount(v232.count);
                local TextLabel21 = Instance.new("TextLabel");
                TextLabel21.Name = "Count";
                TextLabel21.BackgroundTransparency = 1;
                TextLabel21.FontFace = COUNT_FONT;
                TextLabel21.Text = v238;
                local v239;

                if v227 then
                    v239 = Color3_fromRGB_ret36;
                else
                    v239 = Color3_fromRGB_ret;
                end;

                TextLabel21.TextColor3 = v239;
                TextLabel21.TextStrokeTransparency = 1;
                local math_floor_ret2 = math.floor(v225 * 0.23);
                TextLabel21.TextSize = math.max(12, math_floor_ret2);
                TextLabel21.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel21.TextYAlignment = Enum.TextYAlignment.Bottom;
                TextLabel21.AnchorPoint = Vector2.new(1, 1);
                TextLabel21.Position = UDim2.new(1, -5, 1, -4);
                local UDim2_new = UDim2.new;
                local math_floor_ret3 = math.floor(v225 * 0.34);
                TextLabel21.Size = UDim2_new(1, -8, 0, (math.max(16, math_floor_ret3)));
                TextLabel21.ZIndex = 9;
                TextLabel21.Parent = TextButton3;
                InventoryChrome.CountShadow(TextLabel21);
            end;

            local v240 = ItemIcon.Sprite(TextButton3, "tiles_page1.png", Vector2.new(20, 1) * 32, 32, UDim2.fromScale(0.4, 0.4));
            v240.Name = "ClaimedCheck";
            v240.AnchorPoint = Vector2.new(0.5, 0.5);
            v240.Position = UDim2.fromScale(0.2, 0.2);
            v240.ZIndex = 10;
            v240.Visible = v227;
            local v241 = ItemIcon.Sprite(TextButton3, "inv_select.png", Vector2.zero, 43, UDim2.fromScale(1.1, 1.1));
            v241.Name = "InspectFrame";
            v241.AnchorPoint = Vector2.new(0.5, 0.5);
            v241.Position = UDim2.fromScale(0.5, 0.5);
            v241.ZIndex = 11;
            v241.Visible = false;
            attachFocusRing(TextButton3, 12);
            TextButton3.Activated:Connect(function() -- Line: 1881
                -- upvalues: GameAudio (ref), updateSlotInspection (ref), u233 (copy)
                GameAudio.Play("Click");
                updateSlotInspection(u233);
            end);
            TextButton3.MouseEnter:Connect(function() -- Line: 1885
                -- upvalues: updateSlotInspection (ref), u233 (copy)
                updateSlotInspection(u233);
            end);
            TextButton3.SelectionGained:Connect(function() -- Line: 1888
                -- upvalues: updateSlotInspection (ref), u233 (copy)
                updateSlotInspection(u233);
            end);
            table.insert(u143, {
                att = v232,
                button = TextButton3,
                selection = v241,
                check = v240
            });
        end;

        updateSlotInspection(#attachments == 1 and 1 or nil);
    end;

    local function paintStarButtons(p242) -- Line: 1906
        -- upvalues: Color3_fromRGB_ret10 (ref), Secondary2 (ref), u98 (copy), u84 (copy), InventoryChrome (ref), u100 (copy), u86 (copy), u129 (ref)
        local v243;

        if p242 == nil then
            v243 = false;
        else
            v243 = p242.starred == true;
        end;

        local v244;

        if v243 then
            v244 = Color3_fromRGB_ret10;
        else
            v244 = Secondary2;
        end;

        local v245 = v243 and "star_on" or "star_off";
        u98.ImageColor3 = v244;
        u84.ImageColor3 = v244;
        InventoryChrome.SetIcon(u100, v245);
        InventoryChrome.SetIcon(u86, v245);
        local v246;

        if p242 == nil then
            v246 = false;
        else
            v246 = not u129;
        end;

        u98.Active = v246;
        local v247;

        if p242 == nil then
            v247 = false;
        else
            v247 = not u129;
        end;

        u84.Active = v247;
    end;

    local function u275() -- Line: 1918
        -- upvalues: findSelectedEntry (copy), u122 (ref), u134 (ref), u133 (ref), paintStarButtons (copy), TextLabel5 (copy), TextLabel6 (copy), TextLabel8 (copy), Frame11 (copy), Frame18 (copy), u102 (copy), u104 (copy), Frame25 (copy), TextLabel13 (copy), TextLabel3 (copy), FireflyMailConfig (ref), expiryDisplay (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret27 (ref), Color3_fromRGB_ret4 (ref), syncReaderHeadOffsets (copy), TextLabel7 (copy), Frame16 (copy), GrowtopiaText (ref), renderAttachments (copy), u129 (ref), u130 (ref), u103 (copy), Color3_fromRGB_ret21 (ref), InventoryChrome (ref), u123 (ref), Color3_fromRGB_ret22 (ref), Secondary2 (ref), u145 (ref), u146 (ref), Color3_fromRGB_ret26 (ref), Color3_fromRGB_ret2 (ref), u165 (ref)
        local v248, v249 = findSelectedEntry();
        local v250;

        if u122 == "keepsakes" then
            v250 = u134;
        else
            v250 = u133;
        end;

        paintStarButtons(v248);

        if not v248 then
            TextLabel5.Text = "";
            TextLabel6.Text = "";
            TextLabel8.Text = "";
            Frame11.Visible = false;
            Frame18.Visible = false;
            u102.Visible = false;
            u104.Visible = false;
            Frame25.Visible = false;
            TextLabel13.Text = "";

            return;
        end;

        TextLabel3.Text = string.format("Letter %d/%d", v249 or 1, (math.max(1, #v250)));
        TextLabel5.Text = v248.subject == "" and "Letter" or v248.subject;
        local v251 = v248.sender == "" and "Firefly Team" or v248.sender;
        local v252;

        if typeof(v248.dateLabel) == "string" and v248.dateLabel ~= "" then
            v252 = v248.dateLabel;
        else
            v252 = FireflyMailConfig.FormatDate(v248.createdAt or 0);
        end;

        local v253, v254 = expiryDisplay(v248);
        local v255 = { "From: " .. v251 };

        if v252 ~= "" then
            table.insert(v255, v252);
        end;

        if v248.starred == true then
            table.insert(v255, "Never expires (Keepsake)");
        else
            table.insert(v255, v253);
        end;

        TextLabel6.Text = table.concat(v255, " · ");
        local v256;

        if v248.starred == true then
            v256 = Color3_fromRGB_ret6;
        elseif v254 then
            v256 = Color3_fromRGB_ret27;
        else
            v256 = Color3_fromRGB_ret4;
        end;

        TextLabel6.TextColor3 = v256;
        syncReaderHeadOffsets();

        if v248.eligible == true then
            Frame11.Visible = false;
        else
            Frame11.Visible = true;
            TextLabel7.Text = "Unlock to claim: " .. ((typeof(v248.lockHint) ~= "string" or v248.lockHint == "") and "Meet campaign requirements to claim." or v248.lockHint) .. ((v253 == "" or v253 == "Never expires") and "" or " (" .. v253 .. ")");
            local v257 = typeof(v248.lockProgress) ~= "number" and 0 or v248.lockProgress;
            local math_clamp_ret = math.clamp(v257, 0, 1);
            Frame16.Size = UDim2.fromScale(math_clamp_ret, 1);
        end;

        local v258 = typeof(v248.body) ~= "string" and "" or v248.body;
        TextLabel8.Text = GrowtopiaText.ToRichText(v258, "#EAF7FC");
        renderAttachments(v248);
        local v259;

        if v248.eligible == true and (v248.hasRewards == true and v248.claimed ~= true) then
            v259 = v248.isKeepsakeOnly ~= true;
        else
            v259 = false;
        end;

        local v260;

        if v248.starred == true or v248.eligible ~= true then
            v260 = false;
        else
            v260 = v248.hasRewards ~= true or v248.claimed == true;
        end;

        local v261;

        if v248.hasRewards == true then
            v261 = v248.claimed == true;
        else
            v261 = false;
        end;

        local v262 = v248.eligible ~= true;

        if u129 and (u130 == "claim" or u130 == "claimAll") then
            u102.Visible = true;
            Frame25.Visible = false;
            u104.Visible = false;
            u103.Text = "Claiming...";
            local v263 = u102;
            v263.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            v263.Active = false;
            local CaptionShadow8 = v263:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = true;
            end;
        elseif v262 then
            u102.Visible = true;
            Frame25.Visible = false;
            u104.Visible = false;
            u103.Text = "Locked";
            local v264 = u102;
            v264.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            v264.Active = false;
            local CaptionShadow8 = v264:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = true;
            end;
        elseif v259 then
            u102.Visible = true;
            Frame25.Visible = false;
            u104.Visible = false;
            u103.Text = u123 == "phoneLandscape" and "Claim" or "Claim Rewards";
            local v265 = u102;
            v265.ImageColor3 = InventoryChrome.ButtonTint(Color3_fromRGB_ret22);
            v265.Active = true;
            local CaptionShadow8 = v265:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = false;
            end;
        elseif v261 then
            u102.Visible = false;
            Frame25.Visible = true;
            u104.Visible = v260;
            local v266 = u104;
            local v267 = Secondary2;
            local v268 = not u129;
            local v269;

            if v268 then
                v269 = InventoryChrome.ButtonTint(v267);
            else
                v269 = InventoryChrome.ButtonColors.Disabled;
            end;

            v266.ImageColor3 = v269;
            v266.Active = v268;
            local CaptionShadow8 = v266:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = true;
            end;
        else
            u102.Visible = false;
            Frame25.Visible = false;
            u104.Visible = v260;
            local v270 = u104;
            local v271 = Secondary2;
            local v272 = not u129;
            local v273;

            if v272 then
                v273 = InventoryChrome.ButtonTint(v271);
            else
                v273 = InventoryChrome.ButtonColors.Disabled;
            end;

            v270.ImageColor3 = v273;
            v270.Active = v272;
            local CaptionShadow8 = v270:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = true;
            end;
        end;

        if u145 == "" then
            if v248.starred == true and not (v259 or v262) then
                TextLabel13.Text = "Protected in Keepsakes";
                TextLabel13.TextColor3 = Color3_fromRGB_ret6;
            elseif v262 then
                TextLabel13.Text = "Complete unlock goal to claim";
                TextLabel13.TextColor3 = Color3_fromRGB_ret6;
            elseif v259 then
                TextLabel13.Text = "Ready to claim";
                TextLabel13.TextColor3 = Color3_fromRGB_ret4;
            else
                TextLabel13.Text = "";
            end;
        else
            TextLabel13.Text = u145;
            local v274;

            if u146 then
                v274 = Color3_fromRGB_ret26;
            else
                v274 = Color3_fromRGB_ret2;
            end;

            TextLabel13.TextColor3 = v274;
        end;

        u165();
    end;

    local function styleRow(p276: table) -- Line: 2036
        -- upvalues: u139 (ref), Color3_fromRGB_ret18 (ref), Color3_fromRGB_ret22 (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret20 (ref), Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret19 (ref), ICON_CELL (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret4 (ref), expiryDisplay (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret27 (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret23 (ref), FONT (ref), Color3_fromRGB_ret24 (ref), Color3_fromRGB_ret30 (ref), Color3_fromRGB_ret31 (ref), FONT_SEMI (ref), Color3_fromRGB_ret10 (ref), u123 (ref)
        local entry = p276.entry;
        local v277 = u139 == entry.id;
        local v278;

        if entry.eligible == true and (entry.hasRewards == true and entry.claimed ~= true) then
            v278 = entry.isKeepsakeOnly ~= true;
        else
            v278 = false;
        end;

        local v279;

        if entry.eligible == true and entry.read ~= true then
            v279 = entry.isKeepsakeOnly ~= true;
        else
            v279 = false;
        end;

        local v280 = entry.eligible ~= true;

        if v277 then
            p276.button.BackgroundColor3 = Color3_fromRGB_ret18;
            p276.accent.BackgroundTransparency = 0;
            local v281;

            if v278 then
                v281 = Color3_fromRGB_ret22;
            else
                v281 = Color3_fromRGB_ret8;
            end;

            p276.accent.BackgroundColor3 = v281;
        elseif v280 then
            p276.button.BackgroundColor3 = Color3_fromRGB_ret20;
            p276.accent.BackgroundTransparency = 1;
        elseif v278 or v279 then
            p276.button.BackgroundColor3 = Color3_fromRGB_ret17;
            p276.accent.BackgroundTransparency = 0;
            p276.accent.BackgroundColor3 = Color3_fromRGB_ret22;
        else
            p276.button.BackgroundColor3 = Color3_fromRGB_ret19;
            p276.accent.BackgroundTransparency = 1;
        end;

        local v282;

        if entry.eligible == true then
            local v283;

            if entry.eligible == true and (entry.hasRewards == true and entry.claimed ~= true) then
                v283 = entry.isKeepsakeOnly ~= true;
            else
                v283 = false;
            end;

            if v283 then
                v282 = ICON_CELL.GIFT;
            elseif entry.read == true or entry.isKeepsakeOnly == true then
                if entry.starred == true then
                    v282 = ICON_CELL.KEEPSAKE;
                else
                    v282 = ICON_CELL.OPENED;
                end;
            else
                v282 = ICON_CELL.UNREAD;
            end;
        else
            v282 = ICON_CELL.LOCKED;
        end;

        p276.icon.ImageRectOffset = Vector2.new(v282 * 32, 0);
        local v284;

        if v277 or (v278 or v279) then
            v284 = Color3_fromRGB_ret;
        else
            v284 = Color3_fromRGB_ret4;
        end;

        p276.subject.TextColor3 = v284;
        local v285, v286 = expiryDisplay(entry);
        p276.meta.Text = (entry.sender == "" and "Firefly Team" or entry.sender) .. " · " .. v285;

        if entry.starred == true then
            local v287;

            if v277 then
                v287 = Color3_fromRGB_ret7;
            else
                v287 = Color3_fromRGB_ret6;
            end;

            p276.meta.TextColor3 = v287;
        elseif v286 then
            p276.meta.TextColor3 = Color3_fromRGB_ret27;
        elseif v277 then
            p276.meta.TextColor3 = Color3_fromRGB_ret3;
        else
            p276.meta.TextColor3 = Color3_fromRGB_ret4;
        end;

        if v278 then
            p276.tagBg.Visible = true;
            p276.tagBg.BackgroundTransparency = 0;
            p276.tagBg.BackgroundColor3 = Color3_fromRGB_ret22;
            p276.tagLabel.Text = "Gift";
            p276.tagLabel.TextColor3 = Color3_fromRGB_ret23;
            p276.tagLabel.FontFace = FONT;
        elseif v279 then
            p276.tagBg.Visible = true;
            p276.tagBg.BackgroundTransparency = 0;
            p276.tagBg.BackgroundColor3 = Color3_fromRGB_ret24;
            p276.tagLabel.Text = "New";
            p276.tagLabel.TextColor3 = Color3_fromRGB_ret;
            p276.tagLabel.FontFace = FONT;
        elseif v280 then
            p276.tagBg.Visible = true;
            p276.tagBg.BackgroundTransparency = 0;
            p276.tagBg.BackgroundColor3 = Color3_fromRGB_ret30;
            p276.tagLabel.Text = "Locked";
            p276.tagLabel.TextColor3 = Color3_fromRGB_ret31;
            p276.tagLabel.FontFace = FONT_SEMI;
        elseif entry.starred == true then
            p276.tagBg.Visible = true;
            p276.tagBg.BackgroundTransparency = 0;
            p276.tagBg.BackgroundColor3 = Color3_fromRGB_ret10;
            p276.tagLabel.Text = "Saved";
            p276.tagLabel.TextColor3 = Color3_fromRGB_ret6;
            p276.tagLabel.FontFace = FONT_SEMI;
        elseif entry.hasRewards == true and entry.claimed == true then
            p276.tagBg.Visible = true;
            p276.tagBg.BackgroundTransparency = 1;
            p276.tagLabel.Text = "Claimed";
            p276.tagLabel.TextColor3 = Color3_fromRGB_ret4;
            p276.tagLabel.FontFace = FONT_SEMI;
        else
            p276.tagBg.Visible = true;
            p276.tagBg.BackgroundTransparency = 1;
            p276.tagLabel.Text = "Read";
            p276.tagLabel.TextColor3 = Color3_fromRGB_ret4;
            p276.tagLabel.FontFace = FONT_SEMI;
        end;

        p276.chevron.Visible = u123 == "phonePortrait";
    end;

    local function rebuildListRows() -- Line: 2121
        -- upvalues: ScrollingFrame (copy), u142 (copy), u122 (ref), u134 (ref), u133 (ref), u150 (ref), u123 (ref), Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret14 (ref), Color3_fromRGB_ret22 (ref), makeMailIcon (ref), ICON_CELL (ref), FONT (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret23 (ref), attachFocusRing (ref), styleRow (copy), GameAudio (ref), u139 (ref), u145 (ref), u146 (ref), markReadIfNeeded (copy), ScrollingFrame2 (copy), u275 (ref), setPortraitView (copy), revealRow (copy)
        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        table.clear(u142);
        local v288;

        if u122 == "keepsakes" then
            v288 = u134;
        else
            v288 = u133;
        end;

        local v289 = u150;
        local v290 = u123 == "phoneLandscape" and 24 or (u123 == "tablet" and 28 or 32);
        local v291 = u123 == "phoneLandscape" and 13 or 14;
        local v292 = u123 == "phoneLandscape" and 11 or 12;
        local v293 = u123 == "phonePortrait";

        for i, v in ipairs(v288) do
            local TextButton3 = Instance.new("TextButton");
            TextButton3.Name = "MailRow_" .. tostring(i);
            TextButton3.Text = "";
            TextButton3.AutoButtonColor = false;
            TextButton3.Selectable = true;
            TextButton3.LayoutOrder = i;
            TextButton3.SelectionOrder = i + 200;
            TextButton3.Size = UDim2.new(1, -2, 0, v289);
            TextButton3.BackgroundTransparency = 0;
            TextButton3.BackgroundColor3 = Color3_fromRGB_ret17;
            TextButton3.BorderSizePixel = 2;
            TextButton3.BorderMode = Enum.BorderMode.Inset;
            TextButton3.BorderColor3 = Color3_fromRGB_ret14;
            TextButton3.ZIndex = 5;
            TextButton3.Parent = ScrollingFrame;
            local Frame32 = Instance.new("Frame");
            Frame32.Name = "StateBar";
            Frame32.BackgroundTransparency = 1;
            Frame32.BorderSizePixel = 0;
            Frame32.Parent = TextButton3;
            Frame32.BackgroundTransparency = 1;
            Frame32.BackgroundColor3 = Color3_fromRGB_ret22;
            Frame32.Position = UDim2.fromOffset(0, 0);
            Frame32.Size = UDim2.new(0, 3, 1, 0);
            Frame32.ZIndex = 6;
            local v294;

            if v.eligible == true then
                local v295;

                if v.eligible == true and (v.hasRewards == true and v.claimed ~= true) then
                    v295 = v.isKeepsakeOnly ~= true;
                else
                    v295 = false;
                end;

                if v295 then
                    v294 = ICON_CELL.GIFT;
                elseif v.read == true or v.isKeepsakeOnly == true then
                    if v.starred == true then
                        v294 = ICON_CELL.KEEPSAKE;
                    else
                        v294 = ICON_CELL.OPENED;
                    end;
                else
                    v294 = ICON_CELL.UNREAD;
                end;
            else
                v294 = ICON_CELL.LOCKED;
            end;

            local v296 = makeMailIcon(TextButton3, "StatusIcon", v294, v290, 6);
            v296.AnchorPoint = Vector2.new(0, 0.5);
            v296.Position = UDim2.new(0, 10, 0.5, 0);
            local v297 = v293 and 16 or 0;
            local v298 = v290 + 10 + 8;
            local v299 = v297 + 54 + 12;
            local v300 = v.subject == "" and "Letter" or (v.subject or "Letter");
            local TextLabel21 = Instance.new("TextLabel");
            TextLabel21.Name = "Subject";
            TextLabel21.BackgroundTransparency = 1;
            TextLabel21.FontFace = FONT;
            TextLabel21.Text = v300;
            TextLabel21.TextSize = v291;
            TextLabel21.TextColor3 = Color3_fromRGB_ret;
            TextLabel21.TextStrokeTransparency = 1;
            TextLabel21.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel21.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel21.ZIndex = 6;
            TextLabel21.Parent = TextButton3;
            TextLabel21.TextTruncate = Enum.TextTruncate.AtEnd;
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_floor_ret = math.floor(v289 * 0.16);
            TextLabel21.Position = UDim2_fromOffset(v298, (math.max(6, math_floor_ret)));
            TextLabel21.Size = UDim2.new(1, -(v298 + v299), 0, v291 + 5);
            local TextLabel22 = Instance.new("TextLabel");
            TextLabel22.Name = "Meta";
            TextLabel22.BackgroundTransparency = 1;
            TextLabel22.FontFace = FONT_SEMI;
            TextLabel22.Text = "";
            TextLabel22.TextSize = v292;
            TextLabel22.TextColor3 = Color3_fromRGB_ret4;
            TextLabel22.TextStrokeTransparency = 1;
            TextLabel22.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel22.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel22.ZIndex = 6;
            TextLabel22.Parent = TextButton3;
            TextLabel22.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel22.Position = UDim2.fromOffset(v298, (math.floor(v289 * 0.54)));
            TextLabel22.Size = UDim2.new(1, -(v298 + v299), 0, v292 + 4);
            local Frame33 = Instance.new("Frame");
            Frame33.Name = "StatusTag";
            Frame33.BackgroundTransparency = 1;
            Frame33.BorderSizePixel = 0;
            Frame33.Parent = TextButton3;
            Frame33.AnchorPoint = Vector2.new(1, 0.5);
            Frame33.Position = UDim2.new(1, -(v297 + 8), 0.5, 0);
            Frame33.Size = UDim2.fromOffset(54, 20);
            Frame33.ZIndex = 6;
            local TextLabel23 = Instance.new("TextLabel");
            TextLabel23.Name = "TagText";
            TextLabel23.BackgroundTransparency = 1;
            TextLabel23.FontFace = FONT;
            TextLabel23.Text = "";
            TextLabel23.TextSize = 11;
            TextLabel23.TextColor3 = Color3_fromRGB_ret23;
            TextLabel23.TextStrokeTransparency = 1;
            TextLabel23.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel23.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel23.ZIndex = 7;
            TextLabel23.Parent = Frame33;
            TextLabel23.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel23.Size = UDim2.fromScale(1, 1);
            local TextLabel24 = Instance.new("TextLabel");
            TextLabel24.Name = "Chevron";
            TextLabel24.BackgroundTransparency = 1;
            TextLabel24.FontFace = FONT;
            TextLabel24.Text = ">";
            TextLabel24.TextSize = 15;
            TextLabel24.TextColor3 = Color3_fromRGB_ret4;
            TextLabel24.TextStrokeTransparency = 1;
            TextLabel24.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel24.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel24.ZIndex = 6;
            TextLabel24.Parent = TextButton3;
            TextLabel24.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel24.AnchorPoint = Vector2.new(1, 0.5);
            TextLabel24.Position = UDim2.new(1, -6, 0.5, 0);
            TextLabel24.Size = UDim2.fromOffset(14, 20);
            TextLabel24.Visible = v293;
            attachFocusRing(TextButton3, 9);
            local v301 = {
                entry = v,
                button = TextButton3,
                accent = Frame32,
                icon = v296,
                subject = TextLabel21,
                meta = TextLabel22,
                tagBg = Frame33,
                tagLabel = TextLabel23,
                chevron = TextLabel24
            };
            styleRow(v301);
            TextButton3.Activated:Connect(function() -- Line: 2212
                -- upvalues: GameAudio (ref), u139 (ref), v (copy), u145 (ref), u146 (ref), markReadIfNeeded (ref), u142 (ref), styleRow (ref), ScrollingFrame2 (ref), u275 (ref), u123 (ref), setPortraitView (ref)
                GameAudio.Play("Click");
                local v302 = u139 ~= v.id;
                u139 = v.id;

                if v302 then
                    u145 = "";
                    u146 = false;
                end;

                markReadIfNeeded(v);

                for _, v2 in ipairs(u142) do
                    styleRow(v2);
                end;

                ScrollingFrame2.CanvasPosition = Vector2.zero;
                u275();

                if u123 == "phonePortrait" then
                    setPortraitView("detail", true);
                end;
            end);
            TextButton3.SelectionGained:Connect(function() -- Line: 2230
                -- upvalues: revealRow (ref), TextButton3 (copy), u123 (ref), u139 (ref), v (copy), u145 (ref), u146 (ref), markReadIfNeeded (ref), u142 (ref), styleRow (ref), ScrollingFrame2 (ref), u275 (ref)
                revealRow(TextButton3);

                if u123 ~= "phonePortrait" and u139 ~= v.id then
                    u139 = v.id;
                    u145 = "";
                    u146 = false;
                    markReadIfNeeded(v);

                    for _, v2 in ipairs(u142) do
                        styleRow(v2);
                    end;

                    ScrollingFrame2.CanvasPosition = Vector2.zero;
                    u275();
                end;
            end);
            table.insert(u142, v301);
        end;
    end;

    u166 = function() -- Line: 2251
        -- upvalues: u122 (ref), u89 (copy), Primary (ref), Secondary (ref), u90 (copy), u135 (ref), u91 (copy), u92 (copy), u138 (ref), TextLabel2 (copy), u137 (ref), MAX_INBOX_DISPLAY (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret3 (ref), MAX_KEEPSAKES (ref), u81 (copy), u136 (ref), ICON_CELL (ref), u134 (ref), u133 (ref), u127 (ref), Frame26 (copy), Frame7 (copy), Frame8 (copy), u106 (copy), TextLabel15 (copy), TextLabel16 (copy), Frame29 (copy), u147 (ref), u128 (ref), u108 (copy), u107 (copy), Color3_fromRGB_ret22 (ref), InventoryChrome (ref), GameAudio (ref), u167 (ref), Secondary2 (ref), openRedeemShortcut (copy), u139 (ref), u124 (ref), u145 (ref), u146 (ref), u166 (ref), u123 (ref), findSelectedEntry (copy), rebuildListRows (copy), u275 (ref), u109 (copy), u129 (ref), Color3_fromRGB_ret21 (ref), u130 (ref), u112 (copy), u111 (copy), Frame31 (copy), TextLabel18 (copy), TextLabel17 (copy), Color3_fromRGB_ret26 (ref), Color3_fromRGB_ret2 (ref), Frame22 (copy), TextLabel12 (copy), u164 (ref)
        local v303 = u122 == "inbox";
        local v304;

        if v303 then
            v304 = Primary;
        else
            v304 = Secondary;
        end;

        u89.ImageColor3 = v304;
        u90.Text = u135 <= 0 and "Inbox" or string.format("Inbox (%d)", u135);
        local v305;

        if v303 then
            v305 = Secondary;
        else
            v305 = Primary;
        end;

        u91.ImageColor3 = v305;
        u92.Text = u138 <= 0 and "Keepsakes" or string.format("Keepsakes (%d)", u138);

        if v303 then
            TextLabel2.Text = string.format("%d/%d", u137, MAX_INBOX_DISPLAY);
            local v306;

            if u137 >= math.floor(MAX_INBOX_DISPLAY * 0.9) then
                v306 = Color3_fromRGB_ret7;
            else
                v306 = Color3_fromRGB_ret3;
            end;

            TextLabel2.TextColor3 = v306;
        else
            TextLabel2.Text = string.format("%d/%d", u138, MAX_KEEPSAKES);
            local v307;

            if MAX_KEEPSAKES <= u138 then
                v307 = Color3_fromRGB_ret7;
            else
                v307 = Color3_fromRGB_ret3;
            end;

            TextLabel2.TextColor3 = v307;
        end;

        local v308;

        if u136 > 0 then
            v308 = ICON_CELL.GIFT;
        else
            v308 = ICON_CELL.UNREAD;
        end;

        u81.ImageRectOffset = Vector2.new(v308 * 32, 0);
        local v309;

        if u122 == "keepsakes" then
            v309 = u134;
        else
            v309 = u133;
        end;

        if u127 and (#u133 == 0 and #u134 == 0) then
            Frame26.Visible = true;
            Frame7.Visible = false;
            Frame8.Visible = false;
            u106.ImageRectOffset = Vector2.new(ICON_CELL.UNREAD * 32, 0);
            u106.ImageTransparency = 0.35;
            TextLabel15.Text = "Loading your mailbox...";
            TextLabel16.Text = "Fetching your latest letters and rewards.";
            Frame29.Visible = false;
            u147 = nil;
        elseif u128 == nil or (#u133 ~= 0 or #u134 ~= 0) then
            if #v309 == 0 then
                Frame26.Visible = true;
                Frame7.Visible = false;
                Frame8.Visible = false;
                u106.ImageTransparency = 0;

                if v303 then
                    u106.ImageRectOffset = Vector2.new(ICON_CELL.EMPTY * 32, 0);
                    TextLabel15.Text = "Your inbox is empty";
                    TextLabel16.Text = "Patch notes, event gifts, and maintenance rewards will arrive here.";
                    Frame29.Visible = true;
                    u108.Text = "Redeem a Code";
                    local v310 = u107;
                    v310.ImageColor3 = InventoryChrome.ButtonTint(Secondary2);
                    v310.Active = true;
                    local CaptionShadow8 = v310:FindFirstChild("CaptionShadow");

                    if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                        CaptionShadow8.Visible = true;
                    end;

                    u147 = openRedeemShortcut;
                else
                    u106.ImageRectOffset = Vector2.new(ICON_CELL.KEEPSAKE * 32, 0);
                    TextLabel15.Text = "No keepsakes saved yet";
                    TextLabel16.Text = "Tap the star on any letter in your Inbox to save it here forever (up to 25).";
                    Frame29.Visible = true;
                    u108.Text = "Back to Inbox";
                    local v311 = u107;
                    v311.ImageColor3 = InventoryChrome.ButtonTint(Secondary2);
                    v311.Active = true;
                    local CaptionShadow8 = v311:FindFirstChild("CaptionShadow");

                    if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                        CaptionShadow8.Visible = true;
                    end;

                    u147 = function() -- Line: 2318
                        -- upvalues: GameAudio (ref), u122 (ref), u139 (ref), u124 (ref), u145 (ref), u146 (ref), u166 (ref)
                        GameAudio.Play("TabSwitch");
                        u122 = "inbox";
                        u139 = nil;
                        u124 = "list";
                        u145 = "";
                        u146 = false;
                        u166();
                    end;
                end;
            else
                Frame26.Visible = false;

                if u123 == "phonePortrait" then
                    Frame7.Visible = u124 == "list";
                    Frame8.Visible = u124 == "detail";
                else
                    Frame7.Visible = true;
                    Frame8.Visible = true;
                end;

                findSelectedEntry();
                rebuildListRows();
                u275();
            end;
        else
            Frame26.Visible = true;
            Frame7.Visible = false;
            Frame8.Visible = false;
            u106.ImageRectOffset = Vector2.new(ICON_CELL.EMPTY * 32, 0);
            u106.ImageTransparency = 0;
            TextLabel15.Text = "Could not load your mailbox.";
            TextLabel16.Text = u128;
            Frame29.Visible = true;
            u108.Text = "Retry";
            local v312 = u107;
            v312.ImageColor3 = InventoryChrome.ButtonTint(Color3_fromRGB_ret22);
            v312.Active = true;
            local CaptionShadow8 = v312:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = false;
            end;

            u147 = function() -- Line: 2294
                -- upvalues: GameAudio (ref), u167 (ref)
                GameAudio.Play("Click");
                u167(false);
            end;
        end;

        local v313 = 0;

        for _, v in ipairs(u133) do
            local v314;

            if v.starred == true or v.eligible ~= true then
                v314 = false;
            else
                v314 = v.hasRewards ~= true or v.claimed == true;
            end;

            if v314 then
                v314 = v.read == true and true or v.claimed == true;
            end;

            if v314 then
                v313 = v313 + 1;
            end;
        end;

        local v315 = 0;

        for _, v in ipairs(u133) do
            local v316;

            if v.eligible == true and (v.hasRewards == true and v.claimed ~= true) then
                v316 = v.isKeepsakeOnly ~= true;
            else
                v316 = false;
            end;

            if v316 then
                v315 = v315 + 1;
            end;
        end;

        u109.Visible = v303;

        if u129 or (u127 or v313 <= 0) then
            local v317 = u109;
            v317.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            v317.Active = false;
            local CaptionShadow8 = v317:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = true;
            end;
        else
            local v318 = u109;
            v318.ImageColor3 = InventoryChrome.ButtonTint(Secondary2);
            v318.Active = true;
            local CaptionShadow8 = v318:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = true;
            end;
        end;

        if u129 and u130 == "claimAll" then
            u112.Text = "Claiming...";
            local v319 = u111;
            v319.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            v319.Active = false;
            local CaptionShadow8 = v319:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = true;
            end;
        elseif u129 or (u127 or v315 <= 0) then
            u112.Text = "Claim All";
            local v320 = u111;
            v320.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            v320.Active = false;
            local CaptionShadow8 = v320:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = true;
            end;
        else
            u112.Text = string.format("Claim All (%d)", v315);
            local v321 = u111;
            v321.ImageColor3 = InventoryChrome.ButtonTint(Color3_fromRGB_ret22);
            v321.Active = true;
            local CaptionShadow8 = v321:FindFirstChild("CaptionShadow");

            if CaptionShadow8 and CaptionShadow8:IsA("TextLabel") then
                CaptionShadow8.Visible = false;
            end;
        end;

        if u145 == "" then
            Frame31.Visible = false;
            Frame22.Visible = false;
            TextLabel18.Visible = u123 ~= "phonePortrait";

            if v315 > 0 then
                TextLabel18.Text = string.format("%d %s with unclaimed rewards", v315, v315 == 1 and "letter" or "letters");
                TextLabel18.TextColor3 = Color3_fromRGB_ret7;
            elseif v303 then
                TextLabel18.Text = "All caught up";
                TextLabel18.TextColor3 = Color3_fromRGB_ret3;
            else
                TextLabel18.Text = "Keepsakes never expire";
                TextLabel18.TextColor3 = Color3_fromRGB_ret7;
            end;
        else
            Frame31.Visible = u123 ~= "phonePortrait";
            TextLabel18.Visible = false;
            TextLabel17.Text = u145;
            local v322;

            if u146 then
                v322 = Color3_fromRGB_ret26;
            else
                v322 = Color3_fromRGB_ret2;
            end;

            TextLabel17.TextColor3 = v322;
            Frame22.Visible = u123 == "phonePortrait";
            TextLabel12.Text = u145;
            local v323;

            if u146 then
                v323 = Color3_fromRGB_ret26;
            else
                v323 = Color3_fromRGB_ret2;
            end;

            TextLabel12.TextColor3 = v323;
        end;

        u164(false);
    end;

    u165 = function() -- Line: 2394
        -- upvalues: u123 (ref), Frame25 (copy), u104 (copy), u149 (ref), TextLabel13 (copy), u102 (copy)
        local v324 = u123 == "phonePortrait";
        local v325 = math.floor(((v324 and 56 or 52) - 44) / 2) + 2;

        if v324 then
            if Frame25.Visible and u104.Visible then
                Frame25.Position = UDim2.fromOffset(0, v325);
                Frame25.Size = UDim2.fromOffset(u149 - 112 - 8, 44);
                u104.Position = UDim2.fromOffset(u149 - 112, v325);
                u104.Size = UDim2.fromOffset(112, 44);
                TextLabel13.Visible = false;

                return;
            end;

            if Frame25.Visible then
                Frame25.Position = UDim2.fromOffset(0, v325);
                Frame25.Size = UDim2.fromOffset(u149, 44);
                TextLabel13.Visible = false;

                return;
            end;

            if u102.Visible then
                u102.Position = UDim2.fromOffset(0, v325);
                u102.Size = UDim2.fromOffset(u149, 44);
                TextLabel13.Visible = false;

                return;
            end;

            if u104.Visible then
                u104.Position = UDim2.fromOffset(0, v325);
                u104.Size = UDim2.fromOffset(u149, 44);
                TextLabel13.Visible = false;

                return;
            end;

            TextLabel13.Visible = true;
            TextLabel13.Position = UDim2.fromOffset(0, v325);
            TextLabel13.Size = UDim2.fromOffset(u149, 44);
            TextLabel13.TextXAlignment = Enum.TextXAlignment.Center;

            return;
        end;

        local v326 = u123 == "phoneLandscape" and 124 or 164;
        local v327 = u123 == "phoneLandscape" and 88 or 104;
        local v328 = 0;

        if u102.Visible then
            u102.Position = UDim2.fromOffset(u149 - v326, v325);
            u102.Size = UDim2.fromOffset(v326, 44);
            v328 = v326 + 10;
        elseif Frame25.Visible and u104.Visible then
            u104.Position = UDim2.fromOffset(u149 - v327, v325);
            u104.Size = UDim2.fromOffset(v327, 44);
            Frame25.Position = UDim2.fromOffset(u149 - v327 - 8 - 104, v325);
            Frame25.Size = UDim2.fromOffset(104, 44);
            v328 = v327 + 8 + 104 + 10;
        elseif Frame25.Visible then
            Frame25.Position = UDim2.fromOffset(u149 - 116, v325);
            Frame25.Size = UDim2.fromOffset(116, 44);
            v328 = 126;
        elseif u104.Visible then
            u104.Position = UDim2.fromOffset(u149 - v327, v325);
            u104.Size = UDim2.fromOffset(v327, 44);
            v328 = v327 + 10;
        end;

        TextLabel13.Visible = true;
        TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel13.Position = UDim2.fromOffset(0, v325);
        TextLabel13.Size = UDim2.fromOffset(math.max(60, u149 - v328), 44);
    end;

    u164 = function(p329: boolean?) -- Line: 2455
        -- upvalues: DialogMotion (ref), ScreenGui (copy), u123 (ref), u124 (ref), u148 (ref), u150 (ref), u80 (copy), Frame (copy), Frame26 (copy), Frame2 (copy), Frame3 (copy), u82 (copy), u87 (copy), u84 (copy), TextLabel3 (copy), Frame4 (copy), u81 (copy), u96 (copy), u93 (copy), Frame5 (copy), TextLabel4 (copy), TextLabel (copy), TextLabel2 (copy), u89 (copy), u91 (copy), u90 (copy), u92 (copy), u145 (ref), Frame22 (copy), Frame30 (copy), Frame6 (copy), Frame7 (copy), Frame8 (copy), u149 (ref), ScrollingFrame2 (copy), u98 (copy), TextLabel5 (copy), TextLabel8 (copy), syncReaderHeadOffsets (copy), Frame23 (copy), u165 (ref), u109 (copy), u111 (copy), Frame31 (copy), TextLabel18 (copy), rebuildListRows (copy), u275 (ref)
        local v330, v331 = DialogMotion.Viewport(ScreenGui);
        local math_max_ret = math.max(220, v330.Y - v331);
        local v332 = v330.X < 620 and "phonePortrait" or (v330.Y < 460 and "phoneLandscape" or ((v330.X < 960 or v330.Y < 520) and "tablet" or "desktop"));
        local v333 = v332 ~= u123;
        u123 = v332;

        if u123 ~= "phonePortrait" then
            u124 = "list";
        end;

        local v334, v335, v336, v337, v338, v339, v340, v341, v342, v343;

        if u123 == "desktop" then
            v334 = math.min(920, v330.X - 48);
            v335 = math.min(600, math_max_ret - 32);
            v336 = 52;
            v337 = 18;
            v338 = 14;
            v339 = 64;
            v340 = 12;
            v341 = 10;
            v342 = 52;
            v343 = 66;
        elseif u123 == "tablet" then
            v334 = math.min(820, v330.X - 24);
            v335 = math.min(548, math_max_ret - 24);
            v336 = 48;
            v337 = 14;
            v338 = 12;
            v339 = 58;
            v340 = 10;
            v341 = 8;
            v342 = 48;
            v343 = 62;
        elseif u123 == "phoneLandscape" then
            v334 = math.min(768, v330.X - 16);
            v335 = math.min(344, math_max_ret - 8);
            v336 = 44;
            v337 = 8;
            v338 = 6;
            v339 = 52;
            v340 = 8;
            v341 = 6;
            v342 = 44;
            v343 = 54;
        else
            v334 = math.max(280, v330.X - 16);
            v335 = math.min(680, math_max_ret - 16);
            v336 = 44;
            v337 = 10;
            v338 = 10;
            v339 = 68;
            v340 = 0;
            v341 = 6;
            v342 = 48;
            v343 = 68;
        end;

        local math_round_ret = math.round(v334);
        local math_max_ret2 = math.max(280, math_round_ret);
        local math_round_ret2 = math.round(v335);
        local math_max_ret3 = math.max(240, math_round_ret2);
        u148 = v339;
        u150 = v343;

        if not DialogMotion.IsAnimating(u80) then
            u80.Size = UDim2.fromOffset(math_max_ret2, math_max_ret3);
            local math_max_ret4 = math.max(v331 + 4 + math_max_ret3 / 2, v330.Y / 2);
            u80.Position = UDim2.fromOffset(math.round(v330.X / 2), (math.round(math_max_ret4)));
        end;

        local math_max_ret4 = math.max(220, math_max_ret2 - 8 - 11 - v337 * 2);
        local math_max_ret5 = math.max(180, math_max_ret3 - 8 - 11 - v338 * 2);
        Frame.Position = UDim2.fromOffset(v337 + 8, v338 + 8);
        Frame.Size = UDim2.fromOffset(math_max_ret4, math_max_ret5);
        local v344 = u123 == "phonePortrait";
        local v345;

        if v344 then
            if u124 == "detail" then
                v345 = not Frame26.Visible;
            else
                v345 = false;
            end;
        else
            v345 = v344;
        end;

        Frame2.Visible = not v345;
        Frame3.Visible = v345;
        local v346;

        if u123 == "tablet" then
            v346 = math_max_ret4 < 640;
        else
            v346 = false;
        end;

        local v347 = u123 == "desktop" and 108 or (u123 == "tablet" and not v346 and 96 or 44);
        local v348;

        if u123 == "desktop" then
            v348 = true;
        elseif u123 == "tablet" then
            v348 = not v346;
        else
            v348 = false;
        end;

        if v345 then
            Frame3.Position = UDim2.fromOffset(0, 0);
            Frame3.Size = UDim2.fromOffset(math_max_ret4, 44);
            u82.Position = UDim2.fromOffset(0, 0);
            u82.Size = UDim2.fromOffset(88, 44);
            u87.Position = UDim2.fromOffset(math_max_ret4 - 44, 0);
            u87.Size = UDim2.fromOffset(44, 44);
            u84.Position = UDim2.fromOffset(math_max_ret4 - 44 - 6 - 44, 0);
            u84.Size = UDim2.fromOffset(44, 44);
            TextLabel3.Position = UDim2.fromOffset(92, 0);
            TextLabel3.Size = UDim2.fromOffset(math.max(40, math_max_ret4 - 92 - 98), 44);
            Frame4.Visible = false;
        else
            Frame2.Position = UDim2.fromOffset(0, 0);
            Frame2.Size = UDim2.fromOffset(math_max_ret4, v336);
            local v349 = u123 == "phoneLandscape" and 24 or 28;
            u81.Size = UDim2.fromOffset(v349, v349);
            u81.Position = UDim2.fromOffset(0, (math.floor((v336 - v349) / 2)));
            u96.Size = UDim2.fromOffset(44, 44);
            u96.Position = UDim2.fromOffset(math_max_ret4 - 44, (math.floor((v336 - 44) / 2)));
            u93.Size = UDim2.fromOffset(v347, 44);
            u93.Position = UDim2.fromOffset(math_max_ret4 - 44 - 8 - v347, (math.floor((v336 - 44) / 2)));

            if v348 then
                Frame5.Size = UDim2.fromOffset(22, 22);
                Frame5.Position = UDim2.fromOffset(9, 10);
                TextLabel4.Visible = true;
                TextLabel4.TextSize = u123 == "desktop" and 14 or 13;
                TextLabel4.Position = UDim2.fromOffset(35, -1);
                TextLabel4.Size = UDim2.fromOffset(v347 - 40, 44);
            else
                Frame5.Size = UDim2.fromOffset(26, 26);
                Frame5.Position = UDim2.fromOffset(8, 8);
                TextLabel4.Visible = false;
            end;

            local v350 = v347 + 52 + 8;

            if v344 then
                local math_max_ret6 = math.max(120, math_max_ret4 - v350);
                local v351 = math_max_ret6 < 200;
                TextLabel.Text = v351 and "Mail" or "Firefly Mail";
                TextLabel.TextSize = v351 and 17 or 18;
                local v352 = v351 and 52 or 112;
                TextLabel.Position = UDim2.fromOffset(v349 + 6, 0);
                TextLabel.Size = UDim2.fromOffset(v352, v336);
                local v353 = v349 + 6 + v352 + 6;
                TextLabel2.TextSize = 12;
                TextLabel2.Position = UDim2.fromOffset(v353, 1);
                TextLabel2.Size = UDim2.fromOffset(math.max(36, math_max_ret6 - v353), v336);
                Frame4.Visible = true;
                Frame4.Position = UDim2.fromOffset(0, v336 + v341);
                Frame4.Size = UDim2.fromOffset(math_max_ret4, 44);
                local math_floor_ret = math.floor((math_max_ret4 - 8) / 2);
                u89.Position = UDim2.fromOffset(0, 0);
                u89.Size = UDim2.fromOffset(math_floor_ret, 44);
                u91.Position = UDim2.fromOffset(math_floor_ret + 8, 0);
                u91.Size = UDim2.fromOffset(math_max_ret4 - math_floor_ret - 8, 44);
                u90.TextSize = 14;
                u92.TextSize = 14;
            else
                local v354 = u123 == "phoneLandscape" and true or v346;
                TextLabel.Text = v354 and "Mail" or "Firefly Mail";
                TextLabel.TextSize = v354 and 16 or (u123 == "tablet" and 18 or 20);
                local v355 = v354 and 44 or (u123 == "tablet" and 112 or 128);
                TextLabel.Position = UDim2.fromOffset(v349 + 6, 0);
                TextLabel.Size = UDim2.fromOffset(v355, v336);
                local v356 = v349 + 6 + v355 + 4;
                TextLabel2.TextSize = v354 and 12 or 13;
                TextLabel2.Position = UDim2.fromOffset(v356, 1);
                TextLabel2.Size = UDim2.fromOffset(54, v336);
                local v357 = v356 + 54 + 6;
                local math_max_ret6 = math.max(168, math_max_ret4 - v350 - v357);
                local math_floor_ret = math.floor((math_max_ret6 - 8) / 2);
                local math_min_ret = math.min(u123 == "desktop" and 138 or 124, math_floor_ret);
                local v358 = math_min_ret * 2 + 8;
                local math_floor_ret2 = math.floor((math_max_ret6 - v358) / 2);
                local v359 = v357 + math.max(0, math_floor_ret2);
                Frame4.Visible = true;
                Frame4.Position = UDim2.fromOffset(v359, (math.floor((v336 - 44) / 2)));
                Frame4.Size = UDim2.fromOffset(v358, 44);
                u89.Position = UDim2.fromOffset(0, 0);
                u89.Size = UDim2.fromOffset(math_min_ret, 44);
                u91.Position = UDim2.fromOffset(math_min_ret + 8, 0);
                u91.Size = UDim2.fromOffset(math_min_ret, 44);
                local v360 = math_min_ret < 108 and 12 or (math_min_ret < 122 and 13 or 14);
                u90.TextSize = v360;
                u92.TextSize = v360;
            end;
        end;

        local v361;

        if v345 then
            v361 = v341 + 44;
        elseif v344 then
            v361 = v336 + v341 + 44 + v341;
        else
            v361 = v336 + v341;
        end;

        local v362;

        if v344 then
            v362 = u145 ~= "";
        else
            v362 = v344;
        end;

        Frame22.Visible = v362;
        local v363 = v362 and 36 or 0;
        local v364 = not v345;
        Frame30.Visible = v364;
        local math_max_ret6 = math.max(120, math_max_ret5 - v361 - ((not v364 and 0 or v342 + v341) + (not v362 and 0 or v363 + v341)));

        if v362 then
            local v365;

            if v364 then
                v365 = math_max_ret5 - v342 - v341 - v363;
            else
                v365 = math_max_ret5 - v363;
            end;

            Frame22.Position = UDim2.fromOffset(0, v365);
            Frame22.Size = UDim2.fromOffset(math_max_ret4, v363);
        end;

        Frame6.Position = UDim2.fromOffset(0, v361);
        Frame6.Size = UDim2.fromOffset(math_max_ret4, math_max_ret6);
        local v366;

        if v344 then
            Frame7.Position = UDim2.fromOffset(0, 0);
            Frame7.Size = UDim2.fromOffset(math_max_ret4, math_max_ret6);
            Frame8.Position = UDim2.fromOffset(0, 0);
            Frame8.Size = UDim2.fromOffset(math_max_ret4, math_max_ret6);
            v366 = math_max_ret4;
        else
            local v367;

            if u123 == "desktop" then
                local math_floor_ret = math.floor(math_max_ret4 * 0.35);
                v367 = math.clamp(math_floor_ret, 250, 300);
            elseif u123 == "tablet" then
                local math_floor_ret = math.floor(math_max_ret4 * 0.33);
                v367 = math.clamp(math_floor_ret, 216, 256);
            else
                local math_floor_ret = math.floor(math_max_ret4 * 0.33);
                v367 = math.clamp(math_floor_ret, 204, 242);
            end;

            v366 = math.max(240, math_max_ret4 - v367 - v340);
            Frame7.Position = UDim2.fromOffset(0, 0);
            Frame7.Size = UDim2.fromOffset(v367, math_max_ret6);
            Frame8.Position = UDim2.fromOffset(v367 + v340, 0);
            Frame8.Size = UDim2.fromOffset(v366, math_max_ret6);
        end;

        if not Frame26.Visible then
            Frame7.Visible = not v344 or u124 == "list";
            Frame8.Visible = not v344 or u124 == "detail";
        end;

        local v368 = u123 == "phoneLandscape" and 8 or 12;
        local v369 = v344 and 56 or 52;
        local math_max_ret7 = math.max(60, math_max_ret6 - v368 - v369 - 4);
        u149 = math.max(180, v366 - v368 * 2);
        ScrollingFrame2.Position = UDim2.fromOffset(v368, v368);
        ScrollingFrame2.Size = UDim2.fromOffset(u149, math_max_ret7);
        u98.Visible = not v345;
        TextLabel5.TextSize = u123 == "phoneLandscape" and 15 or (v344 and 17 or 18);
        TextLabel8.TextSize = u123 == "phoneLandscape" and 13 or 14;
        syncReaderHeadOffsets();
        Frame23.Position = UDim2.fromOffset(v368, math_max_ret6 - v369 - 4);
        Frame23.Size = UDim2.fromOffset(u149, v369);
        u165();

        if v364 then
            Frame30.Position = UDim2.fromOffset(0, math_max_ret5 - v342);
            Frame30.Size = UDim2.fromOffset(math_max_ret4, v342);
            local math_floor_ret = math.floor((v342 - 44) / 2);

            if v344 then
                if u109.Visible then
                    local math_floor_ret2 = math.floor((math_max_ret4 - 8) * 0.44);
                    u109.Position = UDim2.fromOffset(0, math_floor_ret);
                    u109.Size = UDim2.fromOffset(math_floor_ret2, 44);
                    u111.Position = UDim2.fromOffset(math_floor_ret2 + 8, math_floor_ret);
                    u111.Size = UDim2.fromOffset(math_max_ret4 - math_floor_ret2 - 8, 44);
                else
                    u111.Position = UDim2.fromOffset(0, math_floor_ret);
                    u111.Size = UDim2.fromOffset(math_max_ret4, 44);
                end;
            else
                local v370 = u123 == "phoneLandscape" and 120 or 138;
                local v371 = u123 == "phoneLandscape" and 136 or 166;
                u109.Position = UDim2.fromOffset(0, math_floor_ret);
                u109.Size = UDim2.fromOffset(v370, 44);
                u111.Position = UDim2.fromOffset(math_max_ret4 - v371, math_floor_ret);
                u111.Size = UDim2.fromOffset(v371, 44);
                local v372 = not u109.Visible and 0 or v370 + 10;
                local math_max_ret8 = math.max(60, math_max_ret4 - v372 - v371 - 10);
                Frame31.Position = UDim2.fromOffset(v372, math_floor_ret + 4);
                Frame31.Size = UDim2.fromOffset(math_max_ret8, 36);
                TextLabel18.Position = UDim2.fromOffset(v372, math_floor_ret);
                TextLabel18.Size = UDim2.fromOffset(math_max_ret8, 44);
            end;
        end;

        if (p329 or v333) and not Frame26.Visible then
            rebuildListRows();
            u275();
        end;
    end;

    u167 = function(u373: boolean?, u374: boolean?) -- Line: 2757
        -- upvalues: u132 (ref), u127 (ref), u128 (ref), u166 (ref), invokeServerWithTimeout (copy), u118 (ref), u119 (ref), u133 (ref), u134 (ref), u135 (ref), u136 (ref), u137 (ref), MAX_INBOX_DISPLAY (ref), FireflyMailConfig (ref), u138 (ref), MAX_KEEPSAKES (ref), u140 (ref), u122 (ref), u139 (ref), u123 (ref), u124 (ref), findSelectedEntry (copy), markReadIfNeeded (copy), UserInputService (ref), u126 (ref), u142 (copy), ScreenGui (copy), GuiService (ref), Frame29 (copy), u107 (copy), u96 (copy), u167 (ref), u145 (ref), u146 (ref)
        u132 = u132 + 1;
        local u375 = u132;

        if not u373 then
            u127 = true;
            u128 = nil;
            u166();
        end;

        task.spawn(function() -- Line: 2766
            -- upvalues: invokeServerWithTimeout (ref), u118 (ref), u119 (ref), u132 (ref), u375 (copy), u127 (ref), u128 (ref), u133 (ref), u134 (ref), u135 (ref), u136 (ref), u137 (ref), MAX_INBOX_DISPLAY (ref), FireflyMailConfig (ref), u138 (ref), MAX_KEEPSAKES (ref), u140 (ref), u122 (ref), u139 (ref), u123 (ref), u124 (ref), findSelectedEntry (ref), markReadIfNeeded (ref), u166 (ref), UserInputService (ref), u126 (ref), u142 (ref), ScreenGui (ref), GuiService (ref), Frame29 (ref), u107 (ref), u96 (ref), u373 (copy), u374 (copy), u167 (ref), u145 (ref), u146 (ref)
            local v376, v377 = invokeServerWithTimeout("List", nil, 6);

            if not (u118 and (not u119 and u132 == u375)) then
                return;
            end;

            u127 = false;

            if v376 and (typeof(v377) == "table" and v377.ok == true) then
                u128 = nil;
                local v378 = typeof(v377.inbox) ~= "table" and {} or v377.inbox;
                local v379 = typeof(v377.keepsakes) ~= "table" and {} or v377.keepsakes;
                local table_clone_ret = table.clone(v378);
                local u380 = false;
                table.sort(table_clone_ret, function(p381, p382) -- Line: 356
                    -- upvalues: u380 (copy)
                    if not u380 then
                        local v383;

                        if p381.eligible == true and (p381.hasRewards == true and p381.claimed ~= true) then
                            v383 = p381.isKeepsakeOnly ~= true;
                        else
                            v383 = false;
                        end;

                        local v384 = v383 and 1 or (p381.eligible == true and (p381.read ~= true and p381.isKeepsakeOnly ~= true) and 2 or (p381.eligible == true and 4 or 3));
                        local v385;

                        if p382.eligible == true and (p382.hasRewards == true and p382.claimed ~= true) then
                            v385 = p382.isKeepsakeOnly ~= true;
                        else
                            v385 = false;
                        end;

                        local v386 = v385 and 1 or (p382.eligible == true and (p382.read ~= true and p382.isKeepsakeOnly ~= true) and 2 or (p382.eligible == true and 4 or 3));

                        if v384 ~= v386 then
                            return v384 < v386;
                        end;

                        if v384 == 3 then
                            local v387 = (not p381.expiresAt or p381.expiresAt <= 0) and (1 / 0) or p381.expiresAt;
                            local v388 = (not p382.expiresAt or p382.expiresAt <= 0) and (1 / 0) or p382.expiresAt;

                            if v387 ~= v388 then
                                return v387 < v388;
                            end;
                        end;
                    end;

                    local v389 = p381.createdAt or 0;
                    local v390 = p382.createdAt or 0;

                    if v389 == v390 then
                        return (p381.id or "") < (p382.id or "");
                    end;

                    return v390 < v389;
                end);
                u133 = table_clone_ret;
                local table_clone_ret2 = table.clone(v379);
                local u391 = true;
                table.sort(table_clone_ret2, function(p392, p393) -- Line: 356
                    -- upvalues: u391 (copy)
                    if not u391 then
                        local v394;

                        if p392.eligible == true and (p392.hasRewards == true and p392.claimed ~= true) then
                            v394 = p392.isKeepsakeOnly ~= true;
                        else
                            v394 = false;
                        end;

                        local v395 = v394 and 1 or (p392.eligible == true and (p392.read ~= true and p392.isKeepsakeOnly ~= true) and 2 or (p392.eligible == true and 4 or 3));
                        local v396;

                        if p393.eligible == true and (p393.hasRewards == true and p393.claimed ~= true) then
                            v396 = p393.isKeepsakeOnly ~= true;
                        else
                            v396 = false;
                        end;

                        local v397 = v396 and 1 or (p393.eligible == true and (p393.read ~= true and p393.isKeepsakeOnly ~= true) and 2 or (p393.eligible == true and 4 or 3));

                        if v395 ~= v397 then
                            return v395 < v397;
                        end;

                        if v395 == 3 then
                            local v398 = (not p392.expiresAt or p392.expiresAt <= 0) and (1 / 0) or p392.expiresAt;
                            local v399 = (not p393.expiresAt or p393.expiresAt <= 0) and (1 / 0) or p393.expiresAt;

                            if v398 ~= v399 then
                                return v398 < v399;
                            end;
                        end;
                    end;

                    local v400 = p392.createdAt or 0;
                    local v401 = p393.createdAt or 0;

                    if v400 == v401 then
                        return (p392.id or "") < (p393.id or "");
                    end;

                    return v401 < v400;
                end);
                u134 = table_clone_ret2;
                local v402;

                if typeof(v377.unread) == "number" then
                    local math_floor_ret = math.floor(v377.unread);
                    v402 = math.max(0, math_floor_ret);
                else
                    v402 = 0;
                end;

                u135 = v402;
                local v403;

                if typeof(v377.unclaimed) == "number" then
                    local math_floor_ret = math.floor(v377.unclaimed);
                    v403 = math.max(0, math_floor_ret);
                else
                    v403 = 0;
                end;

                u136 = v403;
                local v404;

                if typeof(v377.capacity) == "number" then
                    local math_floor_ret = math.floor(v377.capacity);
                    v404 = math.max(0, math_floor_ret);
                else
                    v404 = #u133;
                end;

                u137 = v404;
                local v405;

                if typeof(v377.maxCapacity) == "number" and v377.maxCapacity > 0 then
                    v405 = math.floor(v377.maxCapacity);
                else
                    v405 = FireflyMailConfig.MAX_INBOX_DISPLAY;
                end;

                MAX_INBOX_DISPLAY = v405;
                local v406;

                if typeof(v377.keepsakeCount) == "number" then
                    local math_floor_ret = math.floor(v377.keepsakeCount);
                    v406 = math.max(0, math_floor_ret);
                else
                    v406 = #u134;
                end;

                u138 = v406;
                local v407;

                if typeof(v377.keepsakeMax) == "number" and v377.keepsakeMax > 0 then
                    v407 = math.floor(v377.keepsakeMax);
                else
                    v407 = FireflyMailConfig.MAX_KEEPSAKES;
                end;

                MAX_KEEPSAKES = v407;

                if u140 then
                    local v408 = u140;
                    u140 = nil;
                    local v409 = false;

                    for _, v in ipairs(u133) do
                        if v.id == v408 then
                            u122 = "inbox";
                            u139 = v408;
                            v409 = true;
                            break;
                        end;
                    end;

                    if not v409 then
                        for _, v in ipairs(u134) do
                            if v.id == v408 then
                                u122 = "keepsakes";
                                u139 = v408;
                                break;
                            end;
                        end;
                    end;

                    if u123 == "phonePortrait" and u139 == v408 then
                        u124 = "detail";
                    end;
                end;

                local v410 = findSelectedEntry();

                if v410 and (u123 ~= "phonePortrait" or u124 == "detail") then
                    markReadIfNeeded(v410);
                end;

                u166();

                if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and not u126 then
                    if #u142 > 0 and (u123 ~= "phonePortrait" or u124 == "list") then
                        local button = u142[1].button;

                        if button and (button.Parent and (button:IsDescendantOf(ScreenGui) and button.Visible)) then
                            pcall(function() -- Line: 1243
                                -- upvalues: GuiService (ref), button (copy)
                                GuiService.SelectedObject = button;
                            end);
                        end;
                    elseif Frame29.Visible then
                        local u411 = u107;

                        if u411 and (u411.Parent and (u411:IsDescendantOf(ScreenGui) and u411.Visible)) then
                            pcall(function() -- Line: 1243
                                -- upvalues: GuiService (ref), u411 (copy)
                                GuiService.SelectedObject = u411;
                            end);
                        end;
                    else
                        local u412 = u96;

                        if u412 and (u412.Parent and (u412:IsDescendantOf(ScreenGui) and u412.Visible)) then
                            pcall(function() -- Line: 1243
                                -- upvalues: GuiService (ref), u412 (copy)
                                GuiService.SelectedObject = u412;
                            end);
                        end;
                    end;
                end;
            else
                local v413 = (typeof(v377) ~= "table" or (typeof(v377.error) ~= "string" or v377.error == "")) and "The server did not answer. Try again in a moment." or v377.error;

                if u373 == true and (#u133 > 0 or #u134 > 0) then
                    if u374 ~= true then
                        task.delay(0.55, function() -- Line: 2834
                            -- upvalues: u118 (ref), u119 (ref), u132 (ref), u375 (ref), u167 (ref)
                            if u118 and (not u119 and u132 == u375) then
                                u167(true, true);
                            end;
                        end);

                        return;
                    end;

                    if u145 == "" then
                        u145 = v413;
                        u146 = true;
                        u166();
                    end;
                else
                    u128 = v413;
                    u166();
                end;
            end;
        end);
    end;

    u168 = function(p414: boolean?) -- Line: 2854
        -- upvalues: u118 (ref), u119 (ref), u126 (ref), DialogMotion (ref), u113 (copy), TextButton2 (copy), u80 (copy), ScreenGui (copy), u120 (ref), u79 (copy), restoreSelection (copy), GameAudio (ref), TextButton (copy), ChatFill (copy)
        if not u118 or u119 then
            return;
        end;

        if u126 then
            u126 = false;
            DialogMotion.Close(u113, {
                shade = TextButton2
            }, function() -- Line: 1348
                -- upvalues: u126 (ref), TextButton2 (ref)
                if not u126 then
                    TextButton2.Visible = false;
                end;
            end);
        end;

        if p414 ~= true then
            u119 = true;
            GameAudio.Play("DialogClose");
            DialogMotion.Close(u80, {
                shade = TextButton,
                fill = ChatFill
            }, function() -- Line: 2871, Name: done
                -- upvalues: u119 (ref), u118 (ref), ScreenGui (ref), u120 (ref), u79 (ref), restoreSelection (ref)
                if not u119 then
                    return;
                end;

                u119 = false;
                u118 = false;
                ScreenGui.Enabled = false;

                if u120 and u79:GetAttribute("DialogVisible") ~= true then
                    u79:SetAttribute("DialogOpen", nil);
                end;

                u120 = false;
                restoreSelection();
            end);

            return;
        end;

        DialogMotion.Stop(u80);
        u119 = false;
        u118 = false;
        ScreenGui.Enabled = false;

        if u120 and u79:GetAttribute("DialogVisible") ~= true then
            u79:SetAttribute("DialogOpen", nil);
        end;

        u120 = false;
        restoreSelection();
    end;

    local function openModal(p415: string?) -- Line: 2885
        -- upvalues: isInPocketWorld (ref), u79 (copy), GameAudio (ref), u140 (ref), u118 (ref), u119 (ref), u167 (ref), u121 (ref), GuiService (ref), u129 (ref), u130 (ref), u126 (ref), TextButton2 (copy), u122 (ref), u124 (ref), u145 (ref), u146 (ref), u144 (copy), ScreenGui (copy), TextButton (copy), u120 (ref), u164 (ref), DialogMotion (ref), u80 (copy), ChatFill (copy)
        if isInPocketWorld(u79) then
            GameAudio.Play("UiBlocked");

            return;
        end;

        if p415 and p415 ~= "" then
            u140 = p415;
        end;

        if u118 and not u119 then
            u167(true);

            return;
        end;

        u121 = GuiService.SelectedObject;
        u118 = true;
        u119 = false;
        u129 = false;
        u130 = nil;
        u126 = false;
        TextButton2.Visible = false;
        u122 = "inbox";
        u124 = "list";
        u145 = "";
        u146 = false;
        table.clear(u144);
        ScreenGui.Enabled = true;
        TextButton.BackgroundTransparency = 0.45;

        if u79:GetAttribute("DialogOpen") ~= true then
            u120 = true;
            u79:SetAttribute("DialogOpen", true);
        end;

        u164(false);
        GameAudio.Play("DialogOpen");
        u167(false);
        DialogMotion.Open(u80, {
            shadeAlpha = 0.45,
            shade = TextButton,
            fill = ChatFill,

            onDone = function() -- Line: 2923, Name: onDone
                -- upvalues: u118 (ref), u119 (ref), u164 (ref)
                if u118 and not u119 then
                    u164(false);
                end;
            end
        });
    end;

    local function switchTab(p416: string) -- Line: 2934
        -- upvalues: u122 (ref), u126 (ref), GameAudio (ref), u139 (ref), u124 (ref), u145 (ref), u146 (ref), ScrollingFrame (copy), ScrollingFrame2 (copy), findSelectedEntry (copy), u123 (ref), markReadIfNeeded (copy), u166 (ref)
        if u122 == p416 or u126 then
            return;
        end;

        GameAudio.Play("TabSwitch");
        u122 = p416;
        u139 = nil;
        u124 = "list";
        u145 = "";
        u146 = false;
        ScrollingFrame.CanvasPosition = Vector2.zero;
        ScrollingFrame2.CanvasPosition = Vector2.zero;
        local v417 = findSelectedEntry();

        if v417 and u123 ~= "phonePortrait" then
            markReadIfNeeded(v417);
        end;

        u166();
    end;

    u89.Activated:Connect(function() -- Line: 2950
        -- upvalues: switchTab (copy)
        switchTab("inbox");
    end);
    u91.Activated:Connect(function() -- Line: 2951
        -- upvalues: switchTab (copy)
        switchTab("keepsakes");
    end);
    u93.Activated:Connect(openRedeemShortcut);
    u96.Activated:Connect(function() -- Line: 2953
        -- upvalues: u168 (ref)
        u168(false);
    end);
    u87.Activated:Connect(function() -- Line: 2954
        -- upvalues: u168 (ref)
        u168(false);
    end);
    u82.Activated:Connect(function() -- Line: 2955
        -- upvalues: GameAudio (ref), setPortraitView (copy)
        GameAudio.Play("Click");
        setPortraitView("list", true);
    end);
    u98.Activated:Connect(doToggleStar);
    u84.Activated:Connect(doToggleStar);
    u102.Activated:Connect(doClaimSelected);
    u104.Activated:Connect(doDeleteSelected);
    u109.Activated:Connect(openConfirmModal);
    u111.Activated:Connect(doClaimAll);
    u107.Activated:Connect(function() -- Line: 2965
        -- upvalues: u147 (ref)
        if u147 then
            u147();
        end;
    end);
    u114.Activated:Connect(function() -- Line: 2970
        -- upvalues: GameAudio (ref), closeConfirmModal (copy)
        GameAudio.Play("Click");
        closeConfirmModal(true);
    end);
    u116.Activated:Connect(doDeleteReadConfirmed);
    TextButton2.Activated:Connect(function() -- Line: 2975
        -- upvalues: GameAudio (ref), closeConfirmModal (copy)
        GameAudio.Play("Click");
        closeConfirmModal(true);
    end);
    TextButton.Activated:Connect(function() -- Line: 2979
        -- upvalues: u126 (ref), closeConfirmModal (copy), u168 (ref)
        if u126 then
            closeConfirmModal(true);

            return;
        end;

        u168(false);
    end);

    local function wireHover(u418: userdata, u419, u420) -- Line: 2988
        u418.MouseEnter:Connect(function() -- Line: 2989
            -- upvalues: u418 (copy), u419 (copy), u420 (copy)
            if u418.Active and u418.ImageColor3 == u419 then
                u418.ImageColor3 = u420;
            end;
        end);
        u418.MouseLeave:Connect(function() -- Line: 2994
            -- upvalues: u418 (copy), u420 (copy), u419 (copy)
            if u418.Active and u418.ImageColor3 == u420 then
                u418.ImageColor3 = u419;
            end;
        end);
    end;

    wireHover(u93, Secondary2, Hover);
    wireHover(u96, Secondary2, Hover);
    wireHover(u87, Secondary2, Hover);
    wireHover(u82, Secondary2, Hover);
    wireHover(u104, Secondary2, Hover);
    wireHover(u109, Secondary2, Hover);
    wireHover(u114, Secondary2, Hover);
    wireHover(u116, Danger, Color3_fromRGB_ret25);
    local u421 = {};
    table.insert(u421, UserInputService.InputBegan:Connect(function(p422, p423) -- Line: 3011
        -- upvalues: u118 (ref), u119 (ref), u126 (ref), GameAudio (ref), closeConfirmModal (copy), u123 (ref), u124 (ref), setPortraitView (copy), u168 (ref), GuiService (ref), u116 (copy), doDeleteReadConfirmed (copy), UserInputService (ref), switchTab (copy), u122 (ref), u134 (ref), u133 (ref), findSelectedEntry (copy), u139 (ref), u145 (ref), u146 (ref), markReadIfNeeded (copy), u142 (copy), styleRow (copy), revealRow (copy), ScrollingFrame2 (copy), u275 (ref), doClaimSelected (copy)
        if not u118 or u119 then
            return;
        end;

        local KeyCode = p422.KeyCode;

        if KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
            if u126 then
                GameAudio.Play("Click");
                closeConfirmModal(true);

                return;
            end;

            if u123 ~= "phonePortrait" or u124 ~= "detail" then
                u168(false);

                return;
            end;

            GameAudio.Play("Click");
            setPortraitView("list", true);

            return;
        end;

        if u126 then
            if (KeyCode == Enum.KeyCode.Return or KeyCode == Enum.KeyCode.KeypadEnter) and GuiService.SelectedObject == u116 then
                doDeleteReadConfirmed();
            end;

            return;
        end;

        if UserInputService:GetFocusedTextBox() then
            return;
        end;

        if KeyCode == Enum.KeyCode.ButtonL1 or (KeyCode == Enum.KeyCode.ButtonR1 or KeyCode == Enum.KeyCode.Tab and not p423) then
            switchTab(u122 == "inbox" and "keepsakes" or "inbox");

            return;
        end;

        if p423 then
            return;
        end;

        if KeyCode ~= Enum.KeyCode.Up and KeyCode ~= Enum.KeyCode.Down then
            local v424 = (KeyCode == Enum.KeyCode.Return or KeyCode == Enum.KeyCode.KeypadEnter) and (GuiService.SelectedObject == nil and findSelectedEntry());

            if v424 then
                local v425;

                if v424.eligible == true and (v424.hasRewards == true and v424.claimed ~= true) then
                    v425 = v424.isKeepsakeOnly ~= true;
                else
                    v425 = false;
                end;

                if v425 then
                    doClaimSelected();
                end;
            end;

            return;
        end;

        if UserInputService.GamepadEnabled and GuiService.SelectedObject then
            return;
        end;

        local v426;

        if u122 == "keepsakes" then
            v426 = u134;
        else
            v426 = u133;
        end;

        if #v426 == 0 then
            return;
        end;

        local _, v427 = findSelectedEntry();
        local math_clamp_ret = math.clamp((v427 or 1) + (KeyCode == Enum.KeyCode.Down and 1 or -1), 1, #v426);
        local v428 = v426[math_clamp_ret];

        if v428 and v428.id ~= u139 then
            u139 = v428.id;
            u145 = "";
            u146 = false;
            markReadIfNeeded(v428);

            for _, v in ipairs(u142) do
                styleRow(v);
            end;

            if u142[math_clamp_ret] then
                revealRow(u142[math_clamp_ret].button);
            end;

            ScrollingFrame2.CanvasPosition = Vector2.zero;
            u275();
        end;
    end));
    local PropertyChangedSignal = ScreenGui:GetPropertyChangedSignal("AbsoluteSize");
    table.insert(u421, PropertyChangedSignal:Connect(function() -- Line: 3073
        -- upvalues: u118 (ref), u119 (ref), u164 (ref)
        if u118 and not u119 then
            u164(true);
        end;
    end));
    local PropertyChangedSignal2 = GuiService:GetPropertyChangedSignal("TopbarInset");
    table.insert(u421, PropertyChangedSignal2:Connect(function() -- Line: 3078
        -- upvalues: u118 (ref), u119 (ref), u164 (ref)
        if u118 and not u119 then
            u164(false);
        end;
    end));
    local AttributeChangedSignal = u79:GetAttributeChangedSignal("WorldMenuOpen");
    table.insert(u421, AttributeChangedSignal:Connect(function() -- Line: 3083
        -- upvalues: u118 (ref), u79 (copy), u168 (ref)
        if u118 and u79:GetAttribute("WorldMenuOpen") == true then
            u168(true);
        end;
    end));
    local AttributeChangedSignal2 = u79:GetAttributeChangedSignal("PetBattleCamera");
    table.insert(u421, AttributeChangedSignal2:Connect(function() -- Line: 3088
        -- upvalues: u118 (ref), u79 (copy), u168 (ref)
        if u118 and u79:GetAttribute("PetBattleCamera") == true then
            u168(true);
        end;
    end));
    table.insert(u421, u79.ChildAdded:Connect(function(p429) -- Line: 3093
        -- upvalues: u118 (ref), u168 (ref)
        if u118 and p429.Name == "DialogRequest" then
            u168(true);
        end;
    end));
    ScreenGui.Destroying:Once(function() -- Line: 3099
        -- upvalues: u421 (copy), u125 (ref), u76 (ref), u79 (copy), u75 (ref)
        for _, v in ipairs(u421) do
            v:Disconnect();
        end;

        if u125 then
            u125:Cancel();
            u125 = nil;
        end;

        if u76 == u79 then
            u75 = nil;
            u76 = nil;
        end;
    end);

    return {
        Open = openModal,
        Close = u168,

        IsOpen = function() -- Line: 3116, Name: IsOpen
            -- upvalues: u118 (ref), u119 (ref)
            return u118 and not u119;
        end,

        Refresh = function() -- Line: 3119, Name: Refresh
            -- upvalues: u118 (ref), u119 (ref), u167 (ref)
            if u118 and not u119 then
                u167(true);
            end;
        end
    };
end;

local function ensureMounted(p430: userdata) -- Line: 3130
    -- upvalues: u75 (ref), u76 (ref), build (copy)
    if u75 and u76 == p430 then
        return u75;
    end;

    local v431 = build(p430);
    u75 = v431;
    u76 = p430;

    return v431;
end;

function u1.Open(p432: userdata, p433: string?) -- Line: 3140
    -- upvalues: u75 (ref), u76 (ref), build (copy)
    if not p432 then
        return;
    end;

    local v434;

    if u75 and u76 == p432 then
        v434 = u75;
    else
        v434 = build(p432);
        u75 = v434;
        u76 = p432;
    end;

    v434.Open(p433);
end;

function u1.Close() -- Line: 3145
    -- upvalues: u75 (ref)
    if u75 then
        u75.Close(false);
    end;
end;

function u1.IsOpen() -- Line: 3151
    -- upvalues: u75 (ref)
    local v435;

    if u75 == nil then
        v435 = false;
    else
        v435 = u75.IsOpen();
    end;

    return v435;
end;

function u1.Refresh() -- Line: 3155
    -- upvalues: u75 (ref)
    if u75 then
        u75.Refresh();
    end;
end;

function u1.Toast(u436: userdata, u437: table) -- Line: 3162
    -- upvalues: u1 (copy), isInPocketWorld (copy), u78 (ref), u77 (ref), GuiService (copy), AssetImages (copy), Color3_fromRGB_ret32 (copy), ICON_CELL (copy), ItemIcon (copy), makeMailIcon (copy), FONT_SEMI (copy), Color3_fromRGB_ret4 (copy), FONT (copy), Color3_fromRGB_ret (copy), InventoryChrome (copy), Color3_fromRGB_ret6 (copy), GameAudio (copy), TweenService (copy)
    if not u436 or typeof(u437) ~= "table" then
        return;
    end;

    if u436:GetAttribute("DialogOpen") == true or (u436:GetAttribute("WorldMenuOpen") == true or (u436:GetAttribute("PetBattleCamera") == true or (u1.IsOpen() or isInPocketWorld(u436)))) then
        return;
    end;

    u78 = u78 + 1;
    local u438 = u78;

    if u77 and u77.Parent then
        u77:Destroy();
        u77 = nil;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "MailToast";
    ScreenGui.DisplayOrder = 45;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Parent = u436;
    u77 = ScreenGui;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local math_clamp_ret = math.clamp(((not workspace_CurrentCamera or workspace_CurrentCamera.ViewportSize.X <= 0) and 800 or workspace_CurrentCamera.ViewportSize.X) - 24, 260, 368);
    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
    local v439 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
    local math_round_ret = math.round(v439);
    local math_max_ret = math.max(0, math_round_ret);
    local math_max_ret2 = math.max(12, math_max_ret + 6);
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "ToastCard";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.AutoButtonColor = false;
    ImageButton.Selectable = false;
    ImageButton.Image = AssetImages.Get("gui_box.png");
    ImageButton.ImageRectSize = Vector2.new(30, 30);
    ImageButton.ScaleType = Enum.ScaleType.Slice;
    ImageButton.SliceCenter = Rect.new(8, 8, 21, 21);
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.AnchorPoint = Vector2.new(0.5, 0);
    ImageButton.Size = UDim2.fromOffset(math_clamp_ret, 76);
    ImageButton.Position = UDim2.new(0.5, 0, 0, not GuiService.ReducedMotionEnabled and -92 or math_max_ret2);
    ImageButton.ZIndex = 2;
    ImageButton.Parent = ScreenGui;
    local Frame = Instance.new("Frame");
    Frame.Name = "Fill";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ImageButton;
    Frame.BackgroundTransparency = 0.04;
    Frame.BackgroundColor3 = Color3_fromRGB_ret32;
    Frame.Position = UDim2.fromOffset(7, 8);
    Frame.Size = UDim2.new(1, -17, 1, -18);
    Frame.ZIndex = 2;
    local v440 = (typeof(u437.count) ~= "number" or u437.count <= 0) and 1 or math.floor(u437.count);
    local v441;

    if typeof(u437.iconCell) == "number" then
        local math_floor_ret = math.floor(u437.iconCell);
        v441 = math.clamp(math_floor_ret, 0, 5);
    elseif u437.hasRewards == true then
        v441 = ICON_CELL.GIFT;
    else
        v441 = ICON_CELL.UNREAD;
    end;

    local v442 = v441 == ICON_CELL.GIFT and true or u437.hasRewards == true;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "IconSlot";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = ImageButton;
    Frame2.Position = UDim2.fromOffset(14, 13);
    Frame2.Size = UDim2.fromOffset(48, 48);
    Frame2.ZIndex = 3;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = GuiService.ReducedMotionEnabled and 1 or 0.55;
    UIScale.Parent = Frame2;
    local v443 = v442 and 4 or 1;
    local v444 = ItemIcon.Sprite(Frame2, "gui_itembox.png", Vector2.new(v443 % 3, (math.floor(v443 / 3))) * 40, 40, UDim2.fromScale(1, 1));
    v444.Name = "Frame";
    v444.ZIndex = 3;
    local v445 = makeMailIcon(Frame2, "Envelope", v441, 32, 4);
    v445.AnchorPoint = Vector2.new(0.5, 0.5);
    v445.Position = UDim2.fromScale(0.5, 0.5);
    local v446 = (typeof(u437.sender) ~= "string" or u437.sender == "") and "Firefly Mail" or "Firefly Mail · " .. u437.sender;
    local v447;

    if typeof(u437.headline) == "string" and u437.headline ~= "" then
        v447 = u437.headline;
    elseif v440 > 1 then
        v447 = string.format("You have %d new letters", v440);
    else
        v447 = (typeof(u437.subject) ~= "string" or u437.subject == "") and "New Firefly Mail" or u437.subject;
    end;

    local v448;

    if typeof(u437.subline) == "string" and u437.subline ~= "" then
        v448 = u437.subline;
    else
        v448 = v442 and "Rewards waiting. Tap to open." or "Tap to read.";
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Eyebrow";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI;
    TextLabel.Text = v446;
    TextLabel.TextSize = 12;
    TextLabel.TextColor3 = Color3_fromRGB_ret4;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = ImageButton;
    TextLabel.Position = UDim2.fromOffset(72, 10);
    TextLabel.Size = UDim2.new(1, -84, 0, 16);
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Headline";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = v447;
    TextLabel2.TextSize = 16;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.ZIndex = 5;
    TextLabel2.Parent = ImageButton;
    InventoryChrome.Shadow(TextLabel2);
    TextLabel2.Position = UDim2.fromOffset(72, 26);
    TextLabel2.Size = UDim2.new(1, -84, 0, 22);
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Subline";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_SEMI;
    TextLabel3.Text = v448;
    TextLabel3.TextSize = 13;
    TextLabel3.TextColor3 = Color3_fromRGB_ret6;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel3.ZIndex = 4;
    TextLabel3.Parent = ImageButton;
    TextLabel3.Position = UDim2.fromOffset(72, 49);
    TextLabel3.Size = UDim2.new(1, -84, 0, 17);
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    GameAudio.Play("PrivateMsg");
    local u449 = false;

    local function dismiss(p450: boolean) -- Line: 3285
        -- upvalues: u449 (ref), u77 (ref), ScreenGui (copy), GuiService (ref), ImageButton (copy), TweenService (ref)
        if u449 then
            return;
        end;

        u449 = true;

        if u77 == ScreenGui then
            u77 = nil;
        end;

        if p450 or (GuiService.ReducedMotionEnabled or not ImageButton.Parent) then
            if ScreenGui.Parent then
                ScreenGui:Destroy();
            end;

            return;
        end;

        local v451 = TweenService:Create(ImageButton, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, 0, 0, -92)
        });
        v451.Completed:Once(function() -- Line: 3297
            -- upvalues: ScreenGui (ref)
            if ScreenGui.Parent then
                ScreenGui:Destroy();
            end;
        end);
        v451:Play();
    end;

    ImageButton.Activated:Connect(function() -- Line: 3306
        -- upvalues: GameAudio (ref), u437 (copy), u449 (ref), u77 (ref), ScreenGui (copy), u1 (ref), u436 (copy)
        GameAudio.Play("Click");
        local v452;

        if typeof(u437.mailId) == "string" and u437.mailId ~= "" then
            v452 = u437.mailId;
        else
            v452 = nil;
        end;

        if not u449 then
            u449 = true;

            if u77 == ScreenGui then
                u77 = nil;
            end;

            if ScreenGui.Parent then
                ScreenGui:Destroy();
            end;
        end;

        u1.Open(u436, v452);
    end);
    task.spawn(function() -- Line: 3313
        -- upvalues: GuiService (ref), TweenService (ref), ImageButton (copy), math_max_ret2 (copy), u449 (ref), u78 (ref), u438 (copy), ScreenGui (copy), UIScale (copy), dismiss (copy)
        if not GuiService.ReducedMotionEnabled then
            local v453 = TweenService:Create(ImageButton, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, 0, 0, math_max_ret2)
            });
            v453:Play();
            v453.Completed:Wait();

            if u449 or (u78 ~= u438 or not ScreenGui.Parent) then
                return;
            end;

            TweenService:Create(UIScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end;

        task.wait(4.5);

        if not (u449 or (u78 ~= u438 or not ScreenGui.Parent)) then
            dismiss(false);
        end;
    end);
end;

return u1;