-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local AssetImages = require(script.Parent.AssetImages);
local InventoryChrome = require(script.Parent.InventoryChrome);
local AchievementConfig = require(script.Parent.AchievementConfig);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script.Parent.GameAudio);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local LevelSeason = require(script.Parent.LevelSeason);
local TopianNames = require(script.Parent.TopianNames);
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local FONT_BODY = InventoryChrome.FONT_BODY;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 231, 178);
local Color3_fromRGB_ret3 = Color3.fromRGB(186, 220, 232);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 202, 8);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 176, 163);
local Color3_fromRGB_ret6 = Color3.fromRGB(26, 86, 112);
local Color3_fromRGB_ret7 = Color3.fromRGB(13, 36, 48);
local Color3_fromRGB_ret8 = Color3.fromRGB(96, 110, 120);
local u1 = {
    Bronze = {
        cell = 6,
        tint = Color3_fromRGB_ret
    },
    Silver = {
        cell = 7,
        tint = Color3_fromRGB_ret
    },
    Gold = {
        cell = 4,
        tint = Color3_fromRGB_ret
    },
    Platinum = {
        cell = 8,
        tint = Color3.fromRGB(190, 244, 250)
    },
    Ruby = {
        cell = 2,
        tint = Color3_fromRGB_ret
    },
    Sapphire = {
        cell = 0,
        tint = Color3.fromRGB(150, 170, 255)
    }
};
local LocalPlayer = Players.LocalPlayer;

local function make(p2: string, p3: table, p4: userdata?) -- Line: 61
    local Instance_new_ret = Instance.new(p2);

    for i, v in pairs(p3) do
        Instance_new_ret[i] = v;
    end;

    if p4 then
        Instance_new_ret.Parent = p4;
    end;

    return Instance_new_ret;
end;

local function text(p5: userdata, p6: string, p7: userdata, p8: number, p9, p10: table?) -- Line: 68
    local v11 = {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 1,
        Text = p6,
        FontFace = p7,
        TextSize = p8,
        TextColor3 = p9,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v11) do
        TextLabel[i] = v;
    end;

    if p5 then
        TextLabel.Parent = p5;
    end;

    for i, v in pairs(p10 or {}) do
        TextLabel[i] = v;
    end;

    return TextLabel;
end;

local function corner(p12: userdata, p13: number) -- Line: 78
    local v14 = {
        CornerRadius = UDim.new(0, p13)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v14) do
        UICorner[i] = v;
    end;

    if p12 then
        UICorner.Parent = p12;
    end;
end;

local function row(p15: userdata, p16: number, p17: any) -- Line: 82
    local v18 = {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, p16),
        VerticalAlignment = p17 or Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout = Instance.new("UIListLayout");

    for i, v in pairs(v18) do
        UIListLayout[i] = v;
    end;

    if p15 then
        UIListLayout.Parent = p15;
    end;

    return UIListLayout;
end;

local function multiply(p19, p20) -- Line: 87
    return Color3.new(p19.R * p20.R, p19.G * p20.G, p19.B * p20.B);
end;

local function calm() -- Line: 91
    -- upvalues: GuiService (copy)
    return GuiService.ReducedMotionEnabled;
end;

local function tween(p21: userdata, p22: number, p23: table, p24: any, p25: any) -- Line: 95
    -- upvalues: TweenService (copy), GuiService (copy)
    local v26 = TweenService:Create(p21, TweenInfo.new(GuiService.ReducedMotionEnabled and 0 or p22, p24 or Enum.EasingStyle.Quad, p25 or Enum.EasingDirection.Out), p23);
    v26:Play();

    return v26;
end;

local function stateNow() -- Line: 102
    -- upvalues: AchievementConfig (copy), LocalPlayer (copy)
    return AchievementConfig.Decode(LocalPlayer:GetAttribute(AchievementConfig.ATTRIBUTE));
end;

local function stamp(p27: number?) -- Line: 106
    return os.date("%d %b %Y", p27 or os.time());
end;

local function art(p28: userdata, p29: number, p30: number) -- Line: 112
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local v31 = {
        layers = {},
        colors = {}
    };
    local v32 = ItemAtlas[p29];

    if not v32 then
        return v31;
    end;

    if v32.seed then
        p30 = p30 * 0.7;
    end;

    ItemIcon.Draw(p28, v32, UDim2.fromScale(p30, p30), true);

    for _, child in ipairs(p28:GetChildren()) do
        if child:IsA("ImageLabel") then
            table.insert(v31.layers, child);
            table.insert(v31.colors, child.ImageColor3);
        end;
    end;

    return v31;
end;

local function springy(p33: userdata, u34: userdata, u35: number) -- Line: 129
    -- upvalues: tween (copy)
    local u36 = false;
    local u37 = false;

    local function update() -- Line: 131
        -- upvalues: u37 (ref), u36 (ref), u35 (copy), tween (ref), u34 (copy)
        local v38 = {
            Scale = u37 and 0.92 or (not u36 and 1 or u35)
        };
        local v39;

        if u37 then
            v39 = Enum.EasingStyle.Quad;
        else
            v39 = Enum.EasingStyle.Back;
        end;

        tween(u34, u37 and 0.06 or 0.16, v38, v39);
    end;

    p33.MouseEnter:Connect(function() -- Line: 135
        -- upvalues: u36 (ref), update (copy)
        u36 = true;
        update();
    end);
    p33.MouseLeave:Connect(function() -- Line: 136
        -- upvalues: u36 (ref), u37 (ref), update (copy)
        u36 = false;
        u37 = false;
        update();
    end);
    p33.InputBegan:Connect(function(p40) -- Line: 137
        -- upvalues: u37 (ref), update (copy)
        if p40.UserInputType == Enum.UserInputType.MouseButton1 or p40.UserInputType == Enum.UserInputType.Touch then
            u37 = true;
            update();
        end;
    end);
    p33.InputEnded:Connect(function(p41) -- Line: 143
        -- upvalues: u37 (ref), u36 (ref), update (copy)
        if p41.UserInputType ~= Enum.UserInputType.MouseButton1 and p41.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        u37 = false;

        if p41.UserInputType == Enum.UserInputType.Touch then
            u36 = false;
        end;

        update();
    end);
end;

local v42 = {
    BackgroundTransparency = 1,
    ImageTransparency = 1,
    Size = UDim2.fromScale(1, 1)
};
local ImageLabel = Instance.new("ImageLabel");

local function celebrate(p43: table, p44: boolean) -- Line: 247
    -- upvalues: GuiService (copy), u1 (copy), Color3_fromRGB_ret8 (copy), tween (copy)
    if GuiService.ReducedMotionEnabled then
        return;
    end;

    if p44 then
        local v45 = u1[p43.def.division] or u1.Silver;
        local tint = v45.tint;
        local v46 = Color3_fromRGB_ret8;
        p43.frame.ImageColor3 = Color3.new(tint.R * v46.R, tint.G * v46.G, tint.B * v46.B);
        tween(p43.frame, 0.5, {
            ImageColor3 = v45.tint
        });
    end;

    p43.scale.Scale = 1.22;
    tween(p43.scale, 0.35, {
        Scale = 1
    }, Enum.EasingStyle.Back);
end;

local u47 = nil;
local u48 = nil;
local u49 = {};

local function paintSlot(p50: table, p51: string, p52: number) -- Line: 232
    -- upvalues: u1 (copy), Color3_fromRGB_ret8 (copy)
    local v53 = u1[p50.def.division] or u1.Silver;
    local v54 = p51 == "locked";
    local frame = p50.frame;
    local v55;

    if v54 then
        local tint = v53.tint;
        local v56 = Color3_fromRGB_ret8;
        v55 = Color3.new(tint.R * v56.R, tint.G * v56.G, tint.B * v56.B);
    else
        v55 = v53.tint;
    end;

    frame.ImageColor3 = v55;

    for i, v in ipairs(p50.art.layers) do
        local v57;

        if v54 then
            local v58 = p50.art.colors[i];
            local v59 = Color3_fromRGB_ret8;
            v57 = Color3.new(v58.R * v59.R, v58.G * v59.G, v58.B * v59.B);
        else
            v57 = p50.art.colors[i];
        end;

        v.ImageColor3 = v57;
        v.ImageTransparency = v54 and 0.2 or 0;
    end;

    if v54 then
        v54 = p52 > 0;
    end;

    p50.fill.Visible = v54;
    p50.fill.Size = UDim2.fromScale(1, p52);
    p50.badge.Visible = p51 == "ready";
    p50.check.Visible = p51 == "claimed";
end;

local u60 = nil;
local u61 = nil;
local u62 = nil;

