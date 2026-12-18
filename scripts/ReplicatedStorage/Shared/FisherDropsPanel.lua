-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local FishTrainingConfig = require(script_Parent.FishTrainingConfig);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GrowtopiaText = require(script_Parent.GrowtopiaText);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(176, 210, 224);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 236, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 214, 130);
local Color3_fromRGB_ret4 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret5 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret6 = Color3.fromRGB(54, 140, 172);
local Color3_fromRGB_ret7 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret8 = Color3.fromRGB(26, 84, 110);
local Color3_fromRGB_ret9 = Color3.fromRGB(50, 138, 170);
local Color3_fromRGB_ret10 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret11 = Color3.fromRGB(38, 86, 110);
local Color3_fromRGB_ret12 = Color3.fromRGB(86, 152, 180);
local Color3_fromRGB_ret13 = Color3.fromRGB(98, 84, 42);
local Color3_fromRGB_ret14 = Color3.fromRGB(14, 48, 66);
local ACCENT = GameConsole.ACCENT;
local u2 = {
    {
        text = "T1 Common",
        short = "T1",
        color = Color3.fromRGB(168, 212, 228)
    },
    {
        text = "T2 Trophy",
        short = "T2",
        color = Color3.fromRGB(134, 236, 166)
    },
    {
        text = "T3 Event",
        short = "T3",
        color = Color3_fromRGB_ret3
    },
    {
        text = "T4 Rare Lure",
        short = "T4",
        color = Color3.fromRGB(255, 166, 154)
    }
};

local function itemName(p3: number) -- Line: 61
    -- upvalues: ItemAtlas (copy), GrowtopiaText (copy)
    local v4 = ItemAtlas[p3];

    if v4 then
        return GrowtopiaText.Strip(v4.name);
    end;

    return "Item #" .. tostring(p3);
end;

local function formatPct(p5: number) -- Line: 66
    local math_max_ret = math.max(0, p5 * 100);

    if math_max_ret >= 99.95 then
        return "100%";
    end;

    if math_max_ret < 1 then
        return string.format("%.2f%%", math_max_ret);
    end;

    return string.format("%.1f%%", math_max_ret);
end;

local function blank(p6: userdata, p7: string) -- Line: 73
    local Frame = Instance.new("Frame");
    Frame.Name = p7;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p6;

    return Frame;
end;

local function fill(p8: userdata, p9: string, p10) -- Line: 82
    local Frame = Instance.new("Frame");
    Frame.Name = p9;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p8;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p10;

    return Frame;
end;

