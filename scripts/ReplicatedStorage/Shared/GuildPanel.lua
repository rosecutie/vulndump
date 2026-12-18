-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GrowtopiaText = require(script_Parent.GrowtopiaText);
local GuildConfig = require(script_Parent.GuildConfig);
local GuildLockArt = require(script_Parent:WaitForChild("GuildLockArt"));
local InventoryConfig = require(script_Parent.InventoryConfig);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local TileConfig = require(script_Parent.TileConfig);
local v1 = {};
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 231, 178);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 216, 136);
local Color3_fromRGB_ret4 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret5 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret6 = Color3.fromRGB(56, 146, 178);
local Color3_fromRGB_ret7 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret8 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret9 = Color3.fromRGB(44, 88, 110);
local Color3_fromRGB_ret10 = Color3.fromRGB(112, 168, 194);
local Color3_fromRGB_ret11 = Color3.fromRGB(96, 120, 132);
local Color3_fromRGB_ret12 = Color3.fromRGB(222, 38, 38);
local Color3_fromRGB_ret13 = Color3.fromRGB(150, 175, 186);
local Color3_fromRGB_ret14 = Color3.fromRGB(160, 198, 212);
local Color3_fromRGB_ret15 = Color3.fromRGB(166, 213, 233);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret16 = Color3.fromRGB(19, 38, 12);
local Color3_fromRGB_ret17 = Color3.fromRGB(10, 44, 60);
local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

local function moving() -- Line: 96
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function grouped(p2: number) -- Line: 100
    return string.format("%d", (math.floor(p2))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function escape(p3: string) -- Line: 105
    return p3:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("\"", "&quot;");
end;

local function span(p4: number) -- Line: 110
    if p4 < 3600 then
        local math_floor_ret = math.floor(p4 / 60);

        return math.max(1, math_floor_ret) .. " min";
    end;

    if p4 < 86400 then
        return math.floor(p4 / 3600) .. " h";
    end;

    local math_floor_ret = math.floor(p4 / 86400);

    return math_floor_ret .. (math_floor_ret == 1 and " day" or " days");
end;

local function ago(p5: number) -- Line: 117
    if p5 < 60 then
        return "just now";
    end;

    local v6;

    if p5 < 3600 then
        local math_floor_ret = math.floor(p5 / 60);
        v6 = math.max(1, math_floor_ret) .. " min";
    elseif p5 < 86400 then
        v6 = math.floor(p5 / 3600) .. " h";
    else
        local math_floor_ret = math.floor(p5 / 86400);
        v6 = math_floor_ret .. (math_floor_ret == 1 and " day" or " days");
    end;

    return v6 .. " ago";
end;

local function blank(p7: userdata, p8: string) -- Line: 122
    local Frame = Instance.new("Frame");
    Frame.Name = p8;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p7;

    return Frame;
end;

local function text(p9: userdata, p10: string, p11: string, p12: number, p13, p14: boolean?) -- Line: 131
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p10;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = p11;
    TextLabel.TextSize = p12;
    TextLabel.TextColor3 = p13;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p9;

    if p14 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function richText(p15: userdata, p16: string, p17: string, p18: string, p19: number, p20) -- Line: 148
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p16;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = p17;
    TextLabel.TextSize = p19;
    TextLabel.TextColor3 = p20;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p15;
    TextLabel.RichText = true;
    InventoryChrome.Shadow(TextLabel).Text = p18;

    return TextLabel;
end;

local function listIn(p21: userdata) -- Line: 155
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 8);
    UIListLayout.Parent = p21;

    return UIListLayout;
end;

local function cross(p22: userdata) -- Line: 163
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p22;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.44, 0, 0, 4);
        Frame.Rotation = v;
        Frame.ZIndex = 4;
    end;
end;