local function button(p63: userdata, p64: string, p65, p66: boolean, p67: boolean?) -- Line: 154
    -- upvalues: AssetImages (copy), row (copy), art (copy), text (copy), FONT_SEMI (copy), InventoryChrome (copy), springy (copy)
    local v68 = {
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Name = p64,
        Image = AssetImages.Get("gui_box_upwhite.png"),
        ImageColor3 = p65,
        ResampleMode = Enum.ResamplerMode.Pixelated,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(9, 9, 22, 22)
    };
    local ImageButton = Instance.new("ImageButton");

    for i, v in pairs(v68) do
        ImageButton[i] = v;
    end;

    if p63 then
        ImageButton.Parent = p63;
    end;

    local UIScale = Instance.new("UIScale");

    for i, v in pairs({}) do
        UIScale[i] = v;
    end;

    if ImageButton then
        UIScale.Parent = ImageButton;
    end;

    local v69 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(p67 and 0 or 0.5, 0.5)
    };
    local v70;

    if p67 then
        v70 = UDim2.new(0, 0, 0.5, -2);
    else
        v70 = UDim2.new(0.5, -1, 0.5, -2);
    end;

    v69.Position = v70;
    v69.AutomaticSize = Enum.AutomaticSize.X;
    v69.Size = UDim2.new(0, 0, 1, -5);
    local Frame = Instance.new("Frame");

    for i, v in pairs(v69) do
        Frame[i] = v;
    end;

    if ImageButton then
        Frame.Parent = ImageButton;
    end;

    if p67 then
        ImageButton.AutomaticSize = Enum.AutomaticSize.X;
        local v71 = {
            PaddingLeft = UDim.new(0, 18),
            PaddingRight = UDim.new(0, 22)
        };
        local UIPadding = Instance.new("UIPadding");

        for i, v in pairs(v71) do
            UIPadding[i] = v;
        end;

        if ImageButton then
            UIPadding.Parent = ImageButton;
        end;
    end;

    row(Frame, 6);

    if p66 then
        local v72 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(22, 22)
        };
        local Frame2 = Instance.new("Frame");

        for i, v in pairs(v72) do
            Frame2[i] = v;
        end;

        if Frame then
            Frame2.Parent = Frame;
        end;

        art(Frame2, 112, 1);
    end;

    local v73 = text(Frame, "", FONT_SEMI, 17, InventoryChrome.ButtonColors.Text, {
        Name = "Caption",
        LayoutOrder = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromScale(0, 1)
    });
    springy(ImageButton, UIScale, 1.04);

    return {
        control = ImageButton,
        caption = v73
    };
end;

local u74 = nil;

local function statusOf(p75: any, p76: any, p77: number?) -- Line: 219
    -- upvalues: LevelSeason (copy), LocalPlayer (copy), AchievementConfig (copy)
    if p75.c[p76.id] then
        return "claimed", 1;
    end;

    if p75.u[p76.id] then
        if p77 == nil then
            p77 = LevelSeason.EffectiveLevel(LocalPlayer);
        end;

        if AchievementConfig.ClaimBlockReason(p75, p76, p77) == nil then
            return "ready", 1;
        end;

        return "gated", 1;
    end;

    local v78, v79 = AchievementConfig.Progress(p75, p76);
    local v80 = "locked";

    if v79 > 0 then
        return v80, v78 / v79;
    end;

    return v80, 0;
end;

