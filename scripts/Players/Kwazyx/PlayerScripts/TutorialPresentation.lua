-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared.AssetImages);
local InventoryChrome = require(Shared.InventoryChrome);
local DialogMotion = require(Shared.DialogMotion);
local GameAudio = require(Shared.GameAudio);
local GameConsole = require(Shared.GameConsole);
local ItemAtlas = require(Shared.ItemAtlas);
local ItemIcon = require(Shared.ItemIcon);
local OvenView = require(Shared.OvenView);
local PetBattleConfig = require(Shared.PetBattleConfig);
local StoryDialogue = require(Shared.StoryDialogue);
local StoryNpc = require(Shared.StoryNpc);
local StoryQuests = require(Shared.StoryQuests);
local TileConfig = require(Shared.TileConfig);
local TutorialFocus = require(Shared.TutorialFocus);
local TileIndex = require(Shared.TileIndex);
local TileMath = require(Shared.TileMath);
local TutorialConfig = require(Shared.TutorialConfig);
local WorldNames = require(Shared.WorldNames);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local u1 = ReplicatedStorage:WaitForChild("Events"):WaitForChild(TutorialConfig.REMOTE);
local FONT = InventoryChrome.FONT;
local FONT_BODY = InventoryChrome.FONT_BODY;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(255, 216, 136);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 233, 172);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret3 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret4 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret5 = Color3.fromRGB(10, 44, 60);
local LESSONS = TutorialConfig.LESSONS;
local HOME_STAGE = TutorialConfig.HOME_STAGE;
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;

local function reducedMotion() -- Line: 63
    -- upvalues: GuiService (copy)
    return GuiService.ReducedMotionEnabled == true;
end;

local u2 = nil;

local function stageNow() -- Line: 69
    -- upvalues: u2 (ref)
    return (not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage;
end;

local function cellToWorld(p3: number, p4: number) -- Line: 73
    -- upvalues: TileConfig (copy), TutorialConfig (copy), u2 (ref), TileMath (copy)
    local World = TileConfig.World;
    local v5 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).grid or TutorialConfig.GRID;

    return TileMath.GridToWorld(World.MinX + p3, World.MinY + (#v5 - 1 - p4));
end;

local function make(p6: string, p7: table, p8: userdata?) -- Line: 79
    local Instance_new_ret = Instance.new(p6);

    for i, v in pairs(p7) do
        Instance_new_ret[i] = v;
    end;

    if p8 then
        Instance_new_ret.Parent = p8;
    end;

    return Instance_new_ret;
end;

local function corner(p9: userdata, p10: number) -- Line: 86
    local v11 = {
        CornerRadius = UDim.new(0, p10)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v11) do
        UICorner[i] = v;
    end;

    if p9 then
        UICorner.Parent = p9;
    end;
end;

local function openPrompt(p12: string, p13: number, p14: number, p15: number, p16: number) -- Line: 94
    -- upvalues: PlayerGui (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy), DialogMotion (copy)
    local v17 = PlayerGui;
    local ScreenGui = Instance.new("ScreenGui");

    for i, v in pairs({
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        Name = p12,
        DisplayOrder = p13
    }) do
        ScreenGui[i] = v;
    end;

    if v17 then
        ScreenGui.Parent = v17;
    end;

    local v18 = {
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_fromRGB_ret5,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v18) do
        Frame[i] = v;
    end;

    if ScreenGui then
        Frame.Parent = ScreenGui;
    end;

    local v19 = {
        BackgroundColor3 = Color3_fromRGB_ret3,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, p16),
        Size = UDim2.new(0.92, 0, 0, p15)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v19) do
        Frame2[i] = v;
    end;

    if ScreenGui then
        Frame2.Parent = ScreenGui;
    end;

    local v20 = {
        MaxSize = Vector2.new(p14, p15)
    };
    local UISizeConstraint = Instance.new("UISizeConstraint");

    for i, v in pairs(v20) do
        UISizeConstraint[i] = v;
    end;

    if Frame2 then
        UISizeConstraint.Parent = Frame2;
    end;

    local v21 = {
        CornerRadius = UDim.new(0, 14)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v21) do
        UICorner[i] = v;
    end;

    if Frame2 then
        UICorner.Parent = Frame2;
    end;

    DialogMotion.Open(Frame2, {
        shadeAlpha = 0.45,
        shade = Frame
    });

    return {
        screen = ScreenGui,
        shade = Frame,
        panel = Frame2
    };
end;

local function closePrompt(u22: table) -- Line: 105
    -- upvalues: DialogMotion (copy)
    u22.panel.Interactable = false;
    DialogMotion.Close(u22.panel, {
        shade = u22.shade
    }, function() -- Line: 107
        -- upvalues: u22 (copy)
        u22.screen:Destroy();
    end);
end;

local u23 = false;
local u24 = 0;
local u25 = 0;
local u26 = nil;
local u27 = nil;
local u28 = 0;
local u29 = {};
local u30 = false;
local u31 = nil;
local u32 = 0;
local u33 = false;
local u34 = {
    ShortcutsHandle = true,
    HudHideButton = true,
    StoryTracker = true,
    GameConsole = true,
    RiftTeamCard = true,
    DinerRecipesCard = true
};
local u35 = {};

local function hudGuis() -- Line: 138
    -- upvalues: PlayerGui (copy)
    local v36 = {};

    for _, child in ipairs(PlayerGui:GetChildren()) do
        if child.Name == "FireflyTopia_HUD" and child:IsA("ScreenGui") then
            table.insert(v36, child);
        end;
    end;

    return v36;
end;

local function hide(p37: userdata) -- Line: 146
    -- upvalues: u35 (ref)
    if p37.Visible then
        u35[p37] = true;
        p37.Visible = false;
    end;
end;

local function applyMask() -- Line: 153
    -- upvalues: u30 (ref), u35 (ref), hudGuis (copy), u34 (copy), u29 (ref), LocalPlayer (copy)
    if not u30 then
        return;
    end;

    local u38 = {};

    local function shut(p39: userdata) -- Line: 156
        -- upvalues: u35 (ref), u38 (copy)
        if p39.Visible then
            u35[p39] = true;
            p39.Visible = false;
        end;

        u38[p39] = true;
    end;

    for _, v in ipairs((hudGuis())) do
        if v:GetAttribute("TutorialOverrideHud") ~= true then
            v:SetAttribute("TutorialOverrideHud", true);
        end;

        local v40 = v;

        for _, child in ipairs(v:GetChildren()) do
            if child:IsA("GuiObject") then
                local Name = child.Name;

                if u34[Name] then
                    if child.Visible then
                        u35[child] = true;
                        child.Visible = false;
                    end;

                    u38[child] = true;
                elseif Name == "InventoryDock" then
                    if u29.hotbar then
                        if not u29.backpack then
                            local InventoryHandle = child:FindFirstChild("InventoryHandle", true);

                            if InventoryHandle and InventoryHandle:IsA("GuiObject") then
                                if InventoryHandle.Visible then
                                    u35[InventoryHandle] = true;
                                    InventoryHandle.Visible = false;
                                end;

                                u38[InventoryHandle] = true;
                            end;
                        end;
                    else
                        if child.Visible then
                            u35[child] = true;
                            child.Visible = false;
                        end;

                        u38[child] = true;
                    end;
                elseif Name == "Shortcuts" then
                    if u29.lantern then
                        if v40:GetAttribute("StoreOpen") ~= true and (typeof(v40:GetAttribute("HudProfileBottom")) == "number" and not child.Visible) then
                            child.Visible = true;
                        end;

                        for _, child2 in ipairs(child:GetChildren()) do
                            if child2:IsA("GuiObject") then
                                if child2.Name == "Lantern" then
                                    if not child2.Visible then
                                        child2.Visible = true;
                                    end;
                                else
                                    if child2.Visible then
                                        u35[child2] = true;
                                        child2.Visible = false;
                                    end;

                                    u38[child2] = true;
                                end;
                            end;
                        end;
                    else
                        if child.Visible then
                            u35[child] = true;
                            child.Visible = false;
                        end;

                        u38[child] = true;
                    end;
                elseif Name == "ProfileCard" then
                    if u29.shop then
                        if v40:GetAttribute("StoreOpen") ~= true and not child.Visible then
                            child.Visible = true;
                        end;
                    else
                        if child.Visible then
                            u35[child] = true;
                            child.Visible = false;
                        end;

                        u38[child] = true;
                    end;
                elseif Name == "HudActions" then
                    if u29.shop or u29.banner then
                        if not child.Visible then
                            child.Visible = true;
                        end;

                        for _, child2 in ipairs(child:GetChildren()) do
                            if child2:IsA("GuiObject") then
                                if child2.Name == "ShopButton" and u29.shop then
                                    if not child2.Visible then
                                        child2.Visible = true;
                                    end;
                                elseif child2.Name == "BannerButton" and (u29.banner and LocalPlayer:GetAttribute("BannerAccess") == true) then
                                    if not child2.Visible then
                                        child2.Visible = true;
                                    end;
                                else
                                    if child2.Visible then
                                        u35[child2] = true;
                                        child2.Visible = false;
                                    end;

                                    u38[child2] = true;
                                end;
                            end;
                        end;
                    else
                        if child.Visible then
                            u35[child] = true;
                            child.Visible = false;
                        end;

                        u38[child] = true;
                    end;
                end;
            end;
        end;
    end;

    for i in pairs(u35) do
        if not u38[i] then
            u35[i] = nil;

            if i.Parent then
                i.Visible = true;
            end;
        end;
    end;
end;

local function unmask() -- Line: 229
    -- upvalues: u30 (ref), u35 (ref), hudGuis (copy)
    u30 = false;

    for i in pairs(u35) do
        if i.Parent then
            i.Visible = true;
        end;
    end;

    u35 = {};

    for _, v in ipairs((hudGuis())) do
        if v:GetAttribute("TutorialOverrideHud") ~= nil then
            v:SetAttribute("TutorialOverrideHud", nil);
        end;
    end;
end;

local u41 = {
    lantern = { "Shortcuts", "Lantern" },
    shop = { "HudActions", "ShopButton" },
    banner = { "HudActions", "BannerButton" }
};

local function hudTarget(p42: string) -- Line: 245
    -- upvalues: u41 (copy), hudGuis (copy)
    local v43 = u41[p42];

    if not v43 then
        return nil, nil;
    end;

    for _, v in ipairs((hudGuis())) do
        if v.Enabled then
            local v44 = v:FindFirstChild(v43[1]);
            local v45 = v44 and (v44:IsA("GuiObject") and v44.Visible) and v44:FindFirstChild(v43[2]);

            if v45 and (v45:IsA("GuiObject") and (v45.Visible and v45.AbsoluteSize.X > 0)) then
                return v45, v;
            end;
        end;
    end;

    return nil, nil;
end;

local u46 = nil;

local function pieceCentre(p47: string) -- Line: 262
    -- upvalues: u41 (copy), hudTarget (copy), u46 (ref), hudGuis (copy), TutorialConfig (copy), GuiService (copy)
    if not u41[p47] then
        for _, v in ipairs((hudGuis())) do
            local InventoryDock = v:FindFirstChild("InventoryDock");
            local v48 = nil;

            if InventoryDock then
                if p47 == "hotbar" then
                    v48 = InventoryDock:FindFirstChild("Slots", true) or InventoryDock;
                elseif p47 == "backpack" then
                    v48 = InventoryDock:FindFirstChild("InventoryHandle", true);
                elseif p47 == "wrench" then
                    v48 = InventoryDock:FindFirstChild("Item_" .. TutorialConfig.ITEMS.WRENCH, true) or InventoryDock:FindFirstChild("Slots", true);
                end;
            end;

            if v48 and (v48:IsA("GuiObject") and v48.AbsoluteSize.X > 0) then
                local v49;

                if v.IgnoreGuiInset then
                    v49 = Vector2.zero;
                else
                    v49 = GuiService:GetGuiInset();
                end;

                return v48.AbsolutePosition + v48.AbsoluteSize / 2 + v49;
            end;
        end;

        return nil;
    end;

    local v50, v51 = hudTarget(p47);

    if not (v50 and v51) then
        return nil;
    end;

    local v52;

    if u46 then
        v52 = v51.AbsolutePosition - u46.AbsolutePosition;
    else
        v52 = Vector2.zero;
    end;

    return v50.AbsolutePosition + v50.AbsoluteSize / 2 + v52;
end;

local ScreenGui = Instance.new("ScreenGui");

for i, v in pairs({
    Name = "TutorialCoach",
    DisplayOrder = 32,
    IgnoreGuiInset = true,
    ResetOnSpawn = false,
    Enabled = false
}) do
    ScreenGui[i] = v;
end;

if PlayerGui then
    ScreenGui.Parent = PlayerGui;
end;

u46 = ScreenGui;
local v53 = {
    Name = "Card",
    BackgroundTransparency = 0.08,
    Active = false,
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = Color3_fromRGB_ret3,
    Size = UDim2.fromOffset(420, 88),
    Position = UDim2.new(0.5, 0, 0, 72)
};
local Frame = Instance.new("Frame");

for i, v in pairs(v53) do
    Frame[i] = v;
end;

if ScreenGui then
    Frame.Parent = ScreenGui;
end;

local v54 = {
    CornerRadius = UDim.new(0, 12)
};
local UICorner = Instance.new("UICorner");

for i, v in pairs(v54) do
    UICorner[i] = v;
end;

if Frame then
    UICorner.Parent = Frame;
end;

local v55 = {
    Thickness = 2,
    Transparency = 0.35,
    Color = Color3.fromRGB(150, 220, 245)
};
local UIStroke = Instance.new("UIStroke");

for i, v in pairs(v55) do
    UIStroke[i] = v;
end;

if Frame then
    UIStroke.Parent = Frame;
end;

local v56 = {
    BackgroundColor3 = Color3_fromRGB_ret4,
    Size = UDim2.fromOffset(68, 68),
    Position = UDim2.fromOffset(10, 10)
};
local Frame2 = Instance.new("Frame");

for i, v in pairs(v56) do
    Frame2[i] = v;
end;

if Frame then
    Frame2.Parent = Frame;
end;

local v57 = {
    CornerRadius = UDim.new(0, 8)
};
local UICorner2 = Instance.new("UICorner");

for i, v in pairs(v57) do
    UICorner2[i] = v;
end;

if Frame2 then
    UICorner2.Parent = Frame2;
end;

local u58 = StoryQuests.Npc("lavinia");

if u58 then
    pcall(function() -- Line: 308
        -- upvalues: StoryNpc (copy), Frame2 (copy), u58 (copy)
        StoryNpc.Portrait(Frame2, u58.outfit, 68, 1, u58.skin, false, u58.tint);
    end);
end;

local v59 = {
    BackgroundColor3 = Color3_fromRGB_ret4,
    Size = UDim2.new(1, -98, 0, 68),
    Position = UDim2.fromOffset(88, 10)
};
local Frame3 = Instance.new("Frame");

for i, v in pairs(v59) do
    Frame3[i] = v;
end;

if Frame then
    Frame3.Parent = Frame;
end;

local v60 = {
    CornerRadius = UDim.new(0, 8)
};
local UICorner3 = Instance.new("UICorner");

for i, v in pairs(v60) do
    UICorner3[i] = v;
end;

if Frame3 then
    UICorner3.Parent = Frame3;
end;

local Shadow = InventoryChrome.Shadow;
local v61 = {
    Name = "Who",
    BackgroundTransparency = 1,
    Text = "Lavinia",
    TextSize = 16,
    ZIndex = 2,
    FontFace = FONT,
    TextColor3 = Color3_fromRGB_ret,
    TextXAlignment = Enum.TextXAlignment.Left,
    Size = UDim2.new(1, -20, 0, 20),
    Position = UDim2.fromOffset(10, 4)
};
local TextLabel = Instance.new("TextLabel");

for i, v in pairs(v61) do
    TextLabel[i] = v;
end;

if Frame3 then
    TextLabel.Parent = Frame3;
end;

Shadow(TextLabel);
local v62 = {
    Name = "Line",
    BackgroundTransparency = 1,
    Text = "",
    TextStrokeTransparency = 1,
    TextSize = 17,
    TextWrapped = true,
    FontFace = FONT_BODY,
    TextColor3 = Color3_new_ret,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    Size = UDim2.new(1, -20, 1, -28),
    Position = UDim2.fromOffset(10, 24)
};
local TextLabel2 = Instance.new("TextLabel");

for i, v in pairs(v62) do
    TextLabel2[i] = v;
end;

if Frame3 then
    TextLabel2.Parent = Frame3;
end;

local v63 = {
    Name = "Action",
    Text = "",
    TextSize = 17,
    AutoButtonColor = true,
    Visible = false,
    BackgroundColor3 = InventoryChrome.ButtonColors.Primary,
    FontFace = FONT,
    TextColor3 = Color3_new_ret,
    AnchorPoint = Vector2.new(1, 1),
    Size = UDim2.fromOffset(190, 36),
    Position = UDim2.new(1, -10, 1, -10)
};
local TextButton = Instance.new("TextButton");

for i, v in pairs(v63) do
    TextButton[i] = v;
end;

if Frame then
    TextButton.Parent = Frame;
end;

local v64 = {
    CornerRadius = UDim.new(0, 8)
};
local UICorner4 = Instance.new("UICorner");

for i, v in pairs(v64) do
    UICorner4[i] = v;
end;

if TextButton then
    UICorner4.Parent = TextButton;
end;

local u65 = 0;
TextButton.Activated:Connect(function() -- Line: 327
    -- upvalues: u2 (ref), TutorialConfig (copy), u65 (ref), GameAudio (copy), u1 (copy)
    local v66 = u2 and TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[u2.step];

    if v66 then
        v66 = v66.action;
    end;

    if not v66 or os.clock() - u65 < 0.6 then
        return;
    end;

    u65 = os.clock();
    GameAudio.Play("DialogConfirm");
    u1:FireServer(v66.send);
end);
local v67 = {
    Name = "Ring",
    BackgroundTransparency = 1,
    Visible = false,
    AnchorPoint = Vector2.new(0.5, 0.5)
};
local Frame4 = Instance.new("Frame");

for i, v in pairs(v67) do
    Frame4[i] = v;
end;

if ScreenGui then
    Frame4.Parent = ScreenGui;
end;

local v68 = {
    CornerRadius = UDim.new(0, 8)
};
local UICorner5 = Instance.new("UICorner");

for i, v in pairs(v68) do
    UICorner5[i] = v;
end;

if Frame4 then
    UICorner5.Parent = Frame4;
end;

local UIStroke2 = Instance.new("UIStroke");

for i, v in pairs({
    Thickness = 3,
    Color = ACCENT
}) do
    UIStroke2[i] = v;
end;

if Frame4 then
    UIStroke2.Parent = Frame4;
end;

local v69 = {
    Name = "Hand",
    BackgroundTransparency = 1,
    Rotation = 180,
    Visible = false,
    Image = AssetImages.Get("diner_hand.png"),
    ScaleType = Enum.ScaleType.Fit,
    ResampleMode = Enum.ResamplerMode.Pixelated,
    Size = UDim2.fromOffset(48, 60),
    AnchorPoint = Vector2.new(0.5, 1)
};
local ImageLabel = Instance.new("ImageLabel");

for i, v in pairs(v69) do
    ImageLabel[i] = v;
end;

if ScreenGui then
    ImageLabel.Parent = ScreenGui;
end;

local v70 = {
    Name = "TutorialRing",
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 60,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5)
};
local Frame5 = Instance.new("Frame");

