-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
require(script_Parent.ChefLevels);
local InventoryChrome = require(script_Parent.InventoryChrome);
local Cooking = require(script_Parent.Cooking);
local DinerConfig = require(script_Parent.DinerConfig);
local FoodEffects = require(script_Parent.FoodEffects);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local InventoryConfig = require(script_Parent.InventoryConfig);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local u1 = {};
local LocalPlayer = Players.LocalPlayer;
local Color3_fromRGB_ret = Color3.fromRGB(248, 253, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(192, 225, 240);
local Color3_fromRGB_ret3 = Color3.fromRGB(118, 248, 200);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 221, 130);
local Color3_fromRGB_ret5 = Color3.fromRGB(22, 83, 108);
local Color3_fromRGB_ret6 = Color3.fromRGB(10, 43, 59);
local Color3_fromRGB_ret7 = Color3.fromRGB(48, 119, 143);
local u2 = { "All recipes", "Can cook now", "Cooked", "Not yet" };
local u3 = { "No recipes on this menu.", "No complete sets yet. Try All recipes to see what\'s missing.", "You haven\'t cooked any of these dishes yet.", "You\'ve made every dish on this menu!" };

local function nameOf(p4: number) -- Line: 35
    -- upvalues: ItemAtlas (copy)
    local v5 = ItemAtlas[p4];

    if v5 then
        return v5.name;
    end;

    return "Item " .. p4;
end;

function u1.Seconds(p6: number) -- Line: 40
    return string.format("%gs", math.round(p6 * 10) / 10);
end;

local function frame(p7: userdata, p8: string) -- Line: 44
    local Frame = Instance.new("Frame");
    Frame.Name = p8;
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p7;

    return Frame;
end;

local function label(p9: userdata, p10: string, p11: string, p12: number, p13, p14: boolean?) -- Line: 53
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p10;
    TextLabel.BackgroundTransparency = 1;
    local v15;

    if p14 then
        v15 = InventoryChrome.FONT;
    else
        v15 = InventoryChrome.FONT_BODY;
    end;

    TextLabel.FontFace = v15;
    TextLabel.TextColor3 = p13;
    TextLabel.TextSize = p12;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Text = p11;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.Parent = p9;

    return TextLabel;
end;

local function sprite(p16: userdata, p17: number, p18: number, p19: number, p20: number) -- Line: 67
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Sprite";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p16;
    Frame.Position = UDim2.fromOffset(p19, p20);
    Frame.Size = UDim2.fromOffset(p18, p18);
    local v21 = ItemAtlas[p17];

    if v21 then
        ItemIcon.Draw(Frame, v21, UDim2.fromScale(1, 1));
    end;
end;

local function divider(p22: userdata) -- Line: 75
    -- upvalues: Color3_fromRGB_ret7 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Divider";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p22;
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame.Size = UDim2.new(1, 0, 0, 1);

    return Frame;
end;

local function stack(p23: userdata, p24: number) -- Line: 84
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, p24);
    UIListLayout.Parent = p23;

    return UIListLayout;
end;

local function scroll(p25: userdata, p26: string, p27: number) -- Line: 92
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = p26;
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret2;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.Parent = p25;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, p27);
    UIListLayout.Parent = ScrollingFrame;
    UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 103
        -- upvalues: ScrollingFrame (copy), UIListLayout (copy)
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y + 4);
    end);

    return ScrollingFrame;
end;

local function paragraph(p28: userdata, p29: string, p30: string, p31: number, p32, p33: boolean?) -- Line: 110
    -- upvalues: label (copy)
    local v34 = label(p28, p29, p30, p31, p32, p33);
    v34.Size = UDim2.new(1, 0, 0, 0);
    v34.AutomaticSize = Enum.AutomaticSize.Y;
    v34.TextWrapped = true;

    return v34;
end;

local function journalText(p35: any, p36: number) -- Line: 118
    -- upvalues: Cooking (copy)
    if not p35 then
        return "Loading journal...";
    end;

    local v37 = p35[p36];

    return not v37 and "Not cooked yet" or string.format("Best %d%%  %s    Cooked %dx", v37.best, string.rep("★", Cooking.Stars(v37.best, false)), v37.n);
end;

local function stockFor(p38: table?) -- Line: 128
    -- upvalues: Cooking (copy), InventoryConfig (copy), LocalPlayer (copy)
    if p38 then
        return p38;
    end;

    local v39 = {};

    for _, v in ipairs(Cooking.RECIPES) do
        for i in pairs(Cooking.Needs(v)) do
            if not v39[i] then
                v39[i] = InventoryConfig.Movable(LocalPlayer, i);
            end;
        end;
    end;

    return v39;
end;

