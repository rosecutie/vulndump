-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local InventoryChrome = require(script.Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script.Parent.GameAudio);
local GameConsole = require(script.Parent.GameConsole);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local v1 = {};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(16, 54, 76);
local Color3_fromRGB_ret2 = Color3.fromRGB(189, 230, 246);
local Color3_fromRGB_ret3 = Color3.fromRGB(132, 246, 193);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 219, 135);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 184, 111);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 185, 171);
local Color3_fromRGB_ret7 = Color3.fromRGB(67, 119, 144);
local Color3_fromRGB_ret8 = Color3.fromRGB(40, 99, 133);
local Color3_fromRGB_ret9 = Color3.fromRGB(31, 70, 92);
local Color3_fromRGB_ret10 = Color3.fromRGB(146, 54, 56);
local Color3_fromRGB_ret11 = Color3.fromRGB(10, 41, 52);
local u2 = { "Giga", "Meds", "Q-Scan", "Tele", "Shield", "Torp.", "Bolt", "Brain", "Drone", "Docs", "Supply", "Dipl." };
local u3 = {
    helm = "Starship Helm",
    reactor = "Starship Reactor",
    viewscreen = "Starship Viewscreen",
    reward = "Voyage rewards",
    warp = "Emergency Warp"
};

local function grouped(p4: number) -- Line: 38
    return tostring(p4):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function place(p5: userdata, p6: number, p7: number, p8: number, p9: number) -- Line: 42
    p5.Position = UDim2.fromOffset(p6, p7);
    p5.Size = UDim2.fromOffset(p8, p9);
end;

local function strip(p10: userdata, p11: string, p12, p13: number, p14: number, p15: number, p16: number) -- Line: 47
    -- upvalues: Color3_new_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p11;
    Frame.BackgroundTransparency = p12 and 0 or 1;
    Frame.BackgroundColor3 = p12 or Color3_new_ret;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 2;
    Frame.Position = UDim2.fromOffset(p13, p14);
    Frame.Size = UDim2.fromOffset(p15, p16);
    Frame.Parent = p10;

    return Frame;
end;

local function icon(p17: userdata, p18: number, p19: number, p20: number, p21: number) -- Line: 59
    -- upvalues: ItemAtlas (copy), Color3_new_ret (copy), ItemIcon (copy)
    local v22 = ItemAtlas[p18];

    if v22 then
        local Frame = Instance.new("Frame");
        Frame.Name = "Item" .. p18;
        Frame.BackgroundTransparency = 1;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 2;
        Frame.Position = UDim2.fromOffset(p19, p20);
        Frame.Size = UDim2.fromOffset(p21, p21);
        Frame.Parent = p17;
        ItemIcon.Draw(Frame, v22, UDim2.fromScale(1, 1));
    end;
end;

local function text(p23: userdata, p24: string, p25: string, p26, p27: number, p28: boolean) -- Line: 67
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p24;
    TextLabel.BackgroundTransparency = 1;
    local v29;

    if p28 then
        v29 = InventoryChrome.FONT;
    else
        v29 = InventoryChrome.FONT_BODY;
    end;

    TextLabel.FontFace = v29;
    TextLabel.TextColor3 = p26;
    TextLabel.TextSize = p27;
    TextLabel.Text = p25;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p23;

    return TextLabel;
end;

local function scroll(p30: userdata, p31: string, p32: number, p33: number, p34: number, p35: number) -- Line: 81
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = p31;
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret2;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.ZIndex = 2;
    ScrollingFrame.Position = UDim2.fromOffset(p32, p33);
    ScrollingFrame.Size = UDim2.fromOffset(p34, p35);
    ScrollingFrame.Parent = p30;

    return ScrollingFrame;
end;

local function fitText(p36: userdata) -- Line: 96
    p36.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    local TextSize = p36.TextSize;
    UITextSizeConstraint.MinTextSize = 12;
    UITextSizeConstraint.MaxTextSize = TextSize;
    UITextSizeConstraint.Parent = p36;
end;

local function logRows(u37: userdata, u38: number, u39: number) -- Line: 104
    -- upvalues: Color3_new_ret (copy), ItemAtlas (copy), ItemIcon (copy), InventoryChrome (copy), grouped (copy), Color3_fromRGB_ret7 (copy)
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 8);
    UIListLayout.Parent = u37;
    local u40 = 0;

    return function(p41: string?, p42, p43: boolean?, p44: number?) -- Line: 110, Name: row
        -- upvalues: u40 (ref), u37 (copy), Color3_new_ret (ref), ItemAtlas (ref), ItemIcon (ref), u39 (copy), InventoryChrome (ref)
        if not p41 or p41 == "" then
            return;
        end;

        u40 = u40 + 1;
        local Frame = Instance.new("Frame");
        Frame.Name = "Line";
        Frame.BackgroundTransparency = 1;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 2;
        Frame.Position = UDim2.fromOffset(0, 0);
        Frame.Size = UDim2.fromOffset(0, 0);
        Frame.Parent = u37;
        Frame.LayoutOrder = u40;
        Frame.AutomaticSize = Enum.AutomaticSize.Y;
        Frame.Size = UDim2.new(1, -10, 0, p44 and 32 or 0);
        local v45 = p44 and 40 or 0;
        local v46 = p44 and ItemAtlas[p44];

        if v46 then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Item" .. p44;
            Frame2.BackgroundTransparency = 1;
            Frame2.BackgroundColor3 = Color3_new_ret;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 2;
            Frame2.Position = UDim2.fromOffset(0, 0);
            Frame2.Size = UDim2.fromOffset(32, 32);
            Frame2.Parent = Frame;
            ItemIcon.Draw(Frame2, v46, UDim2.fromScale(1, 1));
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Text";
        TextLabel.BackgroundTransparency = 1;
        local v47;

        if p43 == true then
            v47 = InventoryChrome.FONT;
        else
            v47 = InventoryChrome.FONT_BODY;
        end;

        TextLabel.FontFace = v47;
        TextLabel.TextColor3 = p42 or Color3_new_ret;
        TextLabel.TextSize = u39 + (p43 and 1 or 0);
        TextLabel.Text = p41;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.ZIndex = 3;
        TextLabel.Parent = Frame;
        TextLabel.Position = UDim2.fromOffset(v45, 0);
        TextLabel.Size = UDim2.new(1, -v45, 0, p44 and 32 or 0);
        TextLabel.TextWrapped = true;
        TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    end, UIListLayout, function(p48: string, p49: number, p50: number, p51, p52: number?) -- Line: 125, Name: meter
        -- upvalues: u40 (ref), u38 (copy), u37 (copy), Color3_new_ret (ref), ItemAtlas (ref), ItemIcon (ref), grouped (ref), u39 (copy), InventoryChrome (ref), Color3_fromRGB_ret7 (ref)
        u40 = u40 + 1;
        local v53 = u38 - 10;
        local Frame = Instance.new("Frame");
        Frame.Name = "Meter";
        Frame.BackgroundTransparency = 1;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 2;
        Frame.Position = UDim2.fromOffset(0, 0);
        Frame.Size = UDim2.fromOffset(v53, 38);
        Frame.Parent = u37;
        Frame.LayoutOrder = u40;
        local v54 = p52 and 40 or 0;
        local v55 = p52 and ItemAtlas[p52];

        if v55 then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Item" .. p52;
            Frame2.BackgroundTransparency = 1;
            Frame2.BackgroundColor3 = Color3_new_ret;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 2;
            Frame2.Position = UDim2.fromOffset(0, 0);
            Frame2.Size = UDim2.fromOffset(32, 32);
            Frame2.Parent = Frame;
            ItemIcon.Draw(Frame2, v55, UDim2.fromScale(1, 1));
        end;

        local v56 = ("%s   %s / %s"):format(p48, tostring(p49):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), grouped(p50));
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Progress";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = InventoryChrome.FONT;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = u39;
        TextLabel.Text = v56;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.ZIndex = 3;
        TextLabel.Parent = Frame;
        TextLabel.Position = UDim2.fromOffset(v54, 0);
        TextLabel.Size = UDim2.fromOffset(v53 - v54, 24);
        TextLabel.TextScaled = true;
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
        local TextSize = TextLabel.TextSize;
        UITextSizeConstraint.MinTextSize = 12;
        UITextSizeConstraint.MaxTextSize = TextSize;
        UITextSizeConstraint.Parent = TextLabel;
        local v57 = Color3_fromRGB_ret7;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Track";
        Frame2.BackgroundTransparency = v57 and 0 or 1;
        Frame2.BackgroundColor3 = v57 or Color3_new_ret;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 2;
        Frame2.Position = UDim2.fromOffset(v54, 27);
        Frame2.Size = UDim2.fromOffset(v53 - v54, 6);
        Frame2.Parent = Frame;
        local v58 = p49 / math.max(1, p50);
        local math_clamp_ret = math.clamp(v58, 0, 1);
        local math_round_ret = math.round((v53 - v54) * math_clamp_ret);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "ProgressBar";
        Frame3.BackgroundTransparency = p51 and 0 or 1;
        Frame3.BackgroundColor3 = p51 or Color3_new_ret;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 2;
        Frame3.Position = UDim2.fromOffset(v54, 27);
        Frame3.Size = UDim2.fromOffset(math_round_ret, 6);
        Frame3.Parent = Frame;
    end;
