-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local GameConsole = require(script.Parent.GameConsole);
local InventoryChrome = require(script.Parent.InventoryChrome);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(26, 98, 128);
local Color3_fromRGB_ret3 = Color3.fromRGB(54, 148, 184);
local GLASS = GameConsole.GLASS;
local Color3_fromRGB_ret4 = Color3.fromRGB(4, 12, 20);
local FONT_BODY = InventoryChrome.FONT_BODY;

local function escape(p2: string) -- Line: 39
    return p2:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

local function rank(p3: table, p4: string) -- Line: 43
    local v5 = {};
    local v6 = {};
    local v7 = {};

    for _, v in ipairs(p3) do
        if v.name:sub(1, #p4) == p4 then
            table.insert(v5, v);
        else
            local v8 = v;
            local v9 = false;

            for _, v2 in ipairs(v.aliases) do
                if v2:sub(1, #p4) == p4 then
                    v9 = true;
                    break;
                end;
            end;

            if v9 then
                table.insert(v7, v8);
            elseif p4 ~= "" and v8.name:find(p4, 1, true) then
                table.insert(v6, v8);
            end;
        end;
    end;

    local function byLength(p10: table, p11: table) -- Line: 58
        local v12;

        if #p10.name < #p11.name then
            v12 = true;
        elseif #p10.name == #p11.name then
            v12 = p10.name < p11.name;
        else
            v12 = false;
        end;

        return v12;
    end;

    if p4 ~= "" then
        table.sort(v5, byLength);
    end;

    table.sort(v7, byLength);
    table.sort(v6, byLength);

    for _, v in ipairs(v7) do
        table.insert(v5, v);
    end;

    for _, v in ipairs(v6) do
        table.insert(v5, v);
    end;

    return v5;
end;

local function find(p13: table, p14: string) -- Line: 67
    for _, v in ipairs(p13) do
        if v.name == p14 then
            return v;
        end;

        local v15 = v;

        for _, v2 in ipairs(v.aliases) do
            if v2 == p14 then
                return v15;
            end;
        end;
    end;

    return nil;
end;

function v1.mount(u16: any, u17: function, u18: function) -- Line: 79
    -- upvalues: GameConsole (copy), GLASS (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), FONT_BODY (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), rank (copy), find (copy), UserInputService (copy)
    local Input = u16.Input;
    local Dock = u16.Dock;
    local PhoneSuggestHost = u16.PhoneSuggestHost;
    local u19 = GameConsole.Box("ImageLabel", Dock, "CommandSuggestions", GLASS, 0.3);
    u19.Visible = false;
    u19.ZIndex = 40;
    u19.Active = true;
    local ChatFill = u19:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 40;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Rows";
    Frame.BackgroundTransparency = 1;
    Frame.Position = UDim2.fromOffset(11, 16);
    Frame.Size = UDim2.new(1, -24, 0, 0);
    Frame.AutomaticSize = Enum.AutomaticSize.Y;
    Frame.ZIndex = 41;
    Frame.Parent = u19;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Padding = UDim.new(0, 3);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame;

    if not PhoneSuggestHost:FindFirstChildOfClass("UIListLayout") then
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.Padding = UDim.new(0, 4);
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Parent = PhoneSuggestHost;
    end;

    local u20 = {};
    local u21 = {};
    local u22 = 1;
    local u23 = nil;
    local u24 = false;

    local function placePcPopup() -- Line: 119
        -- upvalues: u16 (copy), Dock (copy), UIListLayout (copy), u19 (copy)
        local v25 = u16.ComposerHost();
        local AbsolutePosition = Dock.AbsolutePosition;
        local v26 = UIListLayout.AbsoluteContentSize.Y + 29;
        u19.Position = UDim2.fromOffset(v25.AbsolutePosition.X - AbsolutePosition.X, v25.AbsolutePosition.Y - AbsolutePosition.Y + v25.AbsoluteSize.Y + 4);
        u19.Size = UDim2.fromOffset(math.max(240, v25.AbsoluteSize.X), v26);
    end;

    local function paint() -- Line: 129
        -- upvalues: u21 (copy), u22 (ref), u23 (ref), u24 (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref)
        for i, v in ipairs(u21) do
            local v27;

            if i == u22 and u23 == "names" then
                v27 = not u24;
            else
                v27 = false;
            end;

            local v28;

            if v27 then
                v28 = Color3_fromRGB_ret3;
            else
                v28 = Color3_fromRGB_ret2;
            end;

            v.BackgroundColor3 = v28;
            v.BackgroundTransparency = v27 and 0.22 or 0.48;
            local Bar = v:FindFirstChild("Bar");

            if Bar then
                Bar.Visible = v27;
            end;
        end;
    end;

    local function hide() -- Line: 139
        -- upvalues: u19 (copy), u24 (ref), u16 (copy), Dock (copy), u23 (ref)
        u19.Visible = false;

        if u24 then
            u24 = false;
            u16.SetPhoneSuggestVisible(false);
        end;

        Dock:SetAttribute("SuggestNamesOpen", nil);
        Dock:SetAttribute("SuggestPressed", nil);
        u23 = nil;
    end;

    local function complete() -- Line: 150
        -- upvalues: u23 (ref), u20 (copy), u22 (ref), Input (copy)
        if u23 ~= "names" or not u20[u22] then
            return false;
        end;

        local v29 = u20[u22];
        Input.Text = "/" .. v29.name .. (v29.usage == "" and "" or " ");

        if not Input:IsFocused() then
            Input:CaptureFocus();
        end;

        task.defer(function() -- Line: 156
            -- upvalues: Input (ref)
            Input.CursorPosition = #Input.Text + 1;
        end);

        return true;
    end;

    local function makeRow(p30: userdata, p31: number, p32: string, p33: boolean, p34: boolean) -- Line: 160
        -- upvalues: Color3_fromRGB_ret2 (ref), GameConsole (ref), FONT_BODY (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret4 (ref), Dock (copy), u21 (copy)
        local v35 = p34 and 11 or 41;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Suggestion";
        TextButton.LayoutOrder = p31;
        TextButton.AutoButtonColor = false;
        TextButton.Text = "";
        TextButton.BackgroundColor3 = Color3_fromRGB_ret2;
        TextButton.BackgroundTransparency = 0.48;
        TextButton.BorderSizePixel = 0;
        TextButton.Size = UDim2.new(1, 0, 0, p34 and 40 or 32);
        TextButton.ZIndex = v35;
        TextButton.Selectable = false;
        TextButton.Active = p33;
        TextButton.Parent = p30;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = TextButton;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Bar";
        Frame2.BackgroundColor3 = GameConsole.ACCENT;
        Frame2.BorderSizePixel = 0;
        Frame2.Size = UDim2.new(0, 3, 1, -8);
        Frame2.Position = UDim2.fromOffset(3, 4);
        Frame2.Visible = false;
        Frame2.ZIndex = v35 + 1;
        Frame2.Parent = TextButton;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Caption";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Position = UDim2.fromOffset(12, 0);
        TextLabel.Size = UDim2.new(1, -18, 1, 0);
        TextLabel.FontFace = FONT_BODY;
        TextLabel.TextSize = p34 and 16 or 14;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextStrokeColor3 = Color3_fromRGB_ret4;
        TextLabel.TextStrokeTransparency = 0.86;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.RichText = true;
        TextLabel.Text = p32;
        TextLabel.ZIndex = v35 + 1;
        TextLabel.Parent = TextButton;

        if p33 and not p34 then
            TextButton.InputBegan:Connect(function(p36) -- Line: 205
                -- upvalues: Dock (ref)
                if p36.UserInputType == Enum.UserInputType.MouseButton1 or p36.UserInputType == Enum.UserInputType.Touch then
                    Dock:SetAttribute("SuggestPressed", true);
                end;
            end);
            TextButton.InputEnded:Connect(function(p37) -- Line: 210
                -- upvalues: Dock (ref)
                if p37.UserInputType == Enum.UserInputType.MouseButton1 or p37.UserInputType == Enum.UserInputType.Touch then
                    task.defer(function() -- Line: 212
                        -- upvalues: Dock (ref)
                        Dock:SetAttribute("SuggestPressed", nil);
                    end);
                end;
            end);
        end;

        table.insert(u21, TextButton);

        return TextButton;
    end;

    local function describe(p38: table, p39: boolean) -- Line: 220
        local v40 = p38.usage == "" and "" or " <font color=\"#c2f8ff\">" .. p38.usage:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>";
        local v41 = not p39 and "" or "  <font weight=\"Regular\" color=\"#e8f9ff\">" .. p38.description:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>";

        return "<font color=\"#ffe885\">/" .. p38.name:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>" .. v40 .. v41;
    end;

    local function refresh() -- Line: 226
        -- upvalues: Input (copy), u16 (copy), u19 (copy), u24 (ref), Dock (copy), u23 (ref), u17 (copy), u18 (copy), u21 (copy), u20 (copy), PhoneSuggestHost (copy), Frame (copy), rank (ref), makeRow (copy), u22 (ref), paint (copy), complete (copy), find (ref), placePcPopup (copy)
        local Text = Input.Text;

        if not u16.IsComposing() or Text:sub(1, 1) ~= "/" then
            u19.Visible = false;

            if u24 then
                u24 = false;
                u16.SetPhoneSuggestVisible(false);
            end;

            Dock:SetAttribute("SuggestNamesOpen", nil);
            Dock:SetAttribute("SuggestPressed", nil);
            u23 = nil;

            return;
        end;

        local v42 = u17();

        if not v42 then
            u18();
            u19.Visible = false;

            if u24 then
                u24 = false;
                u16.SetPhoneSuggestVisible(false);
            end;

            Dock:SetAttribute("SuggestNamesOpen", nil);
            Dock:SetAttribute("SuggestPressed", nil);
            u23 = nil;

            return;
        end;

        for _, v in ipairs(u21) do
            v:Destroy();
        end;

        table.clear(u21);
        table.clear(u20);
        local v43 = u16.IsPhoneSheetOpen();
        local v44;

        if v43 then
            v44 = PhoneSuggestHost;
        else
            v44 = Frame;
        end;

        local v45 = v43 and 10 or 6;
        local v46 = Text:match("^/(%S*)$");

        if v46 then
            u23 = "names";
            local v47 = rank(v42, v46:lower());

            for i = 1, math.min(#v47, v45) do
                local v48 = v47[i];
                u20[i] = v48;
                local v49 = v48.usage == "" and "" or " <font color=\"#c2f8ff\">" .. v48.usage:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>";
                local v50 = "  <font weight=\"Regular\" color=\"#e8f9ff\">" .. v48.description:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>";
                local v51 = makeRow(v44, i, "<font color=\"#ffe885\">/" .. v48.name:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>" .. v49 .. v50, true, v43);

                if not v43 then
                    v51.MouseEnter:Connect(function() -- Line: 255
                        -- upvalues: u22 (ref), i (copy), paint (ref)
                        u22 = i;
                        paint();
                    end);
                end;

                v51.Activated:Connect(function() -- Line: 260
                    -- upvalues: u22 (ref), i (copy), complete (ref)
                    u22 = i;
                    complete();
                end);
                local _ = i;
            end;

            if #u20 == 0 then
                u19.Visible = false;

                if u24 then
                    u24 = false;
                    u16.SetPhoneSuggestVisible(false);
                end;

                Dock:SetAttribute("SuggestNamesOpen", nil);
                Dock:SetAttribute("SuggestPressed", nil);
                u23 = nil;

                return;
            end;

            u22 = math.clamp(u22, 1, #u20);
        else
            local v52 = Text:match("^/(%S+)%s");
            local v53;

            if v52 then
                v53 = find(v42, v52:lower());
            else
                v53 = nil;
            end;

            if not v53 then
                u19.Visible = false;

                if u24 then
                    u24 = false;
                    u16.SetPhoneSuggestVisible(false);
                end;

                Dock:SetAttribute("SuggestNamesOpen", nil);
                Dock:SetAttribute("SuggestPressed", nil);
                u23 = nil;

                return;
            end;

            u23 = "usage";
            local v54 = v53.usage == "" and "" or " <font color=\"#c2f8ff\">" .. v53.usage:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>";
            local v55 = "  <font weight=\"Regular\" color=\"#e8f9ff\">" .. v53.description:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>";
            makeRow(v44, 1, "<font color=\"#ffe885\">/" .. v53.name:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>" .. v54 .. v55, false, v43);
        end;

        u24 = v43;

        if v43 then
            u19.Visible = false;
            u16.SetPhoneSuggestVisible(true);
            PhoneSuggestHost.CanvasPosition = Vector2.zero;
        else
            u16.SetPhoneSuggestVisible(false);
            placePcPopup();
            u19.Visible = true;
        end;

        Dock:SetAttribute("SuggestNamesOpen", u23 == "names" and true or nil);
        paint();
    end;

    local u56 = false;
    Input:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 290
        -- upvalues: u56 (ref), Input (copy), complete (copy), u22 (ref), refresh (copy)
        if u56 then
            return;
        end;

        local Text = Input.Text;

        if not Text:find("\t", 1, true) then
            u22 = 1;
            refresh();

            return;
        end;

        u56 = true;
        Input.Text = Text:gsub("\t", "");
        u56 = false;
        complete();
    end);
    Dock:GetAttributeChangedSignal("PcComposing"):Connect(refresh);
    Dock:GetAttributeChangedSignal("PhoneSheetOpen"):Connect(refresh);
    UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 306
        -- upvalues: u19 (copy), placePcPopup (copy)
        if u19.Visible then
            placePcPopup();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p57) -- Line: 309
        -- upvalues: u19 (copy), Input (copy), complete (copy), u23 (ref), u22 (ref), u20 (copy), paint (copy)
        if not (u19.Visible and Input:IsFocused()) then
            return;
        end;

        if p57.KeyCode == Enum.KeyCode.Tab then
            complete();

            return;
        end;

        if u23 == "names" and (p57.KeyCode == Enum.KeyCode.Down or p57.KeyCode == Enum.KeyCode.Up) then
            u22 = (u22 - 1 + (p57.KeyCode == Enum.KeyCode.Down and 1 or -1)) % math.max(1, #u20) + 1;
            paint();
        end;
    end);

    return {
        Refresh = refresh
    };
end;

return v1;