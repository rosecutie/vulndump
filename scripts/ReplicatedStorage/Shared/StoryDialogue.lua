-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local StoryNpc = require(script_Parent.StoryNpc);
local StoryQuests = require(script_Parent.StoryQuests);
local TopianNames = require(script_Parent.TopianNames);
local v1 = {};
local LocalPlayer = Players.LocalPlayer;
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(255, 244, 222);
local Color3_fromRGB_ret2 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret3 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret4 = Color3.fromRGB(54, 102, 128);
local Color3_fromRGB_ret5 = Color3.fromRGB(150, 226, 255);
local u2 = false;

function v1.Playing() -- Line: 52
    -- upvalues: u2 (ref)
    return u2;
end;

local function make(p3: string, p4: table, p5: userdata?) -- Line: 56
    local Instance_new_ret = Instance.new(p3);

    for i, v in pairs(p4) do
        Instance_new_ret[i] = v;
    end;

    if p5 then
        Instance_new_ret.Parent = p5;
    end;

    return Instance_new_ret;
end;

local function makeSpritePortrait(p6: userdata, u7: any, u8: number) -- Line: 63
    -- upvalues: AssetImages (copy)
    local v9 = {
        Name = "Portrait",
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 6,
        Size = UDim2.fromOffset(u8, u8)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v9) do
        Frame[i] = v;
    end;

    if p6 then
        Frame.Parent = p6;
    end;

    local math_round_ret = math.round(u8 * 0.05);
    local math_max_ret = math.max(2, math_round_ret);
    local math_max_ret2 = math.max(8, u8 - math_max_ret * 2);
    local u10 = u7.poses[u7.defaultPose or "idle1"] or (u7.poses.idle1 or Vector2.zero);
    local v11 = {
        Name = "Sprite",
        BackgroundTransparency = 1,
        ZIndex = 6,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(math_max_ret2, math_max_ret2),
        Image = AssetImages.Get(u7.image),
        ImageRectSize = u7.cell,
        ImageRectOffset = u10,
        ResampleMode = Enum.ResamplerMode.Pixelated
    };
    local ImageLabel = Instance.new("ImageLabel");

    for i, v in pairs(v11) do
        ImageLabel[i] = v;
    end;

    if Frame then
        ImageLabel.Parent = Frame;
    end;

    local u12 = false;

    return {
        isSprite = true,
        frame = Frame,

        SetTalking = function(p13: boolean) -- Line: 91, Name: SetTalking
            -- upvalues: u12 (ref), ImageLabel (copy)
            u12 = p13;

            if not p13 then
                ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
            end;
        end,

        SetPose = function(p14: string) -- Line: 97, Name: SetPose
            -- upvalues: ImageLabel (copy), u7 (copy), u10 (copy)
            ImageLabel.ImageRectOffset = u7.poses[p14] or u10;
        end,

        Redraw = function() -- Line: 100, Name: Redraw
            -- upvalues: u12 (ref), u8 (copy), ImageLabel (copy)
            if not u12 then
                ImageLabel.Position = UDim2.fromScale(0.5, 0.5);

                return;
            end;

            local v15 = os.clock() * 16;
            local math_sin_ret = math.sin(v15);
            local v16 = -math.abs(math_sin_ret);
            local math_round_ret2 = math.round(u8 * 0.035);
            local v17 = v16 * math.max(2, math_round_ret2);
            ImageLabel.Position = UDim2.new(0.5, 0, 0.5, (math.round(v17)));
        end,

        Destroy = function() -- Line: 108, Name: Destroy
            -- upvalues: Frame (copy)
            Frame:Destroy();
        end
    };
end;