for i, v in pairs(v70) do
    Frame5[i] = v;
end;

local v71 = {
    CornerRadius = UDim.new(0, 10)
};
local UICorner6 = Instance.new("UICorner");

for i, v in pairs(v71) do
    UICorner6[i] = v;
end;

if Frame5 then
    UICorner6.Parent = Frame5;
end;

local UIStroke3 = Instance.new("UIStroke");

for i, v in pairs({
    Thickness = 3,
    Color = ACCENT
}) do
    UIStroke3[i] = v;
end;

if Frame5 then
    UIStroke3.Parent = Frame5;
end;

local v72 = {
    Name = "TutorialHand",
    BackgroundTransparency = 1,
    Rotation = 180,
    Visible = false,
    ZIndex = 61,
    Image = AssetImages.Get("diner_hand.png"),
    ScaleType = Enum.ScaleType.Fit,
    ResampleMode = Enum.ResamplerMode.Pixelated,
    Size = UDim2.fromOffset(48, 60),
    AnchorPoint = Vector2.new(0.5, 1)
};
local ImageLabel2 = Instance.new("ImageLabel");

for i, v in pairs(v72) do
    ImageLabel2[i] = v;
end;

local v73 = {
    Name = "Caption",
    BackgroundTransparency = 0.1,
    TextStrokeTransparency = 1,
    TextSize = 18,
    Visible = false,
    Text = "",
    BackgroundColor3 = Color3_fromRGB_ret4,
    FontFace = FONT,
    TextColor3 = Color3_new_ret,
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 36),
    AnchorPoint = Vector2.new(0.5, 1)
};
local TextLabel3 = Instance.new("TextLabel");

for i, v in pairs(v73) do
    TextLabel3[i] = v;
end;

if ScreenGui then
    TextLabel3.Parent = ScreenGui;
end;

local v74 = {
    CornerRadius = UDim.new(0, 8)
};
local UICorner7 = Instance.new("UICorner");

for i, v in pairs(v74) do
    UICorner7[i] = v;
end;

if TextLabel3 then
    UICorner7.Parent = TextLabel3;
end;

local v75 = {
    PaddingLeft = UDim.new(0, 14),
    PaddingRight = UDim.new(0, 14)
};
local UIPadding = Instance.new("UIPadding");

for i, v in pairs(v75) do
    UIPadding[i] = v;
end;

if TextLabel3 then
    UIPadding.Parent = TextLabel3;
end;

local u76 = 0;
local u77 = nil;

local function lessonOf(p78: number) -- Line: 360
    -- upvalues: TutorialConfig (copy), u2 (ref)
    return TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[p78];
end;

local function ringCell() -- Line: 365
    -- upvalues: u2 (ref), u27 (ref), TutorialConfig (copy)
    if not u2 or u27 then
        return nil, nil;
    end;

    if u2.final then
        if not u2.titled then
            return nil, nil;
        end;

        local v79, v80 = TutorialConfig.Find("E", 1);

        return v79, v80;
    end;

    local step = u2.step;
    local v81 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[step];

    if v81 then
        v81 = v81.target;
    end;

    if v81 and v81.at then
        return v81.at[1], v81.at[2];
    end;

    return nil, nil;
end;

local function ringHud() -- Line: 379
    -- upvalues: u2 (ref), u27 (ref), TutorialConfig (copy)
    if not u2 or (u2.final or u27) then
        return nil;
    end;

    local step = u2.step;
    local v82 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[step];

    if v82 then
        v82 = v82.target;
    end;

    if v82 and v82.kind == "hud" then
        return v82.hud;
    end;

    return nil;
end;

local function coachLine() -- Line: 386
    -- upvalues: u27 (ref), u32 (ref), u31 (ref), u2 (ref), PlayerGui (copy), TutorialConfig (copy)
    if u27 then
        return "";
    end;

    if os.clock() < u32 and u31 then
        return u31;
    end;

    if not u2 then
        return "";
    end;

    if u2.key == "lantern" then
        local Lantern = PlayerGui:FindFirstChild("Lantern");

        if Lantern and (Lantern:IsA("ScreenGui") and Lantern.Enabled) then
            return "Have a look around, then close the Lantern.";
        end;
    end;

    if typeof(u2.hint) == "string" and u2.hint ~= "" then
        return u2.hint;
    end;

    if u2.final then
        return u2.titled and "Walk through your Door." or "";
    end;

    local step = u2.step;
    local v83 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[step];

    return v83 and v83.coach or "";
end;

local WRENCH = TutorialConfig.ITEMS.WRENCH;

