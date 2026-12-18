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
local ChefLevels = require(script_Parent.ChefLevels);
local v1 = {};
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(176, 210, 224);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 236, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 214, 130);
local Color3_fromRGB_ret4 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret5 = Color3.fromRGB(56, 146, 178);
local Color3_fromRGB_ret6 = Color3.fromRGB(92, 78, 40);
local Color3_fromRGB_ret7 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret8 = Color3.fromRGB(50, 138, 170);
local Color3_fromRGB_ret9 = Color3.fromRGB(96, 120, 132);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret10 = Color3.fromRGB(19, 38, 12);

local function grouped(p2: number) -- Line: 51
    return string.format("%d", (math.floor(p2))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function blank(p3: userdata, p4: string) -- Line: 56
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p3;

    return Frame;
end;

local function text(p5: userdata, p6: string, p7: string, p8: number, p9, p10: boolean?) -- Line: 65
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

local function slotCount(p11: number, p12: number) -- Line: 82
    -- upvalues: grouped (copy)
    if p12 >= 34 or p11 < 1000 then
        return grouped(p11);
    end;

    local v13 = p11 / 1000;
    local v14;

    if v13 == math.floor(v13) then
        v14 = string.format("%d", v13);
    else
        v14 = string.format("%.1f", v13);
    end;

    return v14 .. "k";
end;

local function itemSlot(p15: userdata, p16: number, p17: number, p18: number, p19: number) -- Line: 91
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret8 (copy), ItemAtlas (copy), ItemIcon (copy), slotCount (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy)
    local v20 = GameConsole.Box("ImageLabel", p15, "Item" .. p16, Color3_fromRGB_ret8, 0);
    v20.Size = UDim2.fromOffset(p18, p18);
    v20.ZIndex = 3;

    for _, child in ipairs(v20:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 3;
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = v20;
    local math_round_ret = math.round(p18 * 0.18);
    Frame.Position = UDim2.fromOffset(math_round_ret - 1, math_round_ret - 2);
    Frame.Size = UDim2.fromOffset(p18 - math_round_ret * 2, p18 - math_round_ret * 2);
    Frame.ZIndex = 4;
    local v21 = ItemAtlas[p16];

    if v21 then
        ItemIcon.Draw(Frame, v21, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 4;
        end;
    end;

    if p17 > 1 then
        local v22 = slotCount(p17, p18);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Count";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = v22;
        TextLabel.TextSize = p19;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 3;
        TextLabel.Parent = v20;
        InventoryChrome.Shadow(TextLabel);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.AnchorPoint = Vector2.new(1, 1);
        TextLabel.Position = UDim2.new(1, -3, 1, -3);
        TextLabel.Size = UDim2.fromOffset(math.max(p18 - 8, p18 * 2), p18 - 8);
        TextLabel.ZIndex = 5;
    end;

    return v20;
end;

function v1.mount(u23: userdata, u24: userdata, u25: table) -- Line: 124
    -- upvalues: AssetImages (copy), ACCENT (copy), Color3_fromRGB_ret10 (copy), FONT (copy), GameConsole (copy), Color3_fromRGB_ret7 (copy), Color3_new_ret (copy), InventoryChrome (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), grouped (copy), ChefLevels (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), ItemAtlas (copy), GrowtopiaText (copy), itemSlot (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), GameAudio (copy), ReplicatedStorage (copy)
    local u26 = nil;

    local function send(p27: string, p28: any) -- Line: 126
        -- upvalues: u26 (ref)
        if u26 then
            u26:FireServer(p27, p28);
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Progress";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u23;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Level";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = ACCENT;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Lv 1";
    TextLabel.TextSize = 16;
    TextLabel.TextColor3 = Color3_fromRGB_ret10;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = ImageLabel;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Position = UDim2.fromOffset(-1, -2);
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.ZIndex = 4;
    local u29 = GameConsole.Box("ImageLabel", Frame, "Meter", Color3_fromRGB_ret7, 0);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Done";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u29;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = ACCENT;
    Frame2.ZIndex = 2;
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
    TextLabel2.Parent = u29;
    InventoryChrome.Shadow(TextLabel2);
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.ZIndex = 4;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Stats";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT;
    TextLabel3.Text = "";
    TextLabel3.TextSize = 13;
    TextLabel3.TextColor3 = Color3_fromRGB_ret2;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 3;
    TextLabel3.Parent = u23;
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
    ScrollingFrame.Parent = u23;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = ScrollingFrame;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Foot";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u23;
    Frame3.LayoutOrder = 1000000;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Note";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT;
    TextLabel4.Text = "Cook dishes to earn Chef XP: longer recipes and better quality earn more. Ingredients from rewards can be cooked and traded; the other items are bound to your account.";
    TextLabel4.TextSize = 12;
    TextLabel4.TextColor3 = Color3_fromRGB_ret;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 3;
    TextLabel4.Parent = Frame3;
    InventoryChrome.Shadow(TextLabel4);
    TextLabel4.TextWrapped = true;
    TextLabel4.TextTruncate = Enum.TextTruncate.None;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Status";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT;
    TextLabel5.Text = "";
    TextLabel5.TextSize = 13;
    TextLabel5.TextColor3 = Color3_fromRGB_ret3;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel5.ZIndex = 3;
    TextLabel5.Parent = Frame3;
    InventoryChrome.Shadow(TextLabel5);
    TextLabel5.TextWrapped = true;
    TextLabel5.TextTruncate = Enum.TextTruncate.None;

    local function setStatus(p30: string) -- Line: 184
        -- upvalues: TextLabel5 (copy), TextLabel4 (copy)
        TextLabel5.Text = p30;
        TextLabel4.Visible = p30 == "";
    end;

    local u31, u32 = GameConsole.PixelButton(u23, "ClaimAll", ACCENT);
    u31.ZIndex = 8;
    u32.ZIndex = 9;
    local CaptionShadow = u31:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    u31.AnchorPoint = Vector2.new(0.5, 0.5);
    u31.Visible = false;
    local u33 = nil;
    local u34 = {};
    local u35 = false;
    local u36 = 0;
    local u37 = {
        text = 16,
        head = 19,
        button = 42,
        row = 64,
        inner = 600
    };
    local u38 = {};

    local function place(p39: table) -- Line: 204
        -- upvalues: u37 (ref), Frame (copy), ImageLabel (copy), TextLabel (copy), u29 (copy), TextLabel2 (copy), TextLabel3 (copy), TextLabel4 (copy), TextLabel5 (copy), u32 (copy), Frame3 (copy), ScrollingFrame (copy), u31 (copy), u23 (copy)
        local width = p39.width;
        local height = p39.height;
        local v40 = height < 360;
        local v41 = {
            text = p39.text,
            head = p39.head,
            button = p39.button
        };
        local math_round_ret = math.round(p39.text * (v40 and 3.2 or 3.6));
        v41.row = math.clamp(math_round_ret, 46, 68);
        v41.inner = width;
        u37 = v41;
        local math_round_ret2 = math.round(u37.text * (v40 and 1.9 or 2));
        local math_max_ret = math.max(v40 and 28 or 30, math_round_ret2);
        local math_round_ret3 = math.round(u37.text * 4);
        Frame.Position = UDim2.fromOffset(0, 0);
        Frame.Size = UDim2.fromOffset(width, math_max_ret);
        ImageLabel.Size = UDim2.fromOffset(math_round_ret3, math_max_ret);
        TextLabel.TextSize = u37.text;
        u29.Position = UDim2.fromOffset(math_round_ret3 + 8, 0);
        u29.Size = UDim2.new(1, -math_round_ret3 - 8, 1, 0);
        TextLabel2.Position = UDim2.fromOffset(7, 6);
        TextLabel2.Size = UDim2.new(1, -17, 1, -16);
        TextLabel2.TextSize = math.max(12, u37.text - 2);
        local v42 = math_max_ret + (v40 and 4 or 6);
        local v43 = (math.max(11, u37.text - 3) + 4) * 2;
        TextLabel3.Position = UDim2.fromOffset(0, v42);
        TextLabel3.Size = UDim2.fromOffset(width, v43);
        TextLabel3.TextSize = math.max(11, u37.text - 3);
        local v44 = v42 + v43 + (v40 and 4 or 6);
        TextLabel4.TextSize = math.max(11, u37.text - 4);
        TextLabel5.TextSize = math.max(12, u37.text - 3);
        u32.TextSize = u37.text;
        local UDim2_new_ret = UDim2.new();
        local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
        TextLabel4.Position = UDim2_new_ret;
        TextLabel4.Size = UDim2_fromScale_ret;
        local UDim2_new_ret2 = UDim2.new();
        local UDim2_fromScale_ret2 = UDim2.fromScale(1, 1);
        TextLabel5.Position = UDim2_new_ret2;
        TextLabel5.Size = UDim2_fromScale_ret2;

        if not v40 then
            Frame3.Parent = u23;
            local v45;

            if width < 420 then
                local v46 = (TextLabel5.TextSize + 3) * 4;
                Frame3.Position = UDim2.fromOffset(0, height - v46);
                Frame3.Size = UDim2.fromOffset(width, v46);
                u31.Size = UDim2.fromOffset(width, u37.button);
                u31.Position = UDim2.fromOffset(math.round(width / 2), height - v46 - 6 - math.round(u37.button / 2));
                v45 = v46 + 6 + u37.button;
            else
                local math_round_ret4 = math.round(u37.text * 2.8);
                v45 = math.max(math_round_ret4, 40);
                local math_round_ret5 = math.round(width * 0.64);
                Frame3.Position = UDim2.fromOffset(0, height - v45);
                Frame3.Size = UDim2.fromOffset(math_round_ret5, v45);
                local v47 = width - math_round_ret5 - 8;
                u31.Size = UDim2.fromOffset(v47, (math.min(u37.button, v45 + 6)));
                u31.Position = UDim2.fromOffset(math_round_ret5 + 8 + math.round(v47 / 2), height - math.round(v45 / 2));
            end;

            ScrollingFrame.Position = UDim2.fromOffset(0, v44);
            ScrollingFrame.Size = UDim2.fromOffset(width + 4, (math.max(60, height - v44 - v45 - 8)));

            return;
        end;

        Frame3.Parent = ScrollingFrame;
        Frame3.Size = UDim2.fromOffset(width - 10, (TextLabel5.TextSize + 3) * 3);
        local math_round_ret4 = math.round(width * 0.42);
        local math_min_ret = math.min(math_round_ret4, 210);
        u31.Size = UDim2.fromOffset(math_min_ret, (math.min(u37.button, 40)));
        u31.Position = UDim2.fromOffset(width - 14 - math.round(math_min_ret / 2), height - 4 - math.round(u31.Size.Y.Offset / 2));
        ScrollingFrame.Position = UDim2.fromOffset(0, v44);
        ScrollingFrame.Size = UDim2.fromOffset(width + 4, (math.max(80, height - v44)));
    end;

    local function claimedSet() -- Line: 270
        -- upvalues: u33 (ref)
        local v48 = {};

        if u33 and typeof(u33.claimed) == "table" then
            for _, v in ipairs(u33.claimed) do
                v48[v] = true;
            end;
        end;

        return v48;
    end;

    local u49 = nil;

    local function paintProgress() -- Line: 280
        -- upvalues: u33 (ref), TextLabel (copy), Frame2 (copy), TextLabel2 (copy), TextLabel3 (copy), Frame (copy), u29 (copy), u37 (ref), grouped (ref)
        if not u33 or u33.loading then
            TextLabel.Text = "Lv ?";
            Frame2.Size = UDim2.fromOffset(0, 0);
            TextLabel2.Text = "Your chef records are loading...";
            TextLabel3.Text = "";

            return;
        end;

        local Offset = Frame.Size.Y.Offset;
        local math_max_ret = math.max(0, u29.AbsoluteSize.X - 17);

        if math_max_ret <= 0 then
            math_max_ret = u37.inner - math.round(u37.text * 4.2) - 8 - 17;
        end;

        TextLabel.Text = "Lv " .. tostring(u33.level);
        Frame2.Position = UDim2.fromOffset(7, 8);

        if (u33.need or 0) <= 0 then
            Frame2.Size = UDim2.fromOffset(math_max_ret, (math.max(0, Offset - 18)));
            TextLabel2.Text = "Top Chef level!";
        else
            local math_clamp_ret = math.clamp(u33.into or 0, 0, u33.need);
            Frame2.Size = UDim2.fromOffset(math.round(math_max_ret * math_clamp_ret / u33.need), (math.max(0, Offset - 18)));
            TextLabel2.Text = string.format("%s / %s XP to level %d", grouped(math_clamp_ret), grouped(u33.need), u33.level + 1);
        end;

        local v50 = {};

        if (u33.touch or 0) > 0 then
            table.insert(v50, string.format("Chef\'s Touch +%d%% quality", u33.touch));
        end;

        if (u33.second or 0) > 0 then
            local string_format = string.format;
            local math_round_ret = math.round(u33.second * 100);
            table.insert(v50, string_format("Second Helping %d%%", math_round_ret));
        end;

        local v51 = (u33.fresh or 0) <= 0 and "Fresh Kitchen used up for today" or string.format("Fresh Kitchen: double XP for %d more dishes today", u33.fresh);
        TextLabel3.Text = string.format("%s. %s dishes cooked, %d recipes known%s", v51, grouped(u33.dishes or 0), u33.recipes or 0, #v50 <= 0 and "." or ". Perks: " .. table.concat(v50, ", ") .. ".");
    end;

    local function claim(p52: number) -- Line: 310
        -- upvalues: u34 (copy), u35 (ref), TextLabel5 (copy), TextLabel4 (copy), u26 (ref), u49 (ref)
        if u34[p52] or u35 then
            return;
        end;

        u34[p52] = true;
        TextLabel5.Text = "";
        TextLabel4.Visible = true;

        if u26 then
            u26:FireServer("ChefClaim", p52);
        end;

        u49();
    end;

    u31.Activated:Connect(function() -- Line: 318
        -- upvalues: u35 (ref), u33 (ref), TextLabel5 (copy), TextLabel4 (copy), u26 (ref), u49 (ref)
        if u35 or (not u33 or u33.loading) then
            return;
        end;

        u35 = true;
        TextLabel5.Text = "";
        TextLabel4.Visible = true;

        if u26 then
            u26:FireServer("ChefClaim", "all");
        end;

        u49();
    end);

    local function buildRow(u53: number, p54: table, p55: number) -- Line: 326
        -- upvalues: ChefLevels (ref), GameConsole (ref), ScrollingFrame (copy), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret4 (ref), u37 (ref), u33 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), ItemAtlas (ref), grouped (ref), GrowtopiaText (ref), itemSlot (ref), Color3_new_ret (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret3 (ref), u34 (copy), u35 (ref), Color3_fromRGB_ret9 (ref), ACCENT (ref), TextLabel5 (copy), TextLabel4 (copy), u26 (ref), u49 (ref)
        local v56 = ChefLevels.Reward(u53);
        assert(v56, "no reward");
        local v57 = #v56.milestone > 0 and true or v56.perk ~= nil;
        local v58;

        if v56.title ~= nil and true or u53 == ChefLevels.MAX then
            v58 = Color3_fromRGB_ret6;
        elseif v57 then
            v58 = Color3_fromRGB_ret5;
        else
            v58 = Color3_fromRGB_ret4;
        end;

        local v59 = GameConsole.Box("ImageLabel", ScrollingFrame, "Level" .. u53, v58, 0);
        v59.LayoutOrder = p55;
        v59.Size = UDim2.new(1, -10, 0, u37.row);
        local v60 = u33 and not u33.loading and u53 <= u33.level;
        local v61 = p54[u53] == true;
        local math_round_ret = math.round(u37.text * 3.2);
        local head = u37.head;
        local v62;

        if v60 then
            v62 = Color3_fromRGB_ret2;
        else
            v62 = Color3_fromRGB_ret;
        end;

        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "Lv";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT;
        TextLabel6.Text = "Lv " .. u53;
        TextLabel6.TextSize = head;
        TextLabel6.TextColor3 = v62;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel6.ZIndex = 3;
        TextLabel6.Parent = v59;
        InventoryChrome.Shadow(TextLabel6);
        TextLabel6.Position = UDim2.fromOffset(14, 0);
        TextLabel6.Size = UDim2.new(0, math_round_ret, 1, -4);
        local v63 = u37.row - 24;
        local math_round_ret2 = math.round(u37.button * 2.3);
        local math_max_ret = math.max(96, math_round_ret2);
        local v64 = math_round_ret + 14 + 2;
        local v65 = u37.inner - 10 - v64 - math_max_ret - 24;
        local v66 = {};

        for _, v in ipairs(v56.milestone) do
            table.insert(v66, v);
        end;

        for _, v in ipairs(v56.items) do
            if not table.find(v56.milestone, v) then
                table.insert(v66, v);
            end;
        end;

        local v67;

        if v56.title then
            v67 = "the \'" .. v56.title .. "\' title";
        else
            v67 = v56.perk;
        end;

        if not v67 and #v56.milestone > 0 then
            local v68 = {};

            for _, v in ipairs(v56.milestone) do
                local v69 = ItemAtlas[v.id];

                if v69 then
                    local v70 = (v.count <= 1 and "" or grouped(v.count) .. " ") .. GrowtopiaText.Strip(v69.name);
                    table.insert(v68, v70);
                end;
            end;

            v67 = table.concat(v68, ", ");
        end;

        local v71 = not v67 and 0 or math.round(u37.text * 7.5);
        local math_floor_ret = math.floor((v65 - v71 + 6) / (v63 + 6));
        local math_max_ret2 = math.max(1, math_floor_ret);
        local v72;

        if math_max_ret2 < #v66 then
            v72 = math.max(1, math_max_ret2 - 1);
        else
            v72 = #v66;
        end;

        local v73 = #v66 - v72;

        for i, v in ipairs(v66) do
            if v72 < i then
                break;
            end;

            local v74 = itemSlot(v59, v.id, v.count, v63, (math.max(11, u37.text - 4)));
            v74.Position = UDim2.fromOffset(v64, 10);

            if v73 > 0 and math_max_ret2 < 2 then
                local math_max_ret3 = math.max(11, u37.text - 3);
                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "More";
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT;
                TextLabel7.Text = "+" .. v73;
                TextLabel7.TextSize = math_max_ret3;
                TextLabel7.TextColor3 = Color3_new_ret;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel7.ZIndex = 3;
                TextLabel7.Parent = v74;
                InventoryChrome.Shadow(TextLabel7);
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel7.Position = UDim2.fromOffset(0, 2);
                TextLabel7.Size = UDim2.fromOffset(v63 - 6, v63 - 8);
                TextLabel7.ZIndex = 6;
            end;

            v64 = v64 + (v63 + 6);
        end;

        if v73 > 0 and math_max_ret2 >= 2 then
            local v75 = GameConsole.Box("ImageLabel", v59, "More", Color3_fromRGB_ret8, 0);
            v75.Size = UDim2.fromOffset(v63, v63);
            v75.Position = UDim2.fromOffset(v64, 10);
            v75.ZIndex = 3;

            for _, child in ipairs(v75:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.ZIndex = 3;
                end;
            end;

            local math_max_ret3 = math.max(12, u37.text - 1);
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Count";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = "+" .. v73;
            TextLabel7.TextSize = math_max_ret3;
            TextLabel7.TextColor3 = Color3_new_ret;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.ZIndex = 3;
            TextLabel7.Parent = v75;
            InventoryChrome.Shadow(TextLabel7);
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel7.Size = UDim2.fromOffset(v63 - 4, v63 - 4);
            TextLabel7.ZIndex = 5;
            v64 = v64 + (v63 + 6);
        end;

        if v67 then
            local math_max_ret3 = math.max(12, u37.text - 3);
            local v76;

            if v56.title then
                v76 = Color3_fromRGB_ret3;
            else
                v76 = Color3_fromRGB_ret2;
            end;

            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Extra";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = v67;
            TextLabel7.TextSize = math_max_ret3;
            TextLabel7.TextColor3 = v76;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.ZIndex = 3;
            TextLabel7.Parent = v59;
            InventoryChrome.Shadow(TextLabel7);
            TextLabel7.TextWrapped = true;
            TextLabel7.TextTruncate = Enum.TextTruncate.None;
            TextLabel7.Position = UDim2.fromOffset(v64 + 2, 0);
            TextLabel7.Size = UDim2.new(0, math.max(40, u37.inner - 10 - v64 - math_max_ret - 26), 1, -4);
        end;

        if v61 then
            local text2 = u37.text;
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
            TextLabel7.Parent = v59;
            InventoryChrome.Shadow(TextLabel7);
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel7.AnchorPoint = Vector2.new(1, 0);
            TextLabel7.Position = UDim2.new(1, -18, 0, 0);
            TextLabel7.Size = UDim2.new(0, math_max_ret, 1, -4);

            return v59;
        end;

        if v60 then
            local v77 = u34[u53] or u35;
            local v78;

            if v77 then
                v78 = Color3_fromRGB_ret9;
            else
                v78 = ACCENT;
            end;

            local v79, v80 = GameConsole.PixelButton(v59, "Claim", v78);
            v80.Text = v77 and "..." or "Claim";
            v80.TextSize = u37.text + 1;
            local CaptionShadow2 = v79:FindFirstChild("CaptionShadow");

            if CaptionShadow2 then
                CaptionShadow2.Visible = v77 == true;
            end;

            v79.AnchorPoint = Vector2.new(0.5, 0.5);
            v79.Size = UDim2.fromOffset(math_max_ret, (math.min(u37.button, u37.row - 16)));
            v79.Position = UDim2.new(1, -18 - math.round(math_max_ret / 2), 0.5, -1);
            v79.ZIndex = 4;
            v79.Activated:Connect(function() -- Line: 420
                -- upvalues: u53 (copy), u34 (ref), u35 (ref), TextLabel5 (ref), TextLabel4 (ref), u26 (ref), u49 (ref)
                local v81 = u53;

                if not u34[v81] then
                    if u35 then
                        return;
                    end;

                    u34[v81] = true;
                    TextLabel5.Text = "";
                    TextLabel4.Visible = true;

                    if u26 then
                        u26:FireServer("ChefClaim", v81);
                    end;

                    u49();
                end;
            end);

            return v59;
        end;

        local math_max_ret3 = math.max(12, u37.text - 2);
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "State";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT;
        TextLabel7.Text = "Reach Lv " .. u53;
        TextLabel7.TextSize = math_max_ret3;
        TextLabel7.TextColor3 = Color3_fromRGB_ret;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel7.ZIndex = 3;
        TextLabel7.Parent = v59;
        InventoryChrome.Shadow(TextLabel7);
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel7.AnchorPoint = Vector2.new(1, 0);
        TextLabel7.Position = UDim2.new(1, -18, 0, 0);
        TextLabel7.Size = UDim2.new(0, math_max_ret, 1, -4);

        return v59;
    end;

    u49 = function(p82: boolean?) -- Line: 431
        -- upvalues: paintProgress (copy), ScrollingFrame (copy), UIListLayout (copy), Frame3 (copy), u38 (copy), u33 (ref), u31 (copy), ChefLevels (ref), buildRow (copy), u35 (ref), InventoryChrome (ref), u32 (copy), u37 (ref)
        paintProgress();
        local CanvasPosition = ScrollingFrame.CanvasPosition;

        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child ~= UIListLayout and child ~= Frame3 then
                child:Destroy();
            end;
        end;

        table.clear(u38);

        if not u33 or u33.loading then
            u31.Visible = false;

            return;
        end;

        local v83 = {};

        if u33 and typeof(u33.claimed) == "table" then
            for _, v in ipairs(u33.claimed) do
                v83[v] = true;
            end;
        end;

        local v84 = ChefLevels.Claimable(u33.level, v83);
        local v85 = 0;
        local v86 = nil;

        for i = ChefLevels.FIRST_REWARD, ChefLevels.MAX do
            v85 = v85 + 1;
            u38[i] = buildRow(i, v83, v85);
            local v87;

            if v86 or (i > u33.level or v83[i]) then
                v87 = i;
            else
                v86 = v85;
                v87 = i;
            end;
        end;

        local v88 = v86 or math.max(1, u33.level - ChefLevels.FIRST_REWARD + 1);
        u31.Visible = #v84 >= 2 and true or u35;
        local v89;

        if u35 then
            v89 = InventoryChrome.ButtonColors.Disabled;
        else
            v89 = InventoryChrome.ButtonColors.Primary;
        end;

        u31.ImageColor3 = v89;
        u32.Text = u35 and "..." or string.format("Claim all (%d)", #v84);

        if p82 then
            CanvasPosition = Vector2.new(0, math.max(0, (v88 or 1) - 2) * (u37.row + 6));
        end;

        task.defer(function() -- Line: 457
            -- upvalues: ScrollingFrame (ref), CanvasPosition (ref)
            ScrollingFrame.CanvasPosition = CanvasPosition;
        end);
    end;

    local function waiting() -- Line: 460
        -- upvalues: u24 (copy), ChefLevels (ref)
        local Attribute = u24:GetAttribute(ChefLevels.WAITING_ATTRIBUTE);

        if typeof(Attribute) ~= "number" then
            return 0;
        end;

        local math_floor_ret = math.floor(Attribute);

        return math.max(0, math_floor_ret);
    end;

    local function refresh() -- Line: 465
        -- upvalues: u36 (ref), u26 (ref)
        u36 = os.clock();

        if u26 then
            u26:FireServer("ChefTrack", nil);
        end;
    end;

    local function onTrack(p90) -- Line: 470
        -- upvalues: u33 (ref), u36 (ref), u25 (copy), u49 (ref)
        if typeof(p90) ~= "table" then
            return;
        end;

        local v91 = not u33 or u33.loading;
        u33 = p90;
        local v92 = os.clock() - u36 < 5;

        if p90.open and v92 then
            u36 = 0;
        end;

        if p90.open and not v92 then
            u25.open("chef");

            if u25.shown() then
                u49(true);
            end;
        elseif u25.shown() then
            u49(v91 == true);
        end;
    end;

    local function onClaimed(p93) -- Line: 485
        -- upvalues: u35 (ref), u34 (copy), TextLabel5 (copy), TextLabel4 (copy), GameAudio (ref), u25 (copy), u49 (ref), u38 (copy), GameConsole (ref), ImageLabel (copy)
        if typeof(p93) ~= "table" then
            return;
        end;

        local which = p93.which;

        if which == "all" then
            u35 = false;
        elseif typeof(which) == "number" then
            u34[which] = nil;
        end;

        if p93.ok then
            TextLabel5.Text = "";
            TextLabel4.Visible = true;
            GameAudio.Play("SpliceSuccess");
        else
            local v94 = typeof(p93.message) ~= "string" and "That didn\'t work. Try again." or p93.message;
            TextLabel5.Text = v94;
            TextLabel4.Visible = v94 == "";
            GameAudio.Play("PunchLocked");
        end;

        if u25.shown() then
            u49();
            local v95;

            if typeof(which) == "number" then
                v95 = u38[which];
            else
                v95 = nil;
            end;

            if v95 then
                v95 = v95:FindFirstChild("State");
            end;

            if p93.ok and v95 then
                GameConsole.Pop(v95, 1.3);
            end;

            if p93.ok and which == "all" then
                GameConsole.Pop(ImageLabel, 1.2);
            end;
        end;
    end;

    local function firstButton() -- Line: 506
        -- upvalues: u31 (copy), ChefLevels (ref), u38 (copy)
        if u31.Visible then
            return u31;
        end;

        for i = ChefLevels.FIRST_REWARD, ChefLevels.MAX do
            local v96 = u38[i];

            if v96 then
                v96 = v96:FindFirstChild("Claim");
            end;

            if v96 then
                return v96;
            end;

            local _ = i;
        end;

        return nil;
    end;

    task.spawn(function() -- Line: 517
        -- upvalues: ReplicatedStorage (ref), u26 (ref), onTrack (copy), onClaimed (copy), u25 (copy), u36 (ref)
        local Cooking = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Cooking", 120);

        if not (Cooking and Cooking:IsA("RemoteEvent")) then
            return;
        end;

        u26 = Cooking;
        Cooking.OnClientEvent:Connect(function(p97, p98) -- Line: 521
            -- upvalues: onTrack (ref), onClaimed (ref)
            if p97 == "ChefTrack" then
                onTrack(p98);

                return;
            end;

            if p97 == "ChefClaimed" then
                onClaimed(p98);
            end;
        end);

        if u25.shown() then
            u36 = os.clock();

            if u26 then
                u26:FireServer("ChefTrack", nil);
            end;
        end;
    end);
    u24:GetAttributeChangedSignal(ChefLevels.WAITING_ATTRIBUTE):Connect(function() -- Line: 530
        -- upvalues: u25 (copy), u35 (ref), u34 (copy), u36 (ref), u26 (ref)
        u25.changed();

        if u25.shown() and (not u35 and next(u34) == nil) then
            u36 = os.clock();

            if u26 then
                u26:FireServer("ChefTrack", nil);
            end;
        end;
    end);

    return {
        Layout = place,

        Render = function(p99: boolean?) -- Line: 538, Name: Render
            -- upvalues: u49 (ref)
            u49(p99);
        end,

        Show = function() -- Line: 539, Name: Show
            -- upvalues: TextLabel5 (copy), TextLabel4 (copy), u49 (ref)
            TextLabel5.Text = "";
            TextLabel4.Visible = true;
            u49(true);
        end,

        Refresh = refresh,
        Waiting = waiting,
        Focus = firstButton
    };
end;

return v1;