function v1.Play(p18: table, u19: function?) -- Line: 115
    -- upvalues: u2 (ref), StoryQuests (copy), LocalPlayer (copy), TopianNames (copy), GuiService (copy), TweenService (copy), FONT (copy), GameConsole (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), InventoryChrome (copy), RunService (copy), SoundService (copy), makeSpritePortrait (copy), StoryNpc (copy), DialogMotion (copy), GameAudio (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), FONT_SEMI (copy), UserInputService (copy)
    if u2 then
        return;
    end;

    local u20, v21 = StoryQuests.Npc(p18.npc);

    if not u20 then
        if u19 then
            u19(nil);
        end;

        return;
    end;

    local u22 = {
        [u20.key] = u20
    };

    for _, v in ipairs(v21 and v21.cast or {}) do
        u22[v.key] = v;
    end;

    u2 = true;
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    PlayerGui:SetAttribute("DialogOpen", true);
    PlayerGui:SetAttribute("StoryScene", true);
    local u23 = TopianNames.Get(LocalPlayer);
    local v24 = {
        Name = "StoryDialogue",
        ResetOnSpawn = false,
        DisplayOrder = 45,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    };
    local ScreenGui = Instance.new("ScreenGui");

    for i, v in pairs(v24) do
        ScreenGui[i] = v;
    end;

    if PlayerGui then
        ScreenGui.Parent = PlayerGui;
    end;

    local v25 = {
        Name = "Catcher",
        Text = "",
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 1)
    };
    local TextButton = Instance.new("TextButton");

    for i, v in pairs(v25) do
        TextButton[i] = v;
    end;

    if ScreenGui then
        TextButton.Parent = ScreenGui;
    end;

    local v26 = {
        Name = "BarTop",
        BorderSizePixel = 0,
        ZIndex = 2,
        BackgroundColor3 = Color3.new(0, 0, 0),
        Size = UDim2.new(1, 0, 0.09, 0),
        Position = UDim2.fromScale(0, -0.09)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v26) do
        Frame[i] = v;
    end;

    if ScreenGui then
        Frame.Parent = ScreenGui;
    end;

    local v27 = {
        Name = "BarBottom",
        BorderSizePixel = 0,
        ZIndex = 2,
        BackgroundColor3 = Color3.new(0, 0, 0),
        AnchorPoint = Vector2.new(0, 1),
        Size = UDim2.new(1, 0, 0.09, 0),
        Position = UDim2.fromScale(0, 1.09)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v27) do
        Frame2[i] = v;
    end;

    if ScreenGui then
        Frame2.Parent = ScreenGui;
    end;

    local TweenInfo_new_ret = TweenInfo.new(GuiService.ReducedMotionEnabled and 0 or 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(Frame, TweenInfo_new_ret, {
        Position = UDim2.fromScale(0, 0)
    }):Play();
    TweenService:Create(Frame2, TweenInfo_new_ret, {
        Position = UDim2.fromScale(0, 1)
    }):Play();

    if p18.title then
        local v28 = {
            BackgroundTransparency = 1,
            TextSize = 18,
            TextStrokeTransparency = 1,
            ZIndex = 3,
            TextTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            FontFace = FONT,
            Text = p18.title,
            TextColor3 = u20.color
        };
        local TextLabel = Instance.new("TextLabel");

        for i, v in pairs(v28) do
            TextLabel[i] = v;
        end;

        if Frame then
            TextLabel.Parent = Frame;
        end;

        TweenService:Create(TextLabel, TweenInfo.new(0.6), {
            TextTransparency = 0
        }):Play();
    end;

    local u29 = GameConsole.Box("ImageLabel", ScreenGui, "Box", Color3_fromRGB_ret2, 0.12);
    u29.AnchorPoint = Vector2.new(0.5, 1);
    u29.ZIndex = 4;

    for _, child in ipairs(u29:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 4;
        end;
    end;

    local v30 = {
        Name = "PortraitWell",
        BorderSizePixel = 0,
        ZIndex = 5,
        BackgroundColor3 = Color3_fromRGB_ret3
    };
    local Frame3 = Instance.new("Frame");

    for i, v in pairs(v30) do
        Frame3[i] = v;
    end;

    if u29 then
        Frame3.Parent = u29;
    end;

    local v31 = {
        CornerRadius = UDim.new(0, 6)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v31) do
        UICorner[i] = v;
    end;

    if Frame3 then
        UICorner.Parent = Frame3;
    end;

    local v32 = {
        Name = "TextWell",
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        ZIndex = 5,
        BackgroundColor3 = Color3_fromRGB_ret3
    };
    local Frame4 = Instance.new("Frame");

    for i, v in pairs(v32) do
        Frame4[i] = v;
    end;

    if u29 then
        Frame4.Parent = u29;
    end;

    local v33 = {
        CornerRadius = UDim.new(0, 6)
    };
    local UICorner2 = Instance.new("UICorner");

    for i, v in pairs(v33) do
        UICorner2[i] = v;
    end;

    if Frame4 then
        UICorner2.Parent = Frame4;
    end;

    local v34 = {
        Name = "Text",
        BackgroundTransparency = 1,
        TextWrapped = true,
        TextStrokeTransparency = 1,
        RichText = false,
        ZIndex = 6,
        Text = "",
        FontFace = FONT_MEDIUM,
        TextColor3 = Color3_fromRGB_ret,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v34) do
        TextLabel[i] = v;
    end;

    if Frame4 then
        TextLabel.Parent = Frame4;
    end;

    local u35 = GameConsole.Box("ImageLabel", u29, "NamePlate", u20.color:Lerp(Color3_fromRGB_ret2, 0.35), 0);
    u35.ZIndex = 6;

    for _, child in ipairs(u35:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 6;
        end;
    end;

    local v36 = {
        BackgroundTransparency = 1,
        ZIndex = 7,
        FontFace = FONT,
        TextColor3 = Color3_new_ret,
        Size = UDim2.fromScale(1, 1),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = u20.name
    };
    local TextLabel2 = Instance.new("TextLabel");

    for i, v in pairs(v36) do
        TextLabel2[i] = v;
    end;

    if u35 then
        TextLabel2.Parent = u35;
    end;

    InventoryChrome.Shadow(TextLabel2);
    local v37 = {
        Name = "More",
        BackgroundTransparency = 1,
        Text = "▼",
        ZIndex = 7,
        Visible = false,
        FontFace = FONT,
        TextColor3 = u20.color,
        AnchorPoint = Vector2.new(1, 1)
    };
    local TextLabel3 = Instance.new("TextLabel");

    for i, v in pairs(v37) do
        TextLabel3[i] = v;
    end;

    if Frame4 then
        TextLabel3.Parent = Frame4;
    end;

    local v38 = {
        Name = "Choices",
        BackgroundTransparency = 1,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0.5, 1)
    };
    local Frame5 = Instance.new("Frame");

    for i, v in pairs(v38) do
        Frame5[i] = v;
    end;

    if ScreenGui then
        Frame5.Parent = ScreenGui;
    end;

    local u39 = 0;
    local u40 = 520;
    local u41 = 200;
    local u42 = nil;
    local u43 = {};
    local u44 = u20;
    local u45 = 18;
    local u46 = nil;
    local u47 = false;
    local u48 = {};

    local function playVoiceBlip(p49: string) -- Line: 188
        -- upvalues: RunService (ref), u48 (copy), SoundService (ref)
        if not RunService:IsRunning() then
            return;
        end;

        local v50 = u48[p49];

        if not v50 then
            v50 = Instance.new("Sound");
            v50.Name = "StoryDialogueVoice";
            v50.SoundId = p49;
            v50.Volume = 0.38;
            v50.Parent = SoundService;
            u48[p49] = v50;
        end;

        v50.PlaybackSpeed = 0.96 + math.random() * 0.08;
        v50.TimePosition = 0;
        v50:Play();
    end;

    local function applyChoiceLayout(p51: number) -- Line: 204
        -- upvalues: Frame5 (copy), u45 (ref), u41 (ref), u40 (ref)
        for _, child in ipairs(Frame5:GetChildren()) do
            if child:IsA("UIListLayout") or child:IsA("UIGridLayout") then
                child:Destroy();
            end;
        end;

        local math_max_ret = math.max(44, u45 + 22);
        local v52 = p51 * math_max_ret + math.max(0, p51 - 1) * 8;
        local v53;

        if p51 >= 4 and u41 < v52 then
            v53 = u40 >= 480;
        else
            v53 = false;
        end;

        if v53 then
            local math_min_ret = math.min(u40, 640);
            local math_ceil_ret = math.ceil(p51 / 2);
            local math_max_ret2 = math.max(1, math_ceil_ret);
            local math_floor_ret = math.floor((u41 - (math_max_ret2 - 1) * 6) / math_max_ret2);
            local math_clamp_ret = math.clamp(math_floor_ret, 40, math_max_ret);
            local math_floor_ret2 = math.floor((math_min_ret - 8) / 2);
            Frame5.Size = UDim2.fromOffset(math_min_ret, u41);
            local v54 = {
                FillDirectionMaxCells = 2,
                CellSize = UDim2.fromOffset(math_floor_ret2, math_clamp_ret),
                CellPadding = UDim2.fromOffset(8, 6),
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                SortOrder = Enum.SortOrder.LayoutOrder
            };
            local v55 = Frame5;
            local UIGridLayout = Instance.new("UIGridLayout");

            for i, v in pairs(v54) do
                UIGridLayout[i] = v;
            end;

            if v55 then
                UIGridLayout.Parent = v55;
            end;
        else
            Frame5.Size = UDim2.fromOffset(math.min(u40, 520), (math.max(u41, v52)));
            local v56 = {
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Bottom
            };
            local v57 = Frame5;
            local UIListLayout = Instance.new("UIListLayout");

            for i, v in pairs(v56) do
                UIListLayout[i] = v;
            end;

            if v57 then
                UIListLayout.Parent = v57;
            end;

            for _, child in ipairs(Frame5:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.Size = UDim2.new(1, 0, 0, math_max_ret);
                end;
            end;
        end;
    end;

    local function updatePlateSize(p58: boolean) -- Line: 244
        -- upvalues: u39 (ref), u40 (ref), TextLabel2 (copy), u45 (ref), u35 (copy)
        local v59 = p58 and 16 or u39 + 24;
        local math_max_ret = math.max(120, u40 - v59 - 8);
        local math_max_ret2 = math.max(120, #TextLabel2.Text * u45 * 0.62 + 36);
        u35.Size = UDim2.fromOffset(math.min(math_max_ret2, math_max_ret), u45 + 22);
        u35.Position = UDim2.new(0, v59, 0, -u45 - 14);
    end;

    local function showPortrait(p60) -- Line: 253
        -- upvalues: u43 (ref), u39 (ref), makeSpritePortrait (ref), Frame3 (copy), StoryNpc (ref), u42 (ref)
        local v61 = u43[p60.key];

        if not v61 and u39 > 0 then
            if p60.sprite then
                v61 = makeSpritePortrait(Frame3, p60.sprite, u39);
            else
                v61 = StoryNpc.Portrait(Frame3, p60.outfit, u39, 1, p60.skin, nil, p60.tint);
                v61.frame.ZIndex = 6;
            end;

            u43[p60.key] = v61;
        end;

        for i, v in pairs(u43) do
            v.frame.Visible = i == p60.key;
        end;

        u42 = v61;
    end;

    local u62 = 0;

    local function layout() -- Line: 270
        -- upvalues: DialogMotion (ref), u29 (copy), ScreenGui (copy), u40 (ref), u41 (ref), u45 (ref), u39 (ref), Frame3 (copy), u47 (ref), Frame4 (copy), TextLabel (copy), updatePlateSize (copy), TextLabel2 (copy), TextLabel3 (copy), Frame5 (copy), u62 (ref), applyChoiceLayout (copy), u42 (ref), u43 (ref), showPortrait (copy), u44 (ref), u46 (ref)
        if DialogMotion.IsAnimating(u29) then
            return;
        end;

        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X < 1 then
            return;
        end;

        local math_round_ret = math.round(AbsoluteSize.X * 0.9);
        local math_clamp_ret = math.clamp(math_round_ret, 300, 860);
        local math_round_ret2 = math.round(AbsoluteSize.Y * 0.26);
        local math_clamp_ret2 = math.clamp(math_round_ret2, 120, 190);
        local math_round_ret3 = math.round(AbsoluteSize.Y * 0.09);
        u40 = math_clamp_ret;
        u41 = math.max(96, AbsoluteSize.Y - math_round_ret3 * 2 - math_clamp_ret2 - 24);
        local math_round_ret4 = math.round(AbsoluteSize.Y * 0.034);
        u45 = math.clamp(math_round_ret4, 14, 22);
        u29.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
        u29.Position = UDim2.new(0.5, 0, 1, -math_round_ret3 - 6);
        u39 = math_clamp_ret2 - 30;
        Frame3.Position = UDim2.fromOffset(14, 15);
        Frame3.Size = UDim2.fromOffset(u39, u39);

        if u47 then
            Frame4.Position = UDim2.fromOffset(16, 15);
            Frame4.Size = UDim2.new(1, -32, 1, -30);
        else
            Frame4.Position = UDim2.fromOffset(u39 + 24, 15);
            Frame4.Size = UDim2.new(1, -(u39 + 24) - 16, 1, -30);
        end;

        TextLabel.Position = UDim2.fromOffset(12, 10);
        TextLabel.Size = UDim2.new(1, -24, 1, -20);
        TextLabel.TextSize = u45;
        updatePlateSize(u47);
        TextLabel2.TextSize = u45;
        TextLabel3.TextSize = u45;
        TextLabel3.Size = UDim2.fromOffset(u45, u45);
        TextLabel3.Position = UDim2.new(1, -8, 1, -4);
        Frame5.Position = UDim2.new(0.5, 0, 1, -math_round_ret3 - math_clamp_ret2 - 20);

        if u62 > 0 then
            applyChoiceLayout(u62);
        else
            Frame5.Size = UDim2.fromOffset(math.min(math_clamp_ret, 520), u41);
        end;

        if u42 and math.abs(u42.frame.AbsoluteSize.X - u39) > 1 then
            for _, v in pairs(u43) do
                v.Destroy();
            end;

            u43 = {};
            u42 = nil;
        end;

        if not u42 then
            showPortrait(u44);

            if u42 and (u42.isSprite and u46) then
                u42.SetPose(u46);
            end;
        end;
    end;

    layout();
    local u63 = ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
    DialogMotion.Open(u29, {
        onDone = layout
    });
    GameAudio.Play("DialogOpen");
    local table_clone_ret = table.clone(p18.lines);
    local u64 = 0;
    local u65 = nil;
    local u66 = 0;
    local u67 = nil;
    local u68 = nil;
    local u69 = nil;
    local u70 = nil;
    local u71 = "";
    local u72 = 0;
    local u73 = false;
    local u74 = false;
    local u75 = false;
    local u76 = 0;

    local function clearChoices() -- Line: 339
        -- upvalues: u62 (ref), Frame5 (copy)
        u62 = 0;

        for _, child in ipairs(Frame5:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;
    end;

    local function speaker(p77: string) -- Line: 346
        -- upvalues: u47 (ref), u44 (ref), u22 (copy), u20 (copy), showPortrait (copy), TextLabel2 (copy), u23 (copy), u35 (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret2 (ref), TextLabel3 (copy), Frame3 (copy), Frame4 (copy), u39 (ref), updatePlateSize (copy), TextLabel (copy), Color3_new_ret (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref)
        local v78 = p77 == "you";
        u47 = v78;

        if not v78 then
            u44 = u22[p77] or u20;
            showPortrait(u44);
        end;

        local v79;

        if v78 then
            v79 = u23;
        else
            v79 = u44.name;
        end;

        TextLabel2.Text = v79;
        local ChatFill = u35:FindFirstChild("ChatFill");

        if ChatFill and ChatFill:IsA("GuiObject") then
            local v80;

            if v78 then
                v80 = Color3_fromRGB_ret5:Lerp(Color3_fromRGB_ret2, 0.45);
            else
                v80 = u44.color:Lerp(Color3_fromRGB_ret2, 0.35);
            end;

            ChatFill.BackgroundColor3 = v80;
        end;

        local v81;

        if v78 then
            v81 = Color3_fromRGB_ret5;
        else
            v81 = u44.color;
        end;

        TextLabel3.TextColor3 = v81;
        Frame3.Visible = not v78;

        if v78 then
            Frame4.Position = UDim2.fromOffset(16, 15);
            Frame4.Size = UDim2.new(1, -32, 1, -30);
        else
            Frame4.Position = UDim2.fromOffset(u39 + 24, 15);
            Frame4.Size = UDim2.new(1, -(u39 + 24) - 16, 1, -30);
        end;

        updatePlateSize(v78);
        local v82;

        if v78 then
            v82 = Color3_fromRGB_ret5:Lerp(Color3_new_ret, 0.5);
        else
            v82 = Color3_fromRGB_ret;
        end;

        TextLabel.TextColor3 = v82;
        local v83;

        if v78 or not u44.font then
            v83 = FONT_MEDIUM;
        else
            v83 = u44.font;
        end;

        TextLabel.FontFace = v83;
    end;

    local u84 = nil;
    local u85 = nil;

    local function presentLine(p86: any, p87: boolean?) -- Line: 375
        -- upvalues: u69 (ref), speaker (copy), u47 (ref), u44 (ref), u46 (ref), u42 (ref), u71 (ref), u23 (copy), TextLabel (copy), TextLabel3 (copy), u72 (ref), u73 (ref)
        u69 = p86;
        speaker((tostring(p86[1])));

        if u47 or not u44.sprite then
            u46 = nil;
        else
            local v88;

            if typeof(p86.pose) == "string" then
                v88 = p86.pose;
            else
                v88 = u44.sprite.defaultPose or "idle1";
            end;

            u46 = v88;

            if u42 and u42.isSprite then
                u42.SetPose(v88);
            end;
        end;

        u71 = string.gsub(tostring(p86[2]), "{name}", u23);
        TextLabel.Text = u71;
        TextLabel3.Visible = false;

        if p87 then
            u72 = utf8.len(u71) or #u71;
            u73 = false;
            TextLabel.MaxVisibleGraphemes = -1;

            if u42 then
                u42.SetTalking(false);
            end;
        else
            u72 = 0;
            u73 = true;
            TextLabel.MaxVisibleGraphemes = 0;

            if u42 then
                u42.SetTalking(not u47);
            end;
        end;
    end;

    local function showChoices(u89) -- Line: 405
        -- upvalues: u74 (ref), u62 (ref), applyChoiceLayout (copy), u45 (ref), GameConsole (ref), Frame5 (copy), Color3_fromRGB_ret4 (ref), FONT_SEMI (ref), GameAudio (ref), clearChoices (copy), u70 (ref), u84 (ref), u65 (ref), u66 (ref), u67 (ref), u68 (ref), u85 (ref), presentLine (copy), u64 (ref), table_clone_ret (copy), GuiService (ref)
        local choices = u89.choices;

        if typeof(choices) ~= "table" or #choices == 0 then
            return false;
        end;

        u74 = true;
        u62 = #choices;
        applyChoiceLayout(#choices);
        local math_max_ret = math.max(44, u45 + 22);

        for i, v in ipairs(choices) do
            local u90 = tostring(v.label or (v[1] or ""));
            local u91;

            if typeof(v.action) == "string" and v.action ~= "" then
                u91 = v.action;
            else
                u91 = nil;
            end;

            local v92 = u91 == "leave";
            local v93;

            if v92 then
                v93 = Color3_fromRGB_ret4;
            else
                v93 = GameConsole.ACCENT;
            end;

            local v94, v95 = GameConsole.PixelButton(Frame5, "Choice" .. i, v93);
            v94.LayoutOrder = i;
            v94.Size = UDim2.new(1, 0, 0, math_max_ret);
            v94.ZIndex = 9;
            v95.ZIndex = 10;
            v95.FontFace = FONT_SEMI;
            v95.Text = u90;
            v95.TextSize = u45;
            v95.TextTruncate = Enum.TextTruncate.AtEnd;
            local CaptionShadow = v94:FindFirstChild("CaptionShadow");

            if CaptionShadow and CaptionShadow:IsA("TextLabel") then
                CaptionShadow.Visible = v92;
            end;

            v94.Activated:Connect(function() -- Line: 429
                -- upvalues: u74 (ref), GameAudio (ref), clearChoices (ref), v (copy), u91 (copy), u70 (ref), u84 (ref), u65 (ref), u66 (ref), u67 (ref), u68 (ref), u85 (ref), u89 (copy), u90 (copy), presentLine (ref), u64 (ref), table_clone_ret (ref)
                if not u74 then
                    return;
                end;

                u74 = false;
                GameAudio.Play("DialogConfirm");
                clearChoices();
                local v96 = {};

                if typeof(v.reply) == "table" then
                    for _, v2 in ipairs(v.reply) do
                        table.insert(v96, table.clone(v2));
                    end;
                end;

                if u91 ~= nil then
                    u70 = u91;

                    if #v96 == 0 then
                        u84();

                        return;
                    end;

                    u65 = v96;
                    u66 = 0;
                    u67 = u91;
                    u68 = nil;
                    u85();

                    return;
                end;

                local v97 = u89.loop == true;
                local v98 = {};
                local v99;

                if v96[1] == nil then
                    v99 = false;
                else
                    v99 = tostring(v96[1][1]) == "you";
                end;

                if u90 ~= "" and not v99 then
                    table.insert(v98, { "you", u90 });
                end;

                for _, v2 in ipairs(v96) do
                    table.insert(v98, v2);
                end;

                if not v97 then
                    for i2, v2 in ipairs(v98) do
                        table.insert(table_clone_ret, u64 + i2, v2);
                    end;

                    u85();

                    return;
                end;

                if #v98 == 0 then
                    presentLine(u89, true);

                    return;
                end;

                u65 = v98;
                u66 = 0;
                u67 = nil;
                u68 = u64;
                u85();
            end);
        end;

        local Choice1 = Frame5:FindFirstChild("Choice1");

        if Choice1 and GuiService:IsTenFootInterface() then
            GuiService.SelectedObject = Choice1;
        end;

        return true;
    end;

    u85 = function() -- Line: 485
        -- upvalues: u65 (ref), u66 (ref), presentLine (copy), u67 (ref), u68 (ref), u84 (ref), u64 (ref), table_clone_ret (copy)
        if u65 then
            u66 = u66 + 1;
            local v100 = u65[u66];

            if v100 then
                presentLine(v100, false);

                return;
            end;

            local v101 = u67;
            local v102 = u68;
            u65 = nil;
            u66 = 0;
            u67 = nil;
            u68 = nil;

            if v101 ~= nil then
                u84();

                return;
            end;

            if v102 ~= nil then
                u64 = v102;
                local v103 = table_clone_ret[u64];

                if v103 then
                    presentLine(v103, true);

                    return;
                end;
            end;
        end;

        u64 = u64 + 1;
        local v104 = table_clone_ret[u64];

        if v104 then
            presentLine(v104, false);

            return;
        end;

        u84();
    end;

    local function tap() -- Line: 521
        -- upvalues: u75 (ref), u74 (ref), u73 (ref), u72 (ref), u71 (ref), TextLabel (copy), u69 (ref), GameAudio (ref), u85 (ref)
        if u75 or u74 then
            return;
        end;

        if u73 then
            u73 = false;
            u72 = utf8.len(u71) or #u71;
            TextLabel.MaxVisibleGraphemes = -1;

            return;
        end;

        if u69 and u69.choices then
            return;
        end;

        GameAudio.Play("Hover");
        u85();
    end;

    local u108 = RunService.RenderStepped:Connect(function(p105) -- Line: 534
        -- upvalues: u73 (ref), u72 (ref), u71 (ref), TextLabel (copy), u76 (ref), u47 (ref), u44 (ref), playVoiceBlip (copy), GameAudio (ref), u75 (ref), u69 (ref), u74 (ref), Frame5 (copy), showChoices (copy), TextLabel3 (copy), u42 (ref)
        if u73 then
            u72 = u72 + p105 * 48;

            if (utf8.len(u71) or #u71) <= u72 then
                u73 = false;
                TextLabel.MaxVisibleGraphemes = -1;
            else
                TextLabel.MaxVisibleGraphemes = math.floor(u72);
                local os_clock_ret = os.clock();

                if os_clock_ret - u76 > 0.07 then
                    u76 = os_clock_ret;

                    if u47 or (not u44.voiceId or u44.voiceId == "") then
                        GameAudio.Play("Hover");
                    else
                        playVoiceBlip(u44.voiceId);
                    end;
                end;
            end;
        end;

        if not (u73 or u75) then
            local v106 = u69;

            if v106 and (v106.choices and (not u74 and Frame5:FindFirstChild("Choice1") == nil)) then
                if showChoices(v106) then
                    if v106.loop ~= true then
                        v106.choices = nil;
                    end;
                else
                    TextLabel3.Visible = true;
                    v106.choices = nil;
                end;
            else
                TextLabel3.Visible = not u74;
                local v107 = os.clock() * 6;
                TextLabel3.TextTransparency = 0.5 - math.sin(v107) * 0.5;
            end;

            if u42 then
                u42.SetTalking(false);
            end;
        end;

        if u42 then
            u42.Redraw();
        end;
    end);
    TextButton.Activated:Connect(tap);
    local u111 = UserInputService.InputBegan:Connect(function(p109, p110) -- Line: 576
        -- upvalues: u75 (ref), u69 (ref), u74 (ref), clearChoices (copy), u70 (ref), u84 (ref), u73 (ref), u72 (ref), u71 (ref), TextLabel (copy), GameAudio (ref), u85 (ref)
        if p109.KeyCode == Enum.KeyCode.Escape or p109.KeyCode == Enum.KeyCode.ButtonB then
            if not u75 and (u69 and (u69.loop == true and (u74 or u69.choices ~= nil))) then
                u74 = false;
                clearChoices();
                u70 = "leave";
                u84();
            end;

            return;
        end;

        if p109.KeyCode == Enum.KeyCode.Space or (p109.KeyCode == Enum.KeyCode.Return or p109.KeyCode == Enum.KeyCode.ButtonA) then
            if p110 and p109.KeyCode ~= Enum.KeyCode.ButtonA then
                return;
            end;

            if not u75 then
                if u74 then
                    return;
                end;

                if u73 then
                    u73 = false;
                    u72 = utf8.len(u71) or #u71;
                    TextLabel.MaxVisibleGraphemes = -1;

                    return;
                end;

                if u69 and u69.choices then
                    return;
                end;

                GameAudio.Play("Hover");
                u85();
            end;
        end;
    end);

    u84 = function() -- Line: 594
        -- upvalues: u75 (ref), u108 (copy), u111 (copy), u63 (copy), u48 (copy), GameAudio (ref), TweenService (ref), Frame (copy), TweenInfo_new_ret (copy), Frame2 (copy), DialogMotion (ref), u29 (copy), u43 (ref), ScreenGui (copy), PlayerGui (copy), u2 (ref), u19 (copy), u70 (ref)
        if u75 then
            return;
        end;

        u75 = true;
        u108:Disconnect();
        u111:Disconnect();
        u63:Disconnect();

        for _, v in pairs(u48) do
            v:Stop();
            v:Destroy();
        end;

        table.clear(u48);
        GameAudio.Play("DialogClose");
        TweenService:Create(Frame, TweenInfo_new_ret, {
            Position = UDim2.fromScale(0, -0.09)
        }):Play();
        TweenService:Create(Frame2, TweenInfo_new_ret, {
            Position = UDim2.fromScale(0, 1.09)
        }):Play();
        DialogMotion.Close(u29, nil, function() -- Line: 608
            -- upvalues: u43 (ref), ScreenGui (ref), PlayerGui (ref), u2 (ref), u19 (ref), u70 (ref)
            for _, v in pairs(u43) do
                v.Destroy();
            end;

            ScreenGui:Destroy();
            PlayerGui:SetAttribute("DialogOpen", false);
            PlayerGui:SetAttribute("StoryScene", nil);
            u2 = false;

            if u19 then
                u19(u70);
            end;
        end);
    end;

    for i, v in ipairs(table_clone_ret) do
        table_clone_ret[i] = table.clone(v);
    end;

    u85();
end;

return v1;