local function hotbarSlot(p84: number) -- Line: 410
    -- upvalues: hudGuis (copy)
    for _, v in ipairs((hudGuis())) do
        local InventoryDock = v:FindFirstChild("InventoryDock");

        if InventoryDock then
            InventoryDock = InventoryDock:FindFirstChild("Item_" .. p84, true);
        end;

        if InventoryDock and (InventoryDock:IsA("GuiObject") and (InventoryDock.Visible and InventoryDock.AbsoluteSize.X > 0)) then
            return InventoryDock;
        end;
    end;

    return nil;
end;

local function pickGuide(p85: number, p86: string) -- Line: 420
    -- upvalues: hotbarSlot (copy), hudGuis (copy)
    local v87 = hotbarSlot(p85);

    if v87 then
        return {
            line = "Pick the " .. p86 .. " from your hotbar.",
            gui = v87
        };
    end;

    local v88 = nil;

    for _, v in ipairs((hudGuis())) do
        local InventoryHandle = v:FindFirstChild("InventoryHandle", true);

        if InventoryHandle and (InventoryHandle:IsA("GuiObject") and InventoryHandle.Visible) then
            v88 = InventoryHandle;
        end;
    end;

    return {
        line = "Open your backpack and pick the " .. p86 .. ".",
        gui = v88
    };
end;

local function cookGuide() -- Line: 431
    -- upvalues: u2 (ref), OvenView (copy), PlayerGui (copy), pickGuide (copy), WRENCH (copy)
    local v89;

    if u2 == nil then
        v89 = false;
    else
        v89 = not u2.final and u2.key == "cook";
    end;

    OvenView.Prefer(v89 and 1474 or nil);

    if not v89 then
        return nil;
    end;

    if typeof(u2.hint) == "string" and string.find(u2.hint, "back where it was", 1, true) then
        return nil;
    end;

    local v90 = OvenView.Coach(1474);
    local Attribute = PlayerGui:GetAttribute("SelectedItem");
    local v91 = false;
    local v92 = false;

    for _, v in ipairs(v90.ovens) do
        v91 = v.cooking and true or v91;

        if v.ready then
            v92 = true;
        end;
    end;

    if v90.picker then
        return {
            line = "Pick Low. It\'s the slowest heat, so you have the most time to add things.",
            gui = v90.heats[1]
        };
    end;

    if v90.panel then
        return (v91 or v92) and {
            line = "It\'s cooking! Close this panel with the X so you can see the card over the oven.",
            gui = v90.close
        } or (v90.cookThis and {
            line = "This is the Cookbook. Press Cook this on Eggs Benedict, at the top.",
            gui = v90.cookThis
        } or {
            line = "You\'re missing something for Eggs Benedict. Close this with the X and I\'ll find you more.",
            gui = v90.close
        });
    end;

    if not v92 then
        return v91 and (v90.add and {
            line = "Something is due! Press Add on the card to put it in.",
            gui = v90.add
        } or (v90.card and {
            line = "It\'s cooking! Watch the card over the oven. When something is due, an Add button lights up.",
            still = true,
            gui = v90.card
        } or {
            line = "It\'s cooking! Walk back to Pip\'s oven to see its card.",
            tile = true
        })) or (Attribute == WRENCH and {
            line = "Now tap Pip\'s oven with the Wrench.",
            tile = true
        } or pickGuide(WRENCH, "Wrench"));
    end;

    if Attribute == 18 then
        return {
            line = "Now punch Pip\'s oven to serve it!",
            tile = true
        };
    end;

    local v93 = pickGuide(18, "Fist");
    v93.line = "It\'s ready! " .. v93.line;

    return v93;
end;

local function fishingCoachShowing() -- Line: 477
    -- upvalues: PlayerGui (copy)
    local Fishing = PlayerGui:FindFirstChild("Fishing");
    local v94;

    if Fishing then
        v94 = Fishing:FindFirstChild("Coach");
    else
        v94 = Fishing;
    end;

    local v95;

    if Fishing == nil then
        v95 = false;
    else
        v95 = Fishing:IsA("ScreenGui") and Fishing.Enabled;

        if v95 then
            if v94 == nil then
                v95 = false;
            else
                v95 = v94:IsA("GuiObject") and v94.Visible;
            end;
        end;
    end;

    return v95;
end;

local function firefly(p96: userdata, p97: number) -- Line: 486
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v98 = {
        BackgroundTransparency = 0.85,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_fromRGB_ret,
        Size = UDim2.fromOffset(p97 * 3, p97 * 3),
        AnchorPoint = Vector2.new(0.5, 0.5)
    };
    local Frame6 = Instance.new("Frame");

    for i, v in pairs(v98) do
        Frame6[i] = v;
    end;

    if p96 then
        Frame6.Parent = p96;
    end;

    local v99 = {
        CornerRadius = UDim.new(0, p97 * 2)
    };
    local UICorner8 = Instance.new("UICorner");

    for i, v in pairs(v99) do
        UICorner8[i] = v;
    end;

    if Frame6 then
        UICorner8.Parent = Frame6;
    end;

    local v100 = {
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_fromRGB_ret2,
        Size = UDim2.fromOffset(p97, p97),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    };
    local Frame7 = Instance.new("Frame");

    for i, v in pairs(v100) do
        Frame7[i] = v;
    end;

    if Frame6 then
        Frame7.Parent = Frame6;
    end;

    local v101 = {
        CornerRadius = UDim.new(0, p97)
    };
    local UICorner9 = Instance.new("UICorner");

    for i, v in pairs(v101) do
        UICorner9[i] = v;
    end;

    if Frame7 then
        UICorner9.Parent = Frame7;
    end;

    return Frame6;
end;

local u102 = nil;