local function text(p11: userdata, p12: string, p13: string, p14: number, p15, p16: boolean?, p17: boolean?, p18: userdata?) -- Line: 89
    -- upvalues: FONT_MEDIUM (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p12;
    TextLabel.BackgroundTransparency = 1;

    if not p18 then
        if p17 then
            p18 = FONT_MEDIUM;
        else
            p18 = FONT;
        end;
    end;

    TextLabel.FontFace = p18;
    TextLabel.Text = p13;
    TextLabel.TextSize = p14;
    TextLabel.TextColor3 = p15;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = p11;

    if p16 and not p17 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function shrink(p19: userdata, p20: number, p21: userdata?) -- Line: 107
    local v22 = (p21 or p19.Parent) and (p21 or p19.Parent):FindFirstChild(p19.Name .. "Shadow");

    if v22 then
        v22:Destroy();
    end;

    p19.TextScaled = true;
    local v23 = p19:FindFirstChildOfClass("UITextSizeConstraint") or Instance.new("UITextSizeConstraint");
    v23.MaxTextSize = p20;
    v23.MinTextSize = 9;
    v23.Parent = p19;
end;

local function drawIcon(p24: userdata, p25: number, p26: number) -- Line: 117
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    for _, child in ipairs(p24:GetChildren()) do
        child:Destroy();
    end;

    local v27 = ItemAtlas[p25];

    if not v27 then
        return;
    end;

    ItemIcon.Draw(p24, v27, UDim2.fromScale(1, 1));

    for _, descendant in ipairs(p24:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = p26;
        end;
    end;
end;

local function cross(p28: userdata) -- Line: 127
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p28;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.44, 0, 0, 3);
        Frame.Rotation = v;
        Frame.ZIndex = 7;
    end;
end;

function v1.mount(p29: userdata, u30: function, p31: table?) -- Line: 140
    -- upvalues: Color3_fromRGB_ret14 (copy), GameConsole (copy), Color3_fromRGB_ret10 (copy), FONT_SEMI (copy), GameAudio (copy), text (copy), Color3_new_ret (copy), cross (copy), ACCENT (copy), shrink (copy), Color3_fromRGB_ret2 (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret3 (copy), FONT (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret11 (copy), drawIcon (copy), ItemAtlas (copy), GrowtopiaText (copy), Color3_fromRGB_ret (copy), u2 (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret8 (copy), InventoryChrome (copy), FishTrainingConfig (copy), formatPct (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "TopBar";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p29;
    Frame.BackgroundTransparency = 0.12;
    Frame.BackgroundColor3 = Color3_fromRGB_ret14;
    Frame.ZIndex = 4;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 6);
    UICorner.Parent = Frame;
    local u32, u33 = GameConsole.PixelButton(Frame, "Back", Color3_fromRGB_ret10);
    u32.Selectable = true;
    u32.ZIndex = 5;
    u33.FontFace = FONT_SEMI;
    u33.Text = "< Back";
    local v34;

    if p31 == nil then
        v34 = false;
    else
        v34 = p31.onBack ~= nil;
    end;

    u32.Visible = v34;

    if p31 and p31.onBack then
        local onBack = p31.onBack;
        u32.Activated:Connect(function() -- Line: 158
            -- upvalues: GameAudio (ref), onBack (copy)
            GameAudio.Play("Click");
            onBack();
        end);
    end;

    local u35 = text(Frame, "ScreenTitle", "Fishing Drop Pool", 17, Color3_new_ret, true);
    local u36 = GameConsole.PixelButton(Frame, "Close", Color3_fromRGB_ret10);
    u36.AnchorPoint = Vector2.new(0.5, 0.5);
    u36.Selectable = true;
    u36.ZIndex = 5;
    cross(u36);
    local v37;

    if p31 == nil then
        v37 = false;
    else
        v37 = p31.onClose ~= nil;
    end;

    u36.Visible = v37;

    if p31 and p31.onClose then
        local onClose = p31.onClose;
        u36.Activated:Connect(function() -- Line: 174
            -- upvalues: GameAudio (ref), onClose (copy)
            GameAudio.Play("Click");
            onClose();
        end);
    end;

    local u38, u39 = GameConsole.PixelButton(Frame, "OddsToggle", ACCENT);
    u38.AnchorPoint = Vector2.new(1, 0.5);
    u38.Selectable = true;
    u38.ZIndex = 5;
    u38.Visible = false;
    u39.FontFace = FONT_SEMI;
    shrink(u39, 13, u38);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Caught";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_MEDIUM;
    TextLabel.Text = "";
    TextLabel.TextSize = 13;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = Frame;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel.ZIndex = 5;
    local u40 = GameConsole.Box("ImageLabel", p29, "BodyBox", Color3_fromRGB_ret4, 0);
    u40.ZIndex = 2;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "BaitList";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ClipsDescendants = true;
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.ZIndex = 3;
    ScrollingFrame.Parent = u40;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = ScrollingFrame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "DetailPane";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u40;
    Frame2.ZIndex = 3;
    local u41 = GameConsole.Box("ImageLabel", Frame2, "Summary", Color3_fromRGB_ret6, 0);
    u41.ZIndex = 3;
    local u42 = GameConsole.Box("ImageLabel", u41, "Slot", Color3_fromRGB_ret9, 0);
    u42.ZIndex = 4;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Icon";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u42;
    Frame3.ZIndex = 5;
    local u43 = text(u41, "Title", "", 17, Color3_fromRGB_ret2, true);
    u43.ZIndex = 4;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Split";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_SEMI or FONT;
    TextLabel2.Text = "";
    TextLabel2.TextSize = 13;
    TextLabel2.TextColor3 = Color3_fromRGB_ret3;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 4;
    TextLabel2.Parent = u41;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.ZIndex = 4;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Source";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_MEDIUM;
    TextLabel3.Text = "";
    TextLabel3.TextSize = 12;
    TextLabel3.TextColor3 = Color3_new_ret;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 4;
    TextLabel3.Parent = u41;
    TextLabel3.TextWrapped = true;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 4;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "BonusBar";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = u41;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame4.ZIndex = 4;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 5);
    UICorner2.Parent = Frame4;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Icon";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = Frame4;
    Frame5.ZIndex = 5;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Text";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT_MEDIUM;
    TextLabel4.Text = "";
    TextLabel4.TextSize = 11;
    TextLabel4.TextColor3 = Color3_fromRGB_ret2;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 4;
    TextLabel4.Parent = Frame4;
    TextLabel4.TextWrapped = false;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 5;
    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.Name = "Drops";
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ClipsDescendants = true;
    ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame2.CanvasSize = UDim2.new();
    ScrollingFrame2.ScrollBarThickness = 6;
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame2.ZIndex = 3;
    ScrollingFrame2.Parent = Frame2;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Padding = UDim.new(0, 5);
    UIListLayout2.Parent = ScrollingFrame2;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "StateOverlay";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = u40;
    Frame6.ZIndex = 10;
    Frame6.Visible = false;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Message";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT_MEDIUM;
    TextLabel5.Text = "Loading fishing drop pools...";
    TextLabel5.TextSize = 15;
    TextLabel5.TextColor3 = Color3_fromRGB_ret2;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel5.ZIndex = 4;
    TextLabel5.Parent = Frame6;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel5.TextWrapped = true;
    TextLabel5.ZIndex = 10;
    local u44, v45 = GameConsole.PixelButton(Frame6, "Retry", ACCENT);
    u44.Selectable = true;
    u44.Visible = false;
    u44.ZIndex = 11;
    v45.FontFace = FONT_SEMI;
    v45.Text = "Retry";
    local CaptionShadow = u44:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    local u46 = nil;
    local u47 = 2914;
    local u48 = true;
    local u49 = 0;
    local u50 = false;
    local u51 = {
        width = 760,
        height = 460,
        text = 15,
        head = 18,
        button = 40,
        narrow = false
    };
    local u52 = true;
    local u53 = false;
    local u54 = {};
    local u55 = nil;

    local function selectedPool() -- Line: 293
        -- upvalues: u46 (ref), u47 (ref)
        if not u46 or typeof(u46.pools) ~= "table" then
            return nil;
        end;

        for _, v in ipairs(u46.pools) do
            if v.id == u47 then
                return v;
            end;
        end;

        if #u46.pools <= 0 then
            return nil;
        end;

        u47 = u46.pools[1].id;

        return u46.pools[1];
    end;

    local function selectBait(p56: number) -- Line: 305
        -- upvalues: u47 (ref), GameAudio (ref), u55 (ref)
        if u47 == p56 then
            return;
        end;

        u47 = p56;
        GameAudio.Play("TabSwitch");
        u55();
    end;

    u38.Activated:Connect(function() -- Line: 312
        -- upvalues: u46 (ref), u48 (ref), GameAudio (ref), u55 (ref)
        if not (u46 and u46.hasSkillMods) then
            return;
        end;

        u48 = not u48;
        GameAudio.Play("TabSwitch");
        u55();
    end);
    u44.Activated:Connect(function() -- Line: 319
        -- upvalues: GameAudio (ref), u50 (ref), u49 (ref), TextLabel5 (copy), u44 (copy), u30 (copy), u46 (ref), u55 (ref)
        GameAudio.Play("Click");
        u50 = false;
        u49 = u49 + 1;
        local u57 = u49;
        TextLabel5.Text = "Loading fishing drop pools...";
        u44.Visible = false;
        u30("Drops");
        task.delay(6, function() -- Line: 327
            -- upvalues: u49 (ref), u57 (copy), u46 (ref), u50 (ref), u55 (ref)
            if u49 == u57 and not u46 then
                u50 = true;
                u55();
            end;
        end);
    end);

    local function buildBaitList() -- Line: 335
        -- upvalues: ScrollingFrame (copy), UIListLayout (copy), u54 (copy), u46 (ref), u52 (ref), u53 (ref), u47 (ref), GameConsole (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret11 (ref), ACCENT (ref), drawIcon (ref), ItemAtlas (ref), GrowtopiaText (ref), u51 (ref), Color3_new_ret (ref), Color3_fromRGB_ret2 (ref), FONT_SEMI (ref), FONT (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), GameAudio (ref), u55 (ref)
        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child ~= UIListLayout then
                child:Destroy();
            end;
        end;

        table.clear(u54);

        if not u46 or typeof(u46.pools) ~= "table" then
            return;
        end;

        local v58 = not u52 and 112 or math.max(150, ScrollingFrame.AbsoluteSize.X - 10);

        if u52 and v58 <= 10 then
            v58 = math.max(150, ScrollingFrame.Size.X.Offset - 10);
        end;

        local v59 = u52 and (u53 and 46 or 50) or 54;

        for i, v in ipairs(u46.pools) do
            local v60 = v.id == u47;
            local Box = GameConsole.Box;
            local v61 = "Bait_" .. tostring(v.id);
            local v62;

            if v60 then
                v62 = Color3_fromRGB_ret12;
            else
                v62 = Color3_fromRGB_ret11;
            end;

            local v63 = Box("ImageButton", ScrollingFrame, v61, v62, 0);
            v63.LayoutOrder = i;
            v63.Size = UDim2.fromOffset(v58, v59);
            v63.Selectable = true;
            v63.AutoButtonColor = false;
            v63.ZIndex = 4;
            local v64 = v;

            for _, child in ipairs(v63:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.ZIndex = 4;
                end;
            end;

            local Frame7 = Instance.new("Frame");
            Frame7.Name = "ActiveBar";
            Frame7.BackgroundTransparency = 1;
            Frame7.BorderSizePixel = 0;
            Frame7.Parent = v63;
            Frame7.BackgroundTransparency = 0;
            Frame7.BackgroundColor3 = ACCENT;
            Frame7.Visible = v60;
            Frame7.ZIndex = 6;

            if u52 then
                Frame7.Position = UDim2.fromOffset(6, 7);
                Frame7.Size = UDim2.new(0, 4, 1, -16);
            else
                Frame7.Position = UDim2.new(0, 8, 1, -9);
                Frame7.Size = UDim2.new(1, -18, 0, 3);
            end;

            local v65 = u52 and 30 or 24;
            local Frame8 = Instance.new("Frame");
            Frame8.Name = "Icon";
            Frame8.BackgroundTransparency = 1;
            Frame8.BorderSizePixel = 0;
            Frame8.Parent = v63;
            Frame8.ZIndex = 5;

            if u52 then
                Frame8.Position = UDim2.fromOffset(12, math.floor((v59 - v65) / 2) - 1);
                Frame8.Size = UDim2.fromOffset(v65, v65);
            else
                Frame8.Position = UDim2.fromOffset(math.floor((v58 - v65) / 2), 4);
                Frame8.Size = UDim2.fromOffset(v65, v65);
            end;

            drawIcon(Frame8, v64.id, 5);
            local id = v64.id;
            local v66 = ItemAtlas[id];
            local v67;

            if v66 then
                v67 = GrowtopiaText.Strip(v66.name);
            else
                v67 = "Item #" .. tostring(id);
            end;

            local v68 = not u52 and 11 or math.max(12, u51.text - 2);
            local v69;

            if v60 then
                v69 = Color3_new_ret;
            else
                v69 = Color3_fromRGB_ret2;
            end;

            local TextLabel6 = Instance.new("TextLabel");
            TextLabel6.Name = "Name";
            TextLabel6.BackgroundTransparency = 1;
            TextLabel6.FontFace = FONT_SEMI or FONT;
            TextLabel6.Text = v67;
            TextLabel6.TextSize = v68;
            TextLabel6.TextColor3 = v69;
            TextLabel6.TextStrokeTransparency = 1;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel6.ZIndex = 4;
            TextLabel6.Parent = v63;
            TextLabel6.ZIndex = 5;

            if u52 then
                TextLabel6.Position = UDim2.fromOffset(v65 + 12 + 8, 6);
                TextLabel6.Size = UDim2.fromOffset(v58 - (v65 + 12 + 16), 18);
                local v70;

                if v64.kind == "box" then
                    v70 = string.format("%d baits | 14.3%%", #v64.other);
                elseif #v64.other == 0 then
                    v70 = string.format("%d fish | 100%% fish", #v64.fish);
                else
                    v70 = string.format("%d fish | %s", #v64.fish, v64.group);
                end;

                local v71;

                if v60 then
                    v71 = Color3_fromRGB_ret2;
                else
                    v71 = Color3_fromRGB_ret;
                end;

                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "Sub";
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT_MEDIUM;
                TextLabel7.Text = v70;
                TextLabel7.TextSize = 11;
                TextLabel7.TextColor3 = v71;
                TextLabel7.TextStrokeTransparency = 1;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel7.ZIndex = 4;
                TextLabel7.Parent = v63;
                TextLabel7.Position = UDim2.fromOffset(v65 + 12 + 8, 24);
                TextLabel7.Size = UDim2.fromOffset(v58 - (v65 + 12 + 16), 16);
                TextLabel7.ZIndex = 5;
            else
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel6.Position = UDim2.fromOffset(5, 29);
                TextLabel6.Size = UDim2.fromOffset(v58 - 10, 18);
            end;

            local id2 = v64.id;
            v63.Activated:Connect(function() -- Line: 405
                -- upvalues: id2 (copy), u47 (ref), GameAudio (ref), u55 (ref)
                local v72 = id2;

                if u47 == v72 then
                    return;
                end;

                u47 = v72;
                GameAudio.Play("TabSwitch");
                u55();
            end);
            GameConsole.Pressable(v63);
            u54[v64.id] = v63;
        end;
    end;

    local function sectionHeader(p73: number, p74: string, p75: number, p76) -- Line: 411
        -- upvalues: ScrollingFrame2 (copy), u51 (ref), FONT (ref)
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Sec_" .. p74;
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;
        Frame7.Parent = ScrollingFrame2;
        Frame7.LayoutOrder = p73;
        Frame7.Size = UDim2.new(1, -8, 0, 22);
        Frame7.ZIndex = 4;
        local string_format_ret = string.format("%s (%d)", p74, p75);
        local math_max_ret = math.max(12, u51.text - 2);
        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "Label";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT;
        TextLabel6.Text = string_format_ret;
        TextLabel6.TextSize = math_max_ret;
        TextLabel6.TextColor3 = p76;
        TextLabel6.TextStrokeTransparency = 1;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel6.ZIndex = 4;
        TextLabel6.Parent = Frame7;
        TextLabel6.Position = UDim2.fromOffset(2, 2);
        TextLabel6.Size = UDim2.new(1, -4, 1, -2);
    end;

    local function buildDropRow(p77: number, p78: any, p79: boolean, p80: boolean) -- Line: 421
        -- upvalues: u48 (ref), u46 (ref), u53 (ref), u2 (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret8 (ref), GameConsole (ref), ScrollingFrame2 (copy), Color3_fromRGB_ret9 (ref), drawIcon (ref), u51 (ref), ACCENT (ref), Color3_fromRGB_ret (ref), Color3_new_ret (ref), FONT_SEMI (ref), FONT (ref), FONT_MEDIUM (ref), ItemAtlas (ref), GrowtopiaText (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref), u52 (ref)
        local v81;

        if u48 then
            v81 = p78.chance;
        else
            v81 = p78.baseChance or p78.chance;
        end;

        local v82 = p78.baseChance or p78.chance;
        local v83 = not (u48 and (u46 and u46.hasSkillMods)) and 0 or v81 - v82;
        local v84 = math.abs(v83) >= 0.0005;
        local v85;

        if p79 then
            v85 = u53 and 50 or 54;
        else
            v85 = v84 and 50 or (u53 and 44 or 46);
        end;

        local v86 = (not u46 or typeof(u46.records) ~= "table") and {} or u46.records;
        local v87;

        if p79 then
            v87 = v86[tostring(p78.id)];
        else
            v87 = nil;
        end;

        local v88;

        if p79 then
            if typeof(v87) == "number" and p78.maxLb > 0 then
                v88 = p78.maxLb <= v87;
            else
                v88 = false;
            end;
        else
            v88 = p79;
        end;

        local v89;

        if p79 then
            v89 = u2[p78.tier or 1] or u2[1];
        else
            v89 = nil;
        end;

        local v90;

        if p79 and p78.tier == 4 then
            v90 = Color3_fromRGB_ret13;
        elseif p79 then
            v90 = Color3_fromRGB_ret5;
        elseif p80 then
            v90 = Color3_fromRGB_ret5;
        else
            v90 = Color3_fromRGB_ret8;
        end;

        local v91 = GameConsole.Box("ImageLabel", ScrollingFrame2, "Drop_" .. tostring(p78.id) .. "_" .. tostring(p77), v90, 0);
        v91.LayoutOrder = p77;
        v91.Size = UDim2.new(1, -10, 0, v85);
        v91.ZIndex = 4;

        for _, child in ipairs(v91:GetChildren()) do
            if child:IsA("GuiObject") then
                child.ZIndex = 4;
            end;
        end;

        local math_min_ret = math.min(38, v85 - 14);
        local v92 = GameConsole.Box("ImageLabel", v91, "Slot", Color3_fromRGB_ret9, 0);
        v92.Position = UDim2.fromOffset(10, math.floor((v85 - math_min_ret) / 2) - 1);
        v92.Size = UDim2.fromOffset(math_min_ret, math_min_ret);
        v92.ZIndex = 5;

        for _, child in ipairs(v92:GetChildren()) do
            if child:IsA("GuiObject") then
                child.ZIndex = 5;
            end;
        end;

        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Icon";
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;
        Frame7.Parent = v92;
        local math_round_ret = math.round(math_min_ret * 0.16);
        local math_max_ret = math.max(4, math_round_ret);
        Frame7.Position = UDim2.fromOffset(math_max_ret - 1, math_max_ret - 1);
        Frame7.Size = UDim2.fromOffset(math_min_ret - math_max_ret * 2, math_min_ret - math_max_ret * 2);
        Frame7.ZIndex = 6;
        drawIcon(Frame7, p78.id, 6);
        local v93 = u53 and 74 or 92;
        local v94 = math_min_ret + 10 + 10;
        local math_max_ret2 = math.max(0, v81 * 100);
        local v95;

        if math_max_ret2 >= 99.95 then
            v95 = "100%";
        elseif math_max_ret2 < 1 then
            v95 = string.format("%.2f%%", math_max_ret2);
        else
            v95 = string.format("%.1f%%", math_max_ret2);
        end;

        local math_max_ret3 = math.max(13, u51.text);
        local v96;

        if v84 and v83 > 0 then
            v96 = ACCENT;
        elseif v84 and v83 < 0 then
            v96 = Color3_fromRGB_ret;
        else
            v96 = Color3_new_ret;
        end;

        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "Chance";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT_SEMI or FONT;
        TextLabel6.Text = v95;
        TextLabel6.TextSize = math_max_ret3;
        TextLabel6.TextColor3 = v96;
        TextLabel6.TextStrokeTransparency = 1;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel6.ZIndex = 4;
        TextLabel6.Parent = v91;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel6.AnchorPoint = Vector2.new(1, 0);
        TextLabel6.Position = UDim2.new(1, -14, 0, v84 and 5 or 0);
        TextLabel6.Size = UDim2.new(0, v93, v84 and 0 or 1, v84 and 18 or -4);
        TextLabel6.ZIndex = 5;

        if v84 then
            local math_max_ret4 = math.max(0, v82 * 100);
            local v97;

            if math_max_ret4 >= 99.95 then
                v97 = "100%";
            elseif math_max_ret4 < 1 then
                v97 = string.format("%.2f%%", math_max_ret4);
            else
                v97 = string.format("%.1f%%", math_max_ret4);
            end;

            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "BaseChance";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT_MEDIUM;
            TextLabel7.Text = "base " .. v97;
            TextLabel7.TextSize = 11;
            TextLabel7.TextColor3 = Color3_fromRGB_ret;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.ZIndex = 4;
            TextLabel7.Parent = v91;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel7.AnchorPoint = Vector2.new(1, 0);
            TextLabel7.Position = UDim2.new(1, -14, 0, 23);
            TextLabel7.Size = UDim2.fromOffset(v93 + 10, 15);
            TextLabel7.ZIndex = 5;
        end;

        local id = p78.id;
        local v98 = ItemAtlas[id];
        local v99;

        if v98 then
            v99 = GrowtopiaText.Strip(v98.name);
        else
            v99 = "Item #" .. tostring(id);
        end;

        local math_max_ret4 = math.max(13, u51.text - 1);
        local v100;

        if p79 and p78.tier == 4 then
            v100 = Color3_fromRGB_ret3;
        else
            v100 = Color3_fromRGB_ret2;
        end;

        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Name";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT_SEMI or FONT;
        TextLabel7.Text = v99;
        TextLabel7.TextSize = math_max_ret4;
        TextLabel7.TextColor3 = v100;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel7.ZIndex = 4;
        TextLabel7.Parent = v91;
        TextLabel7.Position = UDim2.fromOffset(v94, p79 and 5 or 0);
        TextLabel7.Size = UDim2.new(1, -(v94 + v93 + 22), p79 and 0 or 1, p79 and 20 or -4);
        TextLabel7.ZIndex = 5;

        if p79 then
            local v101;

            if u52 then
                v101 = not v89 and "T1" or v89.text;
            else
                v101 = not v89 and "T1" or v89.short;
            end;

            local v102;

            if v88 then
                if u52 then
                    v102 = string.format("Best: %d lb PERFECT", v87);
                else
                    v102 = string.format("%d lb MAX", v87);
                end;
            elseif typeof(v87) == "number" then
                v102 = string.format("Best %d lb", v87);
            else
                v102 = u52 and "Not caught yet" or "Uncaught";
            end;

            local string_format_ret = string.format("Max %d lb  |  %s  |  %s", p78.maxLb or 0, v101, v102);
            local v103;

            if v88 then
                v103 = ACCENT;
            elseif typeof(v87) == "number" then
                v103 = Color3_fromRGB_ret2;
            else
                v103 = Color3_fromRGB_ret;
            end;

            local math_max_ret5 = math.max(11, u51.text - 4);
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "Meta";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT_MEDIUM;
            TextLabel8.Text = string_format_ret;
            TextLabel8.TextSize = math_max_ret5;
            TextLabel8.TextColor3 = v103;
            TextLabel8.TextStrokeTransparency = 1;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel8.ZIndex = 4;
            TextLabel8.Parent = v91;
            TextLabel8.Position = UDim2.fromOffset(v94, 24);
            TextLabel8.Size = UDim2.new(1, -(v94 + v93 + 22), 0, 16);
            TextLabel8.ZIndex = 5;
        end;
    end;

    local function paintHeaderControls() -- Line: 504
        -- upvalues: u46 (ref), TextLabel (copy), u38 (copy), u51 (ref), u48 (ref), InventoryChrome (ref), u39 (copy)
        if not u46 then
            TextLabel.Text = "";
            u38.Visible = false;

            return;
        end;

        local v104;

        if u51.width < 460 then
            v104 = string.format("%d / %d", u46.caughtSpecies or 0, u46.totalSpecies or 34);
        else
            v104 = string.format("Caught %d / %d", u46.caughtSpecies or 0, u46.totalSpecies or 34);
        end;

        TextLabel.Text = v104;
        u38.Visible = u46.hasSkillMods == true;

        if u38.Visible then
            local v105;

            if u48 then
                v105 = InventoryChrome.ButtonColors.Primary;
            else
                v105 = InventoryChrome.ButtonColors.Secondary;
            end;

            u38.ImageColor3 = v105;
            u39.Text = u48 and "My Skills" or "Base Odds";
        end;
    end;

    u55 = function() -- Line: 520
        -- upvalues: paintHeaderControls (copy), u46 (ref), ScrollingFrame (copy), Frame2 (copy), Frame6 (copy), TextLabel5 (copy), u50 (ref), u44 (copy), buildBaitList (copy), selectedPool (copy), ScrollingFrame2 (copy), UIListLayout2 (copy), drawIcon (ref), Frame3 (copy), u43 (copy), ItemAtlas (ref), GrowtopiaText (ref), TextLabel3 (copy), TextLabel2 (copy), Color3_fromRGB_ret3 (ref), Frame5 (copy), FishTrainingConfig (ref), TextLabel4 (copy), u48 (ref), ACCENT (ref), formatPct (ref), u52 (ref), sectionHeader (copy), Color3_fromRGB_ret2 (ref), buildDropRow (copy), Color3_fromRGB_ret (ref)
        paintHeaderControls();

        if not u46 then
            ScrollingFrame.Visible = false;
            Frame2.Visible = false;
            Frame6.Visible = true;
            TextLabel5.Text = u50 and "Could not load fishing drop pools." or "Loading fishing drop pools...";
            u44.Visible = u50;

            return;
        end;

        Frame6.Visible = false;
        ScrollingFrame.Visible = true;
        Frame2.Visible = true;
        buildBaitList();
        local v106 = selectedPool();

        for _, child in ipairs(ScrollingFrame2:GetChildren()) do
            if child ~= UIListLayout2 then
                child:Destroy();
            end;
        end;

        if not v106 then
            return;
        end;

        drawIcon(Frame3, v106.id, 5);
        local id = v106.id;
        local v107 = ItemAtlas[id];
        local v108;

        if v107 then
            v108 = GrowtopiaText.Strip(v107.name);
        else
            v108 = "Item #" .. tostring(id);
        end;

        u43.Text = v108;
        TextLabel3.Text = "Source: " .. tostring(v106.source or "Fishing");

        if v106.kind == "box" then
            TextLabel2.Text = string.format("%d Baits (14.3%% each)", #v106.other);
            TextLabel2.TextColor3 = Color3_fromRGB_ret3;
            drawIcon(Frame5, FishTrainingConfig.TACKLE_BOX, 5);
            TextLabel4.Text = "Non-worm baits drop only from Tackle Box and Fish Training Lv.10.";
        else
            local v109;

            if u48 then
                v109 = v106.fishShare;
            else
                v109 = v106.baseFishShare or v106.fishShare;
            end;

            if #v106.other == 0 then
                TextLabel2.Text = "100% Fish";
                TextLabel2.TextColor3 = ACCENT;
            else
                local math_round_ret = math.round(v109 * 100);
                TextLabel2.Text = string.format("%d%% Fish / %d%% Other", math_round_ret, 100 - math_round_ret);
                local v110;

                if u48 and u46.hasSkillMods then
                    v110 = ACCENT;
                else
                    v110 = Color3_fromRGB_ret3;
                end;

                TextLabel2.TextColor3 = v110;
            end;

            drawIcon(Frame5, u46.reviverId or FishTrainingConfig.FISH_REVIVER, 5);
            local v111 = {};
            local string_format = string.format;
            local v112 = u46.reviverId or FishTrainingConfig.FISH_REVIVER;
            local v113 = ItemAtlas[v112];
            local v114;

            if v113 then
                v114 = GrowtopiaText.Strip(v113.name);
            else
                v114 = "Item #" .. tostring(v112);
            end;

            v111[1] = string_format("Bonus: %s (%s any catch)", v114, formatPct(u46.reviverChance or 0.02));

            if u52 and ((u46.bottleChance or 0) > 0 and #v106.other > 0) then
                local string_format2 = string.format;
                local math_round_ret = math.round((u46.bottleChance or 0) * 100);
                table.insert(v111, string_format2("Bottle: %d%% junk -> worm", math_round_ret));
            elseif u52 and (#v106.other > 0 and (typeof(u46.fishOnlyRods) == "table" and #u46.fishOnlyRods > 0)) then
                table.insert(v111, "Fish-only rod skips Other Drops");
            end;

            TextLabel4.Text = table.concat(v111, "  |  ");
        end;

        local v115 = 0;

        if #v106.fish > 0 then
            v115 = v115 + 1;
            sectionHeader(v115, "Fish Catches", #v106.fish, Color3_fromRGB_ret2);

            for _, v in ipairs(v106.fish) do
                v115 = v115 + 1;
                buildDropRow(v115, v, true, false);
            end;
        end;

        if #v106.other > 0 then
            local v116 = v115 + 1;
            local v117;

            if v106.kind == "box" then
                v117 = Color3_fromRGB_ret3;
            else
                v117 = Color3_fromRGB_ret;
            end;

            sectionHeader(v116, v106.kind == "box" and "Tackle Box Baits" or "Other Drops", #v106.other, v117);

            for _, v in ipairs(v106.other) do
                v116 = v116 + 1;
                buildDropRow(v116, v, false, v106.kind == "box");
            end;
        end;

        ScrollingFrame2.CanvasPosition = Vector2.new(0, 0);
    end;

    local function layout(p118: table) -- Line: 598
        -- upvalues: u51 (ref), u53 (ref), u52 (ref), Frame (copy), u32 (copy), u33 (copy), u36 (copy), u38 (copy), u39 (copy), u46 (ref), TextLabel (copy), u35 (copy), u40 (copy), Frame6 (copy), TextLabel5 (copy), u44 (copy), ScrollingFrame (copy), UIListLayout (copy), Frame2 (copy), u41 (copy), u42 (copy), Frame3 (copy), TextLabel2 (copy), u43 (copy), TextLabel3 (copy), Frame4 (copy), Frame5 (copy), TextLabel4 (copy), ScrollingFrame2 (copy), u55 (ref)
        u51 = p118;
        local width = p118.width;
        local height = p118.height;
        u53 = height < 460 and true or width < 760;
        u52 = width >= 580;
        local v119 = u53 and 38 or 46;
        Frame.Position = UDim2.fromOffset(0, 0);
        Frame.Size = UDim2.fromOffset(width, v119);
        local v120 = width < 460;
        local v121 = 6;

        if u32.Visible then
            local v122 = v120 and 66 or (u53 and 78 or 96);
            u32.Size = UDim2.fromOffset(v122, v119 - 4);
            u32.Position = UDim2.fromOffset(v121, 2);
            u33.TextSize = math.max(12, p118.text - 1);
            v121 = v121 + (v122 + 8);
        end;

        local v123 = width - 6;

        if u36.Visible then
            local v124 = v119 - 4;
            u36.Size = UDim2.fromOffset(v124, v124);
            u36.Position = UDim2.fromOffset(v123 - math.round(v124 / 2), (math.round(v119 / 2)));
            v123 = v123 - (v124 + 6);
        end;

        local v125 = v120 and 82 or (u53 and 92 or 114);
        u38.Size = UDim2.fromOffset(v125, v119 - 6);
        u38.Position = UDim2.fromOffset(v123, (math.round(v119 / 2)));
        local v126 = p118.text + 4;
        u39.Size = UDim2.new(1, -10, 0, v126);
        u39.Position = UDim2.fromOffset(5, math.floor((v119 - 6 - v126) / 2) - 1);

        if u46 and u46.hasSkillMods then
            v123 = v123 - v125 - 8;
        end;

        local v127 = v120 and 52 or (u53 and 96 or 124);
        TextLabel.Position = UDim2.fromOffset(v123 - v127, 0);
        TextLabel.Size = UDim2.fromOffset(v127, v119);
        TextLabel.TextSize = math.max(11, p118.text - 3);
        u35.Text = v120 and "Drop Pool" or "Fishing Drop Pool";
        u35.Position = UDim2.fromOffset(v121, 0);
        u35.Size = UDim2.fromOffset(math.max(84, v123 - v127 - v121 - 6), v119);
        local v128;

        if v120 then
            v128 = math.max(14, p118.text + 1);
        elseif u53 then
            v128 = math.max(15, p118.text + 1);
        else
            v128 = p118.head + 1;
        end;

        u35.TextSize = v128;
        local v129 = v119 + (u53 and 4 or 8);
        local math_max_ret = math.max(180, height - v129);
        u40.Position = UDim2.fromOffset(0, v129);
        u40.Size = UDim2.fromOffset(width, math_max_ret);
        local v130 = u53 and 8 or 12;
        local v131 = v130 + 7;
        local v132 = v130 + 7;
        local v133 = width - 16 - v130 * 2;
        local v134 = math_max_ret - 16 - v130 * 2;
        Frame6.Position = UDim2.fromOffset(v131, v132);
        Frame6.Size = UDim2.fromOffset(v133, v134);
        TextLabel5.Position = UDim2.fromOffset(12, (math.floor(v134 * 0.36)));
        TextLabel5.Size = UDim2.fromOffset(v133 - 24, 34);
        u44.Size = UDim2.fromOffset(120, 42);
        u44.Position = UDim2.fromOffset(math.floor((v133 - 120) / 2), math.floor(v134 * 0.36) + 42);

        if u52 then
            local math_round_ret = math.round(v133 * 0.3);
            local math_clamp_ret = math.clamp(math_round_ret, 184, 236);
            local v135 = u53 and 8 or 12;
            ScrollingFrame.Position = UDim2.fromOffset(v131, v132);
            ScrollingFrame.Size = UDim2.fromOffset(math_clamp_ret, v134);
            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
            ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
            UIListLayout.FillDirection = Enum.FillDirection.Vertical;
            UIListLayout.Padding = UDim.new(0, 5);
            v131 = v131 + math_clamp_ret + v135;
            v133 = v133 - math_clamp_ret - v135;
        else
            ScrollingFrame.Position = UDim2.fromOffset(v131, v132);
            ScrollingFrame.Size = UDim2.fromOffset(v133, 64);
            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X;
            ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.X;
            UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
            UIListLayout.Padding = UDim.new(0, 6);
            v132 = v132 + 64 + 6;
            v134 = v134 - 64 - 6;
        end;

        Frame2.Position = UDim2.fromOffset(v131, v132);
        Frame2.Size = UDim2.fromOffset(v133, v134);
        local v136 = u53 and 92 or 102;
        u41.Position = UDim2.fromOffset(0, 0);
        u41.Size = UDim2.fromOffset(v133 - 4, v136);
        local v137 = u53 and 38 or 44;
        u42.Position = UDim2.fromOffset(10, 8);
        u42.Size = UDim2.fromOffset(v137, v137);
        Frame3.Position = UDim2.fromOffset(5, 5);
        Frame3.Size = UDim2.fromOffset(v137 - 10, v137 - 10);
        local v138 = v137 + 10 + 10;
        local v139 = u53 and 120 or 150;
        TextLabel2.AnchorPoint = Vector2.new(1, 0);
        TextLabel2.Position = UDim2.new(1, -14, 0, 8);
        TextLabel2.Size = UDim2.fromOffset(v139, 20);
        TextLabel2.TextSize = math.max(11, p118.text - 3);
        u43.Position = UDim2.fromOffset(v138, 7);
        u43.Size = UDim2.new(1, -(v138 + v139 + 20), 0, 22);
        u43.TextSize = math.max(14, p118.text + 1);
        TextLabel3.Position = UDim2.fromOffset(v138, 29);
        TextLabel3.Size = UDim2.new(1, -(v138 + 14), 0, 24);
        TextLabel3.TextSize = math.max(11, p118.text - 4);
        Frame4.Position = UDim2.fromOffset(10, v136 - 24 - 9);
        Frame4.Size = UDim2.new(1, -24, 0, 24);
        Frame5.Position = UDim2.fromOffset(6, 3);
        Frame5.Size = UDim2.fromOffset(18, 18);
        TextLabel4.Position = UDim2.fromOffset(28, 0);
        TextLabel4.Size = UDim2.new(1, -34, 1, 0);
        TextLabel4.TextSize = math.max(10, p118.text - 4);
        local v140 = v136 + 6;
        ScrollingFrame2.Position = UDim2.fromOffset(0, v140);
        ScrollingFrame2.Size = UDim2.fromOffset(v133, (math.max(80, v134 - v140)));
        u55();
    end;

    return {
        Layout = layout,

        Update = function(p141) -- Line: 746, Name: update
            -- upvalues: u46 (ref), u50 (ref), layout (copy), u51 (ref)
            if typeof(p141) ~= "table" then
                return;
            end;

            u46 = p141;
            u50 = false;
            layout(u51);
        end,

        BeginLoading = function() -- Line: 732, Name: beginLoading
            -- upvalues: u46 (ref), u50 (ref), u49 (ref), u55 (ref)
            if u46 then
                return;
            end;

            u50 = false;
            u49 = u49 + 1;
            local u142 = u49;
            u55();
            task.delay(6, function() -- Line: 738
                -- upvalues: u49 (ref), u142 (copy), u46 (ref), u50 (ref), u55 (ref)
                if u49 == u142 and not u46 then
                    u50 = true;
                    u55();
                end;
            end);
        end,

        HasData = function() -- Line: 757, Name: HasData
            -- upvalues: u46 (ref)
            return u46 ~= nil;
        end,

        Focus = function() -- Line: 758, Name: Focus
            -- upvalues: u44 (copy), u54 (copy), u47 (ref), u32 (copy)
            if u44.Visible then
                return u44;
            end;

            return u54[u47] or u32;
        end
    };
end;

return v1;