-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local CarnivalTrack = require(script_Parent.CarnivalTrack);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GrowtopiaText = require(script_Parent.GrowtopiaText);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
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
local string_format_ret = string.format("Every game earns Carnival Points: %d for playing, %d for a win, +%d for your first win of each game each day. Track prizes are bound to your account. The track starts again with each Carnival.", CarnivalTrack.CP.FINISH, CarnivalTrack.CP.FINISH + CarnivalTrack.CP.WIN, CarnivalTrack.CP.FIRST_WIN);

local function grouped(p2: number) -- Line: 54
    return string.format("%d", (math.floor(p2))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function itemName(p3: number) -- Line: 59
    -- upvalues: ItemAtlas (copy), GrowtopiaText (copy)
    local v4 = ItemAtlas[p3];

    return not v4 and "Item" or GrowtopiaText.Strip(v4.name);
end;

local function span(p5: number) -- Line: 65
    local math_floor_ret = math.floor(p5);
    local math_max_ret = math.max(0, math_floor_ret);
    local v6 = math_max_ret // 86400;
    local v7 = math_max_ret % 86400 // 3600;
    local v8 = math_max_ret % 3600 // 60;

    if v6 > 0 then
        return string.format("%d d %d h", v6, v7);
    end;

    if v7 > 0 then
        return string.format("%d h %d m", v7, v8);
    end;

    return string.format("%d m", (math.max(1, v8)));
end;

local function blank(p9: userdata, p10: string) -- Line: 73
    local Frame = Instance.new("Frame");
    Frame.Name = p10;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p9;

    return Frame;
end;

local function text(p11: userdata, p12: string, p13: string, p14: number, p15, p16: boolean?) -- Line: 82
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p12;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = p13;
    TextLabel.TextSize = p14;
    TextLabel.TextColor3 = p15;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p11;

    if p16 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function slotCount(p17: number, p18: number) -- Line: 99
    -- upvalues: grouped (copy)
    if p18 >= 34 or p17 < 1000 then
        return grouped(p17);
    end;

    local v19 = p17 / 1000;
    local v20;

    if v19 == math.floor(v19) then
        v20 = string.format("%d", v19);
    else
        v20 = string.format("%.1f", v19);
    end;

    return v20 .. "k";
end;

local function itemSlot(p21: userdata, p22: number, p23: number, p24: number, p25: number) -- Line: 108
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret8 (copy), ItemAtlas (copy), ItemIcon (copy), slotCount (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy)
    local v26 = GameConsole.Box("ImageLabel", p21, "Item" .. p22, Color3_fromRGB_ret8, 0);
    v26.Size = UDim2.fromOffset(p24, p24);
    v26.ZIndex = 3;

    for _, child in ipairs(v26:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 3;
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = v26;
    local math_round_ret = math.round(p24 * 0.18);
    Frame.Position = UDim2.fromOffset(math_round_ret - 1, math_round_ret - 2);
    Frame.Size = UDim2.fromOffset(p24 - math_round_ret * 2, p24 - math_round_ret * 2);
    Frame.ZIndex = 4;
    local v27 = ItemAtlas[p22];

    if v27 then
        ItemIcon.Draw(Frame, v27, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 4;
        end;
    end;

    if p23 > 1 then
        local v28 = slotCount(p23, p24);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Count";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = v28;
        TextLabel.TextSize = p25;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 3;
        TextLabel.Parent = v26;
        InventoryChrome.Shadow(TextLabel);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.AnchorPoint = Vector2.new(1, 1);
        TextLabel.Position = UDim2.new(1, -3, 1, -3);
        TextLabel.Size = UDim2.fromOffset(math.max(p24 - 8, p24 * 2), p24 - 8);
        TextLabel.ZIndex = 5;
    end;

    return v26;
end;

function v1.mount(u29: userdata, u30: userdata, u31: table) -- Line: 141
    -- upvalues: AssetImages (copy), ACCENT (copy), Color3_fromRGB_ret10 (copy), FONT (copy), GameConsole (copy), Color3_fromRGB_ret7 (copy), Color3_new_ret (copy), InventoryChrome (copy), Color3_fromRGB_ret2 (copy), string_format_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), grouped (copy), CarnivalTrack (copy), span (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), itemSlot (copy), Color3_fromRGB_ret8 (copy), itemName (copy), Color3_fromRGB_ret9 (copy), GameAudio (copy), ReplicatedStorage (copy)
    local u32 = nil;

    local function send(p33: string, p34: any) -- Line: 143
        -- upvalues: u32 (ref)
        if u32 then
            u32:FireServer(p33, p34);
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Progress";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u29;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Points";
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
    TextLabel.Text = "0 CP";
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
    local u35 = GameConsole.Box("ImageLabel", Frame, "Meter", Color3_fromRGB_ret7, 0);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Done";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u35;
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
    TextLabel2.Parent = u35;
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
    TextLabel3.Parent = u29;
    InventoryChrome.Shadow(TextLabel3);
    TextLabel3.TextWrapped = true;
    TextLabel3.TextTruncate = Enum.TextTruncate.None;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Tiers";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame.Parent = u29;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = ScrollingFrame;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Foot";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u29;
    Frame3.LayoutOrder = 1000000;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Note";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT;
    TextLabel4.Text = string_format_ret;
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

    local function setStatus(p36: string) -- Line: 200
        -- upvalues: TextLabel5 (copy), TextLabel4 (copy)
        TextLabel5.Text = p36;
        TextLabel4.Visible = p36 == "";
    end;

    local u37, u38 = GameConsole.PixelButton(u29, "ClaimAll", ACCENT);
    u37.ZIndex = 8;
    u38.ZIndex = 9;
    local CaptionShadow = u37:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    u37.AnchorPoint = Vector2.new(0.5, 0.5);
    u37.Visible = false;
    local u39 = nil;
    local u40 = {};
    local u41 = false;
    local u42 = 0;
    local u43 = {
        text = 16,
        head = 19,
        button = 42,
        row = 64,
        inner = 600
    };
    local u44 = {};

    local function place(p45: table) -- Line: 220
        -- upvalues: u43 (ref), Frame (copy), ImageLabel (copy), TextLabel (copy), u35 (copy), TextLabel2 (copy), TextLabel3 (copy), TextLabel4 (copy), TextLabel5 (copy), u38 (copy), Frame3 (copy), ScrollingFrame (copy), u37 (copy), u29 (copy)
        local width = p45.width;
        local height = p45.height;
        local v46 = height < 360;
        local v47 = {
            text = p45.text,
            head = p45.head,
            button = p45.button
        };
        local math_round_ret = math.round(p45.text * (v46 and 3.2 or 3.6));
        v47.row = math.clamp(math_round_ret, 46, 68);
        v47.inner = width;
        u43 = v47;
        local math_round_ret2 = math.round(u43.text * (v46 and 1.9 or 2));
        local math_max_ret = math.max(v46 and 28 or 30, math_round_ret2);
        local math_round_ret3 = math.round(u43.text * 4.8);
        Frame.Position = UDim2.fromOffset(0, 0);
        Frame.Size = UDim2.fromOffset(width, math_max_ret);
        ImageLabel.Size = UDim2.fromOffset(math_round_ret3, math_max_ret);
        TextLabel.TextSize = u43.text;
        u35.Position = UDim2.fromOffset(math_round_ret3 + 8, 0);
        u35.Size = UDim2.new(1, -math_round_ret3 - 8, 1, 0);
        TextLabel2.Position = UDim2.fromOffset(7, 6);
        TextLabel2.Size = UDim2.new(1, -17, 1, -16);
        TextLabel2.TextSize = math.max(12, u43.text - 2);
        local v48 = math_max_ret + (v46 and 4 or 6);
        local v49 = (math.max(11, u43.text - 3) + 4) * (v46 and width >= 420 and 1 or 2);
        TextLabel3.Position = UDim2.fromOffset(0, v48);
        TextLabel3.Size = UDim2.fromOffset(width, v49);
        TextLabel3.TextSize = math.max(11, u43.text - 3);
        local v50 = v48 + v49 + (v46 and 4 or 6);
        TextLabel4.TextSize = math.max(11, u43.text - 4);
        TextLabel5.TextSize = math.max(12, u43.text - 3);
        u38.TextSize = u43.text;
        local UDim2_new_ret = UDim2.new();
        local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
        TextLabel4.Position = UDim2_new_ret;
        TextLabel4.Size = UDim2_fromScale_ret;
        local UDim2_new_ret2 = UDim2.new();
        local UDim2_fromScale_ret2 = UDim2.fromScale(1, 1);
        TextLabel5.Position = UDim2_new_ret2;
        TextLabel5.Size = UDim2_fromScale_ret2;

        if not v46 then
            Frame3.Parent = u29;
            local v51;

            if width < 420 then
                local v52 = (TextLabel5.TextSize + 3) * 4;
                Frame3.Position = UDim2.fromOffset(0, height - v52);
                Frame3.Size = UDim2.fromOffset(width, v52);
                u37.Size = UDim2.fromOffset(width, u43.button);
                u37.Position = UDim2.fromOffset(math.round(width / 2), height - v52 - 6 - math.round(u43.button / 2));
                v51 = v52 + 6 + u43.button;
            else
                local math_round_ret4 = math.round(u43.text * 2.8);
                v51 = math.max(math_round_ret4, 40);
                local math_round_ret5 = math.round(width * 0.64);
                Frame3.Position = UDim2.fromOffset(0, height - v51);
                Frame3.Size = UDim2.fromOffset(math_round_ret5, v51);
                local v53 = width - math_round_ret5 - 8;
                u37.Size = UDim2.fromOffset(v53, (math.min(u43.button, v51 + 6)));
                u37.Position = UDim2.fromOffset(math_round_ret5 + 8 + math.round(v53 / 2), height - math.round(v51 / 2));
            end;

            ScrollingFrame.Position = UDim2.fromOffset(0, v50);
            ScrollingFrame.Size = UDim2.fromOffset(width + 4, (math.max(60, height - v50 - v51 - 8)));

            return;
        end;

        Frame3.Parent = ScrollingFrame;
        Frame3.Size = UDim2.fromOffset(width - 10, (TextLabel5.TextSize + 3) * 3);
        local math_round_ret4 = math.round(width * 0.42);
        local math_min_ret = math.min(math_round_ret4, 210);
        u37.Size = UDim2.fromOffset(math_min_ret, (math.min(u43.button, 40)));
        u37.Position = UDim2.fromOffset(width - 14 - math.round(math_min_ret / 2), height - 4 - math.round(u37.Size.Y.Offset / 2));
        ScrollingFrame.Position = UDim2.fromOffset(0, v50);
        ScrollingFrame.Size = UDim2.fromOffset(width + 4, (math.max(80, height - v50)));
    end;

    local function claimedSet() -- Line: 284
        -- upvalues: u39 (ref)
        local v54 = {};

        if u39 and typeof(u39.claimed) == "table" then
            for _, v in ipairs(u39.claimed) do
                v54[v] = true;
            end;
        end;

        return v54;
    end;

    local function live() -- Line: 294
        -- upvalues: u39 (ref)
        local v55;

        if u39 == nil then
            v55 = false;
        else
            v55 = not u39.loading and (u39.open == true and true or u39.leftover == true);
        end;

        return v55;
    end;

    local u56 = nil;

    local function paintProgress() -- Line: 300
        -- upvalues: u39 (ref), TextLabel (copy), Frame2 (copy), TextLabel2 (copy), TextLabel3 (copy), Frame (copy), u35 (copy), u43 (ref), grouped (ref), CarnivalTrack (ref), span (ref)
        if not u39 or u39.loading then
            TextLabel.Text = "? CP";
            Frame2.Size = UDim2.fromOffset(0, 0);
            TextLabel2.Text = "Your Carnival records are loading...";
            TextLabel3.Text = "";

            return;
        end;

        local v57 = u39.cp or 0;
        local Offset = Frame.Size.Y.Offset;
        local math_max_ret = math.max(0, u35.AbsoluteSize.X - 17);

        if math_max_ret <= 0 then
            math_max_ret = u43.inner - math.round(u43.text * 5) - 8 - 17;
        end;

        TextLabel.Text = grouped(v57) .. " CP";
        Frame2.Position = UDim2.fromOffset(7, 8);
        local v58 = CarnivalTrack.NextTier(v57);

        if v58 then
            local v59 = 0;

            for _, v in ipairs(CarnivalTrack.TIERS) do
                if v.cp <= v57 then
                    v59 = v.cp;
                end;
            end;

            local UDim2_fromOffset = UDim2.fromOffset;
            local v60 = math_max_ret * math.clamp((v57 - v59) / (v58.cp - v59), 0, 1);
            Frame2.Size = UDim2_fromOffset(math.round(v60), (math.max(0, Offset - 18)));
            TextLabel2.Text = string.format("%s / %s CP to tier %d", grouped(v57), grouped(v58.cp), v58.tier);
        else
            Frame2.Size = UDim2.fromOffset(math_max_ret, (math.max(0, Offset - 18)));
            TextLabel2.Text = "Track complete!";
        end;

        local v61 = typeof(u39.when) ~= "string" and "" or u39.when;

        if u39.open then
            TextLabel3.Text = string.format("The Carnival is in town (closes in %s). Free plays left today: %d. Carnival wins: %s.", span(u39.closesIn or 0), u39.freeLeft or 0, grouped(u39.wins or 0));

            return;
        end;

        if u39.leftover then
            TextLabel3.Text = string.format("The Carnival has left. Claim what you reached before it comes back %s.", v61);

            return;
        end;

        TextLabel3.Text = string.format("The Carnival comes back %s. Here\'s what its track pays. Carnival wins: %s.", v61, grouped(u39.wins or 0));
    end;

    local function claim(p62: number) -- Line: 338
        -- upvalues: u40 (copy), u41 (ref), TextLabel5 (copy), TextLabel4 (copy), u32 (ref), u56 (ref)
        if u40[p62] or u41 then
            return;
        end;

        u40[p62] = true;
        TextLabel5.Text = "";
        TextLabel4.Visible = true;

        if u32 then
            u32:FireServer("Claim", p62);
        end;

        u56();
    end;

    u37.Activated:Connect(function() -- Line: 346
        -- upvalues: u41 (ref), u39 (ref), TextLabel5 (copy), TextLabel4 (copy), u32 (ref), u56 (ref)
        if not u41 then
            local v63;

            if u39 == nil then
                v63 = false;
            else
                v63 = not u39.loading and (u39.open == true and true or u39.leftover == true);
            end;

            if v63 then
                u41 = true;
                TextLabel5.Text = "";
                TextLabel4.Visible = true;

                if u32 then
                    u32:FireServer("Claim", "all");
                end;

                u56();
            end;
        end;
    end);

    local function buildRow(u64: any, p65: table, p66: number) -- Line: 354
        -- upvalues: u39 (ref), GameConsole (ref), ScrollingFrame (copy), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret4 (ref), u43 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), CarnivalTrack (ref), itemSlot (ref), Color3_new_ret (ref), Color3_fromRGB_ret8 (ref), itemName (ref), Color3_fromRGB_ret3 (ref), u40 (copy), u41 (ref), Color3_fromRGB_ret9 (ref), ACCENT (ref), TextLabel5 (copy), TextLabel4 (copy), u32 (ref), u56 (ref)
        local v67 = typeof(u39.visit) ~= "number" and 0 or u39.visit;
        local v68;

        if u64.back then
            v68 = Color3_fromRGB_ret6;
        elseif u64.gems > 0 then
            v68 = Color3_fromRGB_ret5;
        else
            v68 = Color3_fromRGB_ret4;
        end;

        local v69 = GameConsole.Box("ImageLabel", ScrollingFrame, "Tier" .. u64.tier, v68, 0);
        v69.LayoutOrder = p66;
        v69.Size = UDim2.new(1, -10, 0, u43.row);
        local v70;

        if u39 == nil then
            v70 = false;
        else
            v70 = not u39.loading and (u39.open == true and true or u39.leftover == true);
        end;

        if v70 then
            v70 = (u39.cp or 0) >= u64.cp;
        end;

        local v71 = p65[u64.tier] == true;
        local math_round_ret = math.round(u43.text * 4.2);
        local v72 = u64.cp .. " CP";
        local head = u43.head;
        local v73;

        if v70 then
            v73 = Color3_fromRGB_ret2;
        else
            v73 = Color3_fromRGB_ret;
        end;

        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "Cp";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT;
        TextLabel6.Text = v72;
        TextLabel6.TextSize = head;
        TextLabel6.TextColor3 = v73;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel6.ZIndex = 3;
        TextLabel6.Parent = v69;
        InventoryChrome.Shadow(TextLabel6);
        TextLabel6.Position = UDim2.fromOffset(14, 0);
        TextLabel6.Size = UDim2.new(0, math_round_ret, 1, -4);
        local v74 = u43.row - 24;
        local math_round_ret2 = math.round(u43.button * 2.3);
        local math_max_ret = math.max(96, math_round_ret2);
        local v75 = math_round_ret + 14 + 2;
        local v76 = {};

        if u64.back then
            local v77 = {
                count = 1,
                id = CarnivalTrack.BackItem(v67)
            };
            table.insert(v76, v77);
        end;

        if u64.clothing then
            local v78 = {
                count = 1,
                id = CarnivalTrack.ClothingPiece(v67, u64.clothing)
            };
            table.insert(v76, v78);
        end;

        if u64.lunarium > 0 then
            table.insert(v76, {
                id = CarnivalTrack.LUNARIUM,
                count = u64.lunarium
            });
        end;

        if u64.gems > 0 then
            table.insert(v76, {
                id = CarnivalTrack.GEMS,
                count = u64.gems
            });
        end;

        if u64.free > 0 then
            table.insert(v76, {
                id = CarnivalTrack.FREE_ICON,
                count = u64.free
            });
        end;

        local v79 = (u43.inner - 10 - v75 - math_max_ret - 24 - math.round(u43.text * 7.5) + 6) / (v74 + 6);
        local math_floor_ret = math.floor(v79);
        local math_max_ret2 = math.max(1, math_floor_ret);
        local v80;

        if math_max_ret2 < #v76 then
            v80 = math.max(1, math_max_ret2 - 1);
        else
            v80 = #v76;
        end;

        local v81 = #v76 - v80;

        for i, v in ipairs(v76) do
            if v80 < i then
                break;
            end;

            local v82 = itemSlot(v69, v.id, v.count, v74, (math.max(11, u43.text - 4)));
            v82.Position = UDim2.fromOffset(v75, 10);

            if v81 > 0 and math_max_ret2 < 2 then
                local math_max_ret3 = math.max(11, u43.text - 3);
                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "More";
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT;
                TextLabel7.Text = "+" .. v81;
                TextLabel7.TextSize = math_max_ret3;
                TextLabel7.TextColor3 = Color3_new_ret;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel7.ZIndex = 3;
                TextLabel7.Parent = v82;
                InventoryChrome.Shadow(TextLabel7);
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel7.Position = UDim2.fromOffset(0, 2);
                TextLabel7.Size = UDim2.fromOffset(v74 - 6, v74 - 8);
                TextLabel7.ZIndex = 6;
            end;

            v75 = v75 + (v74 + 6);
        end;

        if v81 > 0 and math_max_ret2 >= 2 then
            local v83 = GameConsole.Box("ImageLabel", v69, "More", Color3_fromRGB_ret8, 0);
            v83.Size = UDim2.fromOffset(v74, v74);
            v83.Position = UDim2.fromOffset(v75, 10);
            v83.ZIndex = 3;

            for _, child in ipairs(v83:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.ZIndex = 3;
                end;
            end;

            local math_max_ret3 = math.max(12, u43.text - 1);
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Count";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = "+" .. v81;
            TextLabel7.TextSize = math_max_ret3;
            TextLabel7.TextColor3 = Color3_new_ret;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.ZIndex = 3;
            TextLabel7.Parent = v83;
            InventoryChrome.Shadow(TextLabel7);
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel7.Size = UDim2.fromOffset(v74 - 4, v74 - 4);
            TextLabel7.ZIndex = 5;
            v75 = v75 + (v74 + 6);
        end;

        local v84 = CarnivalTrack.Describe(u64, v67, itemName);

        if u64.clothing or u64.back then
            v84 = v84 .. " (bound)";
        end;

        local math_max_ret3 = math.max(12, u43.text - 3);
        local v85;

        if u64.back then
            v85 = Color3_fromRGB_ret3;
        else
            v85 = Color3_fromRGB_ret2;
        end;

        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Extra";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT;
        TextLabel7.Text = v84;
        TextLabel7.TextSize = math_max_ret3;
        TextLabel7.TextColor3 = v85;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel7.ZIndex = 3;
        TextLabel7.Parent = v69;
        InventoryChrome.Shadow(TextLabel7);
        TextLabel7.TextWrapped = true;
        TextLabel7.TextTruncate = Enum.TextTruncate.None;
        TextLabel7.Position = UDim2.fromOffset(v75 + 2, 0);
        TextLabel7.Size = UDim2.new(0, math.max(40, u43.inner - 10 - v75 - math_max_ret - 26), 1, -4);

        if v71 then
            local text2 = u43.text;
            local TextLabel8 = Instance.new("TextLabel");
            TextLabel8.Name = "State";
            TextLabel8.BackgroundTransparency = 1;
            TextLabel8.FontFace = FONT;
            TextLabel8.Text = "Claimed";
            TextLabel8.TextSize = text2;
            TextLabel8.TextColor3 = Color3_fromRGB_ret;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel8.ZIndex = 3;
            TextLabel8.Parent = v69;
            InventoryChrome.Shadow(TextLabel8);
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel8.AnchorPoint = Vector2.new(1, 0);
            TextLabel8.Position = UDim2.new(1, -18, 0, 0);
            TextLabel8.Size = UDim2.new(0, math_max_ret, 1, -4);

            return v69;
        end;

        if v70 then
            local v86 = u40[u64.tier] or u41;
            local v87;

            if v86 then
                v87 = Color3_fromRGB_ret9;
            else
                v87 = ACCENT;
            end;

            local v88, v89 = GameConsole.PixelButton(v69, "Claim", v87);
            v89.Text = v86 and "..." or "Claim";
            v89.TextSize = u43.text + 1;
            local CaptionShadow2 = v88:FindFirstChild("CaptionShadow");

            if CaptionShadow2 then
                CaptionShadow2.Visible = v86 == true;
            end;

            v88.AnchorPoint = Vector2.new(0.5, 0.5);
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_min_ret = math.min(u43.button, u43.row - 16);
            v88.Size = UDim2_fromOffset(math_max_ret, (math.max(44, math_min_ret)));
            v88.Position = UDim2.new(1, -18 - math.round(math_max_ret / 2), 0.5, -1);
            v88.ZIndex = 4;
            v88.Activated:Connect(function() -- Line: 434
                -- upvalues: u64 (copy), u40 (ref), u41 (ref), TextLabel5 (ref), TextLabel4 (ref), u32 (ref), u56 (ref)
                local tier = u64.tier;

                if not u40[tier] then
                    if u41 then
                        return;
                    end;

                    u40[tier] = true;
                    TextLabel5.Text = "";
                    TextLabel4.Visible = true;

                    if u32 then
                        u32:FireServer("Claim", tier);
                    end;

                    u56();
                end;
            end);

            return v69;
        end;

        local v90 = "Reach " .. u64.cp .. " CP";
        local math_max_ret4 = math.max(12, u43.text - 2);
        local TextLabel8 = Instance.new("TextLabel");
        TextLabel8.Name = "State";
        TextLabel8.BackgroundTransparency = 1;
        TextLabel8.FontFace = FONT;
        TextLabel8.Text = v90;
        TextLabel8.TextSize = math_max_ret4;
        TextLabel8.TextColor3 = Color3_fromRGB_ret;
        TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel8.ZIndex = 3;
        TextLabel8.Parent = v69;
        InventoryChrome.Shadow(TextLabel8);
        TextLabel8.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel8.AnchorPoint = Vector2.new(1, 0);
        TextLabel8.Position = UDim2.new(1, -18, 0, 0);
        TextLabel8.Size = UDim2.new(0, math_max_ret, 1, -4);

        return v69;
    end;

    u56 = function(p91: boolean?) -- Line: 445
        -- upvalues: paintProgress (copy), ScrollingFrame (copy), UIListLayout (copy), Frame3 (copy), u44 (copy), u39 (ref), u37 (copy), TextLabel5 (copy), TextLabel4 (copy), string_format_ret (ref), CarnivalTrack (ref), buildRow (copy), u41 (ref), InventoryChrome (ref), u38 (copy), u43 (ref)
        paintProgress();
        local CanvasPosition = ScrollingFrame.CanvasPosition;

        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child ~= UIListLayout and child ~= Frame3 then
                child:Destroy();
            end;
        end;

        table.clear(u44);

        if not u39 or u39.loading then
            u37.Visible = false;

            return;
        end;

        if (u39.cp or 0) == 0 and (u39.open and TextLabel5.Text == "") then
            TextLabel4.Text = "Play any game in CARNIVAL to start. " .. string_format_ret;
        else
            TextLabel4.Text = string_format_ret;
        end;

        local v92 = {};

        if u39 and typeof(u39.claimed) == "table" then
            for _, v in ipairs(u39.claimed) do
                v92[v] = true;
            end;
        end;

        local v93;

        if u39 == nil then
            v93 = false;
        else
            v93 = not u39.loading and (u39.open == true and true or u39.leftover == true);
        end;

        local v94 = not v93 and {} or CarnivalTrack.Claimable(u39.cp or 0, v92);
        local v95 = nil;

        for i, v in ipairs(CarnivalTrack.TIERS) do
            u44[v.tier] = buildRow(v, v92, i);

            if not v95 then
                local v96;

                if u39 == nil then
                    v96 = false;
                else
                    v96 = not u39.loading and (u39.open == true and true or u39.leftover == true);
                end;

                if v96 and ((u39.cp or 0) >= v.cp and not v92[v.tier]) then
                    v95 = i;
                end;
            end;
        end;

        u37.Visible = #v94 >= 2 and true or u41;
        local v97;

        if u41 then
            v97 = InventoryChrome.ButtonColors.Disabled;
        else
            v97 = InventoryChrome.ButtonColors.Primary;
        end;

        u37.ImageColor3 = v97;
        u38.Text = u41 and "..." or string.format("Claim all (%d)", #v94);

        if p91 then
            CanvasPosition = Vector2.new(0, math.max(0, (v95 or 1) - 2) * (u43.row + 6));
        end;

        task.defer(function() -- Line: 473
            -- upvalues: ScrollingFrame (ref), CanvasPosition (ref)
            ScrollingFrame.CanvasPosition = CanvasPosition;
        end);
    end;

    local function waiting() -- Line: 476
        -- upvalues: u30 (copy), CarnivalTrack (ref)
        local Attribute = u30:GetAttribute(CarnivalTrack.WAITING_ATTRIBUTE);

        if typeof(Attribute) ~= "number" then
            return 0;
        end;

        local math_floor_ret = math.floor(Attribute);

        return math.max(0, math_floor_ret);
    end;

    local function refresh() -- Line: 481
        -- upvalues: u42 (ref), u32 (ref)
        u42 = os.clock();

        if u32 then
            u32:FireServer("Track", nil);
        end;
    end;

    local function onTrack(p98) -- Line: 486
        -- upvalues: u39 (ref), u42 (ref), u31 (copy), u56 (ref)
        if typeof(p98) ~= "table" then
            return;
        end;

        local v99 = not u39 or u39.loading;
        u39 = p98;
        local v100 = os.clock() - u42 < 5;

        if p98.openTab and v100 then
            u42 = 0;
        end;

        if p98.openTab and not v100 then
            u31.open("carnival");

            if u31.shown() then
                u56(true);
            end;
        elseif u31.shown() then
            u56(v99 == true);
        end;
    end;

    local function onClaimed(p101) -- Line: 501
        -- upvalues: u41 (ref), u40 (copy), TextLabel5 (copy), TextLabel4 (copy), GameAudio (ref), u31 (copy), u56 (ref), u44 (copy), GameConsole (ref), ImageLabel (copy)
        if typeof(p101) ~= "table" then
            return;
        end;

        local which = p101.which;

        if which == "all" then
            u41 = false;
        elseif typeof(which) == "number" then
            u40[which] = nil;
        end;

        if p101.ok then
            TextLabel5.Text = "";
            TextLabel4.Visible = true;
            GameAudio.Play("SpliceSuccess");
        else
            local v102 = typeof(p101.message) ~= "string" and "That didn\'t work. Try again." or p101.message;
            TextLabel5.Text = v102;
            TextLabel4.Visible = v102 == "";
            GameAudio.Play("PunchLocked");
        end;

        if u31.shown() then
            u56();
            local v103;

            if typeof(which) == "number" then
                v103 = u44[which];
            else
                v103 = nil;
            end;

            if v103 then
                v103 = v103:FindFirstChild("State");
            end;

            if p101.ok and v103 then
                GameConsole.Pop(v103, 1.3);
            end;

            if p101.ok and which == "all" then
                GameConsole.Pop(ImageLabel, 1.2);
            end;
        end;
    end;

    local function firstButton() -- Line: 521
        -- upvalues: u37 (copy), CarnivalTrack (ref), u44 (copy)
        if u37.Visible then
            return u37;
        end;

        for _, v in ipairs(CarnivalTrack.TIERS) do
            local v104 = u44[v.tier];

            if v104 then
                v104 = v104:FindFirstChild("Claim");
            end;

            if v104 then
                return v104;
            end;
        end;

        return nil;
    end;

    task.spawn(function() -- Line: 531
        -- upvalues: ReplicatedStorage (ref), u32 (ref), onTrack (copy), onClaimed (copy), u31 (copy), u42 (ref)
        local Carnival = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Carnival", 120);

        if not (Carnival and Carnival:IsA("RemoteEvent")) then
            return;
        end;

        u32 = Carnival;
        Carnival.OnClientEvent:Connect(function(p105, p106) -- Line: 535
            -- upvalues: onTrack (ref), onClaimed (ref)
            if p105 == "Track" then
                onTrack(p106);

                return;
            end;

            if p105 == "Claimed" then
                onClaimed(p106);
            end;
        end);

        if u31.shown() then
            u42 = os.clock();

            if u32 then
                u32:FireServer("Track", nil);
            end;
        end;
    end);
    u30:GetAttributeChangedSignal(CarnivalTrack.WAITING_ATTRIBUTE):Connect(function() -- Line: 544
        -- upvalues: u31 (copy), u41 (ref), u40 (copy), u42 (ref), u32 (ref)
        u31.changed();

        if u31.shown() and (not u41 and next(u40) == nil) then
            u42 = os.clock();

            if u32 then
                u32:FireServer("Track", nil);
            end;
        end;
    end);
    u30:GetAttributeChangedSignal(CarnivalTrack.CP_ATTRIBUTE):Connect(function() -- Line: 548
        -- upvalues: u31 (copy), u41 (ref), u40 (copy), u42 (ref), u32 (ref)
        if u31.shown() and (not u41 and next(u40) == nil) then
            u42 = os.clock();

            if u32 then
                u32:FireServer("Track", nil);
            end;
        end;
    end);

    return {
        Layout = place,

        Render = function(p107: boolean?) -- Line: 554, Name: Render
            -- upvalues: u56 (ref)
            u56(p107);
        end,

        Show = function() -- Line: 555, Name: Show
            -- upvalues: TextLabel5 (copy), TextLabel4 (copy), u56 (ref)
            TextLabel5.Text = "";
            TextLabel4.Visible = true;
            u56(true);
        end,

        Refresh = refresh,
        Waiting = waiting,
        Focus = firstButton
    };
end;

return v1;