end;

local function gauge(p59: userdata, p60: string, p61: number, p62: number, p63: number, p64: number) -- Line: 143
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), InventoryChrome (copy), Color3_fromRGB_ret7 (copy), Color3_new_ret (copy)
    local v65;

    if p61 >= 90 then
        v65 = Color3_fromRGB_ret3;
    elseif p61 >= 50 then
        v65 = Color3_fromRGB_ret4;
    elseif p61 >= 30 then
        v65 = Color3_fromRGB_ret5;
    else
        v65 = Color3_fromRGB_ret6;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p60;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.TextColor3 = v65;
    TextLabel.TextSize = p64 >= 110 and 16 or 14;
    TextLabel.Text = p60 .. " " .. p61 .. "%";
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p59;
    TextLabel.Position = UDim2.fromOffset(p62, p63);
    TextLabel.Size = UDim2.fromOffset(p64, 21);

    if p64 < 88 then
        TextLabel.TextScaled = true;
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
        local TextSize = TextLabel.TextSize;
        UITextSizeConstraint.MinTextSize = 12;
        UITextSizeConstraint.MaxTextSize = TextSize;
        UITextSizeConstraint.Parent = TextLabel;
    end;

    local v66 = Color3_fromRGB_ret7;
    local Frame = Instance.new("Frame");
    Frame.Name = p60 .. "Track";
    Frame.BackgroundTransparency = v66 and 0 or 1;
    Frame.BackgroundColor3 = v66 or Color3_new_ret;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 2;
    Frame.Position = UDim2.fromOffset(p62, p63 + 23);
    Frame.Size = UDim2.fromOffset(p64, 6);
    Frame.Parent = p59;
    local v67 = p64 * math.clamp(p61 / 100, 0, 1);
    local math_round_ret = math.round(v67);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = p60 .. "Bar";
    Frame2.BackgroundTransparency = v65 and 0 or 1;
    Frame2.BackgroundColor3 = v65 or Color3_new_ret;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 2;
    Frame2.Position = UDim2.fromOffset(p62, p63 + 23);
    Frame2.Size = UDim2.fromOffset(math_round_ret, 6);
    Frame2.Parent = p59;
end;

local function toolHint(p68: table) -- Line: 152
    local v69 = 0;

    for _, v in ipairs(p68) do
        if v.count > 0 then
            v69 = v69 + 1;
        end;
    end;

    if #p68 <= v69 then
        return nil;
    end;

    return (v69 == 0 and "You have no Star Tools." or ("You have %d of 12 Star Tools."):format(v69)) .. " Find Galactic Goodies in the Gem Store\'s Startopia section.";
end;

local function destination(p70: table, p71: function, p72: function) -- Line: 165
    -- upvalues: Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
    if p70.boss then
        p71("Defeat Growlactus to reach the Heart of the Galaxy. If you flee or lose, the ship drifts into The Desolate Waste.", Color3_fromRGB_ret6);

        return;
    end;

    p71("Next stop   " .. p70.target, Color3_fromRGB_ret4, true);
    local v73;

    if p70.miles < p70.requiredMiles then
        v73 = Color3_fromRGB_ret2;
    else
        v73 = Color3_fromRGB_ret3;
    end;

    p72("Star miles", p70.miles, p70.requiredMiles, v73);
    local v74;

    if p70.rating < p70.requiredRating then
        v74 = Color3_fromRGB_ret4;
    else
        v74 = Color3_fromRGB_ret3;
    end;

    p72("Ship rating", p70.rating, p70.requiredRating, v74);

    if p70.miles < p70.requiredMiles then
        p71(tostring(p70.requiredMiles - p70.miles):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " star miles to go.");

        return;
    end;

    if p70.rating < p70.requiredRating then
        p71("Upgrade your ship to raise its rating.", Color3_fromRGB_ret4);

        return;
    end;

    p71("You\'ll arrive on your next successful voyage!", Color3_fromRGB_ret3);
end;

