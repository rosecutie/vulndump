-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local LevelRewardsPanel = require(script_Parent.LevelRewardsPanel);
local SurgeonTrackPanel = require(script_Parent.SurgeonTrackPanel);
local FisherTrackPanel = require(script_Parent.FisherTrackPanel);
local ChefTrackPanel = require(script_Parent.ChefTrackPanel);
local GhostTrackPanel = require(script_Parent.GhostTrackPanel);
local CarnivalTrackPanel = require(script_Parent.CarnivalTrackPanel);
local QuestBoardPages = require(script_Parent.QuestBoardPages);
local StoryQuestPage = require(script_Parent.StoryQuestPage);
local TownOrdersPage = require(script_Parent.TownOrdersPage);
local TrialsPages = require(script_Parent.TrialsPages);
local GlowMeter = require(script_Parent.GlowMeter);
local DailySparksPage = require(script_Parent.DailySparksPage);
local u1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret3 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret4 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret5 = Color3.fromRGB(38, 86, 110);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Primary = InventoryChrome.ButtonColors.Primary;
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret6 = Color3.fromRGB(19, 38, 12);
local Color3_fromRGB_ret7 = Color3.fromRGB(8, 30, 44);
local Color3_fromRGB_ret8 = Color3.fromRGB(14, 48, 66);
local u2 = {
    {
        key = "daily",
        label = "Daily",
        title = "Daily Sparks",
        showGlow = true,
        icon = 1066,
        entries = { {
                key = "daily",
                label = "Daily Sparks",
                note = "Today\'s training",
                icon = 1066
            } }
    },
    {
        key = "trials",
        label = "Trials",
        title = "Trials",
        showGlow = true,
        icon = 3552,
        entries = { {
                key = "treats",
                label = "Pet Guides",
                note = "EXP Books",
                icon = 17010
            }, {
                key = "ascension",
                label = "Ascension",
                note = "Ascension Cores",
                icon = 17012
            }, {
                key = "seeds",
                label = "Trace Tomes",
                note = "Trace materials",
                icon = 17018
            }, {
                key = "dens",
                label = "Relic Dens",
                note = "Artifacts & Crystals",
                icon = 17014
            }, {
                key = "warden",
                label = "Warden",
                note = "Weekly boss",
                icon = 17016
            } }
    },
    {
        key = "quests",
        label = "Quests",
        title = "Quests",
        showGlow = false,
        icon = 1486,
        entries = { {
                key = "story",
                label = "Story",
                note = "Pip\'s Kitchen",
                icon = 4618
            }, {
                key = "goals",
                label = "Goals",
                note = "Daily & Life Goals",
                icon = 1486
            }, {
                key = "roles",
                label = "Role Quests",
                note = "6 Professions",
                icon = 98
            }, {
                key = "orders",
                label = "Town Orders",
                note = "4 Daily Contracts",
                icon = 658
            } }
    },
    {
        key = "rewards",
        label = "Rewards",
        title = "Rewards",
        showGlow = false,
        icon = 1390,
        entries = { {
                key = "level",
                label = "Level Up",
                note = "Every level",
                icon = 1390
            }, {
                key = "surgeon",
                label = "Surgeon",
                note = "Surgeon track",
                icon = 1260
            }, {
                key = "fishing",
                label = "Fishing",
                note = "Fishing & Skills",
                icon = 2912
            }, {
                key = "ghost",
                label = "Ghost Hunting",
                note = "Ghost Hunter & Traces",
                icon = 3716
            }, {
                key = "chef",
                label = "Cooking",
                note = "Chef track",
                icon = 4502
            }, {
                key = "carnival",
                label = "Carnival",
                note = "Prize Track",
                icon = 1898
            } }
    }
};

local function blank(p3: userdata, p4: string) -- Line: 124
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p3;

    return Frame;
end;