local function hasAll(p40: table, p41: table) -- Line: 139
    for i, v in pairs(p41) do
        if (p40[i] or 0) < v then
            return false;
        end;
    end;

    return true;
end;

local function hasScroll(p42: any, p43: boolean) -- Line: 146
    -- upvalues: InventoryConfig (copy), LocalPlayer (copy)
    return p43 or not p42.needs or InventoryConfig.Count(LocalPlayer, p42.needs) > 0;
end;

local function serveTimes(p44: userdata, p45: any, p46: boolean) -- Line: 150
    -- upvalues: Cooking (copy), label (copy), Color3_fromRGB_ret4 (copy), AssetImages (copy), u1 (copy), Color3_fromRGB_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Serve";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p44;
    Frame.Size = UDim2.new(1, 0, 0, p46 and 46 or 49);

    for i, v in ipairs(Cooking.HEATS) do
        local name = v.name;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = name;
        Frame2.BackgroundTransparency = 1;
        Frame2.Size = UDim2.fromScale(1, 1);
        Frame2.Parent = Frame;
        Frame2.Position = UDim2.fromScale((i - 1) / 3, 0);
        Frame2.Size = UDim2.fromScale(0.3333333333333333, 1);
        local v47 = label(Frame2, "Heat", v.name, p46 and 13 or 15, Color3_fromRGB_ret4, true);
        v47.Position = UDim2.fromOffset(22, 1);
        v47.Size = UDim2.new(1, -22, 0, 21);
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Flame";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get("particles.png");
        ImageLabel.ImageRectOffset = Vector2.new(416, 64);
        ImageLabel.ImageRectSize = Vector2.new(32, 32);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ImageColor3 = v.color;
        ImageLabel.Size = UDim2.fromOffset(20, 20);
        ImageLabel.Position = UDim2.fromOffset(0, 1);
        ImageLabel.Parent = Frame2;
        local v48 = label(Frame2, "Time", "Serve " .. u1.Seconds(p45.punch / v.rate), p46 and 13 or 15, Color3_fromRGB_ret);
        v48.Position = UDim2.fromOffset(2, 22);
        v48.Size = UDim2.new(1, -2, 0, 21);
    end;
end;