local function toolGuide(p75: function) -- Line: 182
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), Color3_new_ret (copy)
    p75("Each tap spends one tool. A failed skill check can succeed on a retry. If a tool had no effect, try a different one.", Color3_fromRGB_ret2);
    p75("Exploration", Color3_fromRGB_ret4, true);
    p75("Tactical Drone scouts a destination and finds a target.", Color3_new_ret, false, 6532);
    p75("Teleporter takes your crew there or brings them home.", Color3_new_ret, false, 6526);
    p75("Quadriscanner investigates signals and clues.", Color3_new_ret, false, 6530);
    p75("AI Brain estimates your odds and handles computer trouble.", Color3_new_ret, false, 6520);
    p75("Ship and crew", Color3_fromRGB_ret4, true);
    p75("Galactibolt repairs equipment and restores ship health.", Color3_new_ret, false, 6522);
    p75("Space Meds treat the crew and restore crew health.", Color3_new_ret, false, 6524);
    p75("HyperShields protect the hull from incoming debris.", Color3_new_ret, false, 6518);
    p75("Gigablaster handles threats on board.", Color3_new_ret, false, 6528);
    p75("Growton Torpedo handles threats outside the ship.", Color3_new_ret, false, 6540);
    p75("Diplomacy", Color3_fromRGB_ret4, true);
    p75("Cyborg Diplomat talks to people and settles disputes.", Color3_new_ret, false, 6538);
    p75("Stellar Documents handle records and official requests.", Color3_new_ret, false, 6534);
    p75("Star Supplies deliver aid and restore reputation.", Color3_new_ret, false, 6536);
end;

local function voyageLog(p76: table, p77: function) -- Line: 201
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret2 (copy), toolHint (copy)
    if p76.state == "ACTIVE" then
        local target = p76.target;
        p77(target == "" and "No scanner target" or "Tac-Drone target   " .. target, Color3_fromRGB_ret4, true);
        p77(p76.ai, Color3_fromRGB_ret3);
    end;

    local v78 = p76.skillLine and p76.skillLine:find("[Skill Fail]", 1, true);
    local v79;

    if v78 then
        v79 = Color3_fromRGB_ret6;
    else
        v79 = Color3_fromRGB_ret2;
    end;

    p77(p76.skillLine, v79);

    if p76.state ~= "FAILED" then
        p77(p76.story);
    end;

    if p76.state ~= "ACTIVE" then
        local v80;

        if p76.state == "FAILED" then
            v80 = Color3_fromRGB_ret6;
        else
            v80 = Color3_fromRGB_ret3;
        end;

        p77(p76.ending, v80, true);

        return;
    end;

    if p76.anxious then
        p77("Your crew is getting anxious. They want to get to work!", Color3_fromRGB_ret4);
    end;

    for _, v in ipairs(p76.hazards) do
        p77(v.text, Color3_fromRGB_ret4);
    end;

    for i = #p76.hazards, 1, -1 do
        p77(p76.hazards[i].damage, Color3_fromRGB_ret6);
        local _ = i;
    end;

    p77(toolHint(p76.tools), Color3_fromRGB_ret4);
    p77("Wrench the helm to resume. Leaving the world triggers an emergency warp.", Color3_fromRGB_ret2);
end;

