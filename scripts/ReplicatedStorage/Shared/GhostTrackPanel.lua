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
local GhostLevels = require(script_Parent.GhostLevels);
local GhostTree = require(script_Parent.GhostTree);
local FisherSkillsPanel = require(script_Parent.FisherSkillsPanel);
local v1 = {};
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(176, 210, 224);
Color3.fromRGB(44, 98, 122);
local Color3_fromRGB_ret2 = Color3.fromRGB(96, 158, 186);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 236, 196);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 214, 130);
local Color3_fromRGB_ret5 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret6 = Color3.fromRGB(56, 146, 178);
local Color3_fromRGB_ret7 = Color3.fromRGB(92, 78, 40);
local Color3_fromRGB_ret8 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret9 = Color3.fromRGB(50, 138, 170);
local Color3_fromRGB_ret10 = Color3.fromRGB(96, 120, 132);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret11 = Color3.fromRGB(19, 38, 12);

local function grouped(p2: number) -- Line: 61
    return string.format("%d", (math.floor(p2))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function blank(p3: userdata, p4: string) -- Line: 66
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p3;

    return Frame;
end;

local function text(p5: userdata, p6: string, p7: string, p8: number, p9, p10: boolean?) -- Line: 75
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

local function shrinkToFit(p11: userdata, p12: number) -- Line: 95
    p11.TextScaled = true;
    local v13 = p11.Parent and p11.Parent:FindFirstChild(p11.Name .. "Shadow");

    if v13 and p11.TextWrapped then
        v13:Destroy();
        v13 = nil;
    end;

    for _, v in ipairs({ p11, v13 }) do
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint.MaxTextSize = p12;
        UITextSizeConstraint.Parent = v;
    end;
end;

local function slotCount(p14: number, p15: number) -- Line: 110
    -- upvalues: grouped (copy)
    if p15 >= 34 or p14 < 1000 then
        return grouped(p14);
    end;

    local v16 = p14 / 1000;
    local v17;

    if v16 == math.floor(v16) then
        v17 = string.format("%d", v16);
    else
        v17 = string.format("%.1f", v16);
    end;

    return v17 .. "k";
end;

local function itemSlot(p18: userdata, p19: number, p20: number, p21: number, p22: number) -- Line: 119
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret9 (copy), ItemAtlas (copy), ItemIcon (copy), slotCount (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), shrinkToFit (copy)
    local v23 = GameConsole.Box("ImageLabel", p18, "Item" .. p19, Color3_fromRGB_ret9, 0);
    v23.Size = UDim2.fromOffset(p21, p21);
    v23.ZIndex = 3;

    for _, child in ipairs(v23:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 3;
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = v23;
    local math_round_ret = math.round(p21 * 0.18);
    Frame.Position = UDim2.fromOffset(math_round_ret - 1, math_round_ret - 2);
    Frame.Size = UDim2.fromOffset(p21 - math_round_ret * 2, p21 - math_round_ret * 2);
    Frame.ZIndex = 4;
    local v24 = ItemAtlas[p19];

    if v24 then
        ItemIcon.Draw(Frame, v24, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 4;
        end;
    end;

    if p20 > 1 then
        local v25 = slotCount(p20, p21);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Count";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = v25;
        TextLabel.TextSize = p22;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 3;
        TextLabel.Parent = v23;
        InventoryChrome.Shadow(TextLabel);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.AnchorPoint = Vector2.new(1, 1);
        TextLabel.Position = UDim2.new(1, -3, 1, -3);
        TextLabel.Size = UDim2.fromOffset(math.max(p21 - 8, p21 * 2), p21 - 8);
        TextLabel.ZIndex = 5;
        shrinkToFit(TextLabel, p22);
    end;

    return v23;
end;

function v1.mount(p26: userdata, u27: userdata, u28: table) -- Line: 154
    -- upvalues: FisherSkillsPanel (copy), GhostTree (copy), AssetImages (copy), ACCENT (copy), Color3_fromRGB_ret11 (copy), FONT (copy), GameConsole (copy), Color3_fromRGB_ret8 (copy), Color3_new_ret (copy), InventoryChrome (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), grouped (copy), GhostLevels (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), ItemAtlas (copy), GrowtopiaText (copy), itemSlot (copy), Color3_fromRGB_ret9 (copy), shrinkToFit (copy), Color3_fromRGB_ret10 (copy), GameAudio (copy), ReplicatedStorage (copy)
    local u29 = nil;

    local function send(p30: string, p31: any) -- Line: 156
        -- upvalues: u29 (ref)
        if u29 then
            u29:FireServer(p30, p31);
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Rewards";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p26;
    Frame.Size = UDim2.fromScale(1, 1);
    local v32 = u28.overlay or p26;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "GhostTracesOverlay";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = v32;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.Visible = false;
    Frame2.ZIndex = 22;
    local u33 = false;
    local u34 = FisherSkillsPanel.mount(Frame2, send, {
        onBack = function() -- Line: 171, Name: onBack
            -- upvalues: u28 (copy), u33 (ref), Frame2 (copy), Frame (copy)
            if u28.closeOverlay then
                u28.closeOverlay();

                return;
            end;

            u33 = false;
            Frame2.Visible = false;
            Frame.Visible = true;
        end,

        onClose = u28.close,
        tree = GhostTree
    });
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Header";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame;
    Frame3.LayoutOrder = -1;
    local u35 = 0;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Progress";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = Frame3;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Level";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = ACCENT;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = Frame4;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Lv 1";
    TextLabel.TextSize = 16;
    TextLabel.TextColor3 = Color3_fromRGB_ret11;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = ImageLabel;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Position = UDim2.fromOffset(-1, -2);
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.ZIndex = 4;
    local u36 = GameConsole.Box("ImageLabel", Frame4, "Meter", Color3_fromRGB_ret8, 0);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Done";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = u36;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = ACCENT;
    Frame5.ZIndex = 2;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Text";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = "";
    TextLabel2.TextSize = 14;
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 3;
    TextLabel2.Parent = u36;
    InventoryChrome.Shadow(TextLabel2);
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.ZIndex = 4;
    local u37, u38 = GameConsole.PixelButton(Frame4, "OpenSkills", Color3_fromRGB_ret2);
    u37.Selectable = true;
    u37.ZIndex = 4;
    u38.Text = "Traces";
    u38.TextScaled = true;
    u38.Size = UDim2.new(1, -12, 1, -6);
    u38.Position = UDim2.fromOffset(6, 1);
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 15;
    UITextSizeConstraint.MinTextSize = 10;
    UITextSizeConstraint.Parent = u38;
    local CaptionShadow = u37:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Stats";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT;
    TextLabel3.Text = "";
    TextLabel3.TextSize = 13;
    TextLabel3.TextColor3 = Color3_fromRGB_ret3;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 3;
    TextLabel3.Parent = Frame3;
    InventoryChrome.Shadow(TextLabel3);
    TextLabel3.TextWrapped = true;
    TextLabel3.TextTruncate = Enum.TextTruncate.None;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Levels";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = ScrollingFrame;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Foot";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = Frame;
    Frame6.LayoutOrder = 1000000;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Note";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT;
    TextLabel4.Text = "Catch ghosts to earn Ghost XP (Mind and Golden Ghosts pay more, a beam drag adds 25%). Gear and jars can be traded; clothing rewards are bound.";
    TextLabel4.TextSize = 12;
    TextLabel4.TextColor3 = Color3_fromRGB_ret;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 3;
    TextLabel4.Parent = Frame6;
    InventoryChrome.Shadow(TextLabel4);
    TextLabel4.TextWrapped = true;
    TextLabel4.TextTruncate = Enum.TextTruncate.None;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Status";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT;
    TextLabel5.Text = "";
    TextLabel5.TextSize = 13;
    TextLabel5.TextColor3 = Color3_fromRGB_ret4;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel5.ZIndex = 3;
    TextLabel5.Parent = Frame6;
    InventoryChrome.Shadow(TextLabel5);
    TextLabel5.TextWrapped = true;
    TextLabel5.TextTruncate = Enum.TextTruncate.None;

    local function setStatus(p39: string) -- Line: 257
        -- upvalues: TextLabel5 (copy), TextLabel4 (copy)
        TextLabel5.Text = p39;
        TextLabel4.Visible = p39 == "";
    end;

    local u40, u41 = GameConsole.PixelButton(Frame, "ClaimAll", ACCENT);
    local CaptionShadow2 = u40:FindFirstChild("CaptionShadow");

    if CaptionShadow2 then
        CaptionShadow2.Visible = false;
    end;

    u40.AnchorPoint = Vector2.new(0.5, 0.5);
    u40.Visible = false;
    local u42 = nil;
    local u43 = {};
    local u44 = false;
    local u45 = 0;
    local u46 = {
        text = 16,
        head = 19,
        button = 42,
        row = 64,
        inner = 600
    };
    local u47 = {};

    local function place(p48: table) -- Line: 275
        -- upvalues: Frame (copy), u28 (copy), Frame2 (copy), u34 (copy), u46 (ref), Frame4 (copy), ImageLabel (copy), TextLabel (copy), u37 (copy), UITextSizeConstraint (copy), u36 (copy), TextLabel2 (copy), TextLabel3 (copy), TextLabel4 (copy), TextLabel5 (copy), u41 (copy), u40 (copy), Frame6 (copy), Frame3 (copy), ScrollingFrame (copy), u35 (ref)
        local width = p48.width;
        local height = p48.height;
        Frame.Position = UDim2.fromOffset(0, 0);
        Frame.Size = UDim2.fromOffset(width + 4, height);

        if not u28.overlay then
            Frame2.Position = UDim2.fromOffset(0, 0);
            Frame2.Size = UDim2.fromOffset(width + 4, height);
            u34.Layout(p48);
        end;

        local v49 = {
            text = p48.text,
            head = p48.head,
            button = p48.button
        };
        local math_round_ret = math.round(p48.text * 3.4);
        v49.row = math.clamp(math_round_ret, 48, 66);
        v49.inner = width;
        u46 = v49;
        local math_round_ret2 = math.round(u46.text * 2.1);
        local math_max_ret = math.max(32, math_round_ret2);
        local math_round_ret3 = math.round(u46.text * 4);
        local math_round_ret4 = math.round(u46.text * 6.8);
        local math_clamp_ret = math.clamp(math_round_ret4, 96, 146);
        Frame4.Position = UDim2.fromOffset(0, 0);
        Frame4.Size = UDim2.fromOffset(width, math_max_ret);
        ImageLabel.Size = UDim2.fromOffset(math_round_ret3, math_max_ret);
        TextLabel.TextSize = u46.text;
        u37.Size = UDim2.fromOffset(math_clamp_ret, math_max_ret);
        u37.Position = UDim2.fromOffset(width - math_clamp_ret - 4, 0);
        UITextSizeConstraint.MaxTextSize = u46.text;
        u36.Position = UDim2.fromOffset(math_round_ret3 + 6, 0);
        u36.Size = UDim2.fromOffset(math.max(80, width - math_round_ret3 - math_clamp_ret - 16), math_max_ret);
        TextLabel2.Position = UDim2.fromOffset(7, 6);
        TextLabel2.Size = UDim2.new(1, -17, 1, -16);
        TextLabel2.TextSize = math.max(12, u46.text - 2);
        local v50 = math_max_ret + 6;
        local v51 = (math.max(12, u46.text - 3) + 4) * (width < 420 and 3 or 2);
        TextLabel3.Position = UDim2.fromOffset(0, v50);
        TextLabel3.Size = UDim2.fromOffset(width, v51);
        TextLabel3.TextSize = math.max(12, u46.text - 3);
        local v52 = v50 + v51 + 6;
        TextLabel4.TextSize = math.max(11, u46.text - 4);
        TextLabel5.TextSize = math.max(12, u46.text - 3);
        u41.TextSize = u46.text;
        local UDim2_new_ret = UDim2.new();
        local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
        TextLabel4.Position = UDim2_new_ret;
        TextLabel4.Size = UDim2_fromScale_ret;
        local UDim2_new_ret2 = UDim2.new();
        local UDim2_fromScale_ret2 = UDim2.fromScale(1, 1);
        TextLabel5.Position = UDim2_new_ret2;
        TextLabel5.Size = UDim2_fromScale_ret2;
        u40.ZIndex = 8;
        u41.ZIndex = 9;
        local v53;

        if width < 420 then
            local v54 = (TextLabel5.TextSize + 3) * 4;
            Frame6.Position = UDim2.fromOffset(0, height - v54);
            Frame6.Size = UDim2.fromOffset(width, v54);
            u40.Size = UDim2.fromOffset(width, u46.button);
            u40.Position = UDim2.fromOffset(math.round(width / 2), height - v54 - 6 - math.round(u46.button / 2));
            v53 = v54 + 6 + u46.button;
        else
            local math_round_ret5 = math.round(u46.text * 2.8);
            v53 = math.max(math_round_ret5, 40);
            local math_round_ret6 = math.round(width * 0.64);
            Frame6.Position = UDim2.fromOffset(0, height - v53);
            Frame6.Size = UDim2.fromOffset(math_round_ret6, v53);
            local v55 = width - math_round_ret6 - 8;
            u40.Size = UDim2.fromOffset(v55, (math.min(u46.button, v53 + 6)));
            u40.Position = UDim2.fromOffset(math_round_ret6 + 8 + math.round(v55 / 2), height - math.round(v53 / 2));
        end;

        local v56 = height - v52 - v53 - 8;

        if v56 >= u46.row * 2 + 12 then
            Frame6.Parent = Frame;
            Frame3.Parent = Frame;
            Frame3.Position = UDim2.fromOffset(0, 0);
            Frame3.Size = UDim2.fromOffset(width, v52 - 6);
            u35 = 0;
            ScrollingFrame.Position = UDim2.fromOffset(0, v52);
            ScrollingFrame.Size = UDim2.fromOffset(width + 4, (math.max(60, v56)));

            return;
        end;

        Frame3.Parent = ScrollingFrame;
        Frame3.Size = UDim2.fromOffset(width, v52 - 6);
        u35 = v52;
        Frame6.Parent = ScrollingFrame;
        Frame6.Size = UDim2.fromOffset(width - 10, (TextLabel5.TextSize + 3) * 3);
        local math_round_ret5 = math.round(width * 0.4);
        local math_min_ret = math.min(math_round_ret5, 220);
        u40.Size = UDim2.fromOffset(math_min_ret, u46.button);
        u40.Position = UDim2.fromOffset(width - 14 - math.round(math_min_ret / 2), height - 4 - math.round(u46.button / 2));
        ScrollingFrame.Position = UDim2.fromOffset(0, 0);
        ScrollingFrame.Size = UDim2.fromOffset(width + 4, height);
    end;

    local function claimedSet() -- Line: 363
        -- upvalues: u42 (ref)
        local v57 = {};

        if u42 and typeof(u42.claimed) == "table" then
            for _, v in ipairs(u42.claimed) do
                v57[v] = true;
            end;
        end;

        return v57;
    end;

    local u58 = nil;

    local function paintProgress() -- Line: 373
        -- upvalues: u42 (ref), TextLabel (copy), Frame5 (copy), TextLabel2 (copy), TextLabel3 (copy), Frame4 (copy), u36 (copy), grouped (ref), GhostLevels (ref)
        if not u42 or u42.loading then
            TextLabel.Text = "Lv ?";
            Frame5.Size = UDim2.fromOffset(0, 0);
            TextLabel2.Text = "Your ghost hunting records are loading...";
            TextLabel3.Text = "";

            return;
        end;

        local Offset = Frame4.Size.Y.Offset;
        local math_max_ret = math.max(0, u36.AbsoluteSize.X - 17);

        if math_max_ret <= 0 then
            math_max_ret = math.max(0, u36.Size.X.Offset - 17);
        end;

        TextLabel.Text = "Lv " .. tostring(u42.level);
        Frame5.Position = UDim2.fromOffset(7, 8);

        if (u42.need or 0) <= 0 then
            Frame5.Size = UDim2.fromOffset(math_max_ret, (math.max(0, Offset - 18)));
            TextLabel2.Text = "Top Ghost Hunter level!";
        else
            local math_clamp_ret = math.clamp(u42.into or 0, 0, u42.need);
            Frame5.Size = UDim2.fromOffset(math.round(math_max_ret * math_clamp_ret / u42.need), (math.max(0, Offset - 18)));
            TextLabel2.Text = string.format("%s / %s XP to level %d", grouped(math_clamp_ret), grouped(u42.need), u42.level + 1);
        end;

        local v59 = tonumber(u42.today) or 0;
        local v60 = tonumber(u42.resetIn) or 0;
        local math_floor_ret = math.floor(v60);
        local math_max_ret2 = math.max(0, math_floor_ret);
        local string_format_ret = string.format("%dh %dm", math_max_ret2 // 3600, math_max_ret2 % 3600 // 60);
        local v61;

        if v59 < GhostLevels.DAILY_HAUNT then
            v61 = string.format("Daily Haunt: double XP for %d more catches today.", GhostLevels.DAILY_HAUNT - v59);
        elseif GhostLevels.SOFT_CAP <= v59 then
            v61 = string.format("You\'ve caught %s ghosts today, so catch XP is halved for the next %s.", grouped(v59), string_format_ret);
        else
            v61 = string.format("Daily Haunt is used up for today. It comes back in %s.", string_format_ret);
        end;

        TextLabel3.Text = string.format("%s\nCaught %s ghosts, %s Golden.", v61, grouped(tonumber(u42.caught) or 0), grouped(tonumber(u42.golden) or 0));
    end;

    local function claim(p62: number) -- Line: 406
        -- upvalues: u43 (copy), u44 (ref), TextLabel5 (copy), TextLabel4 (copy), u29 (ref), u58 (ref)
        if u43[p62] or u44 then
            return;
        end;

        u43[p62] = true;
        TextLabel5.Text = "";
        TextLabel4.Visible = true;

        if u29 then
            u29:FireServer("Claim", p62);
        end;

        u58();
    end;

    u40.Activated:Connect(function() -- Line: 414
        -- upvalues: u44 (ref), u42 (ref), TextLabel5 (copy), TextLabel4 (copy), u29 (ref), u58 (ref)
        if u44 or (not u42 or u42.loading) then
            return;
        end;

        u44 = true;
        TextLabel5.Text = "";
        TextLabel4.Visible = true;

        if u29 then
            u29:FireServer("Claim", "all");
        end;

        u58();
    end);

    local function buildRow(u63: number, p64: table, p65: number) -- Line: 422
        -- upvalues: GhostLevels (ref), GameConsole (ref), ScrollingFrame (copy), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret5 (ref), u46 (ref), u42 (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), ItemAtlas (ref), GrowtopiaText (ref), grouped (ref), itemSlot (ref), Color3_new_ret (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret4 (ref), shrinkToFit (ref), u43 (copy), u44 (ref), Color3_fromRGB_ret10 (ref), ACCENT (ref), TextLabel5 (copy), TextLabel4 (copy), u29 (ref), u58 (ref)
        local v66 = GhostLevels.Reward(u63);
        assert(v66, "no reward");
        local v67 = #v66.milestone > 0;
        local v68;

        if v66.prize then
            v68 = Color3_fromRGB_ret7;
        elseif v67 then
            v68 = Color3_fromRGB_ret6;
        else
            v68 = Color3_fromRGB_ret5;
        end;

        local v69 = GameConsole.Box("ImageLabel", ScrollingFrame, "Level" .. u63, v68, 0);
        v69.LayoutOrder = p65;
        v69.Size = UDim2.new(1, -10, 0, u46.row);
        local v70 = u42 and not u42.loading and u63 <= u42.level;
        local v71 = p64[u63] == true;
        local math_round_ret = math.round(u46.text * 3.2);
        local head = u46.head;
        local v72;

        if v70 then
            v72 = Color3_fromRGB_ret3;
        else
            v72 = Color3_fromRGB_ret;
        end;

        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "Lv";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT;
        TextLabel6.Text = "Lv " .. u63;
        TextLabel6.TextSize = head;
        TextLabel6.TextColor3 = v72;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel6.ZIndex = 3;
        TextLabel6.Parent = v69;
        InventoryChrome.Shadow(TextLabel6);
        TextLabel6.Position = UDim2.fromOffset(14, 0);
        TextLabel6.Size = UDim2.new(0, math_round_ret, 1, -4);
        local v73 = u46.row - 24;
        local math_round_ret2 = math.round(u46.button * 2.3);
        local math_max_ret = math.max(96, math_round_ret2);
        local v74 = math_round_ret + 14 + 2;
        local v75 = u46.inner - 10 - v74 - math_max_ret - 24;
        local v76 = {};

        for _, v in ipairs(v66.milestone) do
            table.insert(v76, v);
        end;

        for i, v in ipairs(v66.items) do
            if not table.find(v66.milestone, v) then
                table.insert(v76, v);
            end;

            if i == 1 then
                table.insert(v76, {
                    id = GhostLevels.GEMS,
                    count = v66.gems
                });
            end;
        end;

        local v77;

        if #v66.milestone > 0 then
            local v78 = {};

            for _, v in ipairs(v66.milestone) do
                local v79 = ItemAtlas[v.id];

                if v79 then
                    local v80 = GrowtopiaText.Strip(v79.name);

                    if v.trophy then
                        table.insert(v78, string.format("%s trophy, %d lb", v80, v.count));
                    else
                        local v81 = v.count <= 1 and "" or grouped(v.count) .. " ";
                        table.insert(v78, v81 .. v80);
                    end;
                end;
            end;

            v77 = table.concat(v78, ", ");
        else
            v77 = nil;
        end;

        local v82 = not v77 and 0 or math.round(u46.text * 7.5);
        local math_floor_ret = math.floor((v75 - v82 + 6) / (v73 + 6));
        local math_max_ret2 = math.max(1, math_floor_ret);
        local v83;

        if math_max_ret2 < #v76 then
            v83 = math.max(1, math_max_ret2 - 1);
        else
            v83 = #v76;
        end;

        local v84 = #v76 - v83;

        for i, v in ipairs(v76) do
            if v83 < i then
                break;
            end;

            local v85 = itemSlot(v69, v.id, v.count, v73, (math.max(11, u46.text - 4)));
            v85.Position = UDim2.fromOffset(v74, 10);

            if v84 > 0 and math_max_ret2 < 2 then
                local math_max_ret3 = math.max(11, u46.text - 3);
                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "More";
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT;
                TextLabel7.Text = "+" .. v84;
                TextLabel7.TextSize = math_max_ret3;
                TextLabel7.TextColor3 = Color3_new_ret;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel7.ZIndex = 3;
                TextLabel7.Parent = v85;
                InventoryChrome.Shadow(TextLabel7);
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel7.Position = UDim2.fromOffset(0, 2);
                TextLabel7.Size = UDim2.fromOffset(v73 - 6, v73 - 8);
                TextLabel7.ZIndex = 6;
            end;

            v74 = v74 + (v73 + 6);
        end;

        if v84 > 0 and math_max_ret2 >= 2 then
            local v86 = GameConsole.Box("ImageLabel", v69, "More", Color3_fromRGB_ret9, 0);
            v86.Size = UDim2.fromOffset(v73, v73);
            v86.Position = UDim2.fromOffset(v74, 10);
            v86.ZIndex = 3;

            for _, child in ipairs(v86:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.ZIndex = 3;
                end;
            end;

            local math_max_ret3 = math.max(12, u46.text - 1);
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Count";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = "+" .. v84;
            TextLabel7.TextSize = math_max_ret3;
            TextLabel7.TextColor3 = Color3_new_ret;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.ZIndex = 3;
            TextLabel7.Parent = v86;
            InventoryChrome.Shadow(TextLabel7);
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel7.Size = UDim2.fromOffset(v73 - 4, v73 - 4);
            TextLabel7.ZIndex = 5;
            v74 = v74 + (v73 + 6);
        end;

        if v77 then
            local math_max_ret3 = math.max(12, u46.text - 3);
            local v87;

            if v66.prize then
                v87 = Color3_fromRGB_ret4;
            else
                v87 = Color3_fromRGB_ret3;
            end;

            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Extra";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = v77;
            TextLabel7.TextSize = math_max_ret3;
            TextLabel7.TextColor3 = v87;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.ZIndex = 3;
            TextLabel7.Parent = v69;
            InventoryChrome.Shadow(TextLabel7);
            TextLabel7.TextWrapped = true;
            TextLabel7.TextTruncate = Enum.TextTruncate.None;
            TextLabel7.Position = UDim2.fromOffset(v74 + 2, 0);
            TextLabel7.Size = UDim2.new(0, math.max(40, u46.inner - 10 - v74 - math_max_ret - 26), 1, -4);
            shrinkToFit(TextLabel7, (math.max(12, u46.text - 3)));
        end;

        if v71 then
            local text2 = u46.text;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "State";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = "Claimed";
            TextLabel7.TextSize = text2;
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.ZIndex = 3;
            TextLabel7.Parent = v69;
            InventoryChrome.Shadow(TextLabel7);
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel7.AnchorPoint = Vector2.new(1, 0);
            TextLabel7.Position = UDim2.new(1, -18, 0, 0);
            TextLabel7.Size = UDim2.new(0, math_max_ret, 1, -4);

            return v69;
        end;

        if v70 then
            local v88 = u43[u63] or u44;
            local v89;

            if v88 then
                v89 = Color3_fromRGB_ret10;
            else
                v89 = ACCENT;
            end;

            local v90, v91 = GameConsole.PixelButton(v69, "Claim", v89);
            v91.Text = v88 and "..." or "Claim";
            v91.TextSize = u46.text + 1;
            local CaptionShadow3 = v90:FindFirstChild("CaptionShadow");

            if CaptionShadow3 then
                CaptionShadow3.Visible = v88 == true;
            end;

            v90.AnchorPoint = Vector2.new(0.5, 0.5);
            v90.Size = UDim2.fromOffset(math_max_ret, (math.min(u46.button, u46.row - 16)));
            v90.Position = UDim2.new(1, -18 - math.round(math_max_ret / 2), 0.5, -1);
            v90.ZIndex = 4;
            v90.Activated:Connect(function() -- Line: 524
                -- upvalues: u63 (copy), u43 (ref), u44 (ref), TextLabel5 (ref), TextLabel4 (ref), u29 (ref), u58 (ref)
                local v92 = u63;

                if not u43[v92] then
                    if u44 then
                        return;
                    end;

                    u43[v92] = true;
                    TextLabel5.Text = "";
                    TextLabel4.Visible = true;

                    if u29 then
                        u29:FireServer("Claim", v92);
                    end;

                    u58();
                end;
            end);

            return v69;
        end;

        local math_max_ret3 = math.max(12, u46.text - 2);
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "State";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT;
        TextLabel7.Text = "Reach Lv " .. u63;
        TextLabel7.TextSize = math_max_ret3;
        TextLabel7.TextColor3 = Color3_fromRGB_ret;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel7.ZIndex = 3;
        TextLabel7.Parent = v69;
        InventoryChrome.Shadow(TextLabel7);
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel7.AnchorPoint = Vector2.new(1, 0);
        TextLabel7.Position = UDim2.new(1, -18, 0, 0);
        TextLabel7.Size = UDim2.new(0, math_max_ret, 1, -4);

        return v69;
    end;

    u58 = function(p93: boolean?) -- Line: 535
        -- upvalues: paintProgress (copy), ScrollingFrame (copy), UIListLayout (copy), Frame3 (copy), Frame6 (copy), u47 (copy), u42 (ref), u40 (copy), GhostLevels (ref), buildRow (copy), u44 (ref), InventoryChrome (ref), u41 (copy), u46 (ref), u35 (ref)
        paintProgress();
        local CanvasPosition = ScrollingFrame.CanvasPosition;

        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child ~= UIListLayout and (child ~= Frame3 and child ~= Frame6) then
                child:Destroy();
            end;
        end;

        table.clear(u47);

        if not u42 or u42.loading then
            u40.Visible = false;

            return;
        end;

        local v94 = {};

        if u42 and typeof(u42.claimed) == "table" then
            for _, v in ipairs(u42.claimed) do
                v94[v] = true;
            end;
        end;

        local v95 = GhostLevels.Claimable(u42.level, v94);
        local v96 = 0;
        local v97 = nil;

        for i = GhostLevels.FIRST_REWARD, GhostLevels.MAX do
            v96 = v96 + 1;
            u47[i] = buildRow(i, v94, v96);
            local v98;

            if v97 or (i > u42.level or v94[i]) then
                v98 = i;
            else
                v97 = v96;
                v98 = i;
            end;
        end;

        local v99 = v97 or math.max(1, u42.level - GhostLevels.FIRST_REWARD + 1);
        u40.Visible = #v95 >= 2 and true or u44;
        local v100;

        if u44 then
            v100 = InventoryChrome.ButtonColors.Disabled;
        else
            v100 = InventoryChrome.ButtonColors.Primary;
        end;

        u40.ImageColor3 = v100;
        u41.Text = u44 and "..." or string.format("Claim all (%d)", #v95);

        if p93 then
            local v101 = math.max(0, (v99 or 1) - 2) * (u46.row + 6);
            CanvasPosition = Vector2.new(0, v101 <= 0 and 0 or u35 + v101);
        end;

        task.defer(function() -- Line: 565
            -- upvalues: ScrollingFrame (ref), CanvasPosition (ref)
            ScrollingFrame.CanvasPosition = CanvasPosition;
        end);
    end;

    local function waiting() -- Line: 568
        -- upvalues: u27 (copy), GhostLevels (ref)
        local Attribute = u27:GetAttribute(GhostLevels.WAITING_ATTRIBUTE);

        if typeof(Attribute) ~= "number" then
            return 0;
        end;

        local math_floor_ret = math.floor(Attribute);

        return math.max(0, math_floor_ret);
    end;

    local function refresh() -- Line: 573
        -- upvalues: u45 (ref), u29 (ref)
        u45 = os.clock();

        if u29 then
            u29:FireServer("Track", nil);
        end;
    end;

    local function paintSkillsButton() -- Line: 579
        -- upvalues: u34 (copy), u38 (copy), u37 (copy), InventoryChrome (ref)
        local v102 = u34.PointsLeft();
        u38.Text = v102 <= 0 and "Traces" or string.format("Traces (%d)", v102);
        local v103;

        if v102 > 0 then
            v103 = InventoryChrome.ButtonColors.Primary;
        else
            v103 = InventoryChrome.ButtonColors.Secondary;
        end;

        u37.ImageColor3 = v103;
    end;

    local function openSkills() -- Line: 585
        -- upvalues: u33 (ref), Frame2 (copy), u28 (copy), u34 (copy), u38 (copy), u37 (copy), InventoryChrome (ref), Frame (copy)
        if u33 then
            return;
        end;

        u33 = true;
        Frame2.Visible = true;

        if u28.openOverlay then
            u28.openOverlay(function(p104: table) -- Line: 590
                -- upvalues: u34 (ref)
                u34.Layout(p104);
            end, function() -- Line: 592
                -- upvalues: u33 (ref), Frame2 (ref), u34 (ref), u38 (ref), u37 (ref), InventoryChrome (ref)
                u33 = false;
                Frame2.Visible = false;
                local v105 = u34.PointsLeft();
                u38.Text = v105 <= 0 and "Traces" or string.format("Traces (%d)", v105);
                local v106;

                if v105 > 0 then
                    v106 = InventoryChrome.ButtonColors.Primary;
                else
                    v106 = InventoryChrome.ButtonColors.Secondary;
                end;

                u37.ImageColor3 = v106;
            end);

            return;
        end;

        Frame.Visible = false;
    end;

    u37.Activated:Connect(openSkills);

    local function onTrack(p107) -- Line: 604
        -- upvalues: u42 (ref), u34 (copy), u38 (copy), u37 (copy), InventoryChrome (ref), u45 (ref), u28 (copy), openSkills (copy), u58 (ref)
        if typeof(p107) ~= "table" then
            return;
        end;

        local v108 = not u42 or u42.loading;
        u42 = p107;
        u34.Update(p107);
        local v109 = u34.PointsLeft();
        u38.Text = v109 <= 0 and "Traces" or string.format("Traces (%d)", v109);
        local v110;

        if v109 > 0 then
            v110 = InventoryChrome.ButtonColors.Primary;
        else
            v110 = InventoryChrome.ButtonColors.Secondary;
        end;

        u37.ImageColor3 = v110;
        local v111 = os.clock() - u45 < 5;

        if p107.open and v111 then
            u45 = 0;
        end;

        if p107.open and not v111 then
            u28.open("ghost");

            if p107.view == "skills" then
                openSkills();

                return;
            end;

            if u28.shown() then
                u58(true);
            end;
        elseif u28.shown() then
            u58(v108 == true);
        end;
    end;

    local function onClaimed(p112) -- Line: 625
        -- upvalues: u44 (ref), u43 (copy), TextLabel5 (copy), TextLabel4 (copy), GameAudio (ref), u28 (copy), u58 (ref), u47 (copy), GameConsole (ref), ImageLabel (copy)
        if typeof(p112) ~= "table" then
            return;
        end;

        local which = p112.which;

        if which == "all" then
            u44 = false;
        elseif typeof(which) == "number" then
            u43[which] = nil;
        end;

        if p112.ok then
            local message = p112.message;
            local v113 = (typeof(message) ~= "string" or message == "Claimed!") and "" or message;
            TextLabel5.Text = v113;
            TextLabel4.Visible = v113 == "";
            GameAudio.Play("SpliceSuccess");
        else
            local v114 = typeof(p112.message) ~= "string" and "That didn\'t work. Try again." or p112.message;
            TextLabel5.Text = v114;
            TextLabel4.Visible = v114 == "";
            GameAudio.Play("PunchLocked");
        end;

        if u28.shown() then
            u58();
            local v115;

            if typeof(which) == "number" then
                v115 = u47[which];
            else
                v115 = nil;
            end;

            if v115 then
                v115 = v115:FindFirstChild("State");
            end;

            if p112.ok and v115 then
                GameConsole.Pop(v115, 1.3);
            end;

            if p112.ok and which == "all" then
                GameConsole.Pop(ImageLabel, 1.2);
            end;
        end;
    end;

    local function firstButton() -- Line: 648
        -- upvalues: u40 (copy), GhostLevels (ref), u47 (copy)
        if u40.Visible then
            return u40;
        end;

        for i = GhostLevels.FIRST_REWARD, GhostLevels.MAX do
            local v116 = u47[i];

            if v116 then
                v116 = v116:FindFirstChild("Claim");
            end;

            if v116 then
                return v116;
            end;

            local _ = i;
        end;

        return nil;
    end;

    task.spawn(function() -- Line: 659
        -- upvalues: ReplicatedStorage (ref), u29 (ref), onTrack (copy), onClaimed (copy), u34 (copy), u28 (copy), u45 (ref)
        local GhostHunter = ReplicatedStorage:WaitForChild("Events"):WaitForChild("GhostHunter", 120);

        if not (GhostHunter and GhostHunter:IsA("RemoteEvent")) then
            return;
        end;

        u29 = GhostHunter;
        GhostHunter.OnClientEvent:Connect(function(p117, p118) -- Line: 663
            -- upvalues: onTrack (ref), onClaimed (ref), u34 (ref)
            if p117 == "Track" then
                onTrack(p118);

                return;
            end;

            if p117 == "Claimed" then
                onClaimed(p118);

                return;
            end;

            if p117 == "Learned" then
                u34.Learned(p118);

                return;
            end;

            if p117 == "Respecced" then
                u34.Respecced(p118);
            end;
        end);

        if u28.shown() then
            u45 = os.clock();

            if u29 then
                u29:FireServer("Track", nil);
            end;
        end;
    end);
    u27:GetAttributeChangedSignal(GhostLevels.WAITING_ATTRIBUTE):Connect(function() -- Line: 676
        -- upvalues: u28 (copy), u44 (ref), u43 (copy), u45 (ref), u29 (ref)
        u28.changed();

        if u28.shown() and (not u44 and next(u43) == nil) then
            u45 = os.clock();

            if u29 then
                u29:FireServer("Track", nil);
            end;
        end;
    end);

    return {
        Layout = place,

        Render = function(p119: boolean?) -- Line: 684, Name: Render
            -- upvalues: u58 (ref)
            u58(p119);
        end,

        Show = function() -- Line: 685, Name: Show
            -- upvalues: TextLabel5 (copy), TextLabel4 (copy), u34 (copy), u38 (copy), u37 (copy), InventoryChrome (ref), u58 (ref)
            TextLabel5.Text = "";
            TextLabel4.Visible = true;
            local v120 = u34.PointsLeft();
            u38.Text = v120 <= 0 and "Traces" or string.format("Traces (%d)", v120);
            local v121;

            if v120 > 0 then
                v121 = InventoryChrome.ButtonColors.Primary;
            else
                v121 = InventoryChrome.ButtonColors.Secondary;
            end;

            u37.ImageColor3 = v121;
            u58(true);
        end,

        Refresh = refresh,
        Waiting = waiting,

        Focus = function() -- Line: 692, Name: Focus
            -- upvalues: u33 (ref), u34 (copy), firstButton (copy), u37 (copy)
            if u33 then
                return u34.Focus();
            end;

            return firstButton() or u37;
        end
    };
end;

return v1;