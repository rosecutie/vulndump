-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GloomConfig = require(script_Parent.GloomConfig);
local InventoryConfig = require(script_Parent.InventoryConfig);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local u1 = {};
local LocalPlayer = Players.LocalPlayer;
local FONT = InventoryChrome.FONT;
local Color3_fromRGB_ret = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret2 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret3 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 246, 228);
local Color3_fromRGB_ret5 = Color3.fromRGB(150, 180, 190);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 214, 140);
local Color3_fromRGB_ret7 = Color3.fromRGB(120, 230, 170);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret8 = Color3.fromRGB(110, 120, 128);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = {};
local u8 = nil;
local u9 = "bounties";
local u10 = nil;
local u11 = {};
local u12 = 16;
local u13 = false;
local u14 = 0;

local function remote() -- Line: 58
    -- upvalues: ReplicatedStorage (copy)
    local Events = ReplicatedStorage:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild("Gloom");
    end;

    if Events and Events:IsA("RemoteEvent") then
        return Events;
    end;

    return nil;
end;

local function ask(p15: string, p16: any) -- Line: 64
    -- upvalues: ReplicatedStorage (copy)
    local Events = ReplicatedStorage:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild("Gloom");
    end;

    if not (Events and Events:IsA("RemoteEvent")) then
        Events = nil;
    end;

    if Events then
        Events:FireServer(p15, p16);
    end;
end;

local function make(p17: string, p18: table, p19: userdata?) -- Line: 69
    local Instance_new_ret = Instance.new(p17);

    for i, v in pairs(p18) do
        Instance_new_ret[i] = v;
    end;

    if p19 then
        Instance_new_ret.Parent = p19;
    end;

    return Instance_new_ret;
end;

local function itemName(p20: number) -- Line: 76
    -- upvalues: ItemAtlas (copy)
    local v21 = ItemAtlas[p20];

    return not v21 and "Item" or string.gsub(v21.name, "`.", "");
end;

local function clock(p22: number) -- Line: 81
    local math_floor_ret = math.floor(p22);
    local math_max_ret = math.max(0, math_floor_ret);
    local v23 = math_max_ret // 86400;
    local v24 = math_max_ret % 86400 // 3600;

    if v23 > 0 then
        return string.format("%dd %dh", v23, v24);
    end;

    return string.format("%02d:%02d:%02d", v24, math_max_ret % 3600 // 60, math_max_ret % 60);
end;

local function label(p25: userdata, p26: string, p27: number, p28, p29: table?) -- Line: 88
    -- upvalues: FONT (copy)
    local v30 = {
        BackgroundTransparency = 1,
        TextWrapped = true,
        FontFace = FONT,
        Text = p26,
        TextSize = p27,
        TextColor3 = p28,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.new(1, 0, 0, p27 + 6)
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v30) do
        TextLabel[i] = v;
    end;

    if p25 then
        TextLabel.Parent = p25;
    end;

    if p29 then
        for i, v in pairs(p29) do
            TextLabel[i] = v;
        end;
    end;

    return TextLabel;
end;

local function button(p31: userdata, p32: string, p33, u34: boolean, u35: function) -- Line: 99
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret8 (copy), u12 (ref), ACCENT (copy), GameAudio (copy)
    local v36;

    if u34 then
        v36 = p33;
    else
        v36 = Color3_fromRGB_ret8;
    end;

    local v37, v38 = GameConsole.PixelButton(p31, "Button", v36);
    v38.Text = p32;
    v38.TextSize = u12;
    local CaptionShadow = v37:FindFirstChild("CaptionShadow");

    if CaptionShadow and CaptionShadow:IsA("TextLabel") then
        local v39;

        if u34 then
            v39 = p33 == ACCENT;
        else
            v39 = u34;
        end;

        CaptionShadow.Visible = not v39;
    end;

    v37.Size = UDim2.fromOffset(math.max(96, #p32 * u12 * 0.6 + 28), u12 + 22);
    v37.Activated:Connect(function() -- Line: 106
        -- upvalues: u34 (copy), GameAudio (ref), u35 (copy)
        if not u34 then
            GameAudio.Play("TradeError");

            return;
        end;

        GameAudio.Play("DialogConfirm");
        u35();
    end);

    return v37;
end;

local function row(p40: number, p41: number?) -- Line: 117
    -- upvalues: Color3_fromRGB_ret3 (copy), u6 (ref)
    local v42 = {
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
        Name = "Row" .. p40,
        BackgroundColor3 = Color3_fromRGB_ret3,
        LayoutOrder = p40,
        Size = UDim2.new(1, 0, 0, p41 or 0)
    };
    local v43;

    if p41 then
        v43 = Enum.AutomaticSize.None;
    else
        v43 = Enum.AutomaticSize.Y;
    end;

    v42.AutomaticSize = v43;
    local v44 = u6;
    local Frame = Instance.new("Frame");

    for i, v in pairs(v42) do
        Frame[i] = v;
    end;

    if v44 then
        Frame.Parent = v44;
    end;

    local v45 = {
        CornerRadius = UDim.new(0, 6)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v45) do
        UICorner[i] = v;
    end;

    if Frame then
        UICorner.Parent = Frame;
    end;

    local v46 = {
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10),
        PaddingTop = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 8)
    };
    local UIPadding = Instance.new("UIPadding");

    for i, v in pairs(v46) do
        UIPadding[i] = v;
    end;

    if Frame then
        UIPadding.Parent = Frame;
    end;

    return Frame;
end;

local function countdown(p47: userdata, p48: number, p49: string) -- Line: 129
    -- upvalues: u11 (ref), clock (copy)
    table.insert(u11, {
        label = p47,
        at = p48,
        format = p49
    });
    p47.Text = string.format(p49, clock(p48 - workspace:GetServerTimeNow()));
end;

local function clearBody() -- Line: 138
    -- upvalues: u11 (ref), u6 (ref)
    u11 = {};
    local v50 = u6;

    if not v50 then
        return;
    end;

    for _, child in ipairs(v50:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;
end;

local function message(p51: number, p52: string) -- Line: 147
    -- upvalues: row (copy), label (copy), u12 (ref), Color3_fromRGB_ret4 (copy)
    label(row(p51), p52, u12, Color3_fromRGB_ret4, {
        AutomaticSize = Enum.AutomaticSize.Y
    });
end;

local function bountiesPage() -- Line: 152
    -- upvalues: u8 (ref), row (copy), label (copy), u12 (ref), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret5 (copy), button (copy), ACCENT (copy), ReplicatedStorage (copy), countdown (copy), Color3_fromRGB_ret6 (copy), FONT (copy)
    local v53 = u8;

    if not v53.met then
        label(row(1), "Meet Professor Gloom in GLOOMMANOR first. She\'s in the front hall, next to a very tired ghost.", u12, Color3_fromRGB_ret4, {
            AutomaticSize = Enum.AutomaticSize.Y
        });

        return;
    end;

    for i, v in ipairs(v53.bounties or {}) do
        local v54 = row(i);
        local v55 = not v.claimed and v.p >= v.need;
        label(v54, v.text, u12, Color3_fromRGB_ret4, {
            Size = UDim2.new(1, -130, 0, u12 + 6)
        });
        local string_format_ret = string.format("%d / %d   ·   %d Gems, %d Ectoplasm", v.p, v.need, v.gems, v.ecto);
        local v56;

        if v55 then
            v56 = Color3_fromRGB_ret7;
        else
            v56 = Color3_fromRGB_ret5;
        end;

        label(v54, string_format_ret, u12 - 3, v56, {
            Position = UDim2.fromOffset(0, u12 + 6),
            Size = UDim2.new(1, -130, 0, u12 + 2)
        });
        v54.Size = UDim2.new(1, 0, 0, u12 * 2 + 26);
        v54.AutomaticSize = Enum.AutomaticSize.None;
        local v57;

        if v.claimed then
            v57 = label(v54, "Claimed ✓", u12, Color3_fromRGB_ret5, {
                Size = UDim2.fromOffset(110, u12 + 6),
                TextXAlignment = Enum.TextXAlignment.Right
            });
        else
            v57 = button(v54, "Claim", ACCENT, v55, function() -- Line: 172
                -- upvalues: i (copy), ReplicatedStorage (ref)
                local v58 = i;
                local Events = ReplicatedStorage:FindFirstChild("Events");

                if Events then
                    Events = Events:FindFirstChild("Gloom");
                end;

                if not (Events and Events:IsA("RemoteEvent")) then
                    Events = nil;
                end;

                if Events then
                    Events:FireServer("Claim", v58);
                end;
            end);
        end;

        v57.AnchorPoint = Vector2.new(1, 0.5);
        v57.Position = UDim2.new(1, 0, 0.5, 0);
    end;

    local v59 = row(10);
    local v60 = u12 - 2;
    local v61 = {
        BackgroundTransparency = 1,
        Text = "",
        TextWrapped = true,
        FontFace = FONT,
        TextSize = v60,
        TextColor3 = Color3_fromRGB_ret6,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.new(1, 0, 0, v60 + 6)
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v61) do
        TextLabel[i] = v;
    end;

    if v59 then
        TextLabel.Parent = v59;
    end;

    countdown(TextLabel, v53.resetAt or 0, "New bounties in %s");
    local v62 = row(11);
    label(v62, string.format("Free Ghost Jars: %d a day from the Professor (bound to you).", v53.freeJars or 10), u12 - 1, Color3_fromRGB_ret4, {
        Size = UDim2.new(1, -150, 0, u12 * 2 + 6)
    });
    v62.AutomaticSize = Enum.AutomaticSize.None;
    v62.Size = UDim2.new(1, 0, 0, u12 * 2 + 26);
    local v63 = button(v62, v53.jars and "Take jars" or "Taken today", ACCENT, v53.jars == true, function() -- Line: 184
        -- upvalues: ReplicatedStorage (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Gloom");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            Events = nil;
        end;

        if Events then
            Events:FireServer("Jars", nil);
        end;
    end);
    v63.AnchorPoint = Vector2.new(1, 0.5);
    v63.Position = UDim2.new(1, 0, 0.5, 0);

    if v53.kit then
        local v64 = row(12);
        label(v64, "Lost your hunting kit? Gus keeps spares (bound to you).", u12 - 1, Color3_fromRGB_ret4, {
            Size = UDim2.new(1, -150, 0, u12 * 2 + 6)
        });
        v64.AutomaticSize = Enum.AutomaticSize.None;
        v64.Size = UDim2.new(1, 0, 0, u12 * 2 + 26);
        local v65 = button(v64, "Get kit", Color3_fromRGB_ret7, true, function() -- Line: 193
            -- upvalues: ReplicatedStorage (ref)
            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:FindFirstChild("Gloom");
            end;

            if not (Events and Events:IsA("RemoteEvent")) then
                Events = nil;
            end;

            if Events then
                Events:FireServer("Kit", nil);
            end;
        end);
        v65.AnchorPoint = Vector2.new(1, 0.5);
        v65.Position = UDim2.new(1, 0, 0.5, 0);
    end;
end;

local function labPage() -- Line: 199
    -- upvalues: u8 (ref), row (copy), label (copy), u12 (ref), Color3_fromRGB_ret4 (copy), GloomConfig (copy), ItemAtlas (copy), ItemIcon (copy), InventoryConfig (copy), LocalPlayer (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret5 (copy), button (copy), ACCENT (copy), ReplicatedStorage (copy)
    if not u8.lab then
        label(row(1), "The Ecto Lab opens once you\'ve finished \"Spirits in Storage\" (chapter 4 of the story).", u12, Color3_fromRGB_ret4, {
            AutomaticSize = Enum.AutomaticSize.Y
        });

        return;
    end;

    label(row(0), "Ectoplasm comes from manor catches, the lab\'s Spirit Storage Unit and bounties. Boss Goo from busting bosses.", u12, Color3_fromRGB_ret4, {
        AutomaticSize = Enum.AutomaticSize.Y
    });

    for i, v in ipairs(GloomConfig.RECIPES) do
        local v66 = row(i);
        v66.AutomaticSize = Enum.AutomaticSize.None;
        local math_max_ret = math.max(52, u12 * 2 + 26);
        v66.Size = UDim2.new(1, 0, 0, math_max_ret);
        local v67 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(36, 36),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0)
        };
        local Frame = Instance.new("Frame");
        local u68 = v;

        for i2, v2 in pairs(v67) do
            Frame[i2] = v2;
        end;

        if v66 then
            Frame.Parent = v66;
        end;

        local v69 = ItemAtlas[u68.out];

        if v69 then
            ItemIcon.Draw(Frame, v69, UDim2.fromScale(1, 1), true);
        end;

        local v70 = ItemAtlas[u68.out];
        label(v66, string.format("%s%s%s", u68.count <= 1 and "" or u68.count .. " ", not v70 and "Item" or string.gsub(v70.name, "`.", ""), u68.bound and " (bound)" or ""), u12, Color3_fromRGB_ret4, {
            Position = UDim2.fromOffset(44, 0),
            Size = UDim2.new(1, -170, 0, u12 + 6)
        });
        local v71 = {};
        local v72 = true;

        for _, v2 in ipairs(u68.inputs) do
            local v73 = InventoryConfig.Count(LocalPlayer, v2[1]);

            if v73 < v2[2] then
                v72 = false;
            end;

            local string_format = string.format;
            local v74 = ItemAtlas[v2[1]];
            local v75 = not v74 and "Item" or string.gsub(v74.name, "`.", "");
            table.insert(v71, string_format("%s %d/%d", v75, v73, v2[2]));
        end;

        local table_concat_ret = table.concat(v71, "  ·  ");
        local v76;

        if v72 then
            v76 = Color3_fromRGB_ret7;
        else
            v76 = Color3_fromRGB_ret5;
        end;

        label(v66, table_concat_ret, u12 - 3, v76, {
            Position = UDim2.fromOffset(44, u12 + 6),
            Size = UDim2.new(1, -170, 0, u12 + 2)
        });
        local v77 = button(v66, "Make", ACCENT, v72, function() -- Line: 226
            -- upvalues: u68 (copy), ReplicatedStorage (ref)
            local key = u68.key;
            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:FindFirstChild("Gloom");
            end;

            if not (Events and Events:IsA("RemoteEvent")) then
                Events = nil;
            end;

            if Events then
                Events:FireServer("Make", key);
            end;
        end);
        v77.AnchorPoint = Vector2.new(1, 0.5);
        v77.Position = UDim2.new(1, 0, 0.5, 0);
    end;
end;

local function atticPage() -- Line: 232
    -- upvalues: u8 (ref), row (copy), label (copy), u12 (ref), Color3_fromRGB_ret4 (copy), countdown (copy), Color3_fromRGB_ret6 (copy), FONT (copy), Color3_fromRGB_ret5 (copy), button (copy), ACCENT (copy), ReplicatedStorage (copy), u1 (copy)
    local v78 = u8;
    local v79 = row(1);
    local v80 = { "The Ghostking lives in the attic. Catch his ghosts on the jar pads (each catch is a Spirit Charge), walk up to a dark node to power it, then drag him into the field with your Neutron Gun and hold him there." };

    if v78.done then
        if v78.weekly then
            table.insert(v80, "This week: bust him for 100 Lunarium, 2 Boss Goo and 3,000 Gems.");
        else
            table.insert(v80, "Busted this week! He\'s back in Nightmare mode: 600 Gems and 2 Ectoplasm every time.");
        end;
    end;

    for i, v in ipairs(v80) do
        label(v79, v, u12 - 1, Color3_fromRGB_ret4, {
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = i
        });
    end;

    local v81 = {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout = Instance.new("UIListLayout");

    for i, v in pairs(v81) do
        UIListLayout[i] = v;
    end;

    if v79 then
        UIListLayout.Parent = v79;
    end;

    if v78.done then
        local v82 = row(2);
        local v83 = u12 - 2;
        local v84 = {
            BackgroundTransparency = 1,
            Text = "",
            TextWrapped = true,
            FontFace = FONT,
            TextSize = v83,
            TextColor3 = Color3_fromRGB_ret6,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.new(1, 0, 0, v83 + 6)
        };
        local TextLabel = Instance.new("TextLabel");

        for i, v in pairs(v84) do
            TextLabel[i] = v;
        end;

        if v82 then
            TextLabel.Parent = v82;
        end;

        countdown(TextLabel, v78.weekEndsAt or 0, "The Ghostking returns in %s");
        label(v82, string.format("Busted %d time%s so far.", v78.busts or 0, v78.busts == 1 and "" or "s"), u12 - 2, Color3_fromRGB_ret5, {
            Position = UDim2.fromOffset(0, u12 + 6)
        });
        v82.AutomaticSize = Enum.AutomaticSize.None;
        v82.Size = UDim2.new(1, 0, 0, u12 * 2 + 26);
    end;

    local v85 = row(3);
    v85.AutomaticSize = Enum.AutomaticSize.None;
    v85.Size = UDim2.new(1, 0, 0, u12 * 2 + 26);
    local v86;

    if v78.attic == true then
        v86 = v78.inManor == true;
    else
        v86 = false;
    end;

    local v87;

    if v78.attic == true then
        v87 = v78.inManor == true and "Gus is holding the door." or "The attic stairs are in GLOOMMANOR.";
    else
        v87 = v78.atticWhy or "The attic is locked.";
    end;

    local v88;

    if v86 then
        v88 = Color3_fromRGB_ret4;
    else
        v88 = Color3_fromRGB_ret5;
    end;

    label(v85, v87, u12 - 1, v88, {
        Size = UDim2.new(1, -170, 0, u12 * 2 + 6)
    });
    local v89 = button(v85, "Enter the Attic", ACCENT, v86, function() -- Line: 264
        -- upvalues: ReplicatedStorage (ref), u1 (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Gloom");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            Events = nil;
        end;

        if Events then
            Events:FireServer("Attic", nil);
        end;

        u1.Close();
    end);
    v89.AnchorPoint = Vector2.new(1, 0.5);
    v89.Position = UDim2.new(1, 0, 0.5, 0);
end;

local function render() -- Line: 272
    -- upvalues: clearBody (copy), u6 (ref), u7 (copy), u9 (ref), InventoryChrome (copy), u8 (ref), row (copy), label (copy), u12 (ref), Color3_fromRGB_ret4 (copy), bountiesPage (copy), labPage (copy), atticPage (copy)
    clearBody();

    if not u6 then
        return;
    end;

    for i, v in pairs(u7) do
        local v90;

        if i == u9 then
            v90 = InventoryChrome.ButtonColors.Primary;
        else
            v90 = InventoryChrome.ButtonColors.Secondary;
        end;

        v.ImageColor3 = v90;
    end;

    if not u8 or u8.loading then
        label(row(1), "Loading...", u12, Color3_fromRGB_ret4, {
            AutomaticSize = Enum.AutomaticSize.Y
        });

        return;
    end;

    if u9 == "bounties" then
        bountiesPage();

        return;
    end;

    if u9 == "lab" then
        labPage();

        return;
    end;

    atticPage();
end;

local function build() -- Line: 296
    -- upvalues: LocalPlayer (copy), u1 (copy), GameConsole (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), label (copy), Color3_fromRGB_ret7 (copy), InventoryChrome (copy), GameAudio (copy), u9 (ref), render (copy), u7 (copy), u6 (ref), DialogMotion (copy), u12 (ref), u8 (ref), u10 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref), u13 (ref)
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local v91 = {
        Name = "GloomPanel",
        ResetOnSpawn = false,
        DisplayOrder = 42,
        IgnoreGuiInset = true,
        Enabled = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    };
    local ScreenGui = Instance.new("ScreenGui");

    for i, v in pairs(v91) do
        ScreenGui[i] = v;
    end;

    if PlayerGui then
        ScreenGui.Parent = PlayerGui;
    end;

    local v92 = {
        Name = "Dim",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 0.5,
        ZIndex = 1,
        BackgroundColor3 = Color3.new(0, 0, 0),
        Size = UDim2.fromScale(1, 1)
    };
    local TextButton = Instance.new("TextButton");

    for i, v in pairs(v92) do
        TextButton[i] = v;
    end;

    if ScreenGui then
        TextButton.Parent = ScreenGui;
    end;

    TextButton.Activated:Connect(function() -- Line: 302
        -- upvalues: u1 (ref)
        u1.Close();
    end);
    local u93 = GameConsole.Box("ImageLabel", ScreenGui, "Shell", Color3_fromRGB_ret, 0.3);
    u93.AnchorPoint = Vector2.new(0.5, 0.5);
    u93.Position = UDim2.fromScale(0.5, 0.5);
    u93.ZIndex = 2;
    u93.Active = true;
    local v94 = {
        Name = "Head",
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_fromRGB_ret2,
        Position = UDim2.fromOffset(14, 14),
        Size = UDim2.new(1, -28, 0, 40)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v94) do
        Frame[i] = v;
    end;

    if u93 then
        Frame.Parent = u93;
    end;

    local v95 = {
        CornerRadius = UDim.new(0, 6)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v95) do
        UICorner[i] = v;
    end;

    if Frame then
        UICorner.Parent = Frame;
    end;

    local v96 = label(Frame, "GLOOM MANOR", 20, Color3_fromRGB_ret7, {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -60, 1, 0),
        TextYAlignment = Enum.TextYAlignment.Center
    });
    InventoryChrome.Shadow(v96);
    local v97, v98 = GameConsole.PixelButton(Frame, "Close", Color3.fromRGB(220, 90, 90));
    v98.Text = "X";
    v98.TextSize = 16;
    v97.AnchorPoint = Vector2.new(1, 0.5);
    v97.Position = UDim2.new(1, -4, 0.5, 0);
    v97.Size = UDim2.fromOffset(34, 32);
    v97.Activated:Connect(function() -- Line: 320
        -- upvalues: u1 (ref)
        u1.Close();
    end);
    local v99 = {
        Name = "Tabs",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(14, 60),
        Size = UDim2.new(1, -28, 0, 40)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v99) do
        Frame2[i] = v;
    end;

    if u93 then
        Frame2.Parent = u93;
    end;

    local v100 = {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout = Instance.new("UIListLayout");

    for i, v in pairs(v100) do
        UIListLayout[i] = v;
    end;

    if Frame2 then
        UIListLayout.Parent = Frame2;
    end;

    for i, v in ipairs({ { "bounties", "Bounties" }, { "lab", "Ecto Lab" }, { "attic", "Attic" } }) do
        local v101, v102 = GameConsole.PixelButton(Frame2, "Tab" .. v[1], Color3_fromRGB_ret);
        v102.Text = v[2];
        v102.TextSize = 16;
        v101.LayoutOrder = i;
        v101.Size = UDim2.new(0.3333333333333333, -6, 1, 0);
        local u103 = v[1];
        v101.Activated:Connect(function() -- Line: 332
            -- upvalues: GameAudio (ref), u9 (ref), u103 (copy), render (ref)
            GameAudio.Play("InventorySelect");
            u9 = u103;
            render();
        end);
        u7[u103] = v101;
    end;

    local v104 = {
        Name = "Body",
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        ScrollBarThickness = 6,
        BackgroundColor3 = Color3_fromRGB_ret2,
        Position = UDim2.fromOffset(14, 106),
        Size = UDim2.new(1, -28, 1, -120),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y
    };
    local ScrollingFrame = Instance.new("ScrollingFrame");

    for i, v in pairs(v104) do
        ScrollingFrame[i] = v;
    end;

    if u93 then
        ScrollingFrame.Parent = u93;
    end;

    local v105 = {
        CornerRadius = UDim.new(0, 6)
    };
    local UICorner2 = Instance.new("UICorner");

    for i, v in pairs(v105) do
        UICorner2[i] = v;
    end;

    if ScrollingFrame then
        UICorner2.Parent = ScrollingFrame;
    end;

    local v106 = {
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 8)
    };
    local UIPadding = Instance.new("UIPadding");

    for i, v in pairs(v106) do
        UIPadding[i] = v;
    end;

    if ScrollingFrame then
        UIPadding.Parent = ScrollingFrame;
    end;

    local v107 = {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout2 = Instance.new("UIListLayout");

    for i, v in pairs(v107) do
        UIListLayout2[i] = v;
    end;

    if ScrollingFrame then
        UIListLayout2.Parent = ScrollingFrame;
    end;

    u6 = ScrollingFrame;
    local Vector2_zero = Vector2.zero;

    local function layout() -- Line: 349
        -- upvalues: DialogMotion (ref), ScreenGui (copy), Vector2_zero (ref), u93 (copy), layout (copy), u12 (ref), u8 (ref), render (ref)
        local v108 = DialogMotion.Viewport(ScreenGui);

        if v108 == Vector2_zero then
            return;
        end;

        if DialogMotion.DeferLayout(u93, layout) then
            return;
        end;

        Vector2_zero = v108;
        local math_round_ret = math.round(v108.X * 0.92);
        local math_clamp_ret = math.clamp(math_round_ret, 300, 640);
        local math_round_ret2 = math.round(v108.Y * 0.86);
        local math_clamp_ret2 = math.clamp(math_round_ret2, 240, 480);
        u93.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
        local v109 = u12;
        u12 = (math_clamp_ret2 < 320 or math_clamp_ret < 420) and 14 or 16;

        if v109 ~= u12 and u8 then
            render();
        end;
    end;

    layout();
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
    ScreenGui.Destroying:Once(function() -- Line: 363
        -- upvalues: DialogMotion (ref), u93 (copy), u10 (ref), u2 (ref), ScreenGui (copy), u3 (ref), u4 (ref), u5 (ref), u6 (ref), u13 (ref)
        DialogMotion.Stop(u93);

        if u10 then
            u10:Disconnect();
            u10 = nil;
        end;

        if u2 == ScreenGui then
            u2 = nil;
            u3 = nil;
            u4 = nil;
            u5 = nil;
            u6 = nil;
            u13 = false;
        end;
    end);
    u2 = ScreenGui;
    u3 = TextButton;
    u4 = u93;
    u5 = layout;
end;

function u1.IsOpen() -- Line: 384
    -- upvalues: u2 (ref), u13 (ref)
    local v110;

    if u2 == nil then
        v110 = false;
    else
        v110 = u2.Enabled and not u13;
    end;

    return v110;
end;

function u1.Update(p111) -- Line: 388
    -- upvalues: u8 (ref), u1 (copy), render (copy)
    u8 = p111;

    if u1.IsOpen() then
        render();
    end;
end;

function u1.Open(p112: any, p113: string?) -- Line: 393
    -- upvalues: u2 (ref), build (copy), u13 (ref), u14 (ref), u8 (ref), u9 (ref), u3 (ref), u5 (ref), render (copy), GameAudio (copy), u4 (ref), DialogMotion (copy), ReplicatedStorage (copy), u10 (ref), RunService (copy), u11 (ref), clock (copy)
    if not u2 then
        build();
    end;

    local v114 = u2;
    local v115 = v114.Enabled and not u13;
    u14 = u14 + 1;
    u13 = false;

    if p112 then
        u8 = p112;
    end;

    if p113 then
        u9 = p113;
    end;

    v114.Enabled = true;

    if u3 then
        u3.Visible = true;
    end;

    if u5 then
        u5();
    end;

    render();

    if not v115 then
        GameAudio.Play("DialogOpen");

        if u4 then
            u4.Visible = true;
            DialogMotion.Open(u4, {
                shadeAlpha = 0.5,
                shade = u3
            });
        end;
    end;

    if not p112 then
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Gloom");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            Events = nil;
        end;

        if Events then
            Events:FireServer("State", nil);
        end;
    end;

    if not u10 then
        u10 = RunService.Heartbeat:Connect(function() -- Line: 414
            -- upvalues: u11 (ref), clock (ref)
            local ServerTimeNow = workspace:GetServerTimeNow();

            for _, v in ipairs(u11) do
                if v.label.Parent then
                    v.label.Text = string.format(v.format, clock(v.at - ServerTimeNow));
                end;
            end;
        end);
    end;
end;

function u1.Close() -- Line: 423
    -- upvalues: u2 (ref), u13 (ref), u14 (ref), GameAudio (copy), u10 (ref), u3 (ref), u4 (ref), DialogMotion (copy)
    if not (u2 and (u2.Enabled and not u13)) then
        return;
    end;

    u13 = true;
    u14 = u14 + 1;
    local u116 = u14;
    GameAudio.Play("DialogClose");

    if u10 then
        u10:Disconnect();
        u10 = nil;
    end;

    local u117 = u2;

    local function finish() -- Line: 434
        -- upvalues: u116 (copy), u14 (ref), u13 (ref), u117 (copy), u3 (ref)
        if u116 ~= u14 then
            return;
        end;

        u13 = false;

        if u117 and u117.Parent then
            u117.Enabled = false;
        end;

        if u3 and u3.Parent then
            u3.Visible = false;
        end;
    end;

    if u4 then
        DialogMotion.Close(u4, {
            shade = u3
        }, finish);

        return;
    end;

    if u116 ~= u14 then
        return;
    end;

    u13 = false;

    if u117 and u117.Parent then
        u117.Enabled = false;
    end;

    if u3 and u3.Parent then
        u3.Visible = false;
    end;
end;

UserInputService.InputBegan:Connect(function(p118, p119) -- Line: 451
    -- upvalues: u1 (copy)
    if p119 or not u1.IsOpen() then
        return;
    end;

    if p118.KeyCode == Enum.KeyCode.Escape or p118.KeyCode == Enum.KeyCode.ButtonB then
        u1.Close();
    end;
end);

return u1;