local function tray(p81: userdata, p82: table, p83: function, u84: function, p85: number, p86: number, p87: number, p88: number) -- Line: 224
    -- upvalues: scroll (copy), Color3_fromRGB_ret8 (copy), ItemAtlas (copy), Color3_new_ret (copy), ItemIcon (copy), u2 (copy), InventoryChrome (copy)
    local v89 = p88 < 205 and 4 or 7;
    local math_clamp_ret = math.clamp((p88 - v89 * 2) // 3, 48, 98);
    local v90 = math_clamp_ret * 3 + v89 * 2;
    local v91 = (p87 - (p88 < v90 and 8 or 0) - v89 * 3) // 4;
    local v92 = scroll(p81, "StarTools", p85, p86, p87, p88);
    v92.CanvasSize = UDim2.fromOffset(0, v90);
    v92.Selectable = false;
    local math_min_ret = math.min(48, math_clamp_ret - 25, v91 - 12);

    for i, v in ipairs(p82) do
        local v93 = v.shown and v.count > 0;
        local v94, v95 = p83("Tool" .. v.id, "", Color3_fromRGB_ret8, function() -- Line: 237
            -- upvalues: u84 (copy), v (copy)
            u84("tool", v.id);
        end, not v93, v92);
        v94.Position = UDim2.fromOffset((i - 1) % 4 * (v91 + v89), (i - 1) // 4 * (math_clamp_ret + v89));
        v94.Size = UDim2.fromOffset(v91, math_clamp_ret);
        local v96 = not v93 and 6732 or v.id;
        local v97 = (v91 - math_min_ret) // 2 - 1;
        local v98 = (math_clamp_ret - math_min_ret - 18) // 2 - 1;
        local v99 = ItemAtlas[v96];

        if v99 then
            local Frame = Instance.new("Frame");
            Frame.Name = "Item" .. v96;
            Frame.BackgroundTransparency = 1;
            Frame.BackgroundColor3 = Color3_new_ret;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 2;
            Frame.Position = UDim2.fromOffset(v97, v98);
            Frame.Size = UDim2.fromOffset(math_min_ret, math_min_ret);
            Frame.Parent = v94;
            ItemIcon.Draw(Frame, v99, UDim2.fromScale(1, 1));
        end;

        if v.shown then
            local v100;

            if v91 >= 106 or #v.label * 9 < v91 - 6 then
                v100 = v.label;
            else
                v100 = u2[i];
            end;

            v95.Text = v100;
            v95.TextSize = 14;
            v95.Position = UDim2.fromOffset(0, math_clamp_ret - 23);
            v95.Size = UDim2.fromOffset(v91 - 2, 18);
            local v101 = tostring(v.count);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Count";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = InventoryChrome.FONT_BODY;
            TextLabel.TextColor3 = Color3_new_ret;
            TextLabel.TextSize = 15;
            TextLabel.Text = v101;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.ZIndex = 3;
            TextLabel.Parent = v94;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel.ZIndex = 5;
            TextLabel.Position = UDim2.fromOffset(0, math_clamp_ret - 41);
            TextLabel.Size = UDim2.fromOffset(v91 - 6, 18);
            InventoryChrome.CountShadow(TextLabel);
        end;
    end;
end;

local function fuelControls(p102: userdata, p103: function, u104: number, p105: number, u106: function, p107: number, p108: number, p109: number) -- Line: 257
    -- upvalues: InventoryChrome (copy), Color3_new_ret (copy), GameConsole (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret8 (copy)
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "FuelAmount";
    TextBox.FontFace = InventoryChrome.FONT_BODY;
    TextBox.TextSize = 19;
    TextBox.TextColor3 = Color3_new_ret;
    TextBox.Text = tostring(p105);
    TextBox.PlaceholderText = "0";
    TextBox.ClearTextOnFocus = false;
    TextBox.BackgroundTransparency = 1;
    TextBox.Selectable = true;
    TextBox.ZIndex = 3;
    local v110 = GameConsole.Box("ImageLabel", p102, "Amount", Color3_fromRGB_ret11, 0);
    v110.ZIndex = 2;
    v110.Position = UDim2.fromOffset(p107 + 50, p108);
    v110.Size = UDim2.fromOffset(p109 - 174, 46);
    TextBox.Size = UDim2.fromScale(1, 1);
    TextBox.Parent = v110;

    local function set(p111: number) -- Line: 276
        -- upvalues: TextBox (copy), u104 (copy)
        local math_clamp_ret = math.clamp(p111, 1, u104);
        TextBox.Text = tostring(math_clamp_ret);
    end;

    local v113 = p103("Less", "-", Color3_fromRGB_ret8, function() -- Line: 279
        -- upvalues: TextBox (copy), u104 (copy)
        local v112 = (tonumber(TextBox.Text) or 1) - 1;
        local math_clamp_ret = math.clamp(v112, 1, u104);
        TextBox.Text = tostring(math_clamp_ret);
    end);
    local v115 = p103("More", "+", Color3_fromRGB_ret8, function() -- Line: 280
        -- upvalues: TextBox (copy), u104 (copy)
        local v114 = (tonumber(TextBox.Text) or 0) + 1;
        local math_clamp_ret = math.clamp(v114, 1, u104);
        TextBox.Text = tostring(math_clamp_ret);
    end);
    local v116 = p103("Max", "Max", Color3_fromRGB_ret8, function() -- Line: 281
        -- upvalues: u104 (copy), TextBox (copy)
        local math_clamp_ret = math.clamp(u104, 1, u104);
        TextBox.Text = tostring(math_clamp_ret);
    end);
    v113.Position = UDim2.fromOffset(p107, p108);
    v113.Size = UDim2.fromOffset(44, 46);
    v115.Position = UDim2.fromOffset(p107 + p109 - 118, p108);
    v115.Size = UDim2.fromOffset(44, 46);
    v116.Position = UDim2.fromOffset(p107 + p109 - 68, p108);
    v116.Size = UDim2.fromOffset(68, 46);
    TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 285
        -- upvalues: TextBox (copy), u104 (copy), u106 (copy)
        local v117 = TextBox.Text:gsub("%D", ""):sub(1, 5);

        if u104 < (tonumber(v117) or 0) then
            v117 = tostring(u104);
        end;

        if v117 ~= TextBox.Text then
            TextBox.Text = v117;
        end;

        u106(tonumber(v117) or 0);
    end);

    return TextBox;
end;

function v1.mount(u118: userdata, u119: function) -- Line: 294
    -- upvalues: Color3_new_ret (copy), GameConsole (copy), Color3_fromRGB_ret (copy), GuiService (copy), GameAudio (copy), DialogMotion (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret9 (copy), InventoryChrome (copy), u3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret3 (copy), ItemAtlas (copy), ItemIcon (copy), Color3_fromRGB_ret7 (copy), gauge (copy), tray (copy), scroll (copy), logRows (copy), toolGuide (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret10 (copy), toolHint (copy), destination (copy), grouped (copy), fuelControls (copy), voyageLog (copy), UserInputService (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "StartopiaGui";
    ScreenGui.DisplayOrder = 22;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u118;
    local Color3_fromRGB_ret12 = Color3.fromRGB(4, 19, 36);
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = Color3_fromRGB_ret12 and 0 or 1;
    Frame.BackgroundColor3 = Color3_fromRGB_ret12 or Color3_new_ret;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 2;
    Frame.Position = UDim2.fromOffset(0, 0);
    Frame.Size = UDim2.fromOffset(0, 0);
    Frame.Parent = ScreenGui;
    Frame.Active = true;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundTransparency = 0.36;
    local u120 = GameConsole.Box("ImageLabel", Frame, "Bridge", Color3_fromRGB_ret, 0);
    u120.AnchorPoint = Vector2.new(0.5, 0.5);
    u120.Position = UDim2.fromScale(0.5, 0.5);
    u120.SelectionGroup = true;
    u120.Visible = false;
    local u121 = nil;
    local u122 = nil;
    local u123 = nil;
    local u124 = {};
    local u125 = nil;
    local u126 = false;
    local u127 = false;
    local u128 = 0;
    local u129 = false;
    local u130 = false;
    local u131 = nil;

    local function lockDialog(p132: boolean?) -- Line: 325
        -- upvalues: u118 (copy)
        u118:SetAttribute("DialogOpen", p132);
    end;

    local function close() -- Line: 329
        -- upvalues: u121 (ref), u129 (ref), u126 (ref), u127 (ref), GuiService (ref), ScreenGui (copy), u125 (ref), u120 (copy), u124 (copy), u122 (ref), GameAudio (ref), DialogMotion (ref), Frame (copy), u123 (ref), u118 (copy)
        if not u121 then
            return;
        end;

        u121 = nil;
        u129 = false;
        u126 = false;
        u127 = false;
        local SelectedObject = GuiService.SelectedObject;

        if SelectedObject and SelectedObject:IsDescendantOf(ScreenGui) then
            local v133;

            if u125 and u125.Parent then
                v133 = u125;
            else
                v133 = nil;
            end;

            GuiService.SelectedObject = v133;
        end;

        u120.Interactable = false;
        table.clear(u124);
        u122 = nil;
        GameAudio.Play("DialogClose");
        DialogMotion.Close(u120, {
            shade = Frame
        }, function() -- Line: 340
            -- upvalues: ScreenGui (ref), u123 (ref), u118 (ref)
            ScreenGui.Enabled = false;

            if u123 then
                u123:Destroy();
            end;

            u123 = nil;

            if u118:GetAttribute("DialogVisible") ~= true then
                u118:SetAttribute("DialogOpen", nil);
            end;
        end);
    end;

    local function back() -- Line: 350
        -- upvalues: u127 (ref), u126 (ref), u129 (ref), u131 (ref), close (copy)
        if not (u127 or u126) or u129 then
            close();

            return;
        end;

        u127 = false;
        u126 = false;
        u131();
    end;

    local function submit(p134: string, p135: number?) -- Line: 359
        -- upvalues: u121 (ref), u129 (ref), u130 (ref), u123 (ref), Color3_fromRGB_ret4 (ref), u119 (copy), u131 (ref)
        local u136 = u121;

        if not u136 or u129 then
            return;
        end;

        u129 = true;
        u130 = false;
        local v137;

        if u123 then
            v137 = u123:FindFirstChild("Status");
        else
            v137 = nil;
        end;

        if v137 and v137:IsA("TextLabel") then
            v137.Text = "Waiting for the ship...";
            v137.TextColor3 = Color3_fromRGB_ret4;
        end;

        u119(p134, u136.epoch, u136.seq, p135);
        task.delay(5, function() -- Line: 369
            -- upvalues: u121 (ref), u136 (copy), u129 (ref), u130 (ref), u131 (ref)
            if u121 == u136 and u129 then
                u129 = false;
                u130 = true;
                u131();
            end;
        end);
    end;

    u131 = function() -- Line: 378
        -- upvalues: u121 (ref), DialogMotion (ref), ScreenGui (copy), u127 (ref), u126 (ref), u122 (ref), u120 (copy), GuiService (ref), u123 (ref), u124 (copy), Color3_new_ret (ref), GameConsole (ref), Color3_fromRGB_ret9 (ref), InventoryChrome (ref), u129 (ref), u3 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), u130 (ref), ItemAtlas (ref), ItemIcon (ref), Color3_fromRGB_ret7 (ref), gauge (ref), tray (ref), submit (copy), scroll (ref), logRows (ref), toolGuide (ref), back (copy), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret10 (ref), toolHint (ref), destination (ref), grouped (ref), close (copy), u128 (ref), fuelControls (ref), voyageLog (ref), u131 (ref), Frame (copy), UserInputService (ref)
        local v138 = u121;
        local v139 = DialogMotion.Viewport(ScreenGui);

        if not v138 or math.min(v139.X, v139.Y) < 1 then
            return;
        end;

        local v140 = u127 and "guide" or (u126 and "confirmWarp" or v138.kind);
        local v141 = u122 == nil;
        local v142 = u122 ~= v140;

        if v142 and not v141 then
            DialogMotion.Stop(u120);
        end;

        u122 = v140;
        local SelectedObject = GuiService.SelectedObject;
        local v143;

        if SelectedObject and SelectedObject:IsDescendantOf(ScreenGui) then
            v143 = SelectedObject.Name;
        else
            v143 = nil;
        end;

        if u123 then
            u123:Destroy();
        end;

        table.clear(u124);
        local u144;

        if v138.kind == "voyage" and v138.state == "ACTIVE" then
            u144 = not u126 and not u127;
        else
            u144 = false;
        end;

        local u145 = v139.Y < 460;
        local u146 = v139.X < 620 and true or u145;
        local v147 = u145 and 6 or 12;
        local u148 = u146 and 14 or 20;
        local v149 = math.floor(v139.X) - v147 * 2;
        local math_min_ret = math.min(u144 and 920 or 600, v149);
        local v150 = math.floor(v139.Y) - v147 * 2;
        local v151 = math_min_ret < 520;
        local math_min_ret2 = math.min(v150, u144 and v151 and 650 or (u144 and 480 or 630));
        local u152 = math_min_ret - u148 * 2;
        local v153 = u145 and 62 or 74;
        local u154 = u145 and 62 or 72;
        local math_max_ret = math.max(1, math_min_ret2 - v153 - u154);
        local v155 = u146 and 15 or 17;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Page";
        Frame2.BackgroundTransparency = 1;
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 2;
        Frame2.Position = UDim2.fromOffset(0, 0);
        Frame2.Size = UDim2.fromOffset(math_min_ret, math_min_ret2);
        Frame2.Parent = u120;
        u123 = Frame2;

        if not DialogMotion.IsAnimating(u120) then
            u120.Size = Frame2.Size;
        end;

        local function key(u156: string, p157: string, u158, u159: function, p160: boolean?, p161: userdata?) -- Line: 409
            -- upvalues: GameConsole (ref), Frame2 (copy), Color3_fromRGB_ret9 (ref), u146 (copy), u124 (ref), InventoryChrome (ref), u121 (ref), u123 (ref), u129 (ref)
            local v162;

            if p160 then
                v162 = Color3_fromRGB_ret9;
            else
                v162 = u158;
            end;

            local u163, v164 = GameConsole.PixelButton(p161 or Frame2, u156, v162);
            u163.ZIndex = 3;
            u163.Active = not p160;
            u163.Selectable = not p160;
            v164.Text = p157;
            v164.TextSize = u146 and 15 or 17;

            if not p160 then
                u163.SelectionOrder = #u124 + 1;
                table.insert(u124, u163);

                local function highlight() -- Line: 420
                    -- upvalues: u163 (copy), InventoryChrome (ref)
                    u163.ImageColor3 = InventoryChrome.ButtonColors.Hover;
                end;

                local function reset() -- Line: 421
                    -- upvalues: u163 (copy), InventoryChrome (ref), u158 (copy)
                    u163.ImageColor3 = InventoryChrome.ButtonTint(u158);
                end;

                u163.MouseEnter:Connect(highlight);
                u163.SelectionGained:Connect(highlight);
                u163.MouseLeave:Connect(reset);
                u163.SelectionLost:Connect(reset);
                u163.Activated:Connect(function() -- Line: 426
                    -- upvalues: u121 (ref), u123 (ref), Frame2 (ref), u129 (ref), u156 (copy), u159 (copy)
                    if u121 and (u123 == Frame2 and (not u129 or u156 == "Close")) then
                        u159();
                    end;
                end);
            end;

            return u163, v164;
        end;

        local v165 = u126 and "Emergency Warp" or (v138.name or (u3[v138.kind] or "Starship"));
        local v166 = v138.sector or "Star Voyage";
        local v167 = Color3_fromRGB_ret2;

        if v138.kind == "voyage" then
            if u127 then
                v166 = "Reading this guide costs no turns.";
                v165 = "Star Tool guide";
            elseif u126 then
                v167 = Color3_fromRGB_ret6;
                v166 = "End this voyage?";
            elseif u144 then
                v166 = "Turn " .. v138.turn + 1;

                if #v138.hazards > 0 then
                    v166 = v166 .. ("    •    %d hazard%s"):format(#v138.hazards, #v138.hazards == 1 and "" or "s");
                    v167 = Color3_fromRGB_ret6;
                end;
            elseif v138.state == "FAILED" then
                v167 = Color3_fromRGB_ret6;
                v166 = "Mission failed";
            else
                v167 = Color3_fromRGB_ret3;
                v166 = "Mission complete";
            end;
        elseif v138.kind == "reward" then
            v167 = Color3_fromRGB_ret3;
            v166 = "Mission complete";
        end;

        if u129 then
            v167 = Color3_fromRGB_ret4;
            v166 = "Waiting for the ship...";
        end;

        if u130 then
            v167 = Color3_fromRGB_ret6;
            v166 = "No reply. Try again.";
        end;

        local v168 = u145 and 31 or 36;
        local v169 = u146 and 36 or 44;
        local v170 = u148 + v169 + 10;
        local v171 = u152 - v169 - 62;
        local icon2 = v138.icon;
        local v172 = v168 - v169 // 2;
        local v173 = ItemAtlas[icon2];

        if v173 then
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Item" .. icon2;
            Frame3.BackgroundTransparency = 1;
            Frame3.BackgroundColor3 = Color3_new_ret;
            Frame3.BorderSizePixel = 0;
            Frame3.ZIndex = 2;
            Frame3.Position = UDim2.fromOffset(u148, v172);
            Frame3.Size = UDim2.fromOffset(v169, v169);
            Frame3.Parent = Frame2;
            ItemIcon.Draw(Frame3, v173, UDim2.fromScale(1, 1));
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Heading";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = InventoryChrome.FONT;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = u146 and 20 or 23;
        TextLabel.Text = v165;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.ZIndex = 3;
        TextLabel.Parent = Frame2;
        TextLabel.Position = UDim2.fromOffset(v170, v168 - 24);
        TextLabel.Size = UDim2.fromOffset(v171, 26);
        TextLabel.TextScaled = true;
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
        local TextSize = TextLabel.TextSize;
        UITextSizeConstraint.MinTextSize = 12;
        UITextSizeConstraint.MaxTextSize = TextSize;
        UITextSizeConstraint.Parent = TextLabel;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Status";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = InventoryChrome.FONT_BODY;
        TextLabel2.TextColor3 = v167;
        TextLabel2.TextSize = u146 and 14 or 16;
        TextLabel2.Text = v166;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.ZIndex = 3;
        TextLabel2.Parent = Frame2;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.Position = UDim2.fromOffset(v170, v168 + 1);
        TextLabel2.Size = UDim2.fromOffset(v171, 21);
        local v174 = Color3_fromRGB_ret7;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Rule";
        Frame3.BackgroundTransparency = v174 and 0 or 1;
        Frame3.BackgroundColor3 = v174 or Color3_new_ret;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 2;
        Frame3.Position = UDim2.fromOffset(u148, v153 - 5);
        Frame3.Size = UDim2.fromOffset(u152, 1);
        Frame3.Parent = Frame2;
        u152 = u152;
        local v175, u176;

        if u144 then
            local v177;

            if v151 then
                v177 = u152;
            else
                v177 = math.floor(u152 * 0.51);
            end;

            local v178;

            if v151 then
                local math_floor_ret = math.floor(math_max_ret * 0.54);
                v178 = math.min(236, math_floor_ret);
            else
                v178 = math_max_ret;
            end;

            if v151 then
                v175 = math_max_ret - (v178 + 10);
                u176 = u152;
            else
                u176 = u152 - (v177 + (u146 and 12 or 20));
                v175 = math_max_ret;
            end;

            local v179 = (u176 + 5) // 3;
            gauge(Frame2, "Ship", v138.ship, u148, v153, v179 - 5);
            gauge(Frame2, "Crew", v138.crew, u148 + v179, v153, v179 - 5);
            gauge(Frame2, v179 > 145 and "Reputation" or "Rep", v138.rep, u148 + v179 * 2, v153, v179 - 5);
            tray(Frame2, v138.tools, key, submit, math_min_ret - u148 - v177, v153 + math_max_ret - v178, v177, v178);
        else
            v175 = math_max_ret;
        end;

        local u180 = v153 + (u144 and 37 or 6);
        local u181 = scroll(Frame2, "Log", u148, u180, u176, (math.max(1, v175 + v153 - u180)));
        local v182, u183, v184 = logRows(u181, u176, v155);
        v182(v138.note, Color3_fromRGB_ret4, true);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Actions";
        Frame4.BackgroundTransparency = 1;
        Frame4.BackgroundColor3 = Color3_new_ret;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 2;
        Frame4.Position = UDim2.fromOffset(u148, math_min_ret2 - u154 + 6);
        Frame4.Size = UDim2.fromOffset(u152, u154 - 12);
        Frame4.Parent = Frame2;

        local function primary(p185: string, p186: string, p187, p188: function, p189: boolean?) -- Line: 490
            -- upvalues: key (copy), Frame4 (copy), u152 (copy), u145 (copy)
            local v190 = key(p185, p186, p187, p188, p189, Frame4);
            local v191 = u152 >= 410 and 232 or u152;
            v190.Position = UDim2.fromOffset(u152 - v191, 0);
            v190.Size = UDim2.fromOffset(v191, u145 and 44 or 48);

            return v190;
        end;

        if u127 then
            toolGuide(v182);
            local v192 = key("Resume", "Back to voyage", Color3_fromRGB_ret3, back, nil, Frame4);
            local v193 = u152 >= 410 and 232 or u152;
            v192.Position = UDim2.fromOffset(u152 - v193, 0);
            v192.Size = UDim2.fromOffset(v193, u145 and 44 or 48);
        elseif u126 then
            v182(("Emergency warp will use %d Star Fuel. You won\'t earn any prizes for this voyage."):format(v138.warpCost));

            if v138.boss then
                v182("If you leave Growlactus, the ship drifts into The Desolate Waste.", Color3_fromRGB_ret6, true);
            end;

            local v194 = key("Stay", "Stay", Color3_fromRGB_ret8, back, false, Frame4);
            local v195 = key("ConfirmWarp", "Warp now", Color3_fromRGB_ret10, function() -- Line: 504
                -- upvalues: submit (ref)
                submit("warp");
            end, false, Frame4);
            v194.Position = UDim2.fromOffset(0, 0);
            v194.Size = UDim2.fromOffset((u152 - 8) // 2, 46);
            v195.Position = UDim2.fromOffset((u152 - 8) // 2 + 8, 0);
            v195.Size = UDim2.fromOffset((u152 - 8) // 2, 46);
        elseif v138.kind == "helm" then
            local v196 = {};
            local v197 = v138.parts[1];

            if v197.id == 0 then
                table.insert(v196, v197.label);
            end;

            local v198 = v138.parts[2];

            if v198.id == 0 then
                table.insert(v196, v198.label);
            end;

            local v199 = v138.parts[3];

            if v199.id == 0 then
                table.insert(v196, v199.label);
            end;

            if #v196 > 0 then
                v182("Missing ship parts   " .. table.concat(v196, ", "), Color3_fromRGB_ret6, true);
            end;

            if v138.fuel < v138.warpCost then
                v182("Wrench the reactor to add more Star Fuel.", Color3_fromRGB_ret6);
            end;

            v182(v138.helmText);
            local v200;

            if v138.fuel >= v138.warpCost then
                v200 = Color3_fromRGB_ret3;
            else
                v200 = Color3_fromRGB_ret6;
            end;

            v184("Star Fuel", v138.fuel, v138.capacity, v200, 6416);
            v182(("An emergency warp uses %d Star Fuel."):format(v138.warpCost), Color3_fromRGB_ret2);
            v182(toolHint(v138.tools), Color3_fromRGB_ret4);
            destination(v138, v182, v184);
            local v201 = key("Begin", "Begin a Star Voyage", Color3_fromRGB_ret3, function() -- Line: 520
                -- upvalues: submit (ref)
                submit("begin");
            end, #v196 > 0 and true or v138.fuel < v138.warpCost, Frame4);
            local v202 = u152 >= 410 and 232 or u152;
            v201.Position = UDim2.fromOffset(u152 - v202, 0);
            v201.Size = UDim2.fromOffset(v202, u145 and 44 or 48);
        elseif v138.kind == "viewscreen" then
            v182("Star Captain skill   " .. v138.skill, Color3_fromRGB_ret3, true);
            v182("Complete missions to improve your skill.", Color3_fromRGB_ret2);

            for _, v in ipairs(v138.parts) do
                if v.id > 0 then
                    local v203 = ItemAtlas[v.id];
                    local v204;

                    if v203 then
                        v204 = v203.name;
                    else
                        v204 = v.label;
                    end;

                    if v.bonus and v.bonus ~= "" then
                        v204 = v204 .. "\n" .. v.bonus;
                    end;

                    v182(v204, Color3_new_ret, false, v.id);
                else
                    v182(v.label .. " missing", Color3_fromRGB_ret6);
                end;
            end;

            if v138.boss then
                v182(("Ship rating   %s     •     Star miles   %s"):format(tostring(v138.rating):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), grouped(v138.miles)), Color3_fromRGB_ret2);
            end;

            destination(v138, v182, v184);
            local v205 = key("Done", "Done", Color3_fromRGB_ret8, close, nil, Frame4);
            local v206 = u152 >= 410 and 232 or u152;
            v205.Position = UDim2.fromOffset(u152 - v206, 0);
            v205.Size = UDim2.fromOffset(v206, u145 and 44 or 48);
        elseif v138.kind == "reactor" then
            local math_max_ret2 = math.max(0, v138.capacity - v138.fuel);
            local math_min_ret3 = math.min(math_max_ret2, v138.inventory);
            v184("Star Fuel", v138.fuel, v138.capacity, Color3_fromRGB_ret3, 6416);
            v182("Your ramscoops gather 1 Star Fuel every 10 minutes.", Color3_fromRGB_ret2);
            v182("Star Fuel in your backpack   " .. tostring(v138.inventory):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), Color3_new_ret, true);

            if math_min_ret3 == 0 then
                v182(math_max_ret2 == 0 and "The reactor is full." or "Get Star Fuel in the Gem Store.", Color3_fromRGB_ret4);
                local v207 = key("Done", "Done", Color3_fromRGB_ret8, close, nil, Frame4);
                local v208 = u152 >= 410 and 232 or u152;
                v207.Position = UDim2.fromOffset(u152 - v208, 0);
                v207.Size = UDim2.fromOffset(v208, u145 and 44 or 48);
            else
                local math_min_ret4 = math.min(u152 - 8, 350);
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "Quantity";
                Frame5.BackgroundTransparency = 1;
                Frame5.BackgroundColor3 = Color3_new_ret;
                Frame5.BorderSizePixel = 0;
                Frame5.ZIndex = 2;
                Frame5.Position = UDim2.fromOffset(0, 0);
                Frame5.Size = UDim2.fromOffset(math_min_ret4, 46);
                Frame5.Parent = u181;
                Frame5.LayoutOrder = 100;
                local v211 = fuelControls(Frame5, key, math_min_ret3, u128, function(p209: number) -- Line: 553, Name: setQuantity
                    -- upvalues: u128 (ref), Frame4 (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref)
                    u128 = p209;
                    local Refill = Frame4:FindFirstChild("Refill");

                    if Refill then
                        Refill.Interactable = p209 > 0;
                        local v210;

                        if p209 > 0 then
                            v210 = Color3_fromRGB_ret3;
                        else
                            v210 = Color3_fromRGB_ret2;
                        end;

                        Refill.ImageColor3 = v210;
                        Refill:FindFirstChild("Caption").Text = p209 <= 0 and "Enter a quantity" or ("Add %d to Reactor"):format(p209);
                    end;
                end, 0, 0, math_min_ret4);
                table.insert(u124, v211);
                local v212 = key("Refill", "Add to Reactor", Color3_fromRGB_ret3, function() -- Line: 565
                    -- upvalues: u128 (ref), submit (ref)
                    if u128 > 0 then
                        submit("refill", u128);
                    end;
                end, nil, Frame4);
                local v213 = u152 >= 410 and 232 or u152;
                v212.Position = UDim2.fromOffset(u152 - v213, 0);
                v212.Size = UDim2.fromOffset(v213, u145 and 44 or 48);
                local v214 = u128;
                u128 = v214;
                local Refill = Frame4:FindFirstChild("Refill");

                if Refill then
                    Refill.Interactable = v214 > 0;
                    local v215;

                    if v214 > 0 then
                        v215 = Color3_fromRGB_ret3;
                    else
                        v215 = Color3_fromRGB_ret2;
                    end;

                    Refill.ImageColor3 = v215;
                    Refill:FindFirstChild("Caption").Text = v214 <= 0 and "Enter a quantity" or ("Add %d to Reactor"):format(v214);
                end;
            end;
        elseif v138.kind == "voyage" then
            voyageLog(v138, v182);

            if u144 then
                local v216 = v138.turns > 0;
                local v217 = not v216 and "Emergency Warp" or ("Warp in %d turn%s"):format(v138.turns, v138.turns == 1 and "" or "s");
                local math_floor_ret = math.floor((u152 - 8) * 0.41);
                local math_min_ret3 = math.min(156, math_floor_ret);
                local v218 = key("Guide", "Tool guide", Color3_fromRGB_ret8, function() -- Line: 577
                    -- upvalues: u127 (ref), u131 (ref)
                    u127 = true;
                    u131();
                end, false, Frame4);
                v218.Position = UDim2.fromOffset(0, 0);
                v218.Size = UDim2.fromOffset(math_min_ret3, u145 and 44 or 48);

                if u152 >= 598 then
                    local v219 = "Warp cost   " .. v138.warpCost;
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Cost";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = InventoryChrome.FONT;
                    TextLabel3.TextColor3 = Color3_fromRGB_ret2;
                    TextLabel3.TextSize = v155;
                    TextLabel3.Text = v219;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.ZIndex = 3;
                    TextLabel3.Parent = Frame4;
                    local v220 = math_min_ret3 + 20;
                    local v221 = ItemAtlas[6416];

                    if v221 then
                        local Frame5 = Instance.new("Frame");
                        Frame5.Name = "Item" .. 6416;
                        Frame5.BackgroundTransparency = 1;
                        Frame5.BackgroundColor3 = Color3_new_ret;
                        Frame5.BorderSizePixel = 0;
                        Frame5.ZIndex = 2;
                        Frame5.Position = UDim2.fromOffset(v220, 6);
                        Frame5.Size = UDim2.fromOffset(32, 32);
                        Frame5.Parent = Frame4;
                        ItemIcon.Draw(Frame5, v221, UDim2.fromScale(1, 1));
                    end;

                    TextLabel3.Position = UDim2.fromOffset(math_min_ret3 + 60, 0);
                    TextLabel3.Size = UDim2.fromOffset(u152 - math_min_ret3 - 300, 44);
                end;

                local v222, v223 = key("Warp", v217, Color3_fromRGB_ret10, function() -- Line: 587
                    -- upvalues: u126 (ref), u131 (ref)
                    u126 = true;
                    u131();
                end, v216, Frame4);
                local math_min_ret4 = math.min(232, u152 - math_min_ret3 - 8);
                v222.Position = UDim2.fromOffset(u152 - math_min_ret4, 0);
                v222.Size = UDim2.fromOffset(math_min_ret4, u145 and 44 or 48);

                if math_min_ret4 < 172 then
                    v223.TextScaled = true;
                    local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
                    local TextSize2 = v223.TextSize;
                    UITextSizeConstraint2.MinTextSize = 12;
                    UITextSizeConstraint2.MaxTextSize = TextSize2;
                    UITextSizeConstraint2.Parent = v223;
                end;
            elseif v138.state == "FAILED" then
                v182(("Escape costs %d Star Fuel."):format(v138.warpCost), Color3_fromRGB_ret4);

                if v138.boss then
                    v182("The ship will drift into The Desolate Waste.", Color3_fromRGB_ret6);
                end;

                local v224 = key("Flee", "Emergency Warp", Color3_fromRGB_ret10, function() -- Line: 597
                    -- upvalues: submit (ref)
                    submit("fail");
                end, nil, Frame4);
                local v225 = u152 >= 410 and 232 or u152;
                v224.Position = UDim2.fromOffset(u152 - v225, 0);
                v224.Size = UDim2.fromOffset(v225, u145 and 44 or 48);
            else
                local v226 = key("Finish", "Finish voyage", Color3_fromRGB_ret3, function() -- Line: 599
                    -- upvalues: submit (ref)
                    submit("finish");
                end, nil, Frame4);
                local v227 = u152 >= 410 and 232 or u152;
                v226.Position = UDim2.fromOffset(u152 - v227, 0);
                v226.Size = UDim2.fromOffset(v227, u145 and 44 or 48);
            end;
        elseif v138.kind == "reward" then
            for _, v in ipairs(v138.items) do
                local v228 = ItemAtlas[v.id];
                local v229;

                if v228 then
                    v229 = v228.name;
                else
                    v229 = "Item " .. v.id;
                end;

                v182(("%d × %s"):format(v.count, v229), Color3_new_ret, true, v.id);
            end;

            if v138.overflow then
                v182("Your backpack was full. Pick up the extra prizes at the helm.", Color3_fromRGB_ret4);
            end;

            v182(v138.travel, Color3_fromRGB_ret3);
            v182(("Star miles   %s     •     Captain skill   %d"):format(tostring(v138.miles):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), v138.skill), Color3_fromRGB_ret2);
            local v230 = key("Done", "Done", Color3_fromRGB_ret8, close, nil, Frame4);
            local v231 = u152 >= 410 and 232 or u152;
            v230.Position = UDim2.fromOffset(u152 - v231, 0);
            v230.Size = UDim2.fromOffset(v231, u145 and 44 or 48);
        elseif v138.kind == "warp" then
            v182("Emergency warp engaged!", Color3_fromRGB_ret4, true);
            v182(("We used %d Star Fuel to escape."):format(v138.cost), Color3_new_ret, false, 6416);
            v182(v138.travel, Color3_fromRGB_ret2);
            local v232 = key("Done", "OK", Color3_fromRGB_ret8, close, nil, Frame4);
            local v233 = u152 >= 410 and 232 or u152;
            v232.Position = UDim2.fromOffset(u152 - v233, 0);
            v232.Size = UDim2.fromOffset(v233, u145 and 44 or 48);
        end;

        local v234 = key("Close", "X", Color3_fromRGB_ret8, back);
        v234.Position = UDim2.fromOffset(math_min_ret - u148 - 44, v168 - 22);
        v234.Size = UDim2.fromOffset(44, 44);

        local function fitLog() -- Line: 621
            -- upvalues: u123 (ref), Frame2 (copy), u183 (copy), u181 (copy), u144 (copy), math_min_ret2 (copy), u180 (copy), u154 (copy), math_min_ret (copy), DialogMotion (ref), u120 (ref), u176 (ref), Frame4 (copy), u148 (copy)
            if u123 ~= Frame2 then
                return;
            end;

            local v235 = math.ceil(u183.AbsoluteContentSize.Y) + 4;
            u181.CanvasSize = UDim2.fromOffset(0, v235);

            if not u144 then
                local v236 = u180 + math.max(68, v235) + u154;
                local math_min_ret3 = math.min(math_min_ret2, v236);
                Frame2.Size = UDim2.fromOffset(math_min_ret, math_min_ret3);

                if not DialogMotion.IsAnimating(u120) then
                    u120.Size = Frame2.Size;
                end;

                u181.Size = UDim2.fromOffset(u176, (math.max(1, math_min_ret3 - u154 - u180)));
                Frame4.Position = UDim2.fromOffset(u148, math_min_ret3 - u154 + 6);
            end;
        end;

        u183:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fitLog);
        fitLog();

        if v142 then
            u120.Interactable = true;
            local Open = DialogMotion.Open;
            local v237 = {
                shadeAlpha = 0.36
            };
            local v238;

            if v141 then
                v238 = Frame;
            else
                v238 = nil;
            end;

            v237.shade = v238;

            function v237.onDone() -- Line: 640
                -- upvalues: u123 (ref), u120 (ref)
                if u123 then
                    u120.Size = u123.Size;
                end;
            end;

            Open(u120, v237);
        end;

        if v143 or UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            local v239 = nil;

            for _, v in ipairs(u124) do
                if v.Name == v143 then
                    v239 = v;
                    break;
                end;
            end;

            GuiService.SelectedObject = v239 or u124[1];
        end;
    end;

    local function show(p240: table) -- Line: 658
        -- upvalues: close (copy), u121 (ref), u125 (ref), GuiService (ref), GameAudio (ref), u126 (ref), u127 (ref), u129 (ref), u130 (ref), u128 (ref), u118 (copy), ScreenGui (copy), u131 (ref)
        if p240.kind == "close" then
            close();

            return;
        end;

        if not u121 then
            u125 = GuiService.SelectedObject;
            GameAudio.Play("DialogOpen");
        end;

        u121 = p240;
        u126 = false;
        u127 = false;
        u129 = false;
        u130 = false;

        if p240.kind == "reactor" then
            local inventory = p240.inventory;
            local math_max_ret = math.max(0, p240.capacity - p240.fuel);
            u128 = math.min(inventory, math_max_ret);
        end;

        u118:SetAttribute("DialogOpen", true);
        ScreenGui.Enabled = true;
        u131();
    end;

    u118:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 680
        -- upvalues: u121 (ref), u118 (copy)
        if u121 and u118:GetAttribute("DialogOpen") ~= true then
            u118:SetAttribute("DialogOpen", true);
        end;
    end);
    Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(u131);
    UserInputService.InputBegan:Connect(function(p241, p242) -- Line: 684
        -- upvalues: u121 (ref), UserInputService (ref), u127 (ref), u126 (ref), u129 (ref), u131 (ref), close (copy), u124 (copy), GuiService (ref)
        if not u121 or UserInputService:GetFocusedTextBox() then
            return;
        end;

        if p241.KeyCode ~= Enum.KeyCode.ButtonB and (p242 or p241.KeyCode ~= Enum.KeyCode.Escape) then
            if p241.KeyCode == Enum.KeyCode.Tab and #u124 > 0 then
                local SelectedObject = GuiService.SelectedObject;
                local v243 = SelectedObject and (table.find(u124, SelectedObject) or 0) or 0;
                local v244 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift);
                GuiService.SelectedObject = u124[(v243 - 1 + (v244 and -1 or 1)) % #u124 + 1];
            end;

            return;
        end;

        if not (u127 or u126) or u129 then
            close();

            return;
        end;

        u127 = false;
        u126 = false;
        u131();
    end);

    return {
        Show = show,
        Close = close
    };
end;

return v1;