-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GrowtopiaText = require(script_Parent.GrowtopiaText);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local LevelRewardTable = require(script_Parent.LevelRewardTable);
local LevelCurve = require(script_Parent.LevelCurve);
local LevelSeason = require(script_Parent.LevelSeason);
local ZenithTitle = require(script_Parent.ZenithTitle);
local v1 = {};
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 231, 178);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 216, 136);
local Color3_fromRGB_ret4 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret5 = Color3.fromRGB(56, 146, 178);
local Color3_fromRGB_ret6 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret7 = Color3.fromRGB(96, 120, 132);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret8 = Color3.fromRGB(19, 38, 12);

local function grouped(p2: number) -- Line: 53
    return string.format("%d", (math.floor(p2))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function blank(p3: userdata, p4: string) -- Line: 58
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p3;

    return Frame;
end;

local function text(p5: userdata, p6: string, p7: string, p8: number, p9, p10: boolean?) -- Line: 67
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p6;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = p7;
    TextLabel.TextSize = p8;
    TextLabel.TextColor3 = p9;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p5;

    if p10 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function levelChip(p11: userdata, p12: number, p13: number) -- Line: 84
    -- upvalues: AssetImages (copy), ACCENT (copy), Color3_fromRGB_ret8 (copy), FONT (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Level";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = ACCENT;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = p11;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Lv " .. p12;
    TextLabel.TextSize = p13;
    TextLabel.TextColor3 = Color3_fromRGB_ret8;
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

local function itemIcon(p14: userdata, p15: number, p16: number) -- Line: 103
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Item";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p14;
    Frame.Size = UDim2.fromOffset(p16, p16);
    Frame.ZIndex = 3;
    local v17 = ItemAtlas[p15];

    if v17 then
        ItemIcon.Draw(Frame, v17, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 3;
        end;
    end;

    return Frame;
end;

local function gemIcon(p18: userdata, p19: number) -- Line: 115
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Gem";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("cash_icon_overlay.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p19, p19);
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = p18;

    return ImageLabel;
end;

local function rewardTitle(p20) -- Line: 128
    -- upvalues: ItemAtlas (copy), GrowtopiaText (copy), LevelCurve (copy), ZenithTitle (copy), grouped (copy)
    local v21 = {};

    for _, v in ipairs(p20.items) do
        local v22 = ItemAtlas[v.id];
        local v23 = v.count <= 1 and "" or v.count .. " ";
        local v24 = not v22 and "Item" or GrowtopiaText.Strip(v22.name);
        table.insert(v21, v23 .. v24);
    end;

    if p20.slots > 0 then
        table.insert(v21, "+" .. p20.slots * 10 .. " backpack slots");
    end;

    if p20.level == LevelCurve.MAX then
        table.insert(v21, "the \'" .. ZenithTitle.NAME .. "\' title");
    end;

    if #v21 == 0 then
        return grouped(p20.gems) .. " gems";
    end;

    return table.concat(v21, ", ");
end;

function v1.mount(u25: userdata, u26: userdata, u27: table) -- Line: 143
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret6 (copy), ACCENT (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), LevelSeason (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), LevelRewardTable (copy), levelChip (copy), grouped (copy), GameAudio (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), LevelCurve (copy), Color3_fromRGB_ret2 (copy), itemIcon (copy), ZenithTitle (copy), gemIcon (copy), rewardTitle (copy), Color3_fromRGB_ret7 (copy), ReplicatedStorage (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Progress";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u25;
    local u28 = GameConsole.Box("ImageLabel", Frame, "Meter", Color3_fromRGB_ret6, 0);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Done";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u28;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = ACCENT;
    Frame2.ZIndex = 2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "";
    TextLabel.TextSize = 14;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = u28;
    InventoryChrome.Shadow(TextLabel);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.ZIndex = 4;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Chip";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame;
    local u29 = GameConsole.Box("ImageLabel", u25, "SeasonBar", Color3_fromRGB_ret6, 0);
    u29.Visible = LevelSeason.ENABLED;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Left";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = "";
    TextLabel2.TextSize = 12;
    TextLabel2.TextColor3 = Color3_fromRGB_ret3;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 3;
    TextLabel2.Parent = u29;
    InventoryChrome.Shadow(TextLabel2);
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Right";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT;
    TextLabel3.Text = "";
    TextLabel3.TextSize = 12;
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 3;
    TextLabel3.Parent = u29;
    InventoryChrome.Shadow(TextLabel3);
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Levels";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame.Parent = u25;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = ScrollingFrame;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Foot";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = u25;
    Frame4.LayoutOrder = 1000000;
    local v30 = LevelSeason.ENABLED and "Levels & rewards reset every 30 days (Peak Lv stays). Reward items are bound to your account." or "Items from level rewards are bound to your account: they can\'t be traded, dropped or sold.";
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Note";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT;
    TextLabel4.Text = v30;
    TextLabel4.TextSize = 13;
    TextLabel4.TextColor3 = Color3_fromRGB_ret;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 3;
    TextLabel4.Parent = Frame4;
    InventoryChrome.Shadow(TextLabel4);
    TextLabel4.TextWrapped = true;
    TextLabel4.TextTruncate = Enum.TextTruncate.None;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Status";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT;
    TextLabel5.Text = "";
    TextLabel5.TextSize = 14;
    TextLabel5.TextColor3 = Color3_fromRGB_ret3;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel5.ZIndex = 3;
    TextLabel5.Parent = Frame4;
    InventoryChrome.Shadow(TextLabel5);
    TextLabel5.TextWrapped = true;
    TextLabel5.TextTruncate = Enum.TextTruncate.None;

    local function setStatus(p31: string) -- Line: 190
        -- upvalues: TextLabel5 (copy), TextLabel4 (copy)
        TextLabel5.Text = p31;
        TextLabel4.Visible = p31 == "";
    end;

    local u32, u33 = GameConsole.PixelButton(u25, "ClaimAll", ACCENT);
    u32.ZIndex = 8;
    u33.ZIndex = 9;
    local CaptionShadow = u32:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    u32.AnchorPoint = Vector2.new(0.5, 0.5);
    u32.Visible = false;
    local u34 = {};
    local u35 = nil;
    local u36 = {};
    local u37 = {
        text = 16,
        head = 19,
        button = 42,
        row = 60,
        rowWidth = 400,
        meterWidth = 300
    };
    local u38 = {};
    local u39 = nil;

    local function place(p40: table) -- Line: 213
        -- upvalues: u37 (ref), Frame (copy), Frame3 (copy), u28 (copy), TextLabel (copy), LevelSeason (ref), u29 (copy), TextLabel2 (copy), TextLabel3 (copy), TextLabel4 (copy), TextLabel5 (copy), u33 (copy), Frame4 (copy), ScrollingFrame (copy), u32 (copy), u25 (copy)
        local width = p40.width;
        local height = p40.height;
        local v41 = height < 360;
        local math_round_ret = math.round(p40.text * 4);
        local v42 = {
            text = p40.text,
            head = p40.head,
            button = p40.button
        };
        local math_round_ret2 = math.round(p40.text * (v41 and 3.2 or 3.5));
        v42.row = math.clamp(math_round_ret2, 46, 66);
        v42.rowWidth = width + 4 - 10;
        v42.meterWidth = width - math_round_ret - 8;
        u37 = v42;
        local math_round_ret3 = math.round(u37.text * (v41 and 1.9 or 2));
        local math_max_ret = math.max(v41 and 28 or 30, math_round_ret3);
        Frame.Position = UDim2.fromOffset(0, 0);
        Frame.Size = UDim2.fromOffset(width, math_max_ret);
        Frame3.Size = UDim2.fromOffset(math_round_ret, math_max_ret);
        u28.Position = UDim2.fromOffset(math_round_ret + 8, 0);
        u28.Size = UDim2.new(1, -math_round_ret - 8, 1, 0);
        TextLabel.Position = UDim2.fromOffset(7, 6);
        TextLabel.Size = UDim2.new(1, -17, 1, -16);
        TextLabel.TextSize = math.max(12, u37.text - 2);
        local v43;

        if LevelSeason.ENABLED then
            local v44 = v41 and 24 or 28;
            local v45 = math_max_ret + (v41 and 4 or 6);
            u29.Visible = true;
            u29.Position = UDim2.fromOffset(0, v45);
            u29.Size = UDim2.fromOffset(width, v44);
            local math_max_ret2 = math.max(11, u37.text - 3);
            TextLabel2.TextSize = math_max_ret2;
            TextLabel3.TextSize = math_max_ret2;
            local math_round_ret4 = math.round((width - 24) * (width < 420 and 0.62 or 0.56));
            TextLabel2.Position = UDim2.fromOffset(10, 0);
            TextLabel2.Size = UDim2.new(0, math_round_ret4, 1, -3);
            TextLabel3.Position = UDim2.fromOffset(math_round_ret4 + 10 + 4, 0);
            TextLabel3.Size = UDim2.new(0, math.max(40, width - 26 - math_round_ret4 - 4), 1, -3);
            v43 = v45 + v44 + (v41 and 5 or 8);
        else
            u29.Visible = false;
            v43 = math_max_ret + (v41 and 6 or 10);
        end;

        TextLabel4.TextSize = math.max(11, u37.text - 3);
        TextLabel5.TextSize = math.max(12, u37.text - 2);
        u33.TextSize = u37.text;
        local UDim2_new_ret = UDim2.new();
        local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
        TextLabel4.Position = UDim2_new_ret;
        TextLabel4.Size = UDim2_fromScale_ret;
        local UDim2_new_ret2 = UDim2.new();
        local UDim2_fromScale_ret2 = UDim2.fromScale(1, 1);
        TextLabel5.Position = UDim2_new_ret2;
        TextLabel5.Size = UDim2_fromScale_ret2;

        if not v41 then
            Frame4.Parent = u25;
            local v46;

            if width < 420 then
                local v47 = (TextLabel5.TextSize + 3) * 3;
                Frame4.Position = UDim2.fromOffset(0, height - v47);
                Frame4.Size = UDim2.fromOffset(width, v47);
                u32.Size = UDim2.fromOffset(width, u37.button);
                u32.Position = UDim2.fromOffset(math.round(width / 2), height - v47 - 6 - math.round(u37.button / 2));
                v46 = v47 + 6 + u37.button;
            else
                local math_round_ret4 = math.round(u37.text * 2.6);
                v46 = math.max(math_round_ret4, 40);
                local math_round_ret5 = math.round(width * 0.62);
                Frame4.Position = UDim2.fromOffset(0, height - v46);
                Frame4.Size = UDim2.fromOffset(math_round_ret5, v46);
                local v48 = width - math_round_ret5 - 8;
                u32.Size = UDim2.fromOffset(v48, (math.min(u37.button, v46 + 6)));
                u32.Position = UDim2.fromOffset(math_round_ret5 + 8 + math.round(v48 / 2), height - math.round(v46 / 2));
            end;

            ScrollingFrame.Position = UDim2.fromOffset(0, v43);
            ScrollingFrame.Size = UDim2.fromOffset(width + 4, (math.max(60, height - v43 - v46 - 8)));

            return;
        end;

        Frame4.Parent = ScrollingFrame;
        Frame4.Size = UDim2.fromOffset(width - 10, (TextLabel5.TextSize + 3) * 2 + 4);
        local math_round_ret4 = math.round(width * 0.42);
        local math_min_ret = math.min(math_round_ret4, 210);
        u32.Size = UDim2.fromOffset(math_min_ret, (math.min(u37.button, 40)));
        u32.Position = UDim2.fromOffset(width - 14 - math.round(math_min_ret / 2), height - 4 - math.round(u32.Size.Y.Offset / 2));
        ScrollingFrame.Position = UDim2.fromOffset(0, v43);
        ScrollingFrame.Size = UDim2.fromOffset(width + 4, (math.max(80, height - v43)));
    end;

    local function paintSeason() -- Line: 295
        -- upvalues: LevelSeason (ref), u29 (copy), u26 (copy), TextLabel2 (copy), TextLabel3 (copy)
        if not LevelSeason.ENABLED then
            u29.Visible = false;

            return;
        end;

        u29.Visible = true;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local math_floor_ret = math.floor(ServerTimeNow);
        local v49 = LevelSeason.Current(math_floor_ret);
        local v50 = LevelSeason.FormatRemaining(LevelSeason.Remaining(math_floor_ret));
        local math_max_ret = math.max(1, LevelSeason.EffectiveLevel(u26));
        TextLabel2.Text = string.format("Season %d · Resets in %s", v49, v50);

        if u29.Size.X.Offset < 460 then
            TextLabel3.Text = string.format("Peak Lv %d", math_max_ret);

            return;
        end;

        TextLabel3.Text = string.format("Peak Lv %d · Lv 100+ UWS & DWS", math_max_ret);
    end;

    local function paintProgress() -- Line: 313
        -- upvalues: paintSeason (copy), Frame3 (copy), LevelRewardTable (ref), u26 (copy), Frame (copy), levelChip (ref), u37 (ref), Frame2 (copy), TextLabel (copy), grouped (ref)
        paintSeason();

        for _, child in ipairs(Frame3:GetChildren()) do
            child:Destroy();
        end;

        local v51 = LevelRewardTable.Reached(u26);
        local Offset = Frame.Size.Y.Offset;
        levelChip(Frame3, v51 or 1, (math.max(13, u37.text))).Size = UDim2.new(1, 0, 0, Offset);

        if not v51 then
            Frame2.Size = UDim2.fromOffset(0, 0);
            TextLabel.Text = "Loading your level...";

            return;
        end;

        local Attribute = u26:GetAttribute("LevelXP");
        local v52 = LevelRewardTable.StepXP(v51);
        local v53 = u37.meterWidth - 17;
        Frame2.Position = UDim2.fromOffset(7, 8);

        if v52 <= 0 then
            Frame2.Size = UDim2.fromOffset(math.max(0, v53), (math.max(0, Offset - 18)));
            TextLabel.Text = "Max level!";

            return;
        end;

        local v54 = typeof(Attribute) ~= "number" and 0 or math.clamp(Attribute, 0, v52);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret = math.round(v53 * v54 / v52);
        Frame2.Size = UDim2_fromOffset(math.max(0, math_round_ret), (math.max(0, Offset - 18)));
        TextLabel.Text = string.format("%s / %s XP to level %d", grouped(v54), grouped(v52), v51 + 1);
    end;

    local u55 = nil;

    local function claim(p56: number) -- Line: 341
        -- upvalues: u34 (copy), u35 (ref), u39 (ref), TextLabel5 (copy), TextLabel4 (copy), u55 (ref)
        if u34[p56] or (u35 or not u39) then
            return;
        end;

        u34[p56] = true;
        TextLabel5.Text = "";
        TextLabel4.Visible = true;
        u39:FireServer("Claim", p56);
        u55();
    end;

    local function claimEverything() -- Line: 348
        -- upvalues: LevelRewardTable (ref), u26 (copy), u35 (ref), u39 (ref), TextLabel5 (copy), TextLabel4 (copy), u55 (ref)
        local v57 = LevelRewardTable.Reached(u26);

        if u35 or not (u39 and v57) then
            return;
        end;

        local v58 = LevelRewardTable.PlayerSeason(u26);
        u35 = LevelRewardTable.Claimable(v57, LevelRewardTable.Parse(u26:GetAttribute(LevelRewardTable.ATTRIBUTE), v58));
        TextLabel5.Text = "";
        TextLabel4.Visible = true;
        u39:FireServer("Claim", "all");
        u55();
    end;

    u32.Activated:Connect(function() -- Line: 357
        -- upvalues: GameAudio (ref), claimEverything (copy)
        GameAudio.Play("DialogConfirm");
        claimEverything();
    end);

    local function buildRow(u59: number, p60: number?, p61: table, p62: number) -- Line: 363
        -- upvalues: LevelRewardTable (ref), GameConsole (ref), ScrollingFrame (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret4 (ref), u37 (ref), LevelCurve (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), itemIcon (ref), ZenithTitle (ref), gemIcon (ref), rewardTitle (ref), Color3_new_ret (ref), grouped (ref), u34 (copy), Color3_fromRGB_ret7 (ref), ACCENT (ref), GameAudio (ref), u35 (ref), u39 (ref), TextLabel5 (copy), TextLabel4 (copy), u55 (ref)
        local v63 = LevelRewardTable.Get(u59);
        local v64 = #v63.items > 0 and true or v63.slots > 0;
        local v65;

        if v64 then
            v65 = Color3_fromRGB_ret5;
        else
            v65 = Color3_fromRGB_ret4;
        end;

        local v66 = GameConsole.Box("ImageLabel", ScrollingFrame, "Level" .. u59, v65, 0);
        v66.LayoutOrder = p62;
        v66.Size = UDim2.new(1, -10, 0, u37.row);
        local v67;

        if p60 == nil then
            v67 = false;
        else
            v67 = u59 <= p60;
        end;

        local v68 = p61[u59] == true;
        local math_round_ret = math.round(u37.text * 3.4);
        local v69 = math.round(u37.head * 0.6 * #("Lv " .. LevelCurve.MAX)) + 4;
        local math_max_ret = math.max(math_round_ret, v69);
        local head = u37.head;
        local v70;

        if v67 then
            v70 = Color3_fromRGB_ret2;
        else
            v70 = Color3_fromRGB_ret;
        end;

        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "Lv";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT;
        TextLabel6.Text = "Lv " .. u59;
        TextLabel6.TextSize = head;
        TextLabel6.TextColor3 = v70;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel6.ZIndex = 3;
        TextLabel6.Parent = v66;
        InventoryChrome.Shadow(TextLabel6);
        TextLabel6.Position = UDim2.fromOffset(14, 0);
        TextLabel6.Size = UDim2.new(0, math_max_ret, 1, -4);
        local v71 = math_max_ret + 14 + 4;
        local v72 = #v63.items + (u59 == LevelCurve.MAX and 1 or 0);
        local v73 = v72 > 3 and 4 or 6;
        local v74 = (u37.rowWidth * 0.34 - v72 * v73) / math.max(1, v72);
        local math_floor_ret = math.floor(v74);
        local math_clamp_ret = math.clamp(math_floor_ret, 18, u37.row - 22);
        local math_round_ret2 = math.round((u37.row - 4 - math_clamp_ret) / 2);

        for _, v in ipairs(v63.items) do
            itemIcon(v66, v.id, math_clamp_ret).Position = UDim2.fromOffset(v71, math_round_ret2);
            v71 = v71 + (math_clamp_ret + v73);
        end;

        if u59 == LevelCurve.MAX then
            local v75 = ZenithTitle.Crest(v66, math_clamp_ret);
            v75.ZIndex = 3;
            v75.Position = UDim2.fromOffset(v71, math_round_ret2);
            v71 = v71 + (math_clamp_ret + v73);
        end;

        local v76 = math.min(u37.row - 22, math_clamp_ret) * 0.65;
        local math_round_ret3 = math.round(v76);
        local math_max_ret2 = math.max(14, math_round_ret3);
        gemIcon(v66, math_max_ret2).Position = UDim2.fromOffset(v71, (math.round((u37.row - 4 - math_max_ret2) / 2)));
        local v77 = v71 + (math_max_ret2 + 6);
        local math_round_ret4 = math.round(u37.button * 2.4);
        local math_max_ret3 = math.max(100, math_round_ret4);
        local math_max_ret4 = math.max(40, u37.rowWidth - v77 - math_max_ret3 - 24);
        local v78 = rewardTitle(v63);
        local text2 = u37.text;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Reward";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT;
        TextLabel7.Text = v78;
        TextLabel7.TextSize = text2;
        TextLabel7.TextColor3 = Color3_new_ret;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel7.ZIndex = 3;
        TextLabel7.Parent = v66;
        InventoryChrome.Shadow(TextLabel7);
        local v79 = math_max_ret4 / math.max(1, #v78 * 0.56);
        local math_floor_ret2 = math.floor(v79);
        TextLabel7.TextSize = math.clamp(math_floor_ret2, 10, u37.text);
        local v80 = not v64 and "" or "+ " .. grouped(v63.gems) .. " gems";
        local math_max_ret5 = math.max(12, u37.text - 3);
        local TextLabel8 = Instance.new("TextLabel");
        TextLabel8.Name = "Gems";
        TextLabel8.BackgroundTransparency = 1;
        TextLabel8.FontFace = FONT;
        TextLabel8.Text = v80;
        TextLabel8.TextSize = math_max_ret5;
        TextLabel8.TextColor3 = Color3_fromRGB_ret;
        TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel8.ZIndex = 3;
        TextLabel8.Parent = v66;
        InventoryChrome.Shadow(TextLabel8);
        local math_floor_ret3 = math.floor((u37.row - 18) / 2);
        local v81;

        if v64 then
            v81 = math_max_ret4 < #v78 * 0.56 * 10;
        else
            v81 = v64;
        end;

        if v81 then
            local function fits(p82: string, p83: number) -- Line: 411
                -- upvalues: math_max_ret4 (copy), u37 (ref)
                local math_floor_ret4 = math.floor(math_max_ret4 / (p83 * 0.58));
                local math_max_ret6 = math.max(1, math_floor_ret4);

                return math.ceil(#p82 / math_max_ret6) <= math.floor((u37.row - 8) / (p83 + 1));
            end;

            local v84 = { v78 .. " · + " .. grouped(v63.gems) .. " gems", v78 };
            local v85 = 9;

            for _, v in ipairs(v84) do
                local v86 = v;
                local v87 = false;

                for i = math.max(10, u37.text - 4), 9, -1 do
                    local math_floor_ret4 = math.floor(math_max_ret4 / (i * 0.58));
                    local math_max_ret6 = math.max(1, math_floor_ret4);

                    if math.ceil(#v86 / math_max_ret6) <= math.floor((u37.row - 8) / (i + 1)) then
                        v85 = i;
                        v78 = v86;
                        v87 = true;
                        break;
                    end;

                    local _ = i;
                end;

                if v87 then
                    break;
                end;
            end;

            TextLabel7.Text = v78;
            TextLabel7.TextSize = v85;
            TextLabel7.TextWrapped = true;
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel7.Position = UDim2.fromOffset(v77, 2);
            TextLabel7.Size = UDim2.fromOffset(math_max_ret4, u37.row - 8);
            TextLabel8.Visible = false;
        elseif v64 then
            TextLabel7.Position = UDim2.fromOffset(v77, 8);
            TextLabel7.Size = UDim2.fromOffset(math_max_ret4, math_floor_ret3);
            TextLabel7.TextYAlignment = Enum.TextYAlignment.Bottom;
            TextLabel8.Position = UDim2.fromOffset(v77, math_floor_ret3 + 8);
            TextLabel8.Size = UDim2.fromOffset(math_max_ret4, math_floor_ret3);
            TextLabel8.TextYAlignment = Enum.TextYAlignment.Top;
        else
            TextLabel7.Position = UDim2.fromOffset(v77, 0);
            TextLabel7.Size = UDim2.new(0, math_max_ret4, 1, -4);
            TextLabel8.Visible = false;
        end;

        if v68 then
            local text3 = u37.text;
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "State";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT;
            TextLabel9.Text = "Claimed";
            TextLabel9.TextSize = text3;
            TextLabel9.TextColor3 = Color3_fromRGB_ret;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel9.ZIndex = 3;
            TextLabel9.Parent = v66;
            InventoryChrome.Shadow(TextLabel9);
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel9.AnchorPoint = Vector2.new(1, 0);
            TextLabel9.Position = UDim2.new(1, -18, 0, 0);
            TextLabel9.Size = UDim2.new(0, math_max_ret3, 1, -4);

            return v66;
        end;

        if v67 then
            local v88;

            if u34[u59] then
                v88 = Color3_fromRGB_ret7;
            else
                v88 = ACCENT;
            end;

            local v89, v90 = GameConsole.PixelButton(v66, "Claim", v88);
            v90.Text = u34[u59] and "..." or "Claim";
            v90.TextSize = u37.text + 1;
            local CaptionShadow2 = v89:FindFirstChild("CaptionShadow");

            if CaptionShadow2 then
                CaptionShadow2.Visible = u34[u59] == true;
            end;

            v89.AnchorPoint = Vector2.new(0.5, 0.5);
            v89.Size = UDim2.fromOffset(math_max_ret3, (math.min(u37.button, u37.row - 16)));
            v89.Position = UDim2.new(1, -18 - math.round(math_max_ret3 / 2), 0.5, -1);
            v89.ZIndex = 4;
            v89.Activated:Connect(function() -- Line: 462
                -- upvalues: GameAudio (ref), u59 (copy), u34 (ref), u35 (ref), u39 (ref), TextLabel5 (ref), TextLabel4 (ref), u55 (ref)
                GameAudio.Play("DialogConfirm");
                local v91 = u59;

                if not (u34[v91] or u35) then
                    if not u39 then
                        return;
                    end;

                    u34[v91] = true;
                    TextLabel5.Text = "";
                    TextLabel4.Visible = true;
                    u39:FireServer("Claim", v91);
                    u55();
                end;
            end);

            return v66;
        end;

        local math_max_ret6 = math.max(12, u37.text - 2);
        local TextLabel9 = Instance.new("TextLabel");
        TextLabel9.Name = "State";
        TextLabel9.BackgroundTransparency = 1;
        TextLabel9.FontFace = FONT;
        TextLabel9.Text = "Reach Lv " .. u59;
        TextLabel9.TextSize = math_max_ret6;
        TextLabel9.TextColor3 = Color3_fromRGB_ret;
        TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel9.ZIndex = 3;
        TextLabel9.Parent = v66;
        InventoryChrome.Shadow(TextLabel9);
        TextLabel9.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel9.AnchorPoint = Vector2.new(1, 0);
        TextLabel9.Position = UDim2.new(1, -18, 0, 0);
        TextLabel9.Size = UDim2.new(0, math_max_ret3, 1, -4);

        return v66;
    end;

    u55 = function(p92: boolean?) -- Line: 478
        -- upvalues: paintProgress (copy), ScrollingFrame (copy), UIListLayout (copy), Frame4 (copy), u38 (copy), LevelRewardTable (ref), u26 (copy), u36 (copy), buildRow (copy), u32 (copy), u35 (ref), InventoryChrome (ref), u33 (copy), u37 (ref)
        paintProgress();
        local CanvasPosition = ScrollingFrame.CanvasPosition;

        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child ~= UIListLayout and child ~= Frame4 then
                child:Destroy();
            end;
        end;

        table.clear(u38);
        local v93 = LevelRewardTable.Reached(u26);
        local v94 = LevelRewardTable.PlayerSeason(u26);
        local v95 = LevelRewardTable.Parse(u26:GetAttribute(LevelRewardTable.ATTRIBUTE), v94);
        local v96 = not v93 and {} or LevelRewardTable.Claimable(v93, v95);
        local v97 = {};
        local v98 = v93 or 1;

        for _, v in ipairs(v96) do
            v97[v] = true;
        end;

        for i in pairs(u36) do
            v97[i] = true;
        end;

        for i = v98 + 1, math.min(v98 + 5, LevelRewardTable.LAST) do
            v97[i] = true;
            local _ = i;
        end;

        for _, v in ipairs(LevelRewardTable.MilestonesAfter(v98)) do
            v97[v] = true;
        end;

        local v99 = {};

        for i in pairs(v97) do
            if LevelRewardTable.FIRST <= i then
                table.insert(v99, i);
            end;
        end;

        table.sort(v99);
        local v100 = nil;

        for i, v in ipairs(v99) do
            u38[v] = buildRow(v, v93, v95, i);

            if not v100 and (v93 and (v <= v93 and not v95[v])) then
                v100 = i;
            end;
        end;

        u32.Visible = #v96 >= 2 and true or u35 ~= nil;
        local v101;

        if u35 then
            v101 = InventoryChrome.ButtonColors.Disabled;
        else
            v101 = InventoryChrome.ButtonColors.Primary;
        end;

        u32.ImageColor3 = v101;
        u33.Text = u35 and "..." or string.format("Claim all (%d)", #v96);

        if p92 then
            CanvasPosition = Vector2.new(0, math.max(0, (v100 or 1) - 2) * (u37.row + 6));
        end;

        task.defer(function() -- Line: 512
            -- upvalues: ScrollingFrame (ref), CanvasPosition (ref)
            ScrollingFrame.CanvasPosition = CanvasPosition;
        end);
    end;

    local function firstButton() -- Line: 516
        -- upvalues: u32 (copy), LevelRewardTable (ref), u38 (copy)
        if u32.Visible then
            return u32;
        end;

        for i = LevelRewardTable.FIRST, LevelRewardTable.LAST do
            local v102 = u38[i];

            if v102 then
                v102 = v102:FindFirstChild("Claim");
            end;

            if v102 then
                return v102;
            end;

            local _ = i;
        end;

        return nil;
    end;

    task.spawn(function() -- Line: 527
        -- upvalues: ReplicatedStorage (ref), u39 (ref), u27 (copy), u35 (ref), u34 (copy), u36 (copy), TextLabel5 (copy), TextLabel4 (copy), u55 (ref), u38 (copy), GameConsole (ref)
        local LevelRewards = ReplicatedStorage:WaitForChild("Events"):WaitForChild("LevelRewards", 60);

        if not (LevelRewards and LevelRewards:IsA("RemoteEvent")) then
            return;
        end;

        u39 = LevelRewards;
        LevelRewards.OnClientEvent:Connect(function(p103, p104, p105, p106) -- Line: 531
            -- upvalues: u27 (ref), u35 (ref), u34 (ref), u36 (ref), TextLabel5 (ref), TextLabel4 (ref), u55 (ref), u38 (ref), GameConsole (ref)
            if p103 == "Open" then
                u27.open(nil);

                return;
            end;

            if p103 == "Result" and (typeof(p104) == "number" or p104 == "all") then
                local v107;

                if p104 == "all" then
                    v107 = u35 or {};
                    u35 = nil;
                else
                    u34[p104] = nil;
                    v107 = { p104 };
                end;

                if p105 then
                    for _, v in ipairs(v107) do
                        u36[v] = true;
                    end;
                end;

                local v108 = p105 and "" or (typeof(p106) ~= "string" and "" or p106);
                TextLabel5.Text = v108;
                TextLabel4.Visible = v108 == "";

                if u27.shown() then
                    u55();

                    for _, v in ipairs(v107) do
                        local v109 = u38[v];

                        if v109 then
                            v109 = v109:FindFirstChild("State");
                        end;

                        if p105 and v109 then
                            GameConsole.Pop(v109, 1.3);
                        end;
                    end;
                end;
            end;
        end);
    end);

    for _, v in ipairs({
        "Level",
        "LevelXP",
        LevelRewardTable.ATTRIBUTE,
        LevelRewardTable.LOADED_ATTRIBUTE,
        LevelSeason.SEASON_ATTRIBUTE,
        LevelSeason.PEAK_ATTRIBUTE
    }) do
        u26:GetAttributeChangedSignal(v):Connect(function() -- Line: 559
            -- upvalues: v (copy), LevelSeason (ref), u27 (copy), paintProgress (copy), u55 (ref)
            if v ~= "LevelXP" and v ~= LevelSeason.PEAK_ATTRIBUTE then
                u27.changed();
            end;

            if u27.shown() then
                if v == "LevelXP" or v == LevelSeason.PEAK_ATTRIBUTE then
                    paintProgress();

                    return;
                end;

                u55();
            end;
        end);
    end;

    if LevelSeason.ENABLED then
        task.spawn(function() -- Line: 567
            -- upvalues: u25 (copy), u27 (copy), paintSeason (copy)
            while u25.Parent do
                task.wait(30);

                if u27.shown() then
                    paintSeason();
                end;
            end;
        end);
    end;

    return {
        Layout = place,

        Render = function(p110: boolean?) -- Line: 577, Name: Render
            -- upvalues: u55 (ref)
            u55(p110);
        end,

        Show = function() -- Line: 578, Name: Show
            -- upvalues: TextLabel5 (copy), TextLabel4 (copy), u36 (copy), u55 (ref)
            TextLabel5.Text = "";
            TextLabel4.Visible = true;
            table.clear(u36);
            u55(true);
        end,

        Refresh = function() -- Line: 583, Name: Refresh
        end,

        Waiting = function() -- Line: 584, Name: Waiting
            -- upvalues: LevelRewardTable (ref), u26 (copy)
            return LevelRewardTable.Waiting(u26);
        end,

        Focus = firstButton
    };
end;

return v1;