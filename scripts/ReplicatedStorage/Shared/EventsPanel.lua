-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local HttpService = game:GetService("HttpService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local FishingCupRules = require(script_Parent.FishingCupRules);
local FishStorePanel = require(script_Parent.FishStorePanel);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PetSprites = require(script_Parent.PetSprites);
local PlayerPolicy = require(script_Parent.PlayerPolicy);
local RiftRankConfig = require(script_Parent.RiftRankConfig);
local RiftRankedView = require(script_Parent.RiftRankedView);
local RookiePathConfig = require(script_Parent.RookiePathConfig);
local SpecialPassConfig = require(script_Parent.SpecialPassConfig);
local WelcomeGift = require(script_Parent.WelcomeGift);
local WinterCalendar = require(script_Parent.WinterCalendar);
local WotwView = require(script_Parent.WotwView);
local TowerConfig = require(script_Parent.TowerConfig);
local v1 = {};
local u2 = { {
        key = "fishcup",
        kind = "fishing",
        name = "Fishing Tournament",
        icon = "zzz_y_rod_crown.png",
        color = { 255, 207, 90 }
    }, {
        key = "fishstore",
        kind = "fishing",
        name = "Fish Store",
        icon = "zzz_y_fish_token.png",
        color = { 93, 244, 214 }
    } };
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret3 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret4 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret5 = Color3.fromRGB(46, 138, 176);
local Color3_fromRGB_ret6 = Color3.fromRGB(56, 92, 108);
local Color3_fromRGB_ret7 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret8 = Color3.fromRGB(78, 150, 180);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 208, 110);
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 168, 156);
local Color3_fromRGB_ret11 = Color3.fromRGB(10, 44, 60);
local Color3_fromRGB_ret12 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret13 = Color3.fromRGB(40, 108, 136);
local Color3_fromRGB_ret14 = Color3.fromRGB(46, 32, 28);
local Color3_fromRGB_ret15 = Color3.fromRGB(255, 168, 72);
local Color3_fromRGB_ret16 = Color3.fromRGB(140, 52, 24);
local Color3_fromRGB_ret17 = Color3.fromRGB(64, 44, 34);
local Color3_fromRGB_ret18 = Color3.fromRGB(72, 54, 18);
local Color3_fromRGB_ret19 = Color3.fromRGB(24, 80, 106);
local Color3_fromRGB_ret20 = Color3.fromRGB(34, 114, 148);
local Color3_fromRGB_ret21 = Color3.fromRGB(44, 78, 94);
local Color3_fromRGB_ret22 = Color3.fromRGB(92, 166, 196);
local Color3_fromRGB_ret23 = Color3.fromRGB(10, 28, 38);
local Color3_fromRGB_ret24 = Color3.fromRGB(46, 108, 136);
local Color3_fromRGB_ret25 = Color3.fromRGB(28, 84, 70);
local Color3_fromRGB_ret26 = Color3.fromRGB(34, 64, 78);
local Color3_fromRGB_ret27 = Color3.fromRGB(20, 86, 60);
local Color3_fromRGB_ret28 = Color3.fromRGB(164, 244, 198);
local Color3_fromRGB_ret29 = Color3.fromRGB(10, 38, 52);
local Color3_fromRGB_ret30 = Color3.fromRGB(242, 192, 76);
local Color3_fromRGB_ret31 = Color3.fromRGB(164, 232, 86);
local Color3_fromRGB_ret32 = Color3.fromRGB(255, 216, 102);
local u3 = {
    d3_m1 = "Home Oven (Low heat): 0s Dough+Egg, 10s Bacon, 26s Milk, +1 Salt, punch at 60s (or cook in Pip\'s Diner).",
    d5_m1 = "Equip Spectral Goggles, drag Ghosts with a Neutron Gun + Neutron Pack, and place Ghost Jars on ground beneath them in Gloom Manor or haunted worlds."
};
local u4 = { "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" };
local u5 = { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };

local function now() -- Line: 131
    return workspace:GetServerTimeNow();
end;

local function cupNow() -- Line: 135
    local v6;

    if game:GetService("RunService"):IsStudio() and workspace:GetAttribute("UseStudioWorldDataStores") ~= true then
        v6 = tonumber(workspace:GetAttribute("StudioFishingCupOffset"));
    else
        v6 = nil;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();

    return math.floor(ServerTimeNow) + (v6 or 0);
end;

local function span(p7: number) -- Line: 142
    local math_floor_ret = math.floor(p7);
    local math_max_ret = math.max(0, math_floor_ret);
    local v8 = math_max_ret // 86400;
    local v9 = math_max_ret % 86400 // 3600;

    if v8 > 0 then
        return string.format("%dd %dh", v8, v9);
    end;

    local v10 = math_max_ret % 3600 // 60;

    if v9 > 0 then
        return string.format("%dh %dm", v9, v10);
    end;

    return string.format("%d:%02d", v10, math_max_ret % 60);
end;

local function dayName(p11: number, p12: boolean?) -- Line: 152
    -- upvalues: u4 (copy), u5 (copy)
    local os_date_ret = os.date("!*t", math.floor(p11) - (p12 and 1 or 0));

    return string.format("%s, %s %d", u4[os_date_ret.wday], u5[os_date_ret.month], os_date_ret.day);
end;

local function color(p13: table?) -- Line: 157
    -- upvalues: Color3_fromRGB_ret4 (copy)
    if typeof(p13) == "table" and #p13 >= 3 then
        return Color3.fromRGB(p13[1], p13[2], p13[3]);
    end;

    return Color3_fromRGB_ret4;
end;

local function blank(p14: userdata, p15: string) -- Line: 162
    local Frame = Instance.new("Frame");
    Frame.Name = p15;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p14;

    return Frame;
end;