local function levelChip(p23: userdata, p24: number, p25: number) -- Line: 177
    -- upvalues: AssetImages (copy), ACCENT (copy), Color3_fromRGB_ret16 (copy), FONT (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Level";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = ACCENT;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = p23;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Lv " .. p24;
    TextLabel.TextSize = p25;
    TextLabel.TextColor3 = Color3_fromRGB_ret16;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = ImageLabel;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Position = UDim2.fromOffset(-1, -2);
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.ZIndex = 4;

    return ImageLabel;
end;

local function itemIcon(p26: userdata, p27: number, p28: number) -- Line: 196
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Item";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p26;
    Frame.Size = UDim2.fromOffset(p28, p28);
    Frame.ZIndex = 3;
    local v29 = ItemAtlas[p27];

    if v29 then
        ItemIcon.Draw(Frame, v29, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 3;
        end;
    end;

    return Frame;
end;

local function mascotIcon(p30: userdata, p31: number, p32: number, p33: boolean, p34: number) -- Line: 210
    -- upvalues: AssetImages (copy), itemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Mascot";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p30;
    Frame.Size = UDim2.fromOffset(p34, p34);
    Frame.ZIndex = 3;

    if p33 and (p31 ~= 0 or p32 ~= 0) then
        if p32 ~= 0 then
            itemIcon(Frame, p32, p34);
        end;

        if p31 ~= 0 then
            itemIcon(Frame, p31, p34).ZIndex = 4;
        end;

        return Frame;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Shield";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("guild_button.png");
    ImageLabel.ImageRectOffset = Vector2.new(18, 18);
    ImageLabel.ImageRectSize = Vector2.new(109, 109);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = Frame;

    return Frame;
end;

local function guildLockIcon(p35: userdata, p36: number, p37: number, p38: number, p39: boolean, p40: number) -- Line: 234
    -- upvalues: ItemIcon (copy), GuildLockArt (copy), ItemAtlas (copy)
    local v41 = math.floor(p40 / 16) * 16;
    local math_max_ret = math.max(32, v41);
    local Frame = Instance.new("Frame");
    Frame.Name = "Emblem";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p35;
    Frame.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
    Frame.ZIndex = 3;
    local v42 = ItemIcon.Sprite(Frame, GuildLockArt.SHEET, GuildLockArt.Frame(p36), 32, UDim2.fromScale(1, 1));
    v42.Name = "Frame";
    v42.ZIndex = 3;
    local v43 = ItemIcon.Sprite(Frame, GuildLockArt.SHEET, GuildLockArt.Pips(p36), 32, UDim2.fromScale(1, 1));
    v43.Name = "Pips";
    v43.ZIndex = 6;
    local v44 = ItemIcon.Sprite(Frame, GuildLockArt.SHEET, GuildLockArt.Cap(0), 32, UDim2.fromScale(1, 1));
    v44.Name = "Cap";
    v44.ZIndex = 5;

    if p39 and (p37 ~= 0 or p38 ~= 0) then
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Mascot";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.Position = UDim2.fromScale(GuildLockArt.MASCOT_AT.X / 32, GuildLockArt.MASCOT_AT.Y / 32);
        Frame2.Size = UDim2.fromScale(GuildLockArt.MASCOT_SIZE / 32, GuildLockArt.MASCOT_SIZE / 32);
        Frame2.ZIndex = 4;

        for i, v in ipairs({ p38, p37 }) do
            local v45;

            if v == 0 then
                v45 = nil;
            else
                v45 = ItemAtlas[v];
            end;

            if v45 then
                local v46 = #Frame2:GetChildren();
                ItemIcon.Draw(Frame2, v45, UDim2.fromScale(1, 1));
                local Children = Frame2:GetChildren();
                local v47 = i;

                for i2 = v46 + 1, #Children do
                    local v48 = Children[i2];
                    local v49;

                    if v48:IsA("GuiObject") then
                        v48.ZIndex = 3 + v47;
                        v49 = i2;
                    else
                        v49 = i2;
                    end;
                end;
            end;
        end;
    end;

    return Frame;
end;

local function itemName(p50: number) -- Line: 268
    -- upvalues: ItemAtlas (copy), GrowtopiaText (copy)
    local v51 = ItemAtlas[p50];

    if v51 then
        return GrowtopiaText.Strip(v51.name);
    end;

    return "Item " .. p50;
end;

local function presence(p52: table, p53: number) -- Line: 273
    local world = p52.world;
    local v54;

    if p52.online and (world and world ~= "") then
        v54 = "In " .. world;
    elseif p52.online then
        v54 = "Online";
    elseif p52.seen > 0 then
        local v55 = p53 - p52.seen;
        local v56;

        if v55 < 60 then
            v56 = "just now";
        else
            local v57;

            if v55 < 3600 then
                local math_floor_ret = math.floor(v55 / 60);
                v57 = math.max(1, math_floor_ret) .. " min";
            elseif v55 < 86400 then
                v57 = math.floor(v55 / 3600) .. " h";
            else
                local math_floor_ret = math.floor(v55 / 86400);
                v57 = math_floor_ret .. (math_floor_ret == 1 and " day" or " days");
            end;

            v56 = v57 .. " ago";
        end;

        v54 = "Last seen " .. v56;
    else
        v54 = "Offline";
    end;

    if p52.you then
        return v54 .. " (you)";
    end;

    return v54;
end;

local function rankWithArticle(p58: number) -- Line: 282
    -- upvalues: GuildConfig (copy)
    return p58 == GuildConfig.LEADER and "the Leader" or (p58 == GuildConfig.ELDER and "an Elder" or "a " .. GuildConfig.RankName(p58));
end;

local function findMember(p59: table, p60: number) -- Line: 288
    for _, v in ipairs(p59.members) do
        if v.id == p60 then
            return v;
        end;
    end;

    return nil;
end;

local function isBackground(p61: number) -- Line: 295
    -- upvalues: TileConfig (copy)
    return TileConfig.GetPlacementLayer(p61) == TileConfig.Layers.BACKGROUND;
end;

local function backpack(p62: userdata, p63: function) -- Line: 300
    -- upvalues: ItemAtlas (copy), InventoryConfig (copy)
    local v64 = {};

    for i, v in pairs(p62:GetAttributes()) do
        local v65 = tonumber(string.match(i, "^Inventory_(%d+)$"));

        if v65 and (typeof(v) == "number" and (v > 0 and (ItemAtlas[v65] and p63(v65)))) then
            table.insert(v64, v65);
        end;
    end;

    table.sort(v64, InventoryConfig.Less);

    return v64;
end;

local function normalize(p66) -- Line: 313
    -- upvalues: GuildConfig (copy)
    if typeof(p66) ~= "table" or typeof(p66.now) ~= "number" then
        return nil;
    end;

    if typeof(p66.invites) ~= "table" then
        p66.invites = {};
    end;

    local guild = p66.guild;

    if typeof(guild) ~= "table" then
        p66.guild = nil;

        return p66;
    end;

    for _, v in ipairs({ "members", "pending", "log" }) do
        if typeof(guild[v]) ~= "table" then
            guild[v] = {};
        end;
    end;

    if typeof(guild.options) ~= "table" then
        guild.options = {
            shareLocation = false,
            notifications = true
        };
    end;

    guild.lockAccess = GuildConfig.LockAccess(guild.lockAccess);

    return p66;
end;

local function changes(p67: table?, p68: table) -- Line: 330
    local v69 = {};
    local v70;

    if p67 then
        v70 = p67.guild;
    else
        v70 = nil;
    end;

    local guild = p68.guild;

    if not (v70 and (guild and v70.id == guild.id)) then
        return v69;
    end;

    if guild.level > v70.level then
        table.insert(v69, "chip");
    end;

    if guild.rank ~= v70.rank then
        table.insert(v69, "myrank");
    end;

    if guild.statement ~= v70.statement then
        table.insert(v69, "statement");
    end;

    if guild.notebook ~= v70.notebook then
        table.insert(v69, "notebook");
    end;

    if guild.home ~= v70.home then
        table.insert(v69, "home");
    end;

    if guild.lockAccess ~= v70.lockAccess then
        table.insert(v69, "lock:" .. guild.lockAccess);
    end;

    if guild.fg ~= v70.fg or (guild.bg ~= v70.bg or guild.showMascot ~= v70.showMascot) then
        table.insert(v69, "mascot");
    end;

    if guild.showMascot ~= v70.showMascot then
        table.insert(v69, "opt:show");
    end;

    if guild.options.shareLocation ~= v70.options.shareLocation then
        table.insert(v69, "opt:share");
    end;

    if guild.options.notifications ~= v70.options.notifications then
        table.insert(v69, "opt:notes");
    end;

    local v71 = {};

    for _, v in ipairs(v70.members) do
        v71[v.id] = v.rank;
    end;

    for _, v in ipairs(guild.members) do
        local v72 = v71[v.id];

        if v72 and v72 ~= v.rank then
            table.insert(v69, "rank:" .. v.id);
        end;
    end;

    local v73 = {};

    for _, v in ipairs(v70.pending) do
        v73[v.id] = true;
    end;

    for _, v in ipairs(guild.pending) do
        if not v73[v.id] then
            table.insert(v69, "pend:" .. v.id);
        end;
    end;

    return v69;
end;

function v1.mount(u74: userdata, u75: userdata) -- Line: 361
    -- upvalues: Color3_fromRGB_ret17 (copy), GameConsole (copy), Color3_fromRGB_ret4 (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret8 (copy), cross (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret3 (copy), AssetImages (copy), DialogMotion (copy), Color3_fromRGB_ret11 (copy), ACCENT (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret14 (copy), GuildConfig (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret2 (copy), grouped (copy), guildLockIcon (copy), levelChip (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret13 (copy), itemIcon (copy), mascotIcon (copy), ItemAtlas (copy), GrowtopiaText (copy), backpack (copy), isBackground (copy), TileConfig (copy), UserInputService (copy), GuiService (copy), GameAudio (copy), normalize (copy), changes (copy), TweenService (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy), ReplicatedStorage (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "Guild";
    ScreenGui.DisplayOrder = 18;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u74;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    Frame.BackgroundTransparency = 0.5;
    Frame.BackgroundColor3 = Color3_fromRGB_ret17;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    Frame.ClipsDescendants = false;
    local u76 = GameConsole.Box("ImageLabel", Frame, "Panel", Color3_fromRGB_ret4, 0.04);
    u76.Visible = false;
    u76.AnchorPoint = Vector2.new(0.5, 0.5);
    u76.Position = UDim2.fromScale(0.5, 0.5);
    u76.Active = true;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Guild";
    TextLabel.TextSize = 28;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = u76;
    InventoryChrome.Shadow(TextLabel);
    local u77 = GameConsole.PixelButton(u76, "Close", Color3_fromRGB_ret8);
    u77.Selectable = true;
    cross(u77);
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Body";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret15;
    ScrollingFrame.Parent = u76;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 8);
    UIListLayout.Parent = ScrollingFrame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0, 2);
    UIPadding.PaddingBottom = UDim.new(0, 8);
    UIPadding.Parent = ScrollingFrame;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Status";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = "";
    TextLabel2.TextSize = 14;
    TextLabel2.TextColor3 = Color3_fromRGB_ret3;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 3;
    TextLabel2.Parent = u76;
    InventoryChrome.Shadow(TextLabel2);
    TextLabel2.TextWrapped = true;
    TextLabel2.TextTruncate = Enum.TextTruncate.None;
    TextLabel2.Visible = false;
    local ScreenGui2 = Instance.new("ScreenGui");
    ScreenGui2.Name = "GuildLevelUp";
    ScreenGui2.DisplayOrder = 26;
    ScreenGui2.ResetOnSpawn = false;
    ScreenGui2.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui2.Parent = u74;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Toast";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0);
    CanvasGroup.Visible = false;
    CanvasGroup.Parent = ScreenGui2;
    local v78 = AssetImages.Get("guild_levelup.png");
    local u79 = v78:sub(1, 13) == "rbxassetid://";
    local u80;

    if u79 then
        u80 = Instance.new("ImageLabel");
        u80.Name = "Banner";
        u80.BackgroundTransparency = 1;
        u80.Image = v78;
        u80.ScaleType = Enum.ScaleType.Fit;
        u80.Parent = CanvasGroup;
    else
        u80 = GameConsole.Box("ImageLabel", CanvasGroup, "Banner", Color3_fromRGB_ret4, 0);
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Text";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = "Guild Level Up!";
        TextLabel3.TextSize = 24;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.ZIndex = 3;
        TextLabel3.Parent = u80;
        InventoryChrome.Shadow(TextLabel3);
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel3.Position = UDim2.fromOffset(7, 6);
        TextLabel3.Size = UDim2.new(1, -17, 1, -16);
    end;

    local u81 = GameConsole.Box("ImageLabel", CanvasGroup, "CaptionChip", Color3_fromRGB_ret4, 0.04);
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Caption";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT;
    TextLabel3.Text = "";
    TextLabel3.TextSize = 18;
    TextLabel3.TextColor3 = Color3_new_ret;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 3;
    TextLabel3.Parent = u81;
    InventoryChrome.Shadow(TextLabel3);
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel3.Position = UDim2.fromOffset(7, 6);
    TextLabel3.Size = UDim2.new(1, -17, 1, -16);
    local u82 = {
        text = 16,
        small = 13,
        head = 19,
        line = 22,
        button = 44,
        content = 400
    };
    local u83 = {
        open = false,
        closing = false,
        ownsDialog = false,
        view = nil,
        received = 0,
        failed = false,
        loadTicket = 0,
        tab = "members",
        sheet = nil,
        confirm = nil,
        showOffline = false,
        status = "",
        page = "",
        restore = nil,
        focus = nil,
        dirty = false,
        queued = false,
        typingUntil = 0,
        tickets = 0,
        toastTicket = 0,
        primary = nil,
        firstControl = nil
    };
    local u84 = {};
    local u85 = {};
    local u86 = {};
    local u87 = {};
    local u88 = {};
    local u89 = {};
    local u90 = {};
    local u91 = {};
    local u92 = nil;

    local function measure() -- Line: 482
        -- upvalues: DialogMotion (ref), ScreenGui (copy), u83 (copy), u82 (ref), u76 (copy), TextLabel (copy), u77 (copy), ScrollingFrame (copy), TextLabel2 (copy)
        local v93 = DialogMotion.Viewport(ScreenGui);
        local v94 = v93.X < 600 and true or v93.Y < 430;
        local math_min_ret = math.min(v93.X / 36, v93.Y / 26);
        local math_round_ret = math.round(math_min_ret);
        local math_clamp_ret = math.clamp(math_round_ret, 13, 19);
        local v95 = v94 and 12 or 16;
        local math_min_ret2 = math.min(v93.X - 16, 700);
        local math_min_ret3 = math.min(v93.Y - (v94 and 8 or 40), 660);
        local v96 = math_min_ret2 - 17 - v95 * 2;
        local v97 = u83.status == "" and 0 or math.round(math_clamp_ret * 2.6);
        local v98 = {
            text = math_clamp_ret,
            small = math.max(12, math_clamp_ret - 3),
            head = math_clamp_ret + 3,
            line = math.round(math_clamp_ret * 1.4)
        };
        local math_round_ret2 = math.round(math_clamp_ret * 2.6);
        v98.button = math.clamp(math_round_ret2, 44, 52);
        v98.content = v96 - 6;
        u82 = v98;

        if not DialogMotion.IsAnimating(u76) then
            u76.Size = UDim2.fromOffset(math_min_ret2, math_min_ret3);
        end;

        local v99 = v95 + 7;
        local v100 = v95 + 8 - 2;
        TextLabel.Position = UDim2.fromOffset(v99, v100);
        TextLabel.Size = UDim2.fromOffset(v96 - u82.button - 8, u82.button);
        TextLabel.TextSize = u82.head + 6;
        u77.AnchorPoint = Vector2.new(0.5, 0.5);
        u77.Size = UDim2.fromOffset(u82.button, u82.button);
        u77.Position = UDim2.fromOffset(v99 + v96 - math.round(u82.button / 2), v100 + math.round(u82.button / 2));
        local v101 = v100 + u82.button + 8;
        ScrollingFrame.Position = UDim2.fromOffset(v99, v101);
        ScrollingFrame.Size = UDim2.fromOffset(v96 + 4, (math.max(60, math_min_ret3 - 14 - (v97 <= 0 and 0 or v97 + 6) - v101)));
        TextLabel2.Position = UDim2.fromOffset(v99, math_min_ret3 - 14 - v97);
        TextLabel2.Size = UDim2.fromOffset(v96, v97);
        TextLabel2.TextSize = math.max(12, math_clamp_ret - 2);
        TextLabel2.Visible = v97 > 0;
    end;

    local function setStatus(p102: string) -- Line: 520
        -- upvalues: u83 (copy), TextLabel2 (copy), measure (copy)
        if u83.status == p102 then
            return;
        end;

        u83.status = p102;
        TextLabel2.Text = p102;

        if u83.open then
            measure();
        end;
    end;

    local function serverNow() -- Line: 527
        -- upvalues: u83 (copy)
        local view = u83.view;

        if view then
            return view.now + (os.clock() - u83.received);
        end;

        return os.time();
    end;

    local function gemsOwned() -- Line: 532
        -- upvalues: u75 (copy)
        local Attribute = u75:GetAttribute("Gems");

        return typeof(Attribute) ~= "number" and 0 or Attribute;
    end;

    local u103 = nil;

    local function schedule() -- Line: 538
        -- upvalues: u83 (copy), u103 (ref)
        if u83.queued then
            return;
        end;

        u83.queued = true;
        task.defer(function() -- Line: 541
            -- upvalues: u83 (ref), u103 (ref)
            u83.queued = false;
            u103();
        end);
    end;

    local function send(u104: string, p105: string, p106: table?) -- Line: 547
        -- upvalues: u84 (copy), u92 (ref), u83 (copy), TextLabel2 (copy), measure (copy), u103 (ref)
        if u84[u104] then
            return;
        end;

        if not u92 then
            if u83.status == "Couldn\'t reach the guild service." then
                return;
            end;

            u83.status = "Couldn\'t reach the guild service.";
            TextLabel2.Text = "Couldn\'t reach the guild service.";

            if u83.open then
                measure();
            end;

            return;
        end;

        local v107 = u83;
        v107.tickets = v107.tickets + 1;
        local tickets = u83.tickets;
        u84[u104] = {
            key = p105,
            ticket = tickets
        };

        if u83.status ~= "" then
            u83.status = "";
            TextLabel2.Text = "";

            if u83.open then
                measure();
            end;
        end;

        u92:FireServer(u104, table.unpack(p106 or {}));

        if not u83.queued then
            u83.queued = true;
            task.defer(function() -- Line: 541
                -- upvalues: u83 (ref), u103 (ref)
                u83.queued = false;
                u103();
            end);
        end;

        task.delay(15, function() -- Line: 559
            -- upvalues: u84 (ref), u104 (copy), tickets (copy), u83 (ref), TextLabel2 (ref), measure (ref), u103 (ref)
            local v108 = u84[u104];

            if v108 and v108.ticket == tickets then
                u84[u104] = nil;

                if u83.status ~= "No answer from the guild service. Try again." then
                    u83.status = "No answer from the guild service. Try again.";
                    TextLabel2.Text = "No answer from the guild service. Try again.";

                    if u83.open then
                        measure();
                    end;
                end;

                if u83.queued then
                    return;
                end;

                u83.queued = true;
                task.defer(function() -- Line: 541
                    -- upvalues: u83 (ref), u103 (ref)
                    u83.queued = false;
                    u103();
                end);
            end;
        end);
    end;

    local function requestState() -- Line: 569
        -- upvalues: u83 (copy), u92 (ref), u103 (ref)
        u83.failed = false;
        local v109 = u83;
        v109.loadTicket = v109.loadTicket + 1;
        local loadTicket = u83.loadTicket;

        if u92 then
            u92:FireServer("Refresh");
        end;

        if u83.view then
            return;
        end;

        task.delay(8, function() -- Line: 575
            -- upvalues: u83 (ref), loadTicket (copy), u103 (ref)
            if u83.loadTicket == loadTicket and not u83.view then
                u83.failed = true;

                if u83.queued then
                    return;
                end;

                u83.queued = true;
                task.defer(function() -- Line: 541
                    -- upvalues: u83 (ref), u103 (ref)
                    u83.queued = false;
                    u103();
                end);
            end;
        end);
    end;

    local function slot(p110: table, p111: number) -- Line: 584
        p110.order = p110.order + 1;
        local frame = p110.frame;
        local v112 = "Row" .. p110.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v112;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p110.order;
        Frame2.Size = UDim2.fromOffset(p110.width, p111);

        return Frame2;
    end;

    local function para(p113: table, p114: string, p115, p116: number?, p117: string?) -- Line: 593
        -- upvalues: u82 (ref), FONT (ref), InventoryChrome (ref)
        p113.order = p113.order + 1;
        local frame = p113.frame;
        local v118 = "Row" .. p113.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v118;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p113.order;
        Frame2.Size = UDim2.fromOffset(p113.width, 0);
        Frame2.AutomaticSize = Enum.AutomaticSize.Y;
        local v119;

        if p117 then
            local v120 = p116 or u82.text;
            v119 = Instance.new("TextLabel");
            v119.Name = "Text";
            v119.BackgroundTransparency = 1;
            v119.FontFace = FONT;
            v119.Text = p114;
            v119.TextSize = v120;
            v119.TextColor3 = p115;
            v119.TextXAlignment = Enum.TextXAlignment.Left;
            v119.TextTruncate = Enum.TextTruncate.AtEnd;
            v119.ZIndex = 3;
            v119.Parent = Frame2;
            v119.RichText = true;
            InventoryChrome.Shadow(v119).Text = p117;
        else
            local v121 = p116 or u82.text;
            v119 = Instance.new("TextLabel");
            v119.Name = "Text";
            v119.BackgroundTransparency = 1;
            v119.FontFace = FONT;
            v119.Text = p114;
            v119.TextSize = v121;
            v119.TextColor3 = p115;
            v119.TextXAlignment = Enum.TextXAlignment.Left;
            v119.TextTruncate = Enum.TextTruncate.AtEnd;
            v119.ZIndex = 3;
            v119.Parent = Frame2;
            InventoryChrome.Shadow(v119);
        end;

        v119.Size = UDim2.fromOffset(p113.width, 0);
        v119.AutomaticSize = Enum.AutomaticSize.Y;
        v119.TextWrapped = true;
        v119.TextTruncate = Enum.TextTruncate.None;

        return v119, Frame2;
    end;

    local function heading(p122: table, p123: string) -- Line: 605
        -- upvalues: para (copy), Color3_new_ret (ref), u82 (ref)
        if p122.order > 0 then
            p122.order = p122.order + 1;
            local frame = p122.frame;
            local v124 = "Row" .. p122.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v124;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p122.order;
            Frame2.Size = UDim2.fromOffset(p122.width, 4);
        end;

        para(p122, p123, Color3_new_ret, u82.head);
    end;

    local function waitingOn(p125: table) -- Line: 610
        -- upvalues: u84 (copy)
        local action = p125.action;

        if not action then
            return false;
        end;

        local v126 = u84[action];
        local v127;

        if v126 == nil then
            v127 = false;
        else
            v127 = v126.key == p125.key;
        end;

        return v127;
    end;

    local function paintButton(p128: userdata, p129: table) -- Line: 617
        -- upvalues: u84 (copy), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret8 (ref), InventoryChrome (ref), ACCENT (ref)
        local action = p129.action;
        local v130;

        if action then
            local v131 = u84[action];

            if v131 == nil then
                v130 = false;
            else
                v130 = v131.key == p129.key;
            end;
        else
            v130 = false;
        end;

        local v132;

        if v130 or p129.disabled then
            v132 = Color3_fromRGB_ret11;
        else
            v132 = p129.tint or Color3_fromRGB_ret8;
        end;

        local v133;

        if v130 or p129.disabled then
            v133 = InventoryChrome.ButtonColors.Disabled;
        else
            v133 = InventoryChrome.ButtonTint(v132);
        end;

        p128.ImageColor3 = v133;
        p128:FindFirstChild("Caption").Text = v130 and "..." or p129.text;
        local v134 = v132 == ACCENT;
        local CaptionShadow = p128:FindFirstChild("CaptionShadow");

        if CaptionShadow then
            CaptionShadow.Visible = not v134;
        end;
    end;

    local function button(p135: userdata, u136: table, p137: number, p138: number) -- Line: 628
        -- upvalues: GameConsole (ref), Color3_fromRGB_ret8 (ref), u82 (ref), paintButton (copy), u88 (copy), u83 (copy), ACCENT (ref), u84 (copy), send (copy)
        local v139, v140 = GameConsole.PixelButton(p135, u136.key, Color3_fromRGB_ret8);
        v139.Size = UDim2.fromOffset(p137, p138);
        v139.ZIndex = 3;
        v139.Selectable = true;
        v139:SetAttribute("Key", u136.key);
        v140.TextSize = u82.text;
        v140.TextTruncate = Enum.TextTruncate.AtEnd;
        v140.Position = UDim2.fromOffset(6, -2);
        v140.Size = UDim2.new(1, -14, 1, 0);
        paintButton(v139, u136);
        u88[u136.key] = v139;
        u83.firstControl = u83.firstControl or v139;

        if u136.tint == ACCENT and not (u136.disabled or u83.primary) then
            u83.primary = v139;
        end;

        v139.Activated:Connect(function() -- Line: 642
            -- upvalues: u136 (copy), u84 (ref), send (ref)
            if not u136.disabled then
                local v141 = u136;
                local action = v141.action;
                local v142;

                if action then
                    local v143 = u84[action];

                    if v143 == nil then
                        v142 = false;
                    else
                        v142 = v143.key == v141.key;
                    end;
                else
                    v142 = false;
                end;

                if not v142 then
                    if u136.run then
                        u136.run();

                        return;
                    end;

                    if u136.action then
                        send(u136.action, u136.key, u136.args);
                    end;
                end;
            end;
        end);

        return v139;
    end;

    local function buttonRow(p144: table, p145: table) -- Line: 654
        -- upvalues: u82 (ref), button (copy)
        local button2 = u82.button;
        p144.order = p144.order + 1;
        local frame = p144.frame;
        local v146 = "Row" .. p144.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v146;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p144.order;
        Frame2.Size = UDim2.fromOffset(p144.width, button2);
        local v147 = #p145;
        local v148;

        if v147 == 1 then
            v148 = math.min(p144.width, 340);
        else
            v148 = math.floor((p144.width - (v147 - 1) * 8) / v147);
        end;

        local v149 = {};

        for i, v in ipairs(p145) do
            local v150 = button(Frame2, v, v148, u82.button);
            v150.Position = UDim2.fromOffset((i - 1) * (v148 + 8), 0);
            table.insert(v149, v150);
        end;

        return v149;
    end;

    local function field(p151: userdata, u152: string, p153: string, u154: number, p155: string, p156: boolean, u157: function?, u158: function?) -- Line: 669
        -- upvalues: GameConsole (ref), Color3_fromRGB_ret7 (ref), FONT (ref), Color3_fromRGB_ret14 (ref), u85 (copy), Color3_new_ret (ref), u82 (ref), u88 (copy), u83 (copy), u103 (ref)
        local v159 = GameConsole.Box("ImageLabel", p151, "Field", Color3_fromRGB_ret7, 0);
        local TextBox = Instance.new("TextBox");
        TextBox.Name = "Input";
        TextBox.BackgroundTransparency = 1;
        TextBox.ClearTextOnFocus = false;
        TextBox.FontFace = FONT;
        TextBox.PlaceholderText = p153;
        TextBox.PlaceholderColor3 = Color3_fromRGB_ret14;
        TextBox.Text = u85[u152] or p155;
        TextBox.TextColor3 = Color3_new_ret;
        TextBox.TextSize = u82.text;
        TextBox.TextXAlignment = Enum.TextXAlignment.Left;
        TextBox.ZIndex = 3;
        TextBox.Selectable = true;
        TextBox:SetAttribute("Key", u152);

        if p156 then
            TextBox.MultiLine = true;
            TextBox.TextWrapped = true;
            TextBox.TextYAlignment = Enum.TextYAlignment.Top;
            TextBox.Position = UDim2.fromOffset(14, 12);
            TextBox.Size = UDim2.new(1, -30, 1, -26);
        else
            TextBox.TextTruncate = Enum.TextTruncate.AtEnd;
            TextBox.Position = UDim2.fromOffset(14, -1);
            TextBox.Size = UDim2.new(1, -30, 1, -3);
        end;

        TextBox.Parent = v159;
        u88[u152] = TextBox;
        u83.firstControl = u83.firstControl or TextBox;
        TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 700
            -- upvalues: TextBox (copy), u154 (copy), u85 (ref), u152 (copy), u157 (copy)
            local Text = TextBox.Text;
            local v160 = u154 < (utf8.len(Text) or #Text) and utf8.offset(Text, u154 + 1);

            if v160 then
                TextBox.Text = Text:sub(1, v160 - 1);

                return;
            end;

            u85[u152] = Text;

            if u157 then
                u157(Text);
            end;
        end);
        TextBox.FocusLost:Connect(function(p161) -- Line: 713
            -- upvalues: u83 (ref), u158 (copy), u103 (ref)
            u83.typingUntil = os.clock() + 0.25;

            if p161 and u158 then
                u158();
            end;

            if u83.dirty then
                if u83.queued then
                    return;
                end;

                u83.queued = true;
                task.defer(function() -- Line: 541
                    -- upvalues: u83 (ref), u103 (ref)
                    u83.queued = false;
                    u103();
                end);
            end;
        end);

        return v159;
    end;

    local function checkRow(p162: table, p163: string, p164: string, p165: boolean, u166: function, p167: string?) -- Line: 722
        -- upvalues: u82 (ref), u84 (copy), AssetImages (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), u88 (copy), u83 (copy), u89 (copy)
        local math_max_ret = math.max(44, u82.line + 16);
        p162.order = p162.order + 1;
        local frame = p162.frame;
        local v168 = "Row" .. p162.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v168;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p162.order;
        Frame2.Size = UDim2.fromOffset(p162.width, math_max_ret);
        local u169;

        if p167 == nil or u84[p167] == nil then
            u169 = false;
        else
            u169 = u84[p167].key == p163;
        end;

        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Toggle";
        TextButton.BackgroundTransparency = 1;
        TextButton.Text = "";
        TextButton.Size = UDim2.fromScale(1, 1);
        TextButton.Selectable = true;
        TextButton:SetAttribute("Key", p163);
        TextButton.Parent = Frame2;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Box";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get("checkbox.png");
        ImageLabel.ImageRectSize = Vector2.new(32, 32);
        ImageLabel.ImageRectOffset = Vector2.new(p165 and 32 or 0, 0);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
        ImageLabel.Position = UDim2.new(0, 2, 0.5, 0);
        ImageLabel.Size = UDim2.fromOffset(32, 32);
        ImageLabel.ZIndex = 3;
        ImageLabel.Parent = Frame2;
        local text2 = u82.text;
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Text";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = p164 .. (u169 and " ..." or "");
        TextLabel4.TextSize = text2;
        TextLabel4.TextColor3 = Color3_new_ret;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = Frame2;
        InventoryChrome.Shadow(TextLabel4);
        TextLabel4.Position = UDim2.fromOffset(44, 0);
        TextLabel4.Size = UDim2.fromOffset(p162.width - 44, math_max_ret);
        TextButton.Activated:Connect(function() -- Line: 749
            -- upvalues: u169 (copy), u166 (copy)
            if not u169 then
                u166();
            end;
        end);
        u88[p163] = TextButton;
        u83.firstControl = u83.firstControl or TextButton;
        u89[p163] = ImageLabel;
    end;

    local function nameLabel(p170: userdata, p171: table, p172: number) -- Line: 758
        -- upvalues: GuildConfig (ref), Color3_new_ret (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), Color3_fromRGB_ret3 (ref)
        local v173 = GuildConfig.Label(p171.name, p171.rank);
        local v174;

        if p171.online or p171.you then
            v174 = Color3_new_ret;
        else
            v174 = Color3_fromRGB_ret;
        end;

        if p171.rank ~= GuildConfig.LEADER then
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Name";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT;
            TextLabel4.Text = v173;
            TextLabel4.TextSize = p172;
            TextLabel4.TextColor3 = v174;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 3;
            TextLabel4.Parent = p170;
            InventoryChrome.Shadow(TextLabel4);

            return TextLabel4;
        end;

        local v175 = p171.name:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("\"", "&quot;") .. string.format(" <font color=\"#%s\">(%s)</font>", Color3_fromRGB_ret3:ToHex(), GuildConfig.RANK_TAGS[GuildConfig.LEADER]);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Name";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = v175;
        TextLabel4.TextSize = p172;
        TextLabel4.TextColor3 = v174;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = p170;
        TextLabel4.RichText = true;
        InventoryChrome.Shadow(TextLabel4).Text = v173;

        return TextLabel4;
    end;

    local function card(p176: userdata, p177: string, p178: string?) -- Line: 767
        -- upvalues: GameConsole (ref), Color3_fromRGB_ret5 (ref)
        local v179 = GameConsole.Box(p178 or "ImageLabel", p176, p177, Color3_fromRGB_ret5, 0);
        v179.Size = UDim2.fromScale(1, 1);

        return v179;
    end;

    local u180 = {
        key = "no",
        text = "Cancel",

        run = function() -- Line: 773, Name: run
            -- upvalues: u83 (copy), u103 (ref)
            u83.confirm = nil;

            if u83.queued then
                return;
            end;

            u83.queued = true;
            task.defer(function() -- Line: 541
                -- upvalues: u83 (ref), u103 (ref)
                u83.queued = false;
                u103();
            end);
        end
    };

    local function askFirst(p181: table, u182: string, p183: string, p184: string, p185: string, p186: string) -- Line: 779
        -- upvalues: u83 (copy), para (copy), Color3_new_ret (ref), buttonRow (copy), Color3_fromRGB_ret12 (ref), u180 (copy), u103 (ref)
        if u83.confirm ~= u182 then
            buttonRow(p181, {
                {
                    key = "ask:" .. u182,
                    text = p183,
                    tint = Color3_fromRGB_ret12,

                    run = function() -- Line: 785, Name: run
                        -- upvalues: u83 (ref), u182 (copy), u103 (ref)
                        u83.confirm = u182;

                        if u83.queued then
                            return;
                        end;

                        u83.queued = true;
                        task.defer(function() -- Line: 541
                            -- upvalues: u83 (ref), u103 (ref)
                            u83.queued = false;
                            u103();
                        end);
                    end
                }
            });

            return;
        end;

        para(p181, p184, Color3_new_ret);
        buttonRow(p181, {
            {
                key = u182,
                text = p185,
                tint = Color3_fromRGB_ret12,
                action = p186
            },
            u180
        });
    end;

    local function loadingPage(p187: table) -- Line: 792
        -- upvalues: u83 (copy), para (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), buttonRow (copy), ACCENT (ref), requestState (copy), u103 (ref)
        if not u83.failed then
            para(p187, "Loading your guild...", Color3_fromRGB_ret);

            return;
        end;

        para(p187, "Couldn\'t reach the guild service.", Color3_fromRGB_ret2);
        buttonRow(p187, {
            {
                key = "retry",
                text = "Retry",
                tint = ACCENT,

                run = function() -- Line: 800, Name: run
                    -- upvalues: requestState (ref), u83 (ref), u103 (ref)
                    requestState();

                    if u83.queued then
                        return;
                    end;

                    u83.queued = true;
                    task.defer(function() -- Line: 541
                        -- upvalues: u83 (ref), u103 (ref)
                        u83.queued = false;
                        u103();
                    end);
                end
            }
        });
    end;

    local function foundSection(p188: table, p189: table) -- Line: 808
        -- upvalues: para (copy), Color3_new_ret (ref), u82 (ref), field (copy), GuildConfig (ref), Color3_fromRGB_ret (ref), u75 (copy), Color3_fromRGB_ret2 (ref), grouped (ref), ACCENT (ref), send (copy), u85 (copy), buttonRow (copy), u83 (copy), paintButton (copy)
        if p188.order > 0 then
            p188.order = p188.order + 1;
            local frame = p188.frame;
            local v190 = "Row" .. p188.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v190;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p188.order;
            Frame2.Size = UDim2.fromOffset(p188.width, 4);
        end;

        para(p188, "Found a guild", Color3_new_ret, u82.head);
        local u191 = nil;
        local button2 = u82.button;
        p188.order = p188.order + 1;
        local frame = p188.frame;
        local v192 = "Row" .. p188.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v192;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p188.order;
        Frame2.Size = UDim2.fromOffset(p188.width, button2);
        field(Frame2, "name", "Guild name", GuildConfig.NAME_MAX, "", false, function() -- Line: 811
            -- upvalues: u191 (ref)
            u191();
        end).Size = UDim2.fromScale(1, 1);
        local u193 = para(p188, "", Color3_fromRGB_ret, u82.small);
        local button3 = u82.button;
        p188.order = p188.order + 1;
        local frame2 = p188.frame;
        local v194 = "Row" .. p188.order;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = v194;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = frame2;
        Frame3.LayoutOrder = p188.order;
        Frame3.Size = UDim2.fromOffset(p188.width, button3);
        field(Frame3, "found", "Statement (optional)", GuildConfig.STATEMENT_MAX, "", false).Size = UDim2.fromScale(1, 1);
        local Attribute = u75:GetAttribute("Level");

        if typeof(Attribute) ~= "number" then
            Attribute = p189.playerLevel;
        end;

        local Attribute2 = u75:GetAttribute("Gems");
        local u195 = typeof(Attribute2) ~= "number" and 0 or Attribute2;
        local u196 = GuildConfig.CREATE_LEVEL <= Attribute;
        local u197 = GuildConfig.CREATE_GEMS <= u195;
        local v198 = "Level " .. GuildConfig.CREATE_LEVEL .. (u196 and " reached" or " needed") .. " (you\'re " .. math.floor(Attribute) .. ")";
        local v199;

        if u196 then
            v199 = Color3_fromRGB_ret;
        else
            v199 = Color3_fromRGB_ret2;
        end;

        para(p188, v198, v199, u82.small);
        local v200 = grouped(GuildConfig.CREATE_GEMS) .. (u197 and " gems ready" or " gems needed") .. " (you have " .. grouped(u195) .. ")";
        local v201;

        if u197 then
            v201 = Color3_fromRGB_ret;
        else
            v201 = Color3_fromRGB_ret2;
        end;

        para(p188, v200, v201, u82.small);
        para(p188, "Found it in a world you own and that world becomes the guild home: its World Lock turns into a Guild Lock.", Color3_fromRGB_ret, u82.small);
        local u202 = {
            key = "create",
            action = "Create",
            text = "Found Guild (" .. grouped(GuildConfig.CREATE_GEMS) .. " gems)",
            tint = ACCENT,

            run = function() -- Line: 830
                -- upvalues: send (ref), u85 (ref)
                send("Create", "create", { u85.name or "", u85.found or "" });
            end
        };
        local u203 = buttonRow(p188, { u202 })[1];
        local u204, u205 = para(p188, "", Color3_fromRGB_ret2, u82.small);

        u191 = function() -- Line: 835
            -- upvalues: u85 (ref), GuildConfig (ref), u193 (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), u196 (copy), u197 (copy), grouped (ref), u195 (copy), u202 (copy), u83 (ref), u203 (copy), paintButton (ref), u204 (copy), u205 (copy)
            local v206 = u85.name or "";
            local v207;

            if v206 == "" then
                v207 = nil;
            else
                v207 = GuildConfig.NameProblem(v206);
            end;

            u193.Text = v207 or string.format("Letters and numbers only, %d to %d characters.", GuildConfig.NAME_MIN, GuildConfig.NAME_MAX);
            local v208;

            if v207 then
                v208 = Color3_fromRGB_ret2;
            else
                v208 = Color3_fromRGB_ret;
            end;

            u193.TextColor3 = v208;
            local v209;

            if u196 then
                if u197 then
                    v209 = v206 == "" and "Give your guild a name first." or v207;
                else
                    v209 = "You need " .. grouped(GuildConfig.CREATE_GEMS - u195) .. " more gems.";
                end;
            else
                v209 = "Reach level " .. GuildConfig.CREATE_LEVEL .. " to found a guild.";
            end;

            u202.disabled = v209 ~= nil;

            if u202.disabled and u83.primary == u203 then
                u83.primary = nil;
            end;

            paintButton(u203, u202);
            u204.Text = v209 or "";
            u205.Visible = v209 ~= nil;
        end;

        u191();
    end;

    local function inviteRow(p210: table, p211: table, p212: number) -- Line: 854
        -- upvalues: u82 (ref), GameConsole (ref), Color3_fromRGB_ret5 (ref), guildLockIcon (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), Color3_fromRGB_ret (ref), button (copy), ACCENT (ref)
        local math_round_ret = math.round(u82.small * 1.4);
        local v213 = u82.line + math_round_ret * 2;
        local v214 = v213 + 9 + 8 + u82.button + 12;
        p210.order = p210.order + 1;
        local frame = p210.frame;
        local v215 = "Row" .. p210.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v215;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p210.order;
        Frame2.Size = UDim2.fromOffset(p210.width, v214);
        local v216 = GameConsole.Box("ImageLabel", Frame2, "Invite", Color3_fromRGB_ret5, 0);
        v216.Size = UDim2.fromScale(1, 1);
        local math_min_ret = math.min(v213, 56);
        guildLockIcon(v216, p211.level, p211.fg, p211.bg, true, math_min_ret).Position = UDim2.fromOffset(14, 9);
        local v217 = math_min_ret + 14 + 10;
        local v218 = p210.width - v217 - 18;
        local name = p211.name;
        local text2 = u82.text;
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Name";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = name;
        TextLabel4.TextSize = text2;
        TextLabel4.TextColor3 = Color3_new_ret;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = v216;
        InventoryChrome.Shadow(TextLabel4);
        TextLabel4.Position = UDim2.fromOffset(v217, 9);
        TextLabel4.Size = UDim2.fromOffset(v218, u82.line);
        local string_format_ret = string.format("Level %d, %d/%d members", p211.level, p211.members, p211.cap);
        local small = u82.small;
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "Size";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT;
        TextLabel5.Text = string_format_ret;
        TextLabel5.TextSize = small;
        TextLabel5.TextColor3 = Color3_fromRGB_ret;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel5.ZIndex = 3;
        TextLabel5.Parent = v216;
        InventoryChrome.Shadow(TextLabel5);
        TextLabel5.Position = UDim2.fromOffset(v217, u82.line + 9);
        TextLabel5.Size = UDim2.fromOffset(v218, math_round_ret);
        local v219;

        if p212 < p211.expires then
            local v220 = p211.expires - p212;
            local v221;

            if v220 < 3600 then
                local math_floor_ret = math.floor(v220 / 60);
                v221 = math.max(1, math_floor_ret) .. " min";
            elseif v220 < 86400 then
                v221 = math.floor(v220 / 3600) .. " h";
            else
                local math_floor_ret = math.floor(v220 / 86400);
                v221 = math_floor_ret .. (math_floor_ret == 1 and " day" or " days");
            end;

            v219 = "expires in " .. v221;
        else
            v219 = "expired";
        end;

        local v222 = "Invited by " .. p211.by .. ", " .. v219;
        local small2 = u82.small;
        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "From";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT;
        TextLabel6.Text = v222;
        TextLabel6.TextSize = small2;
        TextLabel6.TextColor3 = Color3_fromRGB_ret;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel6.ZIndex = 3;
        TextLabel6.Parent = v216;
        InventoryChrome.Shadow(TextLabel6);
        TextLabel6.Position = UDim2.fromOffset(v217, u82.line + 9 + math_round_ret);
        TextLabel6.Size = UDim2.fromOffset(v218, math_round_ret);
        local v223 = p211.members >= p211.cap;
        local math_floor_ret = math.floor((p210.width - 31 - 8) / 2);
        button(v216, {
            action = "Accept",
            key = "accept:" .. p211.id,
            text = v223 and "Guild full" or "Accept",
            tint = ACCENT,
            args = { p211.id },
            disabled = v223
        }, math_floor_ret, u82.button).Position = UDim2.fromOffset(14, v213 + 9 + 8);
        button(v216, {
            text = "Decline",
            action = "Decline",
            key = "decline:" .. p211.id,
            args = { p211.id }
        }, math_floor_ret, u82.button).Position = UDim2.fromOffset(math_floor_ret + 14 + 8, v213 + 9 + 8);
    end;

    local function invitesSection(p224: table, p225: table, p226: number) -- Line: 883
        -- upvalues: para (copy), Color3_new_ret (ref), u82 (ref), Color3_fromRGB_ret (ref), inviteRow (copy)
        local v227 = #p225.invites;

        if p224.order > 0 then
            p224.order = p224.order + 1;
            local frame = p224.frame;
            local v228 = "Row" .. p224.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v228;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p224.order;
            Frame2.Size = UDim2.fromOffset(p224.width, 4);
        end;

        para(p224, v227 <= 0 and "Invitations" or "Invitations (" .. v227 .. ")", Color3_new_ret, u82.head);

        if v227 == 0 then
            para(p224, "No invitations yet. Guild Elders and Leaders can invite you by wrenching you.", Color3_fromRGB_ret);

            return;
        end;

        for _, v in ipairs(p225.invites) do
            inviteRow(p224, v, p226);
        end;
    end;

    local function joinPage(p229: table, p230: table) -- Line: 894
        -- upvalues: u83 (copy), foundSection (copy), invitesSection (copy)
        local view = u83.view;
        local v231;

        if view then
            v231 = view.now + (os.clock() - u83.received);
        else
            v231 = os.time();
        end;

        if p229.width < 540 then
            if #p230.invites > 0 then
                invitesSection(p229, p230, v231);
                foundSection(p229, p230);

                return;
            end;

            foundSection(p229, p230);
            invitesSection(p229, p230, v231);

            return;
        end;

        p229.order = p229.order + 1;
        local frame = p229.frame;
        local v232 = "Row" .. p229.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v232;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p229.order;
        Frame2.Size = UDim2.fromOffset(p229.width, 0);
        Frame2.AutomaticSize = Enum.AutomaticSize.Y;
        local math_floor_ret = math.floor((p229.width - 16) / 2);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Found";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.Size = UDim2.fromOffset(math_floor_ret, 0);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Padding = UDim.new(0, 8);
        UIListLayout2.Parent = Frame3;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Invitations";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = Frame2;
        Frame4.Position = UDim2.fromOffset(math_floor_ret + 16, 0);
        Frame4.Size = UDim2.fromOffset(math_floor_ret, 0);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        local UIListLayout3 = Instance.new("UIListLayout");
        UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout3.Padding = UDim.new(0, 8);
        UIListLayout3.Parent = Frame4;
        foundSection({
            order = 0,
            frame = Frame3,
            width = math_floor_ret
        }, p230);
        invitesSection({
            order = 0,
            frame = Frame4,
            width = math_floor_ret
        }, p230, v231);
    end;

    local function header(p233: table, p234: table) -- Line: 921
        -- upvalues: u82 (ref), GameConsole (ref), Color3_fromRGB_ret5 (ref), guildLockIcon (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), levelChip (ref), GuildConfig (ref), Color3_fromRGB_ret (ref), u89 (copy), para (copy), Color3_fromRGB_ret2 (ref)
        local math_round_ret = math.round(u82.text * 3.6);
        local math_clamp_ret = math.clamp(math_round_ret, 52, 72);
        local math_round_ret2 = math.round((u82.head + 2) * 1.3);
        local math_round_ret3 = math.round(u82.text * 1.7);
        local math_max_ret = math.max(24, math_round_ret3);
        local math_round_ret4 = math.round(u82.small * 1.4);
        local v235 = math_round_ret2 + 4 + math_max_ret + 4 + math_round_ret4;
        local v236 = math.max(math_clamp_ret, v235) + 18;
        p233.order = p233.order + 1;
        local frame = p233.frame;
        local v237 = "Row" .. p233.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v237;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p233.order;
        Frame2.Size = UDim2.fromOffset(p233.width, v236);
        local v238 = GameConsole.Box("ImageLabel", Frame2, "Header", Color3_fromRGB_ret5, 0);
        v238.Size = UDim2.fromScale(1, 1);
        local v239 = guildLockIcon(v238, p234.level, p234.fg, p234.bg, p234.showMascot, math_clamp_ret);
        local Offset = v239.Size.X.Offset;
        v239.Position = UDim2.fromOffset(math.floor((math_clamp_ret - Offset) / 2) + 12, math.floor((v236 - Offset) / 2) - 1);
        local v240 = math_clamp_ret + 12 + 12;
        local v241 = p233.width - v240 - 18;
        local v242 = math.floor((v236 - v235) / 2) - 1;
        local name = p234.name;
        local v243 = u82.head + 2;
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Name";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = name;
        TextLabel4.TextSize = v243;
        TextLabel4.TextColor3 = Color3_new_ret;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = v238;
        InventoryChrome.Shadow(TextLabel4);
        TextLabel4.Position = UDim2.fromOffset(v240, v242);
        TextLabel4.Size = UDim2.fromOffset(v241, math_round_ret2);
        local math_round_ret5 = math.round(u82.text * 3.8);
        local v244 = levelChip(v238, p234.level, (math.max(13, u82.text - 1)));
        v244.Position = UDim2.fromOffset(v240, v242 + math_round_ret2 + 4);
        v244.Size = UDim2.fromOffset(math_round_ret5, math_max_ret);
        local string_format_ret = string.format("%d/%d members", #p234.members, p234.cap);
        local text2 = u82.text;
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "Members";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT;
        TextLabel5.Text = string_format_ret;
        TextLabel5.TextSize = text2;
        TextLabel5.TextColor3 = Color3_new_ret;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel5.ZIndex = 3;
        TextLabel5.Parent = v238;
        InventoryChrome.Shadow(TextLabel5);
        TextLabel5.Position = UDim2.fromOffset(v240 + math_round_ret5 + 8, v242 + math_round_ret2 + 4);
        TextLabel5.Size = UDim2.fromOffset(v241 - math_round_ret5 - 8, math_max_ret);
        local rank = p234.rank;
        local v245 = "You\'re " .. (rank == GuildConfig.LEADER and "the Leader" or (rank == GuildConfig.ELDER and "an Elder" or "a " .. GuildConfig.RankName(rank)));
        local small = u82.small;
        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "Rank";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT;
        TextLabel6.Text = v245;
        TextLabel6.TextSize = small;
        TextLabel6.TextColor3 = Color3_fromRGB_ret;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel6.ZIndex = 3;
        TextLabel6.Parent = v238;
        InventoryChrome.Shadow(TextLabel6);
        TextLabel6.Position = UDim2.fromOffset(v240, v242 + math_round_ret2 + math_max_ret + 8);
        TextLabel6.Size = UDim2.fromOffset(v241, math_round_ret4);
        u89.mascot = v239;
        u89.chip = v244;
        u89.myrank = TextLabel6;

        if p234.statement ~= "" then
            u89.statement = para(p233, p234.statement, Color3_fromRGB_ret2);
        end;
    end;

    local function meter(p246: table, p247: table) -- Line: 955
        -- upvalues: u82 (ref), GameConsole (ref), Color3_fromRGB_ret7 (ref), GuildConfig (ref), ACCENT (ref), grouped (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), u75 (copy), buttonRow (copy), para (copy), Color3_fromRGB_ret (ref)
        local math_round_ret = math.round(u82.text * 2.1);
        local math_max_ret = math.max(32, math_round_ret);
        local Box = GameConsole.Box;
        p246.order = p246.order + 1;
        local frame = p246.frame;
        local v248 = "Row" .. p246.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v248;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p246.order;
        Frame2.Size = UDim2.fromOffset(p246.width, math_max_ret);
        local v249 = Box("ImageLabel", Frame2, "Meter", Color3_fromRGB_ret7, 0);
        v249.Size = UDim2.fromScale(1, 1);
        local v250 = p247.level >= GuildConfig.MAX_LEVEL and true or p247.need <= 0;
        local v251 = v250 and 1 or math.clamp(p247.xp / p247.need, 0, 1);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Done";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = v249;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = ACCENT;
        Frame3.ZIndex = 2;
        Frame3.Position = UDim2.fromOffset(7, 8);
        Frame3.Size = UDim2.fromOffset(math.round((p246.width - 17) * v251), math_max_ret - 18);
        local v252 = v250 and "Max level" or string.format("%s / %s guild XP to level %d", grouped((math.min(p247.xp, p247.need))), grouped(p247.need), p247.level + 1);
        local math_max_ret2 = math.max(12, u82.text - 2);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Text";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = v252;
        TextLabel4.TextSize = math_max_ret2;
        TextLabel4.TextColor3 = Color3_new_ret;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = v249;
        InventoryChrome.Shadow(TextLabel4);
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel4.Position = UDim2.fromOffset(7, 6);
        TextLabel4.Size = UDim2.new(1, -17, 1, -16);
        TextLabel4.ZIndex = 4;

        if v250 then
            return;
        end;

        if GuildConfig.IsLeader(p247.rank) then
            local Attribute = u75:GetAttribute("Gems");
            local v253 = typeof(Attribute) ~= "number" and 0 or Attribute;
            local v254;

            if p247.xp < p247.need then
                v254 = "Needs " .. grouped(p247.need - p247.xp) .. " more guild XP to upgrade.";
            elseif v253 < p247.upgradeGems then
                v254 = "You need " .. grouped(p247.upgradeGems - v253) .. " more gems to upgrade.";
            else
                v254 = nil;
            end;

            buttonRow(p246, {
                {
                    key = "upgrade",
                    action = "Upgrade",
                    text = "Upgrade (" .. grouped(p247.upgradeGems) .. " gems)",
                    tint = ACCENT,
                    disabled = v254 ~= nil
                }
            });

            if v254 then
                para(p246, v254, Color3_fromRGB_ret, u82.small);
            end;
        elseif p247.xp >= p247.need then
            para(p246, "The guild XP meter is full. The Leader can upgrade the guild now.", Color3_fromRGB_ret, u82.small);
        end;
    end;

    local function tabs(p255: table) -- Line: 988
        -- upvalues: u82 (ref), u83 (copy), button (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret9 (ref), u87 (copy), ScrollingFrame (copy), u103 (ref), Color3_fromRGB_ret (ref)
        local button2 = u82.button;
        p255.order = p255.order + 1;
        local frame = p255.frame;
        local v256 = "Row" .. p255.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v256;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p255.order;
        Frame2.Size = UDim2.fromOffset(p255.width, button2);
        local math_floor_ret = math.floor((p255.width - 16) / 3);

        for i, v in ipairs({ { "members", "Members" }, { "notebook", "Notebook" }, { "settings", "Settings" } }) do
            local v257 = u83.tab == v[1];
            local v258 = {
                key = "tab:" .. v[1],
                text = v[2]
            };
            local v259;

            if v257 then
                v259 = Color3_fromRGB_ret10;
            else
                v259 = Color3_fromRGB_ret9;
            end;

            v258.tint = v259;

            function v258.run() -- Line: 995
                -- upvalues: u83 (ref), v (copy), u87 (ref), ScrollingFrame (ref), u103 (ref)
                if u83.tab == v[1] then
                    return;
                end;

                if not u87[v[1]] then
                    u87[v[1]] = ScrollingFrame.CanvasPosition;
                end;

                u83.tab = v[1];
                u83.confirm = nil;

                if u83.queued then
                    return;
                end;

                u83.queued = true;
                task.defer(function() -- Line: 541
                    -- upvalues: u83 (ref), u103 (ref)
                    u83.queued = false;
                    u103();
                end);
            end;

            local v260 = button(Frame2, v258, math_floor_ret, u82.button);
            v260.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + 8), 0);

            if not v257 then
                v260:FindFirstChild("Caption").TextColor3 = Color3_fromRGB_ret;
            end;
        end;
    end;

    local function memberRow(p261: table, u262: table, p263: number) -- Line: 1011
        -- upvalues: u82 (ref), GameConsole (ref), Color3_fromRGB_ret5 (ref), u88 (copy), u83 (copy), nameLabel (copy), GuildConfig (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), grouped (ref), u89 (copy), u87 (copy), u103 (ref)
        local math_round_ret = math.round(u82.small * 1.4);
        local math_max_ret = math.max(52, u82.line + 18 + math_round_ret + 2);
        p261.order = p261.order + 1;
        local frame = p261.frame;
        local v264 = "Row" .. p261.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v264;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p261.order;
        Frame2.Size = UDim2.fromOffset(p261.width, math_max_ret);
        local v265 = GameConsole.Box("ImageButton", Frame2, "Member", Color3_fromRGB_ret5, 0);
        v265.Size = UDim2.fromScale(1, 1);
        local v266 = "member:" .. u262.id;
        v265.Selectable = true;
        v265:SetAttribute("Key", v266);
        u88[v266] = v265;
        u83.firstControl = u83.firstControl or v265;
        local math_round_ret2 = math.round(p261.width * 0.3);
        local math_clamp_ret = math.clamp(math_round_ret2, 80, 170);
        local v267 = p261.width - 14 - math_clamp_ret - 20;
        local math_floor_ret = math.floor((math_max_ret - 4 - u82.line - math_round_ret) / 2);
        local v268 = nameLabel(v265, u262, u82.text);
        v268.Position = UDim2.fromOffset(14, math_floor_ret);
        v268.Size = UDim2.fromOffset(v267, u82.line);
        local v269 = GuildConfig.RankName(u262.rank);
        local world = u262.world;
        local v270;

        if u262.online and (world and world ~= "") then
            v270 = "In " .. world;
        elseif u262.online then
            v270 = "Online";
        elseif u262.seen > 0 then
            local v271 = p263 - u262.seen;
            local v272;

            if v271 < 60 then
                v272 = "just now";
            else
                local v273;

                if v271 < 3600 then
                    local math_floor_ret2 = math.floor(v271 / 60);
                    v273 = math.max(1, math_floor_ret2) .. " min";
                elseif v271 < 86400 then
                    v273 = math.floor(v271 / 3600) .. " h";
                else
                    local math_floor_ret2 = math.floor(v271 / 86400);
                    v273 = math_floor_ret2 .. (math_floor_ret2 == 1 and " day" or " days");
                end;

                v272 = v273 .. " ago";
            end;

            v270 = "Last seen " .. v272;
        else
            v270 = "Offline";
        end;

        if u262.you then
            v270 = v270 .. " (you)";
        end;

        local small = u82.small;
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Status";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = v269 .. ", " .. v270;
        TextLabel4.TextSize = small;
        TextLabel4.TextColor3 = Color3_fromRGB_ret;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = v265;
        InventoryChrome.Shadow(TextLabel4);
        TextLabel4.Position = UDim2.fromOffset(14, math_floor_ret + u82.line);
        TextLabel4.Size = UDim2.fromOffset(v267, math_round_ret);
        local v274 = grouped(u262.xp) .. " XP";
        local small2 = u82.small;
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "XP";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT;
        TextLabel5.Text = v274;
        TextLabel5.TextSize = small2;
        TextLabel5.TextColor3 = Color3_fromRGB_ret;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel5.ZIndex = 3;
        TextLabel5.Parent = v265;
        InventoryChrome.Shadow(TextLabel5);
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel5.AnchorPoint = Vector2.new(1, 0);
        TextLabel5.Position = UDim2.new(1, -18, 0, 0);
        TextLabel5.Size = UDim2.new(0, math_clamp_ret, 1, -4);
        u89["rank:" .. u262.id] = TextLabel4;
        v265.Activated:Connect(function() -- Line: 1036
            -- upvalues: u83 (ref), u262 (copy), u87 (ref), u103 (ref)
            u83.sheet = u262.id;
            u83.confirm = nil;
            u87.sheet = nil;

            if u83.queued then
                return;
            end;

            u83.queued = true;
            task.defer(function() -- Line: 541
                -- upvalues: u83 (ref), u103 (ref)
                u83.queued = false;
                u103();
            end);
        end);
    end;

    local function pendingRow(p275: table, p276: table, p277: number) -- Line: 1044
        -- upvalues: u82 (ref), GameConsole (ref), Color3_fromRGB_ret5 (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), Color3_fromRGB_ret (ref), button (copy), u89 (copy)
        local math_round_ret = math.round(u82.small * 1.4);
        local math_max_ret = math.max(u82.button + 18, u82.line + 18 + math_round_ret);
        p275.order = p275.order + 1;
        local frame = p275.frame;
        local v278 = "Row" .. p275.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v278;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p275.order;
        Frame2.Size = UDim2.fromOffset(p275.width, math_max_ret);
        local v279 = GameConsole.Box("ImageLabel", Frame2, "Pending", Color3_fromRGB_ret5, 0);
        v279.Size = UDim2.fromScale(1, 1);
        local math_round_ret2 = math.round(p275.width * 0.28);
        local math_clamp_ret = math.clamp(math_round_ret2, 84, 130);
        local v280 = p275.width - 14 - math_clamp_ret - 26;
        local math_floor_ret = math.floor((math_max_ret - 4 - u82.line - math_round_ret) / 2);
        local name = p276.name;
        local text2 = u82.text;
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Name";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = name;
        TextLabel4.TextSize = text2;
        TextLabel4.TextColor3 = Color3_new_ret;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = v279;
        InventoryChrome.Shadow(TextLabel4);
        TextLabel4.Position = UDim2.fromOffset(14, math_floor_ret);
        TextLabel4.Size = UDim2.fromOffset(v280, u82.line);
        local by = p276.by;
        local v281 = p277 - p276.at;
        local v282;

        if v281 < 60 then
            v282 = "just now";
        else
            local v283;

            if v281 < 3600 then
                local math_floor_ret2 = math.floor(v281 / 60);
                v283 = math.max(1, math_floor_ret2) .. " min";
            elseif v281 < 86400 then
                v283 = math.floor(v281 / 3600) .. " h";
            else
                local math_floor_ret2 = math.floor(v281 / 86400);
                v283 = math_floor_ret2 .. (math_floor_ret2 == 1 and " day" or " days");
            end;

            v282 = v283 .. " ago";
        end;

        local small = u82.small;
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "Detail";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT;
        TextLabel5.Text = "Invited by " .. by .. ", " .. v282;
        TextLabel5.TextSize = small;
        TextLabel5.TextColor3 = Color3_fromRGB_ret;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel5.ZIndex = 3;
        TextLabel5.Parent = v279;
        InventoryChrome.Shadow(TextLabel5);
        TextLabel5.Position = UDim2.fromOffset(14, math_floor_ret + u82.line);
        TextLabel5.Size = UDim2.fromOffset(v280, math_round_ret);
        local v284 = button(v279, {
            text = "Cancel",
            action = "CancelInvite",
            key = "cancel:" .. p276.id,
            args = { p276.id }
        }, math_clamp_ret, u82.button);
        v284.AnchorPoint = Vector2.new(1, 0.5);
        v284.Position = UDim2.new(1, -16, 0.5, -1);
        u89["pend:" .. p276.id] = TextLabel4;
    end;

    local function membersTab(p285: table, p286: table, p287: number) -- Line: 1064
        -- upvalues: para (copy), Color3_fromRGB_ret (ref), checkRow (copy), u83 (copy), u103 (ref), memberRow (copy), GuildConfig (ref), Color3_new_ret (ref), u82 (ref), ACCENT (ref), u85 (copy), TextLabel2 (copy), measure (copy), send (copy), field (copy), u84 (copy), button (copy), pendingRow (copy)
        local v288 = 0;

        for _, v in ipairs(p286.members) do
            if v.online then
                v288 = v288 + 1;
            end;
        end;

        para(p285, string.format("%d of %d online", v288, #p286.members), Color3_fromRGB_ret);
        checkRow(p285, "offline", "Show offline members", u83.showOffline, function() -- Line: 1070
            -- upvalues: u83 (ref), u103 (ref)
            u83.showOffline = not u83.showOffline;

            if u83.queued then
                return;
            end;

            u83.queued = true;
            task.defer(function() -- Line: 541
                -- upvalues: u83 (ref), u103 (ref)
                u83.queued = false;
                u103();
            end);
        end);

        for _, v in ipairs(p286.members) do
            if v.online or (v.you or u83.showOffline) then
                memberRow(p285, v, p287);
            end;
        end;

        if not GuildConfig.CanInvite(p286.rank) then
            return;
        end;

        if p285.order > 0 then
            p285.order = p285.order + 1;
            local frame = p285.frame;
            local v289 = "Row" .. p285.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v289;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p285.order;
            Frame2.Size = UDim2.fromOffset(p285.width, 4);
        end;

        para(p285, "Invite a player", Color3_new_ret, u82.head);
        local v290 = #p286.members >= p286.cap;
        local button2 = u82.button;
        p285.order = p285.order + 1;
        local frame = p285.frame;
        local v291 = "Row" .. p285.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v291;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p285.order;
        Frame2.Size = UDim2.fromOffset(p285.width, button2);
        local math_round_ret = math.round(p285.width * 0.3);
        local math_clamp_ret = math.clamp(math_round_ret, 96, 160);
        local u293 = {
            key = "invite",
            text = "Invite",
            action = "Invite",
            tint = ACCENT,
            disabled = v290,

            run = function() -- Line: 1083
                -- upvalues: u85 (ref), u83 (ref), TextLabel2 (ref), measure (ref), send (ref)
                local v292 = (u85.invite or ""):match("^%s*(.-)%s*$") or "";

                if v292 ~= "" then
                    send("Invite", "invite", { v292 });

                    return;
                end;

                if u83.status == "Type the name of the player to invite." then
                    return;
                end;

                u83.status = "Type the name of the player to invite.";
                TextLabel2.Text = "Type the name of the player to invite.";

                if u83.open then
                    measure();
                end;
            end
        };
        field(Frame2, "invite", "Player name", 32, "", false, nil, function() -- Line: 1091
            -- upvalues: u293 (copy), u84 (ref)
            if not u293.disabled then
                local v294 = u293;
                local action = v294.action;
                local v295;

                if action then
                    local v296 = u84[action];

                    if v296 == nil then
                        v295 = false;
                    else
                        v295 = v296.key == v294.key;
                    end;
                else
                    v295 = false;
                end;

                if not v295 then
                    u293.run();
                end;
            end;
        end).Size = UDim2.fromOffset(p285.width - math_clamp_ret - 8, u82.button);
        button(Frame2, u293, math_clamp_ret, u82.button).Position = UDim2.fromOffset(p285.width - math_clamp_ret, 0);
        para(p285, not v290 and "They need to be online and not in a guild." or string.format("The guild is full (%d/%d). Upgrading it adds member slots.", #p286.members, p286.cap), Color3_fromRGB_ret, u82.small);

        if #p286.pending == 0 then
            return;
        end;

        if p285.order > 0 then
            p285.order = p285.order + 1;
            local frame2 = p285.frame;
            local v297 = "Row" .. p285.order;
            local Frame3 = Instance.new("Frame");
            Frame3.Name = v297;
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Parent = frame2;
            Frame3.LayoutOrder = p285.order;
            Frame3.Size = UDim2.fromOffset(p285.width, 4);
        end;

        para(p285, "Waiting for an answer", Color3_new_ret, u82.head);

        for _, v in ipairs(p286.pending) do
            pendingRow(p285, v, p287);
        end;
    end;

    local function memberSheet(p298: table, p299: table, u300: table, p301: number) -- Line: 1105
        -- upvalues: buttonRow (copy), u83 (copy), u103 (ref), u82 (ref), GameConsole (ref), Color3_fromRGB_ret5 (ref), nameLabel (copy), GuildConfig (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), grouped (ref), u89 (copy), para (copy), Color3_new_ret (ref), Color3_fromRGB_ret12 (ref), u180 (copy), ACCENT (ref)
        buttonRow(p298, {
            {
                key = "back",
                text = "Back to members",

                run = function() -- Line: 1106, Name: run
                    -- upvalues: u83 (ref), u300 (copy), u103 (ref)
                    u83.sheet = nil;
                    u83.confirm = nil;
                    u83.focus = "member:" .. u300.id;

                    if u83.queued then
                        return;
                    end;

                    u83.queued = true;
                    task.defer(function() -- Line: 541
                        -- upvalues: u83 (ref), u103 (ref)
                        u83.queued = false;
                        u103();
                    end);
                end
            }
        });
        local math_round_ret = math.round(u82.small * 1.4);
        local math_round_ret2 = math.round(u82.head * 1.35);
        p298.order = p298.order + 1;
        local frame = p298.frame;
        local v302 = "Row" .. p298.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v302;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p298.order;
        Frame2.Size = UDim2.fromOffset(p298.width, math_round_ret2 + 18 + math_round_ret * 2 + 4);
        local v303 = GameConsole.Box("ImageLabel", Frame2, "Member", Color3_fromRGB_ret5, 0);
        v303.Size = UDim2.fromScale(1, 1);
        local v304 = nameLabel(v303, u300, u82.head);
        v304.Position = UDim2.fromOffset(14, 9);
        v304.Size = UDim2.fromOffset(p298.width - 32, math_round_ret2);
        local v305 = GuildConfig.RankName(u300.rank);
        local world = u300.world;
        local v306;

        if u300.online and (world and world ~= "") then
            v306 = "In " .. world;
        elseif u300.online then
            v306 = "Online";
        elseif u300.seen > 0 then
            local v307 = p301 - u300.seen;
            local v308;

            if v307 < 60 then
                v308 = "just now";
            else
                local v309;

                if v307 < 3600 then
                    local math_floor_ret = math.floor(v307 / 60);
                    v309 = math.max(1, math_floor_ret) .. " min";
                elseif v307 < 86400 then
                    v309 = math.floor(v307 / 3600) .. " h";
                else
                    local math_floor_ret = math.floor(v307 / 86400);
                    v309 = math_floor_ret .. (math_floor_ret == 1 and " day" or " days");
                end;

                v308 = v309 .. " ago";
            end;

            v306 = "Last seen " .. v308;
        else
            v306 = "Offline";
        end;

        if u300.you then
            v306 = v306 .. " (you)";
        end;

        local small = u82.small;
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Rank";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT;
        TextLabel4.Text = v305 .. ", " .. v306;
        TextLabel4.TextSize = small;
        TextLabel4.TextColor3 = Color3_fromRGB_ret;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 3;
        TextLabel4.Parent = v303;
        InventoryChrome.Shadow(TextLabel4);
        TextLabel4.Position = UDim2.fromOffset(14, math_round_ret2 + 9);
        TextLabel4.Size = UDim2.fromOffset(p298.width - 32, math_round_ret);
        local v310;

        if u300.joined > 0 then
            local v311 = p301 - u300.joined;
            local v312;

            if v311 < 60 then
                v312 = "just now";
            else
                local v313;

                if v311 < 3600 then
                    local math_floor_ret = math.floor(v311 / 60);
                    v313 = math.max(1, math_floor_ret) .. " min";
                elseif v311 < 86400 then
                    v313 = math.floor(v311 / 3600) .. " h";
                else
                    local math_floor_ret = math.floor(v311 / 86400);
                    v313 = math_floor_ret .. (math_floor_ret == 1 and " day" or " days");
                end;

                v312 = v313 .. " ago";
            end;

            v310 = "Joined " .. v312 .. ", ";
        else
            v310 = "";
        end;

        local v314 = v310 .. grouped(u300.xp) .. " guild XP contributed";
        local small2 = u82.small;
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "History";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT;
        TextLabel5.Text = v314;
        TextLabel5.TextSize = small2;
        TextLabel5.TextColor3 = Color3_fromRGB_ret;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel5.ZIndex = 3;
        TextLabel5.Parent = v303;
        InventoryChrome.Shadow(TextLabel5);
        TextLabel5.Position = UDim2.fromOffset(14, math_round_ret2 + 9 + math_round_ret);
        TextLabel5.Size = UDim2.fromOffset(p298.width - 32, math_round_ret);
        u89["rank:" .. u300.id] = TextLabel4;

        if u83.confirm == "kick" then
            para(p298, "Remove " .. u300.name .. " from the guild?", Color3_new_ret);
            buttonRow(p298, {
                {
                    key = "kick",
                    text = "Remove",
                    action = "Kick",
                    tint = Color3_fromRGB_ret12,
                    args = { u300.id }
                },
                u180
            });

            return;
        end;

        if u83.confirm == "transfer" then
            para(p298, "Make " .. u300.name .. " the Leader? You become a Co-Leader." .. ((not p299.home or p299.home == "") and "" or " " .. p299.home .. " stops being the guild home, and its Guild Lock turns back into your lock."), Color3_new_ret);
            buttonRow(p298, {
                {
                    key = "transfer",
                    text = "Make Leader",
                    action = "Transfer",
                    args = { u300.id }
                },
                u180
            });

            return;
        end;

        local rank = p299.rank;
        local v315 = {};

        local function ask(u316: string) -- Line: 1140
            -- upvalues: u83 (ref), u103 (ref)
            return function() -- Line: 1141
                -- upvalues: u83 (ref), u316 (copy), u103 (ref)
                u83.confirm = u316;

                if u83.queued then
                    return;
                end;

                u83.queued = true;
                task.defer(function() -- Line: 541
                    -- upvalues: u83 (ref), u103 (ref)
                    u83.queued = false;
                    u103();
                end);
            end;
        end;

        if not u300.you then
            local world2 = u300.world;

            if u300.online and (world2 and world2 ~= "") then
                table.insert(v315, {
                    key = "warp",
                    action = "WarpTo",
                    text = "Warp to " .. world2,
                    tint = ACCENT,
                    args = { u300.id }
                });
            end;

            local v317 = GuildConfig.PromoteTo(rank, u300.rank);

            if v317 then
                local v318 = {
                    key = "promote",
                    action = "Promote",
                    text = "Promote to " .. GuildConfig.RankName(v317),
                    args = { u300.id }
                };
                table.insert(v315, v318);
            end;

            local v319 = GuildConfig.DemoteTo(rank, u300.rank);

            if v319 then
                local v320 = {
                    key = "demote",
                    action = "Demote",
                    text = "Demote to " .. GuildConfig.RankName(v319),
                    args = { u300.id }
                };
                table.insert(v315, v320);
            end;

            if GuildConfig.CanKick(rank, u300.rank) then
                local v321 = {
                    key = "ask:kick",
                    text = "Remove from guild",
                    tint = Color3_fromRGB_ret12
                };
                local u322 = "kick";

                function v321.run() -- Line: 1141
                    -- upvalues: u83 (ref), u322 (copy), u103 (ref)
                    u83.confirm = u322;

                    if u83.queued then
                        return;
                    end;

                    u83.queued = true;
                    task.defer(function() -- Line: 541
                        -- upvalues: u83 (ref), u103 (ref)
                        u83.queued = false;
                        u103();
                    end);
                end;

                table.insert(v315, v321);
            end;

            if GuildConfig.IsLeader(rank) then
                local v323 = {
                    key = "ask:transfer",
                    text = "Make Leader"
                };
                local u324 = "transfer";

                function v323.run() -- Line: 1141
                    -- upvalues: u83 (ref), u324 (copy), u103 (ref)
                    u83.confirm = u324;

                    if u83.queued then
                        return;
                    end;

                    u83.queued = true;
                    task.defer(function() -- Line: 541
                        -- upvalues: u83 (ref), u103 (ref)
                        u83.queued = false;
                        u103();
                    end);
                end;

                table.insert(v315, v323);
            end;
        end;

        if #v315 == 0 then
            para(p298, u300.you and "This is you. Your own options are under Settings." or "Your rank can\'t change anything for " .. u300.name .. ".", Color3_fromRGB_ret);
        end;

        for _, v in ipairs(v315) do
            buttonRow(p298, { v });
        end;
    end;

    local function textEditor(p325: table, u326: string, u327: string, u328: string, u329: number, p330: string, p331: boolean) -- Line: 1177
        -- upvalues: ACCENT (ref), send (copy), u85 (copy), GuildConfig (ref), paintButton (copy), field (copy), u82 (ref), u89 (copy), buttonRow (copy), button (copy)
        local u332 = nil;
        local u333 = {
            text = "Saved",
            key = u326,
            tint = ACCENT,
            action = u327,

            run = function() -- Line: 1181
                -- upvalues: send (ref), u327 (copy), u326 (copy), u85 (ref), u328 (copy)
                send(u327, u326, { u85[u326] or u328 });
            end
        };

        local function sync(p334: string) -- Line: 1182
            -- upvalues: GuildConfig (ref), u329 (copy), u328 (copy), u333 (copy), u332 (ref), paintButton (ref)
            local v335 = GuildConfig.CleanText(p334, u329) ~= u328;
            u333.disabled = not v335;
            u333.text = v335 and "Save" or "Saved";

            if u332 then
                paintButton(u332, u333);
            end;
        end;

        local v336 = GuildConfig.CleanText(u85[u326] or u328, u329) ~= u328;
        u333.disabled = not v336;
        u333.text = v336 and "Save" or "Saved";

        if u332 then
            paintButton(u332, u333);
        end;

        if p331 then
            local math_max_ret = math.max(100, u82.line * 4 + 28);
            p325.order = p325.order + 1;
            local frame = p325.frame;
            local v337 = "Row" .. p325.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v337;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p325.order;
            Frame2.Size = UDim2.fromOffset(p325.width, math_max_ret);
            local v338 = field(Frame2, u326, p330, u329, u328, true, sync);
            v338.Size = UDim2.fromScale(1, 1);
            u89[u326] = v338;
            u332 = buttonRow(p325, { u333 })[1];
        else
            local button2 = u82.button;
            p325.order = p325.order + 1;
            local frame = p325.frame;
            local v339 = "Row" .. p325.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v339;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p325.order;
            Frame2.Size = UDim2.fromOffset(p325.width, button2);
            local math_round_ret = math.round(p325.width * 0.3);
            local math_clamp_ret = math.clamp(math_round_ret, 96, 160);
            field(Frame2, u326, p330, u329, u328, false, sync).Size = UDim2.fromOffset(p325.width - math_clamp_ret - 8, u82.button);
            local v340 = button(Frame2, u333, math_clamp_ret, u82.button);
            v340.Position = UDim2.fromOffset(p325.width - math_clamp_ret, 0);
            u332 = v340;
        end;
    end;

    local function notebookTab(p341: table, p342: table, p343: number) -- Line: 1204
        -- upvalues: GuildConfig (ref), para (copy), Color3_new_ret (ref), u82 (ref), textEditor (copy), Color3_fromRGB_ret (ref), u89 (copy)
        local v344 = GuildConfig.CanEditText(p342.rank);

        if p341.order > 0 then
            p341.order = p341.order + 1;
            local frame = p341.frame;
            local v345 = "Row" .. p341.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v345;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p341.order;
            Frame2.Size = UDim2.fromOffset(p341.width, 4);
        end;

        para(p341, "Notebook", Color3_new_ret, u82.head);

        if v344 then
            textEditor(p341, "notebook", "SetNotebook", p342.notebook, GuildConfig.NOTEBOOK_MAX, "Plans, rules and news for your guild", true);

            if p341.order > 0 then
                p341.order = p341.order + 1;
                local frame = p341.frame;
                local v346 = "Row" .. p341.order;
                local Frame2 = Instance.new("Frame");
                Frame2.Name = v346;
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.Parent = frame;
                Frame2.LayoutOrder = p341.order;
                Frame2.Size = UDim2.fromOffset(p341.width, 4);
            end;

            para(p341, "Statement", Color3_new_ret, u82.head);
            textEditor(p341, "statement", "SetStatement", p342.statement, GuildConfig.STATEMENT_MAX, "A short line about your guild", false);
            para(p341, "Shown under the guild\'s name.", Color3_fromRGB_ret, u82.small);
        else
            local v347;

            if p342.notebook == "" then
                v347 = Color3_fromRGB_ret;
            else
                v347 = Color3_new_ret;
            end;

            u89.notebook = para(p341, p342.notebook == "" and "The notebook is empty." or p342.notebook, v347);
            para(p341, "Co-Leaders and the Leader write the notebook.", Color3_fromRGB_ret, u82.small);
        end;

        if p341.order > 0 then
            p341.order = p341.order + 1;
            local frame = p341.frame;
            local v348 = "Row" .. p341.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v348;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p341.order;
            Frame2.Size = UDim2.fromOffset(p341.width, 4);
        end;

        para(p341, "Guild log", Color3_new_ret, u82.head);

        if #p342.log == 0 then
            para(p341, "Nothing has happened yet.", Color3_fromRGB_ret);
        end;

        for _, v in ipairs(p342.log) do
            local v349 = p343 - v.at;
            local v350;

            if v349 < 60 then
                v350 = "just now";
            else
                local v351;

                if v349 < 3600 then
                    local math_floor_ret = math.floor(v349 / 60);
                    v351 = math.max(1, math_floor_ret) .. " min";
                elseif v349 < 86400 then
                    v351 = math.floor(v349 / 3600) .. " h";
                else
                    local math_floor_ret = math.floor(v349 / 86400);
                    v351 = math_floor_ret .. (math_floor_ret == 1 and " day" or " days");
                end;

                v350 = v351 .. " ago";
            end;

            local v352 = v350:sub(1, 1):upper() .. v350:sub(2);
            para(p341, string.format("<font color=\"#%s\">%s:</font> %s", Color3_fromRGB_ret:ToHex(), v352:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("\"", "&quot;"), (v.text:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("\"", "&quot;"))), Color3_new_ret, u82.small, v352 .. ": " .. v.text);
        end;
    end;

    local function picker(p353: table, u354: string, p355: table, p356: number, p357: string) -- Line: 1232
        -- upvalues: para (copy), Color3_fromRGB_ret (ref), u82 (ref), Color3_fromRGB_ret15 (ref), u91 (copy), GameConsole (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret7 (ref), Color3_new_ret (ref), Color3_fromRGB_ret13 (ref), u88 (copy), FONT (ref), InventoryChrome (ref), itemIcon (ref), u86 (copy), u83 (copy), u103 (ref)
        if #p355 == 0 and p356 == 0 then
            para(p353, p357, Color3_fromRGB_ret, u82.small);

            return;
        end;

        table.insert(p355, 1, 0);
        local button2 = u82.button;
        local ScrollingFrame2 = Instance.new("ScrollingFrame");
        ScrollingFrame2.Name = "Picker";
        ScrollingFrame2.BackgroundTransparency = 1;
        ScrollingFrame2.BorderSizePixel = 0;
        ScrollingFrame2.CanvasSize = UDim2.new();
        ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.X;
        ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.X;
        ScrollingFrame2.ScrollBarThickness = 4;
        ScrollingFrame2.ScrollBarImageColor3 = Color3_fromRGB_ret15;
        ScrollingFrame2.Size = UDim2.fromScale(1, 1);
        p353.order = p353.order + 1;
        local frame = p353.frame;
        local v358 = "Row" .. p353.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v358;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p353.order;
        Frame2.Size = UDim2.fromOffset(p353.width, button2 + 8);
        ScrollingFrame2.Parent = Frame2;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Padding = UDim.new(0, 8);
        UIListLayout2.Parent = ScrollingFrame2;
        UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout2.Padding = UDim.new(0, 6);
        u91[u354] = ScrollingFrame2;

        for i, v in ipairs(p355) do
            local v359 = v == p356;
            local v360;

            if v359 then
                v360 = Color3_fromRGB_ret6;
            else
                v360 = Color3_fromRGB_ret7;
            end;

            local v361 = GameConsole.Box("ImageButton", ScrollingFrame2, "Item" .. v, v360, 0);
            v361.LayoutOrder = i;
            local v362;

            if v == 0 then
                v362 = button2 + 16;
            else
                v362 = button2;
            end;

            v361.Size = UDim2.fromOffset(v362, button2);
            local v363;

            if v359 then
                v363 = Color3_new_ret;
            else
                v363 = Color3_fromRGB_ret13;
            end;

            v361.ImageColor3 = v363;
            v361.Selectable = true;
            local v364 = u354 .. ":" .. v;
            v361:SetAttribute("Key", v364);
            u88[v364] = v361;

            if v == 0 then
                local small = u82.small;
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "None";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT;
                TextLabel4.Text = "None";
                TextLabel4.TextSize = small;
                TextLabel4.TextColor3 = Color3_new_ret;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 3;
                TextLabel4.Parent = v361;
                InventoryChrome.Shadow(TextLabel4);
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel4.Size = UDim2.fromScale(1, 1);
            else
                itemIcon(v361, v, button2 - 20).Position = UDim2.fromOffset(9, 9);
            end;

            v361.Activated:Connect(function() -- Line: 1271
                -- upvalues: u354 (copy), u86 (ref), v (copy), u83 (ref), u103 (ref)
                if u354 == "fg" then
                    u86.fg = v;
                else
                    u86.bg = v;
                end;

                if u83.queued then
                    return;
                end;

                u83.queued = true;
                task.defer(function() -- Line: 541
                    -- upvalues: u83 (ref), u103 (ref)
                    u83.queued = false;
                    u103();
                end);
            end);
        end;
    end;

    local function mascotEditor(p365: table, u366: table) -- Line: 1279
        -- upvalues: u86 (copy), GuildConfig (ref), u82 (ref), GameConsole (ref), Color3_fromRGB_ret5 (ref), mascotIcon (ref), u89 (copy), ItemAtlas (ref), GrowtopiaText (ref), grouped (ref), Color3_new_ret (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), u75 (copy), buttonRow (copy), ACCENT (ref), para (copy), Color3_fromRGB_ret2 (ref), picker (copy), backpack (ref), isBackground (ref), TileConfig (ref), checkRow (copy), send (copy)
        local v367 = u86.fg or u366.fg;
        local v368 = u86.bg or u366.bg;
        local v369;

        if u366.fg == 0 then
            v369 = u366.bg == 0;
        else
            v369 = false;
        end;

        local v370;

        if v369 then
            v370 = GuildConfig.MASCOT_FIRST_GEMS;
        else
            v370 = GuildConfig.MASCOT_CHANGE_GEMS;
        end;

        local math_clamp_ret = math.clamp(u82.button + 16, 60, 72);
        local math_round_ret = math.round(u82.small * 1.4);
        p365.order = p365.order + 1;
        local frame = p365.frame;
        local v371 = "Row" .. p365.order;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = v371;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = frame;
        Frame2.LayoutOrder = p365.order;
        Frame2.Size = UDim2.fromOffset(p365.width, math_clamp_ret + 18);
        local v372 = GameConsole.Box("ImageLabel", Frame2, "Preview", Color3_fromRGB_ret5, 0);
        v372.Size = UDim2.fromScale(1, 1);
        local v373 = mascotIcon(v372, v367, v368, true, math_clamp_ret);
        v373.Position = UDim2.fromOffset(12, 8);
        u89.mascot = v373;
        local v374 = math_clamp_ret + 12 + 12;
        local v375 = {};
        local v376;

        if v368 == 0 then
            v376 = "None";
        else
            local v377 = ItemAtlas[v368];

            if v377 then
                v376 = GrowtopiaText.Strip(v377.name);
            else
                v376 = "Item " .. v368;
            end;
        end;

        local v378;

        if v367 == 0 then
            v378 = "None";
        else
            local v379 = ItemAtlas[v367];

            if v379 then
                v378 = GrowtopiaText.Strip(v379.name);
            else
                v378 = "Item " .. v367;
            end;
        end;

        v375[1], v375[2], v375[3] = "Background: " .. v376, "Foreground: " .. v378, (v369 and "First mascot: " or "Each change: ") .. grouped(v370) .. " gems";
        local v380 = math.floor((math_clamp_ret - math_round_ret * 3) / 2) + 8;

        for i, v in ipairs(v375) do
            local small = u82.small;
            local v381;

            if i == 3 then
                v381 = Color3_new_ret;
            else
                v381 = Color3_fromRGB_ret;
            end;

            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Line" .. i;
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT;
            TextLabel4.Text = v;
            TextLabel4.TextSize = small;
            TextLabel4.TextColor3 = v381;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 3;
            TextLabel4.Parent = v372;
            InventoryChrome.Shadow(TextLabel4);
            TextLabel4.Position = UDim2.fromOffset(v374, v380 + (i - 1) * math_round_ret);
            TextLabel4.Size = UDim2.fromOffset(p365.width - v374 - 18, math_round_ret);
        end;

        local v382;

        if v367 == u366.fg then
            v382 = v368 == u366.bg;
        else
            v382 = false;
        end;

        local Attribute = u75:GetAttribute("Gems");
        local v383 = typeof(Attribute) ~= "number" and 0 or Attribute;
        local v384;

        if v367 == 0 and v368 == 0 then
            v384 = "Pick a background, a foreground, or both.";
        elseif v382 or v383 >= v370 then
            v384 = nil;
        else
            v384 = "You need " .. grouped(v370 - v383) .. " more gems.";
        end;

        buttonRow(p365, {
            {
                key = "mascot",
                action = "SetMascot",
                text = v382 and not v369 and "Saved" or "Save mascot (" .. grouped(v370) .. " gems)",
                tint = ACCENT,
                args = { v367, v368 },
                disabled = v382 or v384 ~= nil
            }
        });

        if v384 then
            para(p365, v384, Color3_fromRGB_ret2, u82.small);
        end;

        para(p365, "Background", Color3_new_ret, u82.small);
        picker(p365, "bg", backpack(u75, isBackground), v368, "You have no background blocks in your backpack.");
        para(p365, "Foreground", Color3_new_ret, u82.small);
        picker(p365, "fg", backpack(u75, function(p385: number) -- Line: 1313
            -- upvalues: ItemAtlas (ref), TileConfig (ref)
            local v386 = ItemAtlas[p385];
            local v387 = TileConfig.GetPlacementLayer(p385) ~= TileConfig.Layers.BACKGROUND;

            if v387 then
                if v386.seed == nil then
                    v387 = v386.kind ~= 19;
                else
                    v387 = false;
                end;
            end;

            return v387;
        end), v367, "You have no items to put in front.");
        para(p365, "No two guilds can share a mascot.", Color3_fromRGB_ret, u82.small);

        if not v369 then
            checkRow(p365, "opt:show", "Show mascot", u366.showMascot, function() -- Line: 1319
                -- upvalues: send (ref), u366 (copy)
                send("ShowMascot", "opt:show", { not u366.showMascot });
            end, "ShowMascot");
        end;
    end;

    local function settingsTab(p388: table, u389: table) -- Line: 1325
        -- upvalues: GuildConfig (ref), para (copy), Color3_new_ret (ref), u82 (ref), checkRow (copy), send (copy), buttonRow (copy), ACCENT (ref), u89 (copy), Color3_fromRGB_ret (ref), mascotEditor (copy), askFirst (copy)
        local options = u389.options;
        local v390 = GuildConfig.IsLeader(u389.rank);

        if p388.order > 0 then
            p388.order = p388.order + 1;
            local frame = p388.frame;
            local v391 = "Row" .. p388.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v391;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p388.order;
            Frame2.Size = UDim2.fromOffset(p388.width, 4);
        end;

        para(p388, "My options", Color3_new_ret, u82.head);
        checkRow(p388, "opt:share", "Show my world to guildmates", options.shareLocation, function() -- Line: 1329
            -- upvalues: send (ref), options (copy)
            send("SetOptions", "opt:share", { not options.shareLocation, options.notifications });
        end, "SetOptions");
        checkRow(p388, "opt:notes", "Show guild notifications", options.notifications, function() -- Line: 1332
            -- upvalues: send (ref), options (copy)
            send("SetOptions", "opt:notes", { options.shareLocation, not options.notifications });
        end, "SetOptions");

        if p388.order > 0 then
            p388.order = p388.order + 1;
            local frame = p388.frame;
            local v392 = "Row" .. p388.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v392;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p388.order;
            Frame2.Size = UDim2.fromOffset(p388.width, 4);
        end;

        para(p388, "Guild home", Color3_new_ret, u82.head);
        local home = u389.home;

        if home and home ~= "" then
            u89.home = buttonRow(p388, {
                {
                    key = "home",
                    action = "WarpHome",
                    text = "Go to guild home (" .. home .. ")",
                    tint = ACCENT
                }
            })[1];
        else
            para(p388, "Your guild has no home world yet.", Color3_fromRGB_ret);
        end;

        if v390 then
            buttonRow(p388, { {
                    key = "sethome",
                    text = "Make this world the guild home",
                    action = "SetHome"
                } });
            para(p388, "Stand in a world you own, then tap the button. Its World Lock becomes the guild\'s Guild Lock, and turns back into your lock if you clear or move the home, hand over leadership or disband.", Color3_fromRGB_ret, u82.small);

            if home and home ~= "" then
                buttonRow(p388, {
                    {
                        key = "clearhome",
                        action = "ClearHome",
                        text = "Stop using " .. home .. " as the home"
                    }
                });
            end;

            if p388.order > 0 then
                p388.order = p388.order + 1;
                local frame = p388.frame;
                local v393 = "Row" .. p388.order;
                local Frame2 = Instance.new("Frame");
                Frame2.Name = v393;
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.Parent = frame;
                Frame2.LayoutOrder = p388.order;
                Frame2.Size = UDim2.fromOffset(p388.width, 4);
            end;

            para(p388, "Who can build in the guild home", Color3_new_ret, u82.head);

            for i = GuildConfig.LEADER, GuildConfig.MEMBER, -1 do
                checkRow(p388, "lock:" .. i, GuildConfig.LockAccessName(i), u389.lockAccess == i, function() -- Line: 1356
                    -- upvalues: u389 (copy), i (copy), send (ref)
                    if u389.lockAccess ~= i then
                        send("SetLockAccess", "lock:" .. i, { i });
                    end;
                end, "SetLockAccess");
                local _ = i;
            end;

            para(p388, "Members build there only while you own that world. Small locks inside keep their own access lists.", Color3_fromRGB_ret, u82.small);

            if p388.order > 0 then
                p388.order = p388.order + 1;
                local frame = p388.frame;
                local v394 = "Row" .. p388.order;
                local Frame2 = Instance.new("Frame");
                Frame2.Name = v394;
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.Parent = frame;
                Frame2.LayoutOrder = p388.order;
                Frame2.Size = UDim2.fromOffset(p388.width, 4);
            end;

            para(p388, "Mascot", Color3_new_ret, u82.head);

            if u389.level >= GuildConfig.MASCOT_LEVEL then
                mascotEditor(p388, u389);
            else
                para(p388, "Mascots unlock at guild level " .. GuildConfig.MASCOT_LEVEL .. ".", Color3_fromRGB_ret);
            end;
        elseif home and home ~= "" then
            para(p388, "Who can build there: " .. GuildConfig.LockAccessName(u389.lockAccess) .. ".", Color3_fromRGB_ret, u82.small);
        end;

        if p388.order > 0 then
            p388.order = p388.order + 1;
            local frame = p388.frame;
            local v395 = "Row" .. p388.order;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = v395;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = frame;
            Frame2.LayoutOrder = p388.order;
            Frame2.Size = UDim2.fromOffset(p388.width, 4);
        end;

        para(p388, "Membership", Color3_new_ret, u82.head);

        if not v390 then
            askFirst(p388, "leave", "Leave Guild", "Leave " .. u389.name .. "? You\'ll need a new invitation to join again.", "Leave", "Leave");

            return;
        end;

        if #u389.members <= 1 then
            askFirst(p388, "disband", "Disband guild", "Disband " .. u389.name .. "? The guild and its level are gone for good." .. ((not home or home == "") and "" or " The Guild Lock in " .. home .. " turns back into your lock."), "Disband", "Disband");

            return;
        end;

        para(p388, "To leave, make another member the Leader first (tap them under Members). A guild can be disbanded once its Leader is the only member.", Color3_fromRGB_ret, u82.small);
    end;

    local function guildPage(p396: table, p397: table) -- Line: 1386
        -- upvalues: u83 (copy), memberSheet (copy), header (copy), meter (copy), tabs (copy), notebookTab (copy), settingsTab (copy), membersTab (copy)
        local view = u83.view;
        local v398;

        if view then
            v398 = view.now + (os.clock() - u83.received);
        else
            v398 = os.time();
        end;

        local v399;

        if u83.sheet then
            local sheet = u83.sheet;
            v399 = nil;

            for _, v in ipairs(p397.members) do
                if v.id == sheet then
                    v399 = v;
                    break;
                end;
            end;
        else
            v399 = nil;
        end;

        if v399 then
            return memberSheet(p396, p397, v399, v398);
        end;

        header(p396, p397);
        meter(p396, p397);
        tabs(p396);

        if u83.tab == "notebook" then
            notebookTab(p396, p397, v398);

            return;
        end;

        if u83.tab == "settings" then
            settingsTab(p396, p397);

            return;
        end;

        membersTab(p396, p397, v398);
    end;

    u103 = function() -- Line: 1404
        -- upvalues: u83 (copy), UserInputService (ref), ScreenGui (copy), measure (copy), GuiService (ref), ScrollingFrame (copy), u87 (copy), u91 (copy), u88 (copy), u89 (copy), UIListLayout (copy), UIPadding (copy), u82 (ref), loadingPage (copy), joinPage (copy), guildPage (copy), u77 (copy), u90 (copy), GameConsole (ref)
        if not u83.open or u83.closing then
            return;
        end;

        local FocusedTextBox = UserInputService:GetFocusedTextBox();

        if FocusedTextBox and FocusedTextBox:IsDescendantOf(ScreenGui) then
            u83.dirty = true;

            return;
        end;

        u83.dirty = false;
        measure();
        local view = u83.view;
        local v400;

        if view then
            v400 = view.guild;
        else
            v400 = nil;
        end;

        if u83.sheet then
            if v400 then
                local sheet = u83.sheet;
                local v401 = nil;

                for _, v in ipairs(v400.members) do
                    if v.id == sheet then
                        v401 = v;
                        break;
                    end;
                end;

                if not v401 then
                    u83.sheet = nil;
                    u83.confirm = nil;
                end;
            else
                u83.sheet = nil;
                u83.confirm = nil;
            end;
        end;

        local SelectedObject = GuiService.SelectedObject;
        local v402;

        if SelectedObject == nil then
            v402 = false;
        else
            v402 = SelectedObject:IsDescendantOf(ScrollingFrame);
        end;

        local v403;

        if SelectedObject and v402 then
            v403 = u83.focus or SelectedObject:GetAttribute("Key");
        else
            v403 = nil;
        end;

        u83.focus = nil;

        if u83.page ~= "" then
            u87[u83.page] = u83.restore or ScrollingFrame.CanvasPosition;
        end;

        for i, v in pairs(u91) do
            u87["strip:" .. i] = v.CanvasPosition;
        end;

        table.clear(u91);
        table.clear(u88);
        table.clear(u89);
        u83.primary = nil;
        u83.firstControl = nil;

        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child ~= UIListLayout and child ~= UIPadding then
                child:Destroy();
            end;
        end;

        local v404 = not view and "loading" or (not v400 and "join" or (u83.sheet and "sheet" or u83.tab));
        u83.page = v404;
        local v405 = {
            order = 0,
            frame = ScrollingFrame,
            width = u82.content
        };

        if view then
            if v400 then
                guildPage(v405, v400);
            else
                joinPage(v405, view);
            end;
        else
            loadingPage(v405);
        end;

        local u406 = u87[v404] or Vector2.zero;
        u83.restore = u406;
        task.defer(function() -- Line: 1447
            -- upvalues: u83 (ref), ScrollingFrame (ref), u406 (copy), u91 (ref), u87 (ref)
            u83.restore = nil;
            ScrollingFrame.CanvasPosition = u406;

            for i, v in pairs(u91) do
                v.CanvasPosition = u87["strip:" .. i] or Vector2.zero;
            end;
        end);

        if v402 then
            local v407;

            if typeof(v403) == "string" then
                v407 = u88[v403];
            else
                v407 = nil;
            end;

            GuiService.SelectedObject = v407 or (u83.firstControl or u77);
        end;

        for _, v in ipairs(u90) do
            local v408 = u89[v];

            if v408 then
                GameConsole.Pop(v408, 1.25);
            end;
        end;

        table.clear(u90);
    end;

    local function openPanel() -- Line: 1464
        -- upvalues: u83 (copy), ScreenGui (copy), Frame (copy), u74 (copy), TextLabel2 (copy), measure (copy), GameAudio (ref), requestState (copy), u103 (ref), DialogMotion (ref), u76 (copy), UserInputService (ref), GuiService (ref), u77 (copy)
        if u83.open and not u83.closing then
            return;
        end;

        u83.open = true;
        u83.closing = false;
        ScreenGui.Enabled = true;
        Frame.Visible = true;

        if u74:GetAttribute("DialogOpen") ~= true then
            u83.ownsDialog = true;
            u74:SetAttribute("DialogOpen", true);
        end;

        u83.sheet = nil;
        u83.confirm = nil;

        if u83.status ~= "" then
            u83.status = "";
            TextLabel2.Text = "";

            if u83.open then
                measure();
            end;
        end;

        GameAudio.Play("DialogOpen");
        requestState();
        u103();
        DialogMotion.Open(u76, {
            shadeAlpha = 0.5,
            shade = Frame
        });

        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            GuiService.SelectedObject = u83.primary or (u83.firstControl or u77);
        end;
    end;

    local function closePanel() -- Line: 1487
        -- upvalues: u83 (copy), UserInputService (ref), ScreenGui (copy), GameAudio (ref), GuiService (ref), u74 (copy), DialogMotion (ref), u76 (copy), Frame (copy)
        if not u83.open or u83.closing then
            return;
        end;

        u83.closing = true;
        local FocusedTextBox = UserInputService:GetFocusedTextBox();

        if FocusedTextBox and FocusedTextBox:IsDescendantOf(ScreenGui) then
            FocusedTextBox:ReleaseFocus();
        end;

        GameAudio.Play("DialogClose");
        DialogMotion.Close(u76, {
            shade = Frame
        }, function() -- Line: 1493, Name: done
            -- upvalues: u83 (ref), ScreenGui (ref), GuiService (ref), u74 (ref)
            if not u83.closing then
                return;
            end;

            u83.closing = false;
            u83.open = false;
            ScreenGui.Enabled = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            if u83.ownsDialog then
                u83.ownsDialog = false;
                u74:SetAttribute("DialogOpen", nil);
            end;
        end);
    end;

    local function back() -- Line: 1510
        -- upvalues: u83 (copy), u103 (ref), closePanel (copy)
        if u83.confirm then
            u83.confirm = nil;

            if u83.queued then
                return;
            end;

            u83.queued = true;
            task.defer(function() -- Line: 541
                -- upvalues: u83 (ref), u103 (ref)
                u83.queued = false;
                u103();
            end);

            return;
        end;

        if not u83.sheet then
            closePanel();

            return;
        end;

        u83.focus = "member:" .. u83.sheet;
        u83.sheet = nil;

        if u83.queued then
            return;
        end;

        u83.queued = true;
        task.defer(function() -- Line: 541
            -- upvalues: u83 (ref), u103 (ref)
            u83.queued = false;
            u103();
        end);
    end;

    local function receive(p409) -- Line: 1524
        -- upvalues: normalize (ref), changes (ref), u83 (copy), u90 (copy), u85 (copy), u86 (copy), u103 (ref)
        local v410 = normalize(p409);

        if not v410 then
            return;
        end;

        for _, v in ipairs((changes(u83.view, v410))) do
            table.insert(u90, v);
        end;

        local v411;

        if u83.view then
            v411 = u83.view.guild;
        else
            v411 = nil;
        end;

        local guild = v410.guild;

        if not (guild and (v411 and v411.id == guild.id)) then
            u83.tab = "members";
            u83.sheet = nil;
            u83.confirm = nil;
            u85.notebook = nil;
            u85.statement = nil;
            table.clear(u86);
        end;

        u83.view = v410;
        u83.received = os.clock();
        u83.failed = false;

        if u83.open then
            if u83.queued then
                return;
            end;

            u83.queued = true;
            task.defer(function() -- Line: 541
                -- upvalues: u83 (ref), u103 (ref)
                u83.queued = false;
                u103();
            end);
        end;
    end;

    local function answer(p412, p413, p414) -- Line: 1544
        -- upvalues: u84 (copy), u83 (copy), TextLabel2 (copy), measure (copy), u85 (copy), u86 (copy), closePanel (copy), u103 (ref)
        if typeof(p412) ~= "string" then
            return;
        end;

        u84[p412] = nil;

        if p413 == true then
            if u83.status ~= "" then
                u83.status = "";
                TextLabel2.Text = "";

                if u83.open then
                    measure();
                end;
            end;

            if p412 == "Kick" or (p412 == "Transfer" or (p412 == "Leave" or p412 == "Disband")) then
                u83.confirm = nil;
            end;

            if p412 == "Kick" then
                u83.sheet = nil;
            elseif p412 == "SetNotebook" or p412 == "SetStatement" then
                u85[p412 == "SetNotebook" and "notebook" or "statement"] = nil;
            elseif p412 == "Invite" then
                u85.invite = nil;
            elseif p412 == "Create" then
                u85.name = nil;
                u85.found = nil;
            elseif p412 == "SetMascot" then
                table.clear(u86);
            elseif p412 == "WarpTo" or p412 == "WarpHome" then
                closePanel();

                return;
            end;
        else
            local v415 = (typeof(p414) ~= "string" or p414 == "") and "That didn\'t work. Try again." or p414;

            if u83.status ~= v415 then
                u83.status = v415;
                TextLabel2.Text = v415;

                if u83.open then
                    measure();
                end;
            end;
        end;

        if u83.open then
            if u83.queued then
                return;
            end;

            u83.queued = true;
            task.defer(function() -- Line: 541
                -- upvalues: u83 (ref), u103 (ref)
                u83.queued = false;
                u103();
            end);
        end;
    end;

    local function showToast(p416, p417) -- Line: 1571
        -- upvalues: u83 (copy), ScreenGui2 (copy), u79 (copy), u80 (ref), TextLabel3 (copy), u81 (copy), CanvasGroup (copy), GameAudio (ref), GuiService (ref), TweenService (ref), TweenInfo_new_ret (ref), TweenInfo_new_ret2 (ref)
        if typeof(p416) ~= "number" then
            return;
        end;

        local v418 = u83;
        v418.toastTicket = v418.toastTicket + 1;
        local toastTicket = u83.toastTicket;
        local math_clamp_ret = math.clamp(ScreenGui2.AbsoluteSize.X - 32, 220, 420);
        local math_round_ret = math.round(math_clamp_ret / 4);
        local math_round_ret2 = math.round(math_clamp_ret / 22);
        local math_clamp_ret2 = math.clamp(math_round_ret2, 14, 20);
        local math_round_ret3 = math.round(math_clamp_ret2 * 1.5);
        local v419;

        if u79 then
            u80.Size = UDim2.fromOffset(math_clamp_ret, math_round_ret);
            u80.Position = UDim2.new();
            v419 = math.round(math_round_ret * 0.74);
        else
            local math_round_ret4 = math.round(math_clamp_ret * 0.7);
            u80.Size = UDim2.fromOffset(math_round_ret4, (math.round(math_clamp_ret2 * 2.6)));
            u80.Position = UDim2.fromOffset(math.round((math_clamp_ret - math_round_ret4) / 2), 0);
            v419 = math.round(math_clamp_ret2 * 2.6) + 4;
        end;

        TextLabel3.Text = (typeof(p417) ~= "string" and "Your guild" or p417) .. " reached level " .. p416;
        TextLabel3.TextSize = math_clamp_ret2;
        local math_round_ret4 = math.round(math_clamp_ret * 0.82);
        local v420 = math_round_ret3 + 18;
        u81.Position = UDim2.fromOffset(math.round((math_clamp_ret - math_round_ret4) / 2), v419);
        u81.Size = UDim2.fromOffset(math_round_ret4, v420);
        CanvasGroup.Size = UDim2.fromOffset(math_clamp_ret, v419 + v420 + 2);
        local UDim2_new_ret = UDim2.new(0.5, 0, 0.16, 0);
        local UDim2_new_ret2 = UDim2.new(0.5, 0, 0.16, -24);
        CanvasGroup.Visible = true;
        GameAudio.Play("Achievement");

        if GuiService.ReducedMotionEnabled then
            CanvasGroup.Position = UDim2_new_ret;
            CanvasGroup.GroupTransparency = 0;
        else
            CanvasGroup.Position = UDim2_new_ret2;
            CanvasGroup.GroupTransparency = 1;
            TweenService:Create(CanvasGroup, TweenInfo_new_ret, {
                GroupTransparency = 0,
                Position = UDim2_new_ret
            }):Play();
        end;

        task.delay(3.5, function() -- Line: 1611
            -- upvalues: u83 (ref), toastTicket (copy), GuiService (ref), CanvasGroup (ref), TweenService (ref), TweenInfo_new_ret2 (ref), UDim2_new_ret2 (copy)
            if u83.toastTicket ~= toastTicket then
                return;
            end;

            if GuiService.ReducedMotionEnabled then
                CanvasGroup.Visible = false;

                return;
            end;

            local v421 = TweenService:Create(CanvasGroup, TweenInfo_new_ret2, {
                GroupTransparency = 1,
                Position = UDim2_new_ret2
            });
            v421.Completed:Once(function() -- Line: 1618
                -- upvalues: u83 (ref), toastTicket (ref), CanvasGroup (ref)
                if u83.toastTicket == toastTicket then
                    CanvasGroup.Visible = false;
                end;
            end);
            v421:Play();
        end);
    end;

    u77.Activated:Connect(closePanel);
    Frame.InputBegan:Connect(function(p422) -- Line: 1626
        -- upvalues: u76 (copy), closePanel (copy)
        local UserInputType = p422.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p422.Position.X, p422.Position.Y);
        local AbsolutePosition = u76.AbsolutePosition;
        local AbsoluteSize = u76.AbsoluteSize;

        if Vector2_new_ret.X < AbsolutePosition.X or (Vector2_new_ret.Y < AbsolutePosition.Y or (Vector2_new_ret.X > AbsolutePosition.X + AbsoluteSize.X or Vector2_new_ret.Y > AbsolutePosition.Y + AbsoluteSize.Y)) then
            closePanel();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p423) -- Line: 1633
        -- upvalues: u83 (copy), UserInputService (ref), ScreenGui (copy), u103 (ref), closePanel (copy)
        if not u83.open or os.clock() < u83.typingUntil then
            return;
        end;

        if p423.KeyCode ~= Enum.KeyCode.Escape and p423.KeyCode ~= Enum.KeyCode.ButtonB then
            return;
        end;

        local FocusedTextBox = UserInputService:GetFocusedTextBox();

        if FocusedTextBox and FocusedTextBox:IsDescendantOf(ScreenGui) then
            return;
        end;

        if u83.confirm then
            u83.confirm = nil;

            if u83.queued then
                return;
            end;

            u83.queued = true;
            task.defer(function() -- Line: 541
                -- upvalues: u83 (ref), u103 (ref)
                u83.queued = false;
                u103();
            end);

            return;
        end;

        if not u83.sheet then
            closePanel();

            return;
        end;

        u83.focus = "member:" .. u83.sheet;
        u83.sheet = nil;

        if u83.queued then
            return;
        end;

        u83.queued = true;
        task.defer(function() -- Line: 541
            -- upvalues: u83 (ref), u103 (ref)
            u83.queued = false;
            u103();
        end);
    end);
    u75.AttributeChanged:Connect(function(p424: string) -- Line: 1640
        -- upvalues: u83 (copy), u103 (ref)
        if not u83.open then
            return;
        end;

        if p424 == "Level" or (p424 == "Gems" or u83.page == "settings" and p424:sub(1, 10) == "Inventory_") then
            if u83.queued then
                return;
            end;

            u83.queued = true;
            task.defer(function() -- Line: 541
                -- upvalues: u83 (ref), u103 (ref)
                u83.queued = false;
                u103();
            end);
        end;
    end);
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1646
        -- upvalues: u83 (copy), DialogMotion (ref), u76 (copy), schedule (copy), u103 (ref)
        if u83.open and not (u83.closing or DialogMotion.DeferLayout(u76, schedule)) then
            if u83.queued then
                return;
            end;

            u83.queued = true;
            task.defer(function() -- Line: 541
                -- upvalues: u83 (ref), u103 (ref)
                u83.queued = false;
                u103();
            end);
        end;
    end);
    task.spawn(function() -- Line: 1652
        -- upvalues: ReplicatedStorage (ref), u92 (ref), receive (copy), answer (copy), openPanel (copy), showToast (copy), u83 (copy), requestState (copy)
        local GuildAction = ReplicatedStorage:WaitForChild("Events"):WaitForChild("GuildAction", 60);

        if not (GuildAction and GuildAction:IsA("RemoteEvent")) then
            return;
        end;

        u92 = GuildAction;
        GuildAction.OnClientEvent:Connect(function(p425, p426, p427, p428) -- Line: 1656
            -- upvalues: receive (ref), answer (ref), openPanel (ref), showToast (ref)
            if p425 == "State" then
                receive(p426);

                return;
            end;

            if p425 == "Result" then
                answer(p426, p427, p428);

                return;
            end;

            if p425 == "Open" then
                openPanel();

                return;
            end;

            if p425 == "LevelUp" then
                showToast(p426, p427);
            end;
        end);

        if u83.open then
            requestState();
        end;
    end);

    return {
        Open = openPanel,
        Close = closePanel,

        IsOpen = function() -- Line: 1673, Name: IsOpen
            -- upvalues: u83 (copy)
            return u83.open;
        end
    };
end;

return v1;