local function slot(p81: userdata, p82: any) -- Line: 182
    -- upvalues: u1 (copy), AchievementConfig (copy), ItemIcon (copy), art (copy)
    local v83 = u1[p82.division] or u1.Silver;
    local v84 = {
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Selectable = true,
        Name = p82.id,
        Size = UDim2.fromScale(1, 1)
    };
    local TextButton = Instance.new("TextButton");

    for i, v in pairs(v84) do
        TextButton[i] = v;
    end;

    if p81 then
        TextButton.Parent = p81;
    end;

    local UIScale = Instance.new("UIScale");

    for i, v in pairs({}) do
        UIScale[i] = v;
    end;

    if TextButton then
        UIScale.Parent = TextButton;
    end;

    local v85 = {
        Name = "Progress",
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.8, 0.8)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v85) do
        Frame[i] = v;
    end;

    if TextButton then
        Frame.Parent = TextButton;
    end;

    local v86 = {
        BackgroundTransparency = 0.62,
        BorderSizePixel = 0,
        BackgroundColor3 = AchievementConfig.Division(p82).color,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromScale(1, 0)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v86) do
        Frame2[i] = v;
    end;

    if Frame then
        Frame2.Parent = Frame;
    end;

    local v87 = ItemIcon.Sprite(TextButton, "gui_itembox.png", Vector2.new(v83.cell % 3, v83.cell // 3) * 40, 40, UDim2.fromScale(1, 1));
    v87.Name = "Frame";
    v87.ZIndex = 2;
    local v88 = {
        Name = "Item",
        BackgroundTransparency = 1,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame3 = Instance.new("Frame");

    for i, v in pairs(v88) do
        Frame3[i] = v;
    end;

    if TextButton then
        Frame3.Parent = TextButton;
    end;

    local v89 = art(Frame3, p82.icon, 0.6);
    local v90 = {
        Name = "GemsWaiting",
        BackgroundTransparency = 1,
        ZIndex = 4,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.86, 0.16),
        Size = UDim2.fromScale(0.46, 0.46)
    };
    local Frame4 = Instance.new("Frame");

    for i, v in pairs(v90) do
        Frame4[i] = v;
    end;

    if TextButton then
        Frame4.Parent = TextButton;
    end;

    art(Frame4, 112, 1);
    local v91 = ItemIcon.Sprite(TextButton, "tiles_page1.png", Vector2.new(20, 1) * 32, 32, UDim2.fromScale(0.44, 0.44));
    v91.Name = "Claimed";
    v91.AnchorPoint = Vector2.new(0.5, 0.5);
    v91.Position = UDim2.fromScale(0.84, 0.82);
    v91.ZIndex = 4;
    v91.Visible = false;
    local v92 = ItemIcon.Sprite(TextButton, "inv_select.png", Vector2.zero, 43, UDim2.fromScale(1.14, 1.14));
    v92.Name = "Selected";
    v92.AnchorPoint = Vector2.new(0.5, 0.5);
    v92.Position = UDim2.fromScale(0.5, 0.5);
    v92.ZIndex = 5;
    v92.Visible = false;

    return {
        def = p82,
        button = TextButton,
        scale = UIScale,
        frame = v87,
        art = v89,
        fill = Frame2,
        badge = Frame4,
        check = v91,
        selection = v92
    };
end;

for i, v in pairs(v42) do
    ImageLabel[i] = v;
end;

local function abbreviate(p93: number) -- Line: 283
    -- upvalues: AchievementConfig (copy)
    if p93 >= 1000000 and p93 % 1000000 == 0 then
        return string.format("%dM", p93 // 1000000);
    end;

    if p93 >= 1000 and p93 % 1000 == 0 then
        return string.format("%dK", p93 // 1000);
    end;

    return AchievementConfig.Comma(p93);
end;

local function showLadder(u94: table, p95: any, p96: any) -- Line: 291
    -- upvalues: AchievementConfig (copy), slot (copy), ImageLabel (copy), springy (copy), u60 (ref), u61 (ref), text (copy), abbreviate (copy), FONT_SEMI (copy), Color3_fromRGB_ret3 (copy), LevelSeason (copy), LocalPlayer (copy), statusOf (copy), paintSlot (copy)
    local detail = u94.detail;
    local v97 = {};

    for _, v in ipairs(AchievementConfig.LIST) do
        if v.stat == p95.stat then
            table.insert(v97, v);
        end;
    end;

    detail.ladder.Visible = #v97 > 1;

    if detail.ladderStat ~= p95.stat then
        for _, child in ipairs(detail.ladderRow:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        detail.ladderSlots = {};
        detail.ladderStat = p95.stat;
        local v98 = (u94.compact or u94.narrow) and 36 or 44;
        detail.ladderRow.Size = UDim2.new(1, 0, 0, v98 + 20);

        for i, v in ipairs(v97) do
            local v99 = {
                BackgroundTransparency = 1,
                Name = v.id,
                LayoutOrder = i,
                Size = UDim2.fromOffset(v98, v98 + 20)
            };
            local ladderRow = detail.ladderRow;
            local Frame = Instance.new("Frame");
            local u100 = v;

            for i2, v2 in pairs(v99) do
                Frame[i2] = v2;
            end;

            if ladderRow then
                Frame.Parent = ladderRow;
            end;

            local v101 = {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(v98, v98)
            };
            local Frame2 = Instance.new("Frame");

            for i2, v2 in pairs(v101) do
                Frame2[i2] = v2;
            end;

            if Frame then
                Frame2.Parent = Frame;
            end;

            local v102 = slot(Frame2, u100);
            v102.button.SelectionImageObject = ImageLabel;
            springy(v102.button, v102.scale, 1.08);
            v102.button.Activated:Connect(function() -- Line: 313
                -- upvalues: u60 (ref), u94 (copy), u100 (copy), u61 (ref)
                u60(u94, u100.id);
                local v103 = u94.slots[u100.id];

                if v103 then
                    u61(u94, v103);
                end;
            end);
            text(Frame, abbreviate(u100.need), FONT_SEMI, 12, Color3_fromRGB_ret3, {
                Position = UDim2.fromOffset(-8, v98 + 3),
                Size = UDim2.new(1, 16, 0, 16),
                TextXAlignment = Enum.TextXAlignment.Center
            });
            detail.ladderSlots[u100.id] = v102;
        end;
    end;

    local v104 = LevelSeason.EffectiveLevel(LocalPlayer);

    for i, v in pairs(detail.ladderSlots) do
        local v105, v106 = statusOf(p96, AchievementConfig.BY_ID[i], v104);
        paintSlot(v, v105, v106);
        v.selection.Visible = i == p95.id;
    end;
end;

local function alsoText(p107: any, p108: table) -- Line: 331
    -- upvalues: AchievementConfig (copy)
    local v109 = p107.s[p108.stat] or 0;

    if p108.stat == "level" then
        return string.format("Also needs level %d. You\'re level %d.", p108.need, v109);
    end;

    return string.format("Also needs %s %s (%s so far).", AchievementConfig.Comma(p108.need), p108.stat, AchievementConfig.Comma(v109));
end;

local function showDetail(p110: table) -- Line: 339
    -- upvalues: AchievementConfig (copy), LocalPlayer (copy), LevelSeason (copy), statusOf (copy), slot (copy), GuiService (copy), tween (copy), paintSlot (copy), alsoText (copy), showLadder (copy)
    local detail = p110.detail;
    local v111 = AchievementConfig.BY_ID[p110.selected];

    if not v111 then
        return;
    end;

    local v112 = AchievementConfig.Decode(LocalPlayer:GetAttribute(AchievementConfig.ATTRIBUTE));
    local v113 = LevelSeason.EffectiveLevel(LocalPlayer);
    local v114, v115 = statusOf(v112, v111, v113);

    if not detail.slot or detail.slot.def ~= v111 then
        if detail.slot then
            detail.slot.button:Destroy();
        end;

        local v116 = slot(detail.holder, v111);
        v116.button.Selectable = false;
        v116.button.Active = false;
        detail.slot = v116;

        if not GuiService.ReducedMotionEnabled then
            v116.scale.Scale = 0.86;
            tween(v116.scale, 0.22, {
                Scale = 1
            }, Enum.EasingStyle.Back);
        end;

        detail.bar.Size = UDim2.fromScale(0, 1);
    end;

    paintSlot(detail.slot, v114, v115);
    detail.name.Text = v111.name;
    detail.division.Text = v111.division .. " achievement";
    detail.desc.Text = v111.desc;
    local v117, v118 = AchievementConfig.Progress(v112, v111);
    local v119 = v114 == "locked";
    detail.progress.Visible = v119;

    if v119 then
        detail.bar.BackgroundColor3 = AchievementConfig.Division(v111).color;
        tween(detail.bar, 0.35, {
            Size = UDim2.fromScale(math.max(v115, 0.02), 1)
        });
        detail.value.Text = AchievementConfig.Comma(v117) .. " / " .. AchievementConfig.Comma(v118);
        detail.left.Text = v118 - v117 <= 0 and "Almost there" or AchievementConfig.Comma(v118 - v117) .. " to go";
    end;

    local also = v111.also;
    local v120;

    if also == nil then
        v120 = false;
    else
        v120 = v119;
    end;

    detail.also.Visible = v120;

    if also then
        detail.also.Text = alsoText(v112, also);
    end;

    detail.status.Visible = not v119;
    local v121;

    if v114 == "gated" then
        v121 = AchievementConfig.ClaimBlockReason(v112, v111, v113);
    else
        v121 = nil;
    end;

    local status = detail.status;
    local v122;

    if v114 == "ready" then
        v122 = string.format("Unlocked %s. Claim its gems below.", (os.date("%d %b %Y", v112.u[v111.id] or os.time())));
    elseif v114 == "gated" then
        v122 = string.format("Unlocked %s. %s", os.date("%d %b %Y", v112.u[v111.id] or os.time()), v121 or "Complete all requirements to claim this reward.");
    else
        v122 = string.format("Unlocked %s. Reward claimed.", (os.date("%d %b %Y", v112.u[v111.id] or os.time())));
    end;

    status.Text = v122;
    local v123 = AchievementConfig.Comma(AchievementConfig.Reward(v111));
    local v124 = AchievementConfig.Lunarium(v111);
    detail.reward.Text = string.format("<font color=\"%s\">%s gems</font> + <font color=\"%s\">%d Lunarium</font> %s", "#ffca08", v123, "#9fd8ff", v124, v114 == "claimed" and "received" or "reward");
    local v125;

    if typeof(p110.denyReason) == "string" then
        v125 = p110.denyReason ~= "";
    else
        v125 = false;
    end;

    detail.note.Visible = p110.failed[v111.id] == true and true or v125;
    detail.note.Text = not v125 and "That claim didn\'t go through. Try again." or p110.denyReason;
    showLadder(p110, v111, v112);
end;

local function refresh(p126: table) -- Line: 389
    -- upvalues: LocalPlayer (copy), AchievementConfig (copy), LevelSeason (copy), statusOf (copy), paintSlot (copy), celebrate (copy), TopianNames (copy), InventoryChrome (copy), u47 (ref), showDetail (copy)
    local Attribute = LocalPlayer:GetAttribute(AchievementConfig.ATTRIBUTE);
    local v127 = AchievementConfig.Decode(Attribute);
    local v128 = LevelSeason.EffectiveLevel(LocalPlayer);
    local v129 = #AchievementConfig.LIST;
    local v130 = {};
    local v131 = 0;
    local v132 = 0;
    local v133 = 0;
    local v134 = 0;

    for _, v in ipairs(AchievementConfig.LIST) do
        local v135, v136 = statusOf(v127, v, v128);
        local v137 = v130[v.division] or {
            done = 0,
            total = 0
        };
        v130[v.division] = v137;
        v137.total = v137.total + 1;

        if v135 ~= "locked" then
            v132 = v132 + 1;
            v137.done = v137.done + 1;
        end;

        if v135 == "claimed" then
            v134 = v134 + AchievementConfig.Reward(v);
        end;

        if v135 == "ready" then
            v133 = v133 + 1;
            v131 = v131 + AchievementConfig.Reward(v);
        end;

        if v127.c[v.id] then
            local failed = p126.failed;
            local id = v.id;
            p126.waiting[v.id] = nil;
            failed[id] = nil;
        end;

        local v138 = p126.slots[v.id];

        if v138 then
            local status = v138.status;
            paintSlot(v138, v135, v136);
            v138.status = v135;

            if status and status ~= v135 then
                celebrate(v138, status == "locked");
            end;
        end;
    end;

    local subtitle = p126.subtitle;
    local v139;

    if Attribute == nil then
        v139 = "Loading your achievements...";
    elseif p126.narrow then
        v139 = string.format("%d of %d collected", v132, v129);
    else
        v139 = string.format("%s  ·  %d of %d collected", TopianNames.Get(LocalPlayer), v132, v129);
    end;

    subtitle.Text = v139;

    if not p126.counting then
        p126.walletText.Text = AchievementConfig.Comma(v134);
    end;

    for _, v in ipairs(p126.sections) do
        local v140 = v130[v.key];
        v.count.Text = not v140 and "" or string.format("%d of %d", v140.done, v140.total);
    end;

    p126.footerText.Text = v133 == 1 and "1 reward ready" or string.format("%d rewards ready", v133);
    local v141 = next(p126.waiting) ~= nil;
    local v142;

    if v141 then
        v142 = InventoryChrome.ButtonColors.Disabled;
    else
        v142 = InventoryChrome.ButtonColors.Primary;
    end;

    p126.claimAll.control.ImageColor3 = v142;
    local caption = p126.claimAll.caption;
    local v143;

    if v141 then
        v143 = "Claiming...";
    elseif v133 > 1 then
        v143 = "Claim all  " .. AchievementConfig.Comma(v131);
    else
        v143 = "Claim " .. AchievementConfig.Comma(v131);
    end;

    caption.Text = v143;
    local v144 = v133 > 0 ~= (p126.readyCount > 0);
    p126.readyCount = v133;

    if v144 then
        u47(p126);
    end;

    showDetail(p126);
end;

u61 = function(p145: table, p146: table) -- Line: 440
    local v147 = p146.button.AbsolutePosition.Y - p145.scroll.AbsolutePosition.Y;
    local v148 = v147 + p146.button.AbsoluteSize.Y;
    local Y = p145.scroll.AbsoluteSize.Y;
    local Y2 = p145.scroll.CanvasPosition.Y;

    if v147 < 6 then
        Y2 = Y2 - (6 - v147 + 30);
    elseif Y - 6 < v148 then
        Y2 = Y2 + (v148 - Y + 10);
    end;

    p145.scroll.CanvasPosition = Vector2.new(0, (math.max(0, Y2)));
end;

u60 = function(p149: table, p150: string, p151: boolean?) -- Line: 453
    -- upvalues: GameAudio (copy), showDetail (copy)
    local v152 = p149.slots[p149.selected];

    if v152 then
        v152.selection.Visible = false;
    end;

    local v153 = p149.selected ~= p150;
    p149.selected = p150;
    local v154 = p149.slots[p150];

    if v154 then
        v154.selection.Visible = true;
    end;

    if v153 then
        if not p151 then
            GameAudio.Play("InventorySelect");
        end;

        showDetail(p149);
    end;
end;

local function claim(u155: table) -- Line: 467
    -- upvalues: u48 (ref), AchievementConfig (copy), LocalPlayer (copy), LevelSeason (copy), GameAudio (copy), refresh (copy), u74 (ref)
    if not u48 or next(u155.waiting) ~= nil then
        return;
    end;

    local v156 = AchievementConfig.Decode(LocalPlayer:GetAttribute(AchievementConfig.ATTRIBUTE));
    local v157 = LevelSeason.EffectiveLevel(LocalPlayer);
    local u158 = {};

    for _, v in ipairs(AchievementConfig.LIST) do
        if v156.u[v.id] and (not v156.c[v.id] and AchievementConfig.ClaimBlockReason(v156, v, v157) == nil) then
            table.insert(u158, v.id);
        end;
    end;

    if #u158 == 0 then
        return;
    end;

    u155.denyReason = nil;
    local os_clock_ret = os.clock();

    for _, v in ipairs(u158) do
        u155.waiting[v] = os_clock_ret;
        u155.failed[v] = nil;
    end;

    u155.source = u155.claimAll.control;
    GameAudio.Play("InventorySelect");

    if #u158 == 1 then
        u48("Claim", u158[1]);
    else
        u48("ClaimAll", nil);
    end;

    refresh(u155);
    task.delay(4.5, function() -- Line: 488
        -- upvalues: u74 (ref), u155 (copy), u158 (copy), os_clock_ret (copy), refresh (ref)
        if u74 ~= u155 then
            return;
        end;

        local v159 = false;

        for _, v in ipairs(u158) do
            if u155.waiting[v] == os_clock_ret then
                u155.waiting[v] = nil;
                u155.failed[v] = true;
                v159 = true;
            end;
        end;

        if v159 then
            refresh(u155);
        end;
    end);
end;

local function burst(u160: table, p161: userdata, p162: number, p163: number) -- Line: 503
    -- upvalues: GuiService (copy), art (copy), tween (copy), GameAudio (copy), AchievementConfig (copy), TweenService (copy), u74 (ref), refresh (copy)
    local AbsolutePosition = u160.screen.AbsolutePosition;
    local v164 = p161.AbsolutePosition + p161.AbsoluteSize / 2 - AbsolutePosition;
    local u165 = u160.walletGem.AbsolutePosition + u160.walletGem.AbsoluteSize / 2 - AbsolutePosition;
    local v166;

    if GuiService.ReducedMotionEnabled then
        v166 = 0;
    else
        local v167 = math.floor(p162 / 2000) + 5;
        v166 = math.clamp(v167, 5, 14);
    end;

    for i = 1, v166 do
        local v168 = {
            BackgroundTransparency = 1,
            ZIndex = 50,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(26, 26),
            Position = UDim2.fromOffset(v164.X, v164.Y)
        };
        local screen = u160.screen;
        local Frame = Instance.new("Frame");
        local u169 = i;

        for i2, v in pairs(v168) do
            Frame[i2] = v;
        end;

        if screen then
            Frame.Parent = screen;
        end;

        for _, v in ipairs(art(Frame, 112, 1).layers) do
            v.ZIndex = 50;
        end;

        local u170 = v164 + Vector2.new(math.random(-70, 70), math.random(-80, -20));
        task.delay((u169 - 1) * 0.035, function() -- Line: 513
            -- upvalues: tween (ref), Frame (copy), u170 (copy), u165 (copy), u169 (copy), GameAudio (ref)
            tween(Frame, 0.22, {
                Position = UDim2.fromOffset(u170.X, u170.Y)
            }).Completed:Wait();
            tween(Frame, 0.42, {
                Position = UDim2.fromOffset(u165.X, u165.Y),
                Size = UDim2.fromOffset(14, 14)
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Wait();
            Frame:Destroy();

            if u169 % 3 == 1 then
                GameAudio.Play("GemPickup");
            end;
        end);
    end;

    u160.counting = true;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = p163;
    NumberValue.Changed:Connect(function(p171) -- Line: 524
        -- upvalues: u160 (copy), AchievementConfig (ref)
        u160.walletText.Text = AchievementConfig.Comma(p171);
    end);
    local v172 = TweenService:Create(NumberValue, TweenInfo.new(GuiService.ReducedMotionEnabled and 0 or 0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, GuiService.ReducedMotionEnabled and 0 or 0.3), {
        Value = p163 + p162
    });
    v172.Completed:Connect(function() -- Line: 527
        -- upvalues: NumberValue (copy), u160 (copy), u74 (ref), refresh (ref)
        NumberValue:Destroy();
        u160.counting = false;

        if u74 == u160 then
            refresh(u160);
        end;
    end);
    v172:Play();
end;

local function close() -- Line: 535
    -- upvalues: u74 (ref), GameAudio (copy), u62 (ref), GuiService (copy), DialogMotion (copy)
    local u173 = u74;

    if not u173 or u173.closing then
        return;
    end;

    u173.closing = true;
    u74 = nil;

    for _, v in ipairs(u173.connections) do
        v:Disconnect();
    end;

    GameAudio.Play("DialogClose");
    local v174 = u62;

    if v174 and v174:GetAttribute("DialogVisible") ~= true then
        v174:SetAttribute("DialogOpen", nil);
    end;

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u173.screen) then
        GuiService.SelectedObject = nil;
    end;

    u173.group.Interactable = false;
    DialogMotion.Close(u173.skin, {
        shade = u173.backdrop,
        fill = u173.fill
    }, function() -- Line: 546
        -- upvalues: u173 (copy)
        if u173.screen.Parent then
            u173.screen:Destroy();
        end;
    end);
end;

u49.Close = close;

u47 = function(p175: table) -- Line: 552
    -- upvalues: refresh (copy)
    if p175.closing then
        return;
    end;

    local AbsoluteSize = p175.screen.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            AbsoluteSize = workspace_CurrentCamera.ViewportSize;
        else
            AbsoluteSize = Vector2.new(1280, 720);
        end;
    end;

    local math_min_ret = math.min(900, AbsoluteSize.X - 20);
    local math_max_ret = math.max(0, math_min_ret);
    local math_min_ret2 = math.min(620, AbsoluteSize.Y - 20);
    local math_max_ret2 = math.max(0, math_min_ret2);
    local UDim2_fromOffset_ret = UDim2.fromOffset(math_max_ret, math_max_ret2);
    p175.group.Size = UDim2_fromOffset_ret;
    p175.narrow = math_max_ret < 600;
    p175.compact = math_max_ret2 < 470;
    local v176 = p175.compact and 14 or 20;
    local v177 = p175.compact and 10 or 16;
    local v178 = math_max_ret - v176 * 2 - 3;
    local v179 = math_max_ret2 - v177 * 2 - 3;
    p175.body.Position = UDim2.fromOffset(v176, v177);
    p175.body.Size = UDim2.fromOffset(v178, v179);
    local v180 = p175.compact and 42 or 54;
    p175.header.Size = UDim2.new(1, 0, 0, v180);
    p175.crest.Size = UDim2.fromOffset(v180, v180);
    p175.crest.Visible = not p175.narrow;
    local v181 = p175.narrow and 0 or v180 + 12;
    p175.closeButton.Size = UDim2.fromOffset(p175.compact and 40 or 44, p175.compact and 40 or 44);
    p175.wallet.Position = UDim2.new(1, -(p175.closeButton.Size.X.Offset + 10), 0.5, 0);
    p175.walletLabel.Visible = not p175.narrow;
    local v182 = p175.closeButton.Size.X.Offset + (p175.narrow and 116 or 200);
    p175.title.TextSize = p175.narrow and 20 or (p175.compact and 22 or 28);
    p175.title.Position = UDim2.fromOffset(v181, 0);
    p175.title.Size = UDim2.new(1, -v181 - v182, 0, (math.floor(v180 * 0.58)));
    p175.subtitle.TextSize = p175.compact and 13 or 15;
    p175.subtitle.Position = UDim2.fromOffset(v181, (math.floor(v180 * 0.58)));
    p175.subtitle.Size = UDim2.new(1, -v181 - v182, 0, (math.ceil(v180 * 0.42)));
    local v183 = v180 + (p175.compact and 8 or 12);
    local v184 = p175.readyCount > 0 and (p175.compact and 40 or 46) or 0;
    p175.footer.Visible = v184 > 0;
    p175.footer.Size = UDim2.new(1, 0, 0, v184);
    p175.claimAll.control.Size = UDim2.fromOffset(0, v184);
    p175.claimAll.control.AnchorPoint = Vector2.new(p175.narrow and 0.5 or 1, 0);
    p175.claimAll.control.Position = UDim2.fromScale(p175.narrow and 0.5 or 1, 0);
    p175.footerText.Visible = not p175.narrow;
    p175.footerText.TextSize = p175.compact and 14 or 16;
    local v185 = v179 - v183 - (v184 <= 0 and 0 or v184 + 10);
    local v186 = p175.compact and 10 or 14;
    local detail = p175.detail;
    local v187;

    if p175.narrow then
        local math_floor_ret = math.floor(v185 * 0.46);
        local math_clamp_ret = math.clamp(math_floor_ret, 170, 250);
        p175.well.Position = UDim2.fromOffset(0, v183);
        p175.well.Size = UDim2.fromOffset(v178, v185 - math_clamp_ret - v186);
        detail.root.Position = UDim2.fromOffset(0, v183 + v185 - math_clamp_ret);
        detail.root.Size = UDim2.fromOffset(v178, math_clamp_ret);
        v187 = v178;
    else
        local math_floor_ret = math.floor(v178 * 0.34);
        local math_clamp_ret = math.clamp(math_floor_ret, 230, 310);
        v187 = v178 - math_clamp_ret - v186;
        p175.well.Position = UDim2.fromOffset(0, v183);
        p175.well.Size = UDim2.fromOffset(v187, v185);
        detail.root.Position = UDim2.fromOffset(v178 - math_clamp_ret, v183);
        detail.root.Size = UDim2.fromOffset(math_clamp_ret, v185);
    end;

    local v188 = p175.compact and 8 or 12;
    local v189 = v187 - v188 * 2 - 4;
    local v190 = p175.compact and 50 or 58;
    local v191 = p175.compact and 5 or 6;
    local math_floor_ret = math.floor((v189 + v191) / (v190 + v191));
    local math_max_ret3 = math.max(3, math_floor_ret);
    local math_floor_ret2 = math.floor((v189 - v191 * (math_max_ret3 - 1)) / math_max_ret3);
    local math_min_ret3 = math.min(v190 + 14, math_floor_ret2);
    p175.columns = math_max_ret3;

    for _, v in ipairs(p175.sections) do
        v.cells.CellSize = UDim2.fromOffset(math_min_ret3, math_min_ret3);
        v.cells.CellPadding = UDim2.fromOffset(v191, v191);
        v.cells.FillDirectionMaxCells = math_max_ret3;
    end;

    local v192 = p175.scroll:FindFirstChildOfClass("UIPadding");
    local UDim_new_ret = UDim.new(0, v188);
    local UDim_new_ret2 = UDim.new(0, v188);
    local UDim_new_ret3 = UDim.new(0, v188);
    v192.PaddingLeft = UDim_new_ret;
    v192.PaddingTop = UDim_new_ret2;
    v192.PaddingBottom = UDim_new_ret3;
    v192.PaddingRight = UDim.new(0, v188 - 2);
    local v193 = (p175.compact or p175.narrow) and 58 or 76;
    detail.holder.Size = UDim2.fromOffset(v193, v193);
    local v194 = v193 + 12;
    detail.name.TextSize = p175.compact and 18 or 21;
    detail.name.Position = UDim2.fromOffset(v194, 0);
    detail.name.Size = UDim2.new(1, -v194, 0, (math.floor(v193 * 0.66)));
    detail.division.TextSize = p175.compact and 13 or 15;
    detail.division.Position = UDim2.fromOffset(v194, math.floor(v193 * 0.66) + 2);
    detail.division.Size = UDim2.new(1, -v194, 0, 18);
    detail.info.Position = UDim2.fromOffset(0, v193 + (p175.compact and 8 or 14));
    detail.info.Size = UDim2.new(1, 0, 1, -(v193 + (p175.compact and 8 or 14)));
    local v195 = p175.compact and 14 or 16;
    detail.desc.TextSize = v195;
    detail.status.TextSize = v195 - 1;
    detail.also.TextSize = v195 - 1;
    detail.note.TextSize = v195 - 2;
    detail.reward.TextSize = v195 + 1;
    detail.value.TextSize = v195 - 1;
    detail.left.TextSize = v195 - 2;
    detail.ladderTitle.TextSize = v195 - 2;
    detail.ladderStat = nil;
    refresh(p175);
end;

local function section(u196: table, p197: any, p198: number) -- Line: 662
    -- upvalues: row (copy), text (copy), FONT (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret3 (copy), AchievementConfig (copy), FONT_BODY (copy), Color3_fromRGB_ret4 (copy), slot (copy), ImageLabel (copy), springy (copy), u60 (ref)
    local v199 = {
        BackgroundTransparency = 1,
        Name = p197.key,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
        LayoutOrder = p198
    };
    local scroll = u196.scroll;
    local Frame = Instance.new("Frame");

    for i, v in pairs(v199) do
        Frame[i] = v;
    end;

    if scroll then
        Frame.Parent = scroll;
    end;

    local v200 = {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout = Instance.new("UIListLayout");

    for i, v in pairs(v200) do
        UIListLayout[i] = v;
    end;

    if Frame then
        UIListLayout.Parent = Frame;
    end;

    local v201 = {
        Name = "Heading",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 22)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v201) do
        Frame2[i] = v;
    end;

    if Frame then
        Frame2.Parent = Frame;
    end;

    local v202 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromScale(0, 1)
    };
    local Frame3 = Instance.new("Frame");

    for i, v in pairs(v202) do
        Frame3[i] = v;
    end;

    if Frame2 then
        Frame3.Parent = Frame2;
    end;

    row(Frame3, 10, Enum.VerticalAlignment.Bottom);
    text(Frame3, p197.key, FONT, 17, p197.color, {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromScale(0, 1),
        TextYAlignment = Enum.TextYAlignment.Bottom
    });
    local v203 = text(Frame3, "", FONT_MEDIUM, 14, Color3_fromRGB_ret3, {
        LayoutOrder = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromScale(0, 1),
        TextYAlignment = Enum.TextYAlignment.Bottom
    });
    text(Frame2, AchievementConfig.Comma(p197.reward) .. " gems + " .. p197.lunarium .. " Lunarium each", FONT_BODY, 14, Color3_fromRGB_ret4, {
        Size = UDim2.fromScale(1, 1),
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Bottom
    });
    local v204 = {
        Name = "Slots",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0)
    };
    local Frame4 = Instance.new("Frame");

    for i, v in pairs(v204) do
        Frame4[i] = v;
    end;

    if Frame then
        Frame4.Parent = Frame;
    end;

    local v205 = {
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIGridLayout = Instance.new("UIGridLayout");

    for i, v in pairs(v205) do
        UIGridLayout[i] = v;
    end;

    if Frame4 then
        UIGridLayout.Parent = Frame4;
    end;

    for i, v in ipairs(AchievementConfig.LIST) do
        if v.division == p197.key then
            local v206 = slot(Frame4, v);
            v206.button.LayoutOrder = i;
            v206.button.SelectionImageObject = ImageLabel;
            u196.slots[v.id] = v206;
            table.insert(u196.order, v.id);
            springy(v206.button, v206.scale, 1.08);
            v206.button.Activated:Connect(function() -- Line: 686
                -- upvalues: u60 (ref), u196 (copy), v (copy)
                u60(u196, v.id);
            end);
            v206.button.SelectionGained:Connect(function() -- Line: 687
                -- upvalues: u60 (ref), u196 (copy), v (copy)
                u60(u196, v.id);
            end);
        end;
    end;

    return {
        key = p197.key,
        frame = Frame,
        count = v203,
        cells = UIGridLayout
    };
end;

local function buildDetail(p207: table, p208: userdata) -- Line: 692
    -- upvalues: text (copy), FONT (copy), Color3_fromRGB_ret (copy), InventoryChrome (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret4 (copy), FONT_SEMI (copy), row (copy), art (copy), FONT_BODY (copy), Color3_fromRGB_ret5 (copy)
    local Frame = Instance.new("Frame");

    for i, v in pairs({
        Name = "Detail",
        BackgroundTransparency = 1
    }) do
        Frame[i] = v;
    end;

    if p208 then
        Frame.Parent = p208;
    end;

    local Frame2 = Instance.new("Frame");

    for i, v in pairs({
        Name = "Slot",
        BackgroundTransparency = 1
    }) do
        Frame2[i] = v;
    end;

    if Frame then
        Frame2.Parent = Frame;
    end;

    local v209 = text(Frame, "", FONT, 21, Color3_fromRGB_ret, {
        Name = "AchievementName",
        TextWrapped = true,
        ZIndex = 2,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    InventoryChrome.Shadow(v209);
    local v210 = text(Frame, "", FONT_MEDIUM, 15, Color3_fromRGB_ret3, {
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    local v211 = {
        Name = "Facts",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        Selectable = false,
        ScrollBarImageColor3 = Color3_fromRGB_ret3,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
    };
    local ScrollingFrame = Instance.new("ScrollingFrame");

    for i, v in pairs(v211) do
        ScrollingFrame[i] = v;
    end;

    if Frame then
        ScrollingFrame.Parent = Frame;
    end;

    local v212 = {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout = Instance.new("UIListLayout");

    for i, v in pairs(v212) do
        UIListLayout[i] = v;
    end;

    if ScrollingFrame then
        UIListLayout.Parent = ScrollingFrame;
    end;

    local function paragraph(p213: number, p214: userdata, p215) -- Line: 703
        -- upvalues: text (ref), ScrollingFrame (copy)
        return text(ScrollingFrame, "", p214, 16, p215, {
            TextWrapped = true,
            RichText = true,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 0),
            TextYAlignment = Enum.TextYAlignment.Top,
            LayoutOrder = p213
        });
    end;

    local v216 = paragraph(1, FONT_MEDIUM, Color3_fromRGB_ret2);
    local v217 = {
        Name = "Progress",
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, 36)
    };
    local Frame3 = Instance.new("Frame");

    for i, v in pairs(v217) do
        Frame3[i] = v;
    end;

    if ScrollingFrame then
        Frame3.Parent = ScrollingFrame;
    end;

    local v218 = {
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_fromRGB_ret7,
        Size = UDim2.new(1, 0, 0, 12)
    };
    local Frame4 = Instance.new("Frame");

    for i, v in pairs(v218) do
        Frame4[i] = v;
    end;

    if Frame3 then
        Frame4.Parent = Frame3;
    end;

    local v219 = {
        CornerRadius = UDim.new(0, 3)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v219) do
        UICorner[i] = v;
    end;

    if Frame4 then
        UICorner.Parent = Frame4;
    end;

    local v220 = {
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_fromRGB_ret4,
        Size = UDim2.fromScale(0, 1)
    };
    local Frame5 = Instance.new("Frame");

    for i, v in pairs(v220) do
        Frame5[i] = v;
    end;

    if Frame4 then
        Frame5.Parent = Frame4;
    end;

    local v221 = {
        CornerRadius = UDim.new(0, 3)
    };
    local UICorner2 = Instance.new("UICorner");

    for i, v in pairs(v221) do
        UICorner2[i] = v;
    end;

    if Frame5 then
        UICorner2.Parent = Frame5;
    end;

    local v222 = text(Frame3, "", FONT_SEMI, 15, Color3_fromRGB_ret, {
        Position = UDim2.fromOffset(0, 16),
        Size = UDim2.new(1, 0, 0, 20)
    });
    local v223 = text(Frame3, "", FONT_MEDIUM, 14, Color3_fromRGB_ret3, {
        Position = UDim2.fromOffset(0, 16),
        Size = UDim2.new(1, 0, 0, 20),
        TextXAlignment = Enum.TextXAlignment.Right
    });
    local v224 = paragraph(3, FONT_MEDIUM, Color3_fromRGB_ret3);
    local v225 = paragraph(4, FONT_MEDIUM, Color3_fromRGB_ret2);
    local v226 = {
        Name = "Reward",
        BackgroundTransparency = 1,
        LayoutOrder = 5,
        Size = UDim2.new(1, 0, 0, 28)
    };
    local Frame6 = Instance.new("Frame");

    for i, v in pairs(v226) do
        Frame6[i] = v;
    end;

    if ScrollingFrame then
        Frame6.Parent = ScrollingFrame;
    end;

    row(Frame6, 8);
    local v227 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(26, 26)
    };
    local Frame7 = Instance.new("Frame");

    for i, v in pairs(v227) do
        Frame7[i] = v;
    end;

    if Frame6 then
        Frame7.Parent = Frame6;
    end;

    art(Frame7, 112, 1);
    local v228 = text(Frame6, "", FONT_BODY, 17, Color3_fromRGB_ret3, {
        RichText = true,
        LayoutOrder = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromScale(0, 1)
    });
    local v229 = paragraph(6, FONT_MEDIUM, Color3_fromRGB_ret5);
    v229.Text = "That claim didn\'t go through. Try again.";
    local v230 = {
        Name = "Tiers",
        BackgroundTransparency = 1,
        LayoutOrder = 7,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0)
    };
    local Frame8 = Instance.new("Frame");

    for i, v in pairs(v230) do
        Frame8[i] = v;
    end;

    if ScrollingFrame then
        Frame8.Parent = ScrollingFrame;
    end;

    local v231 = {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout2 = Instance.new("UIListLayout");

    for i, v in pairs(v231) do
        UIListLayout2[i] = v;
    end;

    if Frame8 then
        UIListLayout2.Parent = Frame8;
    end;

    local v232 = text(Frame8, "Every tier", FONT_SEMI, 14, Color3_fromRGB_ret3, {
        Size = UDim2.new(1, 0, 0, 18)
    });
    local v233 = {
        Name = "Row",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 64)
    };
    local Frame9 = Instance.new("Frame");

    for i, v in pairs(v233) do
        Frame9[i] = v;
    end;

    if Frame8 then
        Frame9.Parent = Frame8;
    end;

    local v234 = {
        PaddingLeft = UDim.new(0, 4),
        PaddingTop = UDim.new(0, 3)
    };
    local UIPadding = Instance.new("UIPadding");

    for i, v in pairs(v234) do
        UIPadding[i] = v;
    end;

    if Frame9 then
        UIPadding.Parent = Frame9;
    end;

    row(Frame9, 14, Enum.VerticalAlignment.Top);

    return {
        root = Frame,
        holder = Frame2,
        name = v209,
        division = v210,
        info = ScrollingFrame,
        desc = v216,
        progress = Frame3,
        bar = Frame5,
        value = v222,
        left = v223,
        also = v224,
        status = v225,
        reward = v228,
        note = v229,
        ladder = Frame8,
        ladderTitle = v232,
        ladderRow = Frame9,
        ladderSlots = {}
    };
end;

local function firstPick() -- Line: 740
    -- upvalues: AchievementConfig (copy), LocalPlayer (copy), LevelSeason (copy), statusOf (copy)
    local v235 = AchievementConfig.Decode(LocalPlayer:GetAttribute(AchievementConfig.ATTRIBUTE));
    local v236 = LevelSeason.EffectiveLevel(LocalPlayer);
    local id = AchievementConfig.LIST[1].id;
    local v237 = -1;

    for _, v in ipairs(AchievementConfig.LIST) do
        local v238, v239 = statusOf(v235, v, v236);

        if v238 == "ready" then
            return v.id;
        end;

        if v238 == "locked" and (v239 < 1 and v237 < v239) then
            id = v.id;
            v237 = v239;
        end;
    end;

    return id;
end;

function u49.Open() -- Line: 752
    -- upvalues: u62 (ref), u74 (ref), AssetImages (copy), Color3_fromRGB_ret6 (copy), ItemIcon (copy), art (copy), text (copy), FONT (copy), Color3_fromRGB_ret (copy), InventoryChrome (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret3 (copy), row (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret7 (copy), FONT_SEMI (copy), Color3_fromRGB_ret2 (copy), button (copy), buildDetail (copy), AchievementConfig (copy), section (copy), UserInputService (copy), close (copy), claim (copy), GuiService (copy), u60 (ref), u61 (ref), u47 (ref), LocalPlayer (copy), refresh (copy), firstPick (copy), GameAudio (copy), DialogMotion (copy)
    local v240 = u62;

    if not v240 or u74 then
        return;
    end;

    local v241 = {
        Name = "AchievementsPanel",
        DisplayOrder = 25,
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    };
    local ScreenGui = Instance.new("ScreenGui");

    for i, v in pairs(v241) do
        ScreenGui[i] = v;
    end;

    local v242 = {
        Name = "Backdrop",
        Text = "",
        AutoButtonColor = false,
        Selectable = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.fromRGB(4, 16, 24),
        Position = UDim2.fromOffset(0, -100),
        Size = UDim2.new(1, 0, 1, 200)
    };
    local TextButton = Instance.new("TextButton");

    for i, v in pairs(v242) do
        TextButton[i] = v;
    end;

    if ScreenGui then
        TextButton.Parent = ScreenGui;
    end;

    local v243 = {
        Name = "Panel",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        SelectionGroup = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
        SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
        SelectionBehaviorRight = Enum.SelectionBehavior.Stop
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v243) do
        Frame[i] = v;
    end;

    if ScreenGui then
        Frame.Parent = ScreenGui;
    end;

    local v244 = {
        Name = "Skin",
        BackgroundTransparency = 1,
        Active = true,
        Size = UDim2.fromScale(1, 1),
        Image = AssetImages.Get("gui_box.png"),
        ScaleType = Enum.ScaleType.Slice,
        ResampleMode = Enum.ResamplerMode.Pixelated,
        SliceCenter = Rect.new(9, 9, 21, 21)
    };
    local ImageLabel2 = Instance.new("ImageLabel");

    for i, v in pairs(v244) do
        ImageLabel2[i] = v;
    end;

    if Frame then
        ImageLabel2.Parent = Frame;
    end;

    local v245 = {
        Name = "Fill",
        BackgroundTransparency = 0.06,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(4, 4),
        Size = UDim2.new(1, -9, 1, -9),
        BackgroundColor3 = Color3_fromRGB_ret6
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v245) do
        Frame2[i] = v;
    end;

    if ImageLabel2 then
        Frame2.Parent = ImageLabel2;
    end;

    local Frame3 = Instance.new("Frame");

    for i, v in pairs({
        Name = "Body",
        BackgroundTransparency = 1
    }) do
        Frame3[i] = v;
    end;

    if ImageLabel2 then
        Frame3.Parent = ImageLabel2;
    end;

    local Frame4 = Instance.new("Frame");

    for i, v in pairs({
        Name = "Header",
        BackgroundTransparency = 1
    }) do
        Frame4[i] = v;
    end;

    if Frame3 then
        Frame4.Parent = Frame3;
    end;

    local Frame5 = Instance.new("Frame");

    for i, v in pairs({
        Name = "Crest",
        BackgroundTransparency = 1
    }) do
        Frame5[i] = v;
    end;

    if Frame4 then
        Frame5.Parent = Frame4;
    end;

    ItemIcon.Sprite(Frame5, "gui_itembox.png", Vector2.new(1, 1) * 40, 40, UDim2.fromScale(1, 1)).Name = "Frame";
    local v246 = {
        BackgroundTransparency = 1,
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame6 = Instance.new("Frame");

    for i, v in pairs(v246) do
        Frame6[i] = v;
    end;

    if Frame5 then
        Frame6.Parent = Frame5;
    end;

    art(Frame6, 394, 0.64);
    local v247 = text(Frame4, "Achievements", FONT, 28, Color3_fromRGB_ret, {
        Name = "Title",
        ZIndex = 2,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    InventoryChrome.Shadow(v247);
    local v248 = text(Frame4, "", FONT_MEDIUM, 15, Color3_fromRGB_ret3, {
        Name = "Subtitle",
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    local v249 = {
        Name = "Close",
        BackgroundTransparency = 1,
        Image = AssetImages.Get("cross.png"),
        ImageRectSize = Vector2.new(46, 44),
        ResampleMode = Enum.ResamplerMode.Pixelated,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 4, 0.5, 0)
    };
    local ImageButton = Instance.new("ImageButton");

    for i, v in pairs(v249) do
        ImageButton[i] = v;
    end;

    if Frame4 then
        ImageButton.Parent = Frame4;
    end;

    local v250 = {
        Name = "GemsEarned",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 30)
    };
    local Frame7 = Instance.new("Frame");

    for i, v in pairs(v250) do
        Frame7[i] = v;
    end;

    if Frame4 then
        Frame7.Parent = Frame4;
    end;

    row(Frame7, 7);
    local v251 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(28, 28)
    };
    local Frame8 = Instance.new("Frame");

    for i, v in pairs(v251) do
        Frame8[i] = v;
    end;

    if Frame7 then
        Frame8.Parent = Frame7;
    end;

    art(Frame8, 112, 1);
    local v252 = text(Frame7, "0", FONT, 20, Color3_fromRGB_ret4, {
        LayoutOrder = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromScale(0, 1)
    });
    local v253 = text(Frame7, "gems earned", FONT_MEDIUM, 14, Color3_fromRGB_ret3, {
        LayoutOrder = 2,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromScale(0, 1)
    });
    local v254 = {
        Name = "Collection",
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_fromRGB_ret7
    };
    local Frame9 = Instance.new("Frame");

    for i, v in pairs(v254) do
        Frame9[i] = v;
    end;

    if Frame3 then
        Frame9.Parent = Frame3;
    end;

    local v255 = {
        CornerRadius = UDim.new(0, 6)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v255) do
        UICorner[i] = v;
    end;

    if Frame9 then
        UICorner.Parent = Frame9;
    end;

    local v256 = {
        Name = "Slots",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 5,
        ScrollBarImageTransparency = 0.3,
        Selectable = false,
        Size = UDim2.fromScale(1, 1),
        ScrollBarImageColor3 = Color3_fromRGB_ret3,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
    };
    local ScrollingFrame = Instance.new("ScrollingFrame");

    for i, v in pairs(v256) do
        ScrollingFrame[i] = v;
    end;

    if Frame9 then
        ScrollingFrame.Parent = Frame9;
    end;

    local UIPadding = Instance.new("UIPadding");

    for i, v in pairs({}) do
        UIPadding[i] = v;
    end;

    if ScrollingFrame then
        UIPadding.Parent = ScrollingFrame;
    end;

    local v257 = {
        Padding = UDim.new(0, 16),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout = Instance.new("UIListLayout");

    for i, v in pairs(v257) do
        UIListLayout[i] = v;
    end;

    if ScrollingFrame then
        UIListLayout.Parent = ScrollingFrame;
    end;

    local v258 = {
        Name = "Footer",
        BackgroundTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1)
    };
    local Frame10 = Instance.new("Frame");

    for i, v in pairs(v258) do
        Frame10[i] = v;
    end;

    if Frame3 then
        Frame10.Parent = Frame3;
    end;

    local v259 = text(Frame10, "", FONT_SEMI, 16, Color3_fromRGB_ret2, {
        Size = UDim2.new(1, -220, 1, -4),
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    local v260 = button(Frame10, "ClaimAll", InventoryChrome.ButtonColors.Primary, true, true);
    v260.control.AnchorPoint = Vector2.new(1, 0);
    v260.control.Position = UDim2.fromScale(1, 0);
    local u261 = {
        screen = ScreenGui,
        backdrop = TextButton,
        group = Frame,
        skin = ImageLabel2,
        fill = Frame2,
        body = Frame3,
        header = Frame4,
        crest = Frame5,
        title = v247,
        subtitle = v248,
        wallet = Frame7,
        walletGem = Frame8,
        walletText = v252,
        walletLabel = v253,
        closeButton = ImageButton,
        well = Frame9,
        scroll = ScrollingFrame,
        sections = {},
        slots = {},
        order = {},
        detail = nil,
        footer = Frame10,
        footerText = v259,
        claimAll = v260,
        selected = "",
        columns = 6,
        compact = false,
        narrow = false,
        readyCount = 0,
        waiting = {},
        failed = {},
        connections = {},
        closing = false,
        counting = false
    };
    u261.detail = buildDetail(u261, Frame3);

    for i, v in ipairs(AchievementConfig.DIVISIONS) do
        local sections = u261.sections;
        local v262 = section(u261, v, i);
        table.insert(sections, v262);
    end;

    u74 = u261;
    table.insert(u261.connections, UserInputService.InputBegan:Connect(function(p263, p264) -- Line: 823
        -- upvalues: u261 (copy), close (ref), claim (ref), UserInputService (ref), GuiService (ref), u60 (ref), u61 (ref)
        if u261.closing then
            return;
        end;

        local KeyCode = p263.KeyCode;

        if KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
            close();

            return;
        end;

        if p264 then
            return;
        end;

        if KeyCode == Enum.KeyCode.Return or KeyCode == Enum.KeyCode.KeypadEnter then
            claim(u261);

            return;
        end;

        local v265;

        if KeyCode == Enum.KeyCode.Left then
            v265 = -1;
        elseif KeyCode == Enum.KeyCode.Right then
            v265 = 1;
        elseif KeyCode == Enum.KeyCode.Up then
            v265 = -u261.columns;
        else
            v265 = KeyCode ~= Enum.KeyCode.Down and 0 or u261.columns;
        end;

        if v265 == 0 or UserInputService.GamepadEnabled and GuiService.SelectedObject then
            return;
        end;

        local v266 = table.find(u261.order, u261.selected) or 1;
        local v267 = u261.order[math.clamp(v266 + v265, 1, #u261.order)];
        u60(u261, v267);
        local v268 = u261.slots[v267];

        if v268 then
            u61(u261, v268);
        end;
    end));
    local connections = u261.connections;
    local PropertyChangedSignal = GuiService:GetPropertyChangedSignal("SelectedObject");
    table.insert(connections, PropertyChangedSignal:Connect(function() -- Line: 845
        -- upvalues: GuiService (ref), ScrollingFrame (copy), u261 (copy), u61 (ref)
        local SelectedObject = GuiService.SelectedObject;

        if not (SelectedObject and SelectedObject:IsDescendantOf(ScrollingFrame)) then
            return;
        end;

        local v269 = u261.slots[SelectedObject.Name];

        if v269 then
            u61(u261, v269);
        end;
    end));
    local connections2 = u261.connections;
    local PropertyChangedSignal2 = ScreenGui:GetPropertyChangedSignal("AbsoluteSize");
    table.insert(connections2, PropertyChangedSignal2:Connect(function() -- Line: 851
        -- upvalues: u47 (ref), u261 (copy)
        u47(u261);
    end));
    local connections3 = u261.connections;
    local AttributeChangedSignal = LocalPlayer:GetAttributeChangedSignal(AchievementConfig.ATTRIBUTE);
    table.insert(connections3, AttributeChangedSignal:Connect(function() -- Line: 852
        -- upvalues: refresh (ref), u261 (copy)
        refresh(u261);
    end));
    local connections4 = u261.connections;
    local AttributeChangedSignal2 = LocalPlayer:GetAttributeChangedSignal("Level");
    table.insert(connections4, AttributeChangedSignal2:Connect(function() -- Line: 853
        -- upvalues: refresh (ref), u261 (copy)
        refresh(u261);
    end));
    TextButton.Activated:Connect(close);
    ImageButton.Activated:Connect(close);
    v260.control.Activated:Connect(function() -- Line: 856
        -- upvalues: claim (ref), u261 (copy)
        claim(u261);
    end);
    ScreenGui.Parent = v240;
    u47(u261);
    u60(u261, firstPick(), true);
    local u270 = u261.slots[u261.selected];

    if u270 then
        task.defer(function() -- Line: 862
            -- upvalues: u74 (ref), u261 (copy), u61 (ref), u270 (copy)
            if u74 == u261 then
                u61(u261, u270);
            end;
        end);
    end;

    v240:SetAttribute("DialogOpen", true);
    GameAudio.Play("DialogOpen");
    DialogMotion.Open(ImageLabel2, {
        shadeAlpha = 0.5,
        shade = TextButton,
        fill = Frame2,

        onDone = function() -- Line: 869, Name: onDone
            -- upvalues: u74 (ref), u261 (copy), UserInputService (ref), u270 (copy), GuiService (ref)
            if u74 == u261 and (UserInputService.GamepadEnabled and (u270 and not GuiService.SelectedObject)) then
                GuiService.SelectedObject = u270.button;
            end;
        end
    });

    if UserInputService.GamepadEnabled and u270 then
        task.defer(function() -- Line: 876
            -- upvalues: u74 (ref), u261 (copy), GuiService (ref), u270 (copy)
            if u74 == u261 then
                GuiService.SelectedObject = u270.button;
            end;
        end);
    end;
end;

function u49.Claimed(p271: table, p272: number) -- Line: 881
    -- upvalues: u74 (ref), AchievementConfig (copy), LocalPlayer (copy), burst (copy), GameAudio (copy), refresh (copy)
    local v273 = u74;

    if not (v273 and (typeof(p271) == "table" and typeof(p272) == "number")) then
        return;
    end;

    local v274 = v273.source or v273.claimAll.control;
    v273.source = nil;
    v273.denyReason = nil;
    table.clear(v273.waiting);

    for _, v in ipairs(p271) do
        v273.failed[v] = nil;
    end;

    local v275 = AchievementConfig.Decode(LocalPlayer:GetAttribute(AchievementConfig.ATTRIBUTE));
    local v276 = 0;

    for _, v in ipairs(AchievementConfig.LIST) do
        if v275.c[v.id] then
            v276 = v276 + AchievementConfig.Reward(v);
        end;
    end;

    if p271[1] and v275.c[p271[1]] then
        v276 = v276 - p272;
    end;

    burst(v273, v274, p272, v276);
    GameAudio.Play("TradeComplete");
    refresh(v273);
end;

function u49.Denied(p277: table?, p278: string?) -- Line: 904
    -- upvalues: u74 (ref), refresh (copy)
    local v279 = u74;

    if not v279 then
        return;
    end;

    v279.source = nil;
    table.clear(v279.waiting);

    if typeof(p277) == "table" then
        for _, v in ipairs(p277) do
            if typeof(v) == "string" then
                v279.failed[v] = true;
            end;
        end;
    end;

    v279.denyReason = (typeof(p278) ~= "string" or p278 == "") and "That claim didn\'t go through. Try again." or p278;
    refresh(v279);
end;

local u280 = {};
local u281 = false;

local function showToast(p282: string) -- Line: 925
    -- upvalues: u62 (ref), AchievementConfig (copy), AssetImages (copy), Color3_fromRGB_ret6 (copy), slot (copy), paintSlot (copy), GuiService (copy), text (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret3 (copy), FONT (copy), Color3_fromRGB_ret (copy), InventoryChrome (copy), FONT_BODY (copy), Color3_fromRGB_ret4 (copy), u49 (copy), tween (copy)
    local v283 = u62;
    local v284 = AchievementConfig.BY_ID[p282];

    if not (v283 and v284) then
        return;
    end;

    local v285 = {
        Name = "AchievementToast",
        DisplayOrder = 45,
        ResetOnSpawn = false,
        ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    };
    local ScreenGui = Instance.new("ScreenGui");

    for i, v in pairs(v285) do
        ScreenGui[i] = v;
    end;

    if v283 then
        ScreenGui.Parent = v283;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local math_min_ret = math.min(380, (not workspace_CurrentCamera and 800 or workspace_CurrentCamera.ViewportSize.X) - 24);
    local v286 = {
        Name = "Toast",
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Image = AssetImages.Get("gui_box.png"),
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(9, 9, 21, 21),
        ResampleMode = Enum.ResamplerMode.Pixelated,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, -100),
        Size = UDim2.fromOffset(math_min_ret, 82)
    };
    local ImageButton = Instance.new("ImageButton");

    for i, v in pairs(v286) do
        ImageButton[i] = v;
    end;

    if ScreenGui then
        ImageButton.Parent = ScreenGui;
    end;

    local v287 = {
        Name = "Fill",
        BackgroundTransparency = 0.06,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(4, 4),
        Size = UDim2.new(1, -9, 1, -9),
        BackgroundColor3 = Color3_fromRGB_ret6
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v287) do
        Frame[i] = v;
    end;

    if ImageButton then
        Frame.Parent = ImageButton;
    end;

    local v288 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(14, 12),
        Size = UDim2.fromOffset(54, 54)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v288) do
        Frame2[i] = v;
    end;

    if ImageButton then
        Frame2.Parent = ImageButton;
    end;

    local v289 = slot(Frame2, v284);
    v289.button.Active = false;
    v289.button.Selectable = false;
    paintSlot(v289, "ready", 1);
    v289.scale.Scale = GuiService.ReducedMotionEnabled and 1 or 0.5;
    text(ImageButton, "Achievement unlocked", FONT_MEDIUM, 13, Color3_fromRGB_ret3, {
        Position = UDim2.fromOffset(80, 10),
        Size = UDim2.new(1, -94, 0, 18)
    });
    local v290 = text(ImageButton, v284.name, FONT, 19, Color3_fromRGB_ret, {
        ZIndex = 2,
        Position = UDim2.fromOffset(80, 27),
        Size = UDim2.new(1, -94, 0, 24),
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    InventoryChrome.Shadow(v290);
    text(ImageButton, string.format("%s gems waiting. Tap to claim.", AchievementConfig.Comma(AchievementConfig.Reward(v284))), FONT_BODY, 13, Color3_fromRGB_ret4, {
        Position = UDim2.fromOffset(80, 51),
        Size = UDim2.new(1, -94, 0, 18),
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    ImageButton.Activated:Connect(function() -- Line: 952
        -- upvalues: u49 (ref)
        u49.Open();
    end);
    tween(ImageButton, 0.4, {
        Position = UDim2.new(0.5, 0, 0, 12)
    }, Enum.EasingStyle.Back).Completed:Wait();
    tween(v289.scale, 0.35, {
        Scale = 1
    }, Enum.EasingStyle.Back);
    task.wait(4.2);
    tween(ImageButton, 0.28, {
        Position = UDim2.new(0.5, 0, 0, -100)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Wait();
    ScreenGui:Destroy();
end;

function u49.Toast(p291: string) -- Line: 962
    -- upvalues: u280 (copy), u74 (ref), refresh (copy), u281 (ref), showToast (copy)
    if typeof(p291) ~= "string" then
        return;
    end;

    table.insert(u280, p291);
    local v292 = u74;

    if v292 then
        refresh(v292);
    end;

    if u281 then
        return;
    end;

    u281 = true;
    task.spawn(function() -- Line: 969
        -- upvalues: u280 (ref), showToast (ref), u281 (ref)
        while #u280 > 0 do
            local table_remove_ret = table.remove(u280, 1);
            local success, result = pcall(showToast, table_remove_ret);

            if not success then
                warn("[AchievementsPanel] toast:", result);
            end;
        end;

        u281 = false;
    end);
end;

function u49.Init(p293: userdata, p294: function) -- Line: 979
    -- upvalues: u62 (ref), u48 (ref)
    u62 = p293;
    u48 = p294;
end;

return u49;