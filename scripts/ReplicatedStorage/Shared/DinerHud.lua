-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local Cooking = require(script_Parent.Cooking);
local DialogMotion = require(script_Parent.DialogMotion);
local DinerConfig = require(script_Parent.DinerConfig);
local DinerTutorial = require(script_Parent.DinerTutorial);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local HudDevice = require(script_Parent.HudDevice);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local StoryNpc = require(script_Parent.StoryNpc);
local StoryQuests = require(script_Parent.StoryQuests);
local TileConfig = require(script_Parent.TileConfig);
local TileMath = require(script_Parent.TileMath);
local WorldNames = require(script_Parent.WorldNames);
local v1 = {};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 214, 110);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 150, 120);
local Color3_fromRGB_ret4 = Color3.fromRGB(120, 230, 140);
local Color3_fromRGB_ret5 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret6 = Color3.fromRGB(18, 66, 88);
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local TweenInfo_new_ret = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out);

local function nameOf(p2: number) -- Line: 69
    -- upvalues: ItemAtlas (copy)
    local v3 = ItemAtlas[p2];

    if v3 then
        return v3.name;
    end;

    return "Item " .. p2;
end;

local function blank(p4: userdata, p5: string, p6: number) -- Line: 74
    local Frame = Instance.new("Frame");
    Frame.Name = p5;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p6;
    Frame.Parent = p4;

    return Frame;
end;