local function laviniaScreen() -- Line: 498
    -- upvalues: u102 (ref), TILE_SIZE_X (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u102 and workspace_CurrentCamera then
        local v103, v104 = workspace_CurrentCamera:WorldToViewportPoint(u102.position + Vector3.new(0, TILE_SIZE_X * 0.3, 0));

        if v104 then
            return Vector2.new(v103.X, v103.Y);
        end;
    end;

    local v105;

    if workspace_CurrentCamera then
        v105 = workspace_CurrentCamera.ViewportSize;
    else
        v105 = Vector2.new(800, 600);
    end;

    return Vector2.new(v105.X * 0.5, v105.Y * 0.4);
end;

local function flyTo(u106: string, u107: string?) -- Line: 509
    -- upvalues: pieceCentre (copy), GuiService (copy), laviniaScreen (copy), firefly (copy), ScreenGui (copy), RunService (copy), TweenService (copy), GameAudio (copy), TextLabel3 (copy), u77 (ref), u76 (ref)
    task.spawn(function() -- Line: 510
        -- upvalues: pieceCentre (ref), u106 (copy), GuiService (ref), laviniaScreen (ref), firefly (ref), ScreenGui (ref), RunService (ref), TweenService (ref), GameAudio (ref), u107 (copy), TextLabel3 (ref), u77 (ref), u76 (ref)
        local v108 = nil;

        for i = 1, 20 do
            v108 = pieceCentre(u106);

            if v108 then
                break;
            end;

            task.wait(0.1);
            local _ = i;
        end;

        if not v108 then
            return;
        end;

        if GuiService.ReducedMotionEnabled ~= true then
            local v109 = laviniaScreen();
            local v110 = firefly(ScreenGui, 8);
            local os_clock_ret = os.clock();

            while os.clock() - os_clock_ret < 0.9 do
                local v111 = (os.clock() - os_clock_ret) / 0.9;
                local v112 = math.sin(v111 * 3.141592653589793) * 120;
                local v113 = v109:Lerp(v108, 1 - (1 - v111) ^ 3) - Vector2.new(0, v112);
                v110.Position = UDim2.fromOffset(v113.X, v113.Y);
                RunService.RenderStepped:Wait();
            end;

            v110:Destroy();
            local u114 = firefly(ScreenGui, 14);
            u114.Position = UDim2.fromOffset(v108.X, v108.Y);
            TweenService:Create(u114, TweenInfo.new(0.5), {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(90, 90)
            }):Play();
            task.delay(0.5, function() -- Line: 535
                -- upvalues: u114 (copy)
                u114:Destroy();
            end);
        end;

        pcall(function() -- Line: 537
            -- upvalues: GameAudio (ref)
            GameAudio.Play("TitleFirstLight");
        end);

        if u107 then
            TextLabel3.Text = u107;
            u77 = v108;
            u76 = os.clock() + 3;
        end;
    end);
end;

local u115 = nil;
local u116 = nil;
local u117 = nil;
local u118 = {};

local function despawnLavinia() -- Line: 553
    -- upvalues: u102 (ref), u117 (ref), u118 (ref), u115 (ref)
    if u102 then
        u102:Destroy();
        u102 = nil;
    end;

    if u117 then
        u117:Destroy();
        u117 = nil;
    end;

    for _, v in ipairs(u118) do
        pcall(function() -- Line: 563
            -- upvalues: v (copy)
            v.figure:Destroy();
        end);
        v.label:Destroy();
    end;

    u118 = {};

    if u115 then
        u115:Destroy();
        u115 = nil;
    end;
end;

local function spotPosition() -- Line: 573
    -- upvalues: u27 (ref), u2 (ref), TutorialConfig (copy), LocalPlayer (copy), TILE_SIZE_X (copy), cellToWorld (copy)
    if u27 then
        return u27.goal;
    end;

    local v119 = u2;

    if v119 then
        local step = u2.step;
        v119 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[step];
    end;

    local v120;

    if v119 then
        v120 = v119.spot;
    else
        v120 = ((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage) == 1 and "follow" or "4";
    end;

    if v120 ~= "follow" then
        local v121, v122 = TutorialConfig.Find(v120, (not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage);

        if v121 and v122 then
            return cellToWorld(v121, v122);
        end;

        return nil;
    end;

    local Character = LocalPlayer.Character;
    local v123;

    if Character then
        v123 = Character.PrimaryPart;
    else
        v123 = Character;
    end;

    if not (Character and v123) then
        return nil;
    end;

    local v124 = Character:GetAttribute("TopianFacing") == -1 and 1 or -1;

    return Vector3.new(v123.Position.X + v124 * TILE_SIZE_X * 1.5, v123.Position.Y, v123.Position.Z);
end;

local function nameLabel(p125: userdata, p126: string, p127) -- Line: 589
    -- upvalues: TILE_SIZE_X (copy), PlayerGui (copy), FONT (copy)
    local v128 = {
        Name = "TutorialNpcLabel",
        AlwaysOnTop = false,
        LightInfluence = 0,
        ResetOnSpawn = false,
        Size = UDim2.fromOffset(140, 26),
        StudsOffsetWorldSpace = Vector3.new(0, TILE_SIZE_X * 0.95, 0.3),
        Adornee = p125
    };
    local v129 = PlayerGui;
    local BillboardGui = Instance.new("BillboardGui");

    for i, v in pairs(v128) do
        BillboardGui[i] = v;
    end;

    if v129 then
        BillboardGui.Parent = v129;
    end;

    local v130 = {
        BackgroundTransparency = 1,
        TextSize = 16,
        TextStrokeTransparency = 0.78,
        FontFace = FONT,
        Text = p126,
        TextColor3 = p127,
        TextStrokeColor3 = Color3.fromRGB(4, 12, 20),
        Size = UDim2.fromScale(1, 1)
    };
    local TextLabel4 = Instance.new("TextLabel");

    for i, v in pairs(v130) do
        TextLabel4[i] = v;
    end;

    if BillboardGui then
        TextLabel4.Parent = BillboardGui;
    end;

    return BillboardGui;
end;

local function spawnExtras(p131: userdata) -- Line: 599
    -- upvalues: TutorialConfig (copy), u2 (ref), StoryQuests (copy), StoryNpc (copy), TileConfig (copy), TileMath (copy), u118 (ref), nameLabel (copy), Color3_fromRGB_ret (copy)
    for _, v in ipairs(TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).npcs or {}) do
        local v132 = StoryQuests.Npc(v.key);
        local v133, v134 = TutorialConfig.Find(v.spot, (not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage);

        if v132 and (v133 and v134) then
            local Spawn = StoryNpc.Spawn;
            local outfit = v132.outfit;
            local World = TileConfig.World;
            local v135 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).grid or TutorialConfig.GRID;
            local v136 = TileMath.GridToWorld(World.MinX + v133, World.MinY + (#v135 - 1 - v134));
            local success, result = pcall(Spawn, p131, outfit, v136, v.facing, v132.skin, v132.tint);

            if success and result then
                local v137 = {
                    figure = result,
                    facing = v.facing,
                    label = nameLabel(result.anchor, v132.name, v132.color or Color3_fromRGB_ret)
                };
                table.insert(u118, v137);
            end;
        end;
    end;
end;

local function spawnLavinia() -- Line: 612
    -- upvalues: u102 (ref), u58 (copy), TutorialConfig (copy), u2 (ref), TileConfig (copy), TileMath (copy), spotPosition (copy), u115 (ref), StoryQuests (copy), StoryNpc (copy), u117 (ref), nameLabel (copy), Color3_fromRGB_ret (copy), spawnExtras (copy)
    if u102 or not u58 then
        return;
    end;

    local grid = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).grid;

    if grid then
        local v138, v139 = TutorialConfig.Find("1", (not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage);
        local World = TileConfig.World;
        local v140 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).grid or TutorialConfig.GRID;
        grid = TileMath.GridToWorld(World.MinX + v138, World.MinY + (#v140 - 1 - v139));
    end;

    local v141 = spotPosition() or (grid or Vector3.new(0, 0, 0));
    local Folder = Instance.new("Folder");
    Folder.Name = "TutorialNpc";
    Folder.Parent = workspace;
    u115 = Folder;
    local outfit = u58.outfit;
    local LAVINIA_LANTERN = StoryQuests.LAVINIA_LANTERN;

    if LAVINIA_LANTERN then
        outfit = table.clone(outfit);
        outfit.Hand = LAVINIA_LANTERN;
    end;

    u102 = StoryNpc.Spawn(Folder, outfit, v141, -1, u58.skin, u58.tint);
    u117 = nameLabel(u102.anchor, "Lavinia", Color3_fromRGB_ret);
    spawnExtras(Folder);
end;

local function playLines(u142: number, u143: table) -- Line: 632
    -- upvalues: u28 (ref), u102 (ref), u116 (ref), TILE_SIZE_X (copy), u33 (ref), StoryDialogue (copy), PlayerGui (copy), u23 (ref), u2 (ref), u1 (copy)
    if u142 <= u28 then
        return;
    end;

    u28 = u142;
    task.spawn(function() -- Line: 635
        -- upvalues: u102 (ref), u116 (ref), TILE_SIZE_X (ref), u33 (ref), StoryDialogue (ref), PlayerGui (ref), u23 (ref), u2 (ref), u142 (copy), u143 (copy), u1 (ref)
        local v144 = os.clock() + 1.6;

        while os.clock() < v144 and not (u102 and (u116 and (u102.position - u116).Magnitude < TILE_SIZE_X * 0.5)) do
            task.wait(0.1);
        end;

        while u33 or (StoryDialogue.Playing() or PlayerGui:GetAttribute("DialogOpen") == true) do
            task.wait(0.2);
        end;

        if not (u23 and (u2 and u2.step == u142)) then
            return;
        end;

        StoryDialogue.Play({
            npc = "lavinia",
            lines = u143
        }, function() -- Line: 643
            -- upvalues: u1 (ref), u142 (ref)
            u1:FireServer("Heard", u142);
        end);
    end);
end;

local function titleDrop(p145: string) -- Line: 651
    -- upvalues: u33 (ref), PlayerGui (copy), Color3_fromRGB_ret5 (copy), AssetImages (copy), FONT (copy), Color3_new_ret (copy), UserInputService (copy), GameAudio (copy), GuiService (copy), laviniaScreen (copy), firefly (copy), RunService (copy), u1 (copy)
    if u33 then
        return;
    end;

    u33 = true;
    local v146 = PlayerGui;
    local ScreenGui2 = Instance.new("ScreenGui");

    for i, v in pairs({
        Name = "TutorialTitle",
        DisplayOrder = 60,
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    }) do
        ScreenGui2[i] = v;
    end;

    if v146 then
        ScreenGui2.Parent = v146;
    end;

    local v147 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_fromRGB_ret5,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame6 = Instance.new("Frame");

    for i, v in pairs(v147) do
        Frame6[i] = v;
    end;

    if ScreenGui2 then
        Frame6.Parent = ScreenGui2;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v148;

    if workspace_CurrentCamera then
        v148 = workspace_CurrentCamera.ViewportSize;
    else
        v148 = Vector2.new(1280, 720);
    end;

    local v149;

    if v148.X < 700 then
        v149 = v148.X * 0.86;
    else
        v149 = v148.X * 0.62;
    end;

    local math_min_ret = math.min(v149, 760);
    local v150 = math_min_ret / 3;
    local Vector2_new_ret = Vector2.new(v148.X / 2, v148.Y * 0.36);
    local v151 = {
        BackgroundTransparency = 1,
        ImageTransparency = 1,
        Image = AssetImages.Get("fireflytopialogo-transparent.png"),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(math_min_ret, v150),
        Position = UDim2.fromOffset(Vector2_new_ret.X, Vector2_new_ret.Y)
    };
    local ImageLabel3 = Instance.new("ImageLabel");

    for i, v in pairs(v151) do
        ImageLabel3[i] = v;
    end;

    if ScreenGui2 then
        ImageLabel3.Parent = ScreenGui2;
    end;

    local UIScale = Instance.new("UIScale");

    for i, v in pairs({
        Scale = 0.82
    }) do
        UIScale[i] = v;
    end;

    if ImageLabel3 then
        UIScale.Parent = ImageLabel3;
    end;

    local v152 = {
        BackgroundTransparency = 1,
        TextTransparency = 1,
        TextStrokeTransparency = 1,
        FontFace = FONT,
        Text = "Welcome, " .. p145,
        TextColor3 = Color3_new_ret,
        TextSize = math.clamp(v148.Y * 0.05, 22, 36),
        TextStrokeColor3 = Color3_fromRGB_ret5,
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromOffset(math_min_ret, 44),
        Position = UDim2.fromOffset(Vector2_new_ret.X, Vector2_new_ret.Y + v150 / 2 + 18)
    };
    local TextLabel4 = Instance.new("TextLabel");

    for i, v in pairs(v152) do
        TextLabel4[i] = v;
    end;

    if ScreenGui2 then
        TextLabel4.Parent = ScreenGui2;
    end;

    local u153 = false;
    local v155 = UserInputService.InputBegan:Connect(function(p154) -- Line: 670
        -- upvalues: u153 (ref)
        local UserInputType = p154.UserInputType;

        if UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.Touch or (p154.KeyCode == Enum.KeyCode.Space or (p154.KeyCode == Enum.KeyCode.Return or p154.KeyCode == Enum.KeyCode.ButtonA))) then
            u153 = true;
        end;
    end);
    pcall(function() -- Line: 677
        -- upvalues: GameAudio (ref)
        GameAudio.Play("TitleFirstLight");
    end);
    local v156 = {};
    local Random_new_ret = Random.new();

    if GuiService.ReducedMotionEnabled ~= true then
        local v157 = laviniaScreen();

        for i = 1, 22 do
            local v158 = {
                frame = firefly(ScreenGui2, Random_new_ret:NextInteger(3, 5)),
                from = v157 + Vector2.new(Random_new_ret:NextNumber(-12, 12), Random_new_ret:NextNumber(-12, 12)),
                angle = Random_new_ret:NextNumber(0, 6.283185307179586),
                radius = Vector2.new(math_min_ret * Random_new_ret:NextNumber(0.52, 0.62), v150 * Random_new_ret:NextNumber(0.7, 1.05)),
                speed = Random_new_ret:NextNumber(0.25, 0.5) * (Random_new_ret:NextNumber() < 0.5 and -1 or 1)
            };
            table.insert(v156, v158);
            local _ = i;
        end;
    end;

    local os_clock_ret = os.clock();

    local function span(p159: number, p160: number, p161: number) -- Line: 691
        return math.clamp((p159 - p160) / p161, 0, 1);
    end;

    local function backOut(p162: number) -- Line: 692
        return (p162 - 1) ^ 3 * 2.70158 + 1 + (p162 - 1) ^ 2 * 1.70158;
    end;

    while true do
        local v163 = os.clock() - os_clock_ret;

        if u153 and v163 < 3.2 then
            os_clock_ret = os_clock_ret - (3.2 - v163);
            v163 = 3.2;
        end;

        local math_clamp_ret = math.clamp((v163 - 3.2) / 0.5, 0, 1);
        Frame6.BackgroundTransparency = 1 - math.clamp((v163 - 0) / 0.5, 0, 1) * 0.3 * (1 - math_clamp_ret);

        if GuiService.ReducedMotionEnabled == true then
            ImageLabel3.ImageTransparency = 1 - math.clamp((v163 - 0.2) / 0.6, 0, 1) * (1 - math_clamp_ret);
            UIScale.Scale = 1;
        else
            local math_clamp_ret2 = math.clamp((v163 - 0.8) / 0.7, 0, 1);
            UIScale.Scale = ((math_clamp_ret2 - 1) ^ 3 * 2.70158 + 1 + (math_clamp_ret2 - 1) ^ 2 * 1.70158) * 0.18 + 0.82;
            ImageLabel3.ImageTransparency = 1 - math_clamp_ret2 * (1 - math_clamp_ret);
            local v164 = 1 - (1 - math.clamp((v163 - 0) / 0.9, 0, 1)) ^ 3;

            for _, v in ipairs(v156) do
                local v165 = v.angle + v.speed * v163;
                local v166 = Vector2_new_ret + Vector2.new(math.cos(v165) * v.radius.X, math.sin(v165) * v.radius.Y);
                local v167 = v.from:Lerp(v166, v164);
                v.frame.Position = UDim2.fromOffset(v167.X, v167.Y);
                v.frame.BackgroundTransparency = math_clamp_ret * 0.15 + 0.85;
            end;
        end;

        local v168 = math.clamp((v163 - 1.3) / 0.5, 0, 1) * (1 - math_clamp_ret);
        TextLabel4.TextTransparency = 1 - v168;
        TextLabel4.TextStrokeTransparency = 1 - v168 * 0.2;

        if v163 >= 3.7 then
            v155:Disconnect();
            ScreenGui2:Destroy();
            u33 = false;
            u1:FireServer("TitleSeen");

            return;
        end;

        RunService.RenderStepped:Wait();
    end;
end;

local function apply(p169) -- Line: 736
    -- upvalues: u2 (ref), u28 (ref), despawnLavinia (copy), spawnLavinia (copy), u29 (ref), TutorialConfig (copy), HOME_STAGE (copy), u30 (ref), unmask (copy), pieceCentre (copy), GuiService (copy), laviniaScreen (copy), firefly (copy), ScreenGui (copy), RunService (copy), TweenService (copy), GameAudio (copy), TextLabel3 (copy), u77 (ref), u76 (ref), u102 (ref), u116 (ref), TILE_SIZE_X (copy), u33 (ref), StoryDialogue (copy), PlayerGui (copy), u23 (ref), u1 (copy), LESSONS (copy)
    if typeof(p169) ~= "table" or typeof(p169.step) ~= "number" then
        return;
    end;

    local v170 = u2;
    u2 = p169;

    if v170 and v170.stage ~= p169.stage then
        u28 = 0;
        despawnLavinia();
        spawnLavinia();
    end;

    if p169.stage ~= 1 then
        local table_clone_ret = table.clone(u29);
        u29 = {};

        for i = 1, p169.stage do
            local lessons = TutorialConfig.Stage(i).lessons;
            local v171;

            if i < p169.stage then
                v171 = #lessons;
            else
                v171 = math.min(p169.step, #lessons);
            end;

            local _ = i;

            for i2 = 1, v171 do
                local _ = i2;

                for _, v in ipairs(lessons[i2].hud or {}) do
                    u29[v] = true;
                end;
            end;
        end;

        if p169.stage < HOME_STAGE then
            u30 = true;
        else
            unmask();
        end;

        local step = p169.step;
        local v172 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[step];

        if v172 and (v172.hud and not (v170 and (v170.step == p169.step and v170.stage == p169.stage))) then
            for i, v in ipairs(v172.hud) do
                if not table_clone_ret[v] then
                    local u173;

                    if i == #v172.hud then
                        u173 = v172.caption;
                    else
                        u173 = nil;
                    end;

                    task.spawn(function() -- Line: 510
                        -- upvalues: pieceCentre (ref), v (copy), GuiService (ref), laviniaScreen (ref), firefly (ref), ScreenGui (ref), RunService (ref), TweenService (ref), GameAudio (ref), u173 (copy), TextLabel3 (ref), u77 (ref), u76 (ref)
                        local v174 = nil;

                        for i2 = 1, 20 do
                            v174 = pieceCentre(v);

                            if v174 then
                                break;
                            end;

                            task.wait(0.1);
                            local _ = i2;
                        end;

                        if not v174 then
                            return;
                        end;

                        if GuiService.ReducedMotionEnabled ~= true then
                            local v175 = laviniaScreen();
                            local v176 = firefly(ScreenGui, 8);
                            local os_clock_ret = os.clock();

                            while os.clock() - os_clock_ret < 0.9 do
                                local v177 = (os.clock() - os_clock_ret) / 0.9;
                                local v178 = math.sin(v177 * 3.141592653589793) * 120;
                                local v179 = v175:Lerp(v174, 1 - (1 - v177) ^ 3) - Vector2.new(0, v178);
                                v176.Position = UDim2.fromOffset(v179.X, v179.Y);
                                RunService.RenderStepped:Wait();
                            end;

                            v176:Destroy();
                            local u180 = firefly(ScreenGui, 14);
                            u180.Position = UDim2.fromOffset(v174.X, v174.Y);
                            TweenService:Create(u180, TweenInfo.new(0.5), {
                                BackgroundTransparency = 1,
                                Size = UDim2.fromOffset(90, 90)
                            }):Play();
                            task.delay(0.5, function() -- Line: 535
                                -- upvalues: u180 (copy)
                                u180:Destroy();
                            end);
                        end;

                        pcall(function() -- Line: 537
                            -- upvalues: GameAudio (ref)
                            GameAudio.Play("TitleFirstLight");
                        end);

                        if u173 then
                            TextLabel3.Text = u173;
                            u77 = v174;
                            u76 = os.clock() + 3;
                        end;
                    end);
                end;
            end;
        end;

        if typeof(p169.lines) == "table" then
            local step2 = p169.step;
            local lines = p169.lines;

            if step2 <= u28 then
                return;
            end;

            u28 = step2;
            task.spawn(function() -- Line: 635
                -- upvalues: u102 (ref), u116 (ref), TILE_SIZE_X (ref), u33 (ref), StoryDialogue (ref), PlayerGui (ref), u23 (ref), u2 (ref), step2 (copy), lines (copy), u1 (ref)
                local v181 = os.clock() + 1.6;

                while os.clock() < v181 and not (u102 and (u116 and (u102.position - u116).Magnitude < TILE_SIZE_X * 0.5)) do
                    task.wait(0.1);
                end;

                while u33 or (StoryDialogue.Playing() or PlayerGui:GetAttribute("DialogOpen") == true) do
                    task.wait(0.2);
                end;

                if not (u23 and (u2 and u2.step == step2)) then
                    return;
                end;

                StoryDialogue.Play({
                    npc = "lavinia",
                    lines = lines
                }, function() -- Line: 643
                    -- upvalues: u1 (ref), step2 (ref)
                    u1:FireServer("Heard", step2);
                end);
            end);
        end;

        return;
    end;

    local table_clone_ret = table.clone(u29);
    u29 = {};

    for i = 1, math.min(p169.step, #LESSONS) do
        local _ = i;

        for _, v in ipairs(LESSONS[i].hud or {}) do
            u29[v] = true;
        end;
    end;

    if p169.final then
        for _, v in ipairs(LESSONS) do
            for _, v2 in ipairs(v.hud or {}) do
                u29[v2] = true;
            end;
        end;
    end;

    if p169.titled then
        unmask();
    else
        u30 = true;
    end;

    local step = p169.step;
    local v182 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[step];

    if v182 and (v182.hud and (not v170 or v170.step ~= p169.step)) then
        for i, v in ipairs(v182.hud) do
            if not table_clone_ret[v] then
                local u183;

                if i == #v182.hud then
                    u183 = v182.caption;
                else
                    u183 = nil;
                end;

                task.spawn(function() -- Line: 510
                    -- upvalues: pieceCentre (ref), v (copy), GuiService (ref), laviniaScreen (ref), firefly (ref), ScreenGui (ref), RunService (ref), TweenService (ref), GameAudio (ref), u183 (copy), TextLabel3 (ref), u77 (ref), u76 (ref)
                    local v184 = nil;

                    for i2 = 1, 20 do
                        v184 = pieceCentre(v);

                        if v184 then
                            break;
                        end;

                        task.wait(0.1);
                        local _ = i2;
                    end;

                    if not v184 then
                        return;
                    end;

                    if GuiService.ReducedMotionEnabled ~= true then
                        local v185 = laviniaScreen();
                        local v186 = firefly(ScreenGui, 8);
                        local os_clock_ret = os.clock();

                        while os.clock() - os_clock_ret < 0.9 do
                            local v187 = (os.clock() - os_clock_ret) / 0.9;
                            local v188 = math.sin(v187 * 3.141592653589793) * 120;
                            local v189 = v185:Lerp(v184, 1 - (1 - v187) ^ 3) - Vector2.new(0, v188);
                            v186.Position = UDim2.fromOffset(v189.X, v189.Y);
                            RunService.RenderStepped:Wait();
                        end;

                        v186:Destroy();
                        local u190 = firefly(ScreenGui, 14);
                        u190.Position = UDim2.fromOffset(v184.X, v184.Y);
                        TweenService:Create(u190, TweenInfo.new(0.5), {
                            BackgroundTransparency = 1,
                            Size = UDim2.fromOffset(90, 90)
                        }):Play();
                        task.delay(0.5, function() -- Line: 535
                            -- upvalues: u190 (copy)
                            u190:Destroy();
                        end);
                    end;

                    pcall(function() -- Line: 537
                        -- upvalues: GameAudio (ref)
                        GameAudio.Play("TitleFirstLight");
                    end);

                    if u183 then
                        TextLabel3.Text = u183;
                        u77 = v184;
                        u76 = os.clock() + 3;
                    end;
                end);
            end;
        end;
    end;

    if typeof(p169.lines) == "table" then
        local step2 = p169.step;
        local lines = p169.lines;

        if step2 <= u28 then
            return;
        end;

        u28 = step2;
        task.spawn(function() -- Line: 635
            -- upvalues: u102 (ref), u116 (ref), TILE_SIZE_X (ref), u33 (ref), StoryDialogue (ref), PlayerGui (ref), u23 (ref), u2 (ref), step2 (copy), lines (copy), u1 (ref)
            local v191 = os.clock() + 1.6;

            while os.clock() < v191 and not (u102 and (u116 and (u102.position - u116).Magnitude < TILE_SIZE_X * 0.5)) do
                task.wait(0.1);
            end;

            while u33 or (StoryDialogue.Playing() or PlayerGui:GetAttribute("DialogOpen") == true) do
                task.wait(0.2);
            end;

            if not (u23 and (u2 and u2.step == step2)) then
                return;
            end;

            StoryDialogue.Play({
                npc = "lavinia",
                lines = lines
            }, function() -- Line: 643
                -- upvalues: u1 (ref), step2 (ref)
                u1:FireServer("Heard", step2);
            end);
        end);
    end;
end;

local function enter() -- Line: 797
    -- upvalues: u23 (ref), ScreenGui (copy), u30 (ref), u2 (ref), HOME_STAGE (copy), u28 (ref), u27 (ref), spawnLavinia (copy), u1 (copy)
    u23 = true;
    ScreenGui.Enabled = true;
    local v192;

    if ((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage) == 1 then
        v192 = not (u2 and u2.titled);

        if not v192 then
            if ((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage) > 1 then
                v192 = ((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage) < HOME_STAGE;
            else
                v192 = false;
            end;
        end;
    elseif ((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage) > 1 then
        v192 = ((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage) < HOME_STAGE;
    else
        v192 = false;
    end;

    u30 = v192;
    u28 = 0;
    u27 = nil;
    spawnLavinia();
    u1:FireServer("Sync");
end;

local function leave() -- Line: 807
    -- upvalues: u23 (ref), u26 (ref), closePrompt (copy), ScreenGui (copy), u2 (ref), u29 (ref), u27 (ref), unmask (copy), despawnLavinia (copy), Frame5 (copy), ImageLabel2 (copy)
    u23 = false;

    if u26 then
        closePrompt(u26);
        u26 = nil;
    end;

    ScreenGui.Enabled = false;
    u2 = nil;
    u29 = {};
    u27 = nil;
    unmask();
    despawnLavinia();
    Frame5.Visible = false;
    ImageLabel2.Visible = false;
end;

local function ordinaryWorld() -- Line: 824
    -- upvalues: TileIndex (copy), WorldNames (copy)
    local v193 = TileIndex.Current();
    local v194;

    if v193 == nil then
        v194 = false;
    else
        v194 = not WorldNames.IsPocket(v193.Name);
    end;

    return v194;
end;

local u195 = nil;

local function onWorld(p196) -- Line: 830
    -- upvalues: WorldNames (copy), u23 (ref), u195 (ref), leave (copy), enter (copy)
    local v197;

    if p196 then
        v197 = p196.Name;
    else
        v197 = nil;
    end;

    local v198;

    if v197 == nil then
        v198 = false;
    else
        v198 = WorldNames.IsTutorialWorld(v197);
    end;

    if u23 and (v197 ~= u195 and not (v198 and (u195 and WorldNames.IsTutorialWorld(u195)))) then
        leave();
    end;

    u195 = v197;

    if v198 and not u23 then
        enter();
    end;
end;

TileIndex.WorldChanged(onWorld);
onWorld(TileIndex.Current());
local u199 = {
    Flare = "Hits hard",
    Mender = "Heals the team",
    Bulwark = "Takes the hits",
    Beacon = "Boosts the team"
};
local u200 = nil;

local function closePick() -- Line: 849
    -- upvalues: u200 (ref), closePrompt (copy)
    if u200 then
        closePrompt(u200);
        u200 = nil;
    end;
end;

local function button(p201: userdata, p202: string, p203) -- Line: 856
    -- upvalues: FONT (copy), Color3_new_ret (copy)
    local v204 = {
        TextSize = 18,
        AutoButtonColor = true,
        BackgroundColor3 = p203,
        FontFace = FONT,
        Text = p202,
        TextColor3 = Color3_new_ret,
        Size = UDim2.new(1, -20, 0, 44)
    };
    local TextButton2 = Instance.new("TextButton");

    for i, v in pairs(v204) do
        TextButton2[i] = v;
    end;

    if p201 then
        TextButton2.Parent = p201;
    end;

    local v205 = {
        CornerRadius = UDim.new(0, 10)
    };
    local UICorner8 = Instance.new("UICorner");

    for i, v in pairs(v205) do
        UICorner8[i] = v;
    end;

    if TextButton2 then
        UICorner8.Parent = TextButton2;
    end;

    return TextButton2;
end;

local function openPick(p206: table) -- Line: 863
    -- upvalues: u200 (ref), closePrompt (copy), openPrompt (copy), InventoryChrome (copy), FONT (copy), Color3_fromRGB_ret (copy), PetBattleConfig (copy), Color3_fromRGB_ret4 (copy), ItemAtlas (copy), ItemIcon (copy), Color3_new_ret (copy), FONT_BODY (copy), u199 (copy), button (copy), GameAudio (copy), u1 (copy)
    if u200 then
        closePrompt(u200);
        u200 = nil;
    end;

    local u207 = openPrompt("TutorialPetPick", 40, 720, 330, 0.5);
    u200 = u207;
    local panel = u207.panel;
    local Shadow2 = InventoryChrome.Shadow;
    local v208 = {
        BackgroundTransparency = 1,
        Text = "Pick your partner",
        TextSize = 24,
        ZIndex = 2,
        FontFace = FONT,
        TextColor3 = Color3_fromRGB_ret,
        Size = UDim2.new(1, 0, 0, 40),
        Position = UDim2.fromOffset(0, 10)
    };
    local TextLabel4 = Instance.new("TextLabel");

    for i, v in pairs(v208) do
        TextLabel4[i] = v;
    end;

    if panel then
        TextLabel4.Parent = panel;
    end;

    Shadow2(TextLabel4);
    local v209 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -24, 1, -70),
        Position = UDim2.fromOffset(12, 58)
    };
    local Frame6 = Instance.new("Frame");

    for i, v in pairs(v209) do
        Frame6[i] = v;
    end;

    if panel then
        Frame6.Parent = panel;
    end;

    local v210 = {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 10),
        HorizontalAlignment = Enum.HorizontalAlignment.Center
    };
    local UIListLayout = Instance.new("UIListLayout");

    for i, v in pairs(v210) do
        UIListLayout[i] = v;
    end;

    if Frame6 then
        UIListLayout.Parent = Frame6;
    end;

    for _, v in ipairs(p206) do
        local Pet = PetBattleConfig.GetPet(v);
        local v211 = {
            BackgroundColor3 = Color3_fromRGB_ret4,
            Size = UDim2.new(1 / #p206, -8, 1, 0)
        };
        local Frame7 = Instance.new("Frame");
        local u212 = v;

        for i, v2 in pairs(v211) do
            Frame7[i] = v2;
        end;

        if Frame6 then
            Frame7.Parent = Frame6;
        end;

        local v213 = {
            CornerRadius = UDim.new(0, 10)
        };
        local UICorner8 = Instance.new("UICorner");

        for i, v2 in pairs(v213) do
            UICorner8[i] = v2;
        end;

        if Frame7 then
            UICorner8.Parent = Frame7;
        end;

        local v214 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(80, 80),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 12)
        };
        local Frame8 = Instance.new("Frame");

        for i, v2 in pairs(v214) do
            Frame8[i] = v2;
        end;

        if Frame7 then
            Frame8.Parent = Frame7;
        end;

        local u215 = ItemAtlas[u212];

        if u215 then
            pcall(function() -- Line: 880
                -- upvalues: ItemIcon (ref), Frame8 (copy), u215 (copy)
                ItemIcon.Draw(Frame8, u215, UDim2.fromScale(1, 1), true);
            end);
        end;

        local Shadow3 = InventoryChrome.Shadow;
        local v216 = {
            BackgroundTransparency = 1,
            TextSize = 17,
            TextWrapped = true,
            ZIndex = 2,
            FontFace = FONT
        };
        local v217;

        if Pet then
            v217 = Pet.name;
        else
            v217 = u215 and u215.name or "?";
        end;

        v216.Text = v217;
        v216.TextColor3 = Color3_new_ret;
        v216.Size = UDim2.new(1, -12, 0, 40);
        v216.Position = UDim2.fromOffset(6, 96);
        local TextLabel5 = Instance.new("TextLabel");

        for i, v2 in pairs(v216) do
            TextLabel5[i] = v2;
        end;

        if Frame7 then
            TextLabel5.Parent = Frame7;
        end;

        Shadow3(TextLabel5);
        local v218 = {
            BackgroundTransparency = 1,
            TextStrokeTransparency = 1,
            TextSize = 14,
            TextWrapped = true,
            FontFace = FONT_BODY,
            Text = not Pet and "" or (u199[Pet.role] or Pet.role) .. " · " .. tostring(Pet.element),
            TextColor3 = Color3.fromRGB(190, 225, 240),
            Size = UDim2.new(1, -12, 0, 34),
            Position = UDim2.fromOffset(6, 136)
        };
        local TextLabel6 = Instance.new("TextLabel");

        for i, v2 in pairs(v218) do
            TextLabel6[i] = v2;
        end;

        if Frame7 then
            TextLabel6.Parent = Frame7;
        end;

        local v219 = button(Frame7, "Pick", InventoryChrome.ButtonColors.Primary);
        v219.AnchorPoint = Vector2.new(0.5, 1);
        v219.Position = UDim2.new(0.5, 0, 1, -10);
        v219.Activated:Connect(function() -- Line: 891
            -- upvalues: GameAudio (ref), u200 (ref), u207 (copy), u1 (ref), u212 (copy), closePrompt (ref)
            GameAudio.Play("DialogConfirm");

            if u200 ~= u207 then
                return;
            end;

            u1:FireServer("Pick", u212);

            if u200 then
                closePrompt(u200);
                u200 = nil;
            end;
        end);
    end;
end;

local u220 = nil;
local u221 = nil;
local u222 = nil;
local u223 = nil;

local function closeName() -- Line: 907
    -- upvalues: u220 (ref), closePrompt (copy), u221 (ref), u222 (ref), u223 (ref)
    if u220 then
        closePrompt(u220);
        u220 = nil;
        u221 = nil;
        u222 = nil;
        u223 = nil;
    end;
end;

local function openName() -- Line: 914
    -- upvalues: u220 (ref), closePrompt (copy), u221 (ref), u222 (ref), u223 (ref), openPrompt (copy), InventoryChrome (copy), FONT (copy), Color3_fromRGB_ret (copy), FONT_BODY (copy), Color3_fromRGB_ret4 (copy), Color3_new_ret (copy), WorldNames (copy), GameAudio (copy), u1 (copy)
    if u220 then
        closePrompt(u220);
        u220 = nil;
        u221 = nil;
        u222 = nil;
        u223 = nil;
    end;

    local u224 = openPrompt("TutorialWorldName", 40, 520, 262, 0.45);
    u220 = u224;
    local panel = u224.panel;
    local Shadow2 = InventoryChrome.Shadow;
    local v225 = {
        BackgroundTransparency = 1,
        Text = "Name your world",
        TextSize = 24,
        ZIndex = 2,
        FontFace = FONT,
        TextColor3 = Color3_fromRGB_ret,
        Size = UDim2.new(1, 0, 0, 36),
        Position = UDim2.fromOffset(0, 12)
    };
    local TextLabel4 = Instance.new("TextLabel");

    for i, v in pairs(v225) do
        TextLabel4[i] = v;
    end;

    if panel then
        TextLabel4.Parent = panel;
    end;

    Shadow2(TextLabel4);
    local v226 = {
        BackgroundTransparency = 1,
        Text = "Letters and numbers, up to 24. Nobody else will have it.",
        TextStrokeTransparency = 1,
        TextSize = 15,
        TextWrapped = true,
        FontFace = FONT_BODY,
        TextColor3 = Color3.fromRGB(190, 225, 240),
        Size = UDim2.new(1, -32, 0, 22),
        Position = UDim2.fromOffset(16, 50)
    };
    local TextLabel5 = Instance.new("TextLabel");

    for i, v in pairs(v226) do
        TextLabel5[i] = v;
    end;

    if panel then
        TextLabel5.Parent = panel;
    end;

    local v227 = {
        BackgroundColor3 = Color3_fromRGB_ret4,
        Size = UDim2.new(1, -32, 0, 52),
        Position = UDim2.fromOffset(16, 82)
    };
    local Frame6 = Instance.new("Frame");

    for i, v in pairs(v227) do
        Frame6[i] = v;
    end;

    if panel then
        Frame6.Parent = panel;
    end;

    local v228 = {
        CornerRadius = UDim.new(0, 10)
    };
    local UICorner8 = Instance.new("UICorner");

    for i, v in pairs(v228) do
        UICorner8[i] = v;
    end;

    if Frame6 then
        UICorner8.Parent = Frame6;
    end;

    local v229 = {
        BackgroundTransparency = 1,
        Text = "",
        PlaceholderText = "MYWORLD",
        TextSize = 26,
        ClearTextOnFocus = false,
        FontFace = FONT,
        PlaceholderColor3 = Color3.fromRGB(110, 160, 180),
        TextColor3 = Color3_new_ret,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.new(1, -24, 1, 0),
        Position = UDim2.fromOffset(12, 0)
    };
    local TextBox = Instance.new("TextBox");

    for i, v in pairs(v229) do
        TextBox[i] = v;
    end;

    if Frame6 then
        TextBox.Parent = Frame6;
    end;

    u221 = TextBox;
    TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 931
        -- upvalues: WorldNames (ref), TextBox (copy)
        local v230 = WorldNames.Clean(TextBox.Text);

        if v230 ~= TextBox.Text then
            TextBox.Text = v230;
        end;
    end);
    local v231 = {
        BackgroundTransparency = 1,
        Text = "",
        TextStrokeTransparency = 1,
        TextSize = 15,
        TextWrapped = true,
        FontFace = FONT_BODY,
        TextColor3 = Color3.fromRGB(255, 190, 170),
        Size = UDim2.new(1, -32, 0, 34),
        Position = UDim2.fromOffset(16, 138)
    };
    local TextLabel6 = Instance.new("TextLabel");

    for i, v in pairs(v231) do
        TextLabel6[i] = v;
    end;

    if panel then
        TextLabel6.Parent = panel;
    end;

    u222 = TextLabel6;
    local v232 = {
        Text = "Make my world",
        TextSize = 18,
        AutoButtonColor = true,
        BackgroundColor3 = InventoryChrome.ButtonColors.Primary,
        FontFace = FONT,
        TextColor3 = Color3_new_ret,
        AnchorPoint = Vector2.new(1, 1),
        Size = UDim2.new(0.5, -22, 0, 46),
        Position = UDim2.new(1, -16, 1, -16)
    };
    local TextButton2 = Instance.new("TextButton");

    for i, v in pairs(v232) do
        TextButton2[i] = v;
    end;

    if panel then
        TextButton2.Parent = panel;
    end;

    local v233 = {
        CornerRadius = UDim.new(0, 10)
    };
    local UICorner9 = Instance.new("UICorner");

    for i, v in pairs(v233) do
        UICorner9[i] = v;
    end;

    if TextButton2 then
        UICorner9.Parent = TextButton2;
    end;

    u223 = TextButton2;
    local v234 = {
        Text = "Not yet",
        TextSize = 18,
        AutoButtonColor = true,
        BackgroundColor3 = InventoryChrome.ButtonColors.Secondary,
        FontFace = FONT,
        TextColor3 = Color3_new_ret,
        AnchorPoint = Vector2.new(0, 1),
        Size = UDim2.new(0.5, -22, 0, 46),
        Position = UDim2.new(0, 16, 1, -16)
    };
    local TextButton3 = Instance.new("TextButton");

    for i, v in pairs(v234) do
        TextButton3[i] = v;
    end;

    if panel then
        TextButton3.Parent = panel;
    end;

    local v235 = {
        CornerRadius = UDim.new(0, 10)
    };
    local UICorner10 = Instance.new("UICorner");

    for i, v in pairs(v235) do
        UICorner10[i] = v;
    end;

    if TextButton3 then
        UICorner10.Parent = TextButton3;
    end;

    TextButton3.Activated:Connect(function() -- Line: 948
        -- upvalues: u220 (ref), u224 (copy), closePrompt (ref), u221 (ref), u222 (ref), u223 (ref)
        if u220 == u224 and u220 then
            closePrompt(u220);
            u220 = nil;
            u221 = nil;
            u222 = nil;
            u223 = nil;
        end;
    end);
    TextButton2.Activated:Connect(function() -- Line: 951, Name: submit
        -- upvalues: u220 (ref), u224 (copy), TextBox (copy), TextLabel6 (copy), GameAudio (ref), TextButton2 (copy), InventoryChrome (ref), u1 (ref)
        if u220 ~= u224 then
            return;
        end;

        local Text = TextBox.Text;

        if Text == "" then
            TextLabel6.Text = "Type a name first.";

            return;
        end;

        GameAudio.Play("DialogConfirm");
        TextLabel6.Text = "";
        TextButton2.Text = "Checking...";
        TextButton2.BackgroundColor3 = InventoryChrome.ButtonColors.Disabled;
        TextButton2.Active = false;
        TextButton2.AutoButtonColor = false;
        u1:FireServer("Name", Text);
    end);
    TextBox.FocusLost:Connect(function(p236) -- Line: 967
        -- upvalues: u220 (ref), u224 (copy), TextBox (copy), TextLabel6 (copy), GameAudio (ref), TextButton2 (copy), InventoryChrome (ref), u1 (ref)
        if p236 then
            if u220 ~= u224 then
                return;
            end;

            local Text = TextBox.Text;

            if Text == "" then
                TextLabel6.Text = "Type a name first.";

                return;
            end;

            GameAudio.Play("DialogConfirm");
            TextLabel6.Text = "";
            TextButton2.Text = "Checking...";
            TextButton2.BackgroundColor3 = InventoryChrome.ButtonColors.Disabled;
            TextButton2.Active = false;
            TextButton2.AutoButtonColor = false;
            u1:FireServer("Name", Text);
        end;
    end);
end;

local function nameFailed(p237: string) -- Line: 972
    -- upvalues: u222 (ref), u223 (ref), InventoryChrome (copy)
    if u222 then
        u222.Text = p237;
    end;

    if u223 then
        u223.Text = "Make my world";
        u223.BackgroundColor3 = InventoryChrome.ButtonColors.Primary;
        u223.Active = true;
        u223.AutoButtonColor = true;
    end;
end;

local v238 = {
    Name = "SkipTutorial",
    Text = "Skip tutorial",
    TextStrokeTransparency = 1,
    TextSize = 15,
    AutoButtonColor = true,
    Visible = false,
    BackgroundColor3 = InventoryChrome.ButtonColors.Secondary,
    FontFace = FONT,
    TextColor3 = Color3_new_ret,
    AnchorPoint = Vector2.new(1, 0),
    Size = UDim2.fromOffset(128, 34),
    Position = UDim2.new(1, -16, 0, 72)
};
local TextButton2 = Instance.new("TextButton");

for i, v in pairs(v238) do
    TextButton2[i] = v;
end;

if ScreenGui then
    TextButton2.Parent = ScreenGui;
end;

local v239 = {
    CornerRadius = UDim.new(0, 8)
};
local UICorner8 = Instance.new("UICorner");

for i, v in pairs(v239) do
    UICorner8[i] = v;
end;

if TextButton2 then
    UICorner8.Parent = TextButton2;
end;

local function closeSkip() -- Line: 991
    -- upvalues: u26 (ref), closePrompt (copy)
    if u26 then
        closePrompt(u26);
        u26 = nil;
    end;
end;

local function openSkip() -- Line: 998
    -- upvalues: u26 (ref), closePrompt (copy), openPrompt (copy), InventoryChrome (copy), FONT (copy), Color3_fromRGB_ret (copy), FONT_BODY (copy), Color3_new_ret (copy), GameAudio (copy), u1 (copy)
    if u26 then
        closePrompt(u26);
        u26 = nil;
    end;

    local u240 = openPrompt("TutorialSkip", 45, 480, 220, 0.45);
    u26 = u240;
    local panel = u240.panel;
    local Shadow2 = InventoryChrome.Shadow;
    local v241 = {
        BackgroundTransparency = 1,
        Text = "Skip the tutorial?",
        TextSize = 24,
        ZIndex = 2,
        FontFace = FONT,
        TextColor3 = Color3_fromRGB_ret,
        Size = UDim2.new(1, 0, 0, 36),
        Position = UDim2.fromOffset(0, 14)
    };
    local TextLabel4 = Instance.new("TextLabel");

    for i, v in pairs(v241) do
        TextLabel4[i] = v;
    end;

    if panel then
        TextLabel4.Parent = panel;
    end;

    Shadow2(TextLabel4);
    local v242 = {
        BackgroundTransparency = 1,
        TextWrapped = true,
        TextSize = 16,
        TextStrokeTransparency = 1,
        Text = "You\'ll go straight to free roam. Lavinia\'s rewards stay behind: no Lunarium, no Galactic Token, no Lantern.",
        FontFace = FONT_BODY,
        TextColor3 = Color3_new_ret,
        Size = UDim2.new(1, -36, 0, 70),
        Position = UDim2.fromOffset(18, 56)
    };
    local TextLabel5 = Instance.new("TextLabel");

    for i, v in pairs(v242) do
        TextLabel5[i] = v;
    end;

    if panel then
        TextLabel5.Parent = panel;
    end;

    local v243 = {
        Text = "Skip",
        TextSize = 18,
        AutoButtonColor = true,
        BackgroundColor3 = InventoryChrome.ButtonColors.Secondary,
        FontFace = FONT,
        TextColor3 = Color3_new_ret,
        AnchorPoint = Vector2.new(0, 1),
        Size = UDim2.new(0.5, -22, 0, 46),
        Position = UDim2.new(0, 16, 1, -16)
    };
    local TextButton3 = Instance.new("TextButton");

    for i, v in pairs(v243) do
        TextButton3[i] = v;
    end;

    if panel then
        TextButton3.Parent = panel;
    end;

    local v244 = {
        CornerRadius = UDim.new(0, 10)
    };
    local UICorner9 = Instance.new("UICorner");

    for i, v in pairs(v244) do
        UICorner9[i] = v;
    end;

    if TextButton3 then
        UICorner9.Parent = TextButton3;
    end;

    local v245 = {
        Text = "Keep learning",
        TextSize = 18,
        AutoButtonColor = true,
        BackgroundColor3 = InventoryChrome.ButtonColors.Primary,
        FontFace = FONT,
        TextColor3 = Color3_new_ret,
        AnchorPoint = Vector2.new(1, 1),
        Size = UDim2.new(0.5, -22, 0, 46),
        Position = UDim2.new(1, -16, 1, -16)
    };
    local TextButton4 = Instance.new("TextButton");

    for i, v in pairs(v245) do
        TextButton4[i] = v;
    end;

    if panel then
        TextButton4.Parent = panel;
    end;

    local v246 = {
        CornerRadius = UDim.new(0, 10)
    };
    local UICorner10 = Instance.new("UICorner");

    for i, v in pairs(v246) do
        UICorner10[i] = v;
    end;

    if TextButton4 then
        UICorner10.Parent = TextButton4;
    end;

    TextButton4.Activated:Connect(function() -- Line: 1017
        -- upvalues: u26 (ref), u240 (copy), GameAudio (ref), closePrompt (ref)
        if u26 ~= u240 then
            return;
        end;

        GameAudio.Play("DialogConfirm");

        if u26 then
            closePrompt(u26);
            u26 = nil;
        end;
    end);
    TextButton3.Activated:Connect(function() -- Line: 1022
        -- upvalues: u26 (ref), u240 (copy), GameAudio (ref), u1 (ref), closePrompt (ref)
        if u26 ~= u240 then
            return;
        end;

        GameAudio.Play("DialogConfirm");
        u1:FireServer("Skip", true);

        if u26 then
            closePrompt(u26);
            u26 = nil;
        end;
    end);
end;

TextButton2.Activated:Connect(function() -- Line: 1030
    -- upvalues: u26 (ref), GameAudio (copy), openSkip (copy)
    if u26 then
        return;
    end;

    GameAudio.Play("DialogConfirm");
    openSkip();
end);

local function goodbye() -- Line: 1040
    -- upvalues: u102 (ref), leave (copy), u27 (ref), TILE_SIZE_X (copy), u23 (ref), GuiService (copy), laviniaScreen (copy), firefly (copy), ScreenGui (copy), TweenService (copy), u117 (ref), despawnLavinia (copy)
    if not u102 then
        leave();

        return;
    end;

    u27 = {
        goal = u102.position + Vector3.new((u102.facing == -1 and -1 or 1) * TILE_SIZE_X * 14, 0, 0),
        started = os.clock()
    };
    task.spawn(function() -- Line: 1047
        -- upvalues: u27 (ref), u23 (ref), u102 (ref), TILE_SIZE_X (ref), GuiService (ref), laviniaScreen (ref), firefly (ref), ScreenGui (ref), TweenService (ref), u117 (ref), despawnLavinia (ref), leave (ref)
        while u27 and (u23 and (u102 and (os.clock() - u27.started < 4.5 and (u102.position - u27.goal).Magnitude >= TILE_SIZE_X * 0.5))) do
            task.wait(0.1);
        end;

        if u102 and GuiService.ReducedMotionEnabled ~= true then
            local v247 = laviniaScreen();

            for i = 1, 10 do
                local u248 = firefly(ScreenGui, 5);
                u248.Position = UDim2.fromOffset(v247.X, v247.Y);
                local Vector2_new_ret = Vector2.new(math.random(-60, 60), math.random(-90, -20));
                TweenService:Create(u248, TweenInfo.new(1.1), {
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(v247.X + Vector2_new_ret.X, v247.Y + Vector2_new_ret.Y)
                }):Play();
                task.delay(1.1, function() -- Line: 1060
                    -- upvalues: u248 (copy)
                    u248:Destroy();
                end);
                local _ = i;
            end;
        end;

        if u117 then
            u117.Enabled = false;
        end;

        despawnLavinia();
        task.wait(1.2);
        leave();
    end);
end;

u1.OnClientEvent:Connect(function(p249, u250) -- Line: 1070
    -- upvalues: HOME_STAGE (copy), u23 (ref), TileIndex (copy), WorldNames (copy), u2 (ref), u195 (ref), enter (copy), apply (copy), u31 (ref), u32 (ref), LocalPlayer (copy), titleDrop (copy), leave (copy), StoryDialogue (copy), openPick (copy), openName (copy), u222 (ref), u223 (ref), InventoryChrome (copy), closeName (copy), goodbye (copy)
    if p249 ~= "Step" then
        if p249 == "Say" then
            if typeof(u250) == "string" then
                local v251 = os.clock() + 3.5;
                u31 = u250;
                u32 = v251;

                return;
            end;
        else
            if p249 == "Title" then
                local v252;

                if typeof(u250) == "table" and typeof(u250.name) == "string" then
                    v252 = u250.name;
                else
                    v252 = LocalPlayer.DisplayName;
                end;

                task.spawn(titleDrop, v252);

                return;
            end;

            if p249 == "Off" then
                local v253 = TileIndex.Current();

                if u23 and not (v253 and WorldNames.IsTutorialWorld(v253.Name)) then
                    leave();

                    return;
                end;
            else
                if p249 == "Pick" and (typeof(u250) == "table" and typeof(u250.pets) == "table") then
                    task.spawn(function() -- Line: 1094
                        -- upvalues: StoryDialogue (ref), openPick (ref), u250 (copy)
                        while StoryDialogue.Playing() do
                            task.wait(0.2);
                        end;

                        openPick(u250.pets);
                    end);

                    return;
                end;

                if p249 == "NameWorld" then
                    openName();

                    return;
                end;

                if p249 == "NameError" and typeof(u250) == "string" then
                    if u222 then
                        u222.Text = u250;
                    end;

                    if u223 then
                        u223.Text = "Make my world";
                        u223.BackgroundColor3 = InventoryChrome.ButtonColors.Primary;
                        u223.Active = true;
                        u223.AutoButtonColor = true;

                        return;
                    end;
                else
                    if p249 == "NameOk" and typeof(u250) == "string" then
                        if u223 then
                            u223.Text = "Opening " .. u250 .. "...";
                        end;

                        task.delay(1.5, closeName);

                        return;
                    end;

                    if p249 == "Coach" and typeof(u250) == "table" then
                        if u2 and u250.step == u2.step then
                            u2.hint = u250.text;

                            return;
                        end;
                    elseif p249 == "Farewell" then
                        goodbye();
                    end;
                end;
            end;
        end;

        return;
    end;

    if typeof(u250) == "table" and (u250.stage == HOME_STAGE and not u23) then
        local v254 = TileIndex.Current();
        local v255;

        if v254 == nil then
            v255 = false;
        else
            v255 = not WorldNames.IsPocket(v254.Name);
        end;

        if v255 then
            u2 = u250;
            u195 = TileIndex.Current().Name;
            enter();
        end;
    end;

    if u23 then
        apply(u250);

        return;
    end;

    u2 = u250;
end);
RunService:BindToRenderStep("TutorialPresentation", Enum.RenderPriority.Last.Value + 5, function(p256: number) -- Line: 1114
    -- upvalues: u23 (ref), OvenView (copy), applyMask (copy), u102 (ref), spotPosition (copy), u116 (ref), TILE_SIZE_X (copy), LocalPlayer (copy), StoryDialogue (copy), StoryNpc (copy), u118 (ref), u2 (ref), u24 (ref), PlayerGui (copy), u25 (ref), u1 (copy), u33 (ref), u220 (ref), u200 (ref), u26 (ref), fishingCoachShowing (copy), TextButton2 (copy), u27 (ref), u32 (ref), cookGuide (copy), coachLine (copy), TutorialConfig (copy), TextButton (copy), TextLabel2 (copy), Frame3 (copy), Frame (copy), hudTarget (copy), GuiService (copy), Frame5 (copy), ImageLabel2 (copy), UIStroke3 (copy), TutorialFocus (copy), Frame4 (copy), ImageLabel (copy), UIStroke2 (copy), TileConfig (copy), TileMath (copy), u76 (ref), u77 (ref), TextLabel3 (copy)
    if not u23 then
        OvenView.Prefer(nil);

        return;
    end;

    applyMask();

    if u102 then
        local v257 = spotPosition();
        u116 = v257;
        local position = u102.position;
        local facing = u102.facing;

        if v257 then
            local v258 = v257 - position;

            if v258.Magnitude > TILE_SIZE_X * 14 then
                position = v257;
            elseif v258.Magnitude > 0.05 then
                position = position + v258.Unit * math.min(v258.Magnitude, p256 * 9);

                if v258.X < 0 then
                    facing = -1;
                else
                    facing = 1;
                end;
            end;
        end;

        local Character = LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        local v259 = Character and (v257 and (v257 - position).Magnitude <= 0.05) and (Character.Position.X < position.X and -1 or 1) or facing;
        u102.talking = StoryDialogue.Playing();
        StoryNpc.Step(u102, position, v259);
        u102.facing = v259;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    for _, v in ipairs(u118) do
        local figure = v.figure;
        local v260 = Character and (Character.Position.X < figure.position.X and -1 or 1) or v.facing;
        figure.talking = false;
        StoryNpc.Step(figure, figure.position, v260);
        figure.facing = v260;
    end;

    if u2 and (u2.key == "lantern" and u24 ~= u2.step) then
        local Lantern = PlayerGui:FindFirstChild("Lantern");
        local v261;

        if Lantern == nil then
            v261 = false;
        else
            v261 = Lantern:IsA("ScreenGui") and Lantern.Enabled;
        end;

        if v261 then
            u25 = u2.step;
        elseif u25 == u2.step then
            u24 = u2.step;
            u1:FireServer("Saw", "lantern");
        end;
    end;

    local v262 = LocalPlayer:GetAttribute("PetBattleActive") == true;
    local v263 = StoryDialogue.Playing() or (u33 or (v262 or ((u220 ~= nil or (u200 ~= nil or u26 ~= nil)) and true or fishingCoachShowing())));
    local v264 = not (u33 or v262);

    if v264 then
        if u27 == nil then
            v264 = u26 == nil;
        else
            v264 = false;
        end;
    end;

    TextButton2.Visible = v264;
    local v265;

    if u27 == nil and os.clock() >= u32 then
        v265 = cookGuide();
    else
        v265 = nil;
    end;

    local v266;

    if v265 then
        v266 = v265.line;
    else
        v266 = coachLine();
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v267;

    if workspace_CurrentCamera then
        v267 = workspace_CurrentCamera.ViewportSize;
    else
        v267 = Vector2.new(1280, 720);
    end;

    local v268;

    if u2 and not u2.final then
        local step = u2.step;
        v268 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[step];
    else
        v268 = nil;
    end;

    local v269;

    if v268 then
        v269 = v268.action;
    else
        v269 = nil;
    end;

    local v270;

    if v269 == nil then
        v270 = false;
    else
        local v271 = os.clock() < u32;
        v270 = not v271;
    end;

    TextButton.Visible = v270;

    if v269 then
        TextButton.Text = v269.text;
    end;

    TextLabel2.TextSize = v267.Y < 500 and 14 or 17;
    TextLabel2.Text = v266;
    local v272 = math.max(40, TextLabel2.TextBounds.Y + 4) + 28;
    Frame3.Size = UDim2.new(1, -98, 0, v272);
    Frame.Size = UDim2.fromOffset(math.clamp(v267.X * 0.38, 280, 430), math.max(88, v272 + 20) + (TextButton.Visible and 46 or 0));
    Frame.Visible = not v263 and v266 ~= "";
    local v273, v274;

    if u2 and not u27 then
        if u2.final then
            if u2.titled then
                v273, v274 = TutorialConfig.Find("E", 1);
            else
                v273 = nil;
                v274 = nil;
            end;
        else
            local step = u2.step;
            local v275 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[step];

            if v275 then
                v275 = v275.target;
            end;

            if v275 and v275.at then
                v273 = v275.at[1];
                v274 = v275.at[2];
            else
                v273 = nil;
                v274 = nil;
            end;
        end;
    else
        v273 = nil;
        v274 = nil;
    end;

    if v265 and not v265.tile then
        v273 = nil;
        v274 = nil;
    end;

    if not v265 and PlayerGui:GetAttribute("DialogOpen") == true then
        v273 = nil;
        v274 = nil;
    end;

    local v276;

    if u2 and not (u2.final or u27) then
        local step = u2.step;
        local v277 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).lessons[step];

        if v277 then
            v277 = v277.target;
        end;

        if v277 and v277.kind == "hud" then
            v276 = v277.hud;
        else
            v276 = nil;
        end;
    else
        v276 = nil;
    end;

    local v278;

    if v276 and (not v263 and PlayerGui:GetAttribute("DialogOpen") ~= true) then
        v278 = hudTarget(v276);
    else
        v278 = nil;
    end;

    if v278 then
        local v279;

        if GuiService.ReducedMotionEnabled == true then
            v279 = 0;
        else
            local v280 = os.clock() * 4;
            v279 = (math.sin(v280) + 1) * 0.5;
        end;

        if Frame5.Parent ~= v278 then
            Frame5.Parent = v278;
        end;

        if ImageLabel2.Parent ~= v278 then
            ImageLabel2.Parent = v278;
        end;

        Frame5.Visible = true;
        Frame5.Size = UDim2.new(1, v279 * 6 + 10, 1, v279 * 6 + 10);
        UIStroke3.Transparency = v279 * 0.35;
        local v281;

        if GuiService.ReducedMotionEnabled == true then
            v281 = 0;
        else
            local v282 = os.clock() * 3;
            local math_sin_ret = math.sin(v282);
            v281 = math.abs(math_sin_ret) * 8;
        end;

        ImageLabel2.Visible = true;
        local v283 = v278.AbsolutePosition.Y < 90;
        ImageLabel2.Rotation = v283 and 0 or 180;
        local v284;

        if v283 then
            v284 = Vector2.new(0.5, 0);
        else
            v284 = Vector2.new(0.5, 1);
        end;

        ImageLabel2.AnchorPoint = v284;
        local v285;

        if v283 then
            v285 = UDim2.new(0.5, 0, 1, v281 + 6);
        else
            v285 = UDim2.new(0.5, 0, 0, -6 - v281);
        end;

        ImageLabel2.Position = v285;
    else
        Frame5.Visible = false;
        ImageLabel2.Visible = false;
    end;

    local v286;

    if v265 and (v265.gui and not v263) then
        v286 = TutorialFocus.RectOf(v265.gui);
    else
        v286 = nil;
    end;

    if v278 then
        Frame4.Visible = false;
        ImageLabel.Visible = false;
    elseif v265 and v286 then
        local v287 = v286.x1 - v286.x0;
        local v288 = v286.y1 - v286.y0;
        local Vector2_new_ret = Vector2.new((v286.x0 + v286.x1) / 2, (v286.y0 + v286.y1) / 2);
        local v289;

        if GuiService.ReducedMotionEnabled == true then
            v289 = 0;
        else
            local v290 = os.clock() * 4;
            v289 = (math.sin(v290) + 1) * 0.5;
        end;

        Frame4.Visible = true;
        Frame4.Size = UDim2.fromOffset(v287 + 10 + v289 * 6, v288 + 10 + v289 * 6);
        Frame4.Position = UDim2.fromOffset(Vector2_new_ret.X, Vector2_new_ret.Y);
        UIStroke2.Transparency = v289 * 0.35;
        local v291;

        if GuiService.ReducedMotionEnabled == true then
            v291 = 0;
        else
            local v292 = os.clock() * 3;
            local math_sin_ret = math.sin(v292);
            v291 = math.abs(math_sin_ret) * 8;
        end;

        local v293 = v286.y0 < 90;
        ImageLabel.Rotation = v293 and 0 or 180;
        local v294;

        if v293 then
            v294 = Vector2.new(0.5, 0);
        else
            v294 = Vector2.new(0.5, 1);
        end;

        ImageLabel.AnchorPoint = v294;
        local v295;

        if v293 then
            v295 = UDim2.fromOffset(Vector2_new_ret.X, v286.y1 + 6 + v291);
        else
            v295 = UDim2.fromOffset(Vector2_new_ret.X, v286.y0 - 6 - v291);
        end;

        ImageLabel.Position = v295;
        ImageLabel.Visible = v265.still ~= true;
    elseif v263 or not (v273 and (v274 and workspace_CurrentCamera)) then
        Frame4.Visible = false;
        ImageLabel.Visible = false;
    else
        ImageLabel.Rotation = 180;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 1);
        local World = TileConfig.World;
        local v296 = TutorialConfig.Stage((not u2 or typeof(u2.stage) ~= "number") and 1 or u2.stage).grid or TutorialConfig.GRID;
        local v297 = TileMath.GridToWorld(World.MinX + v273, World.MinY + (#v296 - 1 - v274));
        local v298 = workspace_CurrentCamera:WorldToViewportPoint(v297 - Vector3.new(TILE_SIZE_X / 2, TILE_SIZE_X / 2, 0));
        local v299, v300 = workspace_CurrentCamera:WorldToViewportPoint(v297 + Vector3.new(TILE_SIZE_X / 2, TILE_SIZE_X / 2, 0));
        local math_abs_ret = math.abs(v299.X - v298.X);
        local math_max_ret = math.max(math_abs_ret, 24);
        local Vector2_new_ret = Vector2.new((v298.X + v299.X) / 2, (v298.Y + v299.Y) / 2);
        local v301;

        if GuiService.ReducedMotionEnabled == true then
            v301 = 0;
        else
            local v302 = os.clock() * 4;
            v301 = (math.sin(v302) + 1) * 0.5;
        end;

        Frame4.Visible = v300;
        Frame4.Size = UDim2.fromOffset(math_max_ret + 8 + v301 * 6, math_max_ret + 8 + v301 * 6);
        Frame4.Position = UDim2.fromOffset(Vector2_new_ret.X, Vector2_new_ret.Y);
        UIStroke2.Transparency = v301 * 0.35;
        local v303;

        if GuiService.ReducedMotionEnabled == true then
            v303 = 0;
        else
            local v304 = os.clock() * 3;
            local math_sin_ret = math.sin(v304);
            v303 = math.abs(math_sin_ret) * 8;
        end;

        ImageLabel.Visible = v300;
        ImageLabel.Position = UDim2.fromOffset(Vector2_new_ret.X, Vector2_new_ret.Y - math_max_ret / 2 - 6 - v303);
    end;

    if os.clock() < u76 and (u77 and not v263) then
        TextLabel3.Visible = true;
        TextLabel3.Position = UDim2.fromOffset(u77.X, u77.Y - 40);
    else
        TextLabel3.Visible = false;
    end;

    if Frame.Visible then
        local v305 = {};

        for _, v in ipairs({
            Frame4,
            ImageLabel,
            TextLabel3,
            TextButton2,
            Frame5,
            ImageLabel2
        }) do
            local v306 = TutorialFocus.RectOf(v, 10);

            if v306 then
                table.insert(v305, v306);
            end;
        end;

        local v307 = v278 and TutorialFocus.RectOf(v278, 10);

        if v307 then
            table.insert(v305, v307);
        end;

        TutorialFocus.Place(Frame, v305);
    end;
end);