local function ingredients(u49: userdata, p50: any, u51: table, p52: boolean, u53: boolean) -- Line: 179
    -- upvalues: Cooking (copy), sprite (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), label (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret7 (copy), ItemAtlas (copy), Color3_fromRGB_ret3 (copy), u1 (copy), serveTimes (copy), InventoryConfig (copy), LocalPlayer (copy)
    local u54 = Cooking.Needs(p50);
    local u55 = u53 and 24 or 28;
    local u56 = u53 and 68 or 124;

    local function row(p57: number?, p58: string, p59: string, p60: string, p61) -- Line: 183
        -- upvalues: u55 (copy), u49 (copy), sprite (ref), u53 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret4 (ref), label (ref), u56 (copy), Color3_fromRGB_ret2 (ref)
        local v62 = not p57 and 22 or u55 + 4;
        local Frame = Instance.new("Frame");
        Frame.Name = not p57 and "Columns" or "Item_" .. p57;
        Frame.BackgroundTransparency = 1;
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.Parent = u49;
        Frame.Size = UDim2.new(1, 0, 0, v62);
        Frame.AutomaticSize = Enum.AutomaticSize.Y;
        local v63 = not p57 and 0 or u55 + 8;

        if p57 then
            sprite(Frame, p57, u55, 0, 2);
        end;

        local v64;

        if p57 then
            v64 = Color3_fromRGB_ret;
        else
            v64 = Color3_fromRGB_ret4;
        end;

        local v65 = label(Frame, "Ingredient", p59, u53 and 14 or 16, v64, not p57);
        v65.Size = UDim2.new(1, 0, 0, 0);
        v65.AutomaticSize = Enum.AutomaticSize.Y;
        v65.TextWrapped = true;
        v65.Position = UDim2.fromOffset(v63, 0);
        v65.Size = UDim2.new(1, -v63 - u56 - 91, 0, v62);
        local v66;

        if p57 then
            v66 = Color3_fromRGB_ret2;
        else
            v66 = Color3_fromRGB_ret4;
        end;

        local v67 = label(Frame, "AddTime", p58, u53 and 13 or 14, v66, not p57);
        v67.Position = UDim2.new(1, -u56 - 90, 0, 0);
        v67.Size = UDim2.fromOffset(u56, v62);
        v67.TextXAlignment = Enum.TextXAlignment.Center;
        local v68 = label(Frame, "Quantity", p60, u53 and 13 or 14, p61, true);
        v68.Size = UDim2.fromOffset(86, v62);
        v68.Position = UDim2.new(1, -86, 0, 0);
        v68.TextXAlignment = Enum.TextXAlignment.Right;
    end;

    row(nil, u53 and "On Low" or "Add on Low", p52 and "Pantry" or "Ingredients", "Have / Need", Color3_fromRGB_ret4);
    local Frame = Instance.new("Frame");
    Frame.Name = "Divider";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = u49;
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame.Size = UDim2.new(1, 0, 0, 1);

    local function ingredient(p69: number, p70: string) -- Line: 204
        -- upvalues: u51 (copy), u54 (copy), row (copy), ItemAtlas (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref)
        local v71 = u51[p69] or 0;
        local v72 = u54[p69];
        local v73 = ItemAtlas[p69];
        local v74;

        if v73 then
            v74 = v73.name;
        else
            v74 = "Item " .. p69;
        end;

        local string_format_ret = string.format("%d / %d", v71, v72);
        local v75;

        if v72 <= v71 then
            v75 = Color3_fromRGB_ret3;
        else
            v75 = Color3_fromRGB_ret4;
        end;

        row(p69, p70, v74, string_format_ret, v75);
    end;

    local table_clone_ret = table.clone(p50.steps);
    table.sort(table_clone_ret, function(p76, p77) -- Line: 209
        return p76.at < p77.at;
    end);

    for _, v in ipairs(table_clone_ret) do
        if v.at == 0 or v.anytime then
            local id = v.id;
            local v78 = v.anytime and "Anytime" or "Start";
            local v79 = u51[id] or 0;
            local v80 = u54[id];
            local v81 = ItemAtlas[id];
            local v82;

            if v81 then
                v82 = v81.name;
            else
                v82 = "Item " .. id;
            end;

            local string_format_ret = string.format("%d / %d", v79, v80);
            local v83;

            if v80 <= v79 then
                v83 = Color3_fromRGB_ret3;
            else
                v83 = Color3_fromRGB_ret4;
            end;

            row(id, v78, v82, string_format_ret, v83);
        end;
    end;

    for _, v in ipairs({ Cooking.SUGAR, Cooking.SALT, Cooking.PEPPER }) do
        if u54[v] then
            local v84 = u51[v] or 0;
            local v85 = u54[v];
            local v86 = ItemAtlas[v];
            local v87;

            if v86 then
                v87 = v86.name;
            else
                v87 = "Item " .. v;
            end;

            local string_format_ret = string.format("%d / %d", v84, v85);
            local v88;

            if v85 <= v84 then
                v88 = Color3_fromRGB_ret3;
            else
                v88 = Color3_fromRGB_ret4;
            end;

            row(v, "Start", v87, string_format_ret, v88);
        end;
    end;

    for _, v in ipairs(table_clone_ret) do
        if v.at > 0 and not v.anytime then
            local id = v.id;
            local v89 = u1.Seconds(v.at);
            local v90 = u51[id] or 0;
            local v91 = u54[id];
            local v92 = ItemAtlas[id];
            local v93;

            if v92 then
                v93 = v92.name;
            else
                v93 = "Item " .. id;
            end;

            local string_format_ret = string.format("%d / %d", v90, v91);
            local v94;

            if v91 <= v90 then
                v94 = Color3_fromRGB_ret3;
            else
                v94 = Color3_fromRGB_ret4;
            end;

            row(id, v89, v93, string_format_ret, v94);
        end;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Divider";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.Parent = u49;
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame2.Size = UDim2.new(1, 0, 0, 1);
    serveTimes(u49, p50, u53);

    if p50.needs and not p52 then
        local v95 = (not p50.needs or InventoryConfig.Count(LocalPlayer, p50.needs) > 0) and "Owned: " or "Requires: ";
        local needs = p50.needs;
        local v96 = ItemAtlas[needs];
        local v97;

        if v96 then
            v97 = v96.name;
        else
            v97 = "Item " .. needs;
        end;

        local v98;

        if not p50.needs or InventoryConfig.Count(LocalPlayer, p50.needs) > 0 then
            v98 = Color3_fromRGB_ret3;
        else
            v98 = Color3_fromRGB_ret4;
        end;

        local v99 = label(u49, "Scroll", v95 .. v97, 14, v98, nil);
        v99.Size = UDim2.new(1, 0, 0, 0);
        v99.AutomaticSize = Enum.AutomaticSize.Y;
        v99.TextWrapped = true;
    end;
end;

local function recipePage(p100: userdata, p101: any, p102: number, p103: any, p104: table, p105: boolean, p106: boolean) -- Line: 227
    -- upvalues: sprite (copy), ItemAtlas (copy), Color3_fromRGB_ret4 (copy), label (copy), FoodEffects (copy), Color3_fromRGB_ret3 (copy), Cooking (copy), Color3_fromRGB_ret2 (copy), ingredients (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Page";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p100;
    Frame.Size = UDim2.new(1, -10, 0, 0);
    Frame.AutomaticSize = Enum.AutomaticSize.Y;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, p106 and 3 or 5);
    UIListLayout.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Dish";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.Parent = Frame;
    local v107 = p106 and 52 or 64;
    Frame2.Size = UDim2.new(1, 0, 0, v107 + 4);
    Frame2.AutomaticSize = Enum.AutomaticSize.Y;
    sprite(Frame2, p101.result, v107, 0, 2);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Heading";
    Frame3.BackgroundTransparency = 1;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.Parent = Frame2;
    Frame3.Position = UDim2.fromOffset(v107 + 10, 0);
    Frame3.Size = UDim2.new(1, -v107 - 10, 0, 0);
    Frame3.AutomaticSize = Enum.AutomaticSize.Y;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Padding = UDim.new(0, 2);
    UIListLayout2.Parent = Frame3;
    local result = p101.result;
    local v108 = ItemAtlas[result];
    local v109;

    if v108 then
        v109 = v108.name;
    else
        v109 = "Item " .. result;
    end;

    local v110 = label(Frame3, "Name", v109, p106 and 20 or 23, Color3_fromRGB_ret4, true);
    v110.Size = UDim2.new(1, 0, 0, 0);
    v110.AutomaticSize = Enum.AutomaticSize.Y;
    v110.TextWrapped = true;
    local _, v111 = FoodEffects.Describe(p101.result);
    local v112 = FoodEffects.DISHES[p101.result];
    local v113;

    if v112 and v112.poison then
        v113 = Color3_fromRGB_ret4;
    else
        v113 = Color3_fromRGB_ret3;
    end;

    local v114 = label(Frame3, "Effect", v111, p106 and 15 or 16, v113, nil);
    v114.Size = UDim2.new(1, 0, 0, 0);
    v114.AutomaticSize = Enum.AutomaticSize.Y;
    v114.TextWrapped = true;
    local result2 = p101.result;
    local v115;

    if p103 then
        local v116 = p103[result2];
        v115 = not v116 and "Not cooked yet" or string.format("Best %d%%  %s    Cooked %dx", v116.best, string.rep("★", Cooking.Stars(v116.best, false)), v116.n);
    else
        v115 = "Loading journal...";
    end;

    local v117 = label(Frame3, "Journal", v115, p106 and 13 or 14, Color3_fromRGB_ret2, nil);
    v117.Size = UDim2.new(1, 0, 0, 0);
    v117.AutomaticSize = Enum.AutomaticSize.Y;
    v117.TextWrapped = true;

    if p101.tiers then
        local v118 = Cooking.OVENS[p102];
        local v119 = v118 and v118.failBelow or Cooking.FAIL_BELOW;
        local v120 = 100;

        for _, v in ipairs(p101.tiers) do
            local math_max_ret = math.max(v119, v[1]);
            local v121 = v[2];
            local v122;

            if v120 == 100 then
                v122 = math_max_ret .. "%+";
            else
                v122 = math_max_ret .. "% to " .. v120 .. "%";
            end;

            local v123 = v121 == p101.result and "" or " (" .. FoodEffects.Describe(v121) .. ")";
            local v124 = ItemAtlas[v121];
            local v125;

            if v124 then
                v125 = v124.name;
            else
                v125 = "Item " .. v121;
            end;

            local v126 = label(Frame, "Quality", v122 .. "   " .. v125 .. v123, 14, Color3_fromRGB_ret2, nil);
            v126.Size = UDim2.new(1, 0, 0, 0);
            v126.AutomaticSize = Enum.AutomaticSize.Y;
            v126.TextWrapped = true;
            v120 = math_max_ret - 1;
        end;
    end;

    ingredients(Frame, p101, p104, p105, p106);

    if p105 then
        local v127 = label(Frame, "Hint", "Diner orders use pantry stock. Serve the dish to a customer.", 14, Color3_fromRGB_ret2, nil);
        v127.Size = UDim2.new(1, 0, 0, 0);
        v127.AutomaticSize = Enum.AutomaticSize.Y;
        v127.TextWrapped = true;

        return;
    end;

    local v128 = label(Frame, "Hint", "The oven adds starting items, spices and anytime ingredients for you. Add the rest when prompted, then punch to serve.", 14, Color3_fromRGB_ret2, nil);
    v128.Size = UDim2.new(1, 0, 0, 0);
    v128.AutomaticSize = Enum.AutomaticSize.Y;
    v128.TextWrapped = true;
end;

local function searchKey(p129: any, p130: string) -- Line: 268
    -- upvalues: ItemAtlas (copy), Cooking (copy)
    local v131 = {};
    local result = p129.result;
    local v132 = ItemAtlas[result];
    local v133;

    if v132 then
        v133 = v132.name;
    else
        v133 = "Item " .. result;
    end;

    v131[1], v131[2] = v133, p130;

    for i in pairs(Cooking.Needs(p129)) do
        local v134 = ItemAtlas[i];
        local v135;

        if v134 then
            v135 = v134.name;
        else
            v135 = "Item " .. i;
        end;

        table.insert(v131, v135);
    end;

    return string.lower(table.concat(v131, " "));
end;

local function searchBox(p136: userdata) -- Line: 274
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret6 (copy), InventoryChrome (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local v137 = GameConsole.Box("ImageLabel", p136, "Search", Color3_fromRGB_ret6, 0);
    v137.Size = UDim2.new(1, -136, 0, 44);
    local v138 = InventoryChrome.Icon(v137, "search");
    v138.Position = UDim2.fromOffset(12, 11);
    v138.Size = UDim2.fromOffset(20, 20);
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "Query";
    TextBox.BackgroundTransparency = 1;
    TextBox.ClearTextOnFocus = false;
    TextBox.PlaceholderText = "Search";
    TextBox.PlaceholderColor3 = Color3_fromRGB_ret2;
    TextBox.TextColor3 = Color3_fromRGB_ret;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.TextSize = 15;
    TextBox.FontFace = InventoryChrome.FONT_BODY;
    TextBox.Text = "";
    TextBox.ClipsDescendants = true;
    TextBox.Size = UDim2.new(1, -47, 0, 44);
    TextBox.Position = UDim2.fromOffset(36, -1);
    TextBox.Parent = v137;

    return TextBox;
end;

function u1.Mount(u139: userdata, u140: number, u141: function) -- Line: 302
    -- upvalues: searchBox (copy), GameConsole (copy), Color3_fromRGB_ret5 (copy), scroll (copy), Color3_fromRGB_ret2 (copy), label (copy), Color3_fromRGB_ret7 (copy), InventoryChrome (copy), recipePage (copy), InventoryConfig (copy), LocalPlayer (copy), Cooking (copy), ItemAtlas (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), sprite (copy), FoodEffects (copy), searchKey (copy), GameAudio (copy), u2 (copy), DinerConfig (copy), u3 (copy), stockFor (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Recipes";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = u139;
    local u142 = searchBox(Frame);
    local v143, u144 = GameConsole.PixelButton(Frame, "Filter", Color3_fromRGB_ret5);
    v143.Size = UDim2.fromOffset(132, 44);
    v143.Position = UDim2.new(1, -132, 0, 0);
    u144.TextSize = 14;
    local u145 = scroll(Frame, "Index", 3);
    u145.Position = UDim2.fromOffset(0, 49);
    u145.Size = UDim2.new(1, 0, 1, -49);
    local u146 = label(u145, "Empty", "", 14, Color3_fromRGB_ret2, nil);
    u146.Size = UDim2.new(1, 0, 0, 0);
    u146.AutomaticSize = Enum.AutomaticSize.Y;
    u146.TextWrapped = true;
    u146.Size = UDim2.new(1, -10, 0, 44);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Divider";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.Parent = u139;
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame2.Size = UDim2.new(1, 0, 0, 1);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Details";
    Frame3.BackgroundTransparency = 1;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.Parent = u139;
    local u147 = scroll(Frame3, "Instructions", 0);
    u147.Size = UDim2.new(1, 0, 1, -54);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Footer";
    Frame4.BackgroundTransparency = 1;
    Frame4.Size = UDim2.fromScale(1, 1);
    Frame4.Parent = Frame3;
    Frame4.Position = UDim2.new(0, 0, 1, -51);
    Frame4.Size = UDim2.new(1, 0, 0, 51);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Divider";
    Frame5.BackgroundTransparency = 1;
    Frame5.Size = UDim2.fromScale(1, 1);
    Frame5.Parent = Frame4;
    Frame5.BorderSizePixel = 0;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame5.Size = UDim2.new(1, 0, 0, 1);
    local u148 = label(Frame4, "Status", "", 14, Color3_fromRGB_ret2);
    u148.Size = UDim2.new(1, -146, 1, -4);
    u148.Position = UDim2.fromOffset(0, 4);
    u148.TextWrapped = true;
    local u149, u150 = GameConsole.PixelButton(Frame4, "CookThis", GameConsole.ACCENT);
    u149.Position = UDim2.new(1, -138, 0, 6);
    u149.Size = UDim2.fromOffset(138, 45);
    u150.TextSize = 16;
    local u151 = {};
    local u152 = nil;
    local u153 = nil;
    local u154 = nil;
    local u155 = false;
    local u156 = false;
    local u157 = 1;
    local u158 = {};
    local u159 = false;

    local function selectRecipe(p160) -- Line: 341
        -- upvalues: u152 (ref), u151 (copy), InventoryChrome (ref), u147 (copy), Frame3 (copy), recipePage (ref), u140 (copy), u153 (ref), u158 (ref), u159 (ref), u156 (ref), InventoryConfig (ref), LocalPlayer (ref), u155 (ref), Cooking (ref), ItemAtlas (ref), u149 (copy), u150 (copy), u148 (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret3 (ref)
        local v161 = u152 ~= p160;
        u152 = p160;

        for _, v in ipairs(u151) do
            local v162 = v.recipe == p160;
            v.stripe.Visible = v162;
            local v163;

            if v162 then
                v163 = InventoryChrome.ButtonColors.Primary;
            else
                v163 = InventoryChrome.ButtonColors.Secondary;
            end;

            v.button.ImageColor3 = v163;
            v.button.ImageTransparency = v162 and 0 or 0.34;
        end;

        local v164;

        if v161 then
            v164 = Vector2.zero;
        else
            v164 = u147.CanvasPosition;
        end;

        local Page = u147:FindFirstChild("Page");

        if Page then
            Page:Destroy();
        end;

        Frame3.Visible = p160 ~= nil;

        if not p160 then
            return;
        end;

        Frame3.Name = "Recipe_" .. p160.result;
        recipePage(u147, p160, u140, u153, u158, u159, u156);
        u147.CanvasPosition = v164;
        local v165 = u159 or (not p160.needs or InventoryConfig.Count(LocalPlayer, p160.needs) > 0);
        local v166 = not u155;

        if v166 then
            if v165 then
                local v167 = u158;
                local v168 = Cooking.Opening(p160);
                v166 = true;

                for i, v in pairs(v168) do
                    if (v167[i] or 0) < v then
                        v166 = false;
                        break;
                    end;
                end;
            else
                v166 = v165;
            end;
        end;

        local v169 = 0;
        local v170 = 0;
        local v171 = "";

        for i, v in pairs(Cooking.Needs(p160)) do
            local v172 = v - (u158[i] or 0);

            if v172 > 0 then
                v169 = v169 + v172;
                v170 = v170 + 1;
                local v173 = ItemAtlas[i];

                if v173 then
                    v171 = v173.name;
                else
                    v171 = "Item " .. i;
                end;
            end;
        end;

        local v174;

        if v170 == 1 and #v171 <= 16 then
            v174 = v169 .. " " .. v171;
        else
            v174 = v169 .. (v169 == 1 and " item" or " items");
        end;

        u149.Name = v166 and "CookThis" or "Unavailable";
        u149.Active = v166;
        u149.Selectable = v166;
        local v175;

        if v166 then
            v175 = InventoryChrome.ButtonColors.Primary;
        else
            v175 = InventoryChrome.ButtonColors.Disabled;
        end;

        u149.ImageColor3 = v175;
        u150.Text = v166 and "Cook this" or (u155 and "In use" or (v165 and "Need items" or "Need scroll"));
        local v176;

        if u155 then
            v176 = Color3_fromRGB_ret2;
        elseif v169 > 0 or not v165 then
            v176 = Color3_fromRGB_ret4;
        else
            v176 = Color3_fromRGB_ret3;
        end;

        u148.TextColor3 = v176;
        local v177;

        if u155 then
            v177 = "Oven is cooking";
        elseif v165 then
            if v169 == 0 then
                v177 = "All ingredients ready";
            elseif v166 then
                v177 = "Need " .. v174 .. " later";
            else
                v177 = "Missing " .. v174;
            end;
        else
            v177 = "Recipe scroll required";
        end;

        u148.Text = v177;
    end;

    u149.Activated:Connect(function() -- Line: 384
        -- upvalues: u152 (ref), u149 (copy), u155 (ref), u141 (copy)
        if u152 and (u149.Active and not u155) then
            u141(u152);
        end;
    end);
    local table_clone_ret = table.clone(Cooking.RECIPES);
    table.sort(table_clone_ret, function(p178, p179) -- Line: 390
        -- upvalues: ItemAtlas (ref)
        local result = p178.result;
        local v180 = ItemAtlas[result];
        local v181;

        if v180 then
            v181 = v180.name;
        else
            v181 = "Item " .. result;
        end;

        local result2 = p179.result;
        local v182 = ItemAtlas[result2];
        local v183;

        if v182 then
            v183 = v182.name;
        else
            v183 = "Item " .. result2;
        end;

        return v181 < v183;
    end);

    for i, v in ipairs(table_clone_ret) do
        local v184, v185 = GameConsole.PixelButton(u145, "Dish_" .. v.result, Color3_fromRGB_ret5);
        v184.Size = UDim2.new(1, -9, 0, 60);
        v184.SelectionOrder = i;
        v184.AutoButtonColor = true;
        sprite(v184, v.result, 36, 10, 10);
        local result = v.result;
        local v186 = ItemAtlas[result];
        local v187;

        if v186 then
            v187 = v186.name;
        else
            v187 = "Item " .. result;
        end;

        v185.Text = v187;
        v185.Position = UDim2.fromOffset(53, 4);
        v185.Size = UDim2.new(1, -65, 0, 25);
        v185.TextXAlignment = Enum.TextXAlignment.Left;
        v185.TextSize = 15;
        v185.TextTruncate = Enum.TextTruncate.AtEnd;
        local v188 = FoodEffects.Describe(v.result);
        local v189 = FoodEffects.DISHES[v.result];
        local v190;

        if v189 and v189.poison then
            v190 = Color3_fromRGB_ret4;
        else
            v190 = Color3_fromRGB_ret2;
        end;

        local v191 = label(v184, "Preview", v188, 13, v190);
        v191.Position = UDim2.fromOffset(53, 28);
        v191.Size = UDim2.new(1, -65, 0, 21);
        v191.TextTruncate = Enum.TextTruncate.AtEnd;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Divider";
        Frame6.BackgroundTransparency = 1;
        Frame6.Size = UDim2.fromScale(1, 1);
        Frame6.Parent = v184;
        Frame6.BorderSizePixel = 0;
        Frame6.BackgroundTransparency = 0;
        Frame6.BackgroundColor3 = Color3_fromRGB_ret7;
        Frame6.Size = UDim2.new(1, 0, 0, 1);
        Frame6.BackgroundColor3 = Color3_fromRGB_ret4;
        Frame6.Position = UDim2.fromOffset(3, 6);
        Frame6.Size = UDim2.new(0, 4, 1, -16);
        local v192 = {
            button = v184,
            recipe = v,
            key = searchKey(v, v188),
            name = v185,
            stripe = Frame6
        };
        table.insert(u151, v192);
        v184.Activated:Connect(function() -- Line: 414
            -- upvalues: GameAudio (ref), selectRecipe (copy), v (copy)
            GameAudio.Play("InventorySelect");
            selectRecipe(v);
        end);
    end;

    local function showRows(p193: boolean) -- Line: 420
        -- upvalues: u144 (copy), u2 (ref), u157 (ref), u142 (copy), DinerConfig (ref), LocalPlayer (ref), u151 (copy), u159 (ref), InventoryConfig (ref), u158 (ref), Cooking (ref), u153 (ref), FoodEffects (ref), u154 (ref), u152 (ref), u146 (copy), u3 (ref), u145 (copy), selectRecipe (copy)
        u144.Text = u2[u157];
        local v194 = u142.Text:lower():match("^%s*(.-)%s*$") or "";
        local v195 = DinerConfig.DecodeMenu(LocalPlayer:GetAttribute(DinerConfig.MENU_ATTRIBUTE));
        local v196 = (1 / 0);
        local v197 = nil;
        local v198 = false;

        for i, v in ipairs(u151) do
            local recipe = v.recipe;
            local result = recipe.result;
            local v199 = u159 or (not recipe.needs or InventoryConfig.Count(LocalPlayer, recipe.needs) > 0);
            local v200, v201;

            if v199 then
                local v202 = u158;
                local v203 = Cooking.Needs(recipe);
                v200 = v;
                v201 = i;
                v199 = true;

                for i2, v2 in pairs(v203) do
                    if (v202[i2] or 0) < v2 then
                        v199 = false;
                        break;
                    end;
                end;
            else
                v200 = v;
                v201 = i;
            end;

            local v204 = u153 and u153[result] ~= nil;

            if (#v195 == 0 or table.find(v195, result) ~= nil) and string.find(v200.key, v194, 1, true) ~= nil then
                if u157 == 1 then
                    v204 = true;
                elseif u157 == 2 and v199 then
                    v204 = v199;
                elseif u157 ~= 3 or not v204 then
                    if u157 == 4 and u153 ~= nil then
                        v204 = not v204;
                    else
                        v204 = false;
                    end;
                end;
            else
                v204 = false;
            end;

            v200.button.Visible = v204 == true;

            if v204 then
                local v205 = FoodEffects.DISHES[result];
                local v206;

                if result == u154 then
                    v206 = 0;
                elseif v199 then
                    v206 = 1;
                elseif v205 and v205.poison then
                    v206 = 4;
                elseif u159 or (not recipe.needs or InventoryConfig.Count(LocalPlayer, recipe.needs) > 0) then
                    local v207 = u158;
                    local v208 = Cooking.Opening(recipe);
                    local v209 = true;

                    for i2, v2 in pairs(v208) do
                        if (v207[i2] or 0) < v2 then
                            v209 = false;
                            break;
                        end;
                    end;

                    if v209 then
                        v206 = 2;
                    else
                        v206 = 3;
                    end;
                else
                    v206 = 3;
                end;

                local v210 = v206 * #u151 + v201;
                v200.button.LayoutOrder = v210;

                if v210 < v196 then
                    v197 = recipe;
                else
                    v210 = v196;
                end;

                if u152 == recipe then
                    v196 = v210;
                    v198 = true;
                else
                    v196 = v210;
                end;
            end;
        end;

        u146.Visible = v197 == nil;
        u146.Text = not u153 and u157 >= 3 and "Loading journal..." or (v194 ~= "" and "No match. Try a dish, ingredient or effect." or u3[u157]);

        if p193 or not v198 then
            u145.CanvasPosition = Vector2.zero;
        end;

        if v198 and not p193 then
            v197 = u152;
        end;

        selectRecipe(v197);
    end;

    local function layout() -- Line: 453
        -- upvalues: u139 (copy), Frame (copy), Frame2 (copy), Frame3 (copy), u156 (ref), selectRecipe (copy), u152 (ref)
        local math_round_ret = math.round(u139.AbsoluteSize.X);
        local math_round_ret2 = math.round(u139.AbsoluteSize.Y);
        local v211 = math_round_ret < 580;
        local math_round_ret3 = math.round(math_round_ret * 0.38);
        local math_clamp_ret = math.clamp(math_round_ret3, 245, 344);
        local math_floor_ret = math.floor(math_round_ret2 * 0.32);
        local math_clamp_ret2 = math.clamp(math_floor_ret, 110, 237);
        local v212 = v211 and 14 or 26;
        local v213;

        if v211 then
            v213 = UDim2.new(1, 0, 0, math_clamp_ret2);
        else
            v213 = UDim2.new(0, math_clamp_ret, 1, 0);
        end;

        Frame.Size = v213;
        local v214;

        if v211 then
            v214 = UDim2.new(1, 0, 0, 1);
        else
            v214 = UDim2.new(0, 1, 1, 0);
        end;

        Frame2.Size = v214;
        local v215;

        if v211 then
            v215 = UDim2.fromOffset(0, math_clamp_ret2 + 6);
        else
            v215 = UDim2.fromOffset(math_clamp_ret + 11, 0);
        end;

        Frame2.Position = v215;
        local v216;

        if v211 then
            v216 = UDim2.fromOffset(0, math_clamp_ret2 + v212);
        else
            v216 = UDim2.fromOffset(math_clamp_ret + v212, 0);
        end;

        Frame3.Position = v216;
        local v217;

        if v211 then
            v217 = UDim2.new(1, 0, 1, -math_clamp_ret2 - v212);
        else
            v217 = UDim2.new(1, -math_clamp_ret - v212, 1, 0);
        end;

        Frame3.Size = v217;
        local v218 = v211 or (math_round_ret < 780 and true or math_round_ret2 < 360);

        if u156 ~= v218 then
            u156 = v218;
            selectRecipe(u152);
        end;
    end;

    layout();
    u139:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
    v143.Activated:Connect(function() -- Line: 473
        -- upvalues: u157 (ref), u2 (ref), GameAudio (ref), showRows (copy)
        u157 = u157 % #u2 + 1;
        GameAudio.Play("InventorySelect");
        showRows(true);
    end);
    u142:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 478
        -- upvalues: showRows (copy)
        showRows(true);
    end);

    return function(p219: any, p220: number?, p221: boolean) -- Line: 480
        -- upvalues: LocalPlayer (ref), DinerConfig (ref), u159 (ref), u158 (ref), stockFor (ref), u154 (ref), u153 (ref), u155 (ref), u157 (ref), u142 (copy), showRows (copy)
        local Attribute = LocalPlayer:GetAttribute(DinerConfig.PANTRY_ATTRIBUTE);
        u159 = typeof(Attribute) == "string";
        local v222;

        if u159 then
            v222 = DinerConfig.DecodePantry(Attribute);
        else
            v222 = nil;
        end;

        u158 = stockFor(v222);
        local v223 = u154 ~= p220;
        u154 = p220;
        u153 = p219;
        u155 = p221;

        if v223 and p220 then
            u157 = 1;
            u142.Text = "";
        end;

        showRows(v223);
    end;
end;

return u1;