local function text(p7: userdata, p8: string, p9: string, p10: number, p11, p12: number, p13: any, p14: boolean?) -- Line: 84
    -- upvalues: FONT_MEDIUM (copy), FONT_SEMI (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p8;
    TextLabel.BackgroundTransparency = 1;
    local v15;

    if p13 == true then
        v15 = FONT_MEDIUM;
    elseif p13 == "semi" then
        v15 = FONT_SEMI;
    else
        v15 = FONT;
    end;

    TextLabel.FontFace = v15;
    TextLabel.Text = p9;
    TextLabel.TextSize = p10;
    TextLabel.TextColor3 = p11;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = p12;
    TextLabel.Parent = p7;

    if p14 == nil then
        if p13 == true then
            p14 = false;
        else
            p14 = p13 ~= "semi";
        end;
    end;

    if p14 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function icon(p16: userdata, p17: number, p18: number, p19: number) -- Line: 103
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p19;
    Frame.Parent = p16;
    Frame.Size = UDim2.fromOffset(p18, p18);
    local v20 = ItemAtlas[p17];

    if v20 then
        ItemIcon.Draw(Frame, v20, UDim2.fromScale(1, 1), true);
    end;

    for _, descendant in ipairs(Frame:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = p19;
        end;
    end;

    return Frame;
end;

local function button(p21: userdata, p22: string, p23: string, p24, p25: number, p26: number) -- Line: 114
    -- upvalues: GameConsole (copy), InventoryChrome (copy)
    local v27, v28 = GameConsole.PixelButton(p21, p22, p24);
    v27.ZIndex = p26;
    v28.ZIndex = p26 + 1;
    v28.FontFace = InventoryChrome.FONT;
    v28.Text = p23;
    v28.TextSize = p25;

    return v27, v28;
end;

function v1.mount(u29: userdata, u30: userdata) -- Line: 124
    -- upvalues: GameConsole (copy), HudDevice (copy), GuiService (copy), text (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy), icon (copy), Color3_fromRGB_ret (copy), Cooking (copy), Color3_fromRGB_ret5 (copy), ItemAtlas (copy), FONT_SEMI (copy), FONT_MEDIUM (copy), DinerConfig (copy), Color3_fromRGB_ret6 (copy), InventoryChrome (copy), GameAudio (copy), Color3_fromRGB_ret3 (copy), TweenService (copy), TweenInfo_new_ret (copy), DialogMotion (copy), FONT (copy), TileMath (copy), StoryNpc (copy), TileConfig (copy), Color3_fromRGB_ret4 (copy), StoryQuests (copy), WorldNames (copy), ReplicatedStorage (copy), DinerTutorial (copy), RunService (copy), UserInputService (copy)
    local BindableEvent = Instance.new("BindableEvent");
    local u31 = false;
    local u32 = nil;
    local u33 = nil;
    local u34 = nil;
    local Parent = u29.Parent;

    local function isOver() -- Line: 132
        -- upvalues: u33 (ref), u34 (ref)
        local v35;

        if u33 == nil or u34 == nil then
            v35 = false;
        else
            v35 = u33.world == u34;
        end;

        return v35;
    end;

    local function here() -- Line: 136
        -- upvalues: u30 (copy)
        local Character = u30.Character;

        if Character then
            Character = Character:GetAttribute("WorldName");
        end;

        if typeof(Character) == "string" then
            return Character;
        end;

        return nil;
    end;

    local function ask(p36: string, ...) -- Line: 142
        -- upvalues: u32 (ref)
        local v37 = u32;

        if v37 then
            v37:FireServer(p36, ...);
        end;
    end;

    local function now() -- Line: 147
        return workspace:GetServerTimeNow();
    end;

    local u38 = GameConsole.Box("ImageLabel", u29, "DinerRecipesCard", GameConsole.GLASS, GameConsole.GLASS_TRANSPARENCY);
    u38.Visible = false;
    u38.ZIndex = 6;
    local ChatFill = u38:FindFirstChild("ChatFill");
    ChatFill.Name = "Fill";
    ChatFill.ZIndex = 6;
    local Frame = Instance.new("Frame");
    Frame.Name = "Body";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 7;
    Frame.Parent = u38;
    local u39 = {
        x = 8,
        y = 8,
        width = 0,
        height = 0
    };
    local u40 = false;
    local u41 = false;
    local u42 = false;
    local u43 = nil;
    local u44 = "";
    local u45 = {};

    local function publish() -- Line: 168
        -- upvalues: u40 (ref), u39 (copy), u41 (ref), u29 (copy)
        local v46 = u40 and u39.width > 0;

        if not (v46 or u41) then
            return;
        end;

        u41 = v46;

        if not v46 then
            if u29:GetAttribute("HudProfileOwner") == "diner" then
                u29:SetAttribute("HudProfileOwner", nil);
                u29:SetAttribute("HudProfileLeft", nil);
                u29:SetAttribute("HudProfileRight", nil);
                u29:SetAttribute("HudProfileBottom", nil);
            end;

            return;
        end;

        u29:SetAttribute("HudProfileOwner", "diner");
        u29:SetAttribute("HudProfileLeft", u39.x);
        u29:SetAttribute("HudProfileRight", u39.x + u39.width);
        u29:SetAttribute("HudProfileBottom", u39.y + u39.height);
    end;

    local function menu() -- Line: 187
        -- upvalues: u33 (ref)
        return (not u33 or typeof(u33.menu) ~= "table") and {} or u33.menu;
    end;

    local u47 = {
        inset = 10,
        head = 16,
        small = 12,
        row = 50,
        rowIcon = 30,
        chip = 16,
        tray = 40,
        button = 30,
        gap = 4
    };

    local function measure() -- Line: 193
        -- upvalues: u29 (copy), u42 (ref), HudDevice (ref), u47 (copy), GuiService (ref), u39 (copy), u33 (ref), u38 (copy), ChatFill (copy), u43 (ref), Frame (copy), publish (copy)
        local AbsoluteSize = u29.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        u42 = HudDevice.Compact(u29);
        u47.inset = u42 and 7 or 10;
        u47.head = u42 and 13 or 16;
        u47.small = u42 and 10 or 12;
        u47.row = u42 and 34 or 48;
        u47.rowIcon = u42 and 22 or 30;
        u47.chip = u42 and 12 or 16;
        u47.tray = u42 and 30 or 40;
        u47.button = u42 and 26 or 30;
        u47.gap = u42 and 2 or 4;
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v48 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v48);
        local math_max_ret = math.max(0, math_round_ret);
        local math_min_ret = math.min(AbsoluteSize.X * 0.006, 10);
        local math_round_ret2 = math.round(math_min_ret);
        local math_max_ret2 = math.max(6, math_round_ret2);
        local v49;

        if u42 then
            local math_round_ret3 = math.round(AbsoluteSize.X * 0.24);
            v49 = math.clamp(math_round_ret3, 190, 240);
        else
            local math_round_ret3 = math.round(AbsoluteSize.X * 0.2);
            v49 = math.clamp(math_round_ret3, 270, 330);
        end;

        u39.width = v49;
        local v50 = (not u33 or typeof(u33.menu) ~= "table") and {} or u33.menu;
        local math_max_ret3 = math.max(1, #v50);
        u39.height = u47.inset * 2 + (u47.head + 6) + (u47.small + 6) + math_max_ret3 * (u47.row + u47.gap) + u47.tray + 6 + u47.button + 6;
        u39.x = math_max_ret2;

        if math_max_ret <= 0 then
            math_max_ret = math_max_ret2;
        end;

        local math_min_ret2 = math.min(math_max_ret + 2, AbsoluteSize.Y - u39.height - math_max_ret2);
        u39.y = math.max(math_max_ret2, math_min_ret2);
        u38.SliceScale = u42 and 0.7 or 1;
        local v51;

        if u42 then
            v51 = UDim2.fromOffset(5, 6);
        else
            v51 = UDim2.fromOffset(7, 8);
        end;

        ChatFill.Position = v51;
        local v52;

        if u42 then
            v52 = UDim2.new(1, -12, 1, -13);
        else
            v52 = UDim2.new(1, -17, 1, -18);
        end;

        ChatFill.Size = v52;
        u38.Size = UDim2.fromOffset(u39.width, u39.height);

        if not u43 then
            u38.Position = UDim2.fromOffset(u39.x, u39.y);
        end;

        local v53 = u47.inset - (u42 and 2 or 3);
        Frame.Position = UDim2.fromOffset(v53, v53);
        Frame.Size = UDim2.fromOffset(u39.width - v53 * 2 - (u42 and 3 or 4), u39.height - v53 * 2 - (u42 and 3 or 4));
        publish();
    end;

    local u54 = 0;

    local function build() -- Line: 230
        -- upvalues: Frame (copy), u45 (copy), text (ref), u47 (copy), Color3_fromRGB_ret2 (ref), Color3_new_ret (ref), icon (ref), Color3_fromRGB_ret (ref), u33 (ref), Cooking (ref), Color3_fromRGB_ret5 (ref), ItemAtlas (ref), FONT_SEMI (ref), FONT_MEDIUM (ref), DinerConfig (ref), Color3_fromRGB_ret6 (ref), GameConsole (ref), InventoryChrome (ref), u34 (ref), GameAudio (ref), ask (copy), u54 (ref)
        for _, child in ipairs(Frame:GetChildren()) do
            child:Destroy();
        end;

        table.clear(u45);
        local Offset = Frame.Size.X.Offset;
        local v55 = 0;
        local v56 = text(Frame, "Title", "Firefly Diner", u47.head, Color3_fromRGB_ret2, 8);
        v56.Position = UDim2.fromOffset(0, v55);
        v56.Size = UDim2.fromOffset(Offset - 90, u47.head + 4);
        u45.timer = text(Frame, "Timer", "", u47.head, Color3_new_ret, 8, "semi", true);
        u45.timer.TextXAlignment = Enum.TextXAlignment.Right;
        u45.timer.Position = UDim2.fromOffset(Offset - 90, v55);
        u45.timer.Size = UDim2.fromOffset(90, u47.head + 4);
        local v57 = v55 + (u47.head + 6);
        icon(Frame, 112, u47.small + 4, 8).Position = UDim2.fromOffset(0, v57);
        u45.stats = text(Frame, "Stats", "", u47.small, Color3_fromRGB_ret, 8, "semi", true);
        u45.stats.Position = UDim2.fromOffset(u47.small + 8, v57);
        u45.stats.Size = UDim2.fromOffset(Offset - u47.small - 8, u47.small + 4);
        local v58 = v57 + (u47.small + 6);
        u45.chips = {};

        for i, v in ipairs((not u33 or typeof(u33.menu) ~= "table") and {} or u33.menu) do
            local v59 = Cooking.RecipeOf(v);
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Recipe" .. i;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 7;
            Frame2.Parent = Frame;
            Frame2.BackgroundTransparency = 0;
            Frame2.BackgroundColor3 = Color3_fromRGB_ret5;
            Frame2.Position = UDim2.fromOffset(0, v58);
            Frame2.Size = UDim2.fromOffset(Offset, u47.row);
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 5);
            UICorner.Parent = Frame2;
            icon(Frame2, v, u47.rowIcon, 8).Position = UDim2.fromOffset(4, (math.round((u47.row - u47.rowIcon) / 2)));
            local v60 = u47.rowIcon + 8;
            local v61 = ItemAtlas[v];
            local v62;

            if v61 then
                v62 = v61.name;
            else
                v62 = "Item " .. v;
            end;

            local v63 = u47.small + 1;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Name";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI;
            TextLabel.Text = v62;
            TextLabel.TextSize = v63;
            TextLabel.TextColor3 = Color3_new_ret;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 8;
            TextLabel.Parent = Frame2;
            TextLabel.Position = UDim2.fromOffset(v60, 2);
            TextLabel.Size = UDim2.fromOffset(Offset - v60 - 52, u47.small + 4);
            local v64 = not v59 and "" or string.format("%ds", (math.ceil(v59.punch / 3)));
            local small = u47.small;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Time";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = v64;
            TextLabel2.TextSize = small;
            TextLabel2.TextColor3 = Color3_fromRGB_ret2;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 8;
            TextLabel2.Parent = Frame2;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel2.Position = UDim2.fromOffset(Offset - 50, 2);
            TextLabel2.Size = UDim2.fromOffset(46, u47.small + 4);
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Chips";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.ZIndex = 8;
            Frame3.Parent = Frame2;
            Frame3.Position = UDim2.fromOffset(v60, u47.small + 6);
            Frame3.Size = UDim2.fromOffset(Offset - v60 - 4, u47.chip + 2);
            Frame3.ClipsDescendants = true;
            local UIListLayout = Instance.new("UIListLayout");
            UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
            UIListLayout.Padding = UDim.new(0, 3);
            UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
            UIListLayout.Parent = Frame3;

            if v59 then
                local v65 = {};
                local v66 = {};

                for _, v2 in ipairs(v59.steps) do
                    if not v65[v2.id] then
                        v65[v2.id] = true;
                        table.insert(v66, v2.id);
                    end;
                end;

                for _, v2 in ipairs({ Cooking.SUGAR, Cooking.SALT, Cooking.PEPPER }) do
                    local v67;

                    if v2 == Cooking.SUGAR then
                        v67 = v59.sugar;
                    elseif v2 == Cooking.SALT then
                        v67 = v59.salt;
                    else
                        v67 = v59.pepper;
                    end;

                    if v67 > 0 then
                        table.insert(v66, v2);
                    end;
                end;

                for i2, v2 in ipairs(v66) do
                    local Frame4 = Instance.new("Frame");
                    Frame4.Name = "Chip" .. v2;
                    Frame4.BackgroundTransparency = 1;
                    Frame4.BorderSizePixel = 0;
                    Frame4.ZIndex = 8;
                    Frame4.Parent = Frame3;
                    Frame4.LayoutOrder = i2;
                    Frame4.AutomaticSize = Enum.AutomaticSize.X;
                    Frame4.Size = UDim2.fromOffset(0, u47.chip + 2);
                    local UIListLayout2 = Instance.new("UIListLayout");
                    UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
                    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
                    UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
                    UIListLayout2.Padding = UDim.new(0, 1);
                    UIListLayout2.Parent = Frame4;
                    icon(Frame4, v2, u47.chip, 8).LayoutOrder = 1;
                    local v68 = u47.small - 1;
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Count";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT_MEDIUM;
                    TextLabel3.Text = "";
                    TextLabel3.TextSize = v68;
                    TextLabel3.TextColor3 = Color3_new_ret;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel3.ZIndex = 8;
                    TextLabel3.Parent = Frame4;
                    TextLabel3.LayoutOrder = 2;
                    TextLabel3.AutomaticSize = Enum.AutomaticSize.X;
                    TextLabel3.Size = UDim2.fromOffset(0, u47.chip + 2);
                    table.insert(u45.chips, {
                        id = v2,
                        label = TextLabel3
                    });
                end;
            end;

            v58 = v58 + (u47.row + u47.gap);
        end;

        local v69 = text(Frame, "TrayLabel", "Tray", u47.small, Color3_fromRGB_ret, 8, "semi", true);
        v69.Position = UDim2.fromOffset(0, v58);
        v69.Size = UDim2.fromOffset(40, u47.tray);
        u45.tray = {};
        local math_floor_ret = math.floor((Offset - 44 - 4) / DinerConfig.TRAY);

        for i = 1, DinerConfig.TRAY do
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Tray" .. i;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 7;
            Frame2.Parent = Frame;
            Frame2.BackgroundTransparency = 0;
            Frame2.BackgroundColor3 = Color3_fromRGB_ret6;
            Frame2.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + 4) + 44, v58);
            Frame2.Size = UDim2.fromOffset(math_floor_ret, u47.tray);
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 5);
            UICorner.Parent = Frame2;
            u45.tray[i] = {
                key = "",
                cell = Frame2
            };
            local _ = i;
        end;

        local v70 = v58 + (u47.tray + 6);
        local Color3_fromRGB_ret7 = Color3.fromRGB(255, 150, 130);
        local v71 = u47.small + 1;
        local v72, u73 = GameConsole.PixelButton(Frame, "Leave", Color3_fromRGB_ret7);
        v72.ZIndex = 8;
        u73.ZIndex = 9;
        u73.FontFace = InventoryChrome.FONT;
        u73.Text = "Leave";
        u73.TextSize = v71;
        v72.Position = UDim2.fromOffset(0, v70);
        v72.Size = UDim2.fromOffset(Offset, u47.button);
        u45.leave = u73;
        v72.Activated:Connect(function() -- Line: 342
            -- upvalues: u33 (ref), u34 (ref), GameAudio (ref), ask (ref), u54 (ref), u73 (copy)
            if u33 ~= nil then
                local v74;

                if u33 == nil or u34 == nil then
                    v74 = false;
                else
                    v74 = u33.world == u34;
                end;

                if not v74 then
                    if u33.training == true then
                        GameAudio.Play("DialogConfirm");
                        ask("Leave");

                        return;
                    end;

                    if os.clock() - u54 < 3 then
                        GameAudio.Play("DialogConfirm");
                        ask("Leave");

                        return;
                    end;

                    u54 = os.clock();
                    GameAudio.Play("InventorySelect");
                    u73.Text = "Leave and forfeit?";
                    task.delay(3, function() -- Line: 360
                        -- upvalues: u73 (ref), u54 (ref)
                        if u73.Parent and os.clock() - u54 >= 3 then
                            u73.Text = "Leave";
                        end;
                    end);

                    return;
                end;
            end;

            GameAudio.Play("DialogConfirm");
            ask("Exit");
        end);
    end;

    local function paintTray() -- Line: 367
        -- upvalues: u33 (ref), u45 (copy), u47 (copy), icon (ref), Color3_fromRGB_ret2 (ref), FONT_SEMI (ref), Color3_new_ret (ref), GameAudio (ref), ask (copy), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref)
        local v75 = (not u33 or typeof(u33.tray) ~= "table") and {} or u33.tray;

        for i, v in ipairs(u45.tray or {}) do
            local v76 = v75[i];
            local v77 = not v76 and "" or v76.result .. ":" .. v76.quality;

            if v77 ~= v.key then
                v.key = v77;
                local v78 = v;
                local u79 = i;

                for _, child in ipairs(v.cell:GetChildren()) do
                    if not child:IsA("UICorner") then
                        child:Destroy();
                    end;
                end;

                if v76 then
                    local v80 = u47.tray - 8;
                    icon(v78.cell, v76.result, v80, 8).Position = UDim2.fromOffset(4, 4);
                    local cell = v78.cell;
                    local v81 = string.rep("★", v76.stars) .. " " .. v76.quality .. "%";
                    local small = u47.small;
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "Stars";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.FontFace = FONT_SEMI;
                    TextLabel.Text = v81;
                    TextLabel.TextSize = small;
                    TextLabel.TextColor3 = Color3_fromRGB_ret2;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel.ZIndex = 8;
                    TextLabel.Parent = cell;
                    TextLabel.Position = UDim2.fromOffset(v80 + 8, 0);
                    TextLabel.Size = UDim2.new(1, -(v80 + 8) - 22, 1, 0);
                    local TextButton = Instance.new("TextButton");
                    TextButton.Name = "Bin";
                    TextButton.Text = "×";
                    TextButton.FontFace = FONT_SEMI;
                    TextButton.TextSize = u47.small + 4;
                    TextButton.TextColor3 = Color3_new_ret;
                    TextButton.TextStrokeTransparency = 1;
                    TextButton.AutoButtonColor = true;
                    TextButton.BackgroundColor3 = Color3.fromRGB(150, 50, 40);
                    TextButton.BorderSizePixel = 0;
                    TextButton.AnchorPoint = Vector2.new(1, 0.5);
                    TextButton.Position = UDim2.new(1, -3, 0.5, 0);
                    TextButton.Size = UDim2.fromOffset(20, 20);
                    TextButton.ZIndex = 9;
                    local UICorner = Instance.new("UICorner");
                    UICorner.CornerRadius = UDim.new(0, 5);
                    UICorner.Parent = TextButton;
                    TextButton.Parent = v78.cell;
                    TextButton.Activated:Connect(function() -- Line: 403
                        -- upvalues: GameAudio (ref), ask (ref), u79 (copy)
                        GameAudio.Play("Trash");
                        ask("Trash", u79);
                    end);
                else
                    local cell = v78.cell;
                    local small = u47.small;
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "Empty";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.FontFace = FONT_MEDIUM;
                    TextLabel.Text = "Empty";
                    TextLabel.TextSize = small;
                    TextLabel.TextColor3 = Color3_fromRGB_ret;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel.ZIndex = 8;
                    TextLabel.Parent = cell;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel.Size = UDim2.fromScale(1, 1);
                end;
            end;
        end;
    end;

    local function paint() -- Line: 415
        -- upvalues: u40 (ref), u33 (ref), u45 (copy), u34 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref), Color3_new_ret (ref), Color3_fromRGB_ret (ref), DinerConfig (ref)
        if not u40 then
            return;
        end;

        local v82 = u33;
        local ServerTimeNow = workspace:GetServerTimeNow();

        if u45.timer then
            local v83, v84, v85, v86, v87, v88;

            if v82 and v82.training == true then
                local v89;

                if u33 == nil or u34 == nil then
                    v89 = false;
                else
                    v89 = u33.world == u34;
                end;

                if v89 then
                    if v82 and typeof(v82.ends) == "number" then
                        if u33 == nil or u34 == nil then
                            v83 = false;
                        else
                            v83 = u33.world == u34;
                        end;

                        if v83 then
                            v84 = u45.timer;

                            if u33 == nil or u34 == nil then
                                v85 = false;
                            else
                                v85 = u33.world == u34;
                            end;

                            v84.Text = v85 and "Over" or "...";
                            u45.timer.TextColor3 = Color3_fromRGB_ret;
                        else
                            v86 = math.max(0, v82.ends - ServerTimeNow);
                            u45.timer.Text = string.format("%d:%02d", math.floor(v86) // 60, math.floor(v86) % 60);
                            v87 = u45.timer;

                            if v86 < 30 then
                                v88 = Color3_fromRGB_ret3;
                            else
                                v88 = Color3_new_ret;
                            end;

                            v87.TextColor3 = v88;
                        end;
                    else
                        v84 = u45.timer;

                        if u33 == nil or u34 == nil then
                            v85 = false;
                        else
                            v85 = u33.world == u34;
                        end;

                        v84.Text = v85 and "Over" or "...";
                        u45.timer.TextColor3 = Color3_fromRGB_ret;
                    end;
                else
                    u45.timer.Text = "Training";
                    u45.timer.TextColor3 = Color3_fromRGB_ret2;
                end;
            elseif v82 and typeof(v82.ends) == "number" then
                if u33 == nil or u34 == nil then
                    v83 = false;
                else
                    v83 = u33.world == u34;
                end;

                if v83 then
                    v84 = u45.timer;

                    if u33 == nil or u34 == nil then
                        v85 = false;
                    else
                        v85 = u33.world == u34;
                    end;

                    v84.Text = v85 and "Over" or "...";
                    u45.timer.TextColor3 = Color3_fromRGB_ret;
                else
                    v86 = math.max(0, v82.ends - ServerTimeNow);
                    u45.timer.Text = string.format("%d:%02d", math.floor(v86) // 60, math.floor(v86) % 60);
                    v87 = u45.timer;

                    if v86 < 30 then
                        v88 = Color3_fromRGB_ret3;
                    else
                        v88 = Color3_new_ret;
                    end;

                    v87.TextColor3 = v88;
                end;
            else
                v84 = u45.timer;

                if u33 == nil or u34 == nil then
                    v85 = false;
                else
                    v85 = u33.world == u34;
                end;

                v84.Text = v85 and "Over" or "...";
                u45.timer.TextColor3 = Color3_fromRGB_ret;
            end;
        end;

        if u45.stats and v82 then
            local v90;

            if typeof(v82.restockUntil) == "number" then
                v90 = ServerTimeNow < v82.restockUntil;
            else
                v90 = false;
            end;

            local stats = u45.stats;
            local v91;

            if v82.training == true then
                v91 = string.format("served %d/%d%s", v82.served or 0, v82.goal or 2, not v90 and "" or string.format(" · restocking %ds", (math.ceil(v82.restockUntil - ServerTimeNow))));
            else
                v91 = string.format("%d points · served %d%s", v82.points or 0, v82.served or 0, not v90 and "" or string.format(" · restocking %ds", (math.ceil(v82.restockUntil - ServerTimeNow))));
            end;

            stats.Text = v91;
        end;

        local v92;

        if v82 then
            v92 = v82.pantry;
        else
            v92 = nil;
        end;

        local v93 = DinerConfig.DecodePantry(v92);
        local v94;

        if v82 == nil or typeof(v82.restockUntil) ~= "number" then
            v94 = false;
        else
            v94 = ServerTimeNow < v82.restockUntil;
        end;

        for _, v in ipairs(u45.chips or {}) do
            local v95 = v93[v.id] or 0;
            v.label.Text = v94 and "…" or tostring(v95);
            local v96;

            if v94 then
                v96 = Color3_fromRGB_ret;
            elseif v95 <= 1 then
                v96 = Color3_fromRGB_ret3;
            else
                v96 = Color3_new_ret;
            end;

            v.label.TextColor3 = v96;
        end;

        if u45.leave then
            local v97;

            if u33 == nil or u34 == nil then
                v97 = false;
            else
                v97 = u33.world == u34;
            end;

            if v97 then
                u45.leave.Text = "Leave the diner";
            end;
        end;
    end;

    local function syncVisible() -- Line: 449
        -- upvalues: u38 (copy), u40 (ref), u29 (copy)
        local v98 = u40;

        if v98 then
            if u29:GetAttribute("StoreOpen") == true then
                v98 = false;
            else
                v98 = u29:GetAttribute("HudHidden") ~= true;
            end;
        end;

        u38.Visible = v98;
    end;

    local function render() -- Line: 453
        -- upvalues: u40 (ref), measure (copy), u33 (ref), u42 (ref), u39 (copy), u44 (ref), build (copy), paintTray (copy), paint (copy)
        if not u40 then
            return;
        end;

        measure();
        local v99 = table.concat((not u33 or typeof(u33.menu) ~= "table") and {} or u33.menu, ",") .. ":" .. tostring(u42) .. ":" .. u39.width .. ":" .. u39.height;

        if v99 ~= u44 then
            u44 = v99;
            build();
        end;

        paintTray();
        paint();
    end;

    local function slideIn() -- Line: 465
        -- upvalues: u43 (ref), u39 (copy), GuiService (ref), u38 (copy), TweenService (ref), TweenInfo_new_ret (ref)
        if u43 then
            u43:Cancel();
            u43 = nil;
        end;

        local UDim2_fromOffset_ret = UDim2.fromOffset(u39.x, u39.y);

        if GuiService.ReducedMotionEnabled then
            u38.Position = UDim2_fromOffset_ret;

            return;
        end;

        u38.Position = UDim2.fromOffset(-u39.width - 8, u39.y);
        local u100 = TweenService:Create(u38, TweenInfo_new_ret, {
            Position = UDim2_fromOffset_ret
        });
        u43 = u100;
        u100.Completed:Once(function() -- Line: 478
            -- upvalues: u43 (ref), u100 (copy)
            if u43 == u100 then
                u43 = nil;
            end;
        end);
        u100:Play();
    end;

    local function setShown(p101: boolean) -- Line: 484
        -- upvalues: u40 (ref), render (copy), u44 (ref), u38 (copy), u29 (copy), slideIn (copy), publish (copy)
        if p101 == u40 then
            if p101 then
                render();
            end;

            return;
        end;

        u40 = p101;
        u44 = "";
        local v102 = u40;

        if v102 then
            if u29:GetAttribute("StoreOpen") == true then
                v102 = false;
            else
                v102 = u29:GetAttribute("HudHidden") ~= true;
            end;
        end;

        u38.Visible = v102;

        if p101 then
            render();

            if u38.Visible then
                slideIn();
            end;
        end;

        publish();
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "DinerPopups";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 12;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = Parent;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Countdown";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT_EXTRA;
    TextLabel.TextSize = 80;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.Position = UDim2.fromScale(0.5, 0.42);
    TextLabel.Size = UDim2.fromOffset(300, 100);
    TextLabel.Visible = false;
    TextLabel.Parent = ScreenGui;
    InventoryChrome.Shadow(TextLabel);
    local u103 = GameConsole.Box("ImageLabel", ScreenGui, "Pop", Color3.fromRGB(30, 106, 138), 0.08);
    u103.AnchorPoint = Vector2.new(0.5, 0);
    u103.Position = UDim2.new(0.5, 0, 0, 52);
    u103.Size = UDim2.fromOffset(420, 46);
    u103.Visible = false;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Text";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_MEDIUM;
    TextLabel2.Text = "";
    TextLabel2.TextSize = 15;
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 3;
    TextLabel2.Parent = u103;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextTruncate = Enum.TextTruncate.None;
    TextLabel2.Position = UDim2.fromOffset(12, 6);
    TextLabel2.Size = UDim2.new(1, -24, 1, -12);
    local u104 = 0;

    local function popup(p105: string) -- Line: 534
        -- upvalues: TextLabel2 (copy), u29 (copy), u103 (copy), u104 (ref)
        TextLabel2.Text = p105;
        local math_round_ret = math.round(u29.AbsoluteSize.X * 0.6);
        local math_clamp_ret = math.clamp(math_round_ret, 260, 460);
        u103.Size = UDim2.fromOffset(math_clamp_ret, 46);
        u103.Visible = true;
        u104 = os.clock() + 3;
    end;

    local u106 = GameConsole.Box("ImageLabel", ScreenGui, "ServeCard", Color3.fromRGB(30, 106, 138), 0.04);
    u106.AnchorPoint = Vector2.new(0.5, 1);
    u106.Position = UDim2.new(0.5, 0, 1, -150);
    u106.Size = UDim2.fromOffset(320, 120);
    u106.Visible = false;
    u106.ZIndex = 20;

    for _, child in ipairs(u106:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 20;
        end;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Body";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 21;
    Frame2.Parent = u106;
    Frame2.Position = UDim2.fromOffset(12, 10);
    Frame2.Size = UDim2.new(1, -24, 1, -20);
    local u107 = nil;

    local function closeServe() -- Line: 559
        -- upvalues: u107 (ref), u106 (copy), DialogMotion (ref)
        if not u107 then
            return;
        end;

        u107 = nil;
        u106.Interactable = false;
        DialogMotion.Close(u106);
    end;

    local function openServe(u108: table) -- Line: 566
        -- upvalues: u107 (ref), DialogMotion (ref), u106 (copy), Frame2 (copy), u29 (copy), icon (ref), ItemAtlas (ref), Color3_new_ret (ref), FONT (ref), u33 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref), FONT_MEDIUM (ref), GameConsole (ref), InventoryChrome (ref), GameAudio (ref), ask (copy), GuiService (ref)
        local v109 = u107 ~= u108.id;

        if v109 and u107 then
            DialogMotion.Stop(u106);
        end;

        for _, child in ipairs(Frame2:GetChildren()) do
            child:Destroy();
        end;

        u107 = u108.id;
        local math_round_ret = math.round(u29.AbsoluteSize.X * 0.4);
        local math_clamp_ret = math.clamp(math_round_ret, 260, 340);
        local UDim2_fromOffset_ret = UDim2.fromOffset(math_clamp_ret, 124);

        if not DialogMotion.IsAnimating(u106) then
            u106.Size = UDim2_fromOffset_ret;
        end;

        icon(Frame2, u108.order, 40, 22).Position = UDim2.fromOffset(0, 0);
        local order = u108.order;
        local v110 = ItemAtlas[order];
        local v111;

        if v110 then
            v111 = v110.name;
        else
            v111 = "Item " .. order;
        end;

        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Wants";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT;
        TextLabel3.Text = "Wants " .. v111;
        TextLabel3.TextSize = 15;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.ZIndex = 22;
        TextLabel3.Parent = Frame2;
        TextLabel3.Position = UDim2.fromOffset(48, 0);
        TextLabel3.Size = UDim2.new(1, -48, 0, 20);
        local u112 = nil;

        for _, v in ipairs((not u33 or typeof(u33.tray) ~= "table") and {} or u33.tray) do
            if v.recipe == u108.order and (not u112 or v.quality > u112.quality) then
                u112 = v;
            end;
        end;

        local v113 = not u112 and "Not on your tray. Cook and plate one first." or string.format("On your tray: %s %d%%", string.rep("★", u112.stars), u112.quality);
        local v114;

        if u112 then
            v114 = Color3_fromRGB_ret2;
        else
            v114 = Color3_fromRGB_ret3;
        end;

        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Note";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_MEDIUM;
        TextLabel4.Text = v113;
        TextLabel4.TextSize = 13;
        TextLabel4.TextColor3 = v114;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 22;
        TextLabel4.Parent = Frame2;
        TextLabel4.Position = UDim2.fromOffset(48, 22);
        TextLabel4.Size = UDim2.new(1, -48, 0, 18);
        local v115, v116 = GameConsole.PixelButton(Frame2, "Serve", GameConsole.ACCENT);
        v115.ZIndex = 22;
        v116.ZIndex = 23;
        v116.FontFace = InventoryChrome.FONT;
        v116.Text = "Serve";
        v116.TextSize = 15;
        v115.Position = UDim2.new(0, 0, 1, -34);
        v115.Size = UDim2.new(0.62, -4, 0, 34);

        if not u112 then
            v115.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            v116.TextColor3 = Color3_new_ret;
        end;

        v115.Activated:Connect(function() -- Line: 594
            -- upvalues: u107 (ref), u108 (copy), u112 (ref), GameAudio (ref), ask (ref), u106 (ref), DialogMotion (ref)
            if u107 ~= u108.id then
                return;
            end;

            if not u112 then
                GameAudio.Play("PunchLocked");

                return;
            end;

            GameAudio.Play("DialogConfirm");
            ask("Serve", u108.id);

            if not u107 then
                return;
            end;

            u107 = nil;
            u106.Interactable = false;
            DialogMotion.Close(u106);
        end);
        local Color3_fromRGB_ret7 = Color3.fromRGB(200, 220, 230);
        local v117, v118 = GameConsole.PixelButton(Frame2, "Close", Color3_fromRGB_ret7);
        v117.ZIndex = 22;
        v118.ZIndex = 23;
        v118.FontFace = InventoryChrome.FONT;
        v118.Text = "Close";
        v118.TextSize = 14;
        v117.Position = UDim2.new(0.62, 4, 1, -34);
        v117.Size = UDim2.new(0.38, -4, 0, 34);
        v117.Activated:Connect(function() -- Line: 607
            -- upvalues: GameAudio (ref), u107 (ref), u106 (ref), DialogMotion (ref)
            GameAudio.Play("DialogClose");

            if not u107 then
                return;
            end;

            u107 = nil;
            u106.Interactable = false;
            DialogMotion.Close(u106);
        end);
        u106.Interactable = true;

        if v109 then
            DialogMotion.Open(u106, {
                onDone = function() -- Line: 613, Name: onDone
                    -- upvalues: u106 (ref), UDim2_fromOffset_ret (copy)
                    u106.Size = UDim2_fromOffset_ret;
                end
            });
            GameAudio.Play("DialogOpen");
        end;

        if GuiService:IsTenFootInterface() then
            GuiService.SelectedObject = v115;
        end;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "DinerCustomers";
    Folder.Parent = workspace;
    local u119 = {};

    local function worldAt(p120: number) -- Line: 629
        -- upvalues: DinerConfig (ref), TileMath (ref)
        local v121, v122 = DinerConfig.Spot(0);

        return TileMath.GridToWorld(v121 + p120, v122);
    end;

    local function drop(p123: number) -- Line: 634
        -- upvalues: u119 (copy)
        local v124 = u119[p123];

        if not v124 then
            return;
        end;

        u119[p123] = nil;
        v124.figure:Destroy();
        v124.bubble:Destroy();
        v124.speech:Destroy();
    end;

    local function dropAll() -- Line: 643
        -- upvalues: u119 (copy), u107 (ref), u106 (copy), DialogMotion (ref)
        for i in pairs(u119) do
            local v125 = u119[i];

            if v125 then
                u119[i] = nil;
                v125.figure:Destroy();
                v125.bubble:Destroy();
                v125.speech:Destroy();
            end;
        end;

        if not u107 then
            return;
        end;

        u107 = nil;
        u106.Interactable = false;
        DialogMotion.Close(u106);
    end;

    local function figureFor(p126: table) -- Line: 648
        -- upvalues: u119 (copy), DinerConfig (ref), StoryNpc (ref), Folder (copy), TileMath (ref), TileConfig (ref), Parent (copy), Color3_new_ret (ref), icon (ref), Color3_fromRGB_ret4 (ref), FONT_SEMI (ref), text (ref)
        local v127 = u119[p126.id];

        if v127 then
            v127.data = p126;

            return v127;
        end;

        local v128, v129 = DinerConfig.Outfit(p126.seed);
        local DOOR_COL = DinerConfig.DOOR_COL;
        local Spawn = StoryNpc.Spawn;
        local v130, v131 = DinerConfig.Spot(0);
        local v132 = Spawn(Folder, v128, TileMath.GridToWorld(v130 + DOOR_COL, v131), 1, v129);
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "DinerOrder";
        BillboardGui.AlwaysOnTop = false;
        BillboardGui.LightInfluence = 0;
        BillboardGui.ResetOnSpawn = false;
        BillboardGui.Size = UDim2.fromOffset(58, 58);
        BillboardGui.SizeOffset = Vector2.new(0, 0.5);
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, TileConfig.TILE_SIZE_Y * 1.15, 0.3);
        BillboardGui.Adornee = v132.anchor;
        BillboardGui.Enabled = false;
        BillboardGui.Parent = Parent;
        local Frame3 = Instance.new("Frame");
        Frame3.BackgroundColor3 = Color3_new_ret;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2.new(1, 0, 1, -4);
        Frame3.Parent = BillboardGui;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 10);
        UICorner.Parent = Frame3;
        icon(Frame3, p126.order, 34, 2).Position = UDim2.new(0.5, -17, 0, 4);
        local Frame4 = Instance.new("Frame");
        Frame4.BackgroundColor3 = Color3.fromRGB(60, 60, 70);
        Frame4.BorderSizePixel = 0;
        Frame4.Position = UDim2.new(0, 6, 1, -12);
        Frame4.Size = UDim2.new(1, -12, 0, 7);
        Frame4.ZIndex = 2;
        Frame4.Parent = Frame3;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 3);
        UICorner2.Parent = Frame4;
        local Frame5 = Instance.new("Frame");
        Frame5.BackgroundColor3 = Color3_fromRGB_ret4;
        Frame5.BorderSizePixel = 0;
        Frame5.Size = UDim2.fromScale(1, 1);
        Frame5.ZIndex = 3;
        Frame5.Parent = Frame4;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, 3);
        UICorner3.Parent = Frame5;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Ready";
        TextLabel3.BackgroundColor3 = Color3.fromRGB(70, 170, 90);
        TextLabel3.BorderSizePixel = 0;
        TextLabel3.Text = "✓";
        TextLabel3.FontFace = FONT_SEMI;
        TextLabel3.TextSize = 13;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel3.Position = UDim2.new(1, -4, 0, 4);
        TextLabel3.Size = UDim2.fromOffset(18, 18);
        TextLabel3.ZIndex = 4;
        TextLabel3.Visible = false;
        TextLabel3.Parent = Frame3;
        local UICorner4 = Instance.new("UICorner");
        UICorner4.CornerRadius = UDim.new(1, 0);
        UICorner4.Parent = TextLabel3;
        local BillboardGui2 = Instance.new("BillboardGui");
        BillboardGui2.Name = "DinerSpeech";
        BillboardGui2.AlwaysOnTop = false;
        BillboardGui2.LightInfluence = 0;
        BillboardGui2.ResetOnSpawn = false;
        BillboardGui2.Size = UDim2.fromOffset(240, 24);
        BillboardGui2.StudsOffsetWorldSpace = Vector3.new(0, TileConfig.TILE_SIZE_Y * 2.25, 0.3);
        BillboardGui2.Adornee = v132.anchor;
        BillboardGui2.Enabled = false;
        BillboardGui2.Parent = Parent;
        local v133 = text(BillboardGui2, "Text", "", 14, Color3_new_ret, 1, "semi", true);
        v133.TextXAlignment = Enum.TextXAlignment.Center;
        v133.Size = UDim2.fromScale(1, 1);
        local v134 = {
            speechUntil = 0,
            alpha = 0,
            data = p126,
            figure = v132,
            col = DOOR_COL,
            bubble = BillboardGui,
            fill = Frame5,
            tick = TextLabel3,
            speech = BillboardGui2,
            speechText = v133
        };
        u119[p126.id] = v134;

        return v134;
    end;

    local function targetCol(p135: table, p136: number) -- Line: 736
        -- upvalues: DinerConfig (ref)
        if p135.state == "line" then
            return DinerConfig.LINE_COLS[math.min(p136, #DinerConfig.LINE_COLS)];
        end;

        if p135.state == "walk" or p135.state == "wait" then
            return DinerConfig.COUNTER_COLS[p135.slot or 1];
        end;

        return DinerConfig.DOOR_COL;
    end;

    local function hasDish(p137: number) -- Line: 744
        -- upvalues: u33 (ref)
        for _, v in ipairs((not u33 or typeof(u33.tray) ~= "table") and {} or u33.tray) do
            if v.recipe == p137 then
                return true;
            end;
        end;

        return false;
    end;

    local os_clock_ret = os.clock();

    local function stepFigures() -- Line: 752
        -- upvalues: os_clock_ret (ref), u119 (copy), DinerConfig (ref), StoryNpc (ref), TileMath (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref), hasDish (copy), u107 (ref), u106 (copy), DialogMotion (ref)
        local os_clock_ret2 = os.clock();
        local math_min_ret = math.min(0.1, os_clock_ret2 - os_clock_ret);
        os_clock_ret = os_clock_ret2;

        if next(u119) == nil then
            return;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();
        local v138 = {};

        for _, v in pairs(u119) do
            if v.data.state == "line" then
                table.insert(v138, v);
            end;
        end;

        table.sort(v138, function(p139, p140) -- Line: 763
            return p139.data.id < p140.data.id;
        end);
        local v141 = {};

        for i, v in ipairs(v138) do
            v141[v] = i;
        end;

        for i, v in pairs(u119) do
            local data = v.data;
            local v142 = v141[v] or 1;
            local v143;

            if data.state == "line" then
                v143 = DinerConfig.LINE_COLS[math.min(v142, #DinerConfig.LINE_COLS)];
            elseif data.state == "walk" or data.state == "wait" then
                v143 = DinerConfig.COUNTER_COLS[data.slot or 1];
            else
                v143 = DinerConfig.DOOR_COL;
            end;

            local v144 = DinerConfig.WALK_SPEED * math_min_ret;
            local col = v.col;

            if math.abs(v143 - v.col) <= v144 then
                v.col = v143;
            else
                if v.col >= v143 then
                    v144 = -v144;
                end;

                v.col = v.col + v144;
            end;

            local v145 = data.state == "served" and true or data.state == "left";
            local v146;

            if v.col == col then
                v146 = data.state == "wait" and 1 or -1;
            else
                v146 = col < v.col and 1 or -1;
            end;

            local Step = StoryNpc.Step;
            local figure = v.figure;
            local col2 = v.col;
            local v147, v148 = DinerConfig.Spot(0);
            Step(figure, TileMath.GridToWorld(v147 + col2, v148), v146);
            local v149;

            if data.state == "wait" then
                v149 = math.abs(v.col - v143) < 0.05;
            else
                v149 = false;
            end;

            v.bubble.Enabled = v149;

            if v149 then
                local math_clamp_ret = math.clamp(1 - (ServerTimeNow - data.arrive) / data.patience, 0, 1);
                v.fill.Size = UDim2.fromScale(math_clamp_ret, 1);
                local v150;

                if math_clamp_ret > 0.5 then
                    v150 = Color3_fromRGB_ret4;
                elseif math_clamp_ret > 0.25 then
                    v150 = Color3_fromRGB_ret2;
                else
                    v150 = Color3_fromRGB_ret3;
                end;

                v.fill.BackgroundColor3 = v150;
                v.tick.Visible = hasDish(data.order);
            end;

            v.speech.Enabled = os_clock_ret2 < v.speechUntil;
            local v151 = v145 and math.abs(v.col - DinerConfig.DOOR_COL) < 0.05 and u119[i];

            if v151 then
                u119[i] = nil;
                v151.figure:Destroy();
                v151.bubble:Destroy();
                v151.speech:Destroy();
            end;

            if u107 == i and data.state ~= "wait" then
                if u107 then
                    u107 = nil;
                    u106.Interactable = false;
                    DialogMotion.Close(u106);
                end;
            end;
        end;
    end;

    local u152 = StoryQuests.Npc("pip");
    local u153 = nil;
    local u154 = nil;

    local function showPip(p155: boolean) -- Line: 793
        -- upvalues: u152 (copy), u153 (ref), u154 (ref), StoryNpc (ref), Folder (copy), DinerConfig (ref), TileMath (ref), TileConfig (ref), Parent (copy), text (ref)
        if not (p155 and u152) then
            if u153 then
                u153:Destroy();
            end;

            if u154 then
                u154:Destroy();
            end;

            u153 = nil;
            u154 = nil;

            return;
        end;

        if u153 then
            return;
        end;

        local Spawn = StoryNpc.Spawn;
        local outfit = u152.outfit;
        local PIP_COL = DinerConfig.PIP_COL;
        local v156, v157 = DinerConfig.Spot(0);
        local v158 = Spawn(Folder, outfit, TileMath.GridToWorld(v156 + PIP_COL, v157), -1, u152.skin);
        u153 = v158;
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "DinerPip";
        BillboardGui.AlwaysOnTop = false;
        BillboardGui.LightInfluence = 0;
        BillboardGui.ResetOnSpawn = false;
        BillboardGui.Size = UDim2.fromOffset(120, 20);
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, TileConfig.TILE_SIZE_Y * 0.95, 0.3);
        BillboardGui.Adornee = v158.anchor;
        BillboardGui.Parent = Parent;
        local v159 = text(BillboardGui, "Name", u152.name, 15, u152.color, 1, "semi", true);
        v159.TextXAlignment = Enum.TextXAlignment.Center;
        v159.Size = UDim2.fromScale(1, 1);
        u154 = BillboardGui;
    end;

    local function syncFigures() -- Line: 818
        -- upvalues: u33 (ref), figureFor (copy), u119 (copy)
        local v160 = {};

        if u33 and typeof(u33.customers) == "table" then
            for _, v in ipairs(u33.customers) do
                v160[v.id] = true;
                figureFor(v);
            end;
        end;

        for i, v in pairs(u119) do
            if not (v160[i] or (v.data.state == "served" or v.data.state == "left")) then
                v.data = table.clone(v.data);
                v.data.state = "left";
            end;
        end;
    end;

    local function setActive(p161: boolean) -- Line: 838
        -- upvalues: u31 (ref), u29 (copy), GameAudio (ref), showPip (copy), ScreenGui (copy), u33 (ref), u34 (ref), u119 (copy), u107 (ref), u106 (copy), DialogMotion (ref), u103 (copy), TextLabel (copy), ask (copy), BindableEvent (copy)
        if p161 == u31 then
            return;
        end;

        u31 = p161;
        u29:SetAttribute("DinerMode", p161 and true or nil);
        GameAudio.SetDinerMusic(p161);
        showPip(p161);
        ScreenGui.Enabled = p161;

        if p161 then
            ask("Sync");
        else
            u33 = nil;
            u34 = nil;

            for i in pairs(u119) do
                local v162 = u119[i];

                if v162 then
                    u119[i] = nil;
                    v162.figure:Destroy();
                    v162.bubble:Destroy();
                    v162.speech:Destroy();
                end;
            end;

            if u107 then
                u107 = nil;
                u106.Interactable = false;
                DialogMotion.Close(u106);
            end;

            u103.Visible = false;
            TextLabel.Visible = false;
        end;

        BindableEvent:Fire();
    end;

    local function inDiner() -- Line: 857
        -- upvalues: u30 (copy), WorldNames (ref)
        local Character = u30.Character;

        if Character then
            Character = Character:GetAttribute("WorldName");
        end;

        local IsDinerWorld = WorldNames.IsDinerWorld;

        if typeof(Character) ~= "string" then
            Character = nil;
        end;

        return IsDinerWorld(Character);
    end;

    local u163 = 0;

    local function watchWorld() -- Line: 864
        -- upvalues: u163 (ref), u30 (copy), WorldNames (ref), u33 (ref), u119 (copy), u107 (ref), u106 (copy), DialogMotion (ref), u44 (ref), u31 (ref), u29 (copy), GameAudio (ref), showPip (copy), ScreenGui (copy), ask (copy), BindableEvent (copy), syncFigures (copy), render (copy), u153 (ref), u154 (ref), u34 (ref), u103 (copy), TextLabel (copy)
        u163 = u163 + 1;
        local Character = u30.Character;

        if Character then
            Character = Character:GetAttribute("WorldName");
        end;

        local IsDinerWorld = WorldNames.IsDinerWorld;

        if typeof(Character) ~= "string" then
            Character = nil;
        end;

        if IsDinerWorld(Character) then
            local Character2 = u30.Character;

            if Character2 then
                Character2 = Character2:GetAttribute("WorldName");
            end;

            if typeof(Character2) ~= "string" then
                Character2 = nil;
            end;

            if u33 and u33.world ~= Character2 then
                u33 = nil;
            end;

            for i in pairs(u119) do
                local v164 = u119[i];

                if v164 then
                    u119[i] = nil;
                    v164.figure:Destroy();
                    v164.bubble:Destroy();
                    v164.speech:Destroy();
                end;
            end;

            if u107 then
                u107 = nil;
                u106.Interactable = false;
                DialogMotion.Close(u106);
            end;

            u44 = "";

            if u31 ~= true then
                u31 = true;
                u29:SetAttribute("DinerMode", true);
                GameAudio.SetDinerMusic(true);
                showPip(true);
                ScreenGui.Enabled = true;
                ask("Sync");
                BindableEvent:Fire();
            end;

            if u33 then
                syncFigures();
                render();
            end;
        elseif u31 then
            local u165 = u163;
            task.delay(2.5, function() -- Line: 879
                -- upvalues: u165 (copy), u163 (ref), u30 (ref), WorldNames (ref), u31 (ref), u29 (ref), GameAudio (ref), u153 (ref), u154 (ref), ScreenGui (ref), u33 (ref), u34 (ref), u119 (ref), u107 (ref), u106 (ref), DialogMotion (ref), u103 (ref), TextLabel (ref), BindableEvent (ref)
                if u165 == u163 then
                    local Character2 = u30.Character;

                    if Character2 then
                        Character2 = Character2:GetAttribute("WorldName");
                    end;

                    local IsDinerWorld2 = WorldNames.IsDinerWorld;

                    if typeof(Character2) ~= "string" then
                        Character2 = nil;
                    end;

                    if not IsDinerWorld2(Character2) then
                        if u31 == false then
                            return;
                        end;

                        u31 = false;
                        u29:SetAttribute("DinerMode", nil);
                        GameAudio.SetDinerMusic(false);

                        if u153 then
                            u153:Destroy();
                        end;

                        if u154 then
                            u154:Destroy();
                        end;

                        u153 = nil;
                        u154 = nil;
                        ScreenGui.Enabled = false;
                        u33 = nil;
                        u34 = nil;

                        for i in pairs(u119) do
                            local v166 = u119[i];

                            if v166 then
                                u119[i] = nil;
                                v166.figure:Destroy();
                                v166.bubble:Destroy();
                                v166.speech:Destroy();
                            end;
                        end;

                        if u107 then
                            u107 = nil;
                            u106.Interactable = false;
                            DialogMotion.Close(u106);
                        end;

                        u103.Visible = false;
                        TextLabel.Visible = false;
                        BindableEvent:Fire();
                    end;
                end;
            end);
        end;
    end;

    local u167 = nil;

    local function hook(p168: userdata) -- Line: 885
        -- upvalues: u167 (ref), watchWorld (copy)
        if u167 then
            u167:Disconnect();
        end;

        u167 = p168:GetAttributeChangedSignal("WorldName"):Connect(watchWorld);
        watchWorld();
    end;

    task.spawn(function() -- Line: 891
        -- upvalues: ReplicatedStorage (ref), u32 (ref), u33 (ref), u44 (ref), u31 (ref), u30 (copy), syncFigures (copy), render (copy), TextLabel2 (copy), u29 (copy), u103 (copy), u104 (ref), u119 (copy), GameAudio (ref), u34 (ref), u107 (ref), u106 (copy), DialogMotion (ref), u40 (ref), ask (copy)
        local Diner = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Diner", 120);

        if not (Diner and Diner:IsA("RemoteEvent")) then
            return;
        end;

        u32 = Diner;
        Diner.OnClientEvent:Connect(function(p169, p170) -- Line: 895
            -- upvalues: u33 (ref), u44 (ref), u31 (ref), u30 (ref), syncFigures (ref), render (ref), TextLabel2 (ref), u29 (ref), u103 (ref), u104 (ref), u119 (ref), GameAudio (ref), u34 (ref), u107 (ref), u106 (ref), DialogMotion (ref), u40 (ref)
            if p169 == "Shift" and typeof(p170) == "table" then
                local table_concat_ret = table.concat((not u33 or typeof(u33.menu) ~= "table") and {} or u33.menu, ",");
                u33 = p170;

                if table.concat((not u33 or typeof(u33.menu) ~= "table") and {} or u33.menu, ",") ~= table_concat_ret then
                    u44 = "";
                end;

                if u31 then
                    local world = p170.world;
                    local Character = u30.Character;

                    if Character then
                        Character = Character:GetAttribute("WorldName");
                    end;

                    if typeof(Character) ~= "string" then
                        Character = nil;
                    end;

                    if world == Character then
                        syncFigures();
                        render();
                    end;
                end;
            elseif p169 == "Say" and (typeof(p170) == "table" and u31) then
                local v171 = tostring(p170.text);

                if p170.who == "pip" then
                    TextLabel2.Text = "Pip: " .. v171;
                    local math_round_ret = math.round(u29.AbsoluteSize.X * 0.6);
                    local math_clamp_ret = math.clamp(math_round_ret, 260, 460);
                    u103.Size = UDim2.fromOffset(math_clamp_ret, 46);
                    u103.Visible = true;
                    u104 = os.clock() + 3;

                    return;
                end;

                if typeof(p170.who) == "number" then
                    local v172 = u119[p170.who];

                    if v172 then
                        v172.speechText.Text = v171;
                        v172.speechUntil = os.clock() + 2.6;
                    end;

                    if string.find(v171, "+%d") then
                        GameAudio.Play("SpliceSuccess");
                    end;
                end;
            else
                if p169 == "Toast" and (typeof(p170) == "string" and u31) then
                    TextLabel2.Text = p170;
                    local math_round_ret = math.round(u29.AbsoluteSize.X * 0.6);
                    local math_clamp_ret = math.clamp(math_round_ret, 260, 460);
                    u103.Size = UDim2.fromOffset(math_clamp_ret, 46);
                    u103.Visible = true;
                    u104 = os.clock() + 3;
                    GameAudio.Play("PunchLocked");

                    return;
                end;

                if p169 == "Over" and u31 then
                    local v173;

                    if u33 then
                        v173 = u33.world;
                    else
                        v173 = u30.Character;

                        if v173 then
                            v173 = v173:GetAttribute("WorldName");
                        end;

                        if typeof(v173) ~= "string" then
                            v173 = nil;
                        end;
                    end;

                    u34 = v173;

                    if u107 then
                        u107 = nil;
                        u106.Interactable = false;
                        DialogMotion.Close(u106);
                    end;

                    if u40 then
                        render();
                    end;
                end;
            end;
        end);

        if u31 then
            ask("Sync");
        end;
    end);
    local u178 = DinerTutorial.mount({
        hud = u29,

        shift = function() -- Line: 931, Name: shift
            -- upvalues: u33 (ref)
            return u33;
        end,

        running = function() -- Line: 932, Name: running
            -- upvalues: u33 (ref), u31 (ref), u30 (copy), u34 (ref)
            local v174 = u33;
            local v175 = u31;

            if v175 then
                if v174 == nil or v174.training ~= true then
                    v175 = false;
                else
                    v175 = false;
                    local world = v174.world;
                    local Character = u30.Character;

                    if Character then
                        Character = Character:GetAttribute("WorldName");
                    end;

                    if typeof(Character) ~= "string" then
                        Character = nil;
                    end;

                    if world == Character then
                        local v176;

                        if u33 == nil or u34 == nil then
                            v176 = false;
                        else
                            v176 = u33.world == u34;
                        end;

                        v175 = not v176;

                        if v175 then
                            if typeof(v174.opens) == "number" then
                                v175 = workspace:GetServerTimeNow() >= v174.opens;
                            else
                                v175 = false;
                            end;
                        end;
                    end;
                end;
            end;

            return v175;
        end,

        recipeRow = function() -- Line: 937, Name: recipeRow
            -- upvalues: Frame (copy), u38 (copy)
            local Recipe1 = Frame:FindFirstChild("Recipe1");

            if Recipe1 and (Recipe1:IsA("GuiObject") and u38.Visible) then
                return Recipe1;
            end;

            return nil;
        end,

        pip = function() -- Line: 941, Name: pip
            -- upvalues: u153 (ref)
            if u153 then
                return u153.anchor.Position;
            end;

            return nil;
        end,

        customer = function() -- Line: 944, Name: customer
            -- upvalues: u119 (copy)
            local v177 = nil;

            for _, v in pairs(u119) do
                if v.data.state ~= "served" and (v.data.state ~= "left" and (not v177 or v.data.id < v177.data.id)) then
                    v177 = v;
                end;
            end;

            if v177 then
                return v177.figure.anchor.Position, v177.data.state;
            end;

            return nil, nil;
        end,

        serveButton = function() -- Line: 952, Name: serveButton
            -- upvalues: Frame2 (copy), u107 (ref)
            local Serve = Frame2:FindFirstChild("Serve");

            if u107 and (Serve and Serve:IsA("GuiObject")) then
                return Serve;
            end;

            return nil;
        end
    });
    RunService.RenderStepped:Connect(function() -- Line: 958
        -- upvalues: u178 (copy), u31 (ref), u153 (ref), StoryNpc (ref), DinerConfig (ref), TileMath (ref), stepFigures (copy), u33 (ref), u34 (ref), TextLabel (copy), u103 (copy), u104 (ref), u40 (ref), paint (copy)
        u178.Update();

        if not u31 then
            return;
        end;

        local v179 = u153;

        if v179 then
            local Step = StoryNpc.Step;
            local PIP_COL = DinerConfig.PIP_COL;
            local v180, v181 = DinerConfig.Spot(0);
            Step(v179, TileMath.GridToWorld(v180 + PIP_COL, v181), -1);
        end;

        stepFigures();
        local v182 = u33;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v183;

        if v182 and typeof(v182.opens) == "number" then
            v183 = v182.opens;
        else
            v183 = nil;
        end;

        if v183 then
            local v184;

            if u33 == nil or u34 == nil then
                v184 = false;
            else
                v184 = u33.world == u34;
            end;

            if v184 or ServerTimeNow >= v183 + 0.7 then
                TextLabel.Visible = false;
            else
                TextLabel.Visible = true;
                local v185;

                if ServerTimeNow < v183 then
                    local math_ceil_ret = math.ceil(v183 - ServerTimeNow);
                    v185 = tostring(math_ceil_ret);
                else
                    v185 = "OPEN!";
                end;

                TextLabel.Text = v185;
            end;
        else
            TextLabel.Visible = false;
        end;

        if u103.Visible and u104 < os.clock() then
            u103.Visible = false;
        end;

        if u40 then
            paint();
        end;
    end);
    local u187 = {
        u29:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 978
            -- upvalues: render (copy)
            render();
        end),
        GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function() -- Line: 979
            -- upvalues: render (copy)
            render();
        end),
        u29:GetAttributeChangedSignal("StoreOpen"):Connect(syncVisible),
        u29:GetAttributeChangedSignal("HudHidden"):Connect(syncVisible),
        UserInputService.InputBegan:Connect(function(p186) -- Line: 982
            -- upvalues: u106 (copy), u107 (ref), DialogMotion (ref)
            if u106.Visible and (p186.KeyCode == Enum.KeyCode.Escape or p186.KeyCode == Enum.KeyCode.ButtonB) then
                if not u107 then
                    return;
                end;

                u107 = nil;
                u106.Interactable = false;
                DialogMotion.Close(u106);
            end;
        end),
        u30.CharacterAdded:Connect(hook)
    };
    u38.Destroying:Once(function() -- Line: 987
        -- upvalues: u187 (copy), u167 (ref), u29 (copy), GameAudio (ref), u153 (ref), u154 (ref), u119 (copy), u107 (ref), u106 (copy), DialogMotion (ref), Folder (copy), ScreenGui (copy)
        for _, v in ipairs(u187) do
            v:Disconnect();
        end;

        if u167 then
            u167:Disconnect();
        end;

        u29:SetAttribute("DinerMode", nil);

        if u29:GetAttribute("HudProfileOwner") == "diner" then
            u29:SetAttribute("HudProfileOwner", nil);
            u29:SetAttribute("HudProfileLeft", nil);
            u29:SetAttribute("HudProfileRight", nil);
            u29:SetAttribute("HudProfileBottom", nil);
        end;

        GameAudio.SetDinerMusic(false);

        if u153 then
            u153:Destroy();
        end;

        if u154 then
            u154:Destroy();
        end;

        u153 = nil;
        u154 = nil;

        for i in pairs(u119) do
            local v188 = u119[i];

            if v188 then
                u119[i] = nil;
                v188.figure:Destroy();
                v188.bubble:Destroy();
                v188.speech:Destroy();
            end;
        end;

        if u107 then
            u107 = nil;
            u106.Interactable = false;
            DialogMotion.Close(u106);
        end;

        Folder:Destroy();
        ScreenGui:Destroy();
    end);

    if u30.Character then
        local Character = u30.Character;

        if u167 then
            u167:Disconnect();
        end;

        u167 = Character:GetAttributeChangedSignal("WorldName"):Connect(watchWorld);
        watchWorld();
    end;

    local u189 = {
        restock = function() -- Line: 1006, Name: restock
            -- upvalues: u31 (ref), ask (copy)
            if not u31 then
                return;
            end;

            ask("Restock");
        end
    };

    return {
        Active = function() -- Line: 1013, Name: Active
            -- upvalues: u31 (ref)
            return u31;
        end,

        Changed = BindableEvent.Event,

        Hotbar = function() -- Line: 1015, Name: Hotbar
            -- upvalues: u189 (copy)
            return u189;
        end,

        Wrench = function(p190: number, p191: number) -- Line: 1017, Name: Wrench
            -- upvalues: u31 (ref), DinerConfig (ref), u119 (copy), openServe (copy), TextLabel2 (copy), u29 (copy), u103 (copy), u104 (ref)
            if not u31 then
                return false;
            end;

            local v192, v193 = DinerConfig.Spot(0);

            if p191 ~= v193 and p191 ~= v193 + 1 then
                return false;
            end;

            for _, v in pairs(u119) do
                if math.abs(v192 + v.col - p190) < 0.6 then
                    if v.data.state == "wait" then
                        openServe(v.data);
                    elseif v.data.state == "line" or v.data.state == "walk" then
                        TextLabel2.Text = "They\'re still on their way to the counter.";
                        local math_round_ret = math.round(u29.AbsoluteSize.X * 0.6);
                        local math_clamp_ret = math.clamp(math_round_ret, 260, 460);
                        u103.Size = UDim2.fromOffset(math_clamp_ret, 46);
                        u103.Visible = true;
                        u104 = os.clock() + 3;
                    end;

                    return true;
                end;
            end;

            return false;
        end,

        Apply = function() -- Line: 1033, Name: Apply
            -- upvalues: u31 (ref), u40 (ref), render (copy), u44 (ref), u38 (copy), u29 (copy), slideIn (copy), publish (copy)
            local v194 = u31;

            if v194 == u40 then
                if v194 then
                    render();
                end;
            else
                u40 = v194;
                u44 = "";
                local v195 = u40;

                if v195 then
                    if u29:GetAttribute("StoreOpen") == true then
                        v195 = false;
                    else
                        v195 = u29:GetAttribute("HudHidden") ~= true;
                    end;
                end;

                u38.Visible = v195;

                if v194 then
                    render();

                    if u38.Visible then
                        slideIn();
                    end;
                end;

                publish();
            end;

            if u40 then
                render();
            end;

            publish();
        end
    };
end;

return v1;