local function label(p16: userdata, p17: string, p18: string, p19, p20: number, p21: any, p22: boolean?) -- Line: 171
    -- upvalues: FONT_MEDIUM (copy), FONT_SEMI (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p17;
    TextLabel.BackgroundTransparency = 1;
    local v23;

    if p21 == true then
        v23 = FONT_MEDIUM;
    elseif p21 == "semi" then
        v23 = FONT_SEMI;
    else
        v23 = FONT;
    end;

    TextLabel.FontFace = v23;
    TextLabel.Text = p18;
    TextLabel.TextColor3 = p19;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = p20;
    TextLabel.Parent = p16;

    if p22 == nil then
        if p21 == true then
            p22 = false;
        else
            p22 = p21 ~= "semi";
        end;
    end;

    if p22 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function itemIcon(p24: userdata, p25: any, p26: number) -- Line: 187
    -- upvalues: AssetImages (copy), ItemAtlas (copy), ItemIcon (copy), PetSprites (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p24;
    Frame.ZIndex = p26;

    if typeof(p25) ~= "string" then
        local v27 = ItemAtlas[p25];

        if v27 then
            ItemIcon.Draw(Frame, v27, UDim2.fromScale(1, 1));
        else
            local v28 = PetSprites[p25];

            if v28 then
                v28 = v28.big;
            end;

            if v28 then
                local v29 = v28.cellSize or 64;
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.Name = "EnemyIcon";
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.Image = AssetImages.Get(v28.sheet);
                ImageLabel.ImageRectOffset = Vector2.new(v28.idle.x + v29, v28.idle.y);
                ImageLabel.ImageRectSize = Vector2.new(-v29, v29);
                ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
                ImageLabel.ScaleType = Enum.ScaleType.Fit;
                ImageLabel.Size = UDim2.fromScale(1, 1);
                ImageLabel.ZIndex = p26;
                ImageLabel.Parent = Frame;
            end;
        end;

        for _, descendant in ipairs(Frame:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = p26;
            end;
        end;

        return Frame;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Image";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(p25);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = p26;
    ImageLabel.Parent = Frame;

    return Frame;
end;

local function cross(p30: userdata) -- Line: 228
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p30;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.44, 0, 0, 4);
        Frame.Rotation = v;
        Frame.ZIndex = 6;
    end;
end;

local function textHeight(p31: string, p32: number, p33: userdata, p34: number) -- Line: 241
    -- upvalues: TextService (copy)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p31;
    GetTextBoundsParams.Font = p33;
    GetTextBoundsParams.Size = p32;
    GetTextBoundsParams.Width = math.max(1, p34);
    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

    if success then
        return math.ceil(result.Y);
    end;

    return p32 * 3;
end;

local u35 = nil;

function v1.Get(u36: userdata, u37: userdata) -- Line: 253
    -- upvalues: u35 (ref), Color3_fromRGB_ret11 (copy), GameConsole (copy), Color3_fromRGB_ret2 (copy), AssetImages (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret4 (copy), cross (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret5 (copy), FONT_SEMI (copy), ReplicatedStorage (copy), TowerConfig (copy), WelcomeGift (copy), WinterCalendar (copy), PlayerPolicy (copy), SpecialPassConfig (copy), u2 (copy), cupNow (copy), FishingCupRules (copy), span (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret12 (copy), itemIcon (copy), RookiePathConfig (copy), Color3_fromRGB_ret30 (copy), script_Parent (copy), HttpService (copy), RiftRankConfig (copy), GameAudio (copy), TextService (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret32 (copy), ItemAtlas (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret29 (copy), Color3_fromRGB_ret31 (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret18 (copy), Color3_fromRGB_ret27 (copy), Color3_fromRGB_ret28 (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret22 (copy), Color3_fromRGB_ret25 (copy), Color3_fromRGB_ret26 (copy), Color3_fromRGB_ret24 (copy), Color3_fromRGB_ret23 (copy), u3 (copy), Color3_fromRGB_ret19 (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret21 (copy), RiftRankedView (copy), FishStorePanel (copy), WotwView (copy), u4 (copy), u5 (copy), DialogMotion (copy), GuiService (copy), UserInputService (copy)
    if u35 then
        return u35;
    end;

    local u38 = {};
    u35 = u38;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "Events";
    ScreenGui.DisplayOrder = 20;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui:SetAttribute("TransientModal", true);
    ScreenGui.Parent = u36;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    Frame.BackgroundTransparency = 0.5;
    Frame.BackgroundColor3 = Color3_fromRGB_ret11;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    local u39 = GameConsole.Box("ImageLabel", Frame, "Panel", Color3_fromRGB_ret2, 0);
    u39.Visible = false;
    u39.AnchorPoint = Vector2.new(0.5, 0.5);
    u39.Position = UDim2.fromScale(0.5, 0.5);
    u39.Active = true;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Icon";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u39;
    Frame2.ZIndex = 3;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Image";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("events_icon.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = Frame2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Events";
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = u39;
    InventoryChrome.Shadow(TextLabel);
    local u40 = GameConsole.PixelButton(u39, "Close", Color3_fromRGB_ret4);
    u40.AnchorPoint = Vector2.new(0.5, 0.5);
    u40.Selectable = true;
    cross(u40);
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "List";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret4;
    ScrollingFrame.ZIndex = 2;
    ScrollingFrame.Parent = u39;
    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.Name = "Page";
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ScrollBarThickness = 6;
    ScrollingFrame2.ScrollBarImageColor3 = Color3_fromRGB_ret4;
    ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame2.ZIndex = 2;
    ScrollingFrame2.Parent = u39;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Fishing";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u39;
    Frame3.ZIndex = 3;
    Frame3.Visible = false;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "FishWallet";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = u39;
    Frame4.Size = UDim2.fromOffset(134, 44);
    Frame4.ZIndex = 4;
    Frame4.Visible = false;
    local u41 = nil;
    local u42 = nil;
    local u43 = nil;

    local function leaveFishing() -- Line: 316
        -- upvalues: u41 (ref), u42 (ref), Frame3 (copy), Frame4 (copy)
        if u41 then
            u41.Close(false);
        end;

        u41 = nil;
        u42 = nil;
        Frame3.Visible = false;
        Frame4.Visible = false;
    end;

    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Status";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_MEDIUM;
    TextLabel2.Text = "";
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.ZIndex = 4;
    TextLabel2.Parent = u39;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.TextWrapped = true;
    TextLabel2.Visible = false;
    local u44, u45 = GameConsole.PixelButton(u39, "Retry", Color3_fromRGB_ret5);
    u44.AnchorPoint = Vector2.new(0.5, 0);
    u44.Selectable = true;
    u44.Visible = false;
    u45.FontFace = FONT_SEMI;
    u45.Text = "Try again";
    local u46 = false;
    local u47 = false;
    local u48 = false;
    local u49 = nil;
    local u50 = false;
    local u51 = false;
    local u52 = 0;
    local u53 = nil;
    local u54 = false;
    local u55 = nil;
    local u56 = false;
    local u57 = nil;
    local u58 = nil;
    local u59 = false;
    local u60 = nil;
    local u61 = nil;
    local u62 = {};
    local u63 = {};
    local u64 = {};
    local u65 = false;
    local u66 = {
        claiming = false,
        buying = false,
        serverState = nil
    };
    local u67 = nil;
    local u68 = {};
    local u69 = {
        text = 15,
        head = 18,
        button = 46,
        narrow = false,
        topStrip = false,
        compact = false,
        row = 48,
        listWidth = 260,
        listHeight = 400,
        pageWidth = 600
    };

    local function remote() -- Line: 367
        -- upvalues: ReplicatedStorage (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Events");
        end;

        if Events and Events:IsA("RemoteEvent") then
            return Events;
        end;

        return nil;
    end;

    local function towerClaimable() -- Line: 374
        -- upvalues: TowerConfig (ref), u37 (copy)
        local Cycle = TowerConfig.Cycle;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v70 = Cycle((math.floor(ServerTimeNow)));

        return TowerConfig.Claimable(TowerConfig.Parse(u37:GetAttribute(TowerConfig.ATTRIBUTE), v70));
    end;

    local function giftEntry() -- Line: 380
        -- upvalues: u37 (copy), WelcomeGift (ref)
        local Attribute = u37:GetAttribute(WelcomeGift.ATTRIBUTE);
        local v71 = WelcomeGift.Parse(Attribute);

        return v71 and not WelcomeGift.Done(Attribute) and {
            key = "gift",
            kind = "gift",
            name = "Welcome Gift",
            subtitle = string.format("Day %d of %d", v71.unlocked, #WelcomeGift.DAYS),
            color = { 166, 230, 70 },
            icon = WelcomeGift.TOKEN
        } or nil;
    end;

    local function calendarSeason() -- Line: 395
        -- upvalues: u49 (ref), WinterCalendar (ref)
        if not u49 then
            return nil;
        end;

        for _, v in ipairs(u49.running) do
            if v.key == WinterCalendar.EVENT and v.startsAt then
                return v.startsAt // 86400;
            end;
        end;

        return nil;
    end;

    local function calendarEntry() -- Line: 404
        -- upvalues: calendarSeason (copy), WinterCalendar (ref), u37 (copy)
        local v72 = calendarSeason();

        if not v72 then
            return nil;
        end;

        local v73 = WinterCalendar.Parse(u37:GetAttribute("EventProgress"), v72);

        return not WinterCalendar.Done(v73) and {
            key = "calendar",
            kind = "calendar",
            name = "12 Days of WinterFest",
            subtitle = string.format("Day %d of %d", math.max(1, v73.unlocked), #WinterCalendar.DOORS),
            color = { 120, 200, 240 },
            icon = WinterCalendar.ICON
        } or nil;
    end;

    local function specialPassVisible() -- Line: 419
        -- upvalues: PlayerPolicy (ref), u37 (copy), SpecialPassConfig (ref), u66 (copy), u49 (ref)
        if not PlayerPolicy.IsPaidRandomRestricted(u37) then
            return true;
        end;

        if not PlayerPolicy.IsLoaded(u37) then
            return false;
        end;

        local Today = SpecialPassConfig.Today;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v74 = Today((math.floor(ServerTimeNow)));
        local v75 = SpecialPassConfig.Parse(u37:GetAttribute(SpecialPassConfig.ATTRIBUTE));

        if SpecialPassConfig.IsActive(v75, v74) then
            return true;
        end;

        if u66.serverState and u66.serverState.active == true then
            return true;
        end;

        if u49 then
            for _, v in ipairs(u49.running) do
                if v.kind == "specialpass" then
                    local v76;

                    if typeof(v.pass) == "table" then
                        v76 = v.pass;
                    else
                        v76 = v;
                    end;

                    if typeof(v76) == "table" and v76.active == true then
                        return true;
                    end;
                end;
            end;
        end;

        return false;
    end;

    local function specialPassEntry() -- Line: 448
        -- upvalues: specialPassVisible (copy), u49 (ref), SpecialPassConfig (ref)
        if not specialPassVisible() then
            return nil;
        end;

        if u49 then
            for _, v in ipairs(u49.running) do
                if v.kind == "specialpass" then
                    return v;
                end;
            end;
        end;

        return u49 and {
            key = "specialpass",
            kind = "specialpass",
            name = SpecialPassConfig.TITLE,
            subtitle = string.format("%d R$ | 3,000 Lunarium", SpecialPassConfig.ROBUX_PRICE),
            color = { 245, 196, 105 },
            icon = SpecialPassConfig.ICON_IMAGE
        } or nil;
    end;

    local function readSpecialPassState(p77: table?) -- Line: 466
        -- upvalues: SpecialPassConfig (ref), u37 (copy), u66 (copy), PlayerPolicy (ref)
        local ServerTimeNow = workspace:GetServerTimeNow();
        local math_floor_ret = math.floor(ServerTimeNow);
        local v78 = SpecialPassConfig.Today(math_floor_ret);
        local v79 = SpecialPassConfig.Parse(u37:GetAttribute(SpecialPassConfig.ATTRIBUTE));
        local v80 = p77 or nil;
        local v81;

        if u66.serverState then
            v81 = u66.serverState;
        elseif v80 and typeof(v80.specialPass) == "table" then
            v81 = v80.specialPass;
        elseif v80 and typeof(v80.pass) == "table" then
            v81 = v80.pass;
        else
            v81 = v80 or {};
        end;

        local v82 = u66.serverState == nil and v79 ~= nil;
        local v83;

        if v82 then
            v83 = SpecialPassConfig.DaysLeft(v79, v78);
        elseif typeof(v81.daysLeft) == "number" then
            local math_floor_ret2 = math.floor(v81.daysLeft);
            v83 = math.max(0, math_floor_ret2);
        else
            v83 = SpecialPassConfig.DaysLeft(v79, v78);
        end;

        local v84;

        if v82 then
            v84 = SpecialPassConfig.CanClaimToday(v79, v78);
        elseif typeof(v81.canClaim) == "boolean" then
            v84 = v81.canClaim;
        else
            v84 = SpecialPassConfig.CanClaimToday(v79, v78);
        end;

        local v85;

        if v82 then
            if v79 == nil then
                v85 = false;
            else
                v85 = v78 <= v79.lastClaimDay;
            end;
        elseif typeof(v81.claimedToday) == "boolean" then
            v85 = v81.claimedToday;
        elseif v79 == nil then
            v85 = false;
        else
            v85 = v78 <= v79.lastClaimDay;
        end;

        local v86;

        if v82 then
            v86 = v83 > 0;
        elseif typeof(v81.active) == "boolean" then
            v86 = v81.active;
        else
            v86 = v83 > 0;
        end;

        local v87;

        if v82 then
            v87 = SpecialPassConfig.CanBuy(v79, v78);
        elseif typeof(v81.canBuy) == "boolean" then
            v87 = v81.canBuy;
        else
            v87 = SpecialPassConfig.CanBuy(v79, v78);
        end;

        local v88;

        if v82 then
            v88 = SpecialPassConfig.CapReason(v79, v78);
        elseif typeof(v81.capReason) == "string" then
            v88 = v81.capReason;
        else
            v88 = SpecialPassConfig.CapReason(v79, v78);
        end;

        local v89;

        if typeof(v81.nextResetAt) == "number" and math_floor_ret < v81.nextResetAt then
            v89 = math.floor(v81.nextResetAt);
        else
            v89 = SpecialPassConfig.NextResetAt(math_floor_ret);
        end;

        local v90;

        if typeof(v81.policySubstituted) == "boolean" then
            v90 = v81.policySubstituted;
        else
            v90 = PlayerPolicy.IsLoaded(u37) and PlayerPolicy.IsPaidRandomRestricted(u37);
        end;

        local v91;

        if typeof(v81.dailyGemsSubstitute) == "number" then
            v91 = math.floor(v81.dailyGemsSubstitute);
        else
            v91 = math.floor(SpecialPassConfig.DAILY_LUNARIUM * 12.5);
        end;

        if v90 then
            v87 = false;
        end;

        local v92 = {
            active = v86,
            daysLeft = v83,
            canClaim = v84,
            claimedToday = v85,
            nextResetAt = v89,
            canBuy = v87,
            capReason = v88
        };
        local v93;

        if typeof(v81.price) == "number" then
            v93 = math.floor(v81.price);
        else
            v93 = SpecialPassConfig.ROBUX_PRICE;
        end;

        v92.price = v93;
        local v94;

        if typeof(v81.instantLunarium) == "number" then
            v94 = math.floor(v81.instantLunarium);
        else
            v94 = SpecialPassConfig.INSTANT_LUNARIUM;
        end;

        v92.instantLunarium = v94;
        local v95;

        if typeof(v81.dailyLunarium) == "number" then
            v95 = math.floor(v81.dailyLunarium);
        else
            v95 = SpecialPassConfig.DAILY_LUNARIUM;
        end;

        v92.dailyLunarium = v95;
        local v96;

        if typeof(v81.totalLunarium) == "number" then
            v96 = math.floor(v81.totalLunarium);
        else
            v96 = SpecialPassConfig.TOTAL_LUNARIUM;
        end;

        v92.totalLunarium = v96;
        local v97;

        if typeof(v81.maxDays) == "number" then
            v97 = math.floor(v81.maxDays);
        else
            v97 = SpecialPassConfig.MAX_DAYS;
        end;

        v92.maxDays = v97;
        v92.policySubstituted = v90;
        v92.dailyGemsSubstitute = v91;

        return v92;
    end;

    local function entries() -- Line: 529
        -- upvalues: u49 (ref), u2 (ref), giftEntry (copy), specialPassEntry (copy), calendarEntry (copy), specialPassVisible (copy)
        local v98 = {};
        table.insert(v98, {
            key = "wotw",
            kind = "wotw",
            name = "World of the Week",
            icon = "wotw.png",
            color = { 255, 223, 131 }
        });

        if u49 then
            for _, v in ipairs(u49.running) do
                if v.kind == "bonfire" then
                    table.insert(v98, v);
                end;
            end;

            for _, v in u2 do
                table.insert(v98, v);
            end;
        end;

        local v99 = giftEntry();

        if v99 then
            table.insert(v98, v99);
        end;

        if u49 then
            for _, v in ipairs(u49.running) do
                if v.kind == "rookie" then
                    table.insert(v98, v);
                end;
            end;
        end;

        local v100 = specialPassEntry();

        if v100 then
            table.insert(v98, v100);
        end;

        local v101 = calendarEntry();

        if v101 then
            table.insert(v98, v101);
        end;

        if u49 then
            for _, v in ipairs(u49.running) do
                if v.kind ~= "bonfire" and (v.kind ~= "rookie" and v.kind ~= "specialpass") then
                    table.insert(v98, v);
                end;
            end;

            for _, v in ipairs(u49.upcoming) do
                if v.kind ~= "specialpass" or specialPassVisible() then
                    table.insert(v98, v);
                end;
            end;
        end;

        return v98;
    end;

    local function find(p102: string?) -- Line: 565
        -- upvalues: entries (copy)
        for _, v in ipairs((entries())) do
            if v.key == p102 then
                return v;
            end;
        end;

        return nil;
    end;

    local function countdown(p103: table) -- Line: 572
        if p103.upcoming then
            return p103.startsAt, "Starts in ";
        end;

        return p103.endsAt, "Ends in ";
    end;

    local u104 = nil;

    local function cupWaiting() -- Line: 578
        -- upvalues: u37 (copy)
        return (tonumber(u37:GetAttribute("FishingCupWaiting")) or 0) > 0;
    end;

    local function paintCup() -- Line: 582
        -- upvalues: u43 (ref), cupNow (ref), FishingCupRules (ref), u69 (ref), u37 (copy), span (ref), Color3_fromRGB_ret9 (ref)
        if not u43 then
            return;
        end;

        local v105 = cupNow();
        local v106 = FishingCupRules.Round(v105);
        local v107 = v106 + FishingCupRules.DURATION - v105;
        local v108 = FishingCupRules.FinalAt(v106) - v105;
        local topStrip = u69.topStrip;
        local v109;

        if (tonumber(u37:GetAttribute("FishingCupWaiting")) or 0) > 0 then
            v109 = topStrip and "Claim!" or "Claim prize";
        elseif v107 > 0 then
            v109 = topStrip and "Live" or "Live  " .. span(v107);
        elseif v108 > 0 then
            v109 = topStrip and "Results" or "Results  " .. span(v108);
        elseif topStrip then
            v109 = string.format("In %dm", (math.ceil((v106 + FishingCupRules.INTERVAL - v105) / 60)));
        else
            v109 = "In " .. span(v106 + FishingCupRules.INTERVAL - v105);
        end;

        if topStrip then
            v109 = "Fish Cup\n" .. v109;
        end;

        u43.Text = v109;
        local v110;

        if v107 > 0 or (tonumber(u37:GetAttribute("FishingCupWaiting")) or 0) > 0 then
            v110 = Color3.fromRGB(165, 255, 203);
        else
            v110 = Color3_fromRGB_ret9;
        end;

        u43.TextColor3 = v110;
    end;

    local function paintTimes() -- Line: 597
        -- upvalues: paintCup (copy), u67 (ref), u68 (ref), span (ref), u46 (ref), u50 (ref), u52 (ref), u104 (ref)
        paintCup();
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v111;

        if u67 == nil then
            v111 = false;
        else
            v111 = u67 <= ServerTimeNow;
        end;

        for _, v in ipairs(u68) do
            local v112 = v.at - ServerTimeNow;

            if v112 <= 0 and v.quiet then
                v.label.Text = v.hhmm and "Resetting..." or "Unlocking...";
            elseif v112 <= 0 then
                v.label.Text = v.word == "Starts in " and "Starting" or "Ended";
                v111 = true;
            elseif v.hhmm then
                local math_floor_ret = math.floor(v112);
                local math_max_ret = math.max(0, math_floor_ret);
                v.label.Text = string.format("%s%02d:%02d", v.word, math_max_ret // 3600, math_max_ret % 3600 // 60);
            else
                v.label.Text = v.word .. span(v112);
            end;
        end;

        if v111 and (u46 and (not u50 and os.clock() - u52 > 10)) then
            u104();
        end;
    end;

    local function clear(p113: userdata) -- Line: 619
        for _, child in ipairs(p113:GetChildren()) do
            if not child:IsA("UIComponent") then
                child:Destroy();
            end;
        end;
    end;

    local u114 = nil;

    local function select(p115: string) -- Line: 627
        -- upvalues: u53 (ref), u55 (ref), u56 (ref), ScrollingFrame2 (copy), u114 (ref)
        if u53 == p115 then
            return;
        end;

        u53 = p115;
        u55 = nil;
        u56 = false;
        ScrollingFrame2.CanvasPosition = Vector2.zero;
        u114();
    end;

    local u116 = Color3_fromRGB_ret7;
    local u117 = Color3_fromRGB_ret8;
    local u118 = {};

    local function paintCards() -- Line: 640
        -- upvalues: u118 (copy), u53 (ref), Color3_fromRGB_ret12 (ref), u117 (copy), u116 (copy), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret7 (ref), Color3_new_ret (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret (ref)
        for i, v in pairs(u118) do
            local v119 = i == u53;
            v.strip.BackgroundTransparency = v119 and 0 or 0.5;

            if v.fill then
                if i == "fishcup" or i == "fishstore" then
                    local fill = v.fill;
                    local v120;

                    if v119 then
                        v120 = Color3.fromRGB(24, 84, 103);
                    else
                        v120 = Color3_fromRGB_ret12;
                    end;

                    fill.BackgroundColor3 = v120;
                elseif v.isBonfire then
                    local v121;

                    if v119 then
                        v121 = u117;
                    else
                        v121 = u116;
                    end;

                    v.fill.BackgroundColor3 = v121;
                else
                    local v122;

                    if v119 then
                        v122 = Color3_fromRGB_ret8;
                    else
                        v122 = Color3_fromRGB_ret7;
                    end;

                    v.fill.BackgroundColor3 = v122;
                end;
            end;

            if v.name then
                local v123;

                if v119 then
                    v123 = Color3_new_ret;
                elseif v.isBonfire then
                    v123 = Color3_fromRGB_ret9;
                else
                    v123 = Color3_fromRGB_ret;
                end;

                v.name.TextColor3 = v123;
            end;

            if v.isRookie and v.rookiePill then
                v.rookiePill.BackgroundTransparency = (v.rookieWaiting or v119) and 0 or 1;
            end;
        end;
    end;

    local function renderList() -- Line: 661
        -- upvalues: u67 (ref), clear (copy), ScrollingFrame (copy), u118 (copy), u43 (ref), u69 (ref), GameConsole (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret4 (ref), itemIcon (ref), Color3_fromRGB_ret9 (ref), FONT_SEMI (ref), Color3_fromRGB_ret (ref), paintCup (copy), WelcomeGift (ref), u37 (copy), u68 (ref), RookiePathConfig (ref), Color3_fromRGB_ret12 (ref), Color3_new_ret (ref), readSpecialPassState (copy), SpecialPassConfig (ref), Color3_fromRGB_ret30 (ref), FONT (ref), calendarSeason (copy), WinterCalendar (ref), script_Parent (ref), HttpService (ref), RiftRankConfig (ref), TowerConfig (ref), GameAudio (ref), u53 (ref), u55 (ref), u56 (ref), ScrollingFrame2 (copy), u114 (ref), entries (copy), paintCards (copy)
        u67 = nil;
        clear(ScrollingFrame);
        table.clear(u118);
        u43 = nil;
        local topStrip = u69.topStrip;
        local compact = u69.compact;
        local listWidth = u69.listWidth;
        local listHeight = u69.listHeight;
        local u124;

        if topStrip then
            u124 = listHeight - 8;
        elseif compact then
            local math_round_ret = math.round(u69.text * 3.3);
            u124 = math.clamp(math_round_ret, 46, 54);
        else
            local math_round_ret = math.round(u69.text * 3.8);
            u124 = math.clamp(math_round_ret, 56, 70);
        end;

        local u125;

        if topStrip then
            u125 = math.round(u124 * 2.3);
        else
            u125 = listWidth - 10;
        end;

        local u126;

        if topStrip then
            local math_floor_ret = math.floor((listWidth - u125 - 12) / 2);
            u126 = math.clamp(math_floor_ret, 104, 140);
        else
            u126 = u125;
        end;

        local u127 = 0;

        local function card(u128: table) -- Line: 677
            -- upvalues: u126 (copy), u125 (copy), GameConsole (ref), ScrollingFrame (ref), Color3_fromRGB_ret7 (ref), u124 (copy), topStrip (copy), u127 (ref), compact (copy), Color3_fromRGB_ret4 (ref), itemIcon (ref), Color3_fromRGB_ret9 (ref), FONT_SEMI (ref), u69 (ref), Color3_fromRGB_ret (ref), u67 (ref), u43 (ref), paintCup (ref), WelcomeGift (ref), u37 (ref), u68 (ref), RookiePathConfig (ref), Color3_fromRGB_ret12 (ref), Color3_new_ret (ref), readSpecialPassState (ref), SpecialPassConfig (ref), Color3_fromRGB_ret30 (ref), FONT (ref), calendarSeason (ref), WinterCalendar (ref), script_Parent (ref), HttpService (ref), RiftRankConfig (ref), TowerConfig (ref), u118 (ref), GameAudio (ref), u53 (ref), u55 (ref), u56 (ref), ScrollingFrame2 (ref), u114 (ref)
            local v129;

            if u128.kind == "fishing" then
                v129 = u126;
            else
                v129 = u125;
            end;

            local v130 = u128.kind == "bonfire";
            local v131 = u128.kind == "rookie";
            local v132 = nil;
            local v133 = false;
            local v134 = GameConsole.Box("ImageButton", ScrollingFrame, "Card_" .. u128.key, Color3_fromRGB_ret7, 0);
            v134.Selectable = true;
            v134.ZIndex = 3;
            local ChatFill = v134:FindFirstChild("ChatFill");

            if ChatFill then
                ChatFill.ZIndex = 3;
            end;

            GameConsole.Pressable(v134);
            v134.Size = UDim2.fromOffset(v129, u124);
            local v135;

            if topStrip then
                v135 = UDim2.fromOffset(u127, 2);
            else
                v135 = UDim2.fromOffset(0, u127);
            end;

            v134.Position = v135;
            local v136;

            if topStrip then
                v136 = v129;
            else
                v136 = u124;
            end;

            u127 = u127 + (v136 + (compact and 5 or 6));
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Strip";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = v134;
            Frame5.BackgroundTransparency = 0;
            local color2 = u128.color;
            local v137;

            if typeof(color2) == "table" and #color2 >= 3 then
                v137 = Color3.fromRGB(color2[1], color2[2], color2[3]);
            else
                v137 = Color3_fromRGB_ret4;
            end;

            Frame5.BackgroundColor3 = v137;
            Frame5.Position = UDim2.fromOffset(7, 8);
            Frame5.Size = UDim2.new(0, 5, 1, -18);
            Frame5.ZIndex = 4;
            local v138 = topStrip and (u128.kind == "fishing" and v129 < 124) and 22 or math.max(20, u124 - (compact and 20 or 24));
            local v139 = itemIcon(v134, u128.icon, 5);
            v139.Position = UDim2.fromOffset(15, math.floor((u124 - v138) / 2) - 1);
            v139.Size = UDim2.fromOffset(v138, v138);
            local v140 = v138 + 15 + 7;
            local math_max_ret = math.max(30, v129 - v140 - 10);
            local v141, v142;

            if u128.upcoming then
                v141 = u128.startsAt;
                v142 = "Starts in ";
            else
                v141 = u128.endsAt;
                v142 = "Ends in ";
            end;

            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Time";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_SEMI;
            TextLabel3.Text = "";
            TextLabel3.TextColor3 = Color3_fromRGB_ret9;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.ZIndex = 5;
            TextLabel3.Parent = v134;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            local v143 = nil;

            if topStrip then
                TextLabel3.TextSize = math.max(12, u69.text - 2);
                TextLabel3.Position = UDim2.fromOffset(v140, 6);
                TextLabel3.Size = UDim2.fromOffset(math_max_ret, u124 - 16);
                TextLabel3.TextWrapped = true;

                if u128.upcoming then
                    v142 = "In ";
                else
                    v142 = "";
                end;
            else
                local math_floor_ret = math.floor((u124 - 14) / 2);
                local v144 = u128.key == "fishcup" and math_max_ret < 128 and "Fishing Cup" or u128.name;
                v143 = Instance.new("TextLabel");
                v143.Name = "Name";
                v143.BackgroundTransparency = 1;
                v143.FontFace = FONT_SEMI;
                v143.Text = v144;
                v143.TextColor3 = Color3_fromRGB_ret;
                v143.TextStrokeTransparency = 1;
                v143.TextXAlignment = Enum.TextXAlignment.Left;
                v143.ZIndex = 5;
                v143.Parent = v134;
                local v145;

                if compact then
                    v145 = math.max(12, u69.text - 1);
                else
                    v145 = u69.text;
                end;

                v143.TextSize = v145;
                local v146 = math_max_ret / math.max(1, #v144 * 0.56);
                local math_floor_ret2 = math.floor(v146);
                v143.TextSize = math.clamp(math_floor_ret2, 10, v143.TextSize);
                v143.TextTruncate = Enum.TextTruncate.AtEnd;
                v143.TextYAlignment = Enum.TextYAlignment.Bottom;
                v143.Position = UDim2.fromOffset(v140, 5);
                v143.Size = UDim2.fromOffset(math_max_ret, math_floor_ret);
                TextLabel3.TextSize = math.max(10, u69.text - (compact and 4 or 3));
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel3.Position = UDim2.fromOffset(v140, math_floor_ret + 6);
                TextLabel3.Size = UDim2.fromOffset(math_max_ret, math_floor_ret);
            end;

            if u128.kind == "banner" then
                TextLabel3.Text = "Limited";

                if v141 then
                    u67 = math.min(u67 or v141, v141);
                end;
            elseif u128.key == "wotw" then
                TextLabel3.Text = topStrip and "WOTW" or "Vote or enter";
            elseif u128.key == "fishcup" then
                u43 = TextLabel3;
                paintCup();
            elseif u128.key == "fishstore" then
                TextLabel3.Text = topStrip and "Fish Store" or "Sell fish & gear up";
                TextLabel3.TextColor3 = Color3.fromRGB(161, 249, 236);
            elseif u128.kind == "gift" then
                local v147 = WelcomeGift.Parse(u37:GetAttribute(WelcomeGift.ATTRIBUTE));

                if v147 and v147.unlocked > v147.claimed then
                    TextLabel3.TextColor3 = GameConsole.ACCENT;
                    TextLabel3.Text = topStrip and "Claim!" or string.format("Claim day %d", v147.claimed + 1);
                    local Frame6 = Instance.new("Frame");
                    Frame6.Name = "Ready";
                    Frame6.BackgroundTransparency = 1;
                    Frame6.BorderSizePixel = 0;
                    Frame6.Parent = v134;
                    Frame6.BackgroundTransparency = 0;
                    Frame6.BackgroundColor3 = GameConsole.ACCENT;
                    Frame6.AnchorPoint = Vector2.new(1, 0);
                    Frame6.Position = UDim2.new(1, -12, 0, 10);
                    Frame6.Size = UDim2.fromOffset(10, 10);
                    Frame6.ZIndex = 6;
                elseif v147 then
                    table.insert(u68, {
                        quiet = true,
                        label = TextLabel3,
                        at = (v147.lastDay + 1) * 86400,
                        word = topStrip and "" or "Next in "
                    });
                end;
            elseif u128.kind == "rookie" then
                local v148;

                if typeof(u128.rookie) == "table" then
                    v148 = u128.rookie;
                else
                    v148 = nil;
                end;

                local Attribute = u37:GetAttribute(RookiePathConfig.WAITING_ATTR);
                local v149;

                if typeof(Attribute) == "number" then
                    local math_floor_ret = math.floor(Attribute);
                    v149 = math.max(0, math_floor_ret);
                elseif v148 and typeof(v148.waitingCount) == "number" then
                    v149 = v148.waitingCount;
                else
                    v149 = typeof(u128.waiting) ~= "number" and 0 or u128.waiting;
                end;

                local v150;

                if v148 and typeof(v148.unlockedDays) == "number" then
                    v150 = v148.unlockedDays;
                else
                    v150 = typeof(u128.unlockedDays) ~= "number" and 1 or u128.unlockedDays;
                end;

                local v151;

                if v148 and typeof(v148.totalDays) == "number" then
                    v151 = v148.totalDays;
                elseif typeof(u128.totalDays) == "number" then
                    v151 = u128.totalDays;
                else
                    v151 = RookiePathConfig.TOTAL_DAYS;
                end;

                local v152;

                if v148 and typeof(v148.claimedCount) == "number" then
                    v152 = v148.claimedCount;
                else
                    v152 = typeof(u128.claimedCount) ~= "number" and 0 or u128.claimedCount;
                end;

                local v153;

                if v148 and typeof(v148.totalMissions) == "number" then
                    v153 = v148.totalMissions;
                elseif typeof(u128.totalMissions) == "number" then
                    v153 = u128.totalMissions;
                else
                    v153 = RookiePathConfig.TOTAL_MISSIONS;
                end;

                v133 = v149 > 0;
                v132 = Instance.new("Frame");
                v132.Name = "StatusPill";
                v132.BackgroundTransparency = 1;
                v132.BorderSizePixel = 0;
                v132.Parent = v134;
                v132.BackgroundColor3 = Color3_fromRGB_ret12;
                v132.BackgroundTransparency = v133 and 0 or 1;
                v132.ZIndex = 5;
                local v154 = v133 and 4 or 0;

                if topStrip then
                    local math_max_ret2 = math.max(20, u69.text + 8);
                    local math_min_ret = math.min(u124 - 18, math_max_ret2);
                    v132.Position = UDim2.fromOffset(v140 - 2, math.floor((u124 - math_min_ret) / 2) - 1);
                    v132.Size = UDim2.fromOffset(math_max_ret + 2, math_min_ret);
                else
                    local math_floor_ret = math.floor((u124 - 14) / 2);
                    local math_max_ret2 = math.max(14, u124 - 10 - (math_floor_ret + 5));
                    local math_clamp_ret = math.clamp(TextLabel3.TextSize + 5, 14, math_max_ret2);
                    v132.Position = UDim2.fromOffset(v140 - 2, math_floor_ret + 5);
                    v132.Size = UDim2.fromOffset(math_max_ret + 2, math_clamp_ret);
                end;

                TextLabel3.Parent = v132;
                TextLabel3.ZIndex = 6;
                TextLabel3.Position = UDim2.fromOffset(v154 <= 0 and 2 or v154, 0);
                TextLabel3.Size = UDim2.new(1, -(v154 <= 0 and 4 or v154 * 2), 1, 0);
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.TextWrapped = false;

                if v133 then
                    TextLabel3.TextColor3 = GameConsole.ACCENT;
                    TextLabel3.Text = topStrip and "Claim!" or string.format("Claim %d ready", v149);
                    local Frame6 = Instance.new("Frame");
                    Frame6.Name = "Ready";
                    Frame6.BackgroundTransparency = 1;
                    Frame6.BorderSizePixel = 0;
                    Frame6.Parent = v134;
                    Frame6.BackgroundTransparency = 0;
                    Frame6.BackgroundColor3 = GameConsole.ACCENT;
                    Frame6.AnchorPoint = Vector2.new(1, 0);
                    Frame6.Position = UDim2.new(1, -12, 0, 10);
                    Frame6.Size = UDim2.fromOffset(10, 10);
                    Frame6.ZIndex = 6;
                else
                    TextLabel3.TextColor3 = Color3_new_ret;

                    if topStrip then
                        TextLabel3.Text = string.format("%d/%d", v152, v153);
                    elseif v150 < v151 then
                        TextLabel3.Text = string.format("Day %d/%d · %d/%d", v150, v151, v152, v153);
                    else
                        TextLabel3.Text = string.format("%d / %d Done", v152, v153);
                    end;
                end;
            elseif u128.kind == "specialpass" then
                local v155 = readSpecialPassState(u128);
                local Attribute = u37:GetAttribute(SpecialPassConfig.WAITING_ATTR);
                local v156;

                if typeof(Attribute) == "number" then
                    local math_floor_ret = math.floor(Attribute);
                    v156 = math.max(0, math_floor_ret);
                else
                    v156 = v155.canClaim and 1 or 0;
                end;

                v131 = true;
                v133 = v156 > 0;
                v132 = Instance.new("Frame");
                v132.Name = "StatusPill";
                v132.BackgroundTransparency = 1;
                v132.BorderSizePixel = 0;
                v132.Parent = v134;
                v132.BackgroundColor3 = Color3_fromRGB_ret12;
                v132.BackgroundTransparency = v133 and 0 or 1;
                v132.ZIndex = 5;
                local v157 = v133 and 4 or 0;

                if topStrip then
                    local math_max_ret2 = math.max(20, u69.text + 8);
                    local math_min_ret = math.min(u124 - 18, math_max_ret2);
                    v132.Position = UDim2.fromOffset(v140 - 2, math.floor((u124 - math_min_ret) / 2) - 1);
                    v132.Size = UDim2.fromOffset(math_max_ret + 2, math_min_ret);
                else
                    local math_floor_ret = math.floor((u124 - 14) / 2);
                    local math_max_ret2 = math.max(14, u124 - 10 - (math_floor_ret + 5));
                    local math_clamp_ret = math.clamp(TextLabel3.TextSize + 5, 14, math_max_ret2);
                    v132.Position = UDim2.fromOffset(v140 - 2, math_floor_ret + 5);
                    v132.Size = UDim2.fromOffset(math_max_ret + 2, math_clamp_ret);
                end;

                TextLabel3.Parent = v132;
                TextLabel3.ZIndex = 6;
                TextLabel3.Position = UDim2.fromOffset(v157 <= 0 and 2 or v157, 0);
                TextLabel3.Size = UDim2.new(1, -(v157 <= 0 and 4 or v157 * 2), 1, 0);
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.TextWrapped = false;

                if v133 then
                    TextLabel3.TextColor3 = Color3_fromRGB_ret9;

                    if topStrip then
                        TextLabel3.Text = "Claim!";
                    elseif v155.policySubstituted then
                        local math_floor_ret = math.floor(v155.dailyGemsSubstitute);
                        local math_max_ret2 = math.max(0, math_floor_ret);
                        local v158 = tostring(math_max_ret2):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
                        TextLabel3.Text = string.format("Claim +%s Gems", v158);
                    else
                        TextLabel3.Text = string.format("Claim +%d ready", v155.dailyLunarium);
                    end;

                    local Frame6 = Instance.new("Frame");
                    Frame6.Name = "Ready";
                    Frame6.BackgroundTransparency = 1;
                    Frame6.BorderSizePixel = 0;
                    Frame6.Parent = v134;
                    Frame6.BackgroundTransparency = 0;
                    Frame6.BackgroundColor3 = Color3_fromRGB_ret30;
                    Frame6.AnchorPoint = Vector2.new(1, 0);
                    Frame6.Position = UDim2.new(1, -10, 0, 8);
                    Frame6.Size = UDim2.fromOffset(18, 18);
                    Frame6.ZIndex = 7;
                    local Color3_fromRGB_ret33 = Color3.fromRGB(17, 44, 57);
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Bang";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.FontFace = FONT;
                    TextLabel4.Text = "!";
                    TextLabel4.TextColor3 = Color3_fromRGB_ret33;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.ZIndex = 8;
                    TextLabel4.Parent = Frame6;
                    TextLabel4.TextSize = 13;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel4.Size = UDim2.fromScale(1, 1);
                elseif v155.active then
                    TextLabel3.TextColor3 = Color3_new_ret;
                    local v159;

                    if topStrip then
                        v159 = string.format("%dd left", v155.daysLeft);
                    else
                        v159 = string.format("%d %s left", v155.daysLeft, v155.daysLeft == 1 and "day" or "days");
                    end;

                    TextLabel3.Text = v159;
                else
                    TextLabel3.TextColor3 = Color3_fromRGB_ret9;
                    local v160;

                    if topStrip then
                        v160 = string.format("%d R$", v155.price);
                    else
                        v160 = string.format("%d R$ | 3,000 Lun.", v155.price);
                    end;

                    TextLabel3.Text = v160;
                end;
            elseif u128.kind == "calendar" then
                local v161 = calendarSeason();
                local v162;

                if v161 then
                    v162 = WinterCalendar.Parse(u37:GetAttribute("EventProgress"), v161);
                else
                    v162 = nil;
                end;

                local v163;

                if v162 then
                    v163 = WinterCalendar.Current(v162);
                else
                    v163 = nil;
                end;

                if v162 and (v163 and WinterCalendar.Ready(v162)) then
                    TextLabel3.TextColor3 = GameConsole.ACCENT;
                    TextLabel3.Text = topStrip and "Claim!" or string.format("Claim day %d", v163);
                    local Frame6 = Instance.new("Frame");
                    Frame6.Name = "Ready";
                    Frame6.BackgroundTransparency = 1;
                    Frame6.BorderSizePixel = 0;
                    Frame6.Parent = v134;
                    Frame6.BackgroundTransparency = 0;
                    Frame6.BackgroundColor3 = GameConsole.ACCENT;
                    Frame6.AnchorPoint = Vector2.new(1, 0);
                    Frame6.Position = UDim2.new(1, -12, 0, 10);
                    Frame6.Size = UDim2.fromOffset(10, 10);
                    Frame6.ZIndex = 6;
                elseif v162 and v163 then
                    local math_floor_ret = math.floor(v162.progress / WinterCalendar.DOORS[v163].target * 100);
                    local v164;

                    if topStrip then
                        v164 = math_floor_ret .. "%";
                    else
                        v164 = string.format("Day %d · %d%%", v163, math_floor_ret);
                    end;

                    TextLabel3.Text = v164;
                elseif v162 and v162.unlocked > 0 then
                    table.insert(u68, {
                        quiet = true,
                        label = TextLabel3,
                        at = (v162.lastDay + 1) * 86400,
                        word = topStrip and "" or "Next in "
                    });
                else
                    TextLabel3.Text = "On now";
                end;
            elseif u128.kind == "bonfire" then
                if v141 then
                    table.insert(u68, {
                        label = TextLabel3,
                        at = v141,
                        word = topStrip and "" or (u128.claimWindow and "Claim · " or "Flagship · ")
                    });
                else
                    TextLabel3.Text = topStrip and "LIVE" or "Flagship · On now";
                end;

                local Frame6 = Instance.new("Frame");
                Frame6.Name = "Ready";
                Frame6.BackgroundTransparency = 1;
                Frame6.BorderSizePixel = 0;
                Frame6.Parent = v134;
                Frame6.BackgroundTransparency = 0;
                Frame6.BackgroundColor3 = Color3_fromRGB_ret9;
                Frame6.AnchorPoint = Vector2.new(1, 0);
                Frame6.Position = UDim2.new(1, -12, 0, 10);
                Frame6.Size = UDim2.fromOffset(10, 10);
                Frame6.ZIndex = 6;
            elseif v141 then
                table.insert(u68, {
                    label = TextLabel3,
                    at = v141,
                    word = v142
                });
            else
                TextLabel3.Text = "On now";
            end;

            local v165;

            if u128.kind == "rift" then
                local RiftConfig = require(script_Parent.RiftConfig);
                local Attribute = u37:GetAttribute(RiftConfig.ATTRIBUTE);
                local Claimable = RiftConfig.Claimable;
                local Parse = RiftConfig.Parse;
                local Week = RiftConfig.Week;
                local ServerTimeNow = workspace:GetServerTimeNow();

                if Claimable(Parse(Attribute, Week((math.floor(ServerTimeNow))))) > 0 or tonumber(u128.unclaimedRank) and tonumber(u128.unclaimedRank) > 0 then
                    v165 = true;
                elseif typeof(Attribute) == "string" and Attribute ~= "" then
                    local success, result = pcall(HttpService.JSONDecode, HttpService, Attribute);

                    if success and (typeof(result) == "table" and typeof(result.rk) == "table") then
                        local rk = result.rk;

                        if rk.se == nil or rk.se == RiftRankConfig.SEASON then
                            local v166 = tonumber(rk.rp) or 0;
                            local v167 = typeof(rk.cr) ~= "table" and {} or rk.cr;
                            v165 = false;

                            for _, v in ipairs(RiftRankConfig.MILESTONES) do
                                if v.rp <= v166 and v167[tostring(v.id)] ~= true then
                                    v165 = true;
                                    break;
                                end;
                            end;
                        end;
                    end;
                end;
            else
                v165 = false;
            end;

            local v168;

            if u128.kind == "gloom" then
                v168 = typeof(u37:GetAttribute("GloomClaimable")) == "number";
            else
                v168 = false;
            end;

            local v169;

            if u128.kind == "tower" then
                local Cycle = TowerConfig.Cycle;
                local ServerTimeNow = workspace:GetServerTimeNow();
                local v170 = Cycle((math.floor(ServerTimeNow)));

                if TowerConfig.Claimable(TowerConfig.Parse(u37:GetAttribute(TowerConfig.ATTRIBUTE), v170)) > 0 then
                    v169 = Instance.new("Frame");
                    v169.Name = "Ready";
                    v169.BackgroundTransparency = 1;
                    v169.BorderSizePixel = 0;
                    v169.Parent = v134;
                    v169.BackgroundTransparency = 0;
                    v169.BackgroundColor3 = GameConsole.ACCENT;
                    v169.AnchorPoint = Vector2.new(1, 0);
                    v169.Position = UDim2.new(1, -12, 0, 10);
                    v169.Size = UDim2.fromOffset(10, 10);
                    v169.ZIndex = 6;
                elseif v165 or v168 then
                    v169 = Instance.new("Frame");
                    v169.Name = "Ready";
                    v169.BackgroundTransparency = 1;
                    v169.BorderSizePixel = 0;
                    v169.Parent = v134;
                    v169.BackgroundTransparency = 0;
                    v169.BackgroundColor3 = GameConsole.ACCENT;
                    v169.AnchorPoint = Vector2.new(1, 0);
                    v169.Position = UDim2.new(1, -12, 0, 10);
                    v169.Size = UDim2.fromOffset(10, 10);
                    v169.ZIndex = 6;
                end;
            elseif v165 or v168 then
                v169 = Instance.new("Frame");
                v169.Name = "Ready";
                v169.BackgroundTransparency = 1;
                v169.BorderSizePixel = 0;
                v169.Parent = v134;
                v169.BackgroundTransparency = 0;
                v169.BackgroundColor3 = GameConsole.ACCENT;
                v169.AnchorPoint = Vector2.new(1, 0);
                v169.Position = UDim2.new(1, -12, 0, 10);
                v169.Size = UDim2.fromOffset(10, 10);
                v169.ZIndex = 6;
            end;

            u118[u128.key] = {
                fill = ChatFill,
                strip = Frame5,
                name = v143,
                isBonfire = v130,
                isRookie = v131,
                rookiePill = v132,
                rookieWaiting = v133
            };
            v134.Activated:Connect(function() -- Line: 978
                -- upvalues: GameAudio (ref), u128 (copy), u53 (ref), u55 (ref), u56 (ref), ScrollingFrame2 (ref), u114 (ref)
                GameAudio.Play("TabSwitch");
                local key = u128.key;

                if u53 == key then
                    return;
                end;

                u53 = key;
                u55 = nil;
                u56 = false;
                ScrollingFrame2.CanvasPosition = Vector2.zero;
                u114();
            end);
        end;

        local v171 = false;

        for _, v in entries() do
            if v.upcoming and not (topStrip or v171) then
                v171 = true;
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "ComingUp";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT_SEMI;
                TextLabel3.Text = "COMING UP";
                TextLabel3.TextColor3 = Color3_fromRGB_ret;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.ZIndex = 3;
                TextLabel3.Parent = ScrollingFrame;
                TextLabel3.TextSize = math.max(11, u69.text - 3);
                TextLabel3.Position = UDim2.fromOffset(4, u127 + 4);
                TextLabel3.Size = UDim2.fromOffset(listWidth - 10, u69.text + 6);
                u127 = u127 + (u69.text + 14);
            end;

            card(v);
        end;

        local v172;

        if topStrip then
            v172 = UDim2.fromOffset(u127, 0);
        else
            v172 = UDim2.fromOffset(0, u127);
        end;

        ScrollingFrame.CanvasSize = v172;
        paintCards();
    end;

    local function button(p173: userdata, p174: string, p175: string, p176, p177: number, p178: number, u179: function) -- Line: 999
        -- upvalues: GameConsole (ref), FONT_SEMI (ref), u69 (ref), GameAudio (ref)
        local v180, v181 = GameConsole.PixelButton(p173, p174, p176);
        v180.Selectable = true;
        v180.ZIndex = 4;
        v181.FontFace = FONT_SEMI;
        v181.Text = p175;
        v181.TextSize = u69.text;
        local math_round_ret = math.round(#p175 * u69.text * 0.62 + 48);
        local math_max_ret = math.max(170, math_round_ret);
        v180.Size = UDim2.fromOffset(math_max_ret, u69.button);
        v180.Position = UDim2.fromOffset(p177, p178);
        v180.Activated:Connect(function() -- Line: 1010
            -- upvalues: GameAudio (ref), u179 (copy)
            GameAudio.Play("Click");
            u179();
        end);

        return v180;
    end;

    local function openLantern(p182: string) -- Line: 1017
        -- upvalues: script_Parent (ref), u38 (copy), u36 (copy), u37 (copy)
        local LanternPanel = script_Parent:FindFirstChild("LanternPanel");

        if not LanternPanel then
            return;
        end;

        u38.Close();
        require(LanternPanel).Get(u36, u37).Open(p182);
    end;

    local function renderGift(p183: table, u184: number, u185: number) -- Line: 1026
        -- upvalues: WelcomeGift (ref), u37 (copy), u69 (ref), itemIcon (ref), ScrollingFrame2 (copy), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), TextService (ref), GameConsole (ref), FONT_SEMI (ref), ReplicatedStorage (ref), GameAudio (ref), Color3_fromRGB_ret9 (ref), u68 (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret7 (ref), u55 (ref), u56 (ref), Color3_fromRGB_ret10 (ref), paintTimes (copy)
        local u186 = WelcomeGift.Parse(u37:GetAttribute(WelcomeGift.ATTRIBUTE));

        if not u186 then
            return;
        end;

        local v187 = u69.narrow and 48 or 72;
        local v188 = itemIcon(ScrollingFrame2, p183.icon, 3);
        v188.Position = UDim2.fromOffset(u185, u185);
        v188.Size = UDim2.fromOffset(v187, v187);
        local v189 = u185 + v187 + 14;
        local v190 = u184 - v189;
        local name = p183.name;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Name";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = name;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.ZIndex = 3;
        TextLabel3.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel3);
        TextLabel3.TextSize = u69.head + 6;
        TextLabel3.Position = UDim2.fromOffset(v189, u185);
        TextLabel3.Size = UDim2.fromOffset(v190, u69.head + 10);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "About";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_MEDIUM;
        TextLabel4.Text = "Log in on 7 different days to collect 10 Special Tokens, one gift a day. Days don\'t have to be in a row.";
        TextLabel4.TextColor3 = Color3_fromRGB_ret;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = ScrollingFrame2;
        TextLabel4.TextSize = u69.text;
        TextLabel4.TextWrapped = true;
        TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
        local text = u69.text;
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = "Log in on 7 different days to collect 10 Special Tokens, one gift a day. Days don\'t have to be in a row.";
        GetTextBoundsParams.Font = FONT_MEDIUM;
        GetTextBoundsParams.Size = text;
        GetTextBoundsParams.Width = math.max(1, v190);
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
        local v191;

        if success then
            v191 = math.ceil(result.Y);
        else
            v191 = text * 3;
        end;

        local v192 = v191 + 2;
        TextLabel4.Position = UDim2.fromOffset(v189, u185 + u69.head + 12);
        TextLabel4.Size = UDim2.fromOffset(v190, v192);
        local v193 = math.max(u185 + v187, u185 + u69.head + 12 + v192) + 18;

        local function claimRow(p194: number) -- Line: 1051
            -- upvalues: u186 (copy), GameConsole (ref), ScrollingFrame2 (ref), FONT_SEMI (ref), u69 (ref), u185 (copy), ReplicatedStorage (ref), GameAudio (ref), WelcomeGift (ref), Color3_fromRGB_ret9 (ref), u184 (copy), u68 (ref)
            if u186.unlocked <= u186.claimed then
                if u186.unlocked < #WelcomeGift.DAYS then
                    local TextLabel5 = Instance.new("TextLabel");
                    TextLabel5.Name = "Next";
                    TextLabel5.BackgroundTransparency = 1;
                    TextLabel5.FontFace = FONT_SEMI;
                    TextLabel5.Text = "";
                    TextLabel5.TextColor3 = Color3_fromRGB_ret9;
                    TextLabel5.TextStrokeTransparency = 1;
                    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel5.ZIndex = 3;
                    TextLabel5.Parent = ScrollingFrame2;
                    TextLabel5.TextSize = u69.head;
                    TextLabel5.Position = UDim2.fromOffset(u185, p194);
                    TextLabel5.Size = UDim2.fromOffset(u184 - u185, u69.head + 6);
                    table.insert(u68, {
                        word = "Next gift in ",
                        quiet = true,
                        label = TextLabel5,
                        at = (u186.lastDay + 1) * 86400
                    });
                    p194 = p194 + (u69.head + 10);
                end;

                return p194;
            end;

            local u195, u196 = GameConsole.PixelButton(ScrollingFrame2, "Claim", GameConsole.ACCENT);
            u195.Selectable = true;
            u195.ZIndex = 4;
            u196.FontFace = FONT_SEMI;
            u196.Text = string.format("Claim day %d", u186.claimed + 1);
            u196.TextSize = u69.text;
            local CaptionShadow = u195:FindFirstChild("CaptionShadow");

            if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                CaptionShadow.Visible = false;
            end;

            local UDim2_fromOffset = UDim2.fromOffset;
            local math_round_ret = math.round(#u196.Text * u69.text * 0.62 + 48);
            u195.Size = UDim2_fromOffset(math.max(190, math_round_ret), u69.button);
            u195.Position = UDim2.fromOffset(u185, p194);
            local u197 = false;
            u195.Activated:Connect(function() -- Line: 1065
                -- upvalues: ReplicatedStorage (ref), u197 (ref), GameAudio (ref), u196 (copy), u195 (copy), u186 (ref)
                local Events = ReplicatedStorage:FindFirstChild("Events");

                if Events then
                    Events = Events:FindFirstChild("Events");
                end;

                if not (Events and Events:IsA("RemoteEvent")) then
                    Events = nil;
                end;

                if u197 or not Events then
                    return;
                end;

                GameAudio.Play("DialogConfirm");
                u197 = true;
                u196.Text = "Claiming...";
                Events:FireServer("ClaimGift");
                task.delay(15, function() -- Line: 1073
                    -- upvalues: u197 (ref), u195 (ref), u196 (ref), u186 (ref)
                    if u197 and u195.Parent then
                        u197 = false;
                        u196.Text = string.format("Claim day %d", u186.claimed + 1);
                    end;
                end);
            end);

            return p194 + (u69.button + 8);
        end;

        if u69.narrow then
            v193 = claimRow(v193);
        end;

        local v198 = (u69.narrow or u184 < 640) and 4 or 8;
        local math_floor_ret = math.floor((u184 - u185 - (v198 - 1) * 8) / v198);
        local v199;

        if u69.narrow then
            local math_round_ret = math.round(math_floor_ret * 0.62);
            v199 = math.clamp(math_round_ret, 76, 96);
        else
            local math_round_ret = math.round(math_floor_ret * 1.2);
            v199 = math.clamp(math_round_ret, 84, 140);
        end;

        local v200 = 0;

        for i, v in ipairs(WelcomeGift.DAYS) do
            local v201 = i == #WelcomeGift.DAYS;
            local v202 = v201 and 2 or 1;

            if v198 < v200 + v202 then
                v193 = v193 + (v199 + 8);
                v200 = 0;
            end;

            local v203 = i <= u186.claimed;
            local v204 = not v203 and i <= u186.unlocked;
            local v205;

            if v204 then
                v205 = Color3_fromRGB_ret8;
            elseif v203 then
                v205 = Color3_fromRGB_ret6;
            else
                v205 = Color3_fromRGB_ret7;
            end;

            local v206 = GameConsole.Box("ImageLabel", ScrollingFrame2, "Day" .. i, v205, 0);
            v206.ZIndex = 3;
            local ChatFill = v206:FindFirstChild("ChatFill");

            if ChatFill then
                ChatFill.ZIndex = 3;
            end;

            v206.Position = UDim2.fromOffset(u185 + v200 * (math_floor_ret + 8), v193);
            v206.Size = UDim2.fromOffset(math_floor_ret * v202 + (v202 - 1) * 8, v199);

            if v204 then
                local UIStroke = Instance.new("UIStroke");
                UIStroke.Color = GameConsole.ACCENT;
                UIStroke.Thickness = 3;
                UIStroke.Parent = v206;
            end;

            local v207;

            if v204 then
                v207 = Color3_new_ret;
            else
                v207 = Color3_fromRGB_ret;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Day";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_SEMI;
            TextLabel5.Text = "Day " .. i;
            TextLabel5.TextColor3 = v207;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 5;
            TextLabel5.Parent = v206;
            TextLabel5.TextSize = math.max(12, u69.text - 1);
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel5.Position = UDim2.fromOffset(0, 8);
            TextLabel5.Size = UDim2.new(1, 0, 0, u69.text + 4);
            local math_min_ret = math.min(math_floor_ret, v199);
            local math_round_ret = math.round(math_min_ret * (v201 and 0.5 or 0.42));
            local v208 = itemIcon(v206, WelcomeGift.TOKEN, 5);
            v208.AnchorPoint = Vector2.new(0.5, 0.5);
            v208.Position = UDim2.fromScale(0.5, 0.5);
            v208.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
            local v209;

            if v203 then
                v209 = v;

                for _, descendant in ipairs(v208:GetDescendants()) do
                    if descendant:IsA("ImageLabel") then
                        descendant.ImageTransparency = 0.55;
                    end;
                end;
            else
                v209 = v;
            end;

            local v210;

            if v204 then
                v210 = GameConsole.ACCENT;
            elseif v203 then
                v210 = Color3_fromRGB_ret;
            else
                v210 = Color3_new_ret;
            end;

            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "Amount";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT_SEMI;
            TextLabel6.Text = v203 and "Claimed" or "x" .. v209;
            TextLabel6.TextColor3 = v210;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.ZIndex = 5;
            TextLabel6.Parent = v206;
            TextLabel6.TextSize = math.max(12, u69.text - 1);
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel6.AnchorPoint = Vector2.new(0, 1);
            TextLabel6.Position = UDim2.new(0, 0, 1, -10);
            TextLabel6.Size = UDim2.new(1, 0, 0, u69.text + 4);
            v200 = v200 + v202;
        end;

        local v211 = v193 + v199 + 18;

        if not u69.narrow then
            v211 = claimRow(v211);
        end;

        if u55 then
            local v212;

            if u56 then
                v212 = Color3_new_ret;
            else
                v212 = Color3_fromRGB_ret10;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Notice";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_MEDIUM;
            TextLabel5.Text = u55;
            TextLabel5.TextColor3 = v212;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 3;
            TextLabel5.Parent = ScrollingFrame2;
            TextLabel5.TextSize = u69.text;
            TextLabel5.TextWrapped = true;
            TextLabel5.Position = UDim2.fromOffset(u185, v211);
            TextLabel5.Size = UDim2.fromOffset(u184 - u185, u69.text * 2 + 4);
            v211 = v211 + (u69.text * 2 + 8);
        end;

        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, v211 + u185);
        paintTimes();
    end;

    local function addPixelFocusRing(p213: userdata, p214: number) -- Line: 1165
        -- upvalues: Color3_fromRGB_ret32 (ref)
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "FocusRing";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = p213;
        Frame5.Size = UDim2.fromScale(1, 1);
        Frame5.ZIndex = p214;
        Frame5.Visible = false;
        local v215 = {
            {
                pos = UDim2.fromOffset(0, 0),
                size = UDim2.new(1, 0, 0, 2)
            },
            {
                pos = UDim2.new(0, 0, 1, -2),
                size = UDim2.new(1, 0, 0, 2)
            },
            {
                pos = UDim2.fromOffset(0, 0),
                size = UDim2.new(0, 2, 1, 0)
            },
            {
                pos = UDim2.new(1, -2, 0, 0),
                size = UDim2.new(0, 2, 1, 0)
            }
        };

        for i, v in ipairs(v215) do
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "E" .. i;
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = Frame5;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = Color3_fromRGB_ret32;
            Frame6.Position = v.pos;
            Frame6.Size = v.size;
            Frame6.ZIndex = p214;
        end;

        p213.SelectionGained:Connect(function() -- Line: 1184
            -- upvalues: Frame5 (copy)
            Frame5.Visible = true;
        end);
        p213.SelectionLost:Connect(function() -- Line: 1185
            -- upvalues: Frame5 (copy)
            Frame5.Visible = false;
        end);
    end;

    local function drawPadlock(p216: userdata, p217: number, p218: number, p219, p220: number) -- Line: 1188
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Padlock";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = p216;
        Frame5.Position = UDim2.fromOffset(p217, p218);
        Frame5.Size = UDim2.fromOffset(8, 9);
        Frame5.ZIndex = p220;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "ArchTop";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.Parent = Frame5;
        Frame6.BackgroundTransparency = 0;
        Frame6.BackgroundColor3 = p219;
        Frame6.Position = UDim2.fromOffset(2, 0);
        Frame6.Size = UDim2.fromOffset(4, 1);
        Frame6.ZIndex = p220;
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "ArchL";
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;
        Frame7.Parent = Frame5;
        Frame7.BackgroundTransparency = 0;
        Frame7.BackgroundColor3 = p219;
        Frame7.Position = UDim2.fromOffset(1, 1);
        Frame7.Size = UDim2.fromOffset(1, 3);
        Frame7.ZIndex = p220;
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "ArchR";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.Parent = Frame5;
        Frame8.BackgroundTransparency = 0;
        Frame8.BackgroundColor3 = p219;
        Frame8.Position = UDim2.fromOffset(6, 1);
        Frame8.Size = UDim2.fromOffset(1, 3);
        Frame8.ZIndex = p220;
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Body";
        Frame9.BackgroundTransparency = 1;
        Frame9.BorderSizePixel = 0;
        Frame9.Parent = Frame5;
        Frame9.BackgroundTransparency = 0;
        Frame9.BackgroundColor3 = p219;
        Frame9.Position = UDim2.fromOffset(0, 4);
        Frame9.Size = UDim2.fromOffset(8, 5);
        Frame9.ZIndex = p220;
    end;

    local function drawCheckmark(p221: userdata, p222: number, p223: number, p224, p225: number) -- Line: 1219
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Check";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = p221;
        Frame5.Position = UDim2.fromOffset(p222, p223);
        Frame5.Size = UDim2.fromOffset(9, 8);
        Frame5.ZIndex = p225;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Seg1";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.Parent = Frame5;
        Frame6.BackgroundTransparency = 0;
        Frame6.BackgroundColor3 = p224;
        Frame6.Position = UDim2.fromOffset(0, 4);
        Frame6.Size = UDim2.fromOffset(4, 2);
        Frame6.Rotation = 45;
        Frame6.ZIndex = p225;
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Seg2";
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;
        Frame7.Parent = Frame5;
        Frame7.BackgroundTransparency = 0;
        Frame7.BackgroundColor3 = p224;
        Frame7.Position = UDim2.fromOffset(2, 3);
        Frame7.Size = UDim2.fromOffset(7, 2);
        Frame7.Rotation = -45;
        Frame7.ZIndex = p225;
    end;

    local function compactAmount(p226: number) -- Line: 1240
        if p226 >= 1000000 then
            return string.format("%.1fM", p226 / 1000000):gsub("%.0M$", "M");
        end;

        if p226 >= 1000 then
            return string.format("%.1fk", p226 / 1000):gsub("%.0k$", "k");
        end;

        local math_floor_ret = math.floor(p226);

        return tostring(math_floor_ret);
    end;

    local function shortRewardName(p227: number) -- Line: 1249
        -- upvalues: ItemAtlas (ref)
        if p227 == 242 then
            return "WL";
        end;

        if p227 == 112 then
            return "Gems";
        end;

        if p227 == 9508 then
            return "Lun";
        end;

        if p227 == 1488 then
            return "XP";
        end;

        if p227 == 5156 then
            return "Phoenix";
        end;

        if p227 == 14736 then
            return "Bronze";
        end;

        if p227 == 14740 then
            return "Gold";
        end;

        if p227 == 14744 then
            return "Emerald";
        end;

        if p227 == 4585 then
            return "Pepper";
        end;

        if p227 == 5667 then
            return "LGrid";
        end;

        if p227 == 4618 then
            return "Oven";
        end;

        if p227 == 822 then
            return "Water";
        end;

        if p227 == 2914 then
            return "Worm";
        end;

        if p227 == 3710 then
            return "Goggles";
        end;

        if p227 == 3720 then
            return "Jar";
        end;

        if p227 == 17010 then
            return "Guide";
        end;

        local v228 = ItemAtlas[p227];

        if not v228 or typeof(v228.name) ~= "string" then
            return "Item";
        end;

        local string_split_ret = string.split(v228.name, " ");

        return string_split_ret[#string_split_ret] or v228.name;
    end;

    local function resolveRookieSnapshot(p229: table) -- Line: 1274
        -- upvalues: RookiePathConfig (ref), u37 (copy)
        if typeof(p229.rookie) == "table" and (typeof(p229.rookie.missions) == "table" and #p229.rookie.missions > 0) then
            return p229.rookie;
        end;

        if typeof(p229.rookie) == "table" and p229.rookie.loading == true then
            return p229.rookie;
        end;

        local v230 = RookiePathConfig.Decode(u37:GetAttribute(RookiePathConfig.ATTR));

        if not v230 then
            local v231 = {
                active = true,
                done = false,
                unlockedDays = 1,
                claimedCount = 0,
                waitingCount = 0,
                capstoneProgress = 0,
                capstoneClaimed = false,
                capstoneReady = false,
                loading = u37:GetAttribute("InventoryReady") ~= true,
                totalDays = RookiePathConfig.TOTAL_DAYS
            };
            local NextUnlockAt = RookiePathConfig.NextUnlockAt;
            local ServerTimeNow = workspace:GetServerTimeNow();
            v231.nextUnlockAt = NextUnlockAt((math.floor(ServerTimeNow)));
            v231.totalMissions = RookiePathConfig.TOTAL_MISSIONS;
            v231.capstoneKey = RookiePathConfig.CAPSTONE_KEY;
            v231.capstoneGoal = RookiePathConfig.CAPSTONE_GOAL;
            v231.capstonePetId = RookiePathConfig.CAPSTONE_PET_ID;
            v231.capstoneRequiresDay7 = RookiePathConfig.CAPSTONE_REQUIRES_DAY7;
            v231.missions = {};

            return v231;
        end;

        local Attribute = u37:GetAttribute("DungeonLevel");
        local v232;

        if typeof(Attribute) == "number" then
            local math_floor_ret = math.floor(Attribute);
            v232 = math.max(0, math_floor_ret);
        else
            v232 = 0;
        end;

        local v233 = RookiePathConfig.ClaimedCount(v230);
        local v234 = RookiePathConfig.WaitingCount(v230, v232);
        local v235 = RookiePathConfig.NonCapstoneDone(v230, v232);
        local v236 = RookiePathConfig.Mission(RookiePathConfig.CAPSTONE_KEY);
        local v237 = {};

        for _, v in ipairs(RookiePathConfig.MISSIONS) do
            local v238 = RookiePathConfig.MissionProgress(v230, v, v232);
            local v239 = v230.c[v.key] == true;
            local v240 = RookiePathConfig.IsMissionUnlocked(v230, v);
            local v241 = {
                key = v.key,
                day = v.day,
                slot = v.slot,
                kind = v.kind,
                title = v.title,
                hint = v.hint,
                goal = v.goal,
                progress = math.min(v.goal, v238),
                rawProgress = v238,
                unlocked = v240,
                dayUnlocked = v.day <= v230.u,
                completed = v239 or v.goal <= v238,
                claimed = v239
            };
            v241.claimable = v240 and not v239 and v.goal <= v238;
            v241.capstone = v.capstone == true;
            v241.goAction = v.goAction;
            v241.goLabel = v.goLabel;
            v241.guideSteps = v.guideSteps;
            v241.kitSummary = v.kitSummary;
            v241.kitTag = v.kitTag;
            v241.kitIcon = v.kitIcon;
            v241.kitLabel = v.kitLabel;
            v241.rewards = v.rewards;
            table.insert(v237, v241);
        end;

        local v242 = {
            loading = false,
            active = v233 < RookiePathConfig.TOTAL_MISSIONS,
            done = RookiePathConfig.TOTAL_MISSIONS <= v233,
            unlockedDays = v230.u,
            totalDays = RookiePathConfig.TOTAL_DAYS
        };
        local v243;

        if v230.u < RookiePathConfig.TOTAL_DAYS then
            local NextUnlockAt = RookiePathConfig.NextUnlockAt;
            local ServerTimeNow = workspace:GetServerTimeNow();
            v243 = NextUnlockAt((math.floor(ServerTimeNow)));
        else
            v243 = 0;
        end;

        v242.nextUnlockAt = v243;
        v242.claimedCount = v233;
        v242.totalMissions = RookiePathConfig.TOTAL_MISSIONS;
        v242.waitingCount = v234;
        v242.capstoneKey = RookiePathConfig.CAPSTONE_KEY;
        v242.capstoneGoal = RookiePathConfig.CAPSTONE_GOAL;
        v242.capstoneProgress = math.min(RookiePathConfig.CAPSTONE_GOAL, v235);
        v242.capstonePetId = RookiePathConfig.CAPSTONE_PET_ID;
        v242.capstoneRequiresDay7 = RookiePathConfig.CAPSTONE_REQUIRES_DAY7;
        v242.capstoneClaimed = v230.c[RookiePathConfig.CAPSTONE_KEY] == true;
        local v244;

        if v236 == nil then
            v244 = false;
        else
            v244 = RookiePathConfig.IsClaimable(v230, v236, v232);
        end;

        v242.capstoneReady = v244;
        v242.missions = v237;

        return v242;
    end;

    local function renderRookie(p245: table, p246: number, p247: number) -- Line: 1362
        -- upvalues: resolveRookieSnapshot (copy), ScreenGui (copy), u69 (ref), ScrollingFrame2 (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref), RookiePathConfig (ref), u61 (ref), ReplicatedStorage (ref), u62 (copy), GameAudio (ref), Color3_fromRGB_ret29 (ref), Color3_fromRGB_ret31 (ref), Color3_fromRGB_ret30 (ref), FONT (ref), Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret15 (ref), addPixelFocusRing (copy), itemIcon (ref), Color3_fromRGB_ret18 (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret27 (ref), drawCheckmark (copy), Color3_fromRGB_ret28 (ref), u65 (ref), u114 (ref), AssetImages (ref), Color3_new_ret (ref), InventoryChrome (ref), u68 (ref), Color3_fromRGB_ret14 (ref), GameConsole (ref), Color3_fromRGB_ret16 (ref), TextService (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret22 (ref), Color3_fromRGB_ret25 (ref), Color3_fromRGB_ret26 (ref), Color3_fromRGB_ret24 (ref), Color3_fromRGB_ret23 (ref), drawPadlock (copy), u55 (ref), u56 (ref), Color3_fromRGB_ret10 (ref), compactAmount (copy), shortRewardName (copy), u3 (ref), Color3_fromRGB_ret19 (ref), u63 (copy), u64 (copy), Color3_fromRGB_ret20 (ref), script_Parent (ref), u38 (copy), u36 (copy), u37 (copy), Color3_fromRGB_ret21 (ref), u49 (ref), paintTimes (copy)
        local v248 = resolveRookieSnapshot(p245);
        local math_max_ret = math.max(220, p246 - p247);
        local AbsoluteSize = ScreenGui.AbsoluteSize;
        local u249 = not u69.topStrip and u69.compact and AbsoluteSize.Y < 480;
        local v250;

        if AbsoluteSize.X >= 960 then
            v250 = AbsoluteSize.Y >= 480;
        else
            v250 = false;
        end;

        local v251 = math_max_ret < 420;
        local math_max_ret2 = math.max(44, u69.button);

        if v248.loading == true then
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "RookieLoading";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = ScrollingFrame2;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = Color3_fromRGB_ret3;
            Frame5.BorderSizePixel = 2;
            Frame5.BorderMode = Enum.BorderMode.Inset;
            Frame5.BorderColor3 = Color3_fromRGB_ret13;
            Frame5.Position = UDim2.fromOffset(p247, p247);
            Frame5.Size = UDim2.fromOffset(math_max_ret, 64);
            Frame5.ZIndex = 3;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "LoadingText";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_SEMI;
            TextLabel3.Text = "Loading Rookie Path progress...";
            TextLabel3.TextColor3 = Color3_fromRGB_ret;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.ZIndex = 4;
            TextLabel3.Parent = Frame5;
            TextLabel3.TextSize = u69.text;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.Size = UDim2.fromScale(1, 1);
            ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, p247 + 64 + p247);

            return;
        end;

        local v252 = tonumber(v248.unlockedDays) or 1;
        local math_clamp_ret = math.clamp(v252, 1, RookiePathConfig.TOTAL_DAYS);
        local v253 = tonumber(v248.totalDays) or RookiePathConfig.TOTAL_DAYS;
        local v254 = tonumber(v248.nextUnlockAt) or 0;
        local v255 = tonumber(v248.claimedCount) or 0;
        local v256 = tonumber(v248.totalMissions) or RookiePathConfig.TOTAL_MISSIONS;
        local u257 = tostring(v248.capstoneKey or RookiePathConfig.CAPSTONE_KEY);
        local v258 = tonumber(v248.capstoneGoal) or RookiePathConfig.CAPSTONE_GOAL;
        local v259 = tonumber(v248.capstoneProgress) or 0;
        local math_clamp_ret2 = math.clamp(v259, 0, v258);
        local u260 = tonumber(v248.capstonePetId) or RookiePathConfig.CAPSTONE_PET_ID;
        local v261 = v248.capstoneRequiresDay7 == true;
        local u262 = v248.capstoneClaimed == true;
        local v263 = v248.capstoneReady == true;
        local v264 = typeof(v248.missions) ~= "table" and {} or v248.missions;
        local v265 = p247;
        local u266 = {};

        for i = 1, v253 do
            u266[i] = {};
            local _ = i;
        end;

        for _, v in ipairs(v264) do
            local v267 = tonumber(v.day) or 1;

            if u266[v267] then
                table.insert(u266[v267], v);
            end;
        end;

        if u61 == nil or (u61 < 1 or v253 < u61) then
            local v268 = nil;
            local v269 = nil;

            for i = 1, math_clamp_ret do
                local v270 = i;

                for _, v in ipairs(u266[i] or {}) do
                    if v.claimable then
                        v268 = v268 or v270;
                    end;

                    if not (v.claimed or v269) then
                        v269 = v270;
                    end;
                end;
            end;

            u61 = v268 or (v269 or math_clamp_ret);
        end;

        local math_clamp_ret3 = math.clamp(u61, 1, v253);
        u61 = math_clamp_ret3;

        local function fireClaim(u271: string, u272: userdata, u273: userdata, u274: string) -- Line: 1429
            -- upvalues: ReplicatedStorage (ref), u62 (ref), GameAudio (ref)
            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:FindFirstChild("Events");
            end;

            if not (Events and Events:IsA("RemoteEvent")) then
                Events = nil;
            end;

            if u62[u271] or not Events then
                return;
            end;

            u62[u271] = true;
            GameAudio.Play("DialogConfirm");
            u273.Text = "Claiming...";
            u272.Interactable = false;
            u272.ImageTransparency = 0.2;
            Events:FireServer("ClaimRookie", u271);
            task.delay(10, function() -- Line: 1438
                -- upvalues: u62 (ref), u271 (copy), u272 (copy), u273 (copy), u274 (copy)
                if u62[u271] then
                    u62[u271] = nil;

                    if u272.Parent then
                        u272.Interactable = true;
                        u272.ImageTransparency = 0;
                        u273.Text = u274;
                    end;
                end;
            end);
        end;

        local function makeProgressBar(p275: userdata, p276: string, p277: number, p278: number, p279: number, p280: number, p281: number, p282: boolean, p283: number) -- Line: 1450
            -- upvalues: Color3_fromRGB_ret29 (ref), Color3_fromRGB_ret31 (ref), Color3_fromRGB_ret30 (ref)
            local Frame5 = Instance.new("Frame");
            Frame5.Name = p276;
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = p275;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = Color3_fromRGB_ret29;
            Frame5.Position = UDim2.fromOffset(p277, p278);
            Frame5.Size = UDim2.fromOffset(math.max(20, p279), p280);
            Frame5.ZIndex = p283;
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Fill";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = Frame5;
            Frame6.BackgroundTransparency = 0;
            local v284;

            if p282 then
                v284 = Color3_fromRGB_ret31;
            else
                v284 = Color3_fromRGB_ret30;
            end;

            Frame6.BackgroundColor3 = v284;
            Frame6.Size = UDim2.fromScale(math.clamp(p281, 0, 1), 1);
            Frame6.ZIndex = p283 + 1;
        end;

        local function makeStatusChip(p285: userdata, p286: string, p287: string, p288, p289, p290, p291: number, p292: number, p293: number, p294: number, p295: number) -- Line: 1464
            -- upvalues: FONT (ref), u69 (ref), u249 (copy)
            local Frame5 = Instance.new("Frame");
            Frame5.Name = p286;
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = p285;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = p288;
            Frame5.Position = UDim2.fromOffset(p291, p292);
            Frame5.Size = UDim2.fromOffset(p293, p294);
            Frame5.ZIndex = p295;

            if p290 then
                Frame5.BorderSizePixel = 2;
                Frame5.BorderMode = Enum.BorderMode.Inset;
                Frame5.BorderColor3 = p290;
            end;

            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Text";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT;
            TextLabel3.Text = p287;
            TextLabel3.TextColor3 = p289;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.ZIndex = p295 + 1;
            TextLabel3.Parent = Frame5;
            TextLabel3.TextSize = math.max(12, u69.text - (u249 and 2 or 1));
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.Position = UDim2.fromOffset(4, 0);
            TextLabel3.Size = UDim2.new(1, -8, 1, 0);
        end;

        local function makePhoenixPortrait(p296: userdata, p297: number, p298: number, p299: number, p300: number) -- Line: 1485
            -- upvalues: Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret15 (ref), addPixelFocusRing (ref), itemIcon (ref), u260 (copy), Color3_fromRGB_ret18 (ref), Color3_fromRGB_ret9 (ref), FONT (ref), u262 (copy), Color3_fromRGB_ret27 (ref), drawCheckmark (ref), Color3_fromRGB_ret28 (ref), GameAudio (ref), u65 (ref), u114 (ref)
            local ImageButton = Instance.new("ImageButton");
            ImageButton.Name = "PhoenixTile";
            ImageButton.BackgroundTransparency = 0;
            ImageButton.BackgroundColor3 = Color3_fromRGB_ret17;
            ImageButton.AutoButtonColor = false;
            ImageButton.BorderSizePixel = 2;
            ImageButton.BorderMode = Enum.BorderMode.Inset;
            ImageButton.BorderColor3 = Color3_fromRGB_ret15;
            ImageButton.Position = UDim2.fromOffset(p297, p298);
            ImageButton.Size = UDim2.fromOffset(p299, p299);
            ImageButton.Selectable = true;
            ImageButton.ZIndex = p300;
            ImageButton.Parent = p296;
            addPixelFocusRing(ImageButton, p300 + 4);
            local v301 = p299 >= 52 and 5 or 4;
            local v302 = itemIcon(ImageButton, u260, p300 + 1);
            v302.Position = UDim2.fromOffset(v301, v301 - 2);
            v302.Size = UDim2.fromOffset(p299 - v301 * 2, p299 - v301 * 2);
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Bound";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = ImageButton;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = Color3_fromRGB_ret18;
            Frame5.AnchorPoint = Vector2.new(0.5, 1);
            Frame5.Position = UDim2.new(0.5, 0, 1, -2);
            Frame5.Size = UDim2.new(1, -4, 0, 12);
            Frame5.ZIndex = p300 + 2;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Text";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT;
            TextLabel3.Text = "BOUND";
            TextLabel3.TextColor3 = Color3_fromRGB_ret9;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.ZIndex = p300 + 3;
            TextLabel3.Parent = Frame5;
            TextLabel3.TextSize = 9;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.Size = UDim2.fromScale(1, 1);

            if u262 then
                local Frame6 = Instance.new("Frame");
                Frame6.Name = "DoneMark";
                Frame6.BackgroundTransparency = 1;
                Frame6.BorderSizePixel = 0;
                Frame6.Parent = ImageButton;
                Frame6.BackgroundTransparency = 0;
                Frame6.BackgroundColor3 = Color3_fromRGB_ret27;
                Frame6.AnchorPoint = Vector2.new(1, 0);
                Frame6.Position = UDim2.new(1, -2, 0, 2);
                Frame6.Size = UDim2.fromOffset(14, 14);
                Frame6.ZIndex = p300 + 3;
                drawCheckmark(Frame6, 2, 3, Color3_fromRGB_ret28, p300 + 4);
            end;

            ImageButton.Activated:Connect(function() -- Line: 1526
                -- upvalues: GameAudio (ref), u65 (ref), u114 (ref)
                GameAudio.Play("InventorySelect");
                u65 = not u65;
                u114();
            end);
        end;

        local v303 = 1;
        local v304;

        if u249 then
            local math_floor_ret = math.floor((math_max_ret - 6) * 0.44);
            local v305 = math_max_ret - math_floor_ret - 6;
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "RookieHeader";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = ScrollingFrame2;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = Color3_fromRGB_ret3;
            Frame5.BorderSizePixel = 2;
            Frame5.BorderMode = Enum.BorderMode.Inset;
            Frame5.BorderColor3 = Color3_fromRGB_ret13;
            Frame5.Position = UDim2.fromOffset(p247, v265);
            Frame5.Size = UDim2.fromOffset(math_floor_ret, 66);
            Frame5.ZIndex = 3;
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Icon";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = Frame5;
            Frame6.ZIndex = 4;
            local ImageLabel2 = Instance.new("ImageLabel");
            ImageLabel2.Name = "Image";
            ImageLabel2.BackgroundTransparency = 1;
            ImageLabel2.Image = AssetImages.Get("starlight_crest.png");
            ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel2.Size = UDim2.fromScale(1, 1);
            ImageLabel2.ZIndex = 4;
            ImageLabel2.Parent = Frame6;
            Frame6.Position = UDim2.fromOffset(8, 7);
            Frame6.Size = UDim2.fromOffset(20, 20);
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Title";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT;
            TextLabel3.Text = "Rookie Path";
            TextLabel3.TextColor3 = Color3_new_ret;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.ZIndex = 4;
            TextLabel3.Parent = Frame5;
            InventoryChrome.Shadow(TextLabel3);
            TextLabel3.TextSize = 13;
            TextLabel3.Position = UDim2.fromOffset(32, 7);
            TextLabel3.Size = UDim2.fromOffset(math_floor_ret - 92, 20);
            local string_format_ret = string.format("%d/%d", v255, v256);
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Count";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT;
            TextLabel4.Text = string_format_ret;
            TextLabel4.TextColor3 = Color3_fromRGB_ret9;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.ZIndex = 4;
            TextLabel4.Parent = Frame5;
            TextLabel4.TextSize = 13;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel4.Position = UDim2.fromOffset(math_floor_ret - 60, 7);
            TextLabel4.Size = UDim2.fromOffset(52, 20);
            makeProgressBar(Frame5, "Prog", 8, 31, math_floor_ret - 16, 8, v255 / math.max(1, v256), v256 <= v255, 4);
            local v306;

            if math_clamp_ret < v253 then
                v306 = Color3_fromRGB_ret9;
            else
                v306 = Color3_fromRGB_ret28;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Timer";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_SEMI;
            TextLabel5.Text = "";
            TextLabel5.TextColor3 = v306;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 4;
            TextLabel5.Parent = Frame5;
            TextLabel5.TextSize = 11;
            TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel5.Position = UDim2.fromOffset(8, 43);
            TextLabel5.Size = UDim2.fromOffset(math_floor_ret - 16, 16);

            if math_clamp_ret < v253 and v254 > 0 then
                local v307 = {
                    quiet = true,
                    label = TextLabel5,
                    at = v254,
                    word = string.format("Day %d in ", math_clamp_ret + 1)
                };
                table.insert(u68, v307);
            else
                TextLabel5.Text = "All 7 days unlocked";
            end;

            local Frame7 = Instance.new("Frame");
            Frame7.Name = "CapstoneStrip";
            Frame7.BackgroundTransparency = 1;
            Frame7.BorderSizePixel = 0;
            Frame7.Parent = ScrollingFrame2;
            Frame7.BackgroundTransparency = 0;
            Frame7.BackgroundColor3 = Color3_fromRGB_ret14;
            Frame7.BorderSizePixel = 2;
            Frame7.BorderMode = Enum.BorderMode.Inset;
            local v308;

            if v263 then
                v308 = GameConsole.ACCENT;
            else
                v308 = Color3_fromRGB_ret15;
            end;

            Frame7.BorderColor3 = v308;
            Frame7.Position = UDim2.fromOffset(p247 + math_floor_ret + 6, v265);
            Frame7.Size = UDim2.fromOffset(v305, 66);
            Frame7.ZIndex = 3;
            makePhoenixPortrait(Frame7, 8, 11, 44, 4);
            local v309 = v263 and 86 or 72;
            local math_max_ret3 = math.max(60, v305 - 58 - v309 - 12);
            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "CapTitle";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT;
            TextLabel6.Text = "Dragon of Phoenix";
            TextLabel6.TextColor3 = Color3_new_ret;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.ZIndex = 4;
            TextLabel6.Parent = Frame7;
            InventoryChrome.Shadow(TextLabel6);
            TextLabel6.TextSize = 12;
            TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel6.Position = UDim2.fromOffset(58, 8);
            TextLabel6.Size = UDim2.fromOffset(math_max_ret3, 17);
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "CapRole";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_SEMI;
            TextLabel7.Text = "4-STAR · Fire Mender";
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.ZIndex = 4;
            TextLabel7.Parent = Frame7;
            TextLabel7.TextSize = 10;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.Position = UDim2.fromOffset(58, 25);
            TextLabel7.Size = UDim2.fromOffset(math_max_ret3, 14);
            makeProgressBar(Frame7, "CapBar", 58, 43, math_max_ret3, 7, math_clamp_ret2 / math.max(1, v258), v258 <= math_clamp_ret2, 4);
            local v310 = v305 - v309 - 8;

            if v263 then
                local u311, u312 = GameConsole.PixelButton(Frame7, "ClaimCapstone", GameConsole.ACCENT);
                u311.Selectable = true;
                u311.SelectionOrder = v303;
                v303 = v303 + 1;
                u311.ZIndex = 6;
                u311.Position = UDim2.fromOffset(v310, 11);
                u311.Size = UDim2.fromOffset(v309, 44);
                addPixelFocusRing(u311, 8);
                u312.FontFace = FONT;
                u312.Text = u62[u257] and "Claiming..." or "Claim";
                u312.TextSize = 13;
                local CaptionShadow = u311:FindFirstChild("CaptionShadow");

                if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                    CaptionShadow.Visible = false;
                end;

                if u62[u257] then
                    u311.Interactable = false;
                    u311.ImageTransparency = 0.2;
                end;

                u311.Activated:Connect(function() -- Line: 1620
                    -- upvalues: fireClaim (copy), u257 (copy), u311 (copy), u312 (copy)
                    fireClaim(u257, u311, u312, "Claim");
                end);
            elseif u262 then
                makeStatusChip(Frame7, "CapDone", "Claimed", Color3_fromRGB_ret27, Color3_fromRGB_ret28, nil, v310, 11, v309, 44, 4);
            elseif v258 <= math_clamp_ret2 and v261 then
                makeStatusChip(Frame7, "CapWait", "Day 7", Color3_fromRGB_ret17, Color3_fromRGB_ret9, nil, v310, 11, v309, 44, 4);
            else
                makeStatusChip(Frame7, "CapCount", string.format("%d / %d", math_clamp_ret2, v258), Color3_fromRGB_ret17, Color3_fromRGB_ret9, nil, v310, 11, v309, 44, 4);
            end;

            v304 = v265 + 72;
        else
            local v313 = v251 and 66 or 68;
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "RookieHeader";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = ScrollingFrame2;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = Color3_fromRGB_ret3;
            Frame5.BorderSizePixel = 2;
            Frame5.BorderMode = Enum.BorderMode.Inset;
            Frame5.BorderColor3 = Color3_fromRGB_ret13;
            Frame5.Position = UDim2.fromOffset(p247, v265);
            Frame5.Size = UDim2.fromOffset(math_max_ret, v313);
            Frame5.ZIndex = 3;

            if v251 then
                local Frame6 = Instance.new("Frame");
                Frame6.Name = "Icon";
                Frame6.BackgroundTransparency = 1;
                Frame6.BorderSizePixel = 0;
                Frame6.Parent = Frame5;
                Frame6.ZIndex = 4;
                local ImageLabel2 = Instance.new("ImageLabel");
                ImageLabel2.Name = "Image";
                ImageLabel2.BackgroundTransparency = 1;
                ImageLabel2.Image = AssetImages.Get("starlight_crest.png");
                ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
                ImageLabel2.Size = UDim2.fromScale(1, 1);
                ImageLabel2.ZIndex = 4;
                ImageLabel2.Parent = Frame6;
                Frame6.Position = UDim2.fromOffset(10, 8);
                Frame6.Size = UDim2.fromOffset(22, 22);
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Title";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT;
                TextLabel3.Text = "Rookie Path";
                TextLabel3.TextColor3 = Color3_new_ret;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.ZIndex = 4;
                TextLabel3.Parent = Frame5;
                InventoryChrome.Shadow(TextLabel3);
                TextLabel3.TextSize = u69.head;
                TextLabel3.Position = UDim2.fromOffset(38, 7);
                TextLabel3.Size = UDim2.fromOffset(math_max_ret - 134, 24);
                local string_format_ret = string.format("%d / %d", v255, v256);
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Count";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT;
                TextLabel4.Text = string_format_ret;
                TextLabel4.TextColor3 = Color3_fromRGB_ret9;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = Frame5;
                TextLabel4.TextSize = u69.text;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel4.Position = UDim2.fromOffset(math_max_ret - 92, 8);
                TextLabel4.Size = UDim2.fromOffset(82, 22);
                makeProgressBar(Frame5, "Prog", 10, 34, math_max_ret - 20, 8, v255 / math.max(1, v256), v256 <= v255, 4);
                local v314;

                if math_clamp_ret < v253 then
                    v314 = Color3_fromRGB_ret9;
                else
                    v314 = Color3_fromRGB_ret;
                end;

                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "Timer";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT_SEMI;
                TextLabel5.Text = "";
                TextLabel5.TextColor3 = v314;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.ZIndex = 4;
                TextLabel5.Parent = Frame5;
                TextLabel5.TextSize = math.max(11, u69.text - 2);
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.Position = UDim2.fromOffset(10, 45);
                TextLabel5.Size = UDim2.fromOffset(math_max_ret - 20, 16);

                if math_clamp_ret < v253 and v254 > 0 then
                    local v315 = {
                        quiet = true,
                        label = TextLabel5,
                        at = v254,
                        word = string.format("Day %d unlocks in ", math_clamp_ret + 1)
                    };
                    table.insert(u68, v315);
                else
                    TextLabel5.Text = "7-day starter road · All days open";
                end;
            else
                local Frame6 = Instance.new("Frame");
                Frame6.Name = "Icon";
                Frame6.BackgroundTransparency = 1;
                Frame6.BorderSizePixel = 0;
                Frame6.Parent = Frame5;
                Frame6.ZIndex = 4;
                local ImageLabel2 = Instance.new("ImageLabel");
                ImageLabel2.Name = "Image";
                ImageLabel2.BackgroundTransparency = 1;
                ImageLabel2.Image = AssetImages.Get("starlight_crest.png");
                ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
                ImageLabel2.Size = UDim2.fromScale(1, 1);
                ImageLabel2.ZIndex = 4;
                ImageLabel2.Parent = Frame6;
                Frame6.Position = UDim2.fromOffset(12, 14);
                Frame6.Size = UDim2.fromOffset(40, 40);
                local math_round_ret = math.round(math_max_ret * 0.31);
                local math_clamp_ret4 = math.clamp(math_round_ret, 174, 232);
                local math_max_ret3 = math.max(120, math_max_ret - 62 - math_clamp_ret4 - 18);
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Title";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT;
                TextLabel3.Text = "Rookie Path";
                TextLabel3.TextColor3 = Color3_new_ret;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.ZIndex = 4;
                TextLabel3.Parent = Frame5;
                InventoryChrome.Shadow(TextLabel3);
                TextLabel3.TextSize = u69.head + 3;
                TextLabel3.Position = UDim2.fromOffset(62, 10);
                TextLabel3.Size = UDim2.fromOffset(math_max_ret3, u69.head + 6);
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Subtitle";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_SEMI;
                TextLabel4.Text = "7-day starter road. Each day funds the tools for the next.";
                TextLabel4.TextColor3 = Color3_fromRGB_ret;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = Frame5;
                TextLabel4.TextSize = math.max(11, u69.text - 2);
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.Position = UDim2.fromOffset(62, 38);
                TextLabel4.Size = UDim2.fromOffset(math_max_ret3, 18);
                local v316 = math_max_ret - math_clamp_ret4 - 12;
                local string_format_ret = string.format("%d / %d Missions", v255, v256);
                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "Count";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT;
                TextLabel5.Text = string_format_ret;
                TextLabel5.TextColor3 = Color3_fromRGB_ret9;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.ZIndex = 4;
                TextLabel5.Parent = Frame5;
                TextLabel5.TextSize = u69.text;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel5.Position = UDim2.fromOffset(v316, 8);
                TextLabel5.Size = UDim2.fromOffset(math_clamp_ret4, 20);
                makeProgressBar(Frame5, "Prog", v316, 31, math_clamp_ret4, 10, v255 / math.max(1, v256), v256 <= v255, 4);
                local v317;

                if math_clamp_ret < v253 then
                    v317 = Color3_fromRGB_ret9;
                else
                    v317 = Color3_fromRGB_ret28;
                end;

                local TextLabel6 = Instance.new("TextLabel");
                TextLabel6.Name = "Timer";
                TextLabel6.BackgroundTransparency = 1;
                TextLabel6.FontFace = FONT_SEMI;
                TextLabel6.Text = "";
                TextLabel6.TextColor3 = v317;
                TextLabel6.TextStrokeTransparency = 1;
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel6.ZIndex = 4;
                TextLabel6.Parent = Frame5;
                TextLabel6.TextSize = math.max(11, u69.text - 3);
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel6.Position = UDim2.fromOffset(v316, 44);
                TextLabel6.Size = UDim2.fromOffset(math_clamp_ret4, 16);

                if math_clamp_ret < v253 and v254 > 0 then
                    local v318 = {
                        quiet = true,
                        label = TextLabel6,
                        at = v254,
                        word = string.format("Day %d unlocks in ", math_clamp_ret + 1)
                    };
                    table.insert(u68, v318);
                else
                    TextLabel6.Text = "All 7 days unlocked";
                end;
            end;

            local v319 = v265 + (v313 + 8);
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "CapstoneStrip";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = ScrollingFrame2;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = Color3_fromRGB_ret14;
            Frame6.BorderSizePixel = 2;
            Frame6.BorderMode = Enum.BorderMode.Inset;
            local v320;

            if v263 then
                v320 = GameConsole.ACCENT;
            else
                v320 = Color3_fromRGB_ret15;
            end;

            Frame6.BorderColor3 = v320;
            Frame6.Position = UDim2.fromOffset(p247, v319);
            Frame6.ZIndex = 3;
            local v321 = v250 and 56 or 48;
            makePhoenixPortrait(Frame6, 10, 12, v321, 4);
            local v322 = 10;
            local v323;

            if v251 then
                local v324 = v321 + 10 + 10;
                local math_max_ret3 = math.max(120, math_max_ret - v324 - 10);
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "CapTitle";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT;
                TextLabel3.Text = "Dragon of Phoenix";
                TextLabel3.TextColor3 = Color3_new_ret;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.ZIndex = 4;
                TextLabel3.Parent = Frame6;
                InventoryChrome.Shadow(TextLabel3);
                TextLabel3.TextSize = u69.head;
                TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel3.Position = UDim2.fromOffset(v324, v322);
                TextLabel3.Size = UDim2.fromOffset(math_max_ret3, 20);
                local v325 = v322 + 21;
                local Frame7 = Instance.new("Frame");
                Frame7.Name = "RoleTag";
                Frame7.BackgroundTransparency = 1;
                Frame7.BorderSizePixel = 0;
                Frame7.Parent = Frame6;
                Frame7.BackgroundTransparency = 0;
                Frame7.BackgroundColor3 = Color3_fromRGB_ret16;
                Frame7.Position = UDim2.fromOffset(v324, v325);
                Frame7.Size = UDim2.fromOffset(math.min(math_max_ret3, 138), 16);
                Frame7.ZIndex = 4;
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Text";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT;
                TextLabel4.Text = "4-STAR · FIRE MENDER";
                TextLabel4.TextColor3 = Color3_new_ret;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.ZIndex = 5;
                TextLabel4.Parent = Frame7;
                TextLabel4.TextSize = 10;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel4.Size = UDim2.fromScale(1, 1);
                local v326 = v325 + 19;
                local math_max_ret4 = math.max(11, u69.text - 2);
                local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams.Text = "Fire Mender · +10 WL, 300 Lun, 20k Gems";
                GetTextBoundsParams.Font = FONT_SEMI;
                GetTextBoundsParams.Size = math_max_ret4;
                GetTextBoundsParams.Width = math.max(1, math_max_ret3);
                local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
                local v327;

                if success then
                    v327 = math.ceil(result.Y);
                else
                    v327 = math_max_ret4 * 3;
                end;

                local v328 = v327 + 2;
                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "CapSum";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT_SEMI;
                TextLabel5.Text = "Fire Mender · +10 WL, 300 Lun, 20k Gems";
                TextLabel5.TextColor3 = Color3_fromRGB_ret;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.ZIndex = 4;
                TextLabel5.Parent = Frame6;
                TextLabel5.TextSize = math.max(11, u69.text - 2);
                TextLabel5.TextWrapped = true;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel5.Position = UDim2.fromOffset(v324, v326);
                TextLabel5.Size = UDim2.fromOffset(math_max_ret3, v328);
                local v329 = math.max(v321 + 12, v326 + v328) + 8;
                local v330;

                if u262 then
                    v330 = "Claimed · Sent to Pet Roster!";
                elseif v263 then
                    v330 = "Capstone Ready! (" .. tostring(math_clamp_ret2) .. " / " .. tostring(v258) .. " Missions)";
                elseif v258 <= math_clamp_ret2 and v261 then
                    v330 = string.format("%d / %d Missions · Ready Day 7", math_clamp_ret2, v258);
                else
                    v330 = string.format("%d / %d Missions to unlock", math_clamp_ret2, v258);
                end;

                local v331;

                if u262 then
                    v331 = Color3_fromRGB_ret28;
                elseif v263 then
                    v331 = GameConsole.ACCENT;
                else
                    v331 = Color3_fromRGB_ret9;
                end;

                local TextLabel6 = Instance.new("TextLabel");
                TextLabel6.Name = "CapProgText";
                TextLabel6.BackgroundTransparency = 1;
                TextLabel6.FontFace = FONT;
                TextLabel6.Text = v330;
                TextLabel6.TextColor3 = v331;
                TextLabel6.TextStrokeTransparency = 1;
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel6.ZIndex = 4;
                TextLabel6.Parent = Frame6;
                TextLabel6.TextSize = math.max(12, u69.text - 2);
                TextLabel6.Position = UDim2.fromOffset(10, v329);
                TextLabel6.Size = UDim2.fromOffset(math_max_ret - 20, 16);
                local v332 = v329 + 18;
                makeProgressBar(Frame6, "CapBar", 10, v332, math_max_ret - 20, 8, math_clamp_ret2 / math.max(1, v258), v258 <= math_clamp_ret2, 4);
                local v333 = v332 + 14;

                if v263 then
                    local u334, u335 = GameConsole.PixelButton(Frame6, "ClaimCapstone", GameConsole.ACCENT);
                    u334.Selectable = true;
                    u334.SelectionOrder = v303;
                    v303 = v303 + 1;
                    u334.ZIndex = 6;
                    u334.Position = UDim2.fromOffset(10, v333);
                    u334.Size = UDim2.fromOffset(math_max_ret - 20, math_max_ret2);
                    addPixelFocusRing(u334, 8);
                    u335.FontFace = FONT;
                    u335.Text = u62[u257] and "Claiming..." or "Claim Capstone";
                    u335.TextSize = u69.text;
                    local CaptionShadow = u334:FindFirstChild("CaptionShadow");

                    if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                        CaptionShadow.Visible = false;
                    end;

                    if u62[u257] then
                        u334.Interactable = false;
                        u334.ImageTransparency = 0.2;
                    end;

                    u334.Activated:Connect(function() -- Line: 1783
                        -- upvalues: fireClaim (copy), u257 (copy), u334 (copy), u335 (copy)
                        fireClaim(u257, u334, u335, "Claim Capstone");
                    end);
                    v323 = v333 + (math_max_ret2 + 10);
                else
                    v323 = v333 + 2;
                end;
            else
                local v336 = v250 and 154 or 132;
                local v337 = v321 + 10 + 12;
                local math_max_ret3 = math.max(160, math_max_ret - v337 - v336 - 22);
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "CapTitle";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT;
                TextLabel3.Text = "Dragon of Phoenix";
                TextLabel3.TextColor3 = Color3_new_ret;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.ZIndex = 4;
                TextLabel3.Parent = Frame6;
                InventoryChrome.Shadow(TextLabel3);
                TextLabel3.TextSize = u69.head + 1;
                local v338 = math.round(17 * (u69.head + 1) * 0.58) + 8;
                local math_min_ret = math.min(math_max_ret3, v338);
                TextLabel3.Position = UDim2.fromOffset(v337, v322);
                TextLabel3.Size = UDim2.fromOffset(math_min_ret, 22);
                local v339;

                if v337 + math_min_ret + 8 + 148 <= v337 + math_max_ret3 then
                    local Frame7 = Instance.new("Frame");
                    Frame7.Name = "RoleTag";
                    Frame7.BackgroundTransparency = 1;
                    Frame7.BorderSizePixel = 0;
                    Frame7.Parent = Frame6;
                    Frame7.BackgroundTransparency = 0;
                    Frame7.BackgroundColor3 = Color3_fromRGB_ret16;
                    Frame7.Position = UDim2.fromOffset(v337 + math_min_ret + 8, v322 + 2);
                    Frame7.Size = UDim2.fromOffset(148, 18);
                    Frame7.ZIndex = 4;
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Text";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.FontFace = FONT;
                    TextLabel4.Text = "4-STAR · FIRE MENDER";
                    TextLabel4.TextColor3 = Color3_new_ret;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.ZIndex = 5;
                    TextLabel4.Parent = Frame7;
                    TextLabel4.TextSize = 10;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel4.Size = UDim2.fromScale(1, 1);
                    v339 = v322 + 24;
                else
                    local v340 = v322 + 22;
                    local Frame7 = Instance.new("Frame");
                    Frame7.Name = "RoleTag";
                    Frame7.BackgroundTransparency = 1;
                    Frame7.BorderSizePixel = 0;
                    Frame7.Parent = Frame6;
                    Frame7.BackgroundTransparency = 0;
                    Frame7.BackgroundColor3 = Color3_fromRGB_ret16;
                    Frame7.Position = UDim2.fromOffset(v337, v340);
                    Frame7.Size = UDim2.fromOffset(math.min(math_max_ret3, 148), 17);
                    Frame7.ZIndex = 4;
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Text";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.FontFace = FONT;
                    TextLabel4.Text = "4-STAR · FIRE MENDER";
                    TextLabel4.TextColor3 = Color3_new_ret;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.ZIndex = 5;
                    TextLabel4.Parent = Frame7;
                    TextLabel4.TextSize = 10;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel4.Size = UDim2.fromScale(1, 1);
                    v339 = v340 + 20;
                end;

                local math_max_ret4 = math.max(11, u69.text - 2);
                local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams.Text = "Healer, cleanser & self-revive · +10 WL, 300 Lunarium, 20,000 Gems, 5,000 XP";
                GetTextBoundsParams.Font = FONT_SEMI;
                GetTextBoundsParams.Size = math_max_ret4;
                GetTextBoundsParams.Width = math.max(1, math_max_ret3);
                local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
                local v341;

                if success then
                    v341 = math.ceil(result.Y);
                else
                    v341 = math_max_ret4 * 3;
                end;

                local v342 = v341 + 2;
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "CapSum";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_SEMI;
                TextLabel4.Text = "Healer, cleanser & self-revive · +10 WL, 300 Lunarium, 20,000 Gems, 5,000 XP";
                TextLabel4.TextColor3 = Color3_fromRGB_ret;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = Frame6;
                TextLabel4.TextSize = math_max_ret4;
                TextLabel4.TextWrapped = true;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel4.Position = UDim2.fromOffset(v337, v339);
                TextLabel4.Size = UDim2.fromOffset(math_max_ret3, v342);
                local v343 = v339 + (v342 + 5);
                local v344;

                if u262 then
                    v344 = "Claimed · Sent to Pet Roster!";
                elseif v263 then
                    v344 = string.format("Complete 10 / 14 Missions to unlock (%d / %d Ready!)", math_clamp_ret2, v258);
                elseif v258 <= math_clamp_ret2 and v261 then
                    v344 = string.format("%d / %d Missions · Ready Day 7", math_clamp_ret2, v258);
                else
                    v344 = string.format("Complete %d / %d Missions to unlock (%d / %d)", v258, v256, math_clamp_ret2, v258);
                end;

                local v345;

                if u262 then
                    v345 = Color3_fromRGB_ret28;
                elseif v263 then
                    v345 = GameConsole.ACCENT;
                else
                    v345 = Color3_fromRGB_ret9;
                end;

                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "CapProgText";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT;
                TextLabel5.Text = v344;
                TextLabel5.TextColor3 = v345;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.ZIndex = 4;
                TextLabel5.Parent = Frame6;
                TextLabel5.TextSize = math.max(11, u69.text - 2);
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.Position = UDim2.fromOffset(v337, v343);
                TextLabel5.Size = UDim2.fromOffset(math_max_ret3, 16);
                local v346 = v343 + 18;
                makeProgressBar(Frame6, "CapBar", v337, v346, math_max_ret3, 8, math_clamp_ret2 / math.max(1, v258), v258 <= math_clamp_ret2, 4);
                v323 = math.max(v321 + 12 + 12, v346 + 16);
                local v347 = math_max_ret - v336 - 10;
                local math_floor_ret = math.floor((v323 - math_max_ret2) / 2);

                if v263 then
                    local u348, u349 = GameConsole.PixelButton(Frame6, "ClaimCapstone", GameConsole.ACCENT);
                    u348.Selectable = true;
                    u348.SelectionOrder = v303;
                    v303 = v303 + 1;
                    u348.ZIndex = 6;
                    u348.Position = UDim2.fromOffset(v347, math_floor_ret);
                    u348.Size = UDim2.fromOffset(v336, math_max_ret2);
                    addPixelFocusRing(u348, 8);
                    u349.FontFace = FONT;
                    u349.Text = u62[u257] and "Claiming..." or "Claim Capstone";
                    u349.TextSize = math.max(13, u69.text - 1);
                    local CaptionShadow = u348:FindFirstChild("CaptionShadow");

                    if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                        CaptionShadow.Visible = false;
                    end;

                    if u62[u257] then
                        u348.Interactable = false;
                        u348.ImageTransparency = 0.2;
                    end;

                    u348.Activated:Connect(function() -- Line: 1873
                        -- upvalues: fireClaim (copy), u257 (copy), u348 (copy), u349 (copy)
                        fireClaim(u257, u348, u349, "Claim Capstone");
                    end);
                elseif u262 then
                    makeStatusChip(Frame6, "CapDone", "Claimed", Color3_fromRGB_ret27, Color3_fromRGB_ret28, Color3_fromRGB_ret28, v347, math_floor_ret, v336, math_max_ret2, 4);
                elseif v258 <= math_clamp_ret2 and v261 then
                    makeStatusChip(Frame6, "CapWait", "Ready Day 7", Color3_fromRGB_ret17, Color3_fromRGB_ret9, Color3_fromRGB_ret15, v347, math_floor_ret, v336, math_max_ret2, 4);
                else
                    makeStatusChip(Frame6, "CapCount", string.format("%d / %d", math_clamp_ret2, v258), Color3_fromRGB_ret17, Color3_fromRGB_ret9, Color3_fromRGB_ret15, v347, math_floor_ret, v336, math_max_ret2, 4);
                end;
            end;

            if u65 then
                local math_max_ret3 = math.max(11, u69.text - 2);
                local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams.Text = "4-Star Fire Mender (Dragon of Phoenix): Spark Peck, Cinder Renewal (ally heal + cleanse), Ashes Reborn (party heal +20% ATK), Undying Ember (1x self-revive).";
                GetTextBoundsParams.Font = FONT_SEMI;
                GetTextBoundsParams.Size = math_max_ret3;
                GetTextBoundsParams.Width = math.max(1, math_max_ret - 32);
                local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
                local v350;

                if success then
                    v350 = math.ceil(result.Y);
                else
                    v350 = math_max_ret3 * 3;
                end;

                local v351 = v350 + 12;
                local Frame7 = Instance.new("Frame");
                Frame7.Name = "PhoenixInfo";
                Frame7.BackgroundTransparency = 1;
                Frame7.BorderSizePixel = 0;
                Frame7.Parent = Frame6;
                Frame7.BackgroundTransparency = 0;
                Frame7.BackgroundColor3 = Color3_fromRGB_ret12;
                Frame7.BorderSizePixel = 2;
                Frame7.BorderMode = Enum.BorderMode.Inset;
                Frame7.BorderColor3 = Color3_fromRGB_ret15;
                Frame7.Position = UDim2.fromOffset(10, v323);
                Frame7.Size = UDim2.fromOffset(math_max_ret - 20, v351);
                Frame7.ZIndex = 5;
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Text";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT_SEMI;
                TextLabel3.Text = "4-Star Fire Mender (Dragon of Phoenix): Spark Peck, Cinder Renewal (ally heal + cleanse), Ashes Reborn (party heal +20% ATK), Undying Ember (1x self-revive).";
                TextLabel3.TextColor3 = Color3_new_ret;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.ZIndex = 6;
                TextLabel3.Parent = Frame7;
                TextLabel3.TextSize = math.max(11, u69.text - 2);
                TextLabel3.TextWrapped = true;
                TextLabel3.Position = UDim2.fromOffset(8, 5);
                TextLabel3.Size = UDim2.new(1, -16, 1, -10);
                v323 = v323 + (v351 + 8);
            end;

            Frame6.Size = UDim2.fromOffset(math_max_ret, v323);
            v304 = v319 + (v323 + 8);
        end;

        local v352 = v250 and 48 or 44;
        local v353;

        if math_max_ret >= 650 then
            v353 = math.floor((math_max_ret - 6 * (v253 - 1)) / v253);
        else
            v353 = math_max_ret >= 460 and not u249 and 86 or 74;
        end;

        local v354 = v253 * v353 + (v253 - 1) * 6;
        local v355 = math_max_ret < v354;
        local v356 = v352 + (v355 and 8 or 2);
        local ScrollingFrame3 = Instance.new("ScrollingFrame");
        ScrollingFrame3.Name = "DayStrip";
        ScrollingFrame3.BackgroundTransparency = 1;
        ScrollingFrame3.BorderSizePixel = 0;
        ScrollingFrame3.ClipsDescendants = true;
        ScrollingFrame3.ScrollingDirection = Enum.ScrollingDirection.X;
        ScrollingFrame3.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable;
        ScrollingFrame3.ScrollBarThickness = v355 and 4 or 0;
        ScrollingFrame3.ScrollBarImageColor3 = Color3_fromRGB_ret4;
        ScrollingFrame3.Position = UDim2.fromOffset(p247, v304);
        ScrollingFrame3.Size = UDim2.fromOffset(math_max_ret, v356);
        ScrollingFrame3.CanvasSize = UDim2.fromOffset(v354, 0);
        ScrollingFrame3.ZIndex = 4;
        ScrollingFrame3.Parent = ScrollingFrame2;

        for i = 1, v253 do
            local v357 = u266[i] or {};
            local v358 = math_clamp_ret < i;
            local u359 = i;
            local v360 = 0;
            local v361 = false;

            for _, v in ipairs(v357) do
                if v.claimed then
                    v360 = v360 + 1;
                end;

                if v.claimable then
                    v361 = true;
                end;
            end;

            local v362;

            if #v357 > 0 then
                v362 = #v357 <= v360;
            else
                v362 = false;
            end;

            local v363 = u359 == math_clamp_ret3;
            local v364;

            if v363 then
                v364 = Color3_fromRGB_ret22;
            elseif v361 then
                v364 = Color3_fromRGB_ret25;
            elseif v362 then
                v364 = Color3_fromRGB_ret27;
            elseif v358 then
                v364 = Color3_fromRGB_ret26;
            else
                v364 = Color3_fromRGB_ret24;
            end;

            local v365, v366 = GameConsole.PixelButton(ScrollingFrame3, "DayChip_" .. u359, v364);
            v365.Selectable = true;
            v365.SelectionOrder = v303;
            v303 = v303 + 1;
            v365.ZIndex = 5;
            v365.Position = UDim2.fromOffset((u359 - 1) * (v353 + 6), 0);
            v365.Size = UDim2.fromOffset(v353, v352);
            addPixelFocusRing(v365, 8);
            v366.Visible = false;
            local CaptionShadow = v365:FindFirstChild("CaptionShadow");

            if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                CaptionShadow.Visible = false;
            end;

            local Text = InventoryChrome.ButtonColors.Text;
            local Text2 = InventoryChrome.ButtonColors.Text;
            local v367;

            if v361 then
                v367 = "Claim!";
            elseif v362 then
                v367 = "Done";
            elseif v358 then
                v367 = u359 == math_clamp_ret + 1 and "Next" or "Locked";
            else
                v367 = string.format("%d/%d", v360, #v357);
            end;

            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "DayNum";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT;
            TextLabel3.Text = "Day " .. u359;
            TextLabel3.TextColor3 = Text;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.ZIndex = 6;
            TextLabel3.Parent = v365;
            TextLabel3.TextSize = v250 and 14 or 13;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Bottom;
            TextLabel3.Position = UDim2.fromOffset(2, 4);
            TextLabel3.Size = UDim2.new(1, -6, 0, (math.floor((v352 - 10) / 2)));
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "DayStatus";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = v367;
            TextLabel4.TextColor3 = Text2;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.ZIndex = 6;
            TextLabel4.Parent = v365;
            TextLabel4.TextSize = v250 and 12 or 11;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel4.Position = UDim2.fromOffset(2, math.floor((v352 - 10) / 2) + 4);
            TextLabel4.Size = UDim2.new(1, -6, 0, (math.floor((v352 - 10) / 2)));

            if v361 then
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "ReadyPip";
                Frame5.BackgroundTransparency = 1;
                Frame5.BorderSizePixel = 0;
                Frame5.Parent = v365;
                Frame5.BackgroundTransparency = 0;
                Frame5.BackgroundColor3 = GameConsole.ACCENT;
                Frame5.AnchorPoint = Vector2.new(1, 0);
                Frame5.Position = UDim2.new(1, -6, 0, 5);
                Frame5.Size = UDim2.fromOffset(8, 8);
                Frame5.ZIndex = 7;
            elseif v362 then
                local v368;

                if v363 then
                    v368 = Color3_fromRGB_ret23;
                else
                    v368 = Color3_fromRGB_ret28;
                end;

                drawCheckmark(v365, v353 - 15, 5, v368, 7);
            elseif v358 then
                local v369;

                if v363 then
                    v369 = Color3_fromRGB_ret23;
                else
                    v369 = Color3_fromRGB_ret;
                end;

                drawPadlock(v365, v353 - 14, 5, v369, 7);
            end;

            v365.Activated:Connect(function() -- Line: 1999
                -- upvalues: u61 (ref), u359 (copy), GameAudio (ref), u114 (ref)
                if u61 == u359 then
                    return;
                end;

                GameAudio.Play("TabSwitch");
                u61 = u359;
                u114();
            end);
        end;

        if v355 then
            local math_round_ret = math.round((math_clamp_ret3 - 1) * (v353 + 6) + v353 * 0.5 - math_max_ret * 0.5);
            local math_max_ret3 = math.max(0, v354 - math_max_ret);
            local math_clamp_ret4 = math.clamp(math_round_ret, 0, math_max_ret3);
            ScrollingFrame3.CanvasPosition = Vector2.new(math_clamp_ret4, 0);
        end;

        local v370 = v304 + (v356 + (u249 and 4 or 6));
        local v371 = RookiePathConfig.DayInfo(math_clamp_ret3);
        local v372;

        if v371 then
            v372 = v371.theme;
        else
            v372 = "Day " .. math_clamp_ret3;
        end;

        local v373 = u266[math_clamp_ret3] or {};
        local v374 = 0;

        for _, v in ipairs(v373) do
            if v.claimed then
                v374 = v374 + 1;
            end;
        end;

        local v375 = u249 and 22 or 26;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "DayHeader";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = ScrollingFrame2;
        Frame5.BackgroundTransparency = 0;
        Frame5.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame5.Position = UDim2.fromOffset(p247, v370);
        Frame5.Size = UDim2.fromOffset(math_max_ret, v375);
        Frame5.ZIndex = 3;
        local string_format_ret = string.format("Day %d: %s", math_clamp_ret3, v372);
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "DayTitle";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = string_format_ret;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.ZIndex = 4;
        TextLabel3.Parent = Frame5;
        TextLabel3.TextSize = math.max(12, u69.text - (u249 and 2 or 1));
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.Position = UDim2.fromOffset(8, 0);
        TextLabel3.Size = UDim2.new(0.58, -8, 1, 0);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "DayState";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI;
        TextLabel4.Text = "";
        TextLabel4.TextColor3 = Color3_fromRGB_ret;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.ZIndex = 4;
        TextLabel4.Parent = Frame5;
        TextLabel4.TextSize = math.max(11, u69.text - (u249 and 3 or 2));
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.Position = UDim2.new(0.58, 0, 0, 0);
        TextLabel4.Size = UDim2.new(0.42, -8, 1, 0);

        if math_clamp_ret < math_clamp_ret3 then
            TextLabel4.TextColor3 = Color3_fromRGB_ret9;

            if math_clamp_ret3 == math_clamp_ret + 1 and v254 > 0 then
                table.insert(u68, {
                    word = "Unlocks in ",
                    quiet = true,
                    label = TextLabel4,
                    at = v254
                });
            else
                TextLabel4.Text = string.format("+%d UTC days (Preview)", math_clamp_ret3 - math_clamp_ret);
            end;
        elseif #v373 > 0 and #v373 <= v374 then
            TextLabel4.TextColor3 = Color3_fromRGB_ret28;
            TextLabel4.Text = string.format("%d / %d Claimed", v374, #v373);
        else
            TextLabel4.TextColor3 = Color3_fromRGB_ret;
            TextLabel4.Text = "Unlocked";
        end;

        local v376 = v370 + (v375 + (u249 and 5 or 8));

        if u55 then
            local math_max_ret3 = math.max(12, u69.text - 1);
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams.Text = u55;
            GetTextBoundsParams.Font = FONT_SEMI;
            GetTextBoundsParams.Size = math_max_ret3;
            GetTextBoundsParams.Width = math.max(1, math_max_ret - 20);
            local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
            local v377;

            if success then
                v377 = math.ceil(result.Y);
            else
                v377 = math_max_ret3 * 3;
            end;

            local v378 = v377 + 12;
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "RookieNotice";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = ScrollingFrame2;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = Color3_fromRGB_ret3;
            Frame6.BorderSizePixel = 2;
            Frame6.BorderMode = Enum.BorderMode.Inset;
            local v379;

            if u56 then
                v379 = Color3_fromRGB_ret28;
            else
                v379 = Color3_fromRGB_ret10;
            end;

            Frame6.BorderColor3 = v379;
            Frame6.Position = UDim2.fromOffset(p247, v376);
            Frame6.Size = UDim2.fromOffset(math_max_ret, v378);
            Frame6.ZIndex = 3;
            local v380;

            if u56 then
                v380 = Color3_new_ret;
            else
                v380 = Color3_fromRGB_ret10;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Text";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_SEMI;
            TextLabel5.Text = u55;
            TextLabel5.TextColor3 = v380;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 4;
            TextLabel5.Parent = Frame6;
            TextLabel5.TextSize = math_max_ret3;
            TextLabel5.TextWrapped = true;
            TextLabel5.Position = UDim2.fromOffset(10, 5);
            TextLabel5.Size = UDim2.new(1, -20, 1, -10);
            v376 = v376 + (v378 + 6);
        end;

        local v381 = math_max_ret < 460;
        local v382;

        if v381 then
            v382 = math_max_ret - 20;
        else
            v382 = v250 and 148 or 128;
        end;

        local function buildRewardChips(p383: table) -- Line: 2089
            -- upvalues: RookiePathConfig (ref), compactAmount (ref), shortRewardName (ref)
            local v384 = {};
            local rewards = p383.rewards;

            if typeof(rewards) ~= "table" then
                return v384;
            end;

            if typeof(rewards.petId) == "number" then
                table.insert(v384, {
                    amount = "4★",
                    label = "Phoenix",
                    bound = false,
                    isKit = false,
                    kitTag = nil,
                    icon = rewards.petId
                });
            end;

            local v385 = typeof(rewards.items) ~= "table" and {} or rewards.items;

            for _, v in ipairs(v385) do
                if v.id == RookiePathConfig.ICONS.WORLD_LOCK then
                    local v386 = {
                        label = "WL",
                        isKit = false,
                        kitTag = nil,
                        icon = v.id,
                        amount = "x" .. tostring(v.count),
                        bound = v.bound == true
                    };
                    table.insert(v384, v386);
                end;
            end;

            if typeof(rewards.gems) == "number" and rewards.gems > 0 then
                local v387 = {
                    label = "Gems",
                    bound = false,
                    isKit = false,
                    kitTag = nil,
                    icon = RookiePathConfig.ICONS.GEMS,
                    amount = compactAmount(rewards.gems)
                };
                table.insert(v384, v387);
            end;

            if typeof(rewards.lunarium) == "number" and rewards.lunarium > 0 then
                local v388 = {
                    label = "Lun",
                    bound = false,
                    isKit = false,
                    kitTag = nil,
                    icon = RookiePathConfig.ICONS.LUNARIUM,
                    amount = tostring(rewards.lunarium)
                };
                table.insert(v384, v388);
            end;

            if typeof(rewards.xp) == "number" and rewards.xp > 0 then
                local v389 = {
                    label = "XP",
                    bound = false,
                    isKit = false,
                    kitTag = nil,
                    icon = RookiePathConfig.ICONS.XP,
                    amount = "+" .. compactAmount(rewards.xp)
                };
                table.insert(v384, v389);
            end;

            local v390;

            if typeof(p383.kitIcon) == "number" then
                v390 = typeof(p383.kitLabel) == "string";
            else
                v390 = false;
            end;

            if v390 then
                local v391 = 0;
                local v392 = true;

                for _, v in ipairs(v385) do
                    if v.id ~= RookiePathConfig.ICONS.WORLD_LOCK then
                        if v.id == 4618 then
                            local v393 = {
                                label = "Oven",
                                isKit = false,
                                kitTag = nil,
                                icon = v.id,
                                amount = "x" .. tostring(v.count),
                                bound = v.bound == true
                            };
                            table.insert(v384, v393);
                        else
                            v391 = v391 + 1;

                            if v.bound ~= true then
                                v392 = false;
                            end;
                        end;
                    end;
                end;

                if v391 > 0 then
                    local v394 = {
                        isKit = true,
                        icon = p383.kitIcon,
                        amount = v391 <= 1 and "Kit" or tostring(v391) .. " Items",
                        label = p383.kitLabel,
                        bound = v392,
                        kitTag = p383.kitTag
                    };
                    table.insert(v384, v394);

                    return v384;
                end;
            else
                for _, v in ipairs(v385) do
                    if v.id ~= RookiePathConfig.ICONS.WORLD_LOCK then
                        local v395 = {
                            icon = v.id,
                            amount = "x" .. tostring(v.count),
                            label = shortRewardName(v.id),
                            bound = v.bound == true,
                            isKit = typeof(p383.kitSummary) == "string",
                            kitTag = p383.kitTag
                        };
                        table.insert(v384, v395);
                    end;
                end;
            end;

            return v384;
        end;

        local v396 = u249 and 8 or 10;

        for _, v in ipairs(v373) do
            local u397 = tostring(v.key);
            local u398 = v.capstone == true;
            local v399 = v.claimed == true;
            local v400 = v.claimable == true;
            local v401 = v.unlocked == true;
            local v402 = tonumber(v.progress) or 0;
            local v403 = tonumber(v.goal) or 1;
            local math_max_ret3 = math.max(1, v403);
            local v404;

            if u398 then
                v404 = Color3_fromRGB_ret14;
            else
                v404 = Color3_fromRGB_ret12;
            end;

            local v405;

            if v400 then
                v405 = GameConsole.ACCENT;
            elseif u398 then
                v405 = Color3_fromRGB_ret15;
            elseif v399 then
                v405 = Color3_fromRGB_ret27;
            else
                v405 = Color3_fromRGB_ret13;
            end;

            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Mission_" .. u397;
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = ScrollingFrame2;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = v404;
            Frame6.BorderSizePixel = 2;
            Frame6.BorderMode = Enum.BorderMode.Inset;
            Frame6.BorderColor3 = v405;
            Frame6.Position = UDim2.fromOffset(p247, v376);
            Frame6.ZIndex = 3;
            local v406 = math_max_ret - 20;

            if not v381 then
                v406 = math.max(160, v406 - v382 - 10);
            end;

            local v407 = v399 and "Claimed" or (v400 and "Ready!" or (not v401 and "Locked" or string.format("%d / %d", v402, math_max_ret3)));
            local v408;

            if v399 then
                v408 = Color3_fromRGB_ret28;
            elseif v400 then
                v408 = GameConsole.ACCENT;
            elseif v401 then
                v408 = Color3_fromRGB_ret9;
            else
                v408 = Color3_fromRGB_ret;
            end;

            local v409;

            if u249 then
                v409 = math.max(13, u69.text - 1);
            else
                v409 = u69.head - 1;
            end;

            local v410 = tostring(v.title or "Mission");
            local math_max_ret4 = math.max(100, v406 - 76 - 6);
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams.Text = v410;
            GetTextBoundsParams.Font = FONT;
            GetTextBoundsParams.Size = v409;
            GetTextBoundsParams.Width = math.max(1, math_max_ret4);
            local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
            local v411;

            if success then
                v411 = math.ceil(result.Y);
            else
                v411 = v409 * 3;
            end;

            local v412 = v411 + 2;
            local v413;

            if v399 then
                v413 = Color3_fromRGB_ret;
            else
                v413 = Color3_new_ret;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Title";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT;
            TextLabel5.Text = v410;
            TextLabel5.TextColor3 = v413;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 4;
            TextLabel5.Parent = Frame6;
            TextLabel5.TextSize = v409;
            TextLabel5.TextWrapped = true;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel5.Position = UDim2.fromOffset(10, v396);
            TextLabel5.Size = UDim2.fromOffset(math_max_ret4, v412);
            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "Fraction";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT;
            TextLabel6.Text = v407;
            TextLabel6.TextColor3 = v408;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.ZIndex = 4;
            TextLabel6.Parent = Frame6;
            TextLabel6.TextSize = math.max(12, v409 - 1);
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel6.Position = UDim2.fromOffset(math_max_ret4 + 10 + 6, v396);
            TextLabel6.Size = UDim2.fromOffset(76, (math.max(18, v412)));
            local v414 = v396 + (math.max(18, v412) + (u249 and 4 or 5));
            local v415 = u249 and 8 or 10;
            makeProgressBar(Frame6, "Bar", 10, v414, v406, v415, v402 / math_max_ret3, math_max_ret3 <= v402 and true or v399, 4);
            local v416 = v414 + (v415 + (u249 and 4 or 6));
            local v417 = u3[u397] or tostring(v.hint or "");

            if v417 ~= "" then
                local math_max_ret5 = math.max(11, u69.text - (u249 and 3 or 2));
                local GetTextBoundsParams2 = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams2.Text = v417;
                GetTextBoundsParams2.Font = FONT_SEMI;
                GetTextBoundsParams2.Size = math_max_ret5;
                GetTextBoundsParams2.Width = math.max(1, v406);
                local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams2);
                local v418;

                if success2 then
                    v418 = math.ceil(result2.Y);
                else
                    v418 = math_max_ret5 * 3;
                end;

                local v419 = v418 + 2;
                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "Hint";
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT_SEMI;
                TextLabel7.Text = v417;
                TextLabel7.TextColor3 = Color3_fromRGB_ret;
                TextLabel7.TextStrokeTransparency = 1;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.ZIndex = 4;
                TextLabel7.Parent = Frame6;
                TextLabel7.TextSize = math_max_ret5;
                TextLabel7.TextWrapped = true;
                TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel7.Position = UDim2.fromOffset(10, v416);
                TextLabel7.Size = UDim2.fromOffset(v406, v419);
                v416 = v416 + (v419 + (u249 and 6 or 8));
            end;

            local v420 = buildRewardChips(v);
            local v421 = v416;
            local u422 = v;
            local v423 = 0;

            for i, v2 in ipairs(v420) do
                local label2 = v2.label;
                local v424 = math.max(#label2, #v2.amount) * 7.2;
                local v425 = math.round(v424) + 8;
                local math_max_ret5 = math.max(38, v425);

                if v2.isKit then
                    math_max_ret5 = math.max(math_max_ret5, 92);
                end;

                local math_min_ret = math.min(v406, 39 + math_max_ret5 + 6);

                if v423 > 0 and v406 < v423 + math_min_ret then
                    v416 = v416 + 50;
                    v423 = 0;
                end;

                local v426;

                if v2.isKit and typeof(u422.kitSummary) == "string" then
                    v426 = Instance.new("ImageButton");
                    v426.Name = "Reward_" .. i;
                    v426.BackgroundTransparency = 0;
                    v426.BackgroundColor3 = Color3_fromRGB_ret19;
                    v426.AutoButtonColor = false;
                    v426.BorderSizePixel = 2;
                    v426.BorderMode = Enum.BorderMode.Inset;
                    local v427;

                    if u63[u397] then
                        v427 = GameConsole.ACCENT;
                    else
                        v427 = Color3_fromRGB_ret9;
                    end;

                    v426.BorderColor3 = v427;
                    v426.Selectable = true;
                    v426.SelectionOrder = v303;
                    v303 = v303 + 1;
                    v426.Position = UDim2.fromOffset(v423 + 10, v416);
                    v426.Size = UDim2.fromOffset(math_min_ret, 44);
                    v426.ZIndex = 5;
                    v426.Parent = Frame6;
                    GameConsole.Pressable(v426);
                    addPixelFocusRing(v426, 8);
                    v426.Activated:Connect(function() -- Line: 2308
                        -- upvalues: GameAudio (ref), u63 (ref), u397 (copy), u114 (ref)
                        GameAudio.Play("InventorySelect");
                        u63[u397] = not u63[u397];
                        u114();
                    end);
                else
                    v426 = Instance.new("Frame");
                    v426.Name = "Reward_" .. i;
                    v426.BackgroundTransparency = 1;
                    v426.BorderSizePixel = 0;
                    v426.Parent = Frame6;
                    v426.BackgroundTransparency = 0;
                    v426.BackgroundColor3 = Color3_fromRGB_ret19;
                    v426.BorderSizePixel = 1;
                    v426.BorderMode = Enum.BorderMode.Inset;
                    local v428;

                    if v2.bound then
                        v428 = Color3_fromRGB_ret15;
                    else
                        v428 = Color3_fromRGB_ret13;
                    end;

                    v426.BorderColor3 = v428;
                    v426.Position = UDim2.fromOffset(v423 + 10, v416);
                    v426.Size = UDim2.fromOffset(math_min_ret, 44);
                    v426.ZIndex = 5;
                end;

                local v429 = itemIcon(v426, v2.icon, 6);
                v429.Position = UDim2.fromOffset(6, 8);
                v429.Size = UDim2.fromOffset(28, 28);
                local v430;

                if v399 or not v401 then
                    v430 = v2;

                    for _, descendant in ipairs(v429:GetDescendants()) do
                        if descendant:IsA("ImageLabel") then
                            descendant.ImageTransparency = v399 and 0.45 or 0.35;
                        end;
                    end;
                else
                    v430 = v2;
                end;

                local v431 = math_min_ret - 39 - 4;
                local amount = v430.amount;
                local v432;

                if v430.isKit then
                    v432 = Color3_fromRGB_ret9;
                else
                    v432 = Color3_new_ret;
                end;

                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "Amt";
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT;
                TextLabel7.Text = amount;
                TextLabel7.TextColor3 = v432;
                TextLabel7.TextStrokeTransparency = 1;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.ZIndex = 7;
                TextLabel7.Parent = v426;
                TextLabel7.TextSize = 11;
                TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel7.Position = UDim2.fromOffset(39, 4);
                TextLabel7.Size = UDim2.fromOffset(v431, 14);
                local v433;

                if v430.isKit then
                    v433 = Color3_new_ret;
                else
                    v433 = Color3_fromRGB_ret;
                end;

                local TextLabel8 = Instance.new("TextLabel");
                TextLabel8.Name = "Cap";
                TextLabel8.BackgroundTransparency = 1;
                TextLabel8.FontFace = FONT_SEMI;
                TextLabel8.Text = label2;
                TextLabel8.TextColor3 = v433;
                TextLabel8.TextStrokeTransparency = 1;
                TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel8.ZIndex = 7;
                TextLabel8.Parent = v426;
                TextLabel8.TextSize = 10;
                TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel8.Position = UDim2.fromOffset(39, 18);
                TextLabel8.Size = UDim2.fromOffset(v431, 13);

                if v430.bound or v430.isKit then
                    local v434;

                    if v430.isKit and v430.kitTag then
                        v434 = v430.kitTag .. " · Tap";
                    else
                        v434 = v430.isKit and "Tap for items" or "BOUND";
                    end;

                    local Frame7 = Instance.new("Frame");
                    Frame7.Name = "MicroTag";
                    Frame7.BackgroundTransparency = 1;
                    Frame7.BorderSizePixel = 0;
                    Frame7.Parent = v426;
                    Frame7.BackgroundTransparency = 0;
                    Frame7.BackgroundColor3 = Color3_fromRGB_ret18;
                    Frame7.Position = UDim2.fromOffset(39, 31);
                    Frame7.Size = UDim2.fromOffset(math.min(v431, math_min_ret - 39 - 4), 11);
                    Frame7.ZIndex = 7;
                    local TextLabel9 = Instance.new("TextLabel");
                    TextLabel9.Name = "Text";
                    TextLabel9.BackgroundTransparency = 1;
                    TextLabel9.FontFace = FONT;
                    TextLabel9.Text = v434;
                    TextLabel9.TextColor3 = Color3_fromRGB_ret9;
                    TextLabel9.TextStrokeTransparency = 1;
                    TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel9.ZIndex = 8;
                    TextLabel9.Parent = Frame7;
                    TextLabel9.TextSize = 8;
                    TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel9.Size = UDim2.fromScale(1, 1);
                end;

                v423 = v423 + (math_min_ret + 6);
            end;

            if #v420 > 0 then
                v421 = v416 + 44 + 8;
            end;

            if u63[u397] and typeof(u422.kitSummary) == "string" then
                local v435 = "Kit contents: " .. u422.kitSummary;
                local math_max_ret5 = math.max(11, u69.text - 2);
                local GetTextBoundsParams2 = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams2.Text = v435;
                GetTextBoundsParams2.Font = FONT_SEMI;
                GetTextBoundsParams2.Size = math_max_ret5;
                GetTextBoundsParams2.Width = math.max(1, v406 - 16);
                local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams2);
                local v436;

                if success2 then
                    v436 = math.ceil(result2.Y);
                else
                    v436 = math_max_ret5 * 3;
                end;

                local v437 = v436 + 12;
                local Frame7 = Instance.new("Frame");
                Frame7.Name = "KitTray";
                Frame7.BackgroundTransparency = 1;
                Frame7.BorderSizePixel = 0;
                Frame7.Parent = Frame6;
                Frame7.BackgroundTransparency = 0;
                Frame7.BackgroundColor3 = Color3_fromRGB_ret3;
                Frame7.BorderSizePixel = 2;
                Frame7.BorderMode = Enum.BorderMode.Inset;
                Frame7.BorderColor3 = Color3_fromRGB_ret9;
                Frame7.Position = UDim2.fromOffset(10, v421);
                Frame7.Size = UDim2.fromOffset(v406, v437);
                Frame7.ZIndex = 5;
                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "Text";
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT_SEMI;
                TextLabel7.Text = v435;
                TextLabel7.TextColor3 = Color3_new_ret;
                TextLabel7.TextStrokeTransparency = 1;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.ZIndex = 6;
                TextLabel7.Parent = Frame7;
                TextLabel7.TextSize = math_max_ret5;
                TextLabel7.TextWrapped = true;
                TextLabel7.Position = UDim2.fromOffset(8, 5);
                TextLabel7.Size = UDim2.new(1, -16, 1, -10);
                v421 = v421 + (v437 + 8);
            end;

            if u64[u397] and (typeof(u422.guideSteps) == "table" and #u422.guideSteps > 0) then
                local table_concat_ret = table.concat(u422.guideSteps, "\n");
                local math_max_ret5 = math.max(11, u69.text - 2);
                local GetTextBoundsParams2 = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams2.Text = table_concat_ret;
                GetTextBoundsParams2.Font = FONT_SEMI;
                GetTextBoundsParams2.Size = math_max_ret5;
                GetTextBoundsParams2.Width = math.max(1, v406 - 16);
                local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams2);
                local v438;

                if success2 then
                    v438 = math.ceil(result2.Y);
                else
                    v438 = math_max_ret5 * 3;
                end;

                local v439 = v438 + 4;
                local u440 = u397 == "d3_m1" and "story" or (u397 == "d4_m1" and "fishing" or (u397 == "d6_m1" and "surgeon" or nil));
                local v441 = u397 == "d3_m1" and "Open Story (Pip\'s Kitchen)" or (u397 == "d4_m1" and "Open Fishing Track" or (u397 == "d6_m1" and "Open Surgeon Track" or ""));
                local v442 = v439 + 12 + (u440 and 52 or 0);
                local Frame7 = Instance.new("Frame");
                Frame7.Name = "GuideTray";
                Frame7.BackgroundTransparency = 1;
                Frame7.BorderSizePixel = 0;
                Frame7.Parent = Frame6;
                Frame7.BackgroundTransparency = 0;
                Frame7.BackgroundColor3 = Color3_fromRGB_ret3;
                Frame7.BorderSizePixel = 2;
                Frame7.BorderMode = Enum.BorderMode.Inset;
                Frame7.BorderColor3 = Color3_fromRGB_ret13;
                Frame7.Position = UDim2.fromOffset(10, v421);
                Frame7.Size = UDim2.fromOffset(v406, v442);
                Frame7.ZIndex = 5;
                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "Text";
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT_SEMI;
                TextLabel7.Text = table_concat_ret;
                TextLabel7.TextColor3 = Color3_new_ret;
                TextLabel7.TextStrokeTransparency = 1;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.ZIndex = 6;
                TextLabel7.Parent = Frame7;
                TextLabel7.TextSize = math_max_ret5;
                TextLabel7.TextWrapped = true;
                TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel7.Position = UDim2.fromOffset(8, 6);
                TextLabel7.Size = UDim2.fromOffset(v406 - 16, v439);

                if u440 then
                    local v443, v444 = GameConsole.PixelButton(Frame7, "GuideLink", Color3_fromRGB_ret20);
                    v443.Selectable = true;
                    v443.SelectionOrder = v303;
                    v303 = v303 + 1;
                    v443.ZIndex = 7;
                    v443.Position = UDim2.fromOffset(8, v439 + 10);
                    v443.Size = UDim2.fromOffset(math.min(v406 - 16, 236), 44);
                    addPixelFocusRing(v443, 9);
                    v444.FontFace = FONT;
                    v444.Text = v441;
                    v444.TextSize = math.max(12, u69.text - 2);
                    v444.TextColor3 = Color3_new_ret;
                    v443.Activated:Connect(function() -- Line: 2440
                        -- upvalues: GameAudio (ref), u440 (copy), script_Parent (ref), u38 (ref), u36 (ref), u37 (ref)
                        GameAudio.Play("Click");
                        local LanternPanel = script_Parent:FindFirstChild("LanternPanel");

                        if not LanternPanel then
                            return;
                        end;

                        u38.Close();
                        require(LanternPanel).Get(u36, u37).Open(u440);
                    end);
                end;

                v421 = v421 + (v442 + 8);
            end;

            local v445 = v381 and 10 or math_max_ret - v382 - 10;
            local v446;

            if v381 then
                v446 = v421 + math_max_ret2 + v396;
            else
                v446 = math.max(v421 + 2, math_max_ret2 + v396 * 2);
                v421 = math.floor((v446 - math_max_ret2) / 2);
            end;

            if v400 then
                local u447, u448 = GameConsole.PixelButton(Frame6, "Claim", GameConsole.ACCENT);
                u447.Selectable = true;
                u447.SelectionOrder = v303;
                v303 = v303 + 1;
                u447.ZIndex = 6;
                u447.Position = UDim2.fromOffset(v445, v421);
                u447.Size = UDim2.fromOffset(v382, math_max_ret2);
                addPixelFocusRing(u447, 8);
                u448.FontFace = FONT;
                local u449 = u398 and "Claim Capstone" or "Claim";
                u448.Text = u62[u397] and "Claiming..." or u449;
                u448.TextSize = math.max(13, u69.text - 1);
                local CaptionShadow = u447:FindFirstChild("CaptionShadow");

                if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                    CaptionShadow.Visible = false;
                end;

                if u62[u397] then
                    u447.Interactable = false;
                    u447.ImageTransparency = 0.2;
                end;

                u447.Activated:Connect(function() -- Line: 2479
                    -- upvalues: fireClaim (copy), u397 (copy), u447 (copy), u448 (copy), u449 (copy)
                    fireClaim(u397, u447, u448, u449);
                end);
            elseif v399 then
                makeStatusChip(Frame6, "Claimed", "Claimed", Color3_fromRGB_ret27, Color3_fromRGB_ret28, Color3_fromRGB_ret28, v445, v421, v382, math_max_ret2, 5);
            elseif v401 then
                local v450 = tostring(u422.goLabel or "Go");
                local u451 = tostring(u422.goAction or "home");
                local v452, v453 = GameConsole.PixelButton(Frame6, "Go", Color3_fromRGB_ret20);
                v452.Selectable = true;
                v452.SelectionOrder = v303;
                v303 = v303 + 1;
                v452.ZIndex = 6;
                v452.Position = UDim2.fromOffset(v445, v421);
                v452.Size = UDim2.fromOffset(v382, math_max_ret2);
                addPixelFocusRing(v452, 8);
                v453.FontFace = FONT;
                v453.Text = v450;
                v453.TextSize = math.max(12, u69.text - (#v450 > 14 and 2 or 1));
                v453.TextColor3 = Color3_new_ret;
                v452.Activated:Connect(function() -- Line: 2502
                    -- upvalues: GameAudio (ref), ReplicatedStorage (ref), u398 (copy), math_clamp_ret (copy), u266 (copy), u61 (ref), u114 (ref), u451 (copy), u38 (ref), u397 (copy), script_Parent (ref), u36 (ref), u37 (ref), u49 (ref), u55 (ref), u56 (ref), u422 (copy), u64 (ref)
                    GameAudio.Play("Click");
                    local Events = ReplicatedStorage:FindFirstChild("Events");

                    if Events then
                        Events = Events:FindFirstChild("Events");
                    end;

                    if not (Events and Events:IsA("RemoteEvent")) then
                        Events = nil;
                    end;

                    if u398 then
                        for i = 1, math_clamp_ret do
                            local v454 = i;

                            for _, v2 in ipairs(u266[i] or {}) do
                                if not (v2.claimed or v2.capstone) then
                                    u61 = v454;
                                    u114();

                                    return;
                                end;
                            end;
                        end;

                        u61 = math_clamp_ret;
                        u114();

                        return;
                    end;

                    if u451 == "delve" then
                        u38.Close();

                        if Events then
                            Events:FireServer("GoRookie", "delve", u397);

                            return;
                        end;

                        local DungeonPanel = script_Parent:FindFirstChild("DungeonPanel");

                        if DungeonPanel then
                            require(DungeonPanel).Get(u36, u37).Open(u397 == "d2_m2" and "Rewards" or "Play");
                        end;

                        return;
                    end;

                    if u451 == "gloom" then
                        if u49 and u49.inWorld then
                            u38.Close();

                            if Events then
                                Events:FireServer("GoRookie", "gloom", u397);
                            end;

                            return;
                        end;

                        u55 = "Enter a world first to warp to Gloom Manor.";
                        u56 = false;
                        u114();

                        return;
                    end;

                    if u451 == "orders" then
                        u38.Close();

                        if Events then
                            Events:FireServer("GoRookie", "orders", u397);

                            return;
                        end;

                        local LanternPanel = script_Parent:FindFirstChild("LanternPanel");

                        if not LanternPanel then
                            return;
                        end;

                        u38.Close();
                        require(LanternPanel).Get(u36, u37).Open("orders");

                        return;
                    end;

                    if u451 ~= "pets" then
                        if u451 == "inventory" then
                            u55 = "Open your Backpack (bottom handle) and double-tap a Dungeon Chest, or select it on your hotbar and tap anywhere to open it!";
                            u56 = true;

                            if Events then
                                Events:FireServer("GoRookie", "inventory", u397);
                            end;

                            u114();

                            return;
                        end;

                        if typeof(u422.guideSteps) ~= "table" or #u422.guideSteps <= 0 then
                            if Events then
                                Events:FireServer("GoRookie", "home", u397);
                            end;

                            return;
                        end;

                        u64[u397] = not u64[u397];

                        if u64[u397] and Events then
                            Events:FireServer("GoRookie", "home", u397);
                        end;

                        u114();

                        return;
                    end;

                    u38.Close();

                    if Events then
                        Events:FireServer("GoRookie", "pets", u397);

                        return;
                    end;

                    local LanternPanel = script_Parent:FindFirstChild("LanternPanel");

                    if not LanternPanel then
                        return;
                    end;

                    u38.Close();
                    require(LanternPanel).Get(u36, u37).Open("trials");
                end);
            else
                makeStatusChip(Frame6, "Locked", u398 and v261 and "Ready Day 7" or string.format("Day %d Locked", math_clamp_ret3), Color3_fromRGB_ret21, Color3_fromRGB_ret, nil, v445, v421, v382, math_max_ret2, 5);
            end;

            Frame6.Size = UDim2.fromOffset(math_max_ret, v446);
            v376 = v376 + (v446 + (u249 and 6 or 8));
        end;

        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, v376 + p247);
        paintTimes();
    end;

    local function renderCalendar(p455: table, p456: number, p457: number) -- Line: 2589
        -- upvalues: calendarSeason (copy), WinterCalendar (ref), u37 (copy), u60 (ref), u69 (ref), itemIcon (ref), ScrollingFrame2 (copy), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), TextService (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret9 (ref), FONT_SEMI (ref), GameConsole (ref), u68 (ref), Color3_fromRGB_ret7 (ref), ReplicatedStorage (ref), GameAudio (ref), u55 (ref), u56 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret6 (ref), u114 (ref), paintTimes (copy)
        local v458 = calendarSeason();

        if not v458 then
            return;
        end;

        local v459 = WinterCalendar.Parse(u37:GetAttribute("EventProgress"), v458);
        local DOORS = WinterCalendar.DOORS;
        local v460 = WinterCalendar.Current(v459);
        local u461 = u60 or (v460 or math.min(#DOORS, v459.claimed + 1));
        u60 = u461;
        local v462 = u69.narrow and 48 or 72;
        local v463 = itemIcon(ScrollingFrame2, p455.icon, 3);
        v463.Position = UDim2.fromOffset(p457, p457);
        v463.Size = UDim2.fromOffset(v462, v462);
        local v464 = p457 + v462 + 14;
        local v465 = p456 - v464;
        local name = p455.name;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Name";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = name;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.ZIndex = 3;
        TextLabel3.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel3);
        TextLabel3.TextSize = u69.head + 6;
        TextLabel3.Position = UDim2.fromOffset(v464, p457);
        TextLabel3.Size = UDim2.fromOffset(v465, u69.head + 10);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "About";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_MEDIUM;
        TextLabel4.Text = "One door opens each day you play during WinterFest, and the days don\'t have to be in a row. Finish a door\'s task, then claim its gift.";
        TextLabel4.TextColor3 = Color3_fromRGB_ret;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = ScrollingFrame2;
        TextLabel4.TextSize = u69.text;
        TextLabel4.TextWrapped = true;
        TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
        local text = u69.text;
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = "One door opens each day you play during WinterFest, and the days don\'t have to be in a row. Finish a door\'s task, then claim its gift.";
        GetTextBoundsParams.Font = FONT_MEDIUM;
        GetTextBoundsParams.Size = text;
        GetTextBoundsParams.Width = math.max(1, v465);
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
        local v466;

        if success then
            v466 = math.ceil(result.Y);
        else
            v466 = text * 3;
        end;

        local v467 = v466 + 2;
        TextLabel4.Position = UDim2.fromOffset(v464, p457 + u69.head + 12);
        TextLabel4.Size = UDim2.fromOffset(v465, v467);
        local v468 = math.max(p457 + v462, p457 + u69.head + 12 + v467) + 16;
        local v469 = DOORS[u461];
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Door";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = ScrollingFrame2;
        Frame5.BackgroundTransparency = 0;
        Frame5.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame5.Position = UDim2.fromOffset(p457, v468);
        Frame5.ZIndex = 3;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 6);
        UICorner.Parent = Frame5;
        local v470 = p456 - p457 - 24;
        local v471 = 10;
        local v472 = u461 <= v459.claimed;
        local v473 = u461 == v460;
        local string_format_ret = string.format("Day %d", u461);
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "Head";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT_SEMI;
        TextLabel5.Text = string_format_ret;
        TextLabel5.TextColor3 = Color3_fromRGB_ret9;
        TextLabel5.TextStrokeTransparency = 1;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.ZIndex = 4;
        TextLabel5.Parent = Frame5;
        TextLabel5.TextSize = math.max(12, u69.text - 1);
        TextLabel5.Position = UDim2.fromOffset(12, v471);
        TextLabel5.Size = UDim2.fromOffset(v470, u69.text + 4);
        local v474 = v471 + (u69.text + 6);
        local text2 = v469.text;
        local v475;

        if v472 then
            v475 = Color3_fromRGB_ret;
        else
            v475 = Color3_new_ret;
        end;

        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "Task";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT;
        TextLabel6.Text = text2;
        TextLabel6.TextColor3 = v475;
        TextLabel6.TextStrokeTransparency = 1;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.ZIndex = 4;
        TextLabel6.Parent = Frame5;
        TextLabel6.TextSize = u69.head;
        TextLabel6.Position = UDim2.fromOffset(12, v474);
        TextLabel6.Size = UDim2.fromOffset(v470 - 110, u69.head + 6);
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Count";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_SEMI;
        TextLabel7.Text = "";
        TextLabel7.TextColor3 = Color3_fromRGB_ret9;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.ZIndex = 4;
        TextLabel7.Parent = Frame5;
        TextLabel7.TextSize = u69.head;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel7.AnchorPoint = Vector2.new(1, 0);
        TextLabel7.Position = UDim2.new(1, -12, 0, v474);
        TextLabel7.Size = UDim2.fromOffset(110, u69.head + 6);

        if v472 then
            TextLabel7.Text = "Done";
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
        elseif v473 then
            TextLabel7.Text = string.format("%s/%s", WinterCalendar.Commas((math.min(v459.progress, v469.target))), WinterCalendar.Commas(v469.target));
        end;

        local u476 = v474 + (u69.head + 8);

        if v473 and not v472 then
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Trough";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = Frame5;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = Color3.fromRGB(10, 38, 52);
            Frame6.Position = UDim2.fromOffset(12, u476);
            Frame6.Size = UDim2.fromOffset(v470, 10);
            Frame6.ZIndex = 4;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, 4);
            UICorner2.Parent = Frame6;
            local Frame7 = Instance.new("Frame");
            Frame7.Name = "Fill";
            Frame7.BackgroundTransparency = 1;
            Frame7.BorderSizePixel = 0;
            Frame7.Parent = Frame6;
            Frame7.BackgroundTransparency = 0;
            local v477;

            if WinterCalendar.Ready(v459) then
                v477 = GameConsole.ACCENT;
            else
                v477 = Color3_fromRGB_ret9;
            end;

            Frame7.BackgroundColor3 = v477;
            Frame7.Size = UDim2.fromScale(math.clamp(v459.progress / v469.target, 0, 1), 1);
            Frame7.ZIndex = 5;
            local UICorner3 = Instance.new("UICorner");
            UICorner3.CornerRadius = UDim.new(0, 4);
            UICorner3.Parent = Frame7;
            u476 = u476 + 18;
        end;

        local v478 = nil;

        if v472 then
            v478 = "Gift claimed.";
        elseif v473 then
            v478 = v469.note;
        elseif u461 <= v459.unlocked then
            v478 = string.format("Finish day %d first.", v459.claimed + 1);
        elseif v459.unlocked == 0 then
            v478 = "Opening...";
        elseif v459.unlocked + 1 < u461 then
            v478 = string.format("Opens after %d more days of play.", u461 - v459.unlocked);
        end;

        if v478 then
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Why";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = v478;
            TextLabel8.TextColor3 = Color3_fromRGB_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.ZIndex = 4;
            TextLabel8.Parent = Frame5;
            TextLabel8.TextSize = math.max(11, u69.text - 2);
            TextLabel8.TextWrapped = true;
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
            local TextSize = TextLabel8.TextSize;
            local GetTextBoundsParams2 = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams2.Text = v478;
            GetTextBoundsParams2.Font = FONT_MEDIUM;
            GetTextBoundsParams2.Size = TextSize;
            GetTextBoundsParams2.Width = math.max(1, v470);
            local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams2);
            local v479;

            if success2 then
                v479 = math.ceil(result2.Y);
            else
                v479 = TextSize * 3;
            end;

            local v480 = v479 + 2;
            TextLabel8.Position = UDim2.fromOffset(12, u476);
            TextLabel8.Size = UDim2.fromOffset(v470, v480);
            u476 = u476 + (v480 + 6);
        end;

        if not (v472 or (u461 ~= v459.unlocked + 1 or v459.unlocked <= 0)) then
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Opens";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = "";
            TextLabel8.TextColor3 = Color3_fromRGB_ret9;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.ZIndex = 4;
            TextLabel8.Parent = Frame5;
            TextLabel8.TextSize = u69.text;
            TextLabel8.Position = UDim2.fromOffset(12, u476);
            TextLabel8.Size = UDim2.fromOffset(v470, u69.text + 6);
            table.insert(u68, {
                word = "Opens in ",
                quiet = true,
                label = TextLabel8,
                at = (v459.lastDay + 1) * 86400
            });
            u476 = u476 + (u69.text + 10);
        end;

        local u481 = u69.narrow and 40 or 48;
        local u482 = 12;
        local reward = v469.reward;

        local function giftIcon(p483: number, p484: number?) -- Line: 2711
            -- upvalues: Frame5 (copy), Color3_fromRGB_ret7 (ref), u482 (ref), u476 (ref), u481 (copy), itemIcon (ref), WinterCalendar (ref), Color3_new_ret (ref), FONT_SEMI (ref), InventoryChrome (ref)
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Gift";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = Frame5;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = Color3_fromRGB_ret7;
            Frame6.Position = UDim2.fromOffset(u482, u476);
            Frame6.Size = UDim2.fromOffset(u481, u481);
            Frame6.ZIndex = 4;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, 4);
            UICorner2.Parent = Frame6;
            local v485 = itemIcon(Frame6, p483, 5);
            v485.Position = UDim2.fromOffset(5, 5);
            v485.Size = UDim2.fromOffset(u481 - 10, u481 - 10);

            if p484 and p484 > 1 then
                local v486 = WinterCalendar.Commas(p484);
                local TextLabel8 = Instance.new("TextLabel");
                TextLabel8.Name = "Amount";
                TextLabel8.BackgroundTransparency = 1;
                TextLabel8.FontFace = FONT_SEMI;
                TextLabel8.Text = v486;
                TextLabel8.TextColor3 = Color3_new_ret;
                TextLabel8.TextStrokeTransparency = 1;
                TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel8.ZIndex = 7;
                TextLabel8.Parent = Frame6;
                InventoryChrome.Shadow(TextLabel8);
                local math_round_ret = math.round(u481 * 0.24);
                TextLabel8.TextSize = math.max(10, math_round_ret);
                TextLabel8.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel8.TextYAlignment = Enum.TextYAlignment.Bottom;
                TextLabel8.AnchorPoint = Vector2.new(1, 1);
                TextLabel8.Position = UDim2.new(1, -3, 1, -2);
                TextLabel8.Size = UDim2.new(1, -4, 0, TextLabel8.TextSize + 2);
            end;

            u482 = u482 + (u481 + 6);
        end;

        for _, v in ipairs(reward.items) do
            giftIcon(v.id, v.count);
        end;

        if reward.gems and reward.gems > 0 then
            giftIcon(WinterCalendar.GEMS_ICON, reward.gems);
        end;

        if reward.lunarium and reward.lunarium > 0 then
            giftIcon(WinterCalendar.LUNARIUM_ICON, reward.lunarium);
        end;

        local v487 = WinterCalendar.RewardText(reward);
        local TextLabel8 = Instance.new("TextLabel");
        TextLabel8.Name = "GiftName";
        TextLabel8.BackgroundTransparency = 1;
        TextLabel8.FontFace = FONT_MEDIUM;
        TextLabel8.Text = v487;
        TextLabel8.TextColor3 = Color3_fromRGB_ret;
        TextLabel8.TextStrokeTransparency = 1;
        TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel8.ZIndex = 4;
        TextLabel8.Parent = Frame5;
        TextLabel8.TextSize = math.max(11, u69.text - 2);
        TextLabel8.TextWrapped = true;
        TextLabel8.Position = UDim2.fromOffset(u482 + 4, u476);
        TextLabel8.Size = UDim2.fromOffset(math.max(60, v470 - (u482 - 12) - 4), u481);
        u476 = u476 + (u481 + 10);

        if v473 and WinterCalendar.Ready(v459) then
            local u488, u489 = GameConsole.PixelButton(Frame5, "Claim", GameConsole.ACCENT);
            u488.Selectable = true;
            u488.ZIndex = 5;
            u489.FontFace = FONT_SEMI;
            u489.Text = string.format("Claim day %d", u461);
            u489.TextSize = u69.text;
            local CaptionShadow = u488:FindFirstChild("CaptionShadow");

            if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                CaptionShadow.Visible = false;
            end;

            local UDim2_fromOffset = UDim2.fromOffset;
            local math_round_ret = math.round(#u489.Text * u69.text * 0.62 + 48);
            u488.Size = UDim2_fromOffset(math.max(190, math_round_ret), u69.button);
            u488.Position = UDim2.fromOffset(12, u476);
            local u490 = false;
            u488.Activated:Connect(function() -- Line: 2756
                -- upvalues: ReplicatedStorage (ref), u490 (ref), GameAudio (ref), u489 (copy), u488 (copy), u461 (copy)
                local Events = ReplicatedStorage:FindFirstChild("Events");

                if Events then
                    Events = Events:FindFirstChild("Events");
                end;

                if not (Events and Events:IsA("RemoteEvent")) then
                    Events = nil;
                end;

                if u490 or not Events then
                    return;
                end;

                GameAudio.Play("DialogConfirm");
                u490 = true;
                u489.Text = "Claiming...";
                Events:FireServer("ClaimDoor");
                task.delay(15, function() -- Line: 2764
                    -- upvalues: u490 (ref), u488 (ref), u489 (ref), u461 (ref)
                    if u490 and u488.Parent then
                        u490 = false;
                        u489.Text = string.format("Claim day %d", u461);
                    end;
                end);
            end);
            u476 = u476 + (u69.button + 10);
        end;

        Frame5.Size = UDim2.fromOffset(p456 - p457, u476);
        local v491 = v468 + (u476 + 14);

        if u55 then
            local v492;

            if u56 then
                v492 = Color3_new_ret;
            else
                v492 = Color3_fromRGB_ret10;
            end;

            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "Notice";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_MEDIUM;
            TextLabel9.Text = u55;
            TextLabel9.TextColor3 = v492;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.ZIndex = 3;
            TextLabel9.Parent = ScrollingFrame2;
            TextLabel9.TextSize = u69.text;
            TextLabel9.TextWrapped = true;
            TextLabel9.Position = UDim2.fromOffset(p457, v491);
            TextLabel9.Size = UDim2.fromOffset(p456 - p457, u69.text * 2 + 4);
            v491 = v491 + (u69.text * 2 + 8);
        end;

        local v493 = (u69.narrow or p456 < 640) and 4 or 6;
        local math_floor_ret = math.floor((p456 - p457 - (v493 - 1) * 8) / v493);
        local v494;

        if u69.narrow then
            local math_round_ret = math.round(math_floor_ret * 0.8);
            v494 = math.clamp(math_round_ret, 72, 92);
        else
            local math_round_ret = math.round(math_floor_ret * 1.05);
            v494 = math.clamp(math_round_ret, 84, 124);
        end;

        for i, v in ipairs(DOORS) do
            local v495 = i <= v459.claimed;
            local v496 = i <= v459.unlocked;
            local v497 = i == v460;
            local v498;

            if v497 then
                v498 = WinterCalendar.Ready(v459);
            else
                v498 = v497;
            end;

            local v499;

            if i == u461 then
                v499 = Color3_fromRGB_ret8;
            elseif v495 or not v496 then
                v499 = Color3_fromRGB_ret6;
            else
                v499 = Color3_fromRGB_ret7;
            end;

            local v500 = GameConsole.Box("ImageButton", ScrollingFrame2, "Door" .. i, v499, 0);
            v500.Selectable = true;
            v500.ZIndex = 3;
            local ChatFill = v500:FindFirstChild("ChatFill");

            if ChatFill then
                ChatFill.ZIndex = 3;
            end;

            GameConsole.Pressable(v500);
            v500.Position = UDim2.fromOffset(p457 + (i - 1) % v493 * (math_floor_ret + 8), v491 + (i - 1) // v493 * (v494 + 8));
            v500.Size = UDim2.fromOffset(math_floor_ret, v494);

            if v497 then
                local UIStroke = Instance.new("UIStroke");
                local v501;

                if v498 then
                    v501 = GameConsole.ACCENT;
                else
                    v501 = Color3_fromRGB_ret9;
                end;

                UIStroke.Color = v501;
                UIStroke.Thickness = 3;
                UIStroke.Parent = v500;
            end;

            local v502;

            if v496 and not v495 then
                v502 = Color3_new_ret;
            else
                v502 = Color3_fromRGB_ret;
            end;

            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "Day";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_SEMI;
            TextLabel9.Text = "Day " .. i;
            TextLabel9.TextColor3 = v502;
            TextLabel9.TextStrokeTransparency = 1;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.ZIndex = 5;
            TextLabel9.Parent = v500;
            TextLabel9.TextSize = math.max(12, u69.text - 1);
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel9.Position = UDim2.fromOffset(0, 7);
            TextLabel9.Size = UDim2.new(1, 0, 0, u69.text + 4);
            local v503 = math.min(math_floor_ret, v494) * 0.4;
            local math_round_ret = math.round(v503);
            local v504 = itemIcon(v500, WinterCalendar.RewardIcon(v.reward), 5);
            v504.AnchorPoint = Vector2.new(0.5, 0.5);
            v504.Position = UDim2.fromScale(0.5, 0.52);
            v504.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
            local u505, v506;

            if v495 or not v496 then
                u505 = i;
                v506 = v;

                for _, descendant in ipairs(v504:GetDescendants()) do
                    if descendant:IsA("ImageLabel") then
                        descendant.ImageTransparency = v495 and 0.55 or 0.35;
                    end;
                end;
            else
                u505 = i;
                v506 = v;
            end;

            local v507;

            if v495 then
                v507 = "Claimed";
            elseif v498 then
                v507 = "Ready!";
            elseif v497 then
                v507 = string.format("%d%%", (math.floor(v459.progress / v506.target * 100)));
            else
                v507 = v496 and "Waiting" or (u505 == v459.unlocked + 1 and "Tomorrow" or "Locked");
            end;

            local v508;

            if v498 then
                v508 = GameConsole.ACCENT;
            elseif v497 then
                v508 = Color3_fromRGB_ret9;
            else
                v508 = Color3_fromRGB_ret;
            end;

            local TextLabel10 = Instance.new("TextLabel");
            TextLabel10.Name = "Foot";
            TextLabel10.BackgroundTransparency = 1;
            TextLabel10.FontFace = FONT_SEMI;
            TextLabel10.Text = v507;
            TextLabel10.TextColor3 = v508;
            TextLabel10.TextStrokeTransparency = 1;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.ZIndex = 5;
            TextLabel10.Parent = v500;
            TextLabel10.TextSize = math.max(11, u69.text - 2);
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel10.AnchorPoint = Vector2.new(0, 1);
            TextLabel10.Position = UDim2.new(0, 0, 1, -8);
            TextLabel10.Size = UDim2.new(1, 0, 0, u69.text + 4);
            v500.Activated:Connect(function() -- Line: 2839
                -- upvalues: u60 (ref), u505 (copy), GameAudio (ref), u55 (ref), u114 (ref)
                if u60 == u505 then
                    return;
                end;

                GameAudio.Play("InventorySelect");
                u60 = u505;
                u55 = nil;
                u114();
            end);
        end;

        local v509 = v491 + (math.ceil(#DOORS / v493) * (v494 + 8) + 10);
        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, v509 + p457);
        paintTimes();
    end;

    local function stars(p510: number) -- Line: 2855
        return string.rep("★", p510) .. string.rep("☆", 3 - p510);
    end;

    local function renderRift(p511: table, p512: number, p513: number) -- Line: 2862
        -- upvalues: script_Parent (ref), u69 (ref), itemIcon (ref), ScrollingFrame2 (copy), RiftRankConfig (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), u37 (copy), GameConsole (ref), Color3_fromRGB_ret3 (ref), RiftRankedView (ref), FONT_SEMI (ref), Color3_fromRGB_ret (ref), u68 (ref), FONT_MEDIUM (ref), TextService (ref), u49 (ref), u55 (ref), u56 (ref), u114 (ref), ReplicatedStorage (ref), u38 (copy), u36 (copy), GameAudio (ref), paintTimes (copy)
        local RiftConfig = require(script_Parent.RiftConfig);
        local RiftBlessings = require(script_Parent.RiftBlessings);
        local EnemyBestiary = require(script_Parent.EnemyBestiary);
        local v514 = p512 - p513;
        local v515 = u69.narrow and 48 or 72;
        local v516 = itemIcon(ScrollingFrame2, p511.icon, 3);
        v516.Position = UDim2.fromOffset(p513, p513);
        v516.Size = UDim2.fromOffset(v515, v515);
        local v517 = p513 + v515 + 14;
        local math_max_ret = math.max(120, p512 - v517);
        local SeasonAt = RiftRankConfig.SeasonAt;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v518 = SeasonAt((math.floor(ServerTimeNow)));
        local v519 = "Starlight Rift · " .. v518.label;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Name";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = v519;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.ZIndex = 3;
        TextLabel3.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel3);
        TextLabel3.TextSize = u69.head + 6;
        TextLabel3.TextWrapped = true;
        TextLabel3.Position = UDim2.fromOffset(v517, p513);
        TextLabel3.Size = UDim2.fromOffset(math_max_ret, u69.head + 12);
        local v520 = tonumber(p511.rp) or (tonumber(u37:GetAttribute(RiftRankConfig.ATTR_RP)) or 0);
        local v521 = RiftRankConfig.RankOf(v520);
        local v522 = p511.rankName or (u37:GetAttribute(RiftRankConfig.ATTR_RANK) or v521.def.name);
        local v523 = tostring(v522);
        local v524 = tonumber(p511.tier) or (tonumber(u37:GetAttribute(RiftRankConfig.ATTR_TIER)) or v521.def.tier);
        local v525 = tonumber(p511.emblem) or (tonumber(u37:GetAttribute(RiftRankConfig.ATTR_EMBLEM)) or v521.def.emblem);
        local Week = RiftConfig.Week;
        local ServerTimeNow2 = workspace:GetServerTimeNow();
        local v526 = Week((math.floor(ServerTimeNow2)));
        local v527 = RiftBlessings.Family(RiftConfig.Featured(v526));
        local v528 = not v527 and "Featured" or v527.name;
        local v529 = math.max(p513 + v515, p513 + u69.head + 18) + 10;
        local v530 = u69.narrow and 78 or 62;
        local v531 = GameConsole.Box("ImageLabel", ScrollingFrame2, "RiftStatusWell", Color3_fromRGB_ret3, 0);
        v531.Position = UDim2.fromOffset(p513, v529);
        v531.Size = UDim2.fromOffset(v514, v530);
        v531.ZIndex = 3;
        local ChatFill = v531:FindFirstChild("ChatFill");

        if ChatFill and ChatFill:IsA("GuiObject") then
            ChatFill.ZIndex = 3;
        end;

        local v532 = RiftRankedView.TierColor(v524);
        RiftRankedView.BadgeIcon(v531, v525, 22, 5).Position = UDim2.fromOffset(12, 10);
        local string_format_ret = string.format("Your Rank: %s (%s RP)", v523, RiftRankedView.Commas(v520));
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "RankLine";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI;
        TextLabel4.Text = string_format_ret;
        TextLabel4.TextColor3 = v532;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.ZIndex = 5;
        TextLabel4.Parent = v531;
        TextLabel4.TextSize = u69.narrow and 12 or 14;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.Position = UDim2.fromOffset(40, 11);
        TextLabel4.Size = UDim2.fromOffset(v514 - 54, 20);
        local Color3_fromRGB_ret33 = Color3.fromRGB(255, 216, 112);
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "ResetLine";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT_SEMI;
        TextLabel5.Text = "";
        TextLabel5.TextColor3 = Color3_fromRGB_ret33;
        TextLabel5.TextStrokeTransparency = 1;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.ZIndex = 5;
        TextLabel5.Parent = v531;
        TextLabel5.TextSize = u69.narrow and 11 or 13;
        TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;

        if u69.narrow then
            TextLabel5.Position = UDim2.fromOffset(12, 36);
            TextLabel5.Size = UDim2.fromOffset(v514 - 24, 16);
            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "FeatLine";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT_SEMI;
            TextLabel6.Text = "Featured: " .. v528 .. " (+10% RP)";
            TextLabel6.TextColor3 = Color3_fromRGB_ret;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.ZIndex = 5;
            TextLabel6.Parent = v531;
            TextLabel6.TextSize = 11;
            TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel6.Position = UDim2.fromOffset(12, 54);
            TextLabel6.Size = UDim2.fromOffset(v514 - 24, 16);
        else
            TextLabel5.Position = UDim2.fromOffset(12, 34);
            TextLabel5.Size = UDim2.fromOffset(180, 18);
            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "FeatLine";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT_SEMI;
            TextLabel6.Text = "·  Featured: " .. v528 .. " (+10% RP)";
            TextLabel6.TextColor3 = Color3_fromRGB_ret;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.ZIndex = 5;
            TextLabel6.Parent = v531;
            TextLabel6.TextSize = 13;
            TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel6.Position = UDim2.fromOffset(192, 34);
            TextLabel6.Size = UDim2.fromOffset(math.max(100, v514 - 204), 18);
        end;

        if p511.endsAt then
            table.insert(u68, {
                word = "Weekly Reset in ",
                label = TextLabel5,
                at = p511.endsAt
            });
        else
            TextLabel5.Text = "Weekly Reset active";
        end;

        local v533 = v529 + (v530 + 12);
        local v534 = {};

        for i, v in ipairs(RiftConfig.WORLDS) do
            local v535 = EnemyBestiary.Get(RiftConfig.Boss(v526, i));

            if v535 then
                table.insert(v534, string.format("%s in %s", v535.name, v.name));
            end;
        end;

        local v536 = {};
        local v537 = "Visit STARLIGHT to tune your team, check the 15 elemental reactions, and climb the " .. v518.label .. " leaderboard (resets on the 1st of every month UTC).";
        local v538;

        if #v534 > 0 then
            v538 = "This week\'s bosses: " .. table.concat(v534, ", ") .. ".";
        else
            v538 = nil;
        end;

        v536[1], v536[2] = v537, v538;

        for i, v in ipairs(v536) do
            if v then
                local TextLabel6 = Instance.new("TextLabel");
                TextLabel6.Name = "Line" .. i;
                TextLabel6.BackgroundTransparency = 1;
                TextLabel6.FontFace = FONT_MEDIUM;
                TextLabel6.Text = v;
                TextLabel6.TextColor3 = Color3_new_ret;
                TextLabel6.TextStrokeTransparency = 1;
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel6.ZIndex = 3;
                TextLabel6.Parent = ScrollingFrame2;
                TextLabel6.TextSize = u69.text;
                TextLabel6.TextWrapped = true;
                TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;
                local text = u69.text;
                local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams.Text = v;
                GetTextBoundsParams.Font = FONT_MEDIUM;
                GetTextBoundsParams.Size = text;
                GetTextBoundsParams.Width = math.max(1, v514);
                local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
                local v539;

                if success then
                    v539 = math.ceil(result.Y);
                else
                    v539 = text * 3;
                end;

                local v540 = v539 + 2;
                TextLabel6.Position = UDim2.fromOffset(p513, v533);
                TextLabel6.Size = UDim2.fromOffset(v514, v540);
                v533 = v533 + (v540 + 8);
            end;
        end;

        local v541 = v533 + 8;
        local v542 = u37:GetAttribute(RiftRankConfig.ATTR_HUB) == true;
        local u543;

        if u49 == nil then
            u543 = false;
        else
            u543 = u49.inWorld == true;
        end;

        local Character = u37.Character;
        local u544;

        if Character == nil then
            u544 = false;
        else
            u544 = Character:GetAttribute("WorldName") == RiftRankConfig.HUB_WORLD;
        end;

        local Attribute = u37:GetAttribute(RiftConfig.ROOM_ATTRIBUTE);
        local v545 = typeof(Attribute) ~= "number" and "Open Rift" or string.format("Back to your run · Room %d", Attribute);
        local v546 = u544 and "In Starlight Hub" or (v542 and "Go to Starlight" or "Visit Starlight Hub");
        local Color3_fromRGB_ret34 = Color3.fromRGB(30, 94, 130);
        local Color3_fromRGB_ret35 = Color3.fromRGB(46, 75, 89);

        local function doGoHub() -- Line: 2980
            -- upvalues: u544 (copy), u543 (copy), u55 (ref), u56 (ref), u114 (ref), ReplicatedStorage (ref), u38 (ref)
            if u544 then
                return;
            end;

            if not u543 then
                u55 = "Enter a world first.";
                u56 = false;
                u114();

                return;
            end;

            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:FindFirstChild("Events");
            end;

            if not (Events and Events:IsA("RemoteEvent")) then
                Events = nil;
            end;

            if not Events then
                return;
            end;

            u38.Close();
            Events:FireServer("goStarlight");
        end;

        local function doOpenRift() -- Line: 2994
            -- upvalues: script_Parent (ref), u38 (ref), u36 (ref), u37 (ref)
            local RiftPanel = script_Parent:FindFirstChild("RiftPanel");

            if not RiftPanel then
                return;
            end;

            u38.Close();
            require(RiftPanel).Get(u36, u37).Open();
        end;

        local math_max_ret2 = math.max(46, u69.button);
        local v547;

        if v542 then
            v547 = v545;
        else
            v547 = v546;
        end;

        local v548;

        if v542 then
            v548 = GameConsole.ACCENT;
        elseif u543 and not u544 then
            v548 = GameConsole.ACCENT;
        else
            v548 = Color3_fromRGB_ret35;
        end;

        local v549 = v548 == GameConsole.ACCENT;
        local v550;

        if v542 then
            v550 = doOpenRift;
        else
            v550 = doGoHub;
        end;

        if v542 then
            v545 = v546;
        end;

        if v542 then
            if u543 then
                if u544 then
                    Color3_fromRGB_ret34 = Color3_fromRGB_ret35;
                end;
            else
                Color3_fromRGB_ret34 = Color3_fromRGB_ret35;
            end;
        end;

        if v542 then
            doOpenRift = doGoHub;
        end;

        local math_round_ret = math.round(#v547 * (u69.text + 1) * 0.6 + 44);
        local math_max_ret3 = math.max(180, math_round_ret);
        local math_round_ret2 = math.round(#v545 * u69.text * 0.6 + 44);
        local math_max_ret4 = math.max(170, math_round_ret2);

        local function makeCta(p551: string, p552: string, p553, p554: boolean, p555: number, p556: number, p557: number, u558: function) -- Line: 3015
            -- upvalues: GameConsole (ref), ScrollingFrame2 (ref), math_max_ret2 (copy), FONT (ref), u69 (ref), GameAudio (ref)
            local v559, v560 = GameConsole.PixelButton(ScrollingFrame2, p551, p553);
            v559.Selectable = true;
            v559.ZIndex = 4;
            v559.Position = UDim2.fromOffset(p555, p556);
            v559.Size = UDim2.fromOffset(p557, math_max_ret2);
            v560.ZIndex = 5;
            v560.FontFace = FONT;
            v560.Text = p552;
            v560.TextSize = u69.text;

            if p554 then
                local CaptionShadow = v559:FindFirstChild("CaptionShadow");

                if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                    CaptionShadow.Visible = false;
                end;
            end;

            v559.Activated:Connect(function() -- Line: 3029
                -- upvalues: GameAudio (ref), u558 (copy)
                GameAudio.Play("Click");
                u558();
            end);
        end;

        local v561;

        if v514 < math_max_ret3 + 10 + math_max_ret4 then
            makeCta("RiftPrimary", v547, v548, v549, p513, v541, v514, v550);
            makeCta("RiftSecondary", v545, Color3_fromRGB_ret34, false, p513, v541 + math_max_ret2 + 8, v514, doOpenRift);
            v561 = v541 + (math_max_ret2 * 2 + 16);
        else
            makeCta("RiftPrimary", v547, v548, v549, p513, v541, math_max_ret3, v550);
            makeCta("RiftSecondary", v545, Color3_fromRGB_ret34, false, p513 + math_max_ret3 + 10, v541, math_max_ret4, doOpenRift);
            v561 = v541 + (math_max_ret2 + 10);
        end;

        if u55 then
            local v562 = GameConsole.Box("ImageLabel", ScrollingFrame2, "RiftNotice", Color3_fromRGB_ret3, 0);
            v562.Position = UDim2.fromOffset(p513, v561);
            v562.Size = UDim2.fromOffset(v514, 38);
            v562.ZIndex = 3;
            local ChatFill2 = v562:FindFirstChild("ChatFill");

            if ChatFill2 and ChatFill2:IsA("GuiObject") then
                ChatFill2.ZIndex = 3;
            end;

            local v563;

            if u56 then
                v563 = Color3_new_ret;
            else
                v563 = Color3.fromRGB(255, 180, 168);
            end;

            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "Notice";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT_SEMI;
            TextLabel6.Text = u55;
            TextLabel6.TextColor3 = v563;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.ZIndex = 4;
            TextLabel6.Parent = v562;
            TextLabel6.TextSize = u69.text;
            TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel6.Position = UDim2.fromOffset(12, 0);
            TextLabel6.Size = UDim2.new(1, -24, 1, 0);
            v561 = v561 + 46;
        end;

        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, v561 + p513);
        paintTimes();
    end;

    local function renderBonfire(u564: table, p565: number, p566: number) -- Line: 3066
        -- upvalues: u69 (ref), GameConsole (ref), ScrollingFrame2 (copy), AssetImages (ref), Color3_fromRGB_ret9 (ref), FONT_SEMI (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), u68 (ref), FONT_MEDIUM (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret (ref), itemIcon (ref), ItemAtlas (ref), PlayerPolicy (ref), u37 (copy), TextService (ref), GameAudio (ref), ReplicatedStorage (ref), u38 (copy), u49 (ref), button (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), u55 (ref), u114 (ref), u56 (ref), Color3_fromRGB_ret10 (ref), paintTimes (copy)
        local v567 = p565 - p566;
        local v568 = p566;

        local function commas(p569: number) -- Line: 3070
            local string_format = string.format;
            local math_floor_ret = math.floor(p569);

            return string_format("%d", (math.max(0, math_floor_ret))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
        end;

        local math_round_ret = math.round(v567 * 80 / 480);
        local math_clamp_ret = math.clamp(math_round_ret, 84, u69.narrow and 120 or 168);
        local v570 = GameConsole.Box("ImageLabel", ScrollingFrame2, "BonfireBanner", Color3.fromRGB(20, 10, 24), 0);
        v570.Position = UDim2.fromOffset(p566, v568);
        v570.Size = UDim2.fromOffset(v567, math_clamp_ret + 18);
        v570.ZIndex = 3;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "KeyArt";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = AssetImages.Get("bonfire_keyart.png");
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.ScaleType = Enum.ScaleType.Crop;
        ImageLabel2.Position = UDim2.fromOffset(7, 8);
        ImageLabel2.Size = UDim2.new(1, -17, 1, -18);
        ImageLabel2.ZIndex = 4;
        ImageLabel2.Parent = v570;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Tag";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = ImageLabel2;
        Frame5.BackgroundTransparency = 0.25;
        Frame5.BackgroundColor3 = Color3.fromRGB(16, 6, 10);
        Frame5.Position = UDim2.fromOffset(6, 6);
        Frame5.Size = UDim2.fromOffset(u69.narrow and 112 or 132, 20);
        Frame5.ZIndex = 5;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Text";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_SEMI;
        TextLabel3.Text = "FLAGSHIP EVENT";
        TextLabel3.TextColor3 = Color3_fromRGB_ret9;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.ZIndex = 5;
        TextLabel3.Parent = Frame5;
        TextLabel3.TextSize = 12;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel3.Size = UDim2.fromScale(1, 1);
        local v571 = v568 + (math_clamp_ret + 18 + 10);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Name";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = "Great Harvest Bonfire";
        TextLabel4.TextColor3 = Color3_new_ret;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel4);
        TextLabel4.TextSize = u69.head + 6;
        TextLabel4.Position = UDim2.fromOffset(p566, v571);
        TextLabel4.Size = UDim2.fromOffset(v567, u69.head + 8);
        local v572 = v571 + (u69.head + 10);
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "Time";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT_SEMI;
        TextLabel5.Text = "";
        TextLabel5.TextColor3 = Color3_fromRGB_ret9;
        TextLabel5.TextStrokeTransparency = 1;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.ZIndex = 3;
        TextLabel5.Parent = ScrollingFrame2;
        TextLabel5.TextSize = u69.text;
        TextLabel5.Position = UDim2.fromOffset(p566, v572);
        TextLabel5.Size = UDim2.fromOffset(v567, u69.text + 6);

        if u564.endsAt then
            table.insert(u68, {
                label = TextLabel5,
                at = u564.endsAt,
                word = u564.claimWindow and "Spend your EP: ends in " or "Burning now · ends in "
            });
        else
            TextLabel5.Text = u564.claimWindow and "Spend your Ember Points before it closes" or "Burning now";
        end;

        local v573 = v572 + (u69.text + 12);
        local v574 = tonumber(u564.globalStage) or 1;
        local v575 = tonumber(u564.globalEp) or 0;
        local v576 = tonumber(u564.nextStageNeed);
        local string_format_ret = string.format("Global Flame: Stage %d of 5 · %s · %s EP burned by everyone", v574, tostring(u564.stageName or "Bonfire Lit"), commas(v575));
        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "Flame";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT_MEDIUM;
        TextLabel6.Text = string_format_ret;
        TextLabel6.TextColor3 = Color3_new_ret;
        TextLabel6.TextStrokeTransparency = 1;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.ZIndex = 3;
        TextLabel6.Parent = ScrollingFrame2;
        TextLabel6.TextSize = u69.text - 1;
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel6.Position = UDim2.fromOffset(p566, v573);
        TextLabel6.Size = UDim2.fromOffset(v567, u69.text + 4);
        local v577 = v573 + (u69.text + 8);
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "FlameTrack";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.Parent = ScrollingFrame2;
        Frame6.BackgroundTransparency = 0;
        Frame6.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame6.Position = UDim2.fromOffset(p566, v577);
        Frame6.Size = UDim2.fromOffset(v567, 12);
        Frame6.ZIndex = 3;
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Fill";
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;
        Frame7.Parent = Frame6;
        Frame7.BackgroundTransparency = 0;
        Frame7.BackgroundColor3 = Color3.fromRGB(255, 176, 52);
        Frame7.Size = UDim2.fromScale((not v576 or v576 <= 0) and 1 or math.clamp(v575 / v576, 0.03, 1), 1);
        Frame7.ZIndex = 4;
        local v578 = v577 + 16;

        if u564.nextStageLine then
            local v579 = "Next stage: " .. tostring(u564.nextStageLine);
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Next";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_MEDIUM;
            TextLabel7.Text = v579;
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.ZIndex = 3;
            TextLabel7.Parent = ScrollingFrame2;
            TextLabel7.TextSize = math.max(11, u69.text - 2);
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.Position = UDim2.fromOffset(p566, v578);
            TextLabel7.Size = UDim2.fromOffset(v567, u69.text + 2);
            v578 = v578 + (u69.text + 6);
        end;

        local u580 = v578 + 6;
        local u581 = u69.narrow and 50 or 58;
        local math_floor_ret = math.floor((v567 - 8) / 2);

        local function statWell(p582: string, p583: number, p584: any, p585: string, p586: string, p587) -- Line: 3157
            -- upvalues: ScrollingFrame2 (ref), Color3_fromRGB_ret3 (ref), u580 (ref), math_floor_ret (copy), u581 (copy), itemIcon (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), u69 (ref), FONT_SEMI (ref)
            local Frame8 = Instance.new("Frame");
            Frame8.Name = p582;
            Frame8.BackgroundTransparency = 1;
            Frame8.BorderSizePixel = 0;
            Frame8.Parent = ScrollingFrame2;
            Frame8.BackgroundTransparency = 0;
            Frame8.BackgroundColor3 = Color3_fromRGB_ret3;
            Frame8.Position = UDim2.fromOffset(p583, u580);
            Frame8.Size = UDim2.fromOffset(math_floor_ret, u581);
            Frame8.ZIndex = 3;
            local v588 = u581 - 18;
            local v589 = itemIcon(Frame8, p584, 4);
            v589.Position = UDim2.fromOffset(9, 9);
            v589.Size = UDim2.fromOffset(v588, v588);
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Head";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_MEDIUM;
            TextLabel7.Text = p585;
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.ZIndex = 4;
            TextLabel7.Parent = Frame8;
            TextLabel7.TextSize = math.max(10, u69.text - 4);
            TextLabel7.Position = UDim2.fromOffset(v588 + 17, 7);
            TextLabel7.Size = UDim2.new(1, -(v588 + 24), 0, 14);
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Value";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = p586;
            TextLabel8.TextColor3 = p587;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.ZIndex = 4;
            TextLabel8.Parent = Frame8;
            TextLabel8.TextSize = u69.text + 1;
            TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel8.Position = UDim2.fromOffset(v588 + 17, 21);
            TextLabel8.Size = UDim2.new(1, -(v588 + 24), 0, u581 - 28);
        end;

        statWell("MyEP", p566, "bonfire_logo.png", "YOUR EMBER POINTS", commas(tonumber(u564.ep) or 0) .. " EP", Color3_fromRGB_ret9);
        local v590 = tonumber(u564.featuredBlockId) or 5666;
        local v591 = ItemAtlas[v590];
        statWell("BonusCrop", p566 + math_floor_ret + 8, v590, "TODAY\'S +50% CROP", not v591 and "Featured crop" or v591.name, Color3_new_ret);
        u580 = u580 + (u581 + 12);
        local v592 = PlayerPolicy.IsPaidRandomRestricted(u37) and "Trade Ember Points for Delve Tomes, Pet Treats, auras, /sb styles, chat bubbles, respawn effects and tradeable relics." or "Trade Ember Points for Lunarium and Special Tokens for the banners, auras, /sb styles, chat bubbles, respawn effects and tradeable relics.";

        for i, v in ipairs({ "Burn spare farmables (rarity 20+, seeds count double) or Gems to earn Ember Points and grow the Global Flame with every server.", v592 }) do
            local v593 = v567 - 18;
            local Frame8 = Instance.new("Frame");
            Frame8.Name = "Dot" .. i;
            Frame8.BackgroundTransparency = 1;
            Frame8.BorderSizePixel = 0;
            Frame8.Parent = ScrollingFrame2;
            Frame8.BackgroundTransparency = 0;
            Frame8.BackgroundColor3 = Color3.fromRGB(255, 168, 58);
            Frame8.Position = UDim2.fromOffset(p566 + 2, u580 + math.round(u69.text * 0.45));
            Frame8.Size = UDim2.fromOffset(6, 6);
            Frame8.ZIndex = 3;
            local v594;

            if i == 1 then
                v594 = Color3_new_ret;
            else
                v594 = Color3_fromRGB_ret;
            end;

            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Line" .. i;
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_MEDIUM;
            TextLabel7.Text = v;
            TextLabel7.TextColor3 = v594;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.ZIndex = 3;
            TextLabel7.Parent = ScrollingFrame2;
            TextLabel7.TextSize = u69.text;
            TextLabel7.TextWrapped = true;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
            local text = u69.text;
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams.Text = v;
            GetTextBoundsParams.Font = FONT_MEDIUM;
            GetTextBoundsParams.Size = text;
            GetTextBoundsParams.Width = math.max(1, v593);
            local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
            local v595;

            if success then
                v595 = math.ceil(result.Y);
            else
                v595 = text * 3;
            end;

            local v596 = v595 + 2;
            TextLabel7.Position = UDim2.fromOffset(p566 + 16, u580);
            TextLabel7.Size = UDim2.fromOffset(v593, v596);
            u580 = u580 + (v596 + 8);
        end;

        u580 = u580 + 6;
        local v597, v598 = GameConsole.PixelButton(ScrollingFrame2, "OpenBonfire", Color3.fromRGB(246, 174, 48));
        v597.Selectable = true;
        v597.ZIndex = 4;
        v598.ZIndex = 6;
        local CaptionShadow = v597:FindFirstChild("CaptionShadow");

        if CaptionShadow and CaptionShadow:IsA("TextLabel") then
            CaptionShadow.Visible = false;
        end;

        v598.FontFace = FONT_SEMI;
        v598.Text = "Open Harvest Bonfire";
        v598.TextSize = u69.text + 1;
        local math_round_ret2 = math.round(#v598.Text * (u69.text + 1) * 0.62 + 44);
        local math_max_ret = math.max(220, math_round_ret2);
        v597.Size = UDim2.fromOffset(math_max_ret, u69.button);
        v597.Position = UDim2.fromOffset(p566, u580);
        v597.Activated:Connect(function() -- Line: 3224
            -- upvalues: GameAudio (ref), ReplicatedStorage (ref), u38 (ref)
            GameAudio.Play("InventorySelect");
            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:FindFirstChild("Events");
            end;

            if not (Events and Events:IsA("RemoteEvent")) then
                Events = nil;
            end;

            u38.Close();

            if Events then
                Events:FireServer("OpenBonfire");
            end;
        end);
        local v599;

        if u49 == nil then
            v599 = false;
        else
            v599 = u49.inWorld;
        end;

        local v600 = p566 + math_max_ret + 10;
        local v601 = u580;

        if p565 < v600 + 170 then
            v601 = u580 + u69.button + 8;
            v600 = p566;
        end;

        local v602;

        if v599 then
            v602 = Color3_fromRGB_ret5;
        else
            v602 = Color3_fromRGB_ret6;
        end;

        button(ScrollingFrame2, "GoBonfire", "Go to BONFIRE", v602, v600, v601, function() -- Line: 3236
            -- upvalues: u49 (ref), u55 (ref), u114 (ref), ReplicatedStorage (ref), u38 (ref), u564 (copy)
            if not (u49 and u49.inWorld) then
                u55 = "Enter a world first.";
                u114();

                return;
            end;

            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:FindFirstChild("Events");
            end;

            if not (Events and Events:IsA("RemoteEvent")) then
                Events = nil;
            end;

            if not Events then
                return;
            end;

            u38.Close();
            Events:FireServer("Warp", u564.key);
        end);
        u580 = v601 + u69.button + 10;

        if u55 then
            local v603;

            if u56 then
                v603 = Color3_new_ret;
            else
                v603 = Color3_fromRGB_ret10;
            end;

            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Notice";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_MEDIUM;
            TextLabel7.Text = u55;
            TextLabel7.TextColor3 = v603;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.ZIndex = 3;
            TextLabel7.Parent = ScrollingFrame2;
            TextLabel7.TextSize = u69.text;
            TextLabel7.TextWrapped = true;
            TextLabel7.Position = UDim2.fromOffset(p566, u580);
            TextLabel7.Size = UDim2.fromOffset(v567, u69.text * 2 + 4);
            u580 = u580 + (u69.text * 2 + 8);
        end;

        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, u580 + p566);
        paintTimes();
    end;

    local function renderDungeon(p604: table, p605: number, p606: number) -- Line: 3261
        -- upvalues: script_Parent (ref), WinterCalendar (ref), u69 (ref), itemIcon (ref), ScrollingFrame2 (copy), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), u37 (copy), FONT_SEMI (ref), TextService (ref), Color3_fromRGB_ret9 (ref), u68 (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), ReplicatedStorage (ref), button (copy), u38 (copy), u36 (copy), Color3_fromRGB_ret4 (ref), paintTimes (copy)
        local DungeonConfig = require(script_Parent.DungeonConfig);
        local DungeonPanel = require(script_Parent.DungeonPanel);
        local Commas = WinterCalendar.Commas;
        local v607 = u69.narrow and 48 or 72;
        local v608 = itemIcon(ScrollingFrame2, p604.icon, 3);
        v608.Position = UDim2.fromOffset(p606, p606);
        v608.Size = UDim2.fromOffset(v607, v607);
        local v609 = p606 + v607 + 14;
        local v610 = p605 - v609;
        local SeasonAt = DungeonConfig.SeasonAt;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v611 = SeasonAt((math.floor(ServerTimeNow)));
        local v612 = "Dungeons · " .. v611.label;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Name";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = v612;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.ZIndex = 3;
        TextLabel3.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel3);
        TextLabel3.TextSize = u69.head + 6;
        TextLabel3.Position = UDim2.fromOffset(v609, p606);
        TextLabel3.Size = UDim2.fromOffset(v610, u69.head + 10);
        local v613 = tonumber(p604.delveLevel) or (tonumber(u37:GetAttribute("DungeonLevel")) or 0);
        local v614 = tonumber(p604.delveLevelMax) or (tonumber(DungeonConfig.DELVE_LEVEL_MAX) or 50);
        local v615 = tonumber(p604.weeklyPts) or (tonumber(u37:GetAttribute("DungeonWeeklyPts")) or 0);
        local v616 = tonumber(p604.weeklyCap) or (tonumber(DungeonConfig.WEEKLY_POINTS_CAP) or 14000);
        local v617 = tonumber(p604.weeklyResetAt) or 0;
        local v618 = p606 + u69.head + 12;
        local string_format_ret = string.format("FREE ENTRY  ·  Delve Lv.%d/%d  ·  Weekly %s/%s", v613, v614, Commas(v615), Commas(v616));
        local v619;

        if u69.narrow then
            v619 = u69.text;
        else
            v619 = u69.head;
        end;

        local Color3_fromRGB_ret33 = Color3.fromRGB(148, 250, 190);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "DivergentSummary";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI;
        TextLabel4.Text = string_format_ret;
        TextLabel4.TextColor3 = Color3_fromRGB_ret33;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel4);
        TextLabel4.TextSize = v619;
        TextLabel4.TextWrapped = true;
        TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = string_format_ret;
        GetTextBoundsParams.Font = FONT_SEMI;
        GetTextBoundsParams.Size = v619;
        GetTextBoundsParams.Width = math.max(1, v610);
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
        local v620;

        if success then
            v620 = math.ceil(result.Y);
        else
            v620 = v619 * 3;
        end;

        local v621 = v620 + 2;
        TextLabel4.Position = UDim2.fromOffset(v609, v618);
        TextLabel4.Size = UDim2.fromOffset(v610, v621);
        local v622 = v618 + (v621 + 4);

        if os.time() < v617 then
            local math_max_ret = math.max(12, u69.text - 1);
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "WeeklyReset";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_SEMI;
            TextLabel5.Text = "";
            TextLabel5.TextColor3 = Color3_fromRGB_ret9;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 3;
            TextLabel5.Parent = ScrollingFrame2;
            InventoryChrome.Shadow(TextLabel5);
            TextLabel5.TextSize = math_max_ret;
            TextLabel5.Position = UDim2.fromOffset(v609, v622);
            TextLabel5.Size = UDim2.fromOffset(v610, math_max_ret + 6);
            table.insert(u68, {
                word = "Weekly reset in ",
                label = TextLabel5,
                at = v617
            });
            v622 = v622 + (math_max_ret + 8);
        end;

        local v623 = u37:GetAttribute("DungeonRank") or "Glimmer III";
        local v624 = tostring(v623);
        local v625 = u37:GetAttribute("DungeonEmblem") or "spark";
        local v626 = tostring(v625);
        local v627 = tonumber(u37:GetAttribute("DungeonRP")) or 0;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "RankRow";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = ScrollingFrame2;
        Frame5.ZIndex = 3;
        Frame5.Position = UDim2.fromOffset(v609, v622 + 2);
        Frame5.Size = UDim2.fromOffset(v610, 24);
        local color2 = DungeonConfig.RankOf(v627).def.color;
        DungeonPanel.DrawEmblem(Frame5, v626, color2, 20, 4).Position = UDim2.fromOffset(0, 2);
        local string_format_ret2 = string.format("Your Rank: %s (%d RP)", v624, v627);
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "RankText";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT_SEMI;
        TextLabel5.Text = string_format_ret2;
        TextLabel5.TextColor3 = color2;
        TextLabel5.TextStrokeTransparency = 1;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.ZIndex = 4;
        TextLabel5.Parent = Frame5;
        TextLabel5.TextSize = u69.text;
        TextLabel5.Position = UDim2.fromOffset(26, 0);
        TextLabel5.Size = UDim2.new(1, -26, 1, 0);
        local v628 = math.max(p606 + v607, v622 + 26) + 14;

        for i, v in ipairs({ "Enter solo or with up to 4 friends for free anytime. Clear real-time waves, take Lich upgrades, and earn Divergent Points toward the 14,000-pt Weekly Track every Monday.", "Earn Delve XP and Rank Points all month toward the Lv.50 Delve Pass and Season Leaderboard. Both reset on the 1st of every month (00:00 UTC)." }) do
            local v629;

            if i == 1 then
                v629 = Color3_new_ret;
            else
                v629 = Color3_fromRGB_ret;
            end;

            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "Line" .. i;
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT_MEDIUM;
            TextLabel6.Text = v;
            TextLabel6.TextColor3 = v629;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.ZIndex = 3;
            TextLabel6.Parent = ScrollingFrame2;
            TextLabel6.TextSize = u69.text;
            TextLabel6.TextWrapped = true;
            TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;
            local text = u69.text;
            local GetTextBoundsParams2 = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams2.Text = v;
            GetTextBoundsParams2.Font = FONT_MEDIUM;
            GetTextBoundsParams2.Size = text;
            GetTextBoundsParams2.Width = math.max(1, p605 - p606);
            local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams2);
            local v630;

            if success2 then
                v630 = math.ceil(result2.Y);
            else
                v630 = text * 3;
            end;

            local v631 = v630 + 2;
            TextLabel6.Position = UDim2.fromOffset(p606, v628);
            TextLabel6.Size = UDim2.fromOffset(p605 - p606, v631);
            v628 = v628 + (v631 + 8);
        end;

        local v632 = v628 + 8;
        local u633 = u37:GetAttribute("DungeonDelved") == true;
        local u634 = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("Dungeon");
        button(ScrollingFrame2, "GoDelve", u633 and "Go to Delve" or "Open Dungeon Menu", Color3_fromRGB_ret4, p606 + button(ScrollingFrame2, "EnterDungeon", u633 and "Open Dungeon" or "Visit Delve Hub", Color3.fromRGB(170, 120, 255), p606, v632, function() -- Line: 3348
            -- upvalues: u38 (ref), u633 (copy), u634 (copy), DungeonPanel (copy), u36 (ref), u37 (ref)
            u38.Close();

            if u633 then
                DungeonPanel.Get(u36, u37).Open("Play");
            elseif u634 and u634:IsA("RemoteEvent") then
                u634:FireServer("goDelve");
            end;
        end).Size.X.Offset + 10, v632, function() -- Line: 3357
            -- upvalues: u38 (ref), u633 (copy), u634 (copy), DungeonPanel (copy), u36 (ref), u37 (ref)
            u38.Close();

            if u633 then
                if u634 and u634:IsA("RemoteEvent") then
                    u634:FireServer("goDelve");
                end;
            else
                DungeonPanel.Get(u36, u37).Open("Play");
            end;
        end);
        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, v632 + (u69.button + 8) + p606);
        paintTimes();
    end;

    local function renderGloom(u635: table, p636: number, p637: number) -- Line: 3372
        -- upvalues: u69 (ref), itemIcon (ref), ScrollingFrame2 (copy), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), Color3_fromRGB_ret9 (ref), FONT_SEMI (ref), u68 (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), TextService (ref), u49 (ref), button (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), u55 (ref), u114 (ref), ReplicatedStorage (ref), u38 (copy), Color3_fromRGB_ret4 (ref), script_Parent (ref), paintTimes (copy)
        local v638 = u69.narrow and 48 or 72;
        local v639 = itemIcon(ScrollingFrame2, u635.icon, 3);
        v639.Position = UDim2.fromOffset(p637, p637);
        v639.Size = UDim2.fromOffset(v638, v638);
        local v640 = p637 + v638 + 14;
        local v641 = p636 - v640;
        local name = u635.name;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Name";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = name;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.ZIndex = 3;
        TextLabel3.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel3);
        TextLabel3.TextSize = u69.head + 6;
        TextLabel3.Position = UDim2.fromOffset(v640, p637);
        TextLabel3.Size = UDim2.fromOffset(v641, u69.head + 10);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Time";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI;
        TextLabel4.Text = "";
        TextLabel4.TextColor3 = Color3_fromRGB_ret9;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = ScrollingFrame2;
        TextLabel4.TextSize = u69.head;
        TextLabel4.Position = UDim2.fromOffset(v640, p637 + u69.head + 12);
        TextLabel4.Size = UDim2.fromOffset(v641, u69.head + 6);

        if u635.endsAt then
            table.insert(u68, {
                word = "New bounties in ",
                label = TextLabel4,
                at = u635.endsAt
            });
        end;

        local v642 = math.max(p637 + v638, p637 + u69.head * 2 + 18) + 14;
        local v643 = { u635.doing or "" };

        for _, v in ipairs(u635.about or {}) do
            table.insert(v643, v);
        end;

        for i, v in ipairs(v643) do
            local v644;

            if i == 1 then
                v644 = Color3_new_ret;
            else
                v644 = Color3_fromRGB_ret;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Line" .. i;
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_MEDIUM;
            TextLabel5.Text = v;
            TextLabel5.TextColor3 = v644;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 3;
            TextLabel5.Parent = ScrollingFrame2;
            TextLabel5.TextSize = u69.text;
            TextLabel5.TextWrapped = true;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
            local text = u69.text;
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams.Text = v;
            GetTextBoundsParams.Font = FONT_MEDIUM;
            GetTextBoundsParams.Size = text;
            GetTextBoundsParams.Width = math.max(1, p636 - p637);
            local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
            local v645;

            if success then
                v645 = math.ceil(result.Y);
            else
                v645 = text * 3;
            end;

            local v646 = v645 + 2;
            TextLabel5.Position = UDim2.fromOffset(p637, v642);
            TextLabel5.Size = UDim2.fromOffset(p636 - p637, v646);
            v642 = v642 + (v646 + 8);
        end;

        local v647 = v642 + 8;
        local v648;

        if u49 == nil then
            v648 = false;
        else
            v648 = u49.inWorld;
        end;

        local v649;

        if v648 then
            v649 = Color3_fromRGB_ret5;
        else
            v649 = Color3_fromRGB_ret6;
        end;

        button(ScrollingFrame2, "Menu", "Ghost Bounties", Color3_fromRGB_ret4, p637 + (button(ScrollingFrame2, "Go", "Go to Gloom Manor", v649, p637, v647, function() -- Line: 3405
            -- upvalues: u49 (ref), u55 (ref), u114 (ref), ReplicatedStorage (ref), u38 (ref), u635 (copy)
            if not (u49 and u49.inWorld) then
                u55 = "Enter a world first.";
                u114();

                return;
            end;

            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:FindFirstChild("Events");
            end;

            if not (Events and Events:IsA("RemoteEvent")) then
                Events = nil;
            end;

            if not Events then
                return;
            end;

            u38.Close();
            Events:FireServer("Warp", u635.key);
        end).Size.X.Offset + 10), v647, function() -- Line: 3417
            -- upvalues: u38 (ref), script_Parent (ref)
            u38.Close();
            local GloomPanel = script_Parent:FindFirstChild("GloomPanel");

            if GloomPanel then
                require(GloomPanel).Open(nil, "bounties");
            end;
        end);
        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, v647 + (u69.button + 8) + p637);
        paintTimes();
    end;

    local function openMoonspire() -- Line: 3428
        -- upvalues: script_Parent (ref), u38 (copy), u36 (copy), u37 (copy)
        local MoonspireScreen = script_Parent:FindFirstChild("MoonspireScreen");

        if not MoonspireScreen then
            return;
        end;

        local success, result = pcall(function() -- Line: 3431
            -- upvalues: u38 (ref), MoonspireScreen (copy), u36 (ref), u37 (ref)
            u38.Close();
            require(MoonspireScreen).Get(u36, u37).Open();
        end);

        if not success then
            warn("[EventsPanel] MoonspireScreen: " .. tostring(result));
        end;
    end;

    local function renderTower(p650: table, p651: number, p652: number) -- Line: 3439
        -- upvalues: u57 (ref), u69 (ref), itemIcon (ref), ScrollingFrame2 (copy), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), Color3_fromRGB_ret9 (ref), FONT_SEMI (ref), u68 (ref), TowerConfig (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), TextService (ref), u37 (copy), GameConsole (ref), GameAudio (ref), openMoonspire (copy), paintTimes (copy)
        local v653 = u57;
        local v654 = u69.narrow and 48 or 72;
        local v655 = itemIcon(ScrollingFrame2, p650.icon, 3);
        v655.Position = UDim2.fromOffset(p652, p652);
        v655.Size = UDim2.fromOffset(v654, v654);
        local v656 = p652 + v654 + 14;
        local v657 = p651 - v656;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Name";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = "Moonspire";
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.ZIndex = 3;
        TextLabel3.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel3);
        TextLabel3.TextSize = u69.head + 6;
        TextLabel3.Position = UDim2.fromOffset(v656, p652);
        TextLabel3.Size = UDim2.fromOffset(v657, u69.head + 10);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Time";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI;
        TextLabel4.Text = "";
        TextLabel4.TextColor3 = Color3_fromRGB_ret9;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = ScrollingFrame2;
        TextLabel4.TextSize = u69.head;
        TextLabel4.Position = UDim2.fromOffset(v656, p652 + u69.head + 10);
        TextLabel4.Size = UDim2.fromOffset(v657, u69.head + 6);
        local v658;

        if v653 then
            v658 = v653.endsAt;
        else
            v658 = p650.endsAt;
        end;

        if v658 then
            table.insert(u68, {
                word = "Cycle ends in ",
                label = TextLabel4,
                at = v658
            });
        end;

        local v659 = 0;
        local v660;

        if v653 and typeof(v653.stars) == "table" then
            v660 = p652;

            for _, v in ipairs(v653.stars) do
                v659 = v659 + v;
            end;
        else
            v660 = p652;
        end;

        local v661 = not v653 and "" or string.format("★ %d / %d", v659, TowerConfig.FLOORS * 3);
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "Stars";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT_SEMI;
        TextLabel5.Text = v661;
        TextLabel5.TextColor3 = Color3_new_ret;
        TextLabel5.TextStrokeTransparency = 1;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.ZIndex = 3;
        TextLabel5.Parent = ScrollingFrame2;
        TextLabel5.TextSize = u69.text;
        TextLabel5.Position = UDim2.fromOffset(v656, v660 + u69.head * 2 + 18);
        TextLabel5.Size = UDim2.fromOffset(v657, u69.text + 6);
        local v662 = math.max(v660 + v654, v660 + u69.head * 2 + 24 + u69.text) + 14;
        local string_format_ret = string.format("Twelve floors of tougher pet battles, resetting every Monday (00:00 UTC). No Glow needed. From floor %d up you climb with two teams: Team 1 takes wave 1, Team 2 takes wave 2. Stars add up to Lunarium and Special Tokens you collect yourself.", TowerConfig.TWO_TEAMS_FROM);
        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "About";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT_MEDIUM;
        TextLabel6.Text = string_format_ret;
        TextLabel6.TextColor3 = Color3_fromRGB_ret;
        TextLabel6.TextStrokeTransparency = 1;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.ZIndex = 3;
        TextLabel6.Parent = ScrollingFrame2;
        TextLabel6.TextSize = u69.text;
        TextLabel6.TextWrapped = true;
        local text = u69.text;
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = string_format_ret;
        GetTextBoundsParams.Font = FONT_MEDIUM;
        GetTextBoundsParams.Size = text;
        GetTextBoundsParams.Width = math.max(1, p651 - p652);
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
        local v663;

        if success then
            v663 = math.ceil(result.Y);
        else
            v663 = text * 3;
        end;

        TextLabel6.Position = UDim2.fromOffset(p652, v662);
        TextLabel6.Size = UDim2.fromOffset(p651 - p652, v663);
        local v664 = v662 + (v663 + 10);
        local v665;

        if v653 then
            v665 = tonumber(v653.cycle);
        else
            v665 = nil;
        end;

        local Turbulence = TowerConfig.Turbulence;

        if not v665 then
            local Cycle = TowerConfig.Cycle;
            local ServerTimeNow = workspace:GetServerTimeNow();
            v665 = Cycle((math.floor(ServerTimeNow)));
        end;

        local v666 = Turbulence(v665);
        local v667 = "Memory Turbulence: " .. v666.name;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Turbulence";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_SEMI;
        TextLabel7.Text = v667;
        TextLabel7.TextColor3 = Color3_fromRGB_ret9;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.ZIndex = 3;
        TextLabel7.Parent = ScrollingFrame2;
        TextLabel7.TextSize = u69.text;
        TextLabel7.Position = UDim2.fromOffset(p652, v664);
        TextLabel7.Size = UDim2.fromOffset(p651 - p652, u69.text + 6);
        local v668 = v664 + (u69.text + 12);
        local Cycle = TowerConfig.Cycle;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v669 = Cycle((math.floor(ServerTimeNow)));
        local v670 = TowerConfig.Claimable(TowerConfig.Parse(u37:GetAttribute(TowerConfig.ATTRIBUTE), v669));

        if v670 > 0 then
            local v671 = v670 == 1 and "1 star reward is ready to collect." or string.format("%d star rewards are ready to collect.", v670);
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Ready";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = v671;
            TextLabel8.TextColor3 = Color3_new_ret;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.ZIndex = 3;
            TextLabel8.Parent = ScrollingFrame2;
            TextLabel8.TextSize = u69.text;
            TextLabel8.Position = UDim2.fromOffset(p652, v668);
            TextLabel8.Size = UDim2.fromOffset(p651 - p652, u69.text + 6);
            v668 = v668 + (u69.text + 12);
        end;

        local v672, v673 = GameConsole.PixelButton(ScrollingFrame2, "Enter", GameConsole.ACCENT);
        v672.Selectable = true;
        v672.ZIndex = 3;
        v673.ZIndex = 4;
        v673.FontFace = FONT_SEMI;
        v673.Text = "Enter the Moonspire";
        v673.TextSize = u69.text + 3;
        local CaptionShadow = v672:FindFirstChild("CaptionShadow");

        if CaptionShadow and CaptionShadow:IsA("TextLabel") then
            CaptionShadow.Visible = false;
        end;

        v672.Position = UDim2.fromOffset(p652, v668);
        v672.Size = UDim2.fromOffset(math.min(p651 - p652, 320), u69.button);
        v672.Activated:Connect(function() -- Line: 3503
            -- upvalues: GameAudio (ref), openMoonspire (ref)
            GameAudio.Play("InventorySelect");
            openMoonspire();
        end);
        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, v668 + (u69.button + 8) + p652);
        paintTimes();
    end;

    local function renderSpecialPass(p674: table, p675: number, p676: number) -- Line: 3512
        -- upvalues: specialPassVisible (copy), readSpecialPassState (copy), u69 (ref), itemIcon (ref), ScrollingFrame2 (copy), SpecialPassConfig (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), TextService (ref), Color3_fromRGB_ret9 (ref), FONT_SEMI (ref), GameConsole (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret30 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret28 (ref), u68 (ref), u66 (copy), GameAudio (ref), script_Parent (ref), ReplicatedStorage (ref), u55 (ref), u114 (ref), u46 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), u56 (ref), Color3_fromRGB_ret10 (ref), paintTimes (copy)
        if not specialPassVisible() then
            return;
        end;

        local function formatCommas(p677: number) -- Line: 3516
            local math_floor_ret = math.floor(p677);
            local math_max_ret = math.max(0, math_floor_ret);

            return tostring(math_max_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
        end;

        local u678 = readSpecialPassState(p674);
        local math_max_ret = math.max(180, p675 - p676);
        local v679 = u69.narrow and 52 or 72;
        local v680 = itemIcon(ScrollingFrame2, SpecialPassConfig.ICON_IMAGE, 3);
        v680.Position = UDim2.fromOffset(p676, p676);
        v680.Size = UDim2.fromOffset(v679, v679);
        local v681 = p676 + v679 + 14;
        local math_max_ret2 = math.max(120, p675 - v681);
        local TITLE = SpecialPassConfig.TITLE;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Name";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = TITLE;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.ZIndex = 3;
        TextLabel3.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel3);
        TextLabel3.TextSize = u69.head + 6;
        TextLabel3.TextWrapped = true;
        local v682 = u69.head + 6;
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = TITLE;
        GetTextBoundsParams.Font = FONT;
        GetTextBoundsParams.Size = v682;
        GetTextBoundsParams.Width = math.max(1, math_max_ret2);
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
        local v683;

        if success then
            v683 = math.ceil(result.Y);
        else
            v683 = v682 * 3;
        end;

        local v684 = v683 + 2;
        TextLabel3.Position = UDim2.fromOffset(v681, p676);
        TextLabel3.Size = UDim2.fromOffset(math_max_ret2, v684);
        local v685;

        if u678.policySubstituted then
            local string_format = string.format;
            local math_floor_ret = math.floor(u678.dailyGemsSubstitute);
            local math_max_ret3 = math.max(0, math_floor_ret);
            v685 = string_format("Regional substitute: +%s Gems per UTC day", (tostring(math_max_ret3):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")));
        else
            local string_format = string.format;
            local price = u678.price;
            local math_floor_ret = math.floor(u678.totalLunarium);
            local math_max_ret3 = math.max(0, math_floor_ret);
            v685 = string_format("%d R$ | %s Lunarium over %d days", price, tostring(math_max_ret3):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""), SpecialPassConfig.DAYS_PER_BUY);
        end;

        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Subtitle";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI;
        TextLabel4.Text = v685;
        TextLabel4.TextColor3 = Color3_fromRGB_ret9;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = ScrollingFrame2;
        TextLabel4.TextSize = u69.text;
        TextLabel4.TextWrapped = true;
        local text = u69.text;
        local GetTextBoundsParams2 = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams2.Text = v685;
        GetTextBoundsParams2.Font = FONT_SEMI;
        GetTextBoundsParams2.Size = text;
        GetTextBoundsParams2.Width = math.max(1, math_max_ret2);
        local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams2);
        local v686;

        if success2 then
            v686 = math.ceil(result2.Y);
        else
            v686 = text * 3;
        end;

        local v687 = v686 + 2;
        TextLabel4.Position = UDim2.fromOffset(v681, p676 + v684 + 4);
        TextLabel4.Size = UDim2.fromOffset(math_max_ret2, v687);
        local v688 = math.max(p676 + v679, p676 + v684 + 4 + v687) + 14;
        local v689 = u69.narrow and 10 or 14;
        local math_max_ret3 = math.max(140, math_max_ret - 17 - v689 * 2);
        local v690 = math_max_ret3 >= 260;
        local u691;

        if v690 then
            u691 = math.floor((math_max_ret3 - 8) / 2);
        else
            u691 = math_max_ret3;
        end;

        local u692 = u69.narrow and 54 or 60;
        local v693 = u678.policySubstituted and "Regional rules replace Lunarium with Gems for your active pass. New pass purchases are unavailable in your region." or string.format("Stackable up to %d days. Unclaimed daily rewards expire at 00:00 UTC.", u678.maxDays);
        local math_max_ret4 = math.max(11, u69.text - 2);
        local GetTextBoundsParams3 = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams3.Text = v693;
        GetTextBoundsParams3.Font = FONT_SEMI;
        GetTextBoundsParams3.Size = math_max_ret4;
        GetTextBoundsParams3.Width = math.max(1, math_max_ret3);
        local success3, result3 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams3);
        local v694;

        if success3 then
            v694 = math.ceil(result3.Y);
        else
            v694 = math_max_ret4 * 3;
        end;

        local v695 = v694 + 2;
        local v696;

        if v690 then
            v696 = u692;
        else
            v696 = u692 * 2 + 8;
        end;

        local v697 = v696 + 38 + 10 + v695;
        local u698 = GameConsole.Box("ImageLabel", ScrollingFrame2, "PassValueCard", Color3_fromRGB_ret3, 0);
        u698.Position = UDim2.fromOffset(p676, v688);
        u698.Size = UDim2.fromOffset(math_max_ret, v697);
        u698.ZIndex = 3;
        local ChatFill = u698:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.ZIndex = 3;
        end;

        local function makeStatWell(p699: string, p700: number, p701: number, p702: string, p703: string) -- Line: 3582
            -- upvalues: u698 (copy), Color3_fromRGB_ret12 (ref), u691 (copy), u692 (copy), Color3_fromRGB_ret30 (ref), Color3_fromRGB_ret9 (ref), FONT (ref), InventoryChrome (ref), u69 (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref)
            local Frame5 = Instance.new("Frame");
            Frame5.Name = p699;
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = u698;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = Color3_fromRGB_ret12;
            Frame5.Position = UDim2.fromOffset(p700, p701);
            Frame5.Size = UDim2.fromOffset(u691, u692);
            Frame5.ZIndex = 4;
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Accent";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = Frame5;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = Color3_fromRGB_ret30;
            Frame6.Position = UDim2.fromOffset(0, 0);
            Frame6.Size = UDim2.new(0, 3, 1, 0);
            Frame6.ZIndex = 5;
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Head";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT;
            TextLabel5.Text = p702;
            TextLabel5.TextColor3 = Color3_fromRGB_ret9;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 5;
            TextLabel5.Parent = Frame5;
            InventoryChrome.Shadow(TextLabel5);
            local v704;

            if u69.narrow then
                v704 = math.max(13, u69.text);
            else
                v704 = u69.head;
            end;

            TextLabel5.TextSize = v704;
            TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel5.Position = UDim2.fromOffset(10, 6);
            TextLabel5.Size = UDim2.new(1, -14, 0, (math.round(u692 * 0.48)));
            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "Cap";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT_SEMI;
            TextLabel6.Text = p703;
            TextLabel6.TextColor3 = Color3_fromRGB_ret;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.ZIndex = 5;
            TextLabel6.Parent = Frame5;
            TextLabel6.TextSize = math.max(11, u69.text - 2);
            TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel6.Position = UDim2.fromOffset(10, (math.round(u692 * 0.5)));
            TextLabel6.Size = UDim2.new(1, -14, 0, (math.round(u692 * 0.44)));
        end;

        local v705 = v689 + 7;

        if u678.policySubstituted then
            local string_format = string.format;
            local math_floor_ret = math.floor(u678.dailyGemsSubstitute);
            local math_max_ret5 = math.max(0, math_floor_ret);
            makeStatWell("InstantStat", v705, 18, string_format("+%s Gems / UTC day", (tostring(math_max_ret5):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))), string.format("Regional substitute for %d Lunarium", u678.dailyLunarium));
            local v706;

            if v690 then
                v706 = v705 + u691 + 8;
            else
                v706 = v705;
            end;

            makeStatWell("DailyStat", v706, v690 and 18 or u692 + 18 + 8, string.format("%d %s left", u678.daysLeft, u678.daysLeft == 1 and "day" or "days"), "Unclaimed daily rewards expire at 00:00 UTC");
        else
            local string_format = string.format;
            local math_floor_ret = math.floor(u678.instantLunarium);
            local math_max_ret5 = math.max(0, math_floor_ret);
            makeStatWell("InstantStat", v705, 18, string_format("+%s Lunarium", (tostring(math_max_ret5):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))), "Immediately on purchase");
            local v707;

            if v690 then
                v707 = v705 + u691 + 8;
            else
                v707 = v705;
            end;

            local string_format2 = string.format;
            local math_floor_ret2 = math.floor(u678.dailyLunarium);
            local math_max_ret6 = math.max(0, math_floor_ret2);
            local v708 = string_format2("+%s / UTC day", (tostring(math_max_ret6):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")));
            local string_format3 = string.format;
            local DAYS_PER_BUY = SpecialPassConfig.DAYS_PER_BUY;
            local math_floor_ret3 = math.floor(u678.totalLunarium);
            local math_max_ret7 = math.max(0, math_floor_ret3);
            makeStatWell("DailyStat", v707, v690 and 18 or u692 + 18 + 8, v708, string_format3("For %d days (%s total)", DAYS_PER_BUY, (tostring(math_max_ret7):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))));
        end;

        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "Footnote";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT_SEMI;
        TextLabel5.Text = v693;
        TextLabel5.TextColor3 = Color3_fromRGB_ret;
        TextLabel5.TextStrokeTransparency = 1;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.ZIndex = 4;
        TextLabel5.Parent = u698;
        TextLabel5.TextSize = math_max_ret4;
        TextLabel5.TextWrapped = true;
        TextLabel5.Position = UDim2.fromOffset(v705, v696 + 18 + 10);
        TextLabel5.Size = UDim2.fromOffset(math_max_ret3, v695);
        local v709 = v688 + (v697 + 12);
        local math_max_ret5 = math.max(140, math_max_ret - 17 - v689 * 2);
        local v710, v711;

        if u678.active then
            local v712 = u678.daysLeft == 1 and "day" or "days";
            local v713;

            if u678.canClaim then
                if u678.policySubstituted then
                    local string_format = string.format;
                    local math_floor_ret = math.floor(u678.dailyGemsSubstitute);
                    local math_max_ret6 = math.max(0, math_floor_ret);
                    v713 = string_format("Ready to collect (+%s Gems)", (tostring(math_max_ret6):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")));
                else
                    v713 = string.format("Ready to collect (+%d)", u678.dailyLunarium);
                end;
            else
                v713 = "Claimed Today";
            end;

            v710 = string.format("Active: %d %s remaining | %s", u678.daysLeft, v712, v713);
            v711 = "Resets in 00:00";
        else
            local string_format = string.format;
            local math_floor_ret = math.floor(u678.instantLunarium);
            local math_max_ret6 = math.max(0, math_floor_ret);
            local v714 = tostring(math_max_ret6):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
            local math_floor_ret2 = math.floor(u678.dailyLunarium);
            local math_max_ret7 = math.max(0, math_floor_ret2);
            v711 = string_format("Get %s instant Lunarium plus %s every UTC day for %d days.", v714, tostring(math_max_ret7):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""), SpecialPassConfig.DAYS_PER_BUY);
            v710 = "Status: Not Active";
        end;

        local text2 = u69.text;
        local GetTextBoundsParams4 = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams4.Text = v710;
        GetTextBoundsParams4.Font = FONT;
        GetTextBoundsParams4.Size = text2;
        GetTextBoundsParams4.Width = math.max(1, math_max_ret5);
        local success4, result4 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams4);
        local v715;

        if success4 then
            v715 = math.ceil(result4.Y);
        else
            v715 = text2 * 3;
        end;

        local v716 = v715 + 2;
        local math_max_ret6 = math.max(12, u69.text - 1);
        local GetTextBoundsParams5 = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams5.Text = v711;
        GetTextBoundsParams5.Font = FONT_SEMI;
        GetTextBoundsParams5.Size = math_max_ret6;
        GetTextBoundsParams5.Width = math.max(1, math_max_ret5);
        local success5, result5 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams5);
        local v717;

        if success5 then
            v717 = math.ceil(result5.Y);
        else
            v717 = math_max_ret6 * 3;
        end;

        local v718 = v717 + 2;
        local v719 = v716 + 36 + 6 + v718;
        local v720 = GameConsole.Box("ImageLabel", ScrollingFrame2, "PassStatusCard", Color3_fromRGB_ret12, 0);
        v720.Position = UDim2.fromOffset(p676, v709);
        v720.Size = UDim2.fromOffset(math_max_ret, v719);
        v720.ZIndex = 3;
        local ChatFill2 = v720:FindFirstChild("ChatFill");

        if ChatFill2 then
            ChatFill2.ZIndex = 3;
        end;

        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Accent";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = v720;
        Frame5.BackgroundTransparency = 0;
        local v721;

        if u678.canClaim then
            v721 = GameConsole.ACCENT;
        elseif u678.active then
            v721 = Color3_fromRGB_ret28;
        else
            v721 = Color3_fromRGB_ret30;
        end;

        Frame5.BackgroundColor3 = v721;
        Frame5.Position = UDim2.fromOffset(7, 8);
        Frame5.Size = UDim2.new(0, 4, 1, -18);
        Frame5.ZIndex = 4;
        local v722;

        if u678.canClaim then
            v722 = GameConsole.ACCENT;
        elseif u678.active then
            v722 = Color3_fromRGB_ret28;
        else
            v722 = Color3_new_ret;
        end;

        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "StatusLine";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT;
        TextLabel6.Text = v710;
        TextLabel6.TextColor3 = v722;
        TextLabel6.TextStrokeTransparency = 1;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.ZIndex = 4;
        TextLabel6.Parent = v720;
        InventoryChrome.Shadow(TextLabel6);
        TextLabel6.TextSize = u69.text;
        TextLabel6.TextWrapped = true;
        TextLabel6.Position = UDim2.fromOffset(v705 + 4, 16);
        TextLabel6.Size = UDim2.fromOffset(math_max_ret5 - 4, v716);
        local v723;

        if u678.active then
            v723 = Color3_fromRGB_ret9;
        else
            v723 = Color3_fromRGB_ret;
        end;

        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "StatusSub";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_SEMI;
        TextLabel7.Text = v711;
        TextLabel7.TextColor3 = v723;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.ZIndex = 4;
        TextLabel7.Parent = v720;
        TextLabel7.TextSize = math.max(12, u69.text - 1);
        TextLabel7.TextWrapped = true;
        TextLabel7.Position = UDim2.fromOffset(v705 + 4, v716 + 16 + 6);
        TextLabel7.Size = UDim2.fromOffset(math_max_ret5 - 4, v718);

        if u678.active then
            table.insert(u68, {
                word = "Resets in ",
                quiet = true,
                hhmm = true,
                label = TextLabel7,
                at = u678.nextResetAt
            });
        end;

        local v724 = v709 + (v719 + 14);
        local v725 = Color3_fromRGB_ret30;
        local Color3_fromRGB_ret33 = Color3.fromRGB(17, 44, 57);
        local math_max_ret7 = math.max(44, u69.button);

        local function makePassBtn(p726: string, p727: string, p728, p729, p730: number, p731: number, p732: number, p733: boolean, p734: function) -- Line: 3722
            -- upvalues: GameConsole (ref), ScrollingFrame2 (ref), InventoryChrome (ref), math_max_ret7 (copy), FONT (ref), u69 (ref), Color3_fromRGB_ret33 (copy)
            if p733 then
                p728 = InventoryChrome.ButtonColors.Disabled;
            end;

            local v735, v736 = GameConsole.PixelButton(ScrollingFrame2, p726, p728);
            v735.Selectable = not p733;
            v735.Active = not p733;
            v735.ZIndex = 4;
            v735.Position = UDim2.fromOffset(p730, p731);
            v735.Size = UDim2.fromOffset(p732, math_max_ret7);
            v736.FontFace = FONT;
            v736.Text = p727;
            v736.TextSize = math.clamp(u69.text, 13, 16);
            v736.TextTruncate = Enum.TextTruncate.AtEnd;
            v736.ZIndex = 5;

            if p729 == Color3_fromRGB_ret33 or p733 then
                local CaptionShadow = v735:FindFirstChild("CaptionShadow");

                if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                    CaptionShadow.Visible = false;
                end;
            end;

            if not p733 then
                v735.Activated:Connect(p734);
            end;

            return v735;
        end;

        local function v737() -- Line: 3754
            -- upvalues: u66 (ref), GameAudio (ref), script_Parent (ref), u678 (copy)
            if u66.claiming then
                return;
            end;

            GameAudio.Play("DialogConfirm");
            require(script_Parent.SpecialPassPopup).Show(u678);
        end;

        local function fireBuy() -- Line: 3760
            -- upvalues: u66 (ref), ReplicatedStorage (ref), GameAudio (ref), u55 (ref), u114 (ref), u46 (ref)
            if u66.buying then
                return;
            end;

            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:FindFirstChild("Events");
            end;

            if not (Events and Events:IsA("RemoteEvent")) then
                Events = nil;
            end;

            if not Events then
                return;
            end;

            GameAudio.Play("Click");
            u66.buying = true;
            u55 = nil;
            u114();
            Events:FireServer("BuySpecialPass");
            task.delay(4, function() -- Line: 3769
                -- upvalues: u66 (ref), u46 (ref), u114 (ref)
                if u66.buying then
                    u66.buying = false;

                    if u46 then
                        u114();
                    end;
                end;
            end);
        end;

        local v738 = u66.buying and "Opening..." or string.format("Extend +30 Days (%d R$)", u678.price);

        if u678.canClaim then
            local v739;

            if u66.claiming then
                v739 = "Collecting...";
            elseif u678.policySubstituted then
                local string_format = string.format;
                local math_floor_ret = math.floor(u678.dailyGemsSubstitute);
                local math_max_ret8 = math.max(0, math_floor_ret);
                v739 = string_format("Collect +%s Gems", (tostring(math_max_ret8):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")));
            else
                v739 = string.format("Collect +%d Lunarium", u678.dailyLunarium);
            end;

            if u678.canBuy and not u678.policySubstituted then
                if math_max_ret >= 430 then
                    local math_floor_ret = math.floor((math_max_ret - 10) * 0.52);
                    local math_min_ret = math.min(240, math_floor_ret);
                    local math_min_ret2 = math.min(240, math_max_ret - math_min_ret - 10);
                    makePassBtn("CollectPass", v739, v725, Color3_fromRGB_ret33, p676, v724, math_min_ret, u66.claiming, v737);
                    makePassBtn("ExtendPass", v738, Color3_fromRGB_ret5, Color3_new_ret, p676 + math_min_ret + 10, v724, math_min_ret2, u66.buying, fireBuy);
                    v724 = v724 + (math_max_ret7 + 10);
                else
                    local math_min_ret = math.min(math_max_ret, 340);
                    makePassBtn("CollectPass", v739, v725, Color3_fromRGB_ret33, p676, v724, math_min_ret, u66.claiming, v737);
                    local v740 = v724 + (math_max_ret7 + 8);
                    makePassBtn("ExtendPass", v738, Color3_fromRGB_ret5, Color3_new_ret, p676, v740, math_min_ret, u66.buying, fireBuy);
                    v724 = v740 + (math_max_ret7 + 10);
                end;
            else
                makePassBtn("CollectPass", v739, v725, Color3_fromRGB_ret33, p676, v724, math.min(math_max_ret, 320), u66.claiming, v737);
                v724 = v724 + (math_max_ret7 + 8);

                if not (u678.policySubstituted or (typeof(u678.capReason) ~= "string" or u678.capReason == "")) then
                    local capReason = u678.capReason;
                    local TextLabel8 = Instance.new("TextLabel");
                    TextLabel8.Name = "CapReason";
                    TextLabel8.BackgroundTransparency = 1;
                    TextLabel8.FontFace = FONT_SEMI;
                    TextLabel8.Text = capReason;
                    TextLabel8.TextColor3 = Color3_fromRGB_ret;
                    TextLabel8.TextStrokeTransparency = 1;
                    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel8.ZIndex = 3;
                    TextLabel8.Parent = ScrollingFrame2;
                    TextLabel8.TextSize = math.max(12, u69.text - 1);
                    TextLabel8.TextWrapped = true;
                    local capReason2 = u678.capReason;
                    local TextSize = TextLabel8.TextSize;
                    local GetTextBoundsParams6 = Instance.new("GetTextBoundsParams");
                    GetTextBoundsParams6.Text = capReason2;
                    GetTextBoundsParams6.Font = FONT_SEMI;
                    GetTextBoundsParams6.Size = TextSize;
                    GetTextBoundsParams6.Width = math.max(1, math_max_ret);
                    local success6, result6 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams6);
                    local v741;

                    if success6 then
                        v741 = math.ceil(result6.Y);
                    else
                        v741 = TextSize * 3;
                    end;

                    local v742 = v741 + 2;
                    TextLabel8.Position = UDim2.fromOffset(p676, v724);
                    TextLabel8.Size = UDim2.fromOffset(math_max_ret, v742);
                    v724 = v724 + (v742 + 8);
                end;
            end;
        elseif u678.active then
            if u678.policySubstituted then
                local TextLabel8 = Instance.new("TextLabel");
                TextLabel8.Name = "PolicyNote";
                TextLabel8.BackgroundTransparency = 1;
                TextLabel8.FontFace = FONT_SEMI;
                TextLabel8.Text = "Today\'s regional substitute Gems have been collected. New pass purchases are unavailable in your region.";
                TextLabel8.TextColor3 = Color3_fromRGB_ret;
                TextLabel8.TextStrokeTransparency = 1;
                TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel8.ZIndex = 3;
                TextLabel8.Parent = ScrollingFrame2;
                TextLabel8.TextSize = math.max(12, u69.text - 1);
                TextLabel8.TextWrapped = true;
                local TextSize = TextLabel8.TextSize;
                local GetTextBoundsParams6 = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams6.Text = "Today\'s regional substitute Gems have been collected. New pass purchases are unavailable in your region.";
                GetTextBoundsParams6.Font = FONT_SEMI;
                GetTextBoundsParams6.Size = TextSize;
                GetTextBoundsParams6.Width = math.max(1, math_max_ret);
                local success6, result6 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams6);
                local v743;

                if success6 then
                    v743 = math.ceil(result6.Y);
                else
                    v743 = TextSize * 3;
                end;

                local v744 = v743 + 2;
                TextLabel8.Position = UDim2.fromOffset(p676, v724);
                TextLabel8.Size = UDim2.fromOffset(math_max_ret, v744);
                v724 = v724 + (v744 + 8);
            else
                local math_min_ret = math.min(math_max_ret, 320);

                if u678.canBuy then
                    makePassBtn("ExtendPass", v738, Color3_fromRGB_ret5, Color3_new_ret, p676, v724, math_min_ret, u66.buying, fireBuy);
                    v724 = v724 + (math_max_ret7 + 10);
                else
                    makePassBtn("ExtendPassDisabled", string.format("Max %d Days Reached", u678.maxDays), Color3_fromRGB_ret6, Color3_fromRGB_ret, p676, v724, math_min_ret, true, function() -- Line: 3832
                    end);
                    v724 = v724 + (math_max_ret7 + 8);

                    if typeof(u678.capReason) == "string" and u678.capReason ~= "" then
                        local capReason = u678.capReason;
                        local TextLabel8 = Instance.new("TextLabel");
                        TextLabel8.Name = "CapReason";
                        TextLabel8.BackgroundTransparency = 1;
                        TextLabel8.FontFace = FONT_SEMI;
                        TextLabel8.Text = capReason;
                        TextLabel8.TextColor3 = Color3_fromRGB_ret;
                        TextLabel8.TextStrokeTransparency = 1;
                        TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel8.ZIndex = 3;
                        TextLabel8.Parent = ScrollingFrame2;
                        TextLabel8.TextSize = math.max(12, u69.text - 1);
                        TextLabel8.TextWrapped = true;
                        local capReason2 = u678.capReason;
                        local TextSize = TextLabel8.TextSize;
                        local GetTextBoundsParams6 = Instance.new("GetTextBoundsParams");
                        GetTextBoundsParams6.Text = capReason2;
                        GetTextBoundsParams6.Font = FONT_SEMI;
                        GetTextBoundsParams6.Size = TextSize;
                        GetTextBoundsParams6.Width = math.max(1, math_max_ret);
                        local success6, result6 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams6);
                        local v745;

                        if success6 then
                            v745 = math.ceil(result6.Y);
                        else
                            v745 = TextSize * 3;
                        end;

                        local v746 = v745 + 2;
                        TextLabel8.Position = UDim2.fromOffset(p676, v724);
                        TextLabel8.Size = UDim2.fromOffset(math_max_ret, v746);
                        v724 = v724 + (v746 + 8);
                    end;
                end;
            end;
        elseif not u678.policySubstituted then
            makePassBtn("BuyPass", u66.buying and "Opening..." or string.format("Buy %s (%d R$)", SpecialPassConfig.TITLE, u678.price), v725, Color3_fromRGB_ret33, p676, v724, math.min(math_max_ret, 340), u66.buying, fireBuy);
            v724 = v724 + (math_max_ret7 + 10);
        end;

        if u55 then
            local v747;

            if u56 then
                v747 = Color3_fromRGB_ret28;
            else
                v747 = Color3_fromRGB_ret10;
            end;

            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Notice";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_SEMI;
            TextLabel8.Text = u55;
            TextLabel8.TextColor3 = v747;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.ZIndex = 3;
            TextLabel8.Parent = ScrollingFrame2;
            TextLabel8.TextSize = u69.text;
            TextLabel8.TextWrapped = true;
            local text3 = u69.text;
            local GetTextBoundsParams6 = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams6.Text = u55;
            GetTextBoundsParams6.Font = FONT_SEMI;
            GetTextBoundsParams6.Size = text3;
            GetTextBoundsParams6.Width = math.max(1, math_max_ret);
            local success6, result6 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams6);
            local v748;

            if success6 then
                v748 = math.ceil(result6.Y);
            else
                v748 = text3 * 3;
            end;

            local v749 = v748 + 4;
            TextLabel8.Position = UDim2.fromOffset(p676, v724);
            TextLabel8.Size = UDim2.fromOffset(math_max_ret, v749);
            v724 = v724 + (v749 + 8);
        end;

        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, v724 + p676);
        paintTimes();
    end;

    local function showFishing(p750: string) -- Line: 3871
        -- upvalues: ReplicatedStorage (ref), ScrollingFrame2 (copy), Frame3 (copy), Frame4 (copy), u41 (ref), u42 (ref), FishStorePanel (ref), u36 (copy)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Fishing");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            return false;
        end;

        ScrollingFrame2.Visible = false;
        Frame3.Visible = true;
        Frame4.Visible = true;
        local v751 = p750 == "fishcup" and "Cup" or "Store";

        if u41 then
            if u42 ~= p750 then
                u41.Show(v751);
            end;
        else
            u41 = FishStorePanel.Connect(u36, v751, Events, function() -- Line: 3881
            end, {
                parent = Frame3,
                wallet = Frame4
            });
        end;

        u42 = p750;

        return true;
    end;

    local u752 = nil;
    local u753 = nil;

    u114 = function() -- Line: 3890
        -- upvalues: u752 (ref), clear (copy), ScrollingFrame2 (copy), u68 (ref), ScrollingFrame (copy), paintCards (copy), u53 (ref), entries (copy), u47 (ref), showFishing (copy), u41 (ref), u42 (ref), Frame3 (copy), Frame4 (copy), u49 (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), u69 (ref), WotwView (ref), renderBonfire (copy), renderGift (copy), renderRookie (copy), renderSpecialPass (copy), renderCalendar (copy), renderTower (copy), renderRift (copy), renderDungeon (copy), renderGloom (copy), itemIcon (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), TextService (ref), Color3_fromRGB_ret9 (ref), FONT_SEMI (ref), u4 (ref), u5 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret3 (ref), ItemAtlas (ref), button (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), u55 (ref), u114 (ref), ReplicatedStorage (ref), u38 (copy), script_Parent (ref), u36 (copy), u37 (copy), PlayerPolicy (ref), u56 (ref), Color3_fromRGB_ret10 (ref), paintTimes (copy)
        if u752 then
            u752();
            u752 = nil;
        end;

        clear(ScrollingFrame2);
        local v754 = {};

        for _, v in ipairs(u68) do
            if v.label:IsDescendantOf(ScrollingFrame) then
                table.insert(v754, v);
            end;
        end;

        u68 = v754;
        paintCards();
        local v755 = u53;
        local u756 = nil;

        for _, v in ipairs((entries())) do
            if v.key == v755 then
                u756 = v;
                break;
            end;
        end;

        if u756 and (u756.kind == "fishing" and (not u47 and showFishing(u756.key))) then
            return;
        end;

        if u41 then
            u41.Close(false);
        end;

        u41 = nil;
        u42 = nil;
        Frame3.Visible = false;
        Frame4.Visible = false;
        ScrollingFrame2.Visible = u49 ~= nil;

        if not u756 then
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Empty";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_MEDIUM;
            TextLabel3.Text = "Nothing is on right now. See what\'s coming up on the left.";
            TextLabel3.TextColor3 = Color3_fromRGB_ret;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.ZIndex = 3;
            TextLabel3.Parent = ScrollingFrame2;
            TextLabel3.TextWrapped = true;
            TextLabel3.TextSize = u69.text;
            TextLabel3.Size = UDim2.new(1, -12, 0, u69.text * 4);
            ScrollingFrame2.CanvasSize = UDim2.new();

            return;
        end;

        local v757 = u69.pageWidth - 14;
        local v758 = u69.narrow and 4 or 8;

        if u756.kind == "wotw" then
            u752 = WotwView.Ballot(ScrollingFrame2, v757);

            return;
        end;

        if u756.kind == "fishing" then
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Loading";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_MEDIUM;
            TextLabel3.Text = "Fishing is still loading. Try again shortly.";
            TextLabel3.TextColor3 = Color3_fromRGB_ret;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.ZIndex = 3;
            TextLabel3.Parent = ScrollingFrame2;
            TextLabel3.TextWrapped = true;
            TextLabel3.TextSize = u69.text;
            TextLabel3.Size = UDim2.new(1, -12, 0, u69.text * 4);
            ScrollingFrame2.CanvasSize = UDim2.new();

            return;
        end;

        if u756.kind == "bonfire" then
            renderBonfire(u756, v757, v758);

            return;
        end;

        if u756.kind == "gift" then
            renderGift(u756, v757, v758);

            return;
        end;

        if u756.kind == "rookie" then
            renderRookie(u756, v757, v758);

            return;
        end;

        if u756.kind == "specialpass" then
            renderSpecialPass(u756, v757, v758);

            return;
        end;

        if u756.kind == "calendar" then
            renderCalendar(u756, v757, v758);

            return;
        end;

        if u756.kind == "tower" then
            renderTower(u756, v757, v758);

            return;
        end;

        if u756.kind == "rift" then
            renderRift(u756, v757, v758);

            return;
        end;

        if u756.kind == "dungeon" then
            renderDungeon(u756, v757, v758);

            return;
        end;

        if u756.kind == "gloom" then
            renderGloom(u756, v757, v758);

            return;
        end;

        local v759 = u69.narrow and 48 or 72;
        local v760 = itemIcon(ScrollingFrame2, u756.icon, 3);
        v760.Position = UDim2.fromOffset(v758, v758);
        v760.Size = UDim2.fromOffset(v759, v759);
        local v761 = v758 + v759 + 14;
        local v762 = v757 - v761;
        local name = u756.name;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Name";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = name;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.ZIndex = 3;
        TextLabel3.Parent = ScrollingFrame2;
        InventoryChrome.Shadow(TextLabel3);
        TextLabel3.TextSize = u69.head + 6;
        TextLabel3.TextWrapped = true;
        local name2 = u756.name;
        local v763 = u69.head + 6;
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = name2;
        GetTextBoundsParams.Font = FONT;
        GetTextBoundsParams.Size = v763;
        GetTextBoundsParams.Width = math.max(1, v762);
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
        local v764;

        if success then
            v764 = math.ceil(result.Y);
        else
            v764 = v763 * 3;
        end;

        local v765 = v764 + 2;
        TextLabel3.Position = UDim2.fromOffset(v761, v758);
        TextLabel3.Size = UDim2.fromOffset(v762, v765);
        local v766 = v758 + v765 + 2;

        if u756.subtitle then
            local subtitle = u756.subtitle;
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Subtitle";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_MEDIUM;
            TextLabel4.Text = subtitle;
            TextLabel4.TextColor3 = Color3_fromRGB_ret;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.ZIndex = 3;
            TextLabel4.Parent = ScrollingFrame2;
            TextLabel4.TextSize = u69.text;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.Position = UDim2.fromOffset(v761, v766);
            TextLabel4.Size = UDim2.fromOffset(v762, u69.text + 6);
            v766 = v766 + (u69.text + 6);
        end;

        local v767, v768;

        if u756.upcoming then
            v767 = u756.startsAt;
            v768 = "Starts in ";
        else
            v767 = u756.endsAt;
            v768 = "Ends in ";
        end;

        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Time";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI;
        TextLabel4.Text = "";
        TextLabel4.TextColor3 = Color3_fromRGB_ret9;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = ScrollingFrame2;
        TextLabel4.TextSize = u69.head;
        TextLabel4.Position = UDim2.fromOffset(v761, v766);
        TextLabel4.Size = UDim2.fromOffset(v762, u69.head + 6);
        local v769;

        if u756.kind == "banner" or v767 then
            local v770;

            if u756.kind == "banner" then
                TextLabel4.Text = "Limited availability";
                v770 = "Can change anytime.";
            else
                table.insert(u68, {
                    label = TextLabel4,
                    at = v767,
                    word = v768
                });

                if u756.upcoming then
                    local os_date_ret = os.date("!*t", math.floor(v767) - 0);
                    v770 = "From " .. string.format("%s, %s %d", u4[os_date_ret.wday], u5[os_date_ret.month], os_date_ret.day);
                else
                    local os_date_ret = os.date("!*t", math.floor(v767) - 1);
                    v770 = "Until the end of " .. string.format("%s, %s %d", u4[os_date_ret.wday], u5[os_date_ret.month], os_date_ret.day) .. " (UTC)";
                end;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "When";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_MEDIUM;
            TextLabel5.Text = v770;
            TextLabel5.TextColor3 = Color3_fromRGB_ret;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 3;
            TextLabel5.Parent = ScrollingFrame2;
            TextLabel5.TextSize = math.max(11, u69.text - 2);
            TextLabel5.Position = UDim2.fromOffset(v761, v766 + u69.head + 6);
            TextLabel5.Size = UDim2.fromOffset(v762, u69.text + 4);
            v769 = v766 + (u69.head + 6 + u69.text + 4);
        else
            TextLabel4.Text = "On now";
            v769 = v766 + (u69.head + 6);
        end;

        local v771 = math.max(v758 + v759, v769) + 16;
        local v772 = {};

        if u756.doing then
            table.insert(v772, u756.doing);
        end;

        for _, v in ipairs(u756.about or {}) do
            table.insert(v772, v);
        end;

        for i, v in ipairs(v772) do
            local v773 = v757 - v758 - 18;
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Dot";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = ScrollingFrame2;
            Frame5.BackgroundTransparency = 0;
            local color2 = u756.color;
            local v774;

            if typeof(color2) == "table" and #color2 >= 3 then
                v774 = Color3.fromRGB(color2[1], color2[2], color2[3]);
            else
                v774 = Color3_fromRGB_ret4;
            end;

            Frame5.BackgroundColor3 = v774;
            Frame5.Position = UDim2.fromOffset(v758 + 2, v771 + math.round(u69.text * 0.45));
            Frame5.Size = UDim2.fromOffset(6, 6);
            Frame5.ZIndex = 3;
            local v775;

            if i == 1 and u756.doing then
                v775 = Color3_new_ret;
            else
                v775 = Color3_fromRGB_ret;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Line" .. i;
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_MEDIUM;
            TextLabel5.Text = v;
            TextLabel5.TextColor3 = v775;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 3;
            TextLabel5.Parent = ScrollingFrame2;
            TextLabel5.TextSize = u69.text;
            TextLabel5.TextWrapped = true;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
            local text = u69.text;
            local GetTextBoundsParams2 = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams2.Text = v;
            GetTextBoundsParams2.Font = FONT_MEDIUM;
            GetTextBoundsParams2.Size = text;
            GetTextBoundsParams2.Width = math.max(1, v773);
            local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams2);
            local v776;

            if success2 then
                v776 = math.ceil(result2.Y);
            else
                v776 = text * 3;
            end;

            local v777 = v776 + 2;
            TextLabel5.Position = UDim2.fromOffset(v758 + 16, v771);
            TextLabel5.Size = UDim2.fromOffset(v773, v777);
            v771 = v771 + (v777 + 8);
        end;

        local v778 = u756.drops or {};

        if #v778 > 0 then
            local v779 = v771 + 6;
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "DropsHeading";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT;
            TextLabel5.Text = "Drops";
            TextLabel5.TextColor3 = Color3_new_ret;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 3;
            TextLabel5.Parent = ScrollingFrame2;
            TextLabel5.TextSize = u69.text;
            TextLabel5.Position = UDim2.fromOffset(v758, v779);
            TextLabel5.Size = UDim2.fromOffset(v757, u69.text + 6);
            local v780 = v779 + (u69.text + 10);
            local v781 = u69.narrow and 92 or 112;
            local math_floor_ret = math.floor((v757 - v758) / (v781 + 8));
            local math_max_ret = math.max(1, math_floor_ret);

            for i, v in ipairs(v778) do
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "Drop" .. i;
                Frame5.BackgroundTransparency = 1;
                Frame5.BorderSizePixel = 0;
                Frame5.Parent = ScrollingFrame2;
                Frame5.BackgroundTransparency = 0;
                Frame5.BackgroundColor3 = Color3_fromRGB_ret3;
                Frame5.Position = UDim2.fromOffset(v758 + (i - 1) % math_max_ret * (v781 + 8), v780 + (i - 1) // math_max_ret * (v781 * 0.85 + 8));
                Frame5.Size = UDim2.fromOffset(v781, (math.round(v781 * 0.85)));
                Frame5.ZIndex = 3;
                local math_round_ret = math.round(v781 * 0.4);
                local v782 = itemIcon(Frame5, v, 4);
                v782.AnchorPoint = Vector2.new(0.5, 0);
                v782.Position = UDim2.new(0.5, 0, 0, 8);
                v782.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
                local v783 = ItemAtlas[v];
                local v784 = not v783 and "?" or v783.name;
                local TextLabel6 = Instance.new("TextLabel");
                TextLabel6.Name = "Name";
                TextLabel6.BackgroundTransparency = 1;
                TextLabel6.FontFace = FONT_MEDIUM;
                TextLabel6.Text = v784;
                TextLabel6.TextColor3 = Color3_fromRGB_ret;
                TextLabel6.TextStrokeTransparency = 1;
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel6.ZIndex = 4;
                TextLabel6.Parent = Frame5;
                TextLabel6.TextSize = math.max(11, u69.text - 4);
                TextLabel6.TextWrapped = true;
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel6.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel6.Position = UDim2.fromOffset(4, math_round_ret + 12);
                TextLabel6.Size = UDim2.new(1, -8, 1, -(math_round_ret + 14));
            end;

            v771 = v780 + (math.ceil(#v778 / math_max_ret) * (math.round(v781 * 0.85) + 8) + 4);
        end;

        if not u756.upcoming then
            v771 = v771 + 8;
            local v785;

            if u756.kind == "world" and u756.world then
                local v786;

                if u49 == nil then
                    v786 = false;
                else
                    v786 = u49.inWorld;
                end;

                local v787;

                if v786 then
                    v787 = Color3_fromRGB_ret5;
                else
                    v787 = Color3_fromRGB_ret6;
                end;

                v785 = v758 + (button(ScrollingFrame2, "Go", "Go to " .. u756.world, v787, v758, v771, function() -- Line: 4075
                    -- upvalues: u49 (ref), u55 (ref), u114 (ref), ReplicatedStorage (ref), u38 (ref), u756 (copy)
                    if not (u49 and u49.inWorld) then
                        u55 = "Enter a world first.";
                        u114();

                        return;
                    end;

                    local Events = ReplicatedStorage:FindFirstChild("Events");

                    if Events then
                        Events = Events:FindFirstChild("Events");
                    end;

                    if not (Events and Events:IsA("RemoteEvent")) then
                        Events = nil;
                    end;

                    if not Events then
                        return;
                    end;

                    u38.Close();
                    Events:FireServer("Warp", u756.key);
                end).Size.X.Offset + 10);

                if not (v786 or u55) then
                    u55 = "Enter a world first.";
                end;
            else
                v785 = v758;
            end;

            if u756.key == "carnival" then
                v785 = v785 + (button(ScrollingFrame2, "Track", "Prize Track", Color3_fromRGB_ret4, v785, v771, function() -- Line: 4090
                    -- upvalues: script_Parent (ref), u38 (ref), u36 (ref), u37 (ref)
                    local LanternPanel = script_Parent:FindFirstChild("LanternPanel");

                    if not LanternPanel then
                        return;
                    end;

                    u38.Close();
                    require(LanternPanel).Get(u36, u37).Open("carnival");
                end).Size.X.Offset + 10);
            end;

            if u756.kind == "banner" then
                local v788 = not PlayerPolicy.IsPaidRandomRestricted(u37) and u37:GetAttribute("BannerAccess") == true;

                if v788 then
                    v785 = v785 + (button(ScrollingFrame2, "Banner", "Open banner", Color3_fromRGB_ret5, v785, v771, function() -- Line: 4097
                        -- upvalues: PlayerPolicy (ref), u37 (ref), u114 (ref), ReplicatedStorage (ref), u38 (ref)
                        if PlayerPolicy.IsPaidRandomRestricted(u37) or u37:GetAttribute("BannerAccess") ~= true then
                            u114();

                            return;
                        end;

                        local Events = ReplicatedStorage:FindFirstChild("Events");

                        if Events then
                            Events = Events:FindFirstChild("BannerAction");
                        end;

                        if not (Events and Events:IsA("RemoteEvent")) then
                            return;
                        end;

                        u38.Close();
                        Events:FireServer("Open");
                    end).Size.X.Offset + 10);
                elseif PlayerPolicy.IsLoaded(u37) then
                    local TextLabel5 = Instance.new("TextLabel");
                    TextLabel5.Name = "BannerUnavailable";
                    TextLabel5.BackgroundTransparency = 1;
                    TextLabel5.FontFace = FONT_MEDIUM;
                    TextLabel5.Text = "Unavailable in your region";
                    TextLabel5.TextColor3 = Color3_fromRGB_ret;
                    TextLabel5.TextStrokeTransparency = 1;
                    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel5.ZIndex = 3;
                    TextLabel5.Parent = ScrollingFrame2;
                    TextLabel5.TextSize = u69.text;
                    TextLabel5.TextWrapped = true;
                    TextLabel5.Position = UDim2.fromOffset(v785, v771);
                    TextLabel5.Size = UDim2.fromOffset(math.max(120, v757 - v785), u69.text + 8);
                    v771 = v771 + (u69.text + 12);
                end;
            end;

            if v758 < v785 then
                v771 = v771 + (u69.button + 8);
            end;
        end;

        if u55 then
            local v789;

            if u56 then
                v789 = Color3_new_ret;
            else
                v789 = Color3_fromRGB_ret10;
            end;

            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "Notice";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_MEDIUM;
            TextLabel5.Text = u55;
            TextLabel5.TextColor3 = v789;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.ZIndex = 3;
            TextLabel5.Parent = ScrollingFrame2;
            TextLabel5.TextSize = u69.text;
            TextLabel5.TextWrapped = true;
            TextLabel5.Position = UDim2.fromOffset(v758, v771);
            TextLabel5.Size = UDim2.fromOffset(v757 - v758, u69.text * 2 + 4);
            v771 = v771 + (u69.text * 2 + 8);
        end;

        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, v771 + v758);
        paintTimes();
    end;

    local function showStatus() -- Line: 4132
        -- upvalues: u49 (ref), u51 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref)
        local v790;

        if u49 == nil then
            v790 = not u51;
        else
            v790 = false;
        end;

        TextLabel2.Visible = u49 == nil;
        local v791;

        if u49 == nil then
            v791 = u51;
        else
            v791 = false;
        end;

        u44.Visible = v791;
        ScrollingFrame.Visible = u49 ~= nil;
        ScrollingFrame2.Visible = u49 ~= nil;
        local v792;

        if u51 then
            v792 = Color3_fromRGB_ret10;
        else
            v792 = Color3_fromRGB_ret;
        end;

        TextLabel2.TextColor3 = v792;
        TextLabel2.Text = u51 and "Couldn\'t load events." or (v790 and "Loading events..." or "");
    end;

    local function measure() -- Line: 4142
        -- upvalues: DialogMotion (ref), u39 (copy), measure (copy), ScreenGui (copy), u69 (ref), Frame2 (copy), TextLabel (copy), u40 (copy), Frame4 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Frame3 (copy), TextLabel2 (copy), u44 (copy), u45 (copy)
        if DialogMotion.DeferLayout(u39, measure) then
            return;
        end;

        local v793, v794 = DialogMotion.Viewport(ScreenGui);
        local math_max_ret = math.max(200, v793.Y - v794);
        local v795 = v793.X < 540;
        local v796 = math_max_ret < 480 and true or v793.X < 740;
        local v797 = v796 and 4 or 16;
        local math_min_ret = math.min(v793.X - v797 * 2, 1180);
        local math_min_ret2 = math.min(math_max_ret - v797 * 2, 760);
        u39.Size = UDim2.fromOffset(math_min_ret, math_min_ret2);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret = math.round(v793.X / 2);
        local math_max_ret2 = math.max(v793.Y / 2, v794 + v797 + math_min_ret2 / 2);
        u39.Position = UDim2_fromOffset(math_round_ret, (math.round(math_max_ret2)));
        local math_min_ret3 = math.min(v793.X / 42, math_max_ret / 24);
        local math_round_ret2 = math.round(math_min_ret3);
        local math_clamp_ret = math.clamp(math_round_ret2, 13, 18);
        local math_round_ret3 = math.round(math_clamp_ret * 2.5);
        local math_clamp_ret2 = math.clamp(math_round_ret3, 44, 48);
        local v798;

        if v796 then
            v798 = 44;
        else
            local math_round_ret4 = math.round(math_clamp_ret * 2.6);
            v798 = math.clamp(math_round_ret4, 44, 50);
        end;

        u69 = {
            listWidth = 0,
            listHeight = 0,
            pageWidth = 0,
            text = math_clamp_ret,
            head = math_clamp_ret + 3,
            button = math_clamp_ret2,
            narrow = v795 or v796,
            topStrip = v795,
            compact = v796,
            row = v798
        };
        local v799 = v796 and 8 or 14;
        local v800 = v799 + 7;
        local v801 = v799 + 7 - 2;
        local v802 = math_min_ret - 17 - v799 * 2;
        local v803 = v798 - 6;
        Frame2.Position = UDim2.fromOffset(v800, v801 + 3);
        Frame2.Size = UDim2.fromOffset(v803, v803);
        local v804;

        if v796 then
            v804 = math_clamp_ret + 5;
        else
            v804 = math_clamp_ret + 10;
        end;

        TextLabel.TextSize = v804;
        TextLabel.Position = UDim2.fromOffset(v800 + v803 + 8, v801);
        TextLabel.Size = UDim2.fromOffset(v802 - v803 - v798 - 16, v798);
        u40.Size = UDim2.fromOffset(v798, v798);
        u40.Position = UDim2.fromOffset(v800 + v802 - math.round(v798 / 2), v801 + math.round(v798 / 2));
        Frame4.Position = UDim2.fromOffset(v800 + v802 - v798 - 142, v801 + math.floor((v798 - 44) / 2));
        local v805 = v801 + v798 + (v796 and 6 or 10);
        local math_max_ret3 = math.max(100, math_min_ret2 - 18 - v799 * 2 + 2 - v798 - (v796 and 6 or 10));

        if v795 then
            local v806 = math_clamp_ret2 + 18;
            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X;
            ScrollingFrame.Position = UDim2.fromOffset(v800, v805);
            ScrollingFrame.Size = UDim2.fromOffset(v802, v806);
            ScrollingFrame2.Position = UDim2.fromOffset(v800, v805 + v806 + 8);
            ScrollingFrame2.Size = UDim2.fromOffset(v802 + 4, math_max_ret3 - v806 - 8);
            u69.listWidth = v802;
            u69.listHeight = v806 - 8;
            u69.pageWidth = v802 + 4;
        else
            local v807;

            if v796 then
                local math_round_ret4 = math.round(v802 * 0.25);
                v807 = math.clamp(math_round_ret4, 156, 194);
            else
                local math_round_ret4 = math.round(v802 * 0.26);
                v807 = math.clamp(math_round_ret4, 206, 280);
            end;

            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
            ScrollingFrame.Position = UDim2.fromOffset(v800, v805);
            ScrollingFrame.Size = UDim2.fromOffset(v807 + 10, math_max_ret3);
            ScrollingFrame2.Position = UDim2.fromOffset(v800 + v807 + 16, v805);
            ScrollingFrame2.Size = UDim2.fromOffset(v802 - v807 - 12, math_max_ret3);
            u69.listWidth = v807 + 10;
            u69.listHeight = math_max_ret3;
            u69.pageWidth = v802 - v807 - 12;
        end;

        local Size = ScrollingFrame2.Size;
        Frame3.Position = ScrollingFrame2.Position;
        Frame3.Size = Size;
        TextLabel2.TextSize = math_clamp_ret;
        TextLabel2.Position = UDim2.fromOffset(v800, v805 + math.round(math_max_ret3 * 0.3));
        TextLabel2.Size = UDim2.fromOffset(v802, math_clamp_ret * 3);
        u44.Size = UDim2.fromOffset(180, math_clamp_ret2);
        u44.Position = UDim2.fromOffset(v800 + math.round(v802 / 2), v805 + math.round(math_max_ret3 * 0.3) + math_clamp_ret * 3 + 8);
        u45.TextSize = math_clamp_ret;
    end;

    local function render() -- Line: 4206
        -- upvalues: u68 (ref), u49 (ref), u51 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (copy), u114 (ref)
        table.clear(u68);
        local v808;

        if u49 == nil then
            v808 = not u51;
        else
            v808 = false;
        end;

        TextLabel2.Visible = u49 == nil;
        local v809;

        if u49 == nil then
            v809 = u51;
        else
            v809 = false;
        end;

        u44.Visible = v809;
        ScrollingFrame.Visible = u49 ~= nil;
        ScrollingFrame2.Visible = u49 ~= nil;
        local v810;

        if u51 then
            v810 = Color3_fromRGB_ret10;
        else
            v810 = Color3_fromRGB_ret;
        end;

        TextLabel2.TextColor3 = v810;
        TextLabel2.Text = u51 and "Couldn\'t load events." or (v808 and "Loading events..." or "");

        if not u49 then
            return;
        end;

        renderList();
        u114();
    end;

    u104 = function() -- Line: 4214
        -- upvalues: ReplicatedStorage (ref), u50 (ref), u52 (ref), u51 (ref), u49 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Events");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            Events = nil;
        end;

        u50 = true;
        u52 = os.clock();

        if Events then
            Events:FireServer("Get");
            task.delay(0.45, function() -- Line: 4225
                -- upvalues: Events (copy)
                Events:FireServer("Tower");
            end);
            local u811 = u52;
            task.delay(6, function() -- Line: 4227
                -- upvalues: u50 (ref), u52 (ref), u811 (copy), u49 (ref), u51 (ref), TextLabel2 (ref), u44 (ref), ScrollingFrame (ref), ScrollingFrame2 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref)
                if u50 and u52 == u811 then
                    u50 = false;

                    if u49 == nil then
                        u51 = true;
                        local v812;

                        if u49 == nil then
                            v812 = not u51;
                        else
                            v812 = false;
                        end;

                        TextLabel2.Visible = u49 == nil;
                        local v813;

                        if u49 == nil then
                            v813 = u51;
                        else
                            v813 = false;
                        end;

                        u44.Visible = v813;
                        ScrollingFrame.Visible = u49 ~= nil;
                        ScrollingFrame2.Visible = u49 ~= nil;
                        local v814;

                        if u51 then
                            v814 = Color3_fromRGB_ret10;
                        else
                            v814 = Color3_fromRGB_ret;
                        end;

                        TextLabel2.TextColor3 = v814;
                        TextLabel2.Text = u51 and "Couldn\'t load events." or (v812 and "Loading events..." or "");
                    end;
                end;
            end);

            return;
        end;

        u50 = false;
        u51 = u49 == nil;
        local v815;

        if u49 == nil then
            v815 = not u51;
        else
            v815 = false;
        end;

        TextLabel2.Visible = u49 == nil;
        local v816;

        if u49 == nil then
            v816 = u51;
        else
            v816 = false;
        end;

        u44.Visible = v816;
        ScrollingFrame.Visible = u49 ~= nil;
        ScrollingFrame2.Visible = u49 ~= nil;
        local v817;

        if u51 then
            v817 = Color3_fromRGB_ret10;
        else
            v817 = Color3_fromRGB_ret;
        end;

        TextLabel2.TextColor3 = v817;
        TextLabel2.Text = u51 and "Couldn\'t load events." or (v815 and "Loading events..." or "");
    end;

    local function openPanel(p818: string?) -- Line: 4238
        -- upvalues: u54 (ref), u53 (ref), u37 (copy), u49 (ref), WelcomeGift (ref), RookiePathConfig (ref), specialPassVisible (copy), SpecialPassConfig (ref), specialPassEntry (copy), WinterCalendar (ref), cupNow (ref), FishingCupRules (ref), u60 (ref), u61 (ref), u47 (ref), u46 (ref), u114 (ref), u41 (ref), ScreenGui (copy), u36 (copy), u753 (ref), GuiService (ref), u40 (copy), Frame (copy), u48 (ref), GameAudio (ref), u51 (ref), u58 (ref), ScrollingFrame (copy), ScrollingFrame2 (copy), measure (copy), u68 (ref), TextLabel2 (copy), u44 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (copy), u104 (ref), DialogMotion (ref), u39 (copy)
        u54 = p818 ~= nil;

        if p818 then
            u53 = p818 == "fishsell" and "fishstore" or p818;
        elseif (tonumber(u37:GetAttribute("FishingCupWaiting")) or 0) > 0 then
            u53 = "fishcup";
        elseif u49 and (u49.running and (u49.running[1] and u49.running[1].kind == "bonfire")) then
            u53 = u49.running[1].key;
        elseif WelcomeGift.Waiting(u37:GetAttribute(WelcomeGift.ATTRIBUTE)) > 0 then
            u53 = "gift";
        elseif typeof(u37:GetAttribute(RookiePathConfig.WAITING_ATTR)) == "number" and u37:GetAttribute(RookiePathConfig.WAITING_ATTR) > 0 then
            u53 = "rookie";
        elseif specialPassVisible() and (typeof(u37:GetAttribute(SpecialPassConfig.WAITING_ATTR)) == "number" and u37:GetAttribute(SpecialPassConfig.WAITING_ATTR) > 0) then
            local v819 = specialPassEntry();
            u53 = not v819 and "specialpass" or v819.key;
        elseif u37:GetAttribute(WinterCalendar.WAITING_ATTRIBUTE) == 1 then
            u53 = "calendar";
        elseif cupNow() % FishingCupRules.INTERVAL < FishingCupRules.DURATION then
            u53 = "fishcup";
        end;

        if u53 == "calendar" then
            u60 = nil;
        end;

        if u53 == "rookie" then
            u61 = nil;
        end;

        local v820 = u47;

        if u46 and not u47 then
            if u49 then
                u114();
            end;

            if u41 and p818 == "fishsell" then
                u41.Show("Sell");
            end;

            return;
        end;

        u46 = true;
        u47 = false;
        ScreenGui.DisplayOrder = p818 == "wotw" and u36:GetAttribute("WorldMenuOpen") and 31 or 20;
        u753 = ScreenGui.DisplayOrder == 31 and GuiService.SelectedObject;

        if u753 then
            GuiService.SelectedObject = u40;
        end;

        ScreenGui.Enabled = true;
        Frame.Visible = true;

        if not v820 then
            if u36:GetAttribute("DialogOpen") ~= true then
                u48 = true;
                u36:SetAttribute("DialogOpen", true);
            end;

            GameAudio.Play("DialogOpen");
        end;

        u51 = false;

        if not v820 then
            u58 = nil;
            ScrollingFrame.CanvasPosition = Vector2.zero;
            ScrollingFrame2.CanvasPosition = Vector2.zero;
        end;

        measure();
        table.clear(u68);
        local v821;

        if u49 == nil then
            v821 = not u51;
        else
            v821 = false;
        end;

        TextLabel2.Visible = u49 == nil;
        local v822;

        if u49 == nil then
            v822 = u51;
        else
            v822 = false;
        end;

        u44.Visible = v822;
        ScrollingFrame.Visible = u49 ~= nil;
        ScrollingFrame2.Visible = u49 ~= nil;
        local v823;

        if u51 then
            v823 = Color3_fromRGB_ret10;
        else
            v823 = Color3_fromRGB_ret;
        end;

        TextLabel2.TextColor3 = v823;
        TextLabel2.Text = u51 and "Couldn\'t load events." or (v821 and "Loading events..." or "");

        if u49 then
            renderList();
            u114();
        end;

        u104();
        DialogMotion.Open(u39, {
            shadeAlpha = 0.5,
            shade = Frame
        });
    end;

    local function closePanel() -- Line: 4303
        -- upvalues: u46 (ref), u47 (ref), WotwView (ref), GameAudio (ref), u41 (ref), u42 (ref), Frame3 (copy), Frame4 (copy), u752 (ref), ScreenGui (copy), GuiService (ref), u753 (ref), u48 (ref), u36 (copy), DialogMotion (ref), u39 (copy), Frame (copy)
        if not u46 or u47 then
            return;
        end;

        WotwView.CloseZoom();
        u47 = true;
        GameAudio.Play("DialogClose");
        DialogMotion.Close(u39, {
            shade = Frame
        }, function() -- Line: 4308, Name: done
            -- upvalues: u47 (ref), u46 (ref), u41 (ref), u42 (ref), Frame3 (ref), Frame4 (ref), u752 (ref), ScreenGui (ref), GuiService (ref), u753 (ref), u48 (ref), u36 (ref)
            if not u47 then
                return;
            end;

            u47 = false;
            u46 = false;

            if u41 then
                u41.Close(false);
            end;

            u41 = nil;
            u42 = nil;
            Frame3.Visible = false;
            Frame4.Visible = false;

            if u752 then
                u752();
                u752 = nil;
            end;

            ScreenGui.Enabled = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            if u753 and u753.Parent then
                GuiService.SelectedObject = u753;
            end;

            u753 = nil;

            if u48 and u36:GetAttribute("DialogVisible") ~= true then
                u36:SetAttribute("DialogOpen", nil);
            end;

            u48 = false;
        end);
    end;

    u36:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 4329
        -- upvalues: u46 (ref), u47 (ref), u36 (copy), u48 (ref)
        if u46 and (not u47 and u36:GetAttribute("DialogOpen") ~= true) then
            u48 = true;
            u36:SetAttribute("DialogOpen", true);
        end;
    end);
    task.spawn(function() -- Line: 4336
        -- upvalues: ReplicatedStorage (ref), u50 (ref), u51 (ref), u49 (ref), u54 (ref), u37 (copy), u53 (ref), entries (copy), u46 (ref), u68 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (copy), u114 (ref), script_Parent (ref), u36 (copy), openPanel (copy), u38 (copy), u104 (ref), u55 (ref), u56 (ref), u62 (copy), u57 (ref), u59 (ref), u60 (ref), u66 (copy)
        local Events = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Events", 120);

        if not (Events and Events:IsA("RemoteEvent")) then
            return;
        end;

        Events.OnClientEvent:Connect(function(p824, p825, p826) -- Line: 4340
            -- upvalues: u50 (ref), u51 (ref), u49 (ref), u54 (ref), u37 (ref), u53 (ref), entries (ref), u46 (ref), u68 (ref), TextLabel2 (ref), u44 (ref), ScrollingFrame (ref), ScrollingFrame2 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (ref), u114 (ref), script_Parent (ref), u36 (ref), openPanel (ref), u38 (ref), ReplicatedStorage (ref), u104 (ref), u55 (ref), u56 (ref), u62 (ref), u57 (ref), u59 (ref), u60 (ref), u66 (ref)
            if p824 == "List" and typeof(p825) == "table" then
                u50 = false;
                u51 = false;
                local v827 = u49 ~= nil;
                u49 = p825;
                local v828 = p825.running and p825.running[1];

                if u54 or v827 or ((tonumber(u37:GetAttribute("FishingCupWaiting")) or 0) > 0 or (not v828 or v828.kind ~= "bonfire")) then
                    local v829 = u53;
                    local v830 = nil;

                    for _, v in ipairs((entries())) do
                        if v.key == v829 then
                            v830 = v;
                            break;
                        end;
                    end;

                    if not v830 then
                        local v831 = p825.running and p825.running[1] or p825.upcoming and p825.upcoming[1];
                        local v832;

                        if v831 then
                            v832 = v831.key;
                        else
                            v832 = nil;
                        end;

                        u53 = v832;
                    end;
                else
                    u53 = v828.key;
                end;

                if u46 then
                    table.clear(u68);
                    local v833;

                    if u49 == nil then
                        v833 = not u51;
                    else
                        v833 = false;
                    end;

                    TextLabel2.Visible = u49 == nil;
                    local v834;

                    if u49 == nil then
                        v834 = u51;
                    else
                        v834 = false;
                    end;

                    u44.Visible = v834;
                    ScrollingFrame.Visible = u49 ~= nil;
                    ScrollingFrame2.Visible = u49 ~= nil;
                    local v835;

                    if u51 then
                        v835 = Color3_fromRGB_ret10;
                    else
                        v835 = Color3_fromRGB_ret;
                    end;

                    TextLabel2.TextColor3 = v835;
                    TextLabel2.Text = u51 and "Couldn\'t load events." or (v833 and "Loading events..." or "");

                    if not u49 then
                        return;
                    end;

                    renderList();
                    u114();
                end;
            else
                if p824 == "Open" then
                    local u836 = p825 == "tower" and script_Parent:FindFirstChild("MoonspireScreen");

                    if u836 then
                        local success, result = pcall(function() -- Line: 4359
                            -- upvalues: u836 (copy), u36 (ref), u37 (ref)
                            require(u836).Get(u36, u37).Open();
                        end);

                        if success then
                            return;
                        end;

                        warn("[EventsPanel] MoonspireScreen: " .. tostring(result));
                    end;

                    if typeof(p825) ~= "string" then
                        p825 = nil;
                    end;

                    openPanel(p825);

                    return;
                end;

                if p824 == "OpenPets" then
                    u38.Close();

                    if p825 ~= "roster" then
                        local LanternPanel = script_Parent:FindFirstChild("LanternPanel");

                        if not LanternPanel then
                            return;
                        end;

                        u38.Close();
                        require(LanternPanel).Get(u36, u37).Open("trials");

                        return;
                    end;

                    local Events2 = ReplicatedStorage:FindFirstChild("Events");

                    if Events2 then
                        Events2 = Events2:FindFirstChild("PetBattle");
                    end;

                    if Events2 and Events2:IsA("RemoteEvent") then
                        Events2:FireServer("MenuOpen");
                    end;
                else
                    if p824 == "Changed" then
                        if u46 then
                            u104();

                            return;
                        end;

                        u49 = nil;

                        return;
                    end;

                    if p824 == "Notice" and typeof(p825) == "string" then
                        u55 = p825;
                        u56 = p826 == true;

                        if u46 then
                            u114();
                        end;
                    elseif p824 == "Rookie" and typeof(p825) == "table" then
                        if typeof(p825.missionKey) == "string" then
                            u62[p825.missionKey] = nil;
                        else
                            table.clear(u62);
                        end;

                        if u53 ~= "rookie" then
                            return;
                        end;

                        local v837;

                        if typeof(p825.message) == "string" then
                            v837 = p825.message;
                        else
                            v837 = nil;
                        end;

                        u55 = v837;
                        u56 = p825.ok == true;

                        if u46 then
                            table.clear(u68);
                            local v838;

                            if u49 == nil then
                                v838 = not u51;
                            else
                                v838 = false;
                            end;

                            TextLabel2.Visible = u49 == nil;
                            local v839;

                            if u49 == nil then
                                v839 = u51;
                            else
                                v839 = false;
                            end;

                            u44.Visible = v839;
                            ScrollingFrame.Visible = u49 ~= nil;
                            ScrollingFrame2.Visible = u49 ~= nil;
                            local v840;

                            if u51 then
                                v840 = Color3_fromRGB_ret10;
                            else
                                v840 = Color3_fromRGB_ret;
                            end;

                            TextLabel2.TextColor3 = v840;
                            TextLabel2.Text = u51 and "Couldn\'t load events." or (v838 and "Loading events..." or "");

                            if not u49 then
                                return;
                            end;

                            renderList();
                            u114();
                        end;
                    elseif p824 == "Tower" and typeof(p825) == "table" then
                        u57 = p825;

                        if typeof(p825.message) == "string" then
                            u59 = false;
                            u55 = p825.message;
                            u56 = p825.ok == true;
                        end;

                        if u46 then
                            table.clear(u68);
                            local v841;

                            if u49 == nil then
                                v841 = not u51;
                            else
                                v841 = false;
                            end;

                            TextLabel2.Visible = u49 == nil;
                            local v842;

                            if u49 == nil then
                                v842 = u51;
                            else
                                v842 = false;
                            end;

                            u44.Visible = v842;
                            ScrollingFrame.Visible = u49 ~= nil;
                            ScrollingFrame2.Visible = u49 ~= nil;
                            local v843;

                            if u51 then
                                v843 = Color3_fromRGB_ret10;
                            else
                                v843 = Color3_fromRGB_ret;
                            end;

                            TextLabel2.TextColor3 = v843;
                            TextLabel2.Text = u51 and "Couldn\'t load events." or (v841 and "Loading events..." or "");

                            if not u49 then
                                return;
                            end;

                            renderList();
                            u114();
                        end;
                    elseif p824 == "Calendar" and typeof(p825) == "table" then
                        if u53 ~= "calendar" then
                            return;
                        end;

                        local v844;

                        if typeof(p825.message) == "string" then
                            v844 = p825.message;
                        else
                            v844 = nil;
                        end;

                        u55 = v844;
                        u56 = p825.ok == true;
                        u60 = nil;

                        if u46 then
                            table.clear(u68);
                            local v845;

                            if u49 == nil then
                                v845 = not u51;
                            else
                                v845 = false;
                            end;

                            TextLabel2.Visible = u49 == nil;
                            local v846;

                            if u49 == nil then
                                v846 = u51;
                            else
                                v846 = false;
                            end;

                            u44.Visible = v846;
                            ScrollingFrame.Visible = u49 ~= nil;
                            ScrollingFrame2.Visible = u49 ~= nil;
                            local v847;

                            if u51 then
                                v847 = Color3_fromRGB_ret10;
                            else
                                v847 = Color3_fromRGB_ret;
                            end;

                            TextLabel2.TextColor3 = v847;
                            TextLabel2.Text = u51 and "Couldn\'t load events." or (v845 and "Loading events..." or "");

                            if not u49 then
                                return;
                            end;

                            renderList();
                            u114();
                        end;
                    elseif p824 == "Gift" and typeof(p825) == "table" then
                        if u53 ~= "gift" then
                            return;
                        end;

                        local v848;

                        if typeof(p825.message) == "string" then
                            v848 = p825.message;
                        else
                            v848 = nil;
                        end;

                        u55 = v848;
                        u56 = p825.ok == true;

                        if u46 then
                            table.clear(u68);
                            local v849;

                            if u49 == nil then
                                v849 = not u51;
                            else
                                v849 = false;
                            end;

                            TextLabel2.Visible = u49 == nil;
                            local v850;

                            if u49 == nil then
                                v850 = u51;
                            else
                                v850 = false;
                            end;

                            u44.Visible = v850;
                            ScrollingFrame.Visible = u49 ~= nil;
                            ScrollingFrame2.Visible = u49 ~= nil;
                            local v851;

                            if u51 then
                                v851 = Color3_fromRGB_ret10;
                            else
                                v851 = Color3_fromRGB_ret;
                            end;

                            TextLabel2.TextColor3 = v851;
                            TextLabel2.Text = u51 and "Couldn\'t load events." or (v849 and "Loading events..." or "");

                            if not u49 then
                                return;
                            end;

                            renderList();
                            u114();
                        end;
                    elseif p824 == "SpecialPass" and typeof(p825) == "table" then
                        u66.claiming = false;
                        u66.buying = false;

                        if typeof(p825.state) == "table" then
                            u66.serverState = p825.state;
                        end;

                        local v852 = u53;
                        local v853 = nil;

                        for _, v in ipairs((entries())) do
                            if v.key == v852 then
                                v853 = v;
                                break;
                            end;
                        end;

                        if v853 and v853.kind == "specialpass" then
                            local v854;

                            if typeof(p825.message) == "string" then
                                v854 = p825.message;
                            else
                                v854 = nil;
                            end;

                            u55 = v854;
                            u56 = p825.ok == true;

                            if u46 then
                                table.clear(u68);
                                local v855;

                                if u49 == nil then
                                    v855 = not u51;
                                else
                                    v855 = false;
                                end;

                                TextLabel2.Visible = u49 == nil;
                                local v856;

                                if u49 == nil then
                                    v856 = u51;
                                else
                                    v856 = false;
                                end;

                                u44.Visible = v856;
                                ScrollingFrame.Visible = u49 ~= nil;
                                ScrollingFrame2.Visible = u49 ~= nil;
                                local v857;

                                if u51 then
                                    v857 = Color3_fromRGB_ret10;
                                else
                                    v857 = Color3_fromRGB_ret;
                                end;

                                TextLabel2.TextColor3 = v857;
                                TextLabel2.Text = u51 and "Couldn\'t load events." or (v855 and "Loading events..." or "");

                                if not u49 then
                                    return;
                                end;

                                renderList();
                                u114();
                            end;
                        elseif u46 then
                            renderList();
                        end;
                    elseif p824 == "SpecialPassReady" and typeof(p825) == "table" then
                        u66.serverState = p825;

                        if u46 then
                            table.clear(u68);
                            local v858;

                            if u49 == nil then
                                v858 = not u51;
                            else
                                v858 = false;
                            end;

                            TextLabel2.Visible = u49 == nil;
                            local v859;

                            if u49 == nil then
                                v859 = u51;
                            else
                                v859 = false;
                            end;

                            u44.Visible = v859;
                            ScrollingFrame.Visible = u49 ~= nil;
                            ScrollingFrame2.Visible = u49 ~= nil;
                            local v860;

                            if u51 then
                                v860 = Color3_fromRGB_ret10;
                            else
                                v860 = Color3_fromRGB_ret;
                            end;

                            TextLabel2.TextColor3 = v860;
                            TextLabel2.Text = u51 and "Couldn\'t load events." or (v858 and "Loading events..." or "");

                            if not u49 then
                                return;
                            end;

                            renderList();
                            u114();
                        end;
                    end;
                end;
            end;
        end);
    end);
    u37:GetAttributeChangedSignal("PetBattleActive"):Connect(function() -- Line: 4432
        -- upvalues: u37 (copy), u59 (ref), u57 (ref), u38 (copy)
        if u37:GetAttribute("PetBattleActive") == true and u59 then
            u59 = false;
            u57 = nil;
            u38.Close();
        end;
    end);
    u37:GetAttributeChangedSignal("PetRift"):Connect(function() -- Line: 4441
        -- upvalues: u46 (ref), u49 (ref), renderList (copy)
        if u46 and u49 then
            renderList();
        end;
    end);
    u37:GetAttributeChangedSignal(RiftRankConfig.ATTR_RP):Connect(function() -- Line: 4444
        -- upvalues: u46 (ref), u49 (ref), u68 (ref), u51 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (copy), u114 (ref)
        if u46 and u49 then
            table.clear(u68);
            local v861;

            if u49 == nil then
                v861 = not u51;
            else
                v861 = false;
            end;

            TextLabel2.Visible = u49 == nil;
            local v862;

            if u49 == nil then
                v862 = u51;
            else
                v862 = false;
            end;

            u44.Visible = v862;
            ScrollingFrame.Visible = u49 ~= nil;
            ScrollingFrame2.Visible = u49 ~= nil;
            local v863;

            if u51 then
                v863 = Color3_fromRGB_ret10;
            else
                v863 = Color3_fromRGB_ret;
            end;

            TextLabel2.TextColor3 = v863;
            TextLabel2.Text = u51 and "Couldn\'t load events." or (v861 and "Loading events..." or "");

            if not u49 then
                return;
            end;

            renderList();
            u114();
        end;
    end);
    u37:GetAttributeChangedSignal(RiftRankConfig.ATTR_HUB):Connect(function() -- Line: 4447
        -- upvalues: u46 (ref), u49 (ref), u114 (ref)
        if u46 and u49 then
            u114();
        end;
    end);
    u37:GetAttributeChangedSignal("GloomClaimable"):Connect(function() -- Line: 4451
        -- upvalues: u46 (ref), u49 (ref), renderList (copy)
        if u46 and u49 then
            renderList();
        end;
    end);
    u37:GetAttributeChangedSignal("FishingCupWaiting"):Connect(function() -- Line: 4454
        -- upvalues: u46 (ref), u49 (ref), paintCup (copy)
        if u46 and u49 then
            paintCup();
        end;
    end);

    local function bannerPolicyChanged() -- Line: 4458
        -- upvalues: u46 (ref), u49 (ref), u53 (ref), entries (copy), u55 (ref), u68 (ref), u51 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (copy), u114 (ref)
        if not (u46 and u49) then
            return;
        end;

        local v864 = u53;
        local v865 = nil;

        for _, v in ipairs((entries())) do
            if v.key == v864 then
                v865 = v;
                break;
            end;
        end;

        if not v865 then
            local v866 = entries()[1];
            local v867;

            if v866 then
                v867 = v866.key;
            else
                v867 = nil;
            end;

            u53 = v867;
            u55 = nil;
        end;

        table.clear(u68);
        local v868;

        if u49 == nil then
            v868 = not u51;
        else
            v868 = false;
        end;

        TextLabel2.Visible = u49 == nil;
        local v869;

        if u49 == nil then
            v869 = u51;
        else
            v869 = false;
        end;

        u44.Visible = v869;
        ScrollingFrame.Visible = u49 ~= nil;
        ScrollingFrame2.Visible = u49 ~= nil;
        local v870;

        if u51 then
            v870 = Color3_fromRGB_ret10;
        else
            v870 = Color3_fromRGB_ret;
        end;

        TextLabel2.TextColor3 = v870;
        TextLabel2.Text = u51 and "Couldn\'t load events." or (v868 and "Loading events..." or "");

        if not u49 then
            return;
        end;

        renderList();
        u114();
    end;

    u37:GetAttributeChangedSignal("PolicyLoaded"):Connect(bannerPolicyChanged);
    u37:GetAttributeChangedSignal("BannerAccess"):Connect(bannerPolicyChanged);
    u37:GetAttributeChangedSignal("PaidRandomRestricted"):Connect(bannerPolicyChanged);

    local function specialPassChanged() -- Line: 4472
        -- upvalues: u66 (copy), u46 (ref), u49 (ref), u53 (ref), entries (copy), u55 (ref), u68 (ref), u51 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (copy), u114 (ref)
        u66.serverState = nil;
        u66.claiming = false;
        u66.buying = false;

        if not (u46 and u49) then
            return;
        end;

        local v871 = u53;
        local v872 = nil;

        for _, v in ipairs((entries())) do
            if v.key == v871 then
                v872 = v;
                break;
            end;
        end;

        if not v872 then
            local v873 = entries()[1];
            local v874;

            if v873 then
                v874 = v873.key;
            else
                v874 = nil;
            end;

            u53 = v874;
            u55 = nil;
        end;

        table.clear(u68);
        local v875;

        if u49 == nil then
            v875 = not u51;
        else
            v875 = false;
        end;

        TextLabel2.Visible = u49 == nil;
        local v876;

        if u49 == nil then
            v876 = u51;
        else
            v876 = false;
        end;

        u44.Visible = v876;
        ScrollingFrame.Visible = u49 ~= nil;
        ScrollingFrame2.Visible = u49 ~= nil;
        local v877;

        if u51 then
            v877 = Color3_fromRGB_ret10;
        else
            v877 = Color3_fromRGB_ret;
        end;

        TextLabel2.TextColor3 = v877;
        TextLabel2.Text = u51 and "Couldn\'t load events." or (v875 and "Loading events..." or "");

        if not u49 then
            return;
        end;

        renderList();
        u114();
    end;

    u37:GetAttributeChangedSignal(SpecialPassConfig.ATTRIBUTE):Connect(specialPassChanged);
    u37:GetAttributeChangedSignal(SpecialPassConfig.WAITING_ATTR):Connect(specialPassChanged);
    u37:GetAttributeChangedSignal(WelcomeGift.ATTRIBUTE):Connect(function() -- Line: 4488
        -- upvalues: u46 (ref), u53 (ref), giftEntry (copy), u49 (ref), u55 (ref), u68 (ref), u51 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (copy), u114 (ref)
        if not u46 then
            return;
        end;

        if u53 == "gift" and not giftEntry() then
            local v878 = u49 and (u49.running[1] or u49.upcoming[1]);
            local v879;

            if v878 then
                v879 = v878.key;
            else
                v879 = nil;
            end;

            u53 = v879;
            u55 = nil;
        end;

        table.clear(u68);
        local v880;

        if u49 == nil then
            v880 = not u51;
        else
            v880 = false;
        end;

        TextLabel2.Visible = u49 == nil;
        local v881;

        if u49 == nil then
            v881 = u51;
        else
            v881 = false;
        end;

        u44.Visible = v881;
        ScrollingFrame.Visible = u49 ~= nil;
        ScrollingFrame2.Visible = u49 ~= nil;
        local v882;

        if u51 then
            v882 = Color3_fromRGB_ret10;
        else
            v882 = Color3_fromRGB_ret;
        end;

        TextLabel2.TextColor3 = v882;
        TextLabel2.Text = u51 and "Couldn\'t load events." or (v880 and "Loading events..." or "");

        if not u49 then
            return;
        end;

        renderList();
        u114();
    end);
    local u883 = false;

    local function calendarChanged() -- Line: 4500
        -- upvalues: u46 (ref), u49 (ref), u883 (ref), u53 (ref), calendarEntry (copy), u55 (ref), u68 (ref), u51 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (copy), u114 (ref)
        if not (u46 and (u49 and not u883)) then
            return;
        end;

        u883 = true;
        task.delay(0.25, function() -- Line: 4503
            -- upvalues: u883 (ref), u46 (ref), u53 (ref), calendarEntry (ref), u49 (ref), u55 (ref), u68 (ref), u51 (ref), TextLabel2 (ref), u44 (ref), ScrollingFrame (ref), ScrollingFrame2 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (ref), u114 (ref)
            u883 = false;

            if not u46 then
                return;
            end;

            if u53 == "calendar" and not calendarEntry() then
                local v884 = u49 and (u49.running[1] or u49.upcoming[1]);
                local v885;

                if v884 then
                    v885 = v884.key;
                else
                    v885 = nil;
                end;

                u53 = v885;
                u55 = nil;
            end;

            table.clear(u68);
            local v886;

            if u49 == nil then
                v886 = not u51;
            else
                v886 = false;
            end;

            TextLabel2.Visible = u49 == nil;
            local v887;

            if u49 == nil then
                v887 = u51;
            else
                v887 = false;
            end;

            u44.Visible = v887;
            ScrollingFrame.Visible = u49 ~= nil;
            ScrollingFrame2.Visible = u49 ~= nil;
            local v888;

            if u51 then
                v888 = Color3_fromRGB_ret10;
            else
                v888 = Color3_fromRGB_ret;
            end;

            TextLabel2.TextColor3 = v888;
            TextLabel2.Text = u51 and "Couldn\'t load events." or (v886 and "Loading events..." or "");

            if not u49 then
                return;
            end;

            renderList();
            u114();
        end);
    end;

    u37:GetAttributeChangedSignal("EventProgress"):Connect(calendarChanged);
    u37:GetAttributeChangedSignal(WinterCalendar.WAITING_ATTRIBUTE):Connect(calendarChanged);
    local u889 = false;

    local function rookieChanged() -- Line: 4519
        -- upvalues: u46 (ref), u889 (ref), u104 (ref)
        if not u46 or u889 then
            return;
        end;

        u889 = true;
        task.delay(0.25, function() -- Line: 4522
            -- upvalues: u889 (ref), u46 (ref), u104 (ref)
            u889 = false;

            if not u46 then
                return;
            end;

            u104();
        end);
    end;

    u37:GetAttributeChangedSignal(RookiePathConfig.ATTR):Connect(rookieChanged);
    u37:GetAttributeChangedSignal(RookiePathConfig.WAITING_ATTR):Connect(rookieChanged);
    u44.Activated:Connect(function() -- Line: 4531
        -- upvalues: GameAudio (ref), u51 (ref), u49 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), u104 (ref)
        GameAudio.Play("Click");
        u51 = false;
        local v890;

        if u49 == nil then
            v890 = not u51;
        else
            v890 = false;
        end;

        TextLabel2.Visible = u49 == nil;
        local v891;

        if u49 == nil then
            v891 = u51;
        else
            v891 = false;
        end;

        u44.Visible = v891;
        ScrollingFrame.Visible = u49 ~= nil;
        ScrollingFrame2.Visible = u49 ~= nil;
        local v892;

        if u51 then
            v892 = Color3_fromRGB_ret10;
        else
            v892 = Color3_fromRGB_ret;
        end;

        TextLabel2.TextColor3 = v892;
        TextLabel2.Text = u51 and "Couldn\'t load events." or (v890 and "Loading events..." or "");
        u104();
    end);
    u40.Activated:Connect(closePanel);
    Frame.InputBegan:Connect(function(p893) -- Line: 4538
        -- upvalues: u39 (copy), closePanel (copy)
        local UserInputType = p893.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p893.Position.X, p893.Position.Y);
        local AbsolutePosition = u39.AbsolutePosition;
        local AbsoluteSize = u39.AbsoluteSize;

        if Vector2_new_ret.X < AbsolutePosition.X or (Vector2_new_ret.Y < AbsolutePosition.Y or (Vector2_new_ret.X > AbsolutePosition.X + AbsoluteSize.X or Vector2_new_ret.Y > AbsolutePosition.Y + AbsoluteSize.Y)) then
            closePanel();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p894) -- Line: 4545
        -- upvalues: u46 (ref), WotwView (ref), u41 (ref), closePanel (copy), u53 (ref), UserInputService (ref), u61 (ref), GameAudio (ref), u114 (ref), RookiePathConfig (ref)
        if not u46 then
            return;
        end;

        if p894.KeyCode ~= Enum.KeyCode.Escape and p894.KeyCode ~= Enum.KeyCode.ButtonB then
            if u53 == "rookie" and UserInputService:GetFocusedTextBox() == nil then
                local v895 = u61 or 1;

                if p894.KeyCode == Enum.KeyCode.Left or p894.KeyCode == Enum.KeyCode.Q then
                    local math_max_ret = math.max(1, v895 - 1);

                    if math_max_ret ~= v895 then
                        GameAudio.Play("TabSwitch");
                        u61 = math_max_ret;
                        u114();

                        return;
                    end;
                elseif p894.KeyCode == Enum.KeyCode.Right or p894.KeyCode == Enum.KeyCode.E then
                    local math_min_ret = math.min(RookiePathConfig.TOTAL_DAYS, v895 + 1);

                    if math_min_ret ~= v895 then
                        GameAudio.Play("TabSwitch");
                        u61 = math_min_ret;
                        u114();
                    end;
                end;
            end;

            return;
        end;

        if WotwView.CloseZoom() then
            return;
        end;

        if u41 and u41.Back() then
            return;
        end;

        closePanel();
    end);

    local function resizePanel() -- Line: 4572
        -- upvalues: u46 (ref), u47 (ref), DialogMotion (ref), u39 (copy), resizePanel (copy), measure (copy), u68 (ref), u49 (ref), u51 (ref), TextLabel2 (copy), u44 (copy), ScrollingFrame (copy), ScrollingFrame2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), renderList (copy), u114 (ref)
        if not u46 or (u47 or DialogMotion.DeferLayout(u39, resizePanel)) then
            return;
        end;

        measure();
        table.clear(u68);
        local v896;

        if u49 == nil then
            v896 = not u51;
        else
            v896 = false;
        end;

        TextLabel2.Visible = u49 == nil;
        local v897;

        if u49 == nil then
            v897 = u51;
        else
            v897 = false;
        end;

        u44.Visible = v897;
        ScrollingFrame.Visible = u49 ~= nil;
        ScrollingFrame2.Visible = u49 ~= nil;
        local v898;

        if u51 then
            v898 = Color3_fromRGB_ret10;
        else
            v898 = Color3_fromRGB_ret;
        end;

        TextLabel2.TextColor3 = v898;
        TextLabel2.Text = u51 and "Couldn\'t load events." or (v896 and "Loading events..." or "");

        if not u49 then
            return;
        end;

        renderList();
        u114();
    end;

    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resizePanel);
    task.spawn(function() -- Line: 4578
        -- upvalues: ScreenGui (copy), u46 (ref), paintTimes (copy)
        while ScreenGui.Parent do
            if u46 then
                paintTimes();
            end;

            task.wait(1);
        end;
    end);
    u38.Open = openPanel;
    u38.Close = closePanel;

    function u38.CloseFishing() -- Line: 4587
        -- upvalues: u41 (ref), closePanel (copy)
        if u41 then
            closePanel();
        end;
    end;

    ScreenGui:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 4590
        -- upvalues: ScreenGui (copy), u38 (copy)
        if not ScreenGui.Enabled then
            u38.CloseFishing();
        end;
    end);

    function u38.IsOpen() -- Line: 4593
        -- upvalues: u46 (ref)
        return u46;
    end;

    task.defer(function() -- Line: 4595
        -- upvalues: script_Parent (ref), u36 (copy), u37 (copy)
        local RiftPanel = script_Parent:FindFirstChild("RiftPanel");

        if RiftPanel then
            local success, result = pcall(function() -- Line: 4598
                -- upvalues: RiftPanel (copy), u36 (ref), u37 (ref)
                require(RiftPanel).Get(u36, u37);
            end);

            if not success then
                warn("[EventsPanel] RiftPanel: " .. tostring(result));
            end;
        end;
    end);

    return u38;
end;

return v1;