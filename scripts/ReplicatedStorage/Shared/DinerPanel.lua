-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local DinerConfig = require(script_Parent.DinerConfig);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local v1 = {};
local LocalPlayer = Players.LocalPlayer;
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local FONT_BODY = InventoryChrome.FONT_BODY;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret2 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret3 = Color3.fromRGB(56, 146, 178);
local Color3_fromRGB_ret4 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 214, 110);
local Color3_fromRGB_ret6 = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret7 = Color3.fromRGB(92, 235, 110);
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 150, 120);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = false;
local u7 = 0;
local u8 = {};

local function nameOf(p9: number) -- Line: 47
    -- upvalues: ItemAtlas (copy)
    local v10 = ItemAtlas[p9];

    if v10 then
        return v10.name;
    end;

    return "Item " .. p9;
end;

local function ask(p11: string, ...) -- Line: 52
    -- upvalues: u2 (ref)
    local v12 = u2;

    if v12 then
        v12:FireServer(p11, ...);
    end;
end;

local function make(p13: string, p14: table, p15: userdata?) -- Line: 57
    local Instance_new_ret = Instance.new(p13);

    for i, v in pairs(p14) do
        Instance_new_ret[i] = v;
    end;

    if p15 then
        Instance_new_ret.Parent = p15;
    end;

    return Instance_new_ret;
end;

