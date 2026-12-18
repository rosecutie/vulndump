-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local AssetImages = require(script.Parent.AssetImages);
local InventoryChrome = require(script.Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script.Parent.GameAudio);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 231, 178);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 202, 8);
local Color3_fromRGB_ret4 = Color3.fromRGB(135, 184, 204);
local Color3_fromRGB_ret5 = Color3.fromRGB(17, 44, 57);
local Color3_fromRGB_ret6 = Color3.fromRGB(26, 86, 112);
local Color3_fromRGB_ret7 = Color3.fromRGB(21, 66, 87);
local Color3_fromRGB_ret8 = Color3.fromRGB(33, 96, 122);
local Color3_fromRGB_ret9 = Color3.fromRGB(150, 200, 218);
local FONT = InventoryChrome.FONT;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Font_fromName_ret = Font.fromName("RobotoMono", Enum.FontWeight.Bold);
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local u2 = { "General", "Chat", "Emotes", "World", "Staff", "Admin" };
local u3 = {
    General = "General",
    Chat = "Chat",
    Emotes = "Emotes",
    World = "World",
    Staff = "Staff",
    Admin = "Firefly Team"
};
local u4 = {
    General = "everyday tools",
    Chat = "messages and broadcasts",
    Emotes = "dances and faces",
    World = "for world owners",
    Staff = "moderator tools",
    Admin = "Firefly Team tools"
};
local u5 = {
    Moderator = {
        text = "STAFF",
        color = Color3.fromHex("ff8ff3")
    },
    FireflyTeam = {
        text = "FIREFLY TEAM",
        color = Color3.fromHex("ff9445")
    },
    Manager = {
        text = "OWNER",
        color = Color3.fromHex("ffca6f")
    }
};
local u6 = {
    Player = {
        text = "Player",
        color = Color3_fromRGB_ret4
    },
    Moderator = {
        text = "Moderator",
        color = Color3.fromHex("ff8ff3")
    },
    FireflyTeam = {
        text = "Firefly Team",
        color = Color3.fromHex("ff9445")
    }
};
local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function escape(p7: string) -- Line: 72
    return p7:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

local function corner(p8: userdata, p9: number) -- Line: 76
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p9);
    UICorner.Parent = p8;
end;

local function padding(p10: userdata, p11: number, p12: number) -- Line: 82
    local UIPadding = Instance.new("UIPadding");
    local UDim_new_ret = UDim.new(0, p11);
    local UDim_new_ret2 = UDim.new(0, p11);
    UIPadding.PaddingLeft = UDim_new_ret;
    UIPadding.PaddingRight = UDim_new_ret2;
    local UDim_new_ret3 = UDim.new(0, p12);
    local UDim_new_ret4 = UDim.new(0, p12);
    UIPadding.PaddingTop = UDim_new_ret3;
    UIPadding.PaddingBottom = UDim_new_ret4;
    UIPadding.Parent = p10;
end;

local function label(p13: userdata, p14: string, p15: string, p16: userdata, p17: number, p18) -- Line: 89
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p14;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p16;
    TextLabel.TextSize = p17;
    TextLabel.TextColor3 = p18;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextWrapped = true;
    TextLabel.RichText = true;
    TextLabel.Size = UDim2.fromScale(1, 0);
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel.Text = p15;
    TextLabel.Parent = p13;

    return TextLabel;
end;

local function badge(p19: userdata, p20: string, p21) -- Line: 107
    -- upvalues: label (copy), FONT_SEMI (copy), padding (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Badge";
    Frame.AutomaticSize = Enum.AutomaticSize.X;
    Frame.Size = UDim2.fromOffset(0, 20);
    Frame.BackgroundColor3 = p21;
    Frame.BackgroundTransparency = 0.78;
    Frame.Parent = p19;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 10);
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p21;
    UIStroke.Transparency = 0.25;
    UIStroke.Parent = Frame;
    local v22 = label(Frame, "Caption", p20, FONT_SEMI, 12, p21);
    v22.AutomaticSize = Enum.AutomaticSize.X;
    v22.Size = UDim2.fromScale(0, 1);
    v22.TextWrapped = false;
    v22.RichText = false;
    padding(Frame, 8, 0);

    return Frame;
end;