local function label(p5: userdata, p6: string, p7: string, p8, p9: number, p10: any, p11: boolean?) -- Line: 133
    -- upvalues: FONT_MEDIUM (copy), FONT_SEMI (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p6;
    TextLabel.BackgroundTransparency = 1;
    local v12;

    if p10 == true then
        v12 = FONT_MEDIUM;
    elseif p10 == "semi" then
        v12 = FONT_SEMI;
    else
        v12 = FONT;
    end;

    TextLabel.FontFace = v12;
    TextLabel.Text = p7;
    TextLabel.TextColor3 = p8;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = p9;
    TextLabel.Parent = p5;

    if p11 == nil then
        if p10 == true then
            p11 = false;
        else
            p11 = p10 ~= "semi";
        end;
    end;

    if p11 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function itemIcon(p13: userdata, p14: number, p15: number) -- Line: 149
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p13;
    Frame.ZIndex = p15;
    local v16 = ItemAtlas[p14];

    if v16 then
        ItemIcon.Draw(Frame, v16, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = p15;
        end;
    end;

    return Frame;
end;

local function countChip(p17: userdata, p18: number) -- Line: 160
    -- upvalues: AssetImages (copy), ACCENT (copy), FONT_SEMI (copy), Color3_fromRGB_ret6 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Waiting";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = ACCENT;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Visible = false;
    ImageLabel.ZIndex = p18;
    ImageLabel.Parent = p17;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Count";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI;
    TextLabel.TextColor3 = Color3_fromRGB_ret6;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Position = UDim2.fromOffset(-1, -2);
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.ZIndex = p18 + 1;
    TextLabel.Parent = ImageLabel;

    return ImageLabel, TextLabel;
end;

local function cross(p19: userdata) -- Line: 186
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p19;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.44, 0, 0, 3);
        Frame.Rotation = v;
        Frame.ZIndex = 6;
    end;
end;

local u20 = nil;

function u1.Get(u21: userdata, u22: userdata) -- Line: 201
    -- upvalues: u20 (ref), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), AssetImages (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), GameConsole (copy), Color3_fromRGB_ret4 (copy), cross (copy), FONT_SEMI (copy), Color3_fromRGB_ret3 (copy), ACCENT (copy), Color3_fromRGB_ret2 (copy), u2 (copy), Color3_fromRGB_ret5 (copy), itemIcon (copy), countChip (copy), GameAudio (copy), Secondary (copy), Primary (copy), DialogMotion (copy), UserInputService (copy), GuiService (copy), script_Parent (copy), LevelRewardsPanel (copy), SurgeonTrackPanel (copy), FisherTrackPanel (copy), GhostTrackPanel (copy), ChefTrackPanel (copy), CarnivalTrackPanel (copy), DailySparksPage (copy), TrialsPages (copy), QuestBoardPages (copy), StoryQuestPage (copy), TownOrdersPage (copy), GlowMeter (copy), ReplicatedStorage (copy)
    if u20 then
        return u20;
    end;

    local v23 = {};
    u20 = v23;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "Lantern";
    ScreenGui.DisplayOrder = 20;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui:SetAttribute("TransientModal", true);
    ScreenGui.Parent = u21;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    Frame.BackgroundTransparency = 0.24;
    Frame.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Root";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.AnchorPoint = Vector2.new(0, 0);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "OuterHeader";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame2;
    Frame3.BackgroundTransparency = 0.18;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame3.ZIndex = 4;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 6);
    UICorner.Parent = Frame3;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Mark";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("lantern_icon.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 5;
    ImageLabel.Parent = Frame3;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Eyebrow";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_MEDIUM;
    TextLabel.Text = "Firefly Guide";
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = 5;
    TextLabel.Parent = Frame3;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "ActiveTitle";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = "Rewards";
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.ZIndex = 5;
    TextLabel2.Parent = Frame3;
    InventoryChrome.Shadow(TextLabel2);
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    local u24 = GameConsole.PixelButton(Frame3, "Close", Color3_fromRGB_ret4);
    u24.AnchorPoint = Vector2.new(0.5, 0.5);
    u24.Selectable = true;
    u24.ZIndex = 5;
    cross(u24);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "GlowGroup";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = Frame3;
    Frame4.ZIndex = 5;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Glow";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = Frame4;
    Frame5.ZIndex = 5;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Word";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_SEMI;
    TextLabel3.Text = "Glow";
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.ZIndex = 6;
    TextLabel3.Parent = Frame5;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Count";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT_SEMI;
    TextLabel4.Text = "";
    TextLabel4.TextColor3 = Color3_new_ret;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.ZIndex = 6;
    TextLabel4.Parent = Frame5;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Well";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = Frame5;
    Frame6.BackgroundTransparency = 0;
    Frame6.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame6.ZIndex = 6;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Fill";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.Parent = Frame6;
    Frame7.BackgroundTransparency = 0;
    Frame7.BackgroundColor3 = ACCENT;
    Frame7.ZIndex = 7;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Next";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT_MEDIUM;
    TextLabel5.Text = "";
    TextLabel5.TextColor3 = Color3_fromRGB_ret;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.ZIndex = 6;
    TextLabel5.Parent = Frame5;
    local u25, u26 = GameConsole.PixelButton(Frame4, "Jar", Color3_fromRGB_ret4);
    u25.Selectable = true;
    u25.ZIndex = 5;
    u26.FontFace = FONT_SEMI;
    u26.ZIndex = 7;
    local u27 = GameConsole.Box("ImageLabel", Frame2, "Panel", Color3_fromRGB_ret2, 0);
    u27.Active = true;
    u27.ZIndex = 2;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "TabStrip";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.Parent = u27;
    Frame8.ZIndex = 3;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "TabDivider";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.Parent = u27;
    Frame9.BackgroundTransparency = 0.65;
    Frame9.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame9.ZIndex = 3;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "EntryRail";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 4;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(140, 194, 216);
    ScrollingFrame.ClipsDescendants = true;
    ScrollingFrame.ZIndex = 3;
    ScrollingFrame.Parent = u27;
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "SubOverlay";
    Frame10.BackgroundTransparency = 1;
    Frame10.BorderSizePixel = 0;
    Frame10.Parent = Frame2;
    Frame10.BackgroundTransparency = 1;
    Frame10.Active = true;
    Frame10.Visible = false;
    Frame10.ZIndex = 20;
    local u28 = {};
    local u29 = nil;
    local u30 = {};
    local u31 = {};
    local u32 = nil;
    local u33 = {};
    local u34 = {};
    local u35 = "rewards";
    local u36 = {
        width = 760,
        height = 340,
        text = 15,
        head = 18,
        button = 44,
        narrow = false
    };
    local u37 = false;
    local u38 = {
        daily = "daily",
        trials = "treats",
        quests = "story",
        rewards = "level"
    };
    local u39 = nil;
    local u40 = nil;
    local u41 = {};
    local u42 = false;
    local u43 = false;
    local u44 = false;
    local u45 = false;
    local u46 = false;

    for i, v in ipairs(u2) do
        u33[v.key] = v;
        local v47, v48 = GameConsole.PixelButton(Frame8, "Tab_" .. v.key, Color3_fromRGB_ret5);
        v47.Selectable = true;
        v47.LayoutOrder = i;
        v47.ZIndex = 4;
        v48.FontFace = FONT_SEMI;
        v48.Text = v.label;
        v48.ZIndex = 5;
        local v49 = itemIcon(v47, v.icon, 5);
        local Frame11 = Instance.new("Frame");
        Frame11.Name = "ActiveBar";
        Frame11.BackgroundTransparency = 1;
        Frame11.BorderSizePixel = 0;
        Frame11.Parent = v47;
        Frame11.BackgroundTransparency = 0;
        Frame11.BackgroundColor3 = ACCENT;
        Frame11.Visible = false;
        Frame11.ZIndex = 6;
        local v50, v51 = countChip(v47, 7);
        u31[v.key] = {
            shown = 0,
            button = v47,
            caption = v48,
            icon = v49,
            bar = Frame11,
            chip = v50,
            count = v51
        };
        v47.Activated:Connect(function() -- Line: 349
            -- upvalues: GameAudio (ref), u32 (ref), v (copy)
            GameAudio.Play("TabSwitch");
            u32(v.key);
        end);
        local v52 = v;

        for _, v2 in ipairs(v.entries) do
            u34[v2.key] = v52.key;
            local v53 = GameConsole.Box("ImageButton", ScrollingFrame, "Entry_" .. v2.key, Secondary, 0);
            v53.Selectable = true;
            v53.ZIndex = 3;
            local ChatFill = v53:FindFirstChild("ChatFill");

            if ChatFill then
                ChatFill.ZIndex = 3;
            end;

            GameConsole.Pressable(v53);
            local Frame12 = Instance.new("Frame");
            Frame12.Name = "Accent";
            Frame12.BackgroundTransparency = 1;
            Frame12.BorderSizePixel = 0;
            Frame12.Parent = v53;
            Frame12.BackgroundTransparency = 0;
            Frame12.BackgroundColor3 = ACCENT;
            Frame12.Visible = false;
            Frame12.ZIndex = 5;
            local v54 = itemIcon(v53, v2.icon, 5);
            local label2 = v2.label;
            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "Name";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT_SEMI;
            TextLabel6.Text = label2;
            TextLabel6.TextColor3 = Color3_new_ret;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.ZIndex = 5;
            TextLabel6.Parent = v53;
            TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
            local note = v2.note;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Note";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_MEDIUM;
            TextLabel7.Text = note;
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.ZIndex = 5;
            TextLabel7.Parent = v53;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            local v55, v56 = countChip(v53, 7);
            u28[v2.key] = {
                shown = 0,
                button = v53,
                fill = ChatFill,
                accent = Frame12,
                name = TextLabel6,
                note = TextLabel7,
                icon = v54,
                chip = v55,
                count = v56
            };
            v53.Activated:Connect(function() -- Line: 375
                -- upvalues: GameAudio (ref), u29 (ref), v2 (copy)
                GameAudio.Play("TabSwitch");
                u29(v2.key);
            end);
            local v57 = "Page_" .. v2.key;
            local Frame13 = Instance.new("Frame");
            Frame13.Name = v57;
            Frame13.BackgroundTransparency = 1;
            Frame13.BorderSizePixel = 0;
            Frame13.Parent = u27;
            Frame13.ClipsDescendants = true;
            Frame13.ZIndex = 3;
            Frame13.Visible = false;
            u30[v2.key] = Frame13;
        end;
    end;

    local function waitingOn(p58: string) -- Line: 388
        -- upvalues: u41 (copy)
        local v59 = u41[p58];

        return not v59 and 0 or v59.Waiting();
    end;

    local function paintChip(p60: userdata, p61: userdata, p62: number, p63: number) -- Line: 393
        -- upvalues: u42 (ref), GameConsole (ref)
        p60.Visible = p62 > 0;
        p61.Text = p62 > 9 and "9+" or tostring(p62);

        if p63 < p62 and u42 then
            GameConsole.Pop(p60, 1.45);
        end;
    end;

    local function paint() -- Line: 399
        -- upvalues: u33 (copy), u35 (ref), TextLabel2 (copy), Frame4 (copy), u31 (copy), InventoryChrome (ref), u41 (copy), u42 (ref), GameConsole (ref), u38 (copy), ScrollingFrame (copy), u28 (copy), u34 (copy), Primary (ref), Secondary (ref), Color3_new_ret (ref), u30 (copy)
        local v64 = u33[u35];
        TextLabel2.Text = v64.title;
        Frame4.Visible = v64.showGlow;

        for i, v in pairs(u31) do
            local v65 = i == u35;
            local v66;

            if v65 then
                v66 = InventoryChrome.ButtonColors.Primary;
            else
                v66 = InventoryChrome.ButtonColors.Secondary;
            end;

            v.button.ImageColor3 = v66;
            v.bar.Visible = v65;
            local v67 = v;
            local v68 = 0;

            for _, v2 in ipairs(u33[i].entries) do
                local v69 = u41[v2.key];
                v68 = v68 + (not v69 and 0 or v69.Waiting());
            end;

            local chip = v67.chip;
            local count = v67.count;
            local shown = v67.shown;
            chip.Visible = v68 > 0;
            count.Text = v68 > 9 and "9+" or tostring(v68);

            if shown < v68 and u42 then
                GameConsole.Pop(chip, 1.45);
            end;

            v67.shown = v68;
        end;

        local v70 = u38[u35];
        local v71 = #v64.entries > 1;
        ScrollingFrame.Visible = v71;

        for i, v in pairs(u28) do
            v.button.Visible = u34[i] == u35 and v71;
            local v72 = i == v70;

            if v.fill then
                local v73;

                if v72 then
                    v73 = Primary;
                else
                    v73 = Secondary;
                end;

                v.fill.BackgroundColor3 = v73;
            end;

            v.accent.Visible = v72;
            v.name.TextColor3 = Color3_new_ret;
            local v74 = u41[i];
            local v75 = not v74 and 0 or v74.Waiting();
            local chip = v.chip;
            local count = v.count;
            local shown = v.shown;
            chip.Visible = v75 > 0;
            count.Text = v75 > 9 and "9+" or tostring(v75);

            if shown < v75 and u42 then
                GameConsole.Pop(chip, 1.45);
            end;

            v.shown = v75;
        end;

        for i, v in pairs(u30) do
            v.Visible = i == v70;
        end;
    end;

    local function measure() -- Line: 429
        -- upvalues: DialogMotion (ref), Frame2 (copy), measure (copy), Frame10 (copy), ScreenGui (copy), Frame3 (copy), ImageLabel (copy), u24 (copy), u33 (copy), u35 (ref), Frame4 (copy), u25 (copy), u26 (copy), Frame5 (copy), TextLabel3 (copy), TextLabel4 (copy), Frame6 (copy), TextLabel5 (copy), TextLabel (copy), TextLabel2 (copy), u27 (copy), Frame8 (copy), Frame9 (copy), u2 (ref), u31 (copy), ScrollingFrame (copy), u28 (copy), u30 (copy), u41 (copy), u34 (copy), u36 (ref), u46 (ref), u39 (ref)
        if DialogMotion.DeferLayout(Frame2, measure) or DialogMotion.DeferLayout(Frame10, measure) then
            return;
        end;

        local v76, v77 = DialogMotion.Viewport(ScreenGui);
        local math_max_ret = math.max(200, v76.Y - v77);
        local v78 = v76.X < 540;
        local v79 = math_max_ret < 480 and true or v76.X < 740;
        local v80 = v79 and 4 or 18;
        local v81 = v79 and 4 or 14;
        local v82 = v79 and 2 or 10;
        local v83;

        if v79 then
            v83 = v76.X - v80 * 2;
        else
            v83 = math.min(v76.X - v80 * 2, 1180);
        end;

        local v84;

        if v79 then
            v84 = math_max_ret - v82 - v81;
        else
            v84 = math.min(math_max_ret - v82 - v81, 760);
        end;

        local math_floor_ret = math.floor((v76.X - v83) / 2);
        local v85;

        if v79 then
            v85 = v77 + v82;
        else
            local math_floor_ret2 = math.floor((v76.Y - v84) / 2);
            v85 = math.max(v77 + v82, math_floor_ret2);
        end;

        Frame2.Position = UDim2.fromOffset(math_floor_ret, v85);
        Frame2.Size = UDim2.fromOffset(v83, v84);
        local math_min_ret = math.min(v76.X / 44, math_max_ret / 24);
        local math_round_ret = math.round(math_min_ret);
        local math_clamp_ret = math.clamp(math_round_ret, 13, 18);
        local v86 = math_clamp_ret + 3;
        local math_round_ret2 = math.round(math_clamp_ret * 2.5);
        local math_clamp_ret2 = math.clamp(math_round_ret2, 44, 48);
        local v87 = v79 and 48 or 52;
        local v88 = v79 and 4 or 8;
        Frame3.Position = UDim2.fromOffset(0, 0);
        Frame3.Size = UDim2.fromOffset(v83, v87);
        local v89 = v87 - 12;
        ImageLabel.Position = UDim2.fromOffset(8, (math.floor((v87 - v89) / 2)));
        ImageLabel.Size = UDim2.fromOffset(v89, v89);
        u24.Size = UDim2.fromOffset(44, 44);
        u24.Position = UDim2.fromOffset(v83 - 22 - 4, (math.round(v87 / 2)));
        local v90 = v79 and 66 or 84;
        local v91 = v79 and 86 or 128;
        local v92 = v89 + 8 + 8;

        if u33[u35].showGlow then
            v91 = math.clamp(v83 - v92 - 44 - 16 - 10 - 80 - 8 - v90, 56, v91);
        end;

        local v93 = v91 + 8 + v90;
        Frame4.Position = UDim2.fromOffset(v83 - 44 - 14 - v93, 0);
        Frame4.Size = UDim2.fromOffset(v93, v87);
        local math_floor_ret2 = math.floor((v87 - 44) / 2);
        u25.Size = UDim2.fromOffset(v90, 44);
        u25.Position = UDim2.fromOffset(v91 + 8, math_floor_ret2);
        u26.TextSize = math.max(11, math_clamp_ret - 2);
        Frame5.Position = UDim2.fromOffset(0, math_floor_ret2);
        Frame5.Size = UDim2.fromOffset(v91, 44);
        TextLabel3.Visible = not v79;
        TextLabel3.TextSize = math.max(11, math_clamp_ret - 2);
        TextLabel3.Position = UDim2.fromOffset(0, 0);
        TextLabel3.Size = UDim2.fromOffset(v91, 22);
        TextLabel4.TextSize = math.max(12, math_clamp_ret - 1);
        TextLabel4.Position = UDim2.fromOffset(0, 0);
        TextLabel4.Size = UDim2.fromOffset(v91, 22);
        Frame6.Position = UDim2.fromOffset(0, 24);
        Frame6.Size = UDim2.fromOffset(v91, 9);
        TextLabel5.Visible = not v79;
        TextLabel5.TextSize = math.max(10, math_clamp_ret - 4);
        TextLabel5.Position = UDim2.fromOffset(0, 34);
        TextLabel5.Size = UDim2.fromOffset(v91, 10);
        local v94 = v89 + 8 + 8;
        local math_max_ret2 = math.max(80, v83 - v94 - 44 - 16 - (not u33[u35].showGlow and 0 or v93 + 10));

        if v79 then
            TextLabel.TextSize = 11;
            TextLabel.Position = UDim2.fromOffset(v94, 6);
            TextLabel.Size = UDim2.fromOffset(math_max_ret2, 13);
            TextLabel2.TextSize = math.max(15, math_clamp_ret + 2);
            TextLabel2.Position = UDim2.fromOffset(v94, 19);
            TextLabel2.Size = UDim2.fromOffset(math_max_ret2, 23);
        else
            TextLabel.TextSize = 12;
            TextLabel.Position = UDim2.fromOffset(v94, 6);
            TextLabel.Size = UDim2.fromOffset(math_max_ret2, 14);
            TextLabel2.TextSize = v86 + 2;
            TextLabel2.Position = UDim2.fromOffset(v94, 20);
            TextLabel2.Size = UDim2.fromOffset(math_max_ret2, 26);
        end;

        local math_max_ret3 = math.max(180, v84 - v87 - v88);
        u27.Position = UDim2.fromOffset(0, v87 + v88);
        u27.Size = UDim2.fromOffset(v83, math_max_ret3);
        local v95 = v79 and 8 or 14;
        local v96 = v79 and 6 or 10;
        local v97 = v95 + 7;
        local v98 = v96 + 7;
        local v99 = v83 - 16 - v95 * 2;
        local v100 = v78 and 4 or (v79 and 6 or 8);
        Frame8.Position = UDim2.fromOffset(v97, v98);
        Frame8.Size = UDim2.fromOffset(v99, 44);
        Frame9.Position = UDim2.fromOffset(v97, v98 + 44 + 3);
        Frame9.Size = UDim2.fromOffset(v99, 2);
        local v101 = #u2;
        local math_floor_ret3 = math.floor((v99 - v100 * (v101 - 1)) / v101);
        local math_min_ret2 = math.min(v79 and 180 or 210, math_floor_ret3);
        local v102 = v79 and 18 or 28;
        local v103 = v78 and 5 or 8;
        local v104 = v78 and 4 or 6;
        local v105 = v78 and 5 or 8;
        local v106 = math_min_ret2 - (v103 + v102 + v104) - v105;
        local v107 = v106 >= 42;
        local math_floor_ret4 = math.floor(v106 / 4.2);
        local math_clamp_ret3 = math.clamp(math_floor_ret4, 11, math_clamp_ret);

        for i, v in ipairs(u2) do
            local v108 = u31[v.key];
            v108.button.Size = UDim2.fromOffset(math_min_ret2, 44);
            v108.button.Position = UDim2.fromOffset((i - 1) * (math_min_ret2 + v100), 0);
            v108.icon.Size = UDim2.fromOffset(v102, v102);
            local icon = v108.icon;
            local v109;

            if v107 then
                v109 = UDim2.fromOffset(v103, math.floor((44 - v102) / 2) - 1);
            else
                v109 = UDim2.fromOffset(math.floor((math_min_ret2 - v102) / 2), math.floor((44 - v102) / 2) - 1);
            end;

            icon.Position = v109;
            v108.caption.Visible = v107;
            v108.caption.TextSize = math_clamp_ret3;
            v108.caption.TextTruncate = Enum.TextTruncate.AtEnd;
            v108.caption.TextXAlignment = Enum.TextXAlignment.Left;
            v108.caption.Position = UDim2.fromOffset(v103 + v102 + v104, -2);
            v108.caption.Size = UDim2.new(1, -(v103 + v102 + v104) - v105, 1, 0);
            v108.bar.Position = UDim2.new(0, 8, 1, -7);
            v108.bar.Size = UDim2.new(1, -16, 0, 3);
            v108.chip.Size = UDim2.fromOffset(21, 21);
            v108.chip.Position = UDim2.new(1, -4, 0, 4);
            v108.count.TextSize = 12;
        end;

        local v110 = v98 + 44 + (v79 and 8 or 12);
        local math_max_ret4 = math.max(110, math_max_ret3 - 16 - v96 - (v79 and 6 or 12) - 44 - (v79 and 8 or 12));
        local v111 = #u33[u35].entries > 1;
        local v112;

        if v111 and not v78 then
            if v79 then
                local math_round_ret3 = math.round(v99 * 0.21);
                v112 = math.clamp(math_round_ret3, 132, 168);
            else
                local math_round_ret3 = math.round(v99 * 0.22);
                v112 = math.clamp(math_round_ret3, 186, 240);
            end;
        else
            v112 = 0;
        end;

        local v113 = v111 and v78 and 48 or 0;
        local v114 = v79 and 8 or 12;

        if v111 and not v78 then
            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
            ScrollingFrame.Position = UDim2.fromOffset(v97, v110);
            ScrollingFrame.Size = UDim2.fromOffset(v112 + 4, math_max_ret4);
            local v115;

            if v79 then
                v115 = 44;
            else
                local math_round_ret3 = math.round(math_clamp_ret * 3.4);
                v115 = math.clamp(math_round_ret3, 52, 62);
            end;

            local v116 = v79 and 3 or 6;
            local math_max_ret5 = math.max(20, v115 - 18);
            local v117 = #u33[u35].entries;
            ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v117 * v115 + math.max(0, v117 - 1) * v116 + (v79 and 0 or 4));

            for _, v in ipairs(u2) do
                for i, v2 in ipairs(v.entries) do
                    local v118 = u28[v2.key];
                    v118.button.Size = UDim2.fromOffset(v112 - 2, v115);
                    v118.button.Position = UDim2.fromOffset(0, (i - 1) * (v115 + v116));
                    v118.accent.Position = UDim2.fromOffset(7, 8);
                    v118.accent.Size = UDim2.fromOffset(3, v115 - 18);
                    v118.icon.Size = UDim2.fromOffset(math_max_ret5, math_max_ret5);
                    v118.icon.Position = UDim2.fromOffset(14, math.floor((v115 - math_max_ret5) / 2) - 1);
                    local v119 = math_max_ret5 + 14 + 6;
                    local math_max_ret6 = math.max(30, v112 - 2 - v119 - 12);
                    local name = v118.name;
                    local v120;

                    if v79 then
                        v120 = math.max(12, math_clamp_ret - 2);
                    else
                        v120 = math_clamp_ret;
                    end;

                    name.TextSize = v120;
                    v118.note.TextSize = math.max(10, math_clamp_ret - 4);
                    v118.note.Visible = not v79;
                    v118.name.TextWrapped = v79;

                    if v79 then
                        v118.name.TextYAlignment = Enum.TextYAlignment.Center;
                        v118.name.Position = UDim2.fromOffset(v119, -2);
                        v118.name.Size = UDim2.fromOffset(math_max_ret6, v115);
                    else
                        local math_floor_ret5 = math.floor((v115 - 16) / 2);
                        v118.name.TextYAlignment = Enum.TextYAlignment.Bottom;
                        v118.name.Position = UDim2.fromOffset(v119, 6);
                        v118.name.Size = UDim2.fromOffset(math_max_ret6, math_floor_ret5);
                        v118.note.TextYAlignment = Enum.TextYAlignment.Top;
                        v118.note.Position = UDim2.fromOffset(v119, math_floor_ret5 + 8);
                        v118.note.Size = UDim2.fromOffset(math_max_ret6, math_floor_ret5);
                    end;

                    local math_round_ret3 = math.round(v115 * 0.44);
                    local math_max_ret7 = math.max(20, math_round_ret3);
                    v118.chip.Size = UDim2.fromOffset(math_max_ret7, math_max_ret7);
                    v118.chip.Position = UDim2.new(1, -6, 0, 6);
                    local count = v118.count;
                    local math_round_ret4 = math.round(math_max_ret7 * 0.56);
                    count.TextSize = math.max(11, math_round_ret4);
                end;
            end;
        elseif v111 and v78 then
            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X;
            ScrollingFrame.Position = UDim2.fromOffset(v97, v110);
            ScrollingFrame.Size = UDim2.fromOffset(v99, v113);
            local v121 = #u33[u35].entries;
            local math_floor_ret5 = math.floor((v99 - (v121 - 1) * 6) / v121);
            local math_max_ret5 = math.max(104, math_floor_ret5);
            local math_max_ret6 = math.max(12, math_clamp_ret - 1);

            local function chipWidth(p122) -- Line: 642
                -- upvalues: math_max_ret5 (copy), math_max_ret6 (copy)
                local v123 = math.round(#p122.name.Text * math_max_ret6 * 0.58) + 8 + 20 + 5 + 12;

                return math.max(math_max_ret5, v123);
            end;

            local v124 = 0;

            for i, v in ipairs(u33[u35].entries) do
                local v125 = math.round(#u28[v.key].name.Text * math_max_ret6 * 0.58) + 8 + 20 + 5 + 12;
                v124 = v124 + (math.max(math_max_ret5, v125) + (i > 1 and 6 or 0));
            end;

            ScrollingFrame.CanvasSize = UDim2.fromOffset(v124, 0);

            for _, v in ipairs(u2) do
                local v126 = 0;

                for _, v2 in ipairs(v.entries) do
                    local v127 = u28[v2.key];
                    local v128 = math.round(#v127.name.Text * math_max_ret6 * 0.58) + 8 + 20 + 5 + 12;
                    local math_max_ret7 = math.max(math_max_ret5, v128);
                    v127.button.Size = UDim2.fromOffset(math_max_ret7, 44);
                    v127.button.Position = UDim2.fromOffset(v126, 0);
                    v126 = v126 + (math_max_ret7 + 6);
                    v127.accent.Position = UDim2.new(0, 8, 1, -7);
                    v127.accent.Size = UDim2.new(1, -16, 0, 3);
                    v127.icon.Size = UDim2.fromOffset(20, 20);
                    v127.icon.Position = UDim2.fromOffset(8, 11);
                    v127.note.Visible = false;
                    v127.name.TextSize = math_max_ret6;
                    v127.name.TextWrapped = false;
                    v127.name.TextYAlignment = Enum.TextYAlignment.Center;
                    v127.name.Position = UDim2.fromOffset(33, -2);
                    v127.name.Size = UDim2.fromOffset(math.max(24, math_max_ret7 - 33 - 8), 44);
                    v127.chip.Size = UDim2.fromOffset(18, 18);
                    v127.chip.Position = UDim2.new(1, -4, 0, 4);
                    v127.count.TextSize = 10;
                end;
            end;
        end;

        local v129 = v97 + (v112 <= 0 and 0 or v112 + v114);
        local v130 = v110 + (v113 <= 0 and 0 or v113 + 6);
        local math_max_ret5 = math.max(200, v99 - (v112 <= 0 and 0 or v112 + v114));
        local math_max_ret6 = math.max(120, math_max_ret4 - (v113 <= 0 and 0 or v113 + 6));
        local v131 = {
            width = math_max_ret5,
            height = math_max_ret6,
            text = math_clamp_ret,
            head = v86,
            button = math_clamp_ret2,
            narrow = v78 or math_max_ret5 < 500
        };

        for i, v in pairs(u30) do
            v.Position = UDim2.fromOffset(v129, v130);
            v.Size = UDim2.fromOffset(math_max_ret5 + 4, math_max_ret6);
            local v132 = u41[i];

            if v132 and u34[i] == u35 then
                v132.Layout(v131);
            end;
        end;

        Frame10.Position = UDim2.fromOffset(0, 0);
        Frame10.Size = UDim2.fromOffset(v83, v84);
        u36 = {
            width = v83,
            height = v84,
            text = math_clamp_ret,
            head = v86,
            button = math_clamp_ret2,
            narrow = v78
        };

        if u46 and u39 then
            u39(u36);
        end;
    end;

    local function focus() -- Line: 709
        -- upvalues: UserInputService (ref), u41 (copy), u38 (copy), u35 (ref), GuiService (ref), u31 (copy)
        if not UserInputService.GamepadEnabled or UserInputService.KeyboardEnabled then
            return;
        end;

        local v133 = u41[u38[u35]];
        GuiService.SelectedObject = v133 and v133.Focus() or u31[u35].button;
    end;

    local function surgeryOpen() -- Line: 715
        -- upvalues: u21 (copy)
        local Surgery = u21:FindFirstChild("Surgery");

        if Surgery then
            Surgery = Surgery:FindFirstChild("Shade");
        end;

        local v134;

        if Surgery == nil then
            v134 = false;
        else
            v134 = Surgery.Visible;
        end;

        return v134;
    end;

    local function hideCurrent() -- Line: 721
        -- upvalues: u41 (copy), u38 (copy), u35 (ref)
        local v135 = u41[u38[u35]];

        if v135 and v135.Hide then
            v135.Hide();
        end;
    end;

    local function showCurrent() -- Line: 728
        -- upvalues: u41 (copy), u38 (copy), u35 (ref), u42 (ref), UserInputService (ref), GuiService (ref), u31 (copy)
        local v136 = u41[u38[u35]];

        if v136 and u42 then
            v136.Show();

            if UserInputService.GamepadEnabled then
                if UserInputService.KeyboardEnabled then
                    return;
                end;

                local v137 = u41[u38[u35]];
                GuiService.SelectedObject = v137 and v137.Focus() or u31[u35].button;
            end;
        end;
    end;

    local function resetOverlay() -- Line: 736
        -- upvalues: u46 (ref), DialogMotion (ref), Frame10 (copy), u37 (ref), Frame3 (copy), u27 (copy), u40 (ref), u39 (ref)
        if not u46 then
            return;
        end;

        DialogMotion.Stop(Frame10);
        u46 = false;
        u37 = false;
        Frame10.Visible = false;
        Frame3.Visible = true;
        u27.Visible = true;
        local v138 = u40;
        u40 = nil;
        u39 = nil;

        if v138 then
            v138();
        end;
    end;

    local function closeOverlay() -- Line: 750
        -- upvalues: u46 (ref), u37 (ref), u43 (ref), Frame3 (copy), u27 (copy), DialogMotion (ref), Frame10 (copy), u40 (ref), u39 (ref), u42 (ref), measure (copy), paint (copy), u41 (copy), u38 (copy), u35 (ref), UserInputService (ref), GuiService (ref), u31 (copy)
        if not u46 or (u37 or u43) then
            return;
        end;

        u37 = true;
        Frame3.Visible = true;
        u27.Visible = true;
        DialogMotion.Close(Frame10, nil, function() -- Line: 755
            -- upvalues: u46 (ref), DialogMotion (ref), Frame10 (ref), u37 (ref), Frame3 (ref), u27 (ref), u40 (ref), u39 (ref), u42 (ref), u43 (ref), measure (ref), paint (ref), u41 (ref), u38 (ref), u35 (ref), UserInputService (ref), GuiService (ref), u31 (ref)
            if u46 then
                DialogMotion.Stop(Frame10);
                u46 = false;
                u37 = false;
                Frame10.Visible = false;
                Frame3.Visible = true;
                u27.Visible = true;
                local v139 = u40;
                u40 = nil;
                u39 = nil;

                if v139 then
                    v139();
                end;
            end;

            if not u42 or u43 then
                return;
            end;

            measure();
            paint();
            local v140 = u41[u38[u35]];

            if v140 and u42 then
                v140.Show();

                if UserInputService.GamepadEnabled then
                    if UserInputService.KeyboardEnabled then
                        return;
                    end;

                    local v141 = u41[u38[u35]];
                    GuiService.SelectedObject = v141 and v141.Focus() or u31[u35].button;
                end;
            end;
        end);
    end;

    local function openOverlay(p142: function, p143: function?) -- Line: 764
        -- upvalues: u43 (ref), u37 (ref), u40 (ref), u39 (ref), u46 (ref), Frame10 (copy), u36 (ref), DialogMotion (ref), Frame3 (copy), u27 (copy)
        if u43 then
            return;
        end;

        if u37 and u40 then
            u40();
        end;

        u39 = p142;
        u40 = p143;
        u46 = true;
        u37 = false;
        Frame10.Visible = true;
        p142(u36);
        DialogMotion.Open(Frame10, {
            onDone = function() -- Line: 773, Name: onDone
                -- upvalues: Frame3 (ref), u27 (ref)
                Frame3.Visible = false;
                u27.Visible = false;
            end
        });
    end;

    local function u151(p144: string) -- Line: 779
        -- upvalues: u35 (ref), u46 (ref), u37 (ref), u43 (ref), Frame3 (copy), u27 (copy), DialogMotion (ref), Frame10 (copy), u40 (ref), u39 (ref), u42 (ref), measure (copy), paint (copy), u41 (copy), u38 (copy), UserInputService (ref), GuiService (ref), u31 (copy)
        if p144 == u35 and not u46 then
            return;
        end;

        if u46 and (u46 and not (u37 or u43)) then
            u37 = true;
            Frame3.Visible = true;
            u27.Visible = true;
            DialogMotion.Close(Frame10, nil, function() -- Line: 755
                -- upvalues: u46 (ref), DialogMotion (ref), Frame10 (ref), u37 (ref), Frame3 (ref), u27 (ref), u40 (ref), u39 (ref), u42 (ref), u43 (ref), measure (ref), paint (ref), u41 (ref), u38 (ref), u35 (ref), UserInputService (ref), GuiService (ref), u31 (ref)
                if u46 then
                    DialogMotion.Stop(Frame10);
                    u46 = false;
                    u37 = false;
                    Frame10.Visible = false;
                    Frame3.Visible = true;
                    u27.Visible = true;
                    local v145 = u40;
                    u40 = nil;
                    u39 = nil;

                    if v145 then
                        v145();
                    end;
                end;

                if not u42 or u43 then
                    return;
                end;

                measure();
                paint();
                local v146 = u41[u38[u35]];

                if v146 and u42 then
                    v146.Show();

                    if UserInputService.GamepadEnabled then
                        if UserInputService.KeyboardEnabled then
                            return;
                        end;

                        local v147 = u41[u38[u35]];
                        GuiService.SelectedObject = v147 and v147.Focus() or u31[u35].button;
                    end;
                end;
            end);
        end;

        if u42 then
            local v148 = u41[u38[u35]];

            if v148 and v148.Hide then
                v148.Hide();
            end;
        end;

        u35 = p144;
        measure();
        paint();
        local v149 = u41[u38[u35]];

        if v149 and u42 then
            v149.Show();

            if UserInputService.GamepadEnabled then
                if UserInputService.KeyboardEnabled then
                    return;
                end;

                local v150 = u41[u38[u35]];
                GuiService.SelectedObject = v150 and v150.Focus() or u31[u35].button;
            end;
        end;
    end;

    local function _(p152: string) -- Line: 789
        -- upvalues: u34 (copy), u46 (ref), u37 (ref), u43 (ref), Frame3 (copy), u27 (copy), DialogMotion (ref), Frame10 (copy), u40 (ref), u39 (ref), u42 (ref), measure (copy), paint (copy), u41 (copy), u38 (copy), u35 (ref), UserInputService (ref), GuiService (ref), u31 (copy)
        local v153 = u34[p152];

        if not v153 then
            return;
        end;

        if u46 and (u46 and not (u37 or u43)) then
            u37 = true;
            Frame3.Visible = true;
            u27.Visible = true;
            DialogMotion.Close(Frame10, nil, function() -- Line: 755
                -- upvalues: u46 (ref), DialogMotion (ref), Frame10 (ref), u37 (ref), Frame3 (ref), u27 (ref), u40 (ref), u39 (ref), u42 (ref), u43 (ref), measure (ref), paint (ref), u41 (ref), u38 (ref), u35 (ref), UserInputService (ref), GuiService (ref), u31 (ref)
                if u46 then
                    DialogMotion.Stop(Frame10);
                    u46 = false;
                    u37 = false;
                    Frame10.Visible = false;
                    Frame3.Visible = true;
                    u27.Visible = true;
                    local v154 = u40;
                    u40 = nil;
                    u39 = nil;

                    if v154 then
                        v154();
                    end;
                end;

                if not u42 or u43 then
                    return;
                end;

                measure();
                paint();
                local v155 = u41[u38[u35]];

                if v155 and u42 then
                    v155.Show();

                    if UserInputService.GamepadEnabled then
                        if UserInputService.KeyboardEnabled then
                            return;
                        end;

                        local v156 = u41[u38[u35]];
                        GuiService.SelectedObject = v156 and v156.Focus() or u31[u35].button;
                    end;
                end;
            end);
        end;

        if v153 == u35 and u38[v153] == p152 then
            return;
        end;

        if u42 then
            local v157 = u41[u38[u35]];

            if v157 and v157.Hide then
                v157.Hide();
            end;
        end;

        u35 = v153;
        u38[v153] = p152;
        measure();
        paint();
        local v158 = u41[u38[u35]];

        if v158 and u42 then
            v158.Show();

            if UserInputService.GamepadEnabled then
                if UserInputService.KeyboardEnabled then
                    return;
                end;

                local v159 = u41[u38[u35]];
                GuiService.SelectedObject = v159 and v159.Focus() or u31[u35].button;
            end;
        end;
    end;

    local function firstWaiting() -- Line: 803
        -- upvalues: u33 (copy), u41 (copy)
        for _, v in ipairs(u33.rewards.entries) do
            local v160 = u41[v.key];

            if (not v160 and 0 or v160.Waiting()) > 0 then
                return v.key;
            end;
        end;

        return nil;
    end;

    local u161 = nil;

    local function openPanel(p162: string?) -- Line: 812
        -- upvalues: u42 (ref), u161 (ref), script_Parent (ref), u21 (copy), u38 (copy), u35 (ref), firstWaiting (copy), u41 (copy), u33 (copy), u34 (copy), u43 (ref), u46 (ref), DialogMotion (ref), Frame10 (copy), u37 (ref), Frame3 (copy), u27 (copy), u40 (ref), u39 (ref), measure (copy), paint (copy), UserInputService (ref), GuiService (ref), u31 (copy), ScreenGui (copy), Frame (copy), Frame2 (copy), u44 (ref), u45 (ref), GameAudio (ref)
        if p162 == "growpedia" or p162 == "recipes" then
            if u42 then
                u161();
            end;

            require((script_Parent:WaitForChild("GrowpediaPanel"))).Open();

            return;
        end;

        if p162 == "redeem" or p162 == "codes" then
            if u42 then
                u161();
            end;

            local RedeemCodePanel = script_Parent:FindFirstChild("RedeemCodePanel");

            if RedeemCodePanel then
                require(RedeemCodePanel).Open(u21);
            end;

            return;
        end;

        local v163 = u38[u35];

        if p162 == nil then
            local v164 = firstWaiting();

            if v164 then
                u35 = "rewards";
                u38.rewards = v164;
            else
                local orders = u41.orders;

                if (not orders and 0 or orders.Waiting()) > 0 then
                    u35 = "quests";
                    u38.quests = "orders";
                else
                    u35 = "daily";
                end;
            end;
        elseif u33[p162] then
            u35 = p162;
        elseif u34[p162] then
            u35 = u34[p162];
            u38[u35] = p162;
        end;

        if u42 and (not u43 and v163 ~= u38[u35]) then
            local v165 = u41[v163];

            if v165 and v165.Hide then
                v165.Hide();
            end;
        end;

        if (u43 or p162 ~= "fishing" and p162 ~= "ghost") and u46 then
            DialogMotion.Stop(Frame10);
            u46 = false;
            u37 = false;
            Frame10.Visible = false;
            Frame3.Visible = true;
            u27.Visible = true;
            local v166 = u40;
            u40 = nil;
            u39 = nil;

            if v166 then
                v166();
            end;
        end;

        if u42 and not u43 then
            measure();
            paint();
            local v167 = u41[u38[u35]];

            if v167 and u42 then
                v167.Show();

                if UserInputService.GamepadEnabled then
                    if UserInputService.KeyboardEnabled then
                        return;
                    end;

                    local v168 = u41[u38[u35]];
                    GuiService.SelectedObject = v168 and v168.Focus() or u31[u35].button;
                end;
            end;

            return;
        end;

        local v169 = u43;
        u42 = true;
        u43 = false;
        ScreenGui.Enabled = true;
        Frame.Visible = true;
        Frame2.Visible = true;

        if not v169 then
            if u21:GetAttribute("DialogOpen") == true then
                local Surgery = u21:FindFirstChild("Surgery");

                if Surgery then
                    Surgery = Surgery:FindFirstChild("Shade");
                end;

                local v170;

                if Surgery == nil then
                    v170 = false;
                else
                    v170 = Surgery.Visible;
                end;

                u45 = v170;
            else
                u44 = true;
                u21:SetAttribute("DialogOpen", true);
            end;

            GameAudio.Play("DialogOpen");
        end;

        measure();
        paint();

        for _, v in pairs(u41) do
            v.Refresh();
        end;

        local v171 = u41[u38[u35]];

        if v171 and u42 then
            v171.Show();

            if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
                local v172 = u41[u38[u35]];
                GuiService.SelectedObject = v172 and v172.Focus() or u31[u35].button;
            end;
        end;

        local Open = DialogMotion.Open;
        local v173 = {
            shadeAlpha = 0.24,
            shade = Frame
        };
        local v174;

        if v169 then
            v174 = measure;
        else
            v174 = nil;
        end;

        v173.onDone = v174;
        Open(Frame2, v173);

        if UserInputService.GamepadEnabled then
            if UserInputService.KeyboardEnabled then
                return;
            end;

            local v175 = u41[u38[u35]];
            GuiService.SelectedObject = v175 and v175.Focus() or u31[u35].button;
        end;
    end;

    u161 = function() -- Line: 883
        -- upvalues: u42 (ref), u43 (ref), u41 (copy), u38 (copy), u35 (ref), GameAudio (ref), ScreenGui (copy), u46 (ref), DialogMotion (ref), Frame10 (copy), u37 (ref), Frame3 (copy), u27 (copy), u40 (ref), u39 (ref), GuiService (ref), u44 (ref), u45 (ref), u21 (copy), Frame2 (copy), Frame (copy)
        if not u42 or u43 then
            return;
        end;

        u43 = true;
        local v176 = u41[u38[u35]];

        if v176 and v176.Hide then
            v176.Hide();
        end;

        GameAudio.Play("DialogClose");
        DialogMotion.Close(Frame2, {
            shade = Frame
        }, function() -- Line: 888, Name: done
            -- upvalues: u43 (ref), u42 (ref), ScreenGui (ref), u46 (ref), DialogMotion (ref), Frame10 (ref), u37 (ref), Frame3 (ref), u27 (ref), u40 (ref), u39 (ref), GuiService (ref), u44 (ref), u45 (ref), u21 (ref)
            if not u43 then
                return;
            end;

            u43 = false;
            u42 = false;
            ScreenGui.Enabled = false;

            if u46 then
                DialogMotion.Stop(Frame10);
                u46 = false;
                u37 = false;
                Frame10.Visible = false;
                Frame3.Visible = true;
                u27.Visible = true;
                local v177 = u40;
                u40 = nil;
                u39 = nil;

                if v177 then
                    v177();
                end;
            end;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            if u44 or u45 then
                local Surgery = u21:FindFirstChild("Surgery");

                if Surgery then
                    Surgery = Surgery:FindFirstChild("Shade");
                end;

                local v178;

                if Surgery == nil then
                    v178 = false;
                else
                    v178 = Surgery.Visible;
                end;

                if not v178 and u21:GetAttribute("DialogVisible") ~= true then
                    u21:SetAttribute("DialogOpen", nil);
                end;
            end;

            u44 = false;
            u45 = false;
        end);
    end;

    u21:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 908
        -- upvalues: u42 (ref), u43 (ref), u21 (copy), u44 (ref)
        if u42 and (not u43 and u21:GetAttribute("DialogOpen") ~= true) then
            u44 = true;
            u21:SetAttribute("DialogOpen", true);
        end;
    end);

    local function hostFor(u179: string) -- Line: 915
        -- upvalues: openPanel (copy), u34 (copy), u42 (ref), u43 (ref), u38 (copy), u35 (ref), paint (copy), Frame10 (copy), openOverlay (copy), closeOverlay (copy), u161 (ref)
        return {
            open = function(p180: string?) -- Line: 917, Name: open
                -- upvalues: openPanel (ref), u34 (ref), u179 (copy)
                if not p180 or u34[p180] ~= "rewards" then
                    p180 = u179;
                end;

                openPanel(p180);
            end,

            shown = function() -- Line: 920, Name: shown
                -- upvalues: u42 (ref), u43 (ref), u38 (ref), u35 (ref), u179 (copy)
                return u42 and not u43 and u38[u35] == u179;
            end,

            changed = function() -- Line: 921, Name: changed
                -- upvalues: paint (ref)
                paint();
            end,

            overlay = Frame10,
            openOverlay = openOverlay,
            closeOverlay = closeOverlay,
            close = u161
        };
    end;

    u41.level = LevelRewardsPanel.mount(u30.level, u22, (hostFor("level")));
    u41.surgeon = SurgeonTrackPanel.mount(u30.surgeon, u22, (hostFor("surgeon")));
    u41.fishing = FisherTrackPanel.mount(u30.fishing, u22, (hostFor("fishing")));
    u41.ghost = GhostTrackPanel.mount(u30.ghost, u22, (hostFor("ghost")));
    u41.chef = ChefTrackPanel.mount(u30.chef, u22, (hostFor("chef")));
    u41.carnival = CarnivalTrackPanel.mount(u30.carnival, u22, (hostFor("carnival")));
    u41.daily = DailySparksPage.mount(u30.daily, u22, {
        open = function(p181: string) -- Line: 936, Name: open
            -- upvalues: openPanel (copy)
            openPanel(p181);
        end,

        shown = function(p182: string) -- Line: 937, Name: shown
            -- upvalues: u42 (ref), u43 (ref), u38 (copy), u35 (ref)
            return u42 and not u43 and u38[u35] == p182;
        end,

        changed = function() -- Line: 938, Name: changed
            -- upvalues: paint (copy)
            paint();
        end
    });
    local v185 = TrialsPages.mount({
        treats = u30.treats,
        ascension = u30.ascension,
        seeds = u30.seeds,
        dens = u30.dens,
        warden = u30.warden
    }, u22, {
        open = function(p183: string) -- Line: 943, Name: open
            -- upvalues: openPanel (copy)
            openPanel(p183);
        end,

        shown = function(p184: string) -- Line: 944, Name: shown
            -- upvalues: u42 (ref), u43 (ref), u38 (copy), u35 (ref)
            return u42 and not u43 and u38[u35] == p184;
        end,

        changed = function() -- Line: 945, Name: changed
            -- upvalues: paint (copy)
            paint();
        end,

        close = function() -- Line: 946, Name: close
            -- upvalues: u161 (ref)
            u161();
        end
    });

    for i, v in pairs(v185) do
        u41[i] = v;
    end;

    local v188, v189 = QuestBoardPages.mount(u30.goals, u30.roles, u22, {
        open = function(p186: string) -- Line: 951, Name: open
            -- upvalues: openPanel (copy)
            openPanel(p186);
        end,

        shown = function(p187: string) -- Line: 952, Name: shown
            -- upvalues: u42 (ref), u43 (ref), u38 (copy), u35 (ref)
            return u42 and not u43 and u38[u35] == p187;
        end,

        changed = function() -- Line: 953, Name: changed
            -- upvalues: paint (copy)
            paint();
        end,

        close = function() -- Line: 954, Name: close
            -- upvalues: u161 (ref)
            u161();
        end
    });
    u41.goals = v188;
    u41.roles = v189;
    u41.story = StoryQuestPage.mount(u30.story, u22, {
        shown = function(p190: string) -- Line: 958, Name: shown
            -- upvalues: u42 (ref), u43 (ref), u38 (copy), u35 (ref)
            return u42 and not u43 and u38[u35] == p190;
        end,

        changed = function() -- Line: 959, Name: changed
            -- upvalues: paint (copy)
            paint();
        end
    });
    u41.orders = TownOrdersPage.mount(u30.orders, u22, {
        open = function(p191: string) -- Line: 963, Name: open
            -- upvalues: openPanel (copy)
            openPanel(p191);
        end,

        shown = function(p192: string) -- Line: 964, Name: shown
            -- upvalues: u42 (ref), u43 (ref), u38 (copy), u35 (ref)
            return u42 and not u43 and u38[u35] == p192;
        end,

        changed = function() -- Line: 965, Name: changed
            -- upvalues: paint (copy)
            paint();
        end,

        close = function() -- Line: 966, Name: close
            -- upvalues: u161 (ref)
            u161();
        end
    });
    u24.Activated:Connect(u161);
    Frame.InputBegan:Connect(function(p193) -- Line: 970
        -- upvalues: u46 (ref), Frame10 (copy), u27 (copy), Frame3 (copy), u37 (ref), u43 (ref), DialogMotion (ref), u40 (ref), u39 (ref), u42 (ref), measure (copy), paint (copy), u41 (copy), u38 (copy), u35 (ref), UserInputService (ref), GuiService (ref), u31 (copy), u161 (ref)
        local UserInputType = p193.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p193.Position.X, p193.Position.Y);
        local v194;

        if u46 then
            v194 = Frame10;
        else
            v194 = u27;
        end;

        local AbsolutePosition = v194.AbsolutePosition;
        local AbsoluteSize = v194.AbsoluteSize;
        local AbsolutePosition2 = Frame3.AbsolutePosition;
        local AbsoluteSize2 = Frame3.AbsoluteSize;
        local v195;

        if Vector2_new_ret.X >= AbsolutePosition.X and (Vector2_new_ret.Y >= AbsolutePosition.Y and Vector2_new_ret.X <= AbsolutePosition.X + AbsoluteSize.X) then
            v195 = Vector2_new_ret.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
        else
            v195 = false;
        end;

        local v196 = not u46;

        if v196 then
            if Vector2_new_ret.X >= AbsolutePosition2.X and (Vector2_new_ret.Y >= AbsolutePosition2.Y and Vector2_new_ret.X <= AbsolutePosition2.X + AbsoluteSize2.X) then
                v196 = Vector2_new_ret.Y <= AbsolutePosition2.Y + AbsoluteSize2.Y;
            else
                v196 = false;
            end;
        end;

        if not (v195 or v196) then
            if u46 then
                if u46 and not u37 then
                    if u43 then
                        return;
                    end;

                    u37 = true;
                    Frame3.Visible = true;
                    u27.Visible = true;
                    DialogMotion.Close(Frame10, nil, function() -- Line: 755
                        -- upvalues: u46 (ref), DialogMotion (ref), Frame10 (ref), u37 (ref), Frame3 (ref), u27 (ref), u40 (ref), u39 (ref), u42 (ref), u43 (ref), measure (ref), paint (ref), u41 (ref), u38 (ref), u35 (ref), UserInputService (ref), GuiService (ref), u31 (ref)
                        if u46 then
                            DialogMotion.Stop(Frame10);
                            u46 = false;
                            u37 = false;
                            Frame10.Visible = false;
                            Frame3.Visible = true;
                            u27.Visible = true;
                            local v197 = u40;
                            u40 = nil;
                            u39 = nil;

                            if v197 then
                                v197();
                            end;
                        end;

                        if not u42 or u43 then
                            return;
                        end;

                        measure();
                        paint();
                        local v198 = u41[u38[u35]];

                        if v198 and u42 then
                            v198.Show();

                            if UserInputService.GamepadEnabled then
                                if UserInputService.KeyboardEnabled then
                                    return;
                                end;

                                local v199 = u41[u38[u35]];
                                GuiService.SelectedObject = v199 and v199.Focus() or u31[u35].button;
                            end;
                        end;
                    end);
                end;
            else
                u161();
            end;
        end;
    end);
    UserInputService.InputBegan:Connect(function(p200, p201) -- Line: 984
        -- upvalues: u42 (ref), UserInputService (ref), u46 (ref), u37 (ref), u43 (ref), Frame3 (copy), u27 (copy), DialogMotion (ref), Frame10 (copy), u40 (ref), u39 (ref), measure (copy), paint (copy), u41 (copy), u38 (copy), u35 (ref), GuiService (ref), u31 (copy), u161 (ref), u2 (ref), u151 (ref)
        if not u42 then
            return;
        end;

        if p200.KeyCode == Enum.KeyCode.Escape or p200.KeyCode == Enum.KeyCode.ButtonB then
            if p201 and UserInputService:GetFocusedTextBox() then
                return;
            end;

            if not u46 then
                u161();

                return;
            end;

            if u46 and not u37 then
                if u43 then
                    return;
                end;

                u37 = true;
                Frame3.Visible = true;
                u27.Visible = true;
                DialogMotion.Close(Frame10, nil, function() -- Line: 755
                    -- upvalues: u46 (ref), DialogMotion (ref), Frame10 (ref), u37 (ref), Frame3 (ref), u27 (ref), u40 (ref), u39 (ref), u42 (ref), u43 (ref), measure (ref), paint (ref), u41 (ref), u38 (ref), u35 (ref), UserInputService (ref), GuiService (ref), u31 (ref)
                    if u46 then
                        DialogMotion.Stop(Frame10);
                        u46 = false;
                        u37 = false;
                        Frame10.Visible = false;
                        Frame3.Visible = true;
                        u27.Visible = true;
                        local v202 = u40;
                        u40 = nil;
                        u39 = nil;

                        if v202 then
                            v202();
                        end;
                    end;

                    if not u42 or u43 then
                        return;
                    end;

                    measure();
                    paint();
                    local v203 = u41[u38[u35]];

                    if v203 and u42 then
                        v203.Show();

                        if UserInputService.GamepadEnabled then
                            if UserInputService.KeyboardEnabled then
                                return;
                            end;

                            local v204 = u41[u38[u35]];
                            GuiService.SelectedObject = v204 and v204.Focus() or u31[u35].button;
                        end;
                    end;
                end);
            end;
        elseif not (u46 or p200.KeyCode ~= Enum.KeyCode.ButtonL1 and p200.KeyCode ~= Enum.KeyCode.ButtonR1) then
            local v205 = 1;

            for i, v in ipairs(u2) do
                if v.key == u35 then
                    v205 = i;
                end;
            end;

            u151(u2[(v205 - 1 + (p200.KeyCode == Enum.KeyCode.ButtonR1 and 1 or -1)) % #u2 + 1].key);
        end;
    end);

    local function remeasure() -- Line: 999
        -- upvalues: u42 (ref), u43 (ref), DialogMotion (ref), Frame2 (copy), remeasure (copy), Frame10 (copy), measure (copy), u41 (copy), u38 (copy), u35 (ref)
        if not u42 or u43 then
            return;
        end;

        if DialogMotion.DeferLayout(Frame2, remeasure) or DialogMotion.DeferLayout(Frame10, remeasure) then
            return;
        end;

        measure();
        local v206 = u41[u38[u35]];

        if v206 then
            v206.Render();
        end;
    end;

    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(remeasure);
    paint();

    local function paintGlow() -- Line: 1011
        -- upvalues: GlowMeter (ref), u22 (copy), TextLabel4 (copy), Frame7 (copy), TextLabel5 (copy), u26 (copy), u25 (copy), InventoryChrome (ref)
        local os_time_ret = os.time();
        local v207 = GlowMeter.Settle(GlowMeter.Decode(u22:GetAttribute(GlowMeter.ATTRIBUTE), os_time_ret), os_time_ret);
        TextLabel4.Text = string.format("%d/%d", v207.g, GlowMeter.CAP);
        Frame7.Size = UDim2.fromScale(math.clamp(v207.g / GlowMeter.CAP, 0, 1), 1);
        local v208 = v207.g >= GlowMeter.CAP and 0 or GlowMeter.NextIn(v207, os_time_ret);
        TextLabel5.Text = v207.g >= GlowMeter.CAP and "Full: Jar filling" or string.format("+1 in %d:%02d", v208 // 60, v208 % 60);
        u26.Text = "Jar " .. v207.j;
        local v209;

        if v207.j > 0 then
            v209 = v207.g < GlowMeter.CAP;
        else
            v209 = false;
        end;

        local v210;

        if v209 then
            v210 = InventoryChrome.ButtonColors.Primary;
        else
            v210 = InventoryChrome.ButtonColors.Disabled;
        end;

        u25.ImageColor3 = v210;
    end;

    u25.Activated:Connect(function() -- Line: 1023
        -- upvalues: ReplicatedStorage (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Glow");
        end;

        if Events and Events:IsA("RemoteEvent") then
            Events:FireServer("Pour");
        end;
    end);
    u22:GetAttributeChangedSignal(GlowMeter.ATTRIBUTE):Connect(paintGlow);
    task.spawn(function() -- Line: 1029
        -- upvalues: ScreenGui (copy), u42 (ref), paintGlow (copy)
        while ScreenGui.Parent do
            if u42 then
                paintGlow();
            end;

            task.wait(1);
        end;
    end);
    paintGlow();
    v23.Open = openPanel;
    v23.Close = u161;

    function v23.IsOpen() -- Line: 1039
        -- upvalues: u42 (ref)
        return u42;
    end;

    return v23;
end;

function u1.Open(p211: string?) -- Line: 1043
    -- upvalues: u20 (ref), Players (copy), u1 (copy)
    if u20 then
        u20.Open(p211);

        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v212;

    if LocalPlayer then
        v212 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    else
        v212 = LocalPlayer;
    end;

    if LocalPlayer and v212 then
        u1.Get(v212, LocalPlayer).Open(p211);
    end;
end;

return u1;