local function label(p16: userdata, p17: table, p18: any, p19: boolean?) -- Line: 64
    -- upvalues: FONT_MEDIUM (copy), FONT_BODY (copy), FONT_SEMI (copy), FONT (copy), Color3_new_ret (copy), InventoryChrome (copy)
    local v20;

    if p18 == true then
        v20 = FONT_MEDIUM;
    elseif p18 == "body_semi" then
        v20 = FONT_BODY;
    elseif p18 == "semi" then
        v20 = FONT_SEMI;
    else
        v20 = FONT;
    end;

    local v21 = {
        BackgroundTransparency = 1,
        TextSize = 15,
        TextStrokeTransparency = 1,
        ZIndex = 23,
        FontFace = v20,
        TextColor3 = Color3_new_ret,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v21) do
        TextLabel[i] = v;
    end;

    if p16 then
        TextLabel.Parent = p16;
    end;

    for i, v in pairs(p17) do
        TextLabel[i] = v;
    end;

    if p19 == nil then
        p19 = p18 == nil and true or p18 == "head";
    end;

    if p19 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function icon(p22: userdata, p23: number, p24: number, p25: table?) -- Line: 77
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local v26 = {
        BackgroundTransparency = 1,
        ZIndex = 25,
        Size = UDim2.fromOffset(p24, p24)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v26) do
        Frame[i] = v;
    end;

    if p22 then
        Frame.Parent = p22;
    end;

    if p25 then
        for i, v in pairs(p25) do
            Frame[i] = v;
        end;
    end;

    local v27 = ItemAtlas[p23];

    if v27 then
        ItemIcon.Draw(Frame, v27, UDim2.fromScale(1, 1));
    end;

    for _, descendant in ipairs(Frame:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = Frame.ZIndex;
        end;
    end;

    return Frame;
end;

local function button(p28: userdata, p29: string, p30: string, p31) -- Line: 90
    -- upvalues: GameConsole (copy), InventoryChrome (copy)
    local v32, v33 = GameConsole.PixelButton(p28, p29, p31);
    v33.FontFace = InventoryChrome.FONT;
    v33.Text = p30;
    v33.TextSize = 16;
    v32.ZIndex = 24;
    v33.ZIndex = 25;

    return v32, v33;
end;

local function destroyGui(p34: userdata?, p35: userdata?) -- Line: 100
    -- upvalues: DialogMotion (copy), u3 (ref), u4 (ref), u5 (ref), u6 (ref), LocalPlayer (copy)
    if p35 then
        DialogMotion.Stop(p35);
    end;

    if p34 and p34.Parent then
        p34:Destroy();
    end;

    if u3 == p34 then
        u3 = nil;
        u4 = nil;
        u5 = nil;
        u6 = false;
        local v36 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v36 then
            v36:SetAttribute("DialogOpen", false);
        end;
    end;
end;

local function close(p37: boolean?) -- Line: 113
    -- upvalues: u3 (ref), u5 (ref), u4 (ref), u7 (ref), destroyGui (copy), u6 (ref), DialogMotion (copy)
    local u38 = u3;

    if not u38 then
        return;
    end;

    local u39 = u5;

    if p37 == true or not u39 then
        u7 = u7 + 1;
        destroyGui(u38, u39);

        return;
    end;

    if u6 then
        return;
    end;

    u6 = true;
    u7 = u7 + 1;
    local u40 = u7;
    DialogMotion.Close(u39, {
        shade = u4
    }, function() -- Line: 127
        -- upvalues: u40 (copy), u7 (ref), destroyGui (ref), u38 (copy), u39 (copy)
        if u40 ~= u7 then
            return;
        end;

        destroyGui(u38, u39);
    end);
end;

local function panel(p41: string, u42: number, u43: number) -- Line: 134
    -- upvalues: u3 (ref), u5 (ref), u4 (ref), u7 (ref), destroyGui (copy), u6 (ref), LocalPlayer (copy), GameConsole (copy), Color3_fromRGB_ret (copy), DialogMotion (copy), label (copy), Color3_fromRGB_ret5 (copy), GameAudio (copy)
    local v44 = u3;

    if v44 then
        u7 = u7 + 1;
        destroyGui(v44, u5);
    end;

    u7 = u7 + 1;
    u6 = false;
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local v45 = {
        Name = "FireflyDinerScreen",
        ResetOnSpawn = false,
        DisplayOrder = 36,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    };
    local ScreenGui = Instance.new("ScreenGui");

    for i, v in pairs(v45) do
        ScreenGui[i] = v;
    end;

    if PlayerGui then
        ScreenGui.Parent = PlayerGui;
    end;

    u3 = ScreenGui;
    PlayerGui:SetAttribute("DialogOpen", true);
    local v46 = {
        Name = "Dim",
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        ZIndex = 20,
        Active = true,
        BackgroundColor3 = Color3.fromRGB(10, 44, 60),
        Size = UDim2.fromScale(1, 1)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v46) do
        Frame[i] = v;
    end;

    if ScreenGui then
        Frame.Parent = ScreenGui;
    end;

    local u47 = GameConsole.Box("ImageLabel", ScreenGui, "Panel", Color3_fromRGB_ret, 0.05);
    u47.AnchorPoint = Vector2.new(0.5, 0.5);
    u47.Position = UDim2.fromScale(0.5, 0.5);
    u47.ZIndex = 21;

    for _, child in ipairs(u47:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 21;
        end;
    end;

    local Vector2_zero = Vector2.zero;

    local function fitBox() -- Line: 153
        -- upvalues: ScreenGui (copy), Vector2_zero (ref), DialogMotion (ref), u47 (copy), fitBox (copy), u42 (copy), u43 (copy)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize = Vector2.new(1280, 720);
            end;
        end;

        if AbsoluteSize == Vector2_zero then
            return;
        end;

        if DialogMotion.DeferLayout(u47, fitBox) then
            return;
        end;

        Vector2_zero = AbsoluteSize;
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_max_ret = math.max(300, AbsoluteSize.X - 24);
        local math_min_ret = math.min(u42, math_max_ret);
        local math_max_ret2 = math.max(260, AbsoluteSize.Y - 24);
        u47.Size = UDim2_fromOffset(math_min_ret, (math.min(u43, math_max_ret2)));
    end;

    fitBox();
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitBox);
    ScreenGui.Destroying:Once(function() -- Line: 166
        -- upvalues: DialogMotion (ref), u47 (copy), u3 (ref), ScreenGui (copy), u4 (ref), u5 (ref), u6 (ref)
        DialogMotion.Stop(u47);

        if u3 == ScreenGui then
            u3 = nil;
            u4 = nil;
            u5 = nil;
            u6 = false;
        end;
    end);
    u4 = Frame;
    u5 = u47;
    label(u47, {
        TextSize = 22,
        ZIndex = 23,
        Text = p41,
        TextColor3 = Color3_fromRGB_ret5,
        Position = UDim2.fromOffset(18, 14),
        Size = UDim2.new(1, -36, 0, 28)
    });
    local v48 = {
        BackgroundTransparency = 1,
        ZIndex = 22,
        Position = UDim2.fromOffset(18, 48),
        Size = UDim2.new(1, -36, 1, -62)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v48) do
        Frame2[i] = v;
    end;

    if u47 then
        Frame2.Parent = u47;
    end;

    DialogMotion.Open(u47, {
        shadeAlpha = 0.4,
        shade = Frame
    });
    GameAudio.Play("DialogOpen");

    return Frame2;
end;

local function showPrep(u49) -- Line: 184
    -- upvalues: panel (copy), label (copy), GameConsole (copy), InventoryChrome (copy), close (copy), Color3_fromRGB_ret5 (copy), icon (copy), Color3_fromRGB_ret7 (copy), GameAudio (copy), ask (copy), DinerConfig (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret8 (copy), u8 (ref), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), ItemAtlas (copy)
    local v50 = panel("Firefly Diner", 620, u49.unlocked and not u49.trained and 300 or 480);

    if not u49.unlocked then
        label(v50, {
            Text = "Pip isn\'t ready to open yet. Finish Pip\'s lessons in START first!",
            TextWrapped = true,
            TextTruncate = Enum.TextTruncate.None,
            Size = UDim2.new(1, 0, 0, 60)
        }, true);
        local v51, v52 = GameConsole.PixelButton(v50, "Close", GameConsole.ACCENT);
        v52.FontFace = InventoryChrome.FONT;
        v52.Text = "Close";
        v52.TextSize = 16;
        v51.ZIndex = 24;
        v52.ZIndex = 25;
        v51.AnchorPoint = Vector2.new(0.5, 1);
        v51.Position = UDim2.new(0.5, 0, 1, 0);
        v51.Size = UDim2.fromOffset(140, 40);
        v51.Activated:Connect(function() -- Line: 193
            -- upvalues: close (ref)
            close();
        end);

        return;
    end;

    if not u49.trained then
        label(v50, {
            Text = "Your first shift is a training run with Pip.",
            TextSize = 17,
            TextColor3 = Color3_fromRGB_ret5,
            Size = UDim2.new(1, 0, 0, 24)
        }, "head", false);
        label(v50, {
            Text = "No clock and no rush: one dish, two customers, and Pip shows you every step. Finish it and the diner is yours to run for real.",
            TextWrapped = true,
            TextSize = 15,
            TextTruncate = Enum.TextTruncate.None,
            Position = UDim2.fromOffset(0, 32),
            Size = UDim2.new(1, 0, 0, 60)
        }, true);
        icon(v50, 1474, 48, {
            Position = UDim2.fromOffset(0, 104)
        });
        label(v50, {
            Text = "Tonight\'s menu: Eggs Benedict",
            TextSize = 15,
            Position = UDim2.fromOffset(58, 104),
            Size = UDim2.new(1, -58, 0, 48)
        }, "semi");
        local v53, u54 = GameConsole.PixelButton(v50, "Start", Color3_fromRGB_ret7);
        u54.FontFace = InventoryChrome.FONT;
        u54.Text = "Start training";
        u54.TextSize = 16;
        v53.ZIndex = 24;
        u54.ZIndex = 25;
        v53.AnchorPoint = Vector2.new(0.5, 1);
        v53.Position = UDim2.new(0.5, 74, 1, 0);
        v53.Size = UDim2.fromOffset(200, 42);
        v53.Activated:Connect(function() -- Line: 209
            -- upvalues: GameAudio (ref), u54 (copy), ask (ref)
            GameAudio.Play("DialogConfirm");
            u54.Text = "Opening...";
            ask("Start", {
                training = true
            });
        end);
        local Color3_fromRGB_ret9 = Color3.fromRGB(200, 220, 230);
        local v55, v56 = GameConsole.PixelButton(v50, "Close", Color3_fromRGB_ret9);
        v56.FontFace = InventoryChrome.FONT;
        v56.Text = "Not now";
        v56.TextSize = 16;
        v55.ZIndex = 24;
        v56.ZIndex = 25;
        v55.AnchorPoint = Vector2.new(0.5, 1);
        v55.Position = UDim2.new(0.5, -110, 1, 0);
        v55.Size = UDim2.fromOffset(130, 42);
        v55.Activated:Connect(function() -- Line: 218
            -- upvalues: GameAudio (ref), close (ref)
            GameAudio.Play("DialogClose");
            close();
        end);

        return;
    end;

    local v57;

    if u49.weekPaid then
        v57 = string.format("Weekly goal done (%d/%d). Back next week.", u49.week, u49.goal);
    else
        v57 = string.format("Weekly goal: %d/%d customers served at 2+ stars pays %d Lunarium.", math.min(u49.week, u49.goal), u49.goal, DinerConfig.WEEKLY_LUNARIUM);
    end;

    local v58 = u49.fullLeft <= 0 and "Overtime: pay is a quarter until tomorrow." or string.format("%d shift%s left today at full pay.", u49.fullLeft, u49.fullLeft == 1 and "" or "s");
    label(v50, {
        TextSize = 14,
        Text = v57,
        Size = UDim2.new(1, 0, 0, 18),
        TextColor3 = Color3_fromRGB_ret6
    }, true);
    label(v50, {
        TextSize = 14,
        Text = v58 .. string.format("  Best shift: %d points.", u49.best or 0),
        Position = UDim2.fromOffset(0, 20),
        Size = UDim2.new(1, 0, 0, 18),
        TextColor3 = Color3_fromRGB_ret6
    }, true);
    label(v50, {
        Text = "Leaving the diner before the shift ends forfeits it.",
        TextSize = 14,
        Position = UDim2.fromOffset(0, 40),
        Size = UDim2.new(1, 0, 0, 18),
        TextColor3 = Color3_fromRGB_ret8
    }, true);
    label(v50, {
        TextSize = 15,
        Text = string.format("Pick your menu (up to %d). Customers order only from it. You get %d oven%s.", u49.menuSize, u49.ovens, u49.ovens == 1 and "" or "s"),
        Position = UDim2.fromOffset(0, 66),
        Size = UDim2.new(1, 0, 0, 20)
    }, "semi");
    local v59 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 6,
        ZIndex = 23,
        Position = UDim2.fromOffset(0, 92),
        Size = UDim2.new(1, 0, 1, -142),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y
    };
    local ScrollingFrame = Instance.new("ScrollingFrame");

    for i, v in pairs(v59) do
        ScrollingFrame[i] = v;
    end;

    if v50 then
        ScrollingFrame.Parent = v50;
    end;

    local v60 = {
        CellSize = UDim2.fromOffset(176, 44),
        CellPadding = UDim2.fromOffset(8, 8),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIGridLayout = Instance.new("UIGridLayout");

    for i, v in pairs(v60) do
        UIGridLayout[i] = v;
    end;

    if ScrollingFrame then
        UIGridLayout.Parent = ScrollingFrame;
    end;

    local v61 = typeof(u49.known) ~= "table" and {} or u49.known;
    local v62 = {};

    for _, v in ipairs(u8) do
        if table.find(v61, v) and #v62 < u49.menuSize then
            table.insert(v62, v);
        end;
    end;

    if #v62 == 0 then
        for _, v in ipairs(v61) do
            if #v62 < u49.menuSize then
                table.insert(v62, v);
            end;
        end;
    end;

    u8 = v62;
    local v63, u64 = GameConsole.PixelButton(v50, "Start", Color3_fromRGB_ret7);
    u64.FontFace = InventoryChrome.FONT;
    u64.Text = "Open the diner!";
    u64.TextSize = 16;
    v63.ZIndex = 24;
    u64.ZIndex = 25;
    v63.AnchorPoint = Vector2.new(0.5, 1);
    v63.Position = UDim2.new(0.5, 140, 1, 0);
    v63.Size = UDim2.fromOffset(200, 42);
    local Color3_fromRGB_ret9 = Color3.fromRGB(255, 196, 120);
    local v65, u66 = GameConsole.PixelButton(v50, "Practice", Color3_fromRGB_ret9);
    u66.FontFace = InventoryChrome.FONT;
    u66.Text = "Practice with Pip";
    u66.TextSize = 16;
    v65.ZIndex = 24;
    u66.ZIndex = 25;
    v65.AnchorPoint = Vector2.new(0.5, 1);
    v65.Position = UDim2.new(0.5, -55, 1, 0);
    v65.Size = UDim2.fromOffset(170, 42);
    v65.Activated:Connect(function() -- Line: 259
        -- upvalues: GameAudio (ref), u66 (copy), ask (ref)
        GameAudio.Play("DialogConfirm");
        u66.Text = "Opening...";
        ask("Start", {
            training = true
        });
    end);
    local Color3_fromRGB_ret10 = Color3.fromRGB(200, 220, 230);
    local v67, v68 = GameConsole.PixelButton(v50, "Close", Color3_fromRGB_ret10);
    v68.FontFace = InventoryChrome.FONT;
    v68.Text = "Not now";
    v68.TextSize = 16;
    v67.ZIndex = 24;
    v68.ZIndex = 25;
    v67.AnchorPoint = Vector2.new(0.5, 1);
    v67.Position = UDim2.new(0.5, -215, 1, 0);
    v67.Size = UDim2.fromOffset(120, 42);
    v67.Activated:Connect(function() -- Line: 268
        -- upvalues: GameAudio (ref), close (ref)
        GameAudio.Play("DialogClose");
        close();
    end);

    local function paint() -- Line: 272
        -- upvalues: ScrollingFrame (copy), u8 (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret4 (ref), u64 (copy)
        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child:IsA("TextButton") then
                local v69 = table.find(u8, child:GetAttribute("Dish")) ~= nil;
                local v70;

                if v69 then
                    v70 = Color3_fromRGB_ret3;
                else
                    v70 = Color3_fromRGB_ret2;
                end;

                child.BackgroundColor3 = v70;
                local v71 = child:FindFirstChildOfClass("UIStroke");

                if v71 then
                    local v72;

                    if v69 then
                        v72 = Color3_fromRGB_ret5;
                    else
                        v72 = Color3_fromRGB_ret4;
                    end;

                    v71.Color = v72;
                end;
            end;
        end;

        u64.Text = #u8 > 0 and "Open the diner!" or "Pick a dish first";
    end;

    if #v61 == 0 then
        label(ScrollingFrame, {
            Text = "Cook a recipe in an oven first: only dishes you\'ve cooked can go on the menu.",
            TextWrapped = true,
            ZIndex = 24,
            TextTruncate = Enum.TextTruncate.None,
            Size = UDim2.fromOffset(420, 44)
        }, true);
    end;

    for i, v in ipairs(v61) do
        local v73 = {
            Text = "",
            AutoButtonColor = true,
            BorderSizePixel = 0,
            ZIndex = 24,
            Selectable = true,
            BackgroundColor3 = Color3_fromRGB_ret2,
            LayoutOrder = i
        };
        local TextButton = Instance.new("TextButton");
        local u74 = v;

        for i2, v2 in pairs(v73) do
            TextButton[i2] = v2;
        end;

        if ScrollingFrame then
            TextButton.Parent = ScrollingFrame;
        end;

        TextButton:SetAttribute("Dish", u74);
        local v75 = {
            CornerRadius = UDim.new(0, 8)
        };
        local UICorner = Instance.new("UICorner");

        for i2, v2 in pairs(v75) do
            UICorner[i2] = v2;
        end;

        if TextButton then
            UICorner.Parent = TextButton;
        end;

        local v76 = {
            Thickness = 2,
            Color = Color3_fromRGB_ret4,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        };
        local UIStroke = Instance.new("UIStroke");

        for i2, v2 in pairs(v76) do
            UIStroke[i2] = v2;
        end;

        if TextButton then
            UIStroke.Parent = TextButton;
        end;

        icon(TextButton, u74, 32, {
            Position = UDim2.fromOffset(6, 6)
        });
        local v77 = {
            TextSize = 13,
            TextWrapped = true,
            ZIndex = 25
        };
        local v78 = ItemAtlas[u74];
        local v79;

        if v78 then
            v79 = v78.name;
        else
            v79 = "Item " .. u74;
        end;

        v77.Text = v79;
        v77.Position = UDim2.fromOffset(44, 0);
        v77.Size = UDim2.new(1, -50, 1, 0);
        label(TextButton, v77, "semi");
        TextButton.Activated:Connect(function() -- Line: 296
            -- upvalues: u8 (ref), u74 (copy), u49 (copy), GameAudio (ref), paint (copy)
            local table_find_ret = table.find(u8, u74);

            if table_find_ret then
                table.remove(u8, table_find_ret);
            else
                if #u8 >= u49.menuSize then
                    GameAudio.Play("PunchLocked");

                    return;
                end;

                table.insert(u8, u74);
            end;

            GameAudio.Play("InventorySelect");
            paint();
        end);
    end;

    paint();
    v63.Activated:Connect(function() -- Line: 311
        -- upvalues: u8 (ref), GameAudio (ref), u64 (copy), ask (ref)
        if #u8 == 0 then
            GameAudio.Play("PunchLocked");

            return;
        end;

        GameAudio.Play("DialogConfirm");
        u64.Text = "Opening...";
        ask("Start", {
            menu = u8
        });
    end);
end;

local function showTrainingOver(p80) -- Line: 322
    -- upvalues: panel (copy), label (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), GameConsole (copy), InventoryChrome (copy), GameAudio (copy), ask (copy), close (copy), Color3_fromRGB_ret7 (copy)
    local v81 = p80.trained == true;
    local v82 = panel(v81 and "Training complete!" or "Training stopped", 480, 300);
    label(v82, {
        TextWrapped = true,
        TextSize = 16,
        Text = v81 and "Pip: You\'re ready, chef! The real thing has a clock and a line out the door." or "Pip: No problem! Come back and practise any time.",
        TextTruncate = Enum.TextTruncate.None,
        TextColor3 = Color3_fromRGB_ret5,
        Size = UDim2.new(1, 0, 0, 48),
        TextXAlignment = Enum.TextXAlignment.Center
    }, true);
    label(v82, {
        TextSize = 16,
        Text = string.format("Served %d · Chef XP +%d", p80.served or 0, p80.xp or 0),
        Position = UDim2.fromOffset(0, 60),
        Size = UDim2.new(1, 0, 0, 22),
        TextXAlignment = Enum.TextXAlignment.Center
    }, "semi");
    label(v82, {
        Text = "Training pays no gems. Real shifts do.",
        TextSize = 14,
        TextColor3 = Color3_fromRGB_ret6,
        Position = UDim2.fromOffset(0, 86),
        Size = UDim2.new(1, 0, 0, 20),
        TextXAlignment = Enum.TextXAlignment.Center
    }, true);

    if not v81 then
        local v83, v84 = GameConsole.PixelButton(v82, "Close", GameConsole.ACCENT);
        v84.FontFace = InventoryChrome.FONT;
        v84.Text = "Done";
        v84.TextSize = 16;
        v83.ZIndex = 24;
        v84.ZIndex = 25;
        v83.AnchorPoint = Vector2.new(0.5, 1);
        v83.Position = UDim2.new(0.5, 0, 1, 0);
        v83.Size = UDim2.fromOffset(150, 42);
        v83.Activated:Connect(function() -- Line: 337
            -- upvalues: GameAudio (ref), ask (ref), close (ref)
            GameAudio.Play("DialogConfirm");
            ask("Exit");
            close();
        end);

        return;
    end;

    local v85, v86 = GameConsole.PixelButton(v82, "Again", Color3_fromRGB_ret7);
    v86.FontFace = InventoryChrome.FONT;
    v86.Text = "Open for real";
    v86.TextSize = 16;
    v85.ZIndex = 24;
    v86.ZIndex = 25;
    v85.AnchorPoint = Vector2.new(0.5, 1);
    v85.Position = UDim2.new(0.5, 84, 1, 0);
    v85.Size = UDim2.fromOffset(170, 42);
    v85.Activated:Connect(function() -- Line: 348
        -- upvalues: GameAudio (ref), ask (ref)
        GameAudio.Play("DialogConfirm");
        ask("Prep");
    end);
    local Color3_fromRGB_ret9 = Color3.fromRGB(200, 220, 230);
    local v87, v88 = GameConsole.PixelButton(v82, "Leave", Color3_fromRGB_ret9);
    v88.FontFace = InventoryChrome.FONT;
    v88.Text = "Leave the diner";
    v88.TextSize = 16;
    v87.ZIndex = 24;
    v88.ZIndex = 25;
    v87.AnchorPoint = Vector2.new(0.5, 1);
    v87.Position = UDim2.new(0.5, -95, 1, 0);
    v87.Size = UDim2.fromOffset(170, 42);
    v87.Activated:Connect(function() -- Line: 356
        -- upvalues: GameAudio (ref), ask (ref), close (ref)
        GameAudio.Play("DialogConfirm");
        ask("Exit");
        close();
    end);
    GameAudio.Play("Achievement");
end;

local function showOver(p89) -- Line: 364
    -- upvalues: showTrainingOver (copy), panel (copy), label (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret5 (copy), DinerConfig (copy), Color3_new_ret (copy), GameConsole (copy), InventoryChrome (copy), close (copy), GameAudio (copy), Color3_fromRGB_ret7 (copy), ask (copy)
    if p89.training == true then
        showTrainingOver(p89);

        return;
    end;

    local v90 = p89.forfeit == true;
    local v91 = panel(v90 and "Shift forfeited" or "Shift over!", 480, 330);
    local v92 = p89.stars or 0;
    local v93 = {
        Text = v90 and "No pay for leaving mid-shift." or string.rep("★", v92) .. string.rep("☆", 3 - v92),
        TextSize = v90 and 16 or 40
    };
    local v94;

    if v90 then
        v94 = Color3_fromRGB_ret8;
    else
        v94 = Color3_fromRGB_ret5;
    end;

    v93.TextColor3 = v94;
    v93.Size = UDim2.new(1, 0, 0, 48);
    v93.TextXAlignment = Enum.TextXAlignment.Center;
    label(v91, v93, v90 and "body_semi" or "head");
    local v95 = {
        string.format("Served %d, %d walked out", p89.served or 0, p89.left or 0),
        string.format("Points: %d, paid as %d gems%s", p89.points or 0, p89.gems or 0, (v90 or p89.full) and "" or " (overtime: a quarter)"),
        string.format("Chef XP: +%d", p89.xp or 0),
        string.format("Weekly goal: %d/%d%s", math.min(p89.week or 0, p89.goal or 60), p89.goal or 60, not p89.weekly and "" or string.format("  +%d Lunarium!", DinerConfig.WEEKLY_LUNARIUM)),
        string.format("Best shift: %d points", p89.best or 0)
    };

    for i, v in ipairs(v95) do
        local v96 = {
            TextSize = 16,
            Text = v,
            Position = UDim2.fromOffset(0, 54 + (i - 1) * 24),
            Size = UDim2.new(1, 0, 0, 22),
            TextXAlignment = Enum.TextXAlignment.Center
        };
        local v97;

        if i == 4 and p89.weekly then
            v97 = Color3_fromRGB_ret5;
        else
            v97 = Color3_new_ret;
        end;

        v96.TextColor3 = v97;
        label(v91, v96, i == 4 and p89.weekly and "semi" or "body_semi");
    end;

    if v90 then
        local v98, v99 = GameConsole.PixelButton(v91, "Close", GameConsole.ACCENT);
        v99.FontFace = InventoryChrome.FONT;
        v99.Text = "Done";
        v99.TextSize = 16;
        v98.ZIndex = 24;
        v99.ZIndex = 25;
        v98.AnchorPoint = Vector2.new(0.5, 1);
        v98.Position = UDim2.new(0.5, 0, 1, 0);
        v98.Size = UDim2.fromOffset(150, 42);
        v98.Activated:Connect(function() -- Line: 394
            -- upvalues: close (ref)
            close();
        end);
        GameAudio.Play("PunchLocked");

        return;
    end;

    local v100, v101 = GameConsole.PixelButton(v91, "Again", Color3_fromRGB_ret7);
    v101.FontFace = InventoryChrome.FONT;
    v101.Text = "Another shift";
    v101.TextSize = 16;
    v100.ZIndex = 24;
    v101.ZIndex = 25;
    v100.AnchorPoint = Vector2.new(0.5, 1);
    v100.Position = UDim2.new(0.5, 84, 1, 0);
    v100.Size = UDim2.fromOffset(170, 42);
    v100.Activated:Connect(function() -- Line: 402
        -- upvalues: GameAudio (ref), ask (ref)
        GameAudio.Play("DialogConfirm");
        ask("Prep");
    end);
    local Color3_fromRGB_ret9 = Color3.fromRGB(200, 220, 230);
    local v102, v103 = GameConsole.PixelButton(v91, "Leave", Color3_fromRGB_ret9);
    v103.FontFace = InventoryChrome.FONT;
    v103.Text = "Leave the diner";
    v103.TextSize = 16;
    v102.ZIndex = 24;
    v103.ZIndex = 25;
    v102.AnchorPoint = Vector2.new(0.5, 1);
    v102.Position = UDim2.new(0.5, -95, 1, 0);
    v102.Size = UDim2.fromOffset(170, 42);
    v102.Activated:Connect(function() -- Line: 410
        -- upvalues: GameAudio (ref), ask (ref), close (ref)
        GameAudio.Play("DialogConfirm");
        ask("Exit");
        close();
    end);
    GameAudio.Play(v92 >= 3 and "Achievement" or "SpliceSuccess");
end;

local function inDiner() -- Line: 419
    -- upvalues: LocalPlayer (copy)
    local v104 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v104 then
        v104 = v104:FindFirstChild("FireflyTopia_HUD");
    end;

    local v105;

    if v104 == nil then
        v105 = false;
    else
        v105 = v104:GetAttribute("DinerMode") == true;
    end;

    return v105;
end;

local u106 = false;

function v1.Start() -- Line: 426
    -- upvalues: u106 (ref), ReplicatedStorage (copy), u2 (ref), showPrep (copy), showOver (copy), u3 (ref), close (copy), LocalPlayer (copy), GameConsole (copy), UserInputService (copy), u6 (ref)
    if u106 then
        return;
    end;

    u106 = true;
    task.spawn(function() -- Line: 429
        -- upvalues: ReplicatedStorage (ref), u2 (ref), showPrep (ref), showOver (ref), u3 (ref), close (ref), LocalPlayer (ref), GameConsole (ref)
        local Diner = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Diner", 120);

        if not (Diner and Diner:IsA("RemoteEvent")) then
            return;
        end;

        u2 = Diner;
        Diner.OnClientEvent:Connect(function(p107, p108) -- Line: 433
            -- upvalues: showPrep (ref), showOver (ref), u3 (ref), close (ref), LocalPlayer (ref), GameConsole (ref)
            if p107 == "Prep" then
                if typeof(p108) == "table" and not p108.loading then
                    showPrep(p108);
                end;
            elseif p107 == "Over" then
                if typeof(p108) == "table" then
                    showOver(p108);
                end;
            elseif p107 == "Shift" then
                if u3 and (typeof(p108) == "table" and ((p108.served or 0) == 0 and ((p108.points or 0) == 0 and (p108.opens == nil or workspace:GetServerTimeNow() < p108.opens)))) then
                    close();
                end;
            elseif p107 == "Toast" and typeof(p108) == "string" then
                local v109 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

                if v109 then
                    v109 = v109:FindFirstChild("FireflyTopia_HUD");
                end;

                local v110;

                if v109 == nil then
                    v110 = false;
                else
                    v110 = v109:GetAttribute("DinerMode") == true;
                end;

                if not v110 then
                    GameConsole.WaitForMount().Write("`o" .. p108 .. "``");

                    if u3 then
                        close();
                    end;
                end;
            end;
        end);
    end);
    UserInputService.InputBegan:Connect(function(p111) -- Line: 452
        -- upvalues: u3 (ref), u6 (ref), close (ref)
        if u3 and not (u6 or p111.KeyCode ~= Enum.KeyCode.Escape and p111.KeyCode ~= Enum.KeyCode.ButtonB) then
            close();
        end;
    end);
end;

function v1.Open() -- Line: 458
    -- upvalues: ask (copy)
    ask("Prep");
end;

return v1;