local function matches(p23: table, p24: string) -- Line: 129
    if p24 == "" then
        return true;
    end;

    if p23.name:find(p24, 1, true) or p23.description:lower():find(p24, 1, true) then
        return true;
    end;

    for _, v in ipairs(p23.aliases) do
        if v:find(p24, 1, true) then
            return true;
        end;
    end;

    return false;
end;

function v1.open(u25: userdata, u26: table, p27: string, p28: string, u29: function) -- Line: 139
    -- upvalues: AssetImages (copy), Color3_fromRGB_ret6 (copy), padding (copy), label (copy), FONT (copy), Color3_fromRGB_ret (copy), InventoryChrome (copy), u6 (copy), badge (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret9 (copy), GameAudio (copy), u3 (copy), u4 (copy), FONT_SEMI (copy), Color3_fromRGB_ret7 (copy), Font_fromName_ret (copy), Color3_fromRGB_ret3 (copy), u5 (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), TweenInfo_new_ret (copy), Color3_fromRGB_ret8 (copy), matches (copy), u2 (copy), DialogMotion (copy), UserInputService (copy), GuiService (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "CommandHelp";
    ScreenGui.DisplayOrder = 30;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Backdrop";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.BackgroundColor3 = Color3.fromRGB(4, 16, 24);
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Selectable = false;
    TextButton.Parent = ScreenGui;
    local Frame = Instance.new("Frame");
    Frame.Name = "Transition";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ClipsDescendants = false;
    Frame.Parent = ScreenGui;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Panel";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Active = true;
    ImageLabel.Image = AssetImages.Get("gui_box.png");
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 21, 21);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.Position = UDim2.fromOffset(4, 4);
    Frame2.Size = UDim2.new(1, -9, 1, -9);
    Frame2.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame2.BackgroundTransparency = 0.06;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = ImageLabel;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Body";
    Frame3.BackgroundTransparency = 1;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.Parent = ImageLabel;
    padding(Frame3, 20, 16);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Header";
    Frame4.BackgroundTransparency = 1;
    Frame4.Size = UDim2.new(1, 0, 0, 44);
    Frame4.Parent = Frame3;
    local u30 = label(Frame4, "Title", "Commands", FONT, 34, Color3_fromRGB_ret);
    u30.AutomaticSize = Enum.AutomaticSize.X;
    u30.Size = UDim2.fromScale(0, 1);
    u30.TextWrapped = false;
    u30.TextYAlignment = Enum.TextYAlignment.Center;
    u30.ZIndex = 2;
    InventoryChrome.Shadow(u30);
    local v31 = u6[p27] or u6.Player;
    local u32 = badge(Frame4, v31.text, v31.color);
    u32.AnchorPoint = Vector2.new(0, 0.5);
    u32.Size = UDim2.fromOffset(0, 24);
    u30:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 210, Name: placeRank
        -- upvalues: u32 (copy), u30 (copy)
        u32.Position = UDim2.new(0, u30.AbsoluteSize.X + 12, 0.5, 0);
    end);
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "Close";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = AssetImages.Get("cross.png");
    ImageButton.ImageRectSize = Vector2.new(46, 44);
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.AnchorPoint = Vector2.new(1, 0);
    ImageButton.Size = UDim2.fromOffset(40, 40);
    ImageButton.Position = UDim2.new(1, 6, 0, -2);
    ImageButton.Parent = Frame4;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Search";
    Frame5.Position = UDim2.fromOffset(0, 52);
    Frame5.Size = UDim2.new(1, 0, 0, 42);
    Frame5.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame5.Parent = Frame3;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 6);
    UICorner.Parent = Frame5;
    local Frame6 = Instance.new("Frame");
    Frame6.Position = UDim2.fromOffset(3, 3);
    Frame6.Size = UDim2.new(1, -6, 1, -6);
    Frame6.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame6.Parent = Frame5;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 4);
    UICorner2.Parent = Frame6;
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "Query";
    TextBox.BackgroundTransparency = 1;
    TextBox.ClearTextOnFocus = false;
    TextBox.FontFace = FONT_MEDIUM;
    TextBox.TextSize = 20;
    TextBox.TextColor3 = Color3_fromRGB_ret;
    TextBox.PlaceholderText = "Search commands...";
    TextBox.PlaceholderColor3 = Color3_fromRGB_ret9;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.Text = p28;
    TextBox.Size = UDim2.fromScale(1, 1);
    TextBox.Parent = Frame6;
    padding(TextBox, 12, 0);
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Tabs";
    ScrollingFrame.Position = UDim2.fromOffset(0, 102);
    ScrollingFrame.Size = UDim2.new(1, 0, 0, 34);
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X;
    ScrollingFrame.ScrollBarThickness = 0;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.X;
    ScrollingFrame.Parent = Frame3;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.Padding = UDim.new(0, 8);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Parent = ScrollingFrame;
    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.Name = "List";
    ScrollingFrame2.Position = UDim2.fromOffset(0, 144);
    ScrollingFrame2.Size = UDim2.new(1, 0, 1, -176);
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame2.ScrollBarThickness = 5;
    ScrollingFrame2.ScrollBarImageColor3 = Color3_fromRGB_ret4;
    ScrollingFrame2.VerticalScrollBarInset = Enum.ScrollBarInset.Always;
    ScrollingFrame2.CanvasSize = UDim2.new();
    ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame2.Parent = Frame3;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.Padding = UDim.new(0, 6);
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Parent = ScrollingFrame2;
    local v33 = label(Frame3, "Footer", "Tip: type <font color=\"#ffca08\">/</font> in chat for suggestions, and press <font color=\"#ffca08\">Tab</font> to complete.", FONT_MEDIUM, 15, Color3_fromRGB_ret9);
    v33.AnchorPoint = Vector2.new(0, 1);
    v33.Position = UDim2.fromScale(0, 1);
    v33.AutomaticSize = Enum.AutomaticSize.None;
    v33.Size = UDim2.new(1, 0, 0, 22);
    local v34 = {};

    for _, v in ipairs(u26) do
        v34[v.category] = (v34[v.category] or 0) + 1;
    end;

    local u35 = "All";
    local u36 = nil;
    local u37 = false;
    local u38 = false;
    local u39 = {};
    local u40 = nil;

    local function pick(p41: table) -- Line: 307
        -- upvalues: u37 (ref), GameAudio (ref), u40 (ref), u29 (copy)
        if u37 then
            return;
        end;

        GameAudio.Play("DialogClose");
        u40();
        u29(p41);
    end;

    local function addHeader(p42: number, p43: string) -- Line: 314
        -- upvalues: label (ref), ScrollingFrame2 (copy), u3 (ref), u4 (ref), FONT_SEMI (ref), u38 (ref), Color3_fromRGB_ret (ref)
        local v44 = label(ScrollingFrame2, "Header_" .. p43, string.format("<font color=\"#ffca08\">%s</font>  <font color=\"#96c8da\">%s</font>", (u3[p43] or p43):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):upper(), ((u4[p43] or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))), FONT_SEMI, u38 and 14 or 15, Color3_fromRGB_ret);
        v44.LayoutOrder = p42;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingTop = UDim.new(0, p42 > 1 and 8 or 0);
        UIPadding.Parent = v44;
    end;

    local function addCard(p45: number, u46: table) -- Line: 325
        -- upvalues: Color3_fromRGB_ret7 (ref), ScrollingFrame2 (copy), Color3_fromRGB_ret4 (ref), padding (ref), label (ref), Font_fromName_ret (ref), u38 (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret9 (ref), u5 (ref), badge (ref), FONT_MEDIUM (ref), Color3_fromRGB_ret2 (ref), TweenService (ref), TweenInfo_new_ret (ref), Color3_fromRGB_ret8 (ref), u37 (ref), GameAudio (ref), u40 (ref), u29 (copy)
        local TextButton2 = Instance.new("TextButton");
        TextButton2.Name = u46.name;
        TextButton2.LayoutOrder = p45;
        TextButton2.Text = "";
        TextButton2.AutoButtonColor = false;
        TextButton2.BackgroundColor3 = Color3_fromRGB_ret7;
        TextButton2.Size = UDim2.fromScale(1, 0);
        TextButton2.AutomaticSize = Enum.AutomaticSize.Y;
        TextButton2.Parent = ScrollingFrame2;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, 8);
        UICorner3.Parent = TextButton2;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = Color3_fromRGB_ret4;
        UIStroke.Transparency = 0.75;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = TextButton2;
        padding(TextButton2, 12, 8);
        local UIListLayout3 = Instance.new("UIListLayout");
        UIListLayout3.Padding = UDim.new(0, 2);
        UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout3.Parent = TextButton2;
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Top";
        Frame7.BackgroundTransparency = 1;
        Frame7.Size = UDim2.fromScale(1, 0);
        Frame7.AutomaticSize = Enum.AutomaticSize.Y;
        Frame7.Parent = TextButton2;
        local v47 = u46.usage == "" and "" or " <font color=\"#adf4ff\">" .. u46.usage:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>";
        label(Frame7, "Syntax", "<font color=\"#ffca08\">/" .. u46.name:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>" .. v47, Font_fromName_ret, u38 and 17 or 19, Color3_fromRGB_ret).Size = UDim2.new(1, -150, 0, 0);
        local v48;

        if u46.instant and (u46.usage == "" and not u46.client) then
            v48 = Color3_fromRGB_ret3;
        else
            v48 = Color3_fromRGB_ret9;
        end;

        local v49 = label(Frame7, "Action", u46.instant and (u46.usage == "" and not u46.client) and "RUN  >" or "TYPE  >", FONT_SEMI, 12, v48);
        v49.AutomaticSize = Enum.AutomaticSize.None;
        v49.AnchorPoint = Vector2.new(1, 0);
        v49.Position = UDim2.fromScale(1, 0);
        v49.Size = UDim2.fromOffset(60, 20);
        v49.TextXAlignment = Enum.TextXAlignment.Right;
        v49.RichText = false;
        local v50 = u5[u46.gate];

        if v50 then
            local v51 = badge(Frame7, v50.text, v50.color);
            v51.AnchorPoint = Vector2.new(1, 0);
            v51.Position = UDim2.new(1, -66, 0, 0);
        end;

        label(TextButton2, "Description", u46.description:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), FONT_MEDIUM, u38 and 15 or 17, Color3_fromRGB_ret2).LayoutOrder = 1;

        if #u46.aliases > 0 then
            label(TextButton2, "Aliases", "also /" .. table.concat(u46.aliases, ", /"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), FONT_MEDIUM, 13, Color3_fromRGB_ret9).LayoutOrder = 2;
        end;

        TextButton2.MouseEnter:Connect(function() -- Line: 380
            -- upvalues: TweenService (ref), TextButton2 (copy), TweenInfo_new_ret (ref), Color3_fromRGB_ret8 (ref), UIStroke (copy)
            TweenService:Create(TextButton2, TweenInfo_new_ret, {
                BackgroundColor3 = Color3_fromRGB_ret8
            }):Play();
            UIStroke.Transparency = 0.35;
        end);
        TextButton2.MouseLeave:Connect(function() -- Line: 384
            -- upvalues: TweenService (ref), TextButton2 (copy), TweenInfo_new_ret (ref), Color3_fromRGB_ret7 (ref), UIStroke (copy)
            TweenService:Create(TextButton2, TweenInfo_new_ret, {
                BackgroundColor3 = Color3_fromRGB_ret7
            }):Play();
            UIStroke.Transparency = 0.75;
        end);
        TextButton2.SelectionGained:Connect(function() -- Line: 388
            -- upvalues: TextButton2 (copy), Color3_fromRGB_ret8 (ref)
            TextButton2.BackgroundColor3 = Color3_fromRGB_ret8;
        end);
        TextButton2.SelectionLost:Connect(function() -- Line: 389
            -- upvalues: TextButton2 (copy), Color3_fromRGB_ret7 (ref)
            TextButton2.BackgroundColor3 = Color3_fromRGB_ret7;
        end);
        TextButton2.Activated:Connect(function() -- Line: 390
            -- upvalues: u46 (copy), u37 (ref), GameAudio (ref), u40 (ref), u29 (ref)
            if u37 then
                return;
            end;

            GameAudio.Play("DialogClose");
            u40();
            u29(u46);
        end);
    end;

    local function rebuild() -- Line: 393
        -- upvalues: ScrollingFrame2 (copy), TextBox (copy), u36 (ref), u26 (copy), u35 (ref), matches (ref), addHeader (copy), addCard (copy), label (ref), FONT_MEDIUM (ref), Color3_fromRGB_ret9 (ref)
        for _, child in ipairs(ScrollingFrame2:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        local v52 = TextBox.Text:lower():gsub("^%s*/?", ""):gsub("%s+$", "");
        local v53 = 0;
        local v54 = nil;
        u36 = nil;

        for _, v in ipairs(u26) do
            if (u35 == "All" or v.category == u35) and matches(v, v52) then
                if u35 == "All" and v.category ~= v54 then
                    v53 = v53 + 1;
                    addHeader(v53, v.category);
                    v54 = v.category;
                end;

                v53 = v53 + 1;
                addCard(v53, v);
                u36 = u36 or v;
            end;
        end;

        if v53 == 0 then
            local v55 = label(ScrollingFrame2, "Empty", v52 == "" and "Nothing here yet." or "No commands match \"" .. v52:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "\".", FONT_MEDIUM, 18, Color3_fromRGB_ret9);
            v55.TextXAlignment = Enum.TextXAlignment.Center;
            local UIPadding = Instance.new("UIPadding");
            UIPadding.PaddingTop = UDim.new(0, 24);
            UIPadding.Parent = v55;
        end;

        ScrollingFrame2.CanvasPosition = Vector2.zero;
    end;

    local function styleTabs() -- Line: 424
        -- upvalues: u39 (copy), u35 (ref), InventoryChrome (ref)
        for i, v in pairs(u39) do
            local v56;

            if i == u35 then
                v56 = InventoryChrome.ButtonColors.Primary;
            else
                v56 = InventoryChrome.ButtonColors.Secondary;
            end;

            v.BackgroundColor3 = v56;
        end;
    end;

    local function addTab(p57: number, u58: string, p59: string) -- Line: 431
        -- upvalues: ScrollingFrame (copy), padding (ref), label (ref), FONT_SEMI (ref), InventoryChrome (ref), u39 (copy), u35 (ref), GameAudio (ref), styleTabs (copy), rebuild (copy)
        local TextButton2 = Instance.new("TextButton");
        TextButton2.Name = u58;
        TextButton2.LayoutOrder = p57;
        TextButton2.Text = "";
        TextButton2.AutoButtonColor = false;
        TextButton2.AutomaticSize = Enum.AutomaticSize.X;
        TextButton2.Size = UDim2.fromOffset(0, 30);
        TextButton2.Parent = ScrollingFrame;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, 15);
        UICorner3.Parent = TextButton2;
        padding(TextButton2, 14, 0);
        local v60 = label(TextButton2, "Caption", p59, FONT_SEMI, 15, InventoryChrome.ButtonColors.Text);
        v60.AutomaticSize = Enum.AutomaticSize.X;
        v60.TextStrokeTransparency = 1;
        v60.Size = UDim2.fromScale(0, 1);
        v60.TextWrapped = false;
        v60.TextYAlignment = Enum.TextYAlignment.Center;
        u39[u58] = TextButton2;
        TextButton2.Activated:Connect(function() -- Line: 449
            -- upvalues: u35 (ref), u58 (copy), GameAudio (ref), styleTabs (ref), rebuild (ref)
            if u35 == u58 then
                return;
            end;

            u35 = u58;
            GameAudio.Play("InventorySelect");
            styleTabs();
            rebuild();
        end);
    end;

    addTab(0, "All", string.format("All <font transparency=\"0.35\">%d</font>", #u26));

    for i, v in ipairs(u2) do
        local v61 = v34[v];

        if v61 then
            addTab(i, v, string.format("%s <font transparency=\"0.35\">%d</font>", u3[v], v61));
        end;
    end;

    styleTabs();

    local function resize() -- Line: 467
        -- upvalues: u37 (ref), ScreenGui (copy), u38 (ref), Frame (copy), u30 (copy), rebuild (copy), u32 (copy)
        if u37 then
            return;
        end;

        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize = Vector2.new(1280, 720);
            end;
        end;

        local math_min_ret = math.min(780, AbsoluteSize.X - 24);
        local math_min_ret2 = math.min(620, AbsoluteSize.Y - 24);
        local UDim2_fromOffset_ret = UDim2.fromOffset(math.max(0, math_min_ret), (math.max(0, math_min_ret2)));
        local v62 = u38;
        u38 = math_min_ret < 560;
        Frame.Size = UDim2_fromOffset_ret;
        u30.TextSize = u38 and 26 or 34;

        if u38 ~= v62 then
            rebuild();
        end;

        u32.Position = UDim2.new(0, u30.AbsoluteSize.X + 12, 0.5, 0);
    end;

    local u63 = nil;

    u40 = function() -- Line: 486
        -- upvalues: u37 (ref), u63 (ref), u25 (copy), TextBox (copy), Frame (copy), DialogMotion (ref), ImageLabel (copy), TextButton (copy), Frame2 (copy), ScreenGui (copy)
        if u37 then
            return;
        end;

        u37 = true;
        u63:Disconnect();

        if u25:GetAttribute("DialogVisible") ~= true then
            u25:SetAttribute("DialogOpen", nil);
        end;

        if TextBox:IsFocused() then
            TextBox:ReleaseFocus();
        end;

        Frame.Interactable = false;
        DialogMotion.Close(ImageLabel, {
            shade = TextButton,
            fill = Frame2
        }, function() -- Line: 493
            -- upvalues: ScreenGui (ref)
            if ScreenGui.Parent then
                ScreenGui:Destroy();
            end;
        end);
    end;

    u63 = UserInputService.InputBegan:Connect(function(p64) -- Line: 498
        -- upvalues: u37 (ref), GameAudio (ref), u40 (ref)
        if u37 then
            return;
        end;

        if p64.KeyCode == Enum.KeyCode.Escape or p64.KeyCode == Enum.KeyCode.ButtonB then
            GameAudio.Play("DialogCancel");
            u40();
        end;
    end);
    TextBox:GetPropertyChangedSignal("Text"):Connect(rebuild);
    TextBox.FocusLost:Connect(function(p65) -- Line: 506
        -- upvalues: u36 (ref), u37 (ref), GameAudio (ref), u40 (ref), u29 (copy)
        if p65 and u36 then
            if u37 then
                return;
            end;

            GameAudio.Play("DialogClose");
            u40();
            u29(u36);
        end;
    end);
    ImageButton.Activated:Connect(function() -- Line: 509
        -- upvalues: GameAudio (ref), u40 (ref)
        GameAudio.Play("DialogCancel");
        u40();
    end);
    TextButton.Activated:Connect(function() -- Line: 513
        -- upvalues: GameAudio (ref), u40 (ref)
        GameAudio.Play("DialogCancel");
        u40();
    end);
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    u25:SetAttribute("DialogOpen", true);
    ScreenGui.Parent = u25;
    resize();
    rebuild();
    GameAudio.Play("DialogOpen");
    DialogMotion.Open(ImageLabel, {
        shadeAlpha = 0.5,
        shade = TextButton,
        fill = Frame2,

        onDone = function() -- Line: 528, Name: onDone
            -- upvalues: u37 (ref), UserInputService (ref), TextBox (copy), GuiService (ref), ScrollingFrame2 (copy)
            if u37 then
                return;
            end;

            if UserInputService.KeyboardEnabled and not UserInputService.TouchEnabled then
                if not UserInputService:GetFocusedTextBox() then
                    TextBox:CaptureFocus();
                end;
            else
                local v66 = UserInputService.GamepadEnabled and (not GuiService.SelectedObject and ScrollingFrame2:FindFirstChildWhichIsA("TextButton"));

                if v66 then
                    GuiService.SelectedObject = v66;
                end;
            end;
        end
    });

    if UserInputService.KeyboardEnabled and not UserInputService.TouchEnabled then
        task.defer(function() -- Line: 541
            -- upvalues: u37 (ref), TextBox (copy)
            if not u37 then
                TextBox:CaptureFocus();
            end;
        end);
    elseif UserInputService.GamepadEnabled then
        task.defer(function() -- Line: 543
            -- upvalues: ScrollingFrame2 (copy), u37 (ref), GuiService (ref)
            local v67 = ScrollingFrame2:FindFirstChildWhichIsA("TextButton");

            if v67 and not u37 then
                GuiService.SelectedObject = v67;
            end;
        end);
    end;

    return u40;
end;

return v1;