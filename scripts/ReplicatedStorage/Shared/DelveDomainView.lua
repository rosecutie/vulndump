-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local DelveDomains = require(script_Parent.DelveDomains);
local DungeonPanel = require(script_Parent.DungeonPanel);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local TileConfig = require(script_Parent.TileConfig);
local AssetImages = require(script_Parent.AssetImages);
local u1 = {};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(204, 236, 250);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 216, 120);
local Color3_fromRGB_ret3 = Color3.fromRGB(141, 249, 197);
local Color3_fromRGB_ret4 = Color3.fromRGB(228, 194, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(14, 43, 64);
local Color3_fromRGB_ret6 = Color3.fromRGB(20, 69, 85);
local u2 = {
    afterimage = {
        icon = "souls",
        accent = Color3_fromRGB_ret4,
        fill = Color3.fromRGB(50, 35, 86)
    },
    tempo = {
        icon = "crit",
        accent = Color3_fromRGB_ret3,
        fill = Color3_fromRGB_ret6
    },
    fracture = {
        icon = "break",
        accent = Color3_fromRGB_ret2,
        fill = Color3.fromRGB(72, 50, 24)
    },
    wardcraft = {
        icon = "def",
        accent = Color3.fromRGB(147, 211, 255),
        fill = Color3.fromRGB(25, 56, 99)
    },
    catalyst = {
        icon = "dmg",
        accent = Color3.fromRGB(255, 183, 165),
        fill = Color3.fromRGB(88, 39, 50)
    },
    kinship = {
        icon = "party",
        accent = Color3.fromRGB(182, 237, 145),
        fill = Color3.fromRGB(34, 70, 45)
    }
};
local u3 = {
    combat = "Combat",
    elite = "Elite",
    reward = "Reward",
    boss = "Boss",
    occurrence = "Occurrence",
    respite = "Respite"
};

local function label(p4: userdata, p5: string, p6: string, p7: number, p8, p9: number, p10: number, p11: number, p12: number, p13: boolean?, p14: boolean?) -- Line: 50
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p5;
    TextLabel.BackgroundTransparency = 1;
    local v15;

    if p13 then
        v15 = InventoryChrome.FONT;
    else
        v15 = InventoryChrome.FONT_SEMI;
    end;

    TextLabel.FontFace = v15;
    TextLabel.TextColor3 = p8;
    TextLabel.Text = p6;
    TextLabel.TextWrapped = p14 == true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextScaled = true;
    TextLabel.Position = UDim2.fromOffset(p9, p10);
    TextLabel.Size = UDim2.fromOffset(p11, p12);
    TextLabel.ZIndex = 7;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MinTextSize = 10;
    UITextSizeConstraint.MaxTextSize = p7;
    UITextSizeConstraint.Parent = TextLabel;
    TextLabel.Parent = p4;

    return TextLabel;
end;

local function key(p16: userdata, p17: string, p18: string, p19: number, p20: number, p21: number, u22: function) -- Line: 72
    -- upvalues: GameConsole (copy), GameAudio (copy)
    local v23, v24 = GameConsole.PixelButton(p16, p17, Color3.fromRGB(42, 85, 116));
    v23.Position = UDim2.fromOffset(p19, p20);
    v23.Size = UDim2.fromOffset(p21, 44);
    v23.ZIndex = 6;
    v24.Text = p18;
    v24.TextSize = 13;
    v23.Activated:Connect(function() -- Line: 80
        -- upvalues: GameAudio (ref), u22 (copy)
        GameAudio.Play("Click");
        u22();
    end);
end;

local function tile(p25: userdata, p26: string, p27, p28: number, p29: number, p30: number, p31: number, p32: number, u33: function) -- Line: 86
    -- upvalues: GameConsole (copy), GameAudio (copy)
    local v34 = GameConsole.Box("ImageButton", p25, p26, p27, 0);
    v34:SetAttribute("WinterCap", false);
    v34.Position = UDim2.fromOffset(p28, p29);
    v34.Size = UDim2.fromOffset(p30, p31);
    v34.ZIndex = 5;
    v34.SelectionOrder = p32;
    v34.Selectable = true;
    GameConsole.Pressable(v34);
    v34.Activated:Connect(function() -- Line: 96
        -- upvalues: GameAudio (ref), u33 (copy)
        GameAudio.Play("Click");
        u33();
    end);

    return v34, v34:FindFirstChild("ChatFill");
end;

function u1.Draft(p35: userdata, p36, p37: table, u38: function, p39: function) -- Line: 103
    -- upvalues: UserInputService (copy), label (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy), DelveDomains (copy), u2 (copy), tile (copy), DungeonPanel (copy), key (copy)
    local v40 = #p37.hand;
    local v41;

    if p36.X < 620 then
        v41 = p36.Y > p36.X;
    else
        v41 = false;
    end;

    local v42 = not v41 and p36.Y < 450;
    local v43;

    if v40 == 4 then
        v43 = v42 or p36.X < 900;
    else
        v43 = false;
    end;

    local v44 = v41 and 1 or (v43 and 2 or v40);
    local math_ceil_ret = math.ceil(v40 / v44);
    local v45 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse;
    local math_min_ret = math.min(p36.X - 20, v41 and 442 or (v40 == 4 and 1010 or 840));
    local math_floor_ret = math.floor(math_min_ret);
    local v46;

    if v41 then
        v46 = math_ceil_ret * 150 + 152;
    else
        v46 = v43 and 460 or 438;
    end;

    local math_min_ret2 = math.min(p36.Y - 12, v46);
    local math_floor_ret2 = math.floor(math_min_ret2);
    local v47 = math_floor_ret - 17;
    local v48 = v42 and 5 or 10;
    local v49 = v42 and 41 or (v41 and 80 or 68);
    local v50 = v42 and 48 or 58;
    local v51 = v42 and 4 or 8;
    local math_floor_ret3 = math.floor((v47 - v48 * 2 - (v44 - 1) * v51) / v44);
    local math_floor_ret4 = math.floor((math_floor_ret2 - 18 - v49 - v50 - (math_ceil_ret - 1) * v51) / math_ceil_ret);
    local v52;

    if p37.replacement then
        v52 = "Replace " .. p37.replacement;
    else
        v52 = p37.enhanced and "Choose an enhanced blessing" or "Choose a blessing";
    end;

    local v53 = label(p35, "Deadline", "", v42 and 14 or 17, Color3_fromRGB_ret2, v47 - 64, 2, 54, 22, true);
    v53.TextXAlignment = Enum.TextXAlignment.Right;
    label(p35, "Head", v52, v42 and 16 or 20, Color3_new_ret, 10, 2, v47 - 76, 23, true);
    local v54;

    if p37.replacement then
        v54 = "Your kit changed. Choose a free " .. (p37.enhanced and "enhanced " or "") .. "replacement.";
    else
        v54 = p37.boss .. "   ·   Weak to " .. p37.bossHint;
    end;

    label(p35, "BossHint", v54, v42 and 12 or 14, Color3_new_ret, 10, 24, v47 - 20, v49 - 26, false, true).TextYAlignment = Enum.TextYAlignment.Center;
    local v55 = {};
    local v56 = {};

    for i, v in p37.hand do
        local v57 = DelveDomains.CARDS[v];
        local v58 = DelveDomains.FAMILIES[v57.family];
        local v59 = u2[v57.family];
        local v60 = DelveDomains.Count(p37.owned, v57.family);
        local v61 = v58.name .. (v60 >= 2 and " · Active" or (v60 == 1 and " 1/2" or " 0/2"));
        local v62 = (v60 == 1 and "Unlocks" or (v60 >= 2 and "Active" or "Pair")) .. " · " .. v58.desc;
        local v63 = (not v45 and "" or "[" .. i .. "] ") .. v57.name;
        local v64;

        if p37.enhanced then
            v64 = v57.enhanced;
        else
            v64 = v57.desc;
        end;

        local v65 = v49 + math.floor((i - 1) / v44) * (math_floor_ret4 + v51);

        local function pick() -- Line: 144
            -- upvalues: u38 (copy), v (copy)
            u38(v);
        end;

        local v66, v67 = tile(p35, "Blessing_" .. v, v59.fill, v48 + (i - 1) % v44 * (math_floor_ret3 + v51), v65, math_floor_ret3, math_floor_ret4, i, pick);
        v55[i] = v66;
        v56[i] = pick;
        local v68 = math_floor_ret3 - 17;
        local v69 = v41 or v43;
        local v70 = v42 and v69 and 16 or ((v69 or v42) and 24 or 40);
        local v71 = v69 and v42 and 18 or (v69 and 29 or (v42 and 24 or 48));
        DungeonPanel.DrawUiIcon(v67, v59.icon, v70, 7).Position = UDim2.fromOffset(6, (math.floor((v71 - v70) / 2)));
        local v72 = not v69 and 0 or math.floor(v68 * 0.41);
        label(v67, "Name", v63, v42 and 14 or 17, Color3_new_ret, v70 + 11, 0, v68 - v70 - 16 - v72, v71, true);
        local v73;

        if v69 then
            v73 = v72 - 6;
        else
            v73 = v68 - 16;
        end;

        local v74 = label(v67, "Family", v61, v42 and 12 or 14, v59.accent, not v69 and 8 or v68 - v72, v69 and 0 or v71, v73, not v69 and (v42 and 18 or 24) or v71, true);

        if v69 then
            v74.TextXAlignment = Enum.TextXAlignment.Right;
        end;

        local v75 = v71 + (v69 and 0 or (v42 and 18 or 24));
        local math_floor_ret5 = math.floor((math_floor_ret4 - 18 - v75 - 2) / 2);
        label(v67, "Effect", v64, v42 and 12 or (v69 and 13 or 15), Color3_new_ret, 7, v75, v68 - 14, math_floor_ret5, false, true);
        label(v67, "Pair", v62, v42 and 11 or (v69 and 12 or 14), v59.accent, 7, v75 + math_floor_ret5 + 2, v68 - 14, math_floor_ret5, false, true);
    end;

    local v76 = math_floor_ret2 - 18 - v50 + math.floor((v50 - 44) / 2);
    local v77 = v41 and 66 or 100;
    local v78 = p37.redraw and (v41 and 106 or 150) or 0;
    local v79 = label(p35, "Auto", "Auto-pick · " .. DelveDomains.CARDS[p37.hand[1]].name, v41 and 12 or 14, Color3_new_ret, v48, v76, v47 - v48 * 3 - v77 - v78, 44, true, true);
    key(p35, "Minimize", v45 and "[M] Hide" or "Hide", v47 - v48 - v77, v76, v77, p39);

    local function redraw() -- Line: 173
        -- upvalues: u38 (copy)
        u38(nil);
    end;

    if p37.redraw then
        key(p35, "Redraw", v45 and not v41 and "[R] Free redraw" or "Free redraw", v47 - v48 - v77 - v78 - 4, v76, v78, redraw);
    end;

    local v80 = {
        size = UDim2.fromOffset(math_floor_ret, math_floor_ret2),
        clock = v53,
        fallback = v79,
        first = v55[1],
        actions = v56
    };

    if not p37.redraw then
        redraw = nil;
    end;

    v80.redraw = redraw;

    return v80;
end;

function u1.Routes(u81: userdata, p82, u83: table, u84: userdata) -- Line: 184
    -- upvalues: UserInputService (copy), tile (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), DungeonPanel (copy), u3 (copy), label (copy), Color3_new_ret (copy), GameConsole (copy)
    local v85 = p82.X < 620;
    local v86 = not v85 and p82.Y < 480;
    local v87;

    if v85 then
        v87 = math.min(380, p82.X - 28);
    elseif v86 then
        v87 = math.clamp(p82.X - 366, 410, 560);
    else
        v87 = math.min(656, p82.X - 40);
    end;

    local math_floor_ret = math.floor(v87);
    local u88 = #u83.doors == 2;
    local v89 = u88 and (v85 and 102 or 120) or 66;
    local v90;

    if u88 and v85 then
        v90 = v89 * 2 + 5;
    else
        v90 = v89;
    end;

    local v91;

    if u88 and not v85 then
        v91 = math.floor((math_floor_ret - 5) / 2);
    else
        v91 = math_floor_ret;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "RouteVote";
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 7;
    Frame.AnchorPoint = Vector2.new(0.5, 1);
    Frame.Size = UDim2.fromOffset(math_floor_ret, v90);
    Frame.Position = UDim2.new(0.5, 0, 0, (v85 or not UserInputService.TouchEnabled) and -6 or -58);
    Frame.Parent = u81;
    local v92 = nil;
    local u93 = {};
    local locked = u83.locked;

    local function vote(p94: number) -- Line: 206
        -- upvalues: u88 (copy), locked (ref), Frame (copy), u81 (copy), u84 (copy), u83 (copy)
        if u88 and (not locked and (Frame.Visible and (Frame.Parent and u81.Visible))) then
            u84:FireServer("domainVote", u83.ballot, p94);
        end;
    end;

    if u88 then
        local v95 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse;

        for i, v in u83.doors do
            local u97, u98 = tile(Frame, "Door" .. i, Color3_fromRGB_ret5, v85 and 0 or (v91 + 5) * (i - 1), not v85 and 0 or (v89 + 5) * (i - 1), v91, v89, i, function() -- Line: 216
                -- upvalues: i (copy), u88 (copy), locked (ref), Frame (copy), u81 (copy), u84 (copy), u83 (copy)
                local v96 = i;

                if u88 and (not locked and (Frame.Visible and (Frame.Parent and u81.Visible))) then
                    u84:FireServer("domainVote", u83.ballot, v96);
                end;
            end);

            if i == 1 then
                v92 = u97;
            end;

            local v99 = v91 - 17;
            local v100;

            if v.kind == "elite" then
                v100 = Color3_fromRGB_ret4;
            elseif v.kind == "reward" then
                v100 = Color3_fromRGB_ret2;
            elseif v.kind == "occurrence" then
                v100 = Color3_fromRGB_ret;
            else
                v100 = Color3_fromRGB_ret3;
            end;

            DungeonPanel.DrawUiIcon(u98, v.kind == "elite" and "crown" or (v.kind == "reward" and "trophy" or (v.kind == "respite" and "heal" or (v.kind == "occurrence" and "scroll" or "gate"))), 18, 7).Position = UDim2.fromOffset(4, 1);
            local v101 = (not v95 and "" or "[" .. i .. "] ") .. (v.event or u3[v.kind]);
            local v102 = v86 and 92 or math.min(190, v99 - 115);
            label(u98, "Domain", v101, v86 and 12 or 14, v100, 25, 0, v102, 20, true);
            local u103 = label(u98, "Votes", "", 12, Color3_new_ret, v102 + 25, 0, v99 - v102 - 30, 20, true);
            u103.TextXAlignment = Enum.TextXAlignment.Right;
            local v104 = v85 and 21 or 31;
            local v105;

            if v.frenzied then
                v105 = Color3_fromRGB_ret2;
            else
                v105 = Color3_new_ret;
            end;

            label(u98, "Map", (v.frenzied and "Frenzied · " or "") .. v.map .. (v.leyline == "" and "" or " · " .. v.leyline), 13, v105, 6, 20, v99 - 12, v104, true, true);
            label(u98, "Danger", (v.event and "Occurrence · " or "") .. v.desc, v86 and 11 or 12, Color3_fromRGB_ret, 6, v104 + 20, v99 - 12, v89 - 40 - v104, false, true);

            u93[i] = function(p106: table) -- Line: 237
                -- upvalues: i (copy), u103 (copy), Color3_fromRGB_ret3 (ref), Color3_new_ret (ref), u98 (copy), Color3_fromRGB_ret5 (ref), u97 (copy)
                local v107 = p106.vote == i;
                u103.Text = (v107 and "Your vote" or (i == 1 and "Default" or "Vote")) .. " · " .. p106.doors[i].votes;
                local v108;

                if v107 then
                    v108 = Color3_fromRGB_ret3;
                else
                    v108 = Color3_new_ret;
                end;

                u103.TextColor3 = v108;
                local v109;

                if v107 then
                    v109 = Color3.fromRGB(14, 76, 65);
                else
                    v109 = Color3_fromRGB_ret5;
                end;

                u98.BackgroundColor3 = v109;
                u97.Interactable = not p106.locked;
            end;
        end;
    else
        local v110 = GameConsole.Box("ImageLabel", Frame, "NextRoom", Color3_fromRGB_ret5, 0);
        v110:SetAttribute("WinterCap", false);
        v110.Size = UDim2.fromScale(1, 1);
        local ChatFill = v110:FindFirstChild("ChatFill");
        DungeonPanel.DrawUiIcon(ChatFill, u83.kind == "boss" and "boss" or "gate", 28, 7).Position = UDim2.fromOffset(6, 10);
        label(ChatFill, "Next", (u83.kind ~= "boss" and "Combat" or u83.boss) .. " · " .. u83.map, 15, Color3_fromRGB_ret2, 40, 0, math_floor_ret - 65, 22, true);
        local v111;

        if u83.kind == "boss" then
            v111 = "Weak to " .. u83.bossHint;
        else
            v111 = u83.giftRoom and "Your party already has every blessing." or "Clear the waves for a free blessing redraw.";
        end;

        label(ChatFill, "Hint", v111, 12, Color3_new_ret, 40, 22, math_floor_ret - 65, 26, false, true);
    end;

    local function update(p112: table) -- Line: 260
        -- upvalues: locked (ref), u93 (copy)
        locked = p112.locked;

        for _, v in u93 do
            v(p112);
        end;
    end;

    locked = u83.locked;

    for _, v in u93 do
        v(u83);
    end;

    return {
        root = Frame,
        update = update,
        first = v92,
        vote = vote
    };
end;

function u1.Gift(p113: userdata) -- Line: 270
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret5 (copy), script_Parent (copy), label (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), DelveDomains (copy), Color3_fromRGB_ret2 (copy), GameAudio (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "DelveGift";
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.DisplayOrder = 12;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.Parent = p113;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = ScreenGui;
    local v114 = GameConsole.Box("ImageLabel", ScreenGui, "FireflyGift", Color3_fromRGB_ret5, 0);
    v114:SetAttribute("WinterCap", false);
    v114.AnchorPoint = Vector2.new(0.5, 0);
    v114.Size = UDim2.fromOffset(312, 74);
    v114.ZIndex = 9;
    local ChatFill = v114:FindFirstChild("ChatFill");
    ChatFill.ZIndex = 9;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Firefly";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    local v115, v116, v117 = require(script_Parent.FireflyFrames).Get("Icons", "Firefly", 0);
    ImageLabel.Image = v115;
    ImageLabel.ImageRectOffset = v116;
    ImageLabel.ImageRectSize = v117;
    ImageLabel.Position = UDim2.fromOffset(1, 2);
    ImageLabel.Size = UDim2.fromOffset(52, 52);
    ImageLabel.ZIndex = 10;
    ImageLabel.Parent = ChatFill;

    local function line(p118: string, p119: string, p120: number, p121, p122: boolean) -- Line: 298
        -- upvalues: label (ref), ChatFill (copy)
        local v123 = label(ChatFill, p118, p119, 13, p121, 57, p120, 0, 18, p122);
        v123.Size = UDim2.new(1, -61, 0, 18);
        v123.ZIndex = 10;
    end;

    local v124 = label(ChatFill, "Speaker", "Firefly", 13, Color3_fromRGB_ret3, 57, 0, 0, 18, true);
    v124.Size = UDim2.new(1, -61, 0, 18);
    v124.ZIndex = 10;
    local v125 = label(ChatFill, "Dialogue", "You were going to pick just one?", 13, Color3_new_ret, 57, 19, 0, 18, false);
    v125.Size = UDim2.new(1, -61, 0, 18);
    v125.ZIndex = 10;
    local v126 = label(ChatFill, "Gift", string.format("%d enhanced blessings for everyone!", DelveDomains.CARD_COUNT), 13, Color3_fromRGB_ret2, 57, 38, 0, 18, true);
    v126.Size = UDim2.new(1, -61, 0, 18);
    v126.ZIndex = 10;
    GameAudio.Play("DungeonHealBuff", nil, 0.85, 1.12);

    return {
        root = ScreenGui,
        panel = v114,
        scale = UIScale
    };
end;

function u1.Track(u127: userdata, u128: userdata, u129: userdata) -- Line: 312
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret5 (copy), DungeonPanel (copy), AssetImages (copy), label (copy), Color3_new_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), TileConfig (copy), UserInputService (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "DomainObjective";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Visible = false;
    Frame.ZIndex = 2;
    Frame.Parent = u127;
    local v130 = {
        respite = "heal",
        conduit = "crit",
        light = "def"
    };
    local u131 = {};

    for i = 1, 2 do
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Landing" .. i;
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.BorderSizePixel = 0;
        Frame2.Size = UDim2.fromOffset(48, 4);
        Frame2.Parent = Frame;
        local v132 = Frame2:Clone();
        v132.Name = "Glow";
        v132.Size = UDim2.new(1, 6, 1, 5);
        v132.Position = UDim2.fromScale(0.5, 0.5);
        v132.BackgroundTransparency = 0.68;
        v132.Parent = Frame2;
        local v133 = GameConsole.Box("ImageLabel", Frame2, "Marker", Color3_fromRGB_ret5, 0);
        v133:SetAttribute("WinterCap", false);
        v133.AnchorPoint = Vector2.new(0.5, 1);
        v133.Size = UDim2.fromOffset(97, 40);
        local ChatFill = v133:FindFirstChild("ChatFill");
        local v134 = {};

        for i2, v in v130 do
            v134[i2] = DungeonPanel.DrawUiIcon(ChatFill, v, 20, 4);
        end;

        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Bell";
        ImageLabel.Size = UDim2.fromOffset(22, 22);
        ImageLabel.Image = AssetImages.Get("p_bell.png");
        ImageLabel.ImageRectSize = Vector2.new(32, 32);
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Parent = ChatFill;
        v134.bell = ImageLabel;
        u131[i] = {
            pad = Frame2,
            rim = v132,
            tag = v133,
            icons = v134,
            text = label(ChatFill, "Action", "", 12, Color3_new_ret, 23, 0, 56, 21, true)
        };
    end;

    local u135, u136 = GameConsole.PixelButton(Frame, "BorrowLight", Color3.fromRGB(83, 55, 124));
    u135.Size = UDim2.fromOffset(206, 52);
    u135.AnchorPoint = Vector2.new(0.5, 0.5);
    u135.ZIndex = 6;
    u136.TextSize = 13;
    u136.TextWrapped = true;
    local u137 = nil;

    local function claim() -- Line: 365
        -- upvalues: u137 (ref), u127 (copy), Frame (copy), u135 (copy), u129 (copy)
        if u137 and (u127.Enabled and (Frame.Visible and u135.Visible)) then
            u129:FireServer("domainUse", u137);
        end;
    end;

    u135.Activated:Connect(claim);

    return {
        paint = function(p138: any, p139: number, p140: boolean) -- Line: 372, Name: paint
            -- upvalues: u128 (copy), u137 (ref), Frame (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret2 (ref), TileConfig (ref), u131 (copy), UserInputService (ref), u136 (copy), u135 (copy)
            local domains = p138.domains;
            local v141;

            if domains then
                v141 = domains.objective;
            else
                v141 = nil;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v142 = u128.Character and u128.Character.PrimaryPart;
            u137 = nil;

            if not (v141 and (v142 and (workspace_CurrentCamera and (p138.phase == "fight" and (p138.status == "alive" and not p140))))) then
                Frame.Visible = false;

                return;
            end;

            Frame.Visible = true;
            local kind = v141.kind;
            local v143;

            if kind == "respite" then
                v143 = Color3_fromRGB_ret3;
            elseif kind == "light" then
                v143 = Color3_fromRGB_ret4;
            else
                v143 = Color3_fromRGB_ret2;
            end;

            local ViewportSize = workspace_CurrentCamera.ViewportSize;
            local Position = v142.Position;
            local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
            local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;

            for i, v in u131 do
                local v144 = v141.points[i];

                if v144 then
                    local Vector3_new_ret = Vector3.new(v144.x * TILE_SIZE_X, (v144.y - 0.45) * TILE_SIZE_Y, Position.Z);
                    local v145, v146 = workspace_CurrentCamera:WorldToViewportPoint(Vector3_new_ret);

                    if v146 then
                        local v147 = workspace_CurrentCamera:WorldToViewportPoint(Vector3_new_ret + Vector3.new(0, TILE_SIZE_Y, 0));
                        local math_abs_ret = math.abs(v145.Y - v147.Y);
                        local v148 = v141.first == i;
                        local v149;

                        if v148 then
                            v149 = Color3_fromRGB_ret3;
                        else
                            v149 = v143;
                        end;

                        v.pad.Visible = true;
                        local rim = v.rim;
                        v.pad.BackgroundColor3 = v149;
                        rim.BackgroundColor3 = v149;
                        v.pad.Position = UDim2.fromScale(v145.X / ViewportSize.X, v145.Y / ViewportSize.Y);
                        v.pad.Size = UDim2.new(math_abs_ret * 1.85 / ViewportSize.X, 0, 0, 4);
                        v.tag.Position = UDim2.new(0.5, 0, 0, -math.clamp(math_abs_ret * 1.6, 28, 80));
                        local v150 = i;
                        local v151 = v;

                        for i2, v2 in v.icons do
                            v2.Visible = kind == i2;
                        end;

                        v151.text.TextColor3 = v149;
                        local text = v151.text;
                        local v152;

                        if kind == "bell" then
                            v152 = "Strike";
                        elseif kind == "respite" then
                            v152 = "+15% HP";
                        elseif kind == "light" then
                            v152 = "Ward";
                        elseif v148 then
                            v152 = "Lit";
                        elseif p139 < v141.ends then
                            v152 = "Jump " .. math.ceil(v141.ends - p139) .. "s";
                        else
                            v152 = "Pad " .. v150;
                        end;

                        text.Text = v152;

                        if kind == "light" and (math.abs(Position.X / TILE_SIZE_X - v144.x) <= 1.5 and math.abs(Position.Y / TILE_SIZE_Y - v144.y) <= 1.1) then
                            if p138.shield >= math.round(p138.maxHp * 0.1) then
                                v151.text.Text = "Guarded";
                            else
                                local PreferredInput = UserInputService.PreferredInput;
                                u136.Text = (PreferredInput == Enum.PreferredInput.Touch and "" or (PreferredInput == Enum.PreferredInput.Gamepad and "[R3] " or "[J] ")) .. "Take 10% ward\nFlask cooldown 6s";
                                u137 = domains.ballot;
                                u135.Position = UDim2.fromScale(0.5, ViewportSize.Y < 480 and 0.69 or 0.67);
                            end;
                        end;
                    else
                        v.pad.Visible = false;
                    end;
                else
                    v.pad.Visible = false;
                end;
            end;

            u135.Visible = u137 ~= nil;
        end,

        claim = claim,
        layer = Frame
    };
end;

function u1.Build(u153: userdata, p154: table) -- Line: 431
    -- upvalues: DelveDomains (copy), InventoryChrome (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy), u2 (copy), Color3_fromRGB_ret (copy)
    local u155 = {};

    for i, v in p154 do
        if DelveDomains.CARDS[i] and v > 0 then
            table.insert(u155, i);
        end;
    end;

    table.sort(u155, function(p156, p157) -- Line: 436
        -- upvalues: DelveDomains (ref)
        local v158 = DelveDomains.CARDS[p156];
        local v159 = DelveDomains.CARDS[p157];

        if v158.family == v159.family then
            return v158.name < v159.name;
        end;

        return v158.family < v159.family;
    end);

    local function row(p160: string, p161: string, p162, p163: number) -- Line: 440
        -- upvalues: u155 (copy), InventoryChrome (ref), Color3_new_ret (ref), u153 (copy)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Blessing" .. p163;
        TextLabel.LayoutOrder = (#u155 + 1) * -2 + p163;
        TextLabel.ZIndex = 14;
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Size = UDim2.new(1, -8, 0, 0);
        TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextWrapped = true;
        TextLabel.FontFace = InventoryChrome.FONT_SEMI;
        TextLabel.TextSize = 12;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.RichText = true;
        TextLabel.Text = string.format("<font color=\"#%s\"><b>%s</b></font>\n%s", p162:ToHex(), p160, p161);
        TextLabel.Parent = u153;
    end;

    if #u155 == DelveDomains.CARD_COUNT then
        row("Firefly\'s gift", string.format("%d enhanced blessings · All pairs active", #u155), Color3_fromRGB_ret2, 0);
    end;

    local v164 = "";

    for i, v in u155 do
        local v165 = DelveDomains.CARDS[v];

        if v165.family ~= v164 then
            v164 = v165.family;
            local v166 = DelveDomains.FAMILIES[v165.family];
            local v167 = DelveDomains.Count(p154, v165.family) >= 2;
            row(v166.name .. (v167 and " · Pair active" or " · 1/2"), v166.desc, u2[v165.family].accent, i * 2);
        end;

        local v168 = p154[v] == 2;
        local v169;

        if v168 then
            v169 = v165.enhanced;
        else
            v169 = v165.desc;
        end;

        local v170;

        if v168 then
            v170 = Color3_fromRGB_ret2;
        else
            v170 = Color3_fromRGB_ret;
        end;

        row(v165.name .. (v168 and " · Enhanced" or ""), v169, v170, i * 2 + 1);
    end;
end;

function u1.Recap(u171: userdata, p172: table, p173: table, p174: table) -- Line: 477
    -- upvalues: label (copy), u3 (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), u1 (copy)
    local function centered(p175: string, p176: string, p177, p178: number, p179: number, p180: boolean) -- Line: 478
        -- upvalues: label (ref), u171 (copy)
        local v181 = label(u171, p175, p176, p179, p177, 12, p178, 0, 22, p180);
        v181.Size = UDim2.new(1, -24, 0, 22);
        v181.TextXAlignment = Enum.TextXAlignment.Center;
    end;

    local v182 = {};

    for _, v in p172 do
        table.insert(v182, u3[v] or v);
    end;

    local v183 = label(u171, "Preview", "Studio preview · Rewards and progress are off", 14, Color3_fromRGB_ret2, 12, 56, 0, 22, true);
    v183.Size = UDim2.new(1, -24, 0, 22);
    v183.TextXAlignment = Enum.TextXAlignment.Center;
    local v184 = label(u171, "Route", table.concat(v182, "  >  "), 13, Color3_new_ret, 12, 80, 0, 22, true);
    v184.Size = UDim2.new(1, -24, 0, 22);
    v184.TextXAlignment = Enum.TextXAlignment.Center;
    local v185 = label(u171, "Stats", string.format("%d dodges · %d counters · %d Breaks · %d wards", p174.dodges or 0, p174.counters or 0, p174.breaks or 0, p174.wards or 0), 13, Color3_fromRGB_ret, 12, 102, 0, 22, false);
    v185.Size = UDim2.new(1, -24, 0, 22);
    v185.TextXAlignment = Enum.TextXAlignment.Center;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Blessings";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.Position = UDim2.fromOffset(14, 128);
    ScrollingFrame.Size = UDim2.new(1, -28, 1, -186);
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollBarThickness = 4;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret;
    ScrollingFrame.Parent = u171;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 10);
    UIListLayout.Parent = ScrollingFrame;
    u1.Build(ScrollingFrame, p173);
end;

return u1;