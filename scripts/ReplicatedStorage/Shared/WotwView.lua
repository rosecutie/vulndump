-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameConsole = require(script_Parent.GameConsole);
local WotwRules = require(script_Parent.WotwRules);
local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(255, 223, 131);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret2 = Color3.fromRGB(210, 241, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(10, 35, 49);
local Color3_fromRGB_ret4 = Color3.fromRGB(20, 80, 109);
local Color3_fromRGB_ret5 = Color3.fromRGB(188, 246, 114);
local LocalPlayer = Players.LocalPlayer;
local u2 = nil;
local BindableEvent = Instance.new("BindableEvent");
local u3 = nil;
local u4 = 0;
local u5 = (-1 / 0);
local u6 = 0;
local u7 = false;
local u8 = nil;
local u9 = false;

local function ask(u10: string, u11: string?) -- Line: 35
    -- upvalues: u3 (ref), u2 (ref), u5 (ref), u4 (ref), u8 (ref), u9 (ref), BindableEvent (copy), u6 (ref), ReplicatedStorage (copy)
    if u3 or u10 == "Get" and (u2 and os.clock() - u5 < 5) then
        return;
    end;

    local u12 = not u2 and 0 or u2.round;
    u4 = u4 + 1;
    local u13 = u4;
    u3 = u10;
    u8 = nil;
    u9 = false;
    BindableEvent:Fire();

    local function finish(p14: table?) -- Line: 42
        -- upvalues: u13 (copy), u4 (ref), u3 (ref), u9 (ref), u2 (ref), u5 (ref), u6 (ref), u8 (ref), u10 (copy), BindableEvent (ref)
        if u13 ~= u4 or not u3 then
            return;
        end;

        u3 = nil;
        local v15;

        if p14 then
            v15 = p14.ok;
        else
            v15 = p14;
        end;

        u9 = not v15;

        if p14 and p14.ok then
            u2 = p14;
            u5 = os.clock();
            local v16 = p14.endsAt - workspace:GetServerTimeNow();
            u6 = u5 + (v16 <= 0 and 15 or math.clamp(v16 + 1, 6, 80));
            local v17;

            if u10 == "Get" then
                v17 = nil;
            else
                v17 = p14.message;
            end;

            u8 = v17;
        else
            u5 = (-1 / 0);
            u6 = os.clock() + 20;
            local v18;

            if p14 and p14.message then
                v18 = p14.message;
            else
                v18 = u10 == "Vote" and "Couldn\'t confirm your vote. Refresh to check." or "Couldn\'t reach World of the Week. Try again.";
            end;

            u8 = v18;
        end;

        BindableEvent:Fire();
    end;

    task.delay(15, function() -- Line: 61
        -- upvalues: u13 (copy), u4 (ref), u3 (ref), u9 (ref), u5 (ref), u6 (ref), u8 (ref), u10 (copy), BindableEvent (ref)
        if u13 == u4 then
            if not u3 then
                return;
            end;

            u3 = nil;
            u9 = true;
            u5 = (-1 / 0);
            u6 = os.clock() + 20;
            u8 = u10 == "Vote" and "Couldn\'t confirm your vote. Refresh to check." or "Couldn\'t reach World of the Week. Try again.";
            BindableEvent:Fire();
        end;
    end);
    task.spawn(function() -- Line: 62
        -- upvalues: ReplicatedStorage (ref), u10 (copy), u12 (copy), u11 (copy), finish (copy)
        local success, result = pcall(function() -- Line: 63
            -- upvalues: ReplicatedStorage (ref), u10 (ref), u12 (ref), u11 (ref)
            local WotwRequest = ReplicatedStorage:WaitForChild("WotwRequest", 5);

            if WotwRequest and WotwRequest:IsA("RemoteFunction") then
                return WotwRequest:InvokeServer(u10, u12, u11);
            end;

            return nil;
        end);

        if not success or typeof(result) ~= "table" then
            result = nil;
        end;

        finish(result);
    end);
end;

local function rect(p19: userdata, p20: number, p21: number, p22: number, p23: number) -- Line: 72
    p19.Position = UDim2.fromOffset(math.round(p20), (math.round(p21)));
    p19.Size = UDim2.fromOffset(math.round(p22), (math.round(p23)));
end;

local function text(p24: userdata, p25: string, p26: string, p27, p28: number, p29: number, p30: number, p31: number, p32: number, p33: boolean?) -- Line: 77
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p25;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = p26;
    local v34;

    if p33 then
        v34 = InventoryChrome.FONT_SEMI;
    else
        v34 = InventoryChrome.FONT;
    end;

    TextLabel.FontFace = v34;
    TextLabel.TextColor3 = p27;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextSize = p28;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 4;
    TextLabel.Position = UDim2.fromOffset(math.round(p29), (math.round(p30)));
    TextLabel.Size = UDim2.fromOffset(math.round(p31), (math.round(p32)));
    TextLabel.Parent = p24;

    return TextLabel;
end;

local function trophy(p35: userdata, p36: number, p37: number, p38: number) -- Line: 94
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Trophy";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("wotw.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 4;
    ImageLabel.Position = UDim2.fromOffset(math.round(p36), (math.round(p37)));
    ImageLabel.Size = UDim2.fromOffset(math.round(p38), (math.round(p38)));
    ImageLabel.Parent = p35;
end;

local function key(p39: userdata, p40: string, p41: string, u42, p43: number, p44: number, p45: number, p46: number, p47: number, p48: number, p49: function?) -- Line: 105
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret4 (copy), InventoryChrome (copy)
    local v50;

    if p49 then
        v50 = u42;
    else
        v50 = Color3_fromRGB_ret4;
    end;

    local u51, v52 = GameConsole.PixelButton(p39, p40, v50);
    u51.Position = UDim2.fromOffset(math.round(p44), (math.round(p45)));
    u51.Size = UDim2.fromOffset(math.round(p46), (math.round(p47)));
    u51.ZIndex = 5;
    u51.SelectionOrder = p48;
    u51.Selectable = p49 ~= nil;
    u51.Interactable = p49 ~= nil;
    v52.Text = p41;
    v52.TextSize = p43;
    v52.TextTruncate = Enum.TextTruncate.AtEnd;
    v52.Size = UDim2.new(1, -14, 1, 0);
    v52.Position = UDim2.fromOffset(6, -2);

    if p49 then
        u51.Activated:Connect(p49);

        local function brighten() -- Line: 120
            -- upvalues: u51 (copy), InventoryChrome (ref)
            u51.ImageColor3 = InventoryChrome.ButtonColors.Hover;
        end;

        local function reset() -- Line: 121
            -- upvalues: u51 (copy), InventoryChrome (ref), u42 (copy)
            u51.ImageColor3 = InventoryChrome.ButtonTint(u42);
        end;

        u51.MouseEnter:Connect(brighten);
        u51.SelectionGained:Connect(brighten);
        u51.MouseLeave:Connect(reset);
        u51.SelectionLost:Connect(reset);
    end;

    return u51;
end;

local u53 = nil;
local u54 = nil;

function u1.CloseZoom() -- Line: 132
    -- upvalues: u53 (ref), u54 (ref), GuiService (copy)
    if not u53 then
        return false;
    end;

    u53:Destroy();
    u53 = nil;

    if u54 and u54.Parent then
        GuiService.SelectedObject = u54;
    end;

    u54 = nil;

    return true;
end;

local function zoom(p55: table) -- Line: 141
    -- upvalues: u53 (ref), u54 (ref), GuiService (copy), GameConsole (copy), Color3_fromRGB_ret3 (copy), u1 (copy), text (copy), Color3_fromRGB_ret (copy), key (copy), Color3_fromRGB_ret4 (copy), LocalPlayer (copy)
    if u53 then
        return;
    end;

    u54 = GuiService.SelectedObject;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "WorldOfTheWeekPreview";
    ScreenGui.DisplayOrder = 34;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    u53 = ScreenGui;
    local v56 = GameConsole.Box("ImageButton", ScreenGui, "FullRender", Color3_fromRGB_ret3, 0);
    v56.Size = UDim2.fromScale(1, 1);
    v56.Selectable = false;
    v56.Activated:Connect(function() -- Line: 154
        -- upvalues: u1 (ref)
        u1.CloseZoom();
    end);
    text(v56, "Name", p55.name .. "  /  " .. p55.author, Color3_fromRGB_ret, 16, 16, 10, 10, 44).Size = UDim2.new(1, -122, 0, 44);
    local v57 = key(v56, "Close", "Close", Color3_fromRGB_ret4, 16, 0, 0, 86, 44, 1, function() -- Line: 157
        -- upvalues: u1 (ref)
        u1.CloseZoom();
    end);
    v57.Position = UDim2.new(1, -99, 0, 10);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = p55.image;
    ImageLabel.Position = UDim2.fromOffset(12, 56);
    ImageLabel.Size = UDim2.new(1, -24, 1, -70);
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.ZIndex = 2;
    ImageLabel.Parent = v56;
    ScreenGui.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if u54 then
        GuiService.SelectedObject = v57;
    end;
end;

local function picture(p58: userdata, u59: table, p60: number, p61: number, p62: number, p63: number, p64: number, p65: boolean, u66: function?) -- Line: 172
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), GameConsole (copy), text (copy), zoom (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = not u66 and "Preview" or "Select_" .. u59.name;
    ImageButton.BackgroundColor3 = Color3_fromRGB_ret3;
    ImageButton.BorderMode = Enum.BorderMode.Outline;
    ImageButton.BorderSizePixel = 2;
    local u67;

    if p65 then
        u67 = Color3_fromRGB_ret;
    else
        u67 = Color3_fromRGB_ret3;
    end;

    ImageButton.BorderColor3 = u67;
    ImageButton.AutoButtonColor = false;
    ImageButton.Image = u59.image;
    ImageButton.ScaleType = Enum.ScaleType.Fit;
    ImageButton.Selectable = true;
    ImageButton.SelectionOrder = p64;
    ImageButton.ZIndex = 3;
    ImageButton.Position = UDim2.fromOffset(math.round(p60), (math.round(p61)));
    ImageButton.Size = UDim2.fromOffset(math.round(p62), (math.round(p63)));
    ImageButton.Parent = p58;

    local function highlight() -- Line: 189
        -- upvalues: ImageButton (copy), Color3_new_ret (ref)
        ImageButton.BorderColor3 = Color3_new_ret;
    end;

    local function v68() -- Line: 190
        -- upvalues: ImageButton (copy), u67 (copy)
        ImageButton.BorderColor3 = u67;
    end;

    ImageButton.MouseEnter:Connect(highlight);
    ImageButton.MouseLeave:Connect(v68);
    ImageButton.SelectionGained:Connect(highlight);
    ImageButton.SelectionLost:Connect(v68);
    GameConsole.Pressable(ImageButton);
    local u69 = text(ImageButton, "Loading", "Loading...", Color3_new_ret, 12, 0, 0, p62, p63);
    u69.TextXAlignment = Enum.TextXAlignment.Center;

    local function waitForImage() -- Line: 199
        -- upvalues: u69 (copy), ImageButton (copy)
        u69.Text = "Loading...";
        u69.Visible = not ImageButton.IsLoaded;

        if not u69.Visible then
            return;
        end;

        task.defer(function() -- Line: 203
            -- upvalues: ImageButton (ref), u69 (ref)
            local v70 = os.clock() + 10;

            while ImageButton.Parent and (not ImageButton.IsLoaded and os.clock() < v70) do
                task.wait(0.1);
            end;

            if not ImageButton.Parent then
                return;
            end;

            u69.Visible = not ImageButton.IsLoaded;

            if u69.Visible then
                u69.Text = "Retry";
            end;
        end);
    end;

    ImageButton:GetPropertyChangedSignal("IsLoaded"):Connect(function() -- Line: 211
        -- upvalues: ImageButton (copy), u69 (copy)
        if ImageButton.IsLoaded then
            u69.Visible = false;
        end;
    end);
    u69.Text = "Loading...";
    u69.Visible = not ImageButton.IsLoaded;

    if u69.Visible then
        task.defer(function() -- Line: 203
            -- upvalues: ImageButton (copy), u69 (copy)
            local v71 = os.clock() + 10;

            while ImageButton.Parent and (not ImageButton.IsLoaded and os.clock() < v71) do
                task.wait(0.1);
            end;

            if not ImageButton.Parent then
                return;
            end;

            u69.Visible = not ImageButton.IsLoaded;

            if u69.Visible then
                u69.Text = "Retry";
            end;
        end);
    end;

    ImageButton.Activated:Connect(function() -- Line: 215
        -- upvalues: ImageButton (copy), u69 (copy), u59 (copy), u66 (copy), zoom (ref)
        if ImageButton.IsLoaded or u69.Text ~= "Retry" then
            if u66 then
                u66();

                return;
            end;

            if ImageButton.IsLoaded then
                zoom(u59);
            end;

            return;
        end;

        ImageButton.Image = "";
        ImageButton.Image = u59.image;
        u69.Text = "Loading...";
        u69.Visible = not ImageButton.IsLoaded;

        if not u69.Visible then
            return;
        end;

        task.defer(function() -- Line: 203
            -- upvalues: ImageButton (ref), u69 (ref)
            local v72 = os.clock() + 10;

            while ImageButton.Parent and (not ImageButton.IsLoaded and os.clock() < v72) do
                task.wait(0.1);
            end;

            if not ImageButton.Parent then
                return;
            end;

            u69.Visible = not ImageButton.IsLoaded;

            if u69.Visible then
                u69.Text = "Retry";
            end;
        end);
    end);

    if not u66 then
        local v73 = text(ImageButton, "Enlarge", "+", Color3_new_ret, 20, p62 - 28, p63 - 28, 24, 24);
        v73.BackgroundTransparency = 0.2;
        v73.BackgroundColor3 = Color3_fromRGB_ret3;
        v73.TextXAlignment = Enum.TextXAlignment.Center;
    end;

    return ImageButton;
end;

local function credit(p74: userdata, p75: table, p76: number, p77: number, p78: number, p79: boolean) -- Line: 232
    -- upvalues: text (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy)
    text(p74, "World", p75.name, Color3_new_ret, p79 and 17 or 23, p76, p77, p78, 25);
    text(p74, "Author", "By " .. p75.author, Color3_fromRGB_ret2, p79 and 13 or 16, p76, p77 + 24, p78, 21, true);
end;

function u1.Spotlight(u80: userdata, u81: userdata, u82: userdata, u83: function, p84: function, u85: function) -- Line: 237
    -- upvalues: key (copy), Color3_fromRGB_ret4 (copy), trophy (copy), text (copy), Color3_fromRGB_ret (copy), picture (copy), Color3_new_ret (copy), credit (copy), BindableEvent (copy), u2 (ref), u7 (ref), u6 (ref), ask (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "WorldOfTheWeek";
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 4;
    Frame.Parent = u80;
    local u86 = key(u80, "VoteInEvents", "Enter in Events", Color3_fromRGB_ret4, 14, 0, 0, 130, 44, 7, p84);
    local u87 = nil;

    local function layout(p88: string) -- Line: 246
        -- upvalues: Frame (copy), u81 (copy), u87 (ref), u82 (copy), u86 (copy), trophy (ref), text (ref), Color3_fromRGB_ret (ref), picture (ref), Color3_new_ret (ref), credit (ref), key (ref), u83 (copy)
        Frame:ClearAllChildren();
        local Offset = u81.Size.X.Offset;
        local Offset2 = u81.Size.Y.Offset;
        local Offset3 = u81.Position.X.Offset;
        local Offset4 = u81.Position.Y.Offset;
        local v89 = p88 == "phone";
        local v90 = not v89;

        if v90 then
            if Offset2 < 222 then
                v90 = true;
            elseif Offset2 < 280 then
                v90 = Offset >= 960;
            else
                v90 = false;
            end;
        end;

        local u91 = u87;
        local v92;

        if v89 then
            v92 = Offset;
        elseif v90 then
            local math_floor_ret = math.floor(Offset * 0.49);
            v92 = math.min(590, math_floor_ret);
        else
            local math_floor_ret = math.floor(Offset * 0.38);
            local math_max_ret = math.max(265, math_floor_ret);
            v92 = math.min(558, math_max_ret);
        end;

        local v93 = v89 or v90;
        local v94;

        if v93 then
            local math_floor_ret = math.floor(v92 * 0.49);
            local math_floor_ret2 = math.floor((Offset2 - 9) / 0.6);
            v94 = math.min(math_floor_ret, math_floor_ret2);
        else
            local math_floor_ret = math.floor((Offset2 - 120) / 0.6);
            v94 = math.min(v92 - 10, math_floor_ret);
        end;

        local math_round_ret = math.round(v94 * 0.6);
        local v95;

        if u91 then
            if math_round_ret >= 44 and (not v89 or Offset2 >= 218) then
                v95 = not v90;

                if not v95 then
                    if v92 >= 245 then
                        v95 = Offset2 >= 90;
                    else
                        v95 = false;
                    end;
                end;
            else
                v95 = false;
            end;
        else
            v95 = u91;
        end;

        local v96 = v90 and v95 and 24 or 46;
        local v97;

        if v95 then
            if v93 then
                local v98 = v89 and 98 or math.min(116, Offset2);
                v97 = math.max(v98, math_round_ret + 6) + (not v89 and 0 or v96);
            else
                v97 = math_round_ret + 116;
            end;
        else
            v97 = 46;
        end;

        if v89 and Offset2 - 75 < v97 then
            v95 = false;
            v97 = 46;
        end;

        local v99;

        if v89 or not v95 then
            v99 = Offset4;
        else
            local math_floor_ret = math.floor((Offset2 - v97) / 2);
            v99 = Offset4 + math.max(0, math_floor_ret);
        end;

        local v100 = Frame;
        v100.Position = UDim2.fromOffset(math.round(Offset3), (math.round(v99)));
        v100.Size = UDim2.fromOffset(math.round(v92), (math.round(v97)));
        local v101 = v90 and v95;
        u82.Size = UDim2.new(1, v101 and -154 or -18, 1, -20);

        if v101 then
            local v102 = u86;
            v102.Position = UDim2.fromOffset(math.round(Offset3 + Offset - 140), 12);
            v102.Size = UDim2.fromOffset(130, 44);
            u86.ZIndex = 16;
        else
            u86.ZIndex = 5;
            local v103 = u86;
            v103.Position = UDim2.fromOffset(math.round(Offset3 + v92 - 124), (math.round(v99)));
            v103.Size = UDim2.fromOffset(124, 44);
        end;

        local v104 = not v101 and 0 or v94 + 15;
        local v105 = v101 and 23 or (v92 >= 408 and 40 or 30);
        trophy(Frame, v104, (v96 - v105) / 2, v105);
        local v106 = v92 - v104 - v105 - (v101 and 5 or 130);
        text(Frame, "Heading", v106 < 139 and "WOTW" or "World of the Week", Color3_fromRGB_ret, v106 >= 225 and 21 or (v106 >= 170 and 17 or 13), v104 + v105 + 4, 0, v106, v96);

        if v95 and not v89 then
            local v107 = u81;
            v107.Position = UDim2.fromOffset(math.round(Offset3 + v92 + 14), (math.round(Offset4)));
            v107.Size = UDim2.fromOffset(math.round(Offset - v92 - 14), (math.round(Offset2)));
        else
            local v108 = v97 + 8;
            local v109 = u81;
            local math_max_ret = math.max(32, Offset2 - v108);
            v109.Position = UDim2.fromOffset(math.round(Offset3), (math.round(Offset4 + v108)));
            v109.Size = UDim2.fromOffset(math.round(Offset), (math.round(math_max_ret)));
        end;

        if not (u91 and v95) then
            return;
        end;

        local v110;

        if v90 then
            v110 = (v97 - math_round_ret) / 2;
        else
            v110 = v89 and 49 or 53;
        end;

        picture(Frame, u91, v93 and 4 or (v92 - v94) / 2, v110, v94, math_round_ret, 8, true, nil);
        local v111 = not v93 and 2 or v94 + 15;
        local v112 = v90 and 23 or (v89 and 49 or v110 + math_round_ret + 9);
        local v113;

        if v93 then
            v113 = v92 - v111;
        else
            local math_floor_ret = math.floor(v92 * 0.4);
            v113 = math.min(142, math_floor_ret);
        end;

        if v90 then
            v90 = v97 < 113;
        end;

        if v90 then
            text(Frame, "World", u91.name, Color3_new_ret, 16, v111, v112, v113, 22);
        else
            local v114;

            if v93 then
                v114 = v113;
            else
                v114 = v92 - v113 - 10;
            end;

            credit(Frame, u91, v111, v112, v114, v93 or v92 < 380);
        end;

        if not v93 then
            v111 = v92 - v113;
        end;

        local v115;

        if v90 then
            v115 = v112 + 22;
        elseif v93 then
            v115 = v112 + 46;
        else
            v115 = v112 + 2;
        end;

        key(Frame, "Visit", "Visit World", Color3_fromRGB_ret, v113 < 122 and 14 or 16, v111, v115, v113, 44, 9, function() -- Line: 304
            -- upvalues: u83 (ref), u91 (copy)
            u83(u91.name);
        end);
    end;

    local u116 = BindableEvent.Event:Connect(function() -- Line: 306
        -- upvalues: u86 (copy), u2 (ref), u87 (ref), u80 (copy), u85 (copy)
        u86:FindFirstChild("Caption").Text = u2 and #u2.candidates >= 2 and "Vote in Events" or "Enter in Events";

        if u2 and u87 ~= u2.winner then
            u87 = u2.winner;

            if u80.Visible then
                u85();
            end;
        end;
    end);
    task.defer(function() -- Line: 315
        -- upvalues: u80 (copy), u7 (ref), u6 (ref), ask (ref)
        while u80.Parent do
            if (u80.Visible or u7) and u6 <= os.clock() then
                ask("Get", nil);
            end;

            task.wait(4);
        end;
    end);
    u80.Destroying:Once(function() -- Line: 321
        -- upvalues: u116 (copy)
        u116:Disconnect();
    end);

    return {
        Layout = layout,

        Refresh = function() -- Line: 322, Name: Refresh
            -- upvalues: ask (ref)
            ask("Get", nil);
        end
    };
end;

local u117 = nil;
local u118 = nil;

local function reward(p119: table) -- Line: 327
    return string.format("%d Lunarium + %d Growtokens", p119.lunarium, p119.growtokens) .. ((not p119.gems or p119.gems <= 0) and "" or " + " .. p119.gems .. " gems");
end;

function u1.Ballot(u120: userdata, p121: number) -- Line: 333
    -- upvalues: u7 (ref), GuiService (copy), u2 (ref), text (copy), ask (copy), u8 (ref), u9 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), key (copy), Color3_fromRGB_ret4 (copy), Color3_new_ret (copy), u3 (ref), u118 (ref), u117 (ref), picture (copy), credit (copy), Color3_fromRGB_ret5 (copy), LocalPlayer (copy), GameConsole (copy), Color3_fromRGB_ret3 (copy), trophy (copy), WotwRules (copy), BindableEvent (copy)
    u7 = true;
    local Frame = Instance.new("Frame");
    Frame.Name = "Ballot";
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 3;
    Frame.Parent = u120;
    local u122 = p121 - 10;
    local Offset = u120.Size.Y.Offset;
    local u123;

    if u122 >= 600 then
        u123 = Offset >= 420;
    else
        u123 = false;
    end;

    local u124;

    if u122 >= 405 then
        u124 = Offset < 365;
    else
        u124 = false;
    end;

    local u125 = u123 and 17 or 14;

    local function draw() -- Line: 345
        -- upvalues: Frame (copy), GuiService (ref), u2 (ref), text (ref), u125 (copy), u122 (copy), u120 (copy), ask (ref), u8 (ref), u9 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), key (ref), Color3_fromRGB_ret4 (ref), Color3_new_ret (ref), u123 (copy), u3 (ref), u118 (ref), u117 (ref), u124 (copy), Offset (copy), picture (ref), draw (copy), credit (ref), Color3_fromRGB_ret5 (ref), LocalPlayer (ref), GameConsole (ref), Color3_fromRGB_ret3 (ref), trophy (ref), WotwRules (ref)
        if not Frame.Parent then
            return;
        end;

        local SelectedObject = GuiService.SelectedObject;
        local u126;

        if SelectedObject and SelectedObject:IsDescendantOf(Frame) then
            u126 = SelectedObject.Name;
        else
            u126 = nil;
        end;

        Frame:ClearAllChildren();
        local u127 = u2;
        local u128 = 4;

        local function line(p129: string, p130, p131: number) -- Line: 352
            -- upvalues: text (ref), Frame (ref), u125 (ref), u128 (ref), u122 (ref)
            text(Frame, "Note", p129, p130, u125, 0, u128, u122, p131, true).TextWrapped = true;
            u128 = u128 + (p131 + 5);
        end;

        local function v134() -- Line: 357
            -- upvalues: Frame (ref), u122 (ref), u128 (ref), u120 (ref), u126 (copy), GuiService (ref)
            local v132 = Frame;
            v132.Position = UDim2.fromOffset(5, 0);
            v132.Size = UDim2.fromOffset(math.round(u122), (math.round(u128)));
            u120.CanvasSize = UDim2.fromOffset(0, u128 + 6);

            if u126 then
                local v133 = Frame:FindFirstChild(u126);

                if v133 and (v133:IsA("GuiButton") and v133.Selectable) then
                    GuiService.SelectedObject = v133;
                end;
            end;
        end;

        local function refresh() -- Line: 367
            -- upvalues: ask (ref)
            ask("Get", nil);
        end;

        local function feedback() -- Line: 368
            -- upvalues: u8 (ref), u9 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), text (ref), Frame (ref), u125 (ref), u128 (ref), u122 (ref), key (ref), Color3_fromRGB_ret4 (ref), refresh (copy)
            if u8 then
                local v135;

                if u9 then
                    v135 = Color3_fromRGB_ret;
                else
                    v135 = Color3_fromRGB_ret2;
                end;

                text(Frame, "Note", u8, v135, u125, 0, u128, u122, 44, true).TextWrapped = true;
                u128 = u128 + 49;
            end;

            if u9 then
                key(Frame, "Retry", "Refresh", Color3_fromRGB_ret4, u125, 0, u128, 144, 44, 50, refresh);
                u128 = u128 + 52;
            end;
        end;

        local v136;

        if u122 < 295 then
            v136 = u122;
        else
            v136 = u122 - 104;
        end;

        text(Frame, "Title", "World of the Week", Color3_new_ret, u123 and 24 or (v136 < 190 and 15 or 18), 0, u128, v136, 27);

        if not u127 then
            u128 = u128 + 32;

            if u3 then
                text(Frame, "Note", "Loading worlds...", Color3_fromRGB_ret2, u125, 0, u128, u122, 32, true).TextWrapped = true;
                u128 = u128 + 37;
            end;

            if u8 then
                local v137;

                if u9 then
                    v137 = Color3_fromRGB_ret;
                else
                    v137 = Color3_fromRGB_ret2;
                end;

                text(Frame, "Note", u8, v137, u125, 0, u128, u122, 44, true).TextWrapped = true;
                u128 = u128 + 49;
            end;

            if u9 then
                key(Frame, "Retry", "Refresh", Color3_fromRGB_ret4, u125, 0, u128, 144, 44, 50, refresh);
                u128 = u128 + 52;
            end;

            v134();

            return;
        end;

        if u118 ~= u127.round then
            u118 = u127.round;
            u117 = u127.vote;
        end;

        local candidates = u127.candidates;

        if #candidates >= 2 then
            local u138 = candidates[1];

            for _, v in candidates do
                if v.name == u117 then
                    u138 = v;
                end;
            end;

            if u122 < 295 then
                u128 = u128 + 26;
            end;

            local u139 = text(Frame, "Time", "", Color3_fromRGB_ret, u123 and 16 or 13, u122 - 104, u128, 104, 27);
            u139.TextXAlignment = Enum.TextXAlignment.Right;
            u128 = u128 + 31;

            if not u124 then
                local v140;

                if u123 then
                    v140 = Color3_new_ret;
                else
                    v140 = Color3_fromRGB_ret2;
                end;

                local v141 = u122 >= 505 and 28 or 43;
                text(Frame, "Note", u122 >= 505 and "Pick a finalist. You can change your vote until voting closes." or "Tap a world to preview it. You can change your vote.", v140, u125, 0, u128, u122, v141, true).TextWrapped = true;
                u128 = u128 + (v141 + 5);
            end;

            local v142 = #candidates;
            local u143;

            if u123 then
                local math_floor_ret = math.floor(u122 * 0.73);
                local math_floor_ret2 = math.floor((Offset - 250) / 0.6);
                local math_max_ret = math.max(368, math_floor_ret2);
                u143 = math.min(math_floor_ret, math_max_ret);
            elseif u124 then
                local math_floor_ret = math.floor(u122 * 0.46);
                local math_floor_ret2 = math.floor((Offset - 43) / 0.6);
                local math_max_ret = math.max(176, math_floor_ret2);
                u143 = math.min(math_floor_ret, math_max_ret);
            else
                u143 = math.min(u122 - 6, 474);
            end;

            local math_round_ret = math.round(u143 * 0.6);
            local v144;

            if u124 then
                v144 = u143 + 17;
            else
                v144 = not u123 and 0 or math.max(u143 + 20, u122 - 185);
            end;

            local v145 = u122 - v144;
            local v146;

            if u123 then
                local math_floor_ret = math.floor(((math_round_ret + 58) / v142 - 34) / 0.6);
                local math_max_ret = math.max(98, math_floor_ret);
                v146 = math.min(v145 - 6, math_max_ret);
            else
                local math_floor_ret = math.floor((v145 - (v142 - 1) * 10 - 6) / v142);
                v146 = math.min(126, math_floor_ret);
            end;

            local math_round_ret2 = math.round(v146 * 0.6);
            local math_max_ret = math.max(44, math_round_ret2);
            local v147 = math_max_ret + 34;
            local u148 = {};

            for i, v in candidates do
                local v149;

                if u123 then
                    v149 = v144 + (v145 - v146) / 2;
                else
                    v149 = v144 + (v145 - v142 * v146 - (v142 - 1) * 10) / 2 + (i - 1) * (v146 + 10);
                end;

                local v150;

                if u123 then
                    v150 = u128 + (i - 1) * v147;
                elseif u124 then
                    v150 = u128;
                else
                    v150 = u128 + math_round_ret + 15;
                end;

                local v151 = u138.name == v.name;
                local v152 = picture(Frame, v, v149, v150, v146, math_max_ret, 20 + i, v151, function() -- Line: 422
                    -- upvalues: u3 (ref), u117 (ref), v (copy), draw (ref)
                    if u3 then
                        return;
                    end;

                    u117 = v.name;
                    draw();
                end);
                table.insert(u148, v152);
                local v153;

                if v151 then
                    v153 = Color3_fromRGB_ret;
                else
                    v153 = Color3_new_ret;
                end;

                text(Frame, "Candidate", u127.vote == v.name and "Voted" or v.name, v153, u123 and 15 or 12, v149, v150 + math_max_ret + 3, v146, 23).TextXAlignment = Enum.TextXAlignment.Center;
            end;

            local v154 = picture(Frame, u138, (u123 or u124) and 3 or (u122 - u143) / 2, u128, u143, math_round_ret, 30, false, nil);
            table.insert(u148, v154);
            local u155 = not u124 and 0 or v144;

            if u124 then
                u143 = v145;
            elseif not u123 then
                u143 = u122;
            end;

            local u156;

            if u124 then
                u156 = u128 + v147;
            else
                u156 = u128 + math_round_ret + (u123 and 10 or v147 + 17);
            end;

            local math_floor_ret = math.floor(u143 * 0.55);
            local math_min_ret = math.min(254, math_floor_ret);
            credit(Frame, u138, u155, u156, u143 - math_min_ret - 6, not u123);
            local u157 = nil;

            local function sync() -- Line: 439
                -- upvalues: u139 (copy), u127 (copy), u148 (copy), u138 (ref), u3 (ref), u157 (ref), u2 (ref), ask (ref), key (ref), Frame (ref), Color3_fromRGB_ret5 (ref), u123 (ref), math_min_ret (copy), u155 (copy), u143 (copy), u156 (copy)
                if not u139.Parent then
                    return;
                end;

                local endsAt = u127.endsAt;
                local ServerTimeNow = workspace:GetServerTimeNow();
                local v158 = endsAt - math.floor(ServerTimeNow);
                local v159;

                if v158 <= 0 then
                    v159 = "Closed";
                elseif v158 > 86400 then
                    v159 = string.format("%dd %dh left", v158 // 86400, v158 // 3600 % 24);
                else
                    v159 = string.format("%dh %dm left", v158 // 3600, v158 // 60 % 60);
                end;

                u139.Text = v159;
                local v160 = true;

                for _, v in u148 do
                    if not v.IsLoaded then
                        v160 = false;
                        break;
                    end;
                end;

                local v161 = u127.vote == u138.name;
                local v162 = v158 <= 0 and "Voting closed" or (u3 == "Vote" and "Saving..." or (v161 and "Voted" or (not v160 and "Loading..." or "Vote for " .. u138.name)));

                if u157 and u157:FindFirstChild("Caption").Text == v162 then
                    return;
                end;

                local function vote() -- Line: 453
                    -- upvalues: u3 (ref), u127 (ref), u2 (ref), ask (ref), u138 (ref)
                    if not u3 and u127 == u2 then
                        ask("Vote", u138.name);
                    end;
                end;

                if u157 then
                    u157:Destroy();
                end;

                if v158 <= 0 or (not v160 or (v161 or u3)) then
                    vote = nil;
                end;

                u157 = key(Frame, "Vote", v162, Color3_fromRGB_ret5, u123 and 17 or (math_min_ret < 145 and 12 or 14), u155 + u143 - math_min_ret, u156, math_min_ret, 45, 31, vote);
            end;

            for _, v in u148 do
                v:GetPropertyChangedSignal("IsLoaded"):Connect(sync);
            end;

            task.defer(function() -- Line: 462
                -- upvalues: u139 (copy), sync (copy), u157 (ref)
                while u139.Parent do
                    sync();
                    task.wait(u157 and u157.Interactable and 1 or 0.25);
                end;
            end);
            sync();
            local v163;

            if u123 then
                v163 = v142 * v147;
            else
                v163 = not u124 and 0 or math_round_ret + 10;
            end;

            u128 = math.max(u156 + 53, u128 + v163);
        else
            u128 = u128 + 36;
            local v164 = u122 < 400 and 66 or 44;
            text(Frame, "Note", "Submissions are open. Come back when the finalists are ready to vote.", Color3_fromRGB_ret2, u125, 0, u128, u122, v164, true).TextWrapped = true;
            u128 = u128 + (v164 + 5);
        end;

        if u8 then
            local v165;

            if u9 then
                v165 = Color3_fromRGB_ret;
            else
                v165 = Color3_fromRGB_ret2;
            end;

            text(Frame, "Note", u8, v165, u125, 0, u128, u122, 44, true).TextWrapped = true;
            u128 = u128 + 49;
        end;

        if u9 then
            key(Frame, "Retry", "Refresh", Color3_fromRGB_ret4, u125, 0, u128, 144, 44, 50, refresh);
            u128 = u128 + 52;
        end;

        local Character = LocalPlayer.Character;
        local u166 = Character and Character:GetAttribute("WorldName");
        local v167 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if typeof(u166) == "string" and u166 ~= "" then
            if v167 then
                v167 = v167:GetAttribute("WorldMenuOpen") ~= true;
            end;
        else
            v167 = false;
        end;

        local function submit() -- Line: 479
            -- upvalues: ask (ref), u166 (copy)
            ask("Submit", (tostring(u166)));
        end;

        local v168 = u122 > 590 and 72 or (u122 > 410 and 94 or 132);
        local v169 = GameConsole.Box("ImageLabel", Frame, "Prizes", Color3_fromRGB_ret3, 0);
        v169.Position = UDim2.fromOffset(0, (math.round(u128)));
        v169.Size = UDim2.fromOffset(math.round(u122), (math.round(v168)));
        trophy(v169, 10, (v168 - 34) / 2, 34);
        local WINNER = WotwRules.WINNER;
        local v170 = string.format("%d Lunarium + %d Growtokens", WINNER.lunarium, WINNER.growtokens) .. ((not WINNER.gems or WINNER.gems <= 0) and "" or " + " .. WINNER.gems .. " gems");
        local FINALIST = WotwRules.FINALIST;
        text(v169, "Rewards", "Winner gets the trophy, " .. v170 .. "\nOther finalists get " .. string.format("%d Lunarium + %d Growtokens", FINALIST.lunarium, FINALIST.growtokens) .. ((not FINALIST.gems or FINALIST.gems <= 0) and "" or " + " .. FINALIST.gems .. " gems"), Color3_fromRGB_ret, u123 and 16 or 13, 52, 7, u122 - 66, v168 - 16, true).TextWrapped = true;
        u128 = u128 + (v168 + 6);

        if v167 or u127.submitted then
            local v171;

            if u127.submitted then
                v171 = "Submitted " .. u127.submitted;
            else
                v171 = u3 == "Submit" and "Submitting..." or "Submit " .. tostring(u166);
            end;

            if u3 or u127.submitted then
                submit = nil;
            end;

            key(Frame, "Submit", v171, Color3_fromRGB_ret, u125, 0, u128, u122, 46, 40, submit);
            u128 = u128 + 52;
        else
            text(Frame, "Note", "To enter, open Events in a public world you own.", Color3_new_ret, u125, 0, u128, u122, 42, true).TextWrapped = true;
            u128 = u128 + 47;
        end;

        local v172 = u122 < 425 and 66 or 46;
        text(Frame, "Note", "One entry per owner each week. Voting unlocks at level 10. You can\'t vote for your own world.", Color3_fromRGB_ret2, u125, 0, u128, u122, v172, true).TextWrapped = true;
        u128 = u128 + (v172 + 5);
        v134();
    end;

    ask("Get", nil);
    draw();
    local u173 = BindableEvent.Event:Connect(draw);

    return function() -- Line: 503
        -- upvalues: u7 (ref), u173 (copy), Frame (copy)
        u7 = false;
        u173:Disconnect();
        Frame:Destroy();
    end;
end;

return u1;