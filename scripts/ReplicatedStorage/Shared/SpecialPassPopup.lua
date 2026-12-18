-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PlayerPolicy = require(script_Parent.PlayerPolicy);
local SpecialPassConfig = require(script_Parent.SpecialPassConfig);
local StarlightChrome = require(script_Parent.StarlightChrome);
local v1 = {};
local FONT_BOLD = StarlightChrome.FONT_BOLD;
local FONT_SEMI = StarlightChrome.FONT_SEMI;
local Color3_fromRGB_ret = Color3.fromRGB(5, 10, 20);
local Color3_fromRGB_ret2 = Color3.fromRGB(13, 25, 42);
local Color3_fromRGB_ret3 = Color3.fromRGB(10, 22, 36);
local Color3_fromRGB_ret4 = Color3.fromRGB(9, 19, 32);
local Color3_fromRGB_ret5 = Color3.fromRGB(244, 196, 82);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret6 = Color3.fromRGB(207, 228, 245);
local Color3_fromRGB_ret7 = Color3.fromRGB(154, 186, 208);
local GOLD_BRIGHT = StarlightChrome.GOLD_BRIGHT;
local GOLD = StarlightChrome.GOLD;
local EMERALD = StarlightChrome.EMERALD;
local LIME = StarlightChrome.LIME;
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 246, 214);
local Color3_fromRGB_ret9 = Color3.fromRGB(154, 245, 200);
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 168, 156);
local CREST = StarlightChrome.ASSETS.CREST;

local function serverNow() -- Line: 109
    return workspace:GetServerTimeNow();
end;

local function formatComma(p2: number) -- Line: 113
    local math_floor_ret = math.floor(p2);
    local math_abs_ret = math.abs(math_floor_ret);

    return (math_floor_ret < 0 and "-" or "") .. tostring(math_abs_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

local function formatHHMM(p3: number) -- Line: 121
    local math_floor_ret = math.floor(p3);
    local math_max_ret = math.max(0, math_floor_ret);

    return string.format("%02d:%02d", math_max_ret // 3600, math_max_ret % 3600 // 60);
end;

local function daysPhrase(p4: number) -- Line: 128
    local math_floor_ret = math.floor(p4);
    local math_max_ret = math.max(0, math_floor_ret);

    return math_max_ret == 1 and "1 day remaining" or string.format("%d days remaining", math_max_ret);
end;

local function makeLabel(p5: userdata, p6: string, p7: string, p8, p9: userdata, p10: number, p11: boolean?) -- Line: 133
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p6;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.FontFace = p9;
    TextLabel.Text = p7;
    TextLabel.TextColor3 = p8;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = p10;
    TextLabel.Parent = p5;

    if p11 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function makeGoldDivider(p12: userdata, p13: string, p14: number) -- Line: 160
    -- upvalues: GOLD (copy), GOLD_BRIGHT (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p13;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p14;
    Frame.Parent = p12;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Left";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = GOLD;
    Frame2.AnchorPoint = Vector2.new(0, 0.5);
    Frame2.Position = UDim2.new(0, 0, 0.5, 0);
    Frame2.Size = UDim2.new(0.5, -10, 0, 1);
    Frame2.ZIndex = p14;
    Frame2.Parent = Frame;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.2), NumberSequenceKeypoint.new(1, 0) });
    UIGradient.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Diamond";
    Frame3.BorderSizePixel = 0;
    Frame3.BackgroundColor3 = GOLD_BRIGHT;
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.5);
    Frame3.Size = UDim2.fromOffset(6, 6);
    Frame3.Rotation = 45;
    Frame3.ZIndex = p14 + 1;
    Frame3.Parent = Frame;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Right";
    Frame4.BorderSizePixel = 0;
    Frame4.BackgroundColor3 = GOLD;
    Frame4.AnchorPoint = Vector2.new(1, 0.5);
    Frame4.Position = UDim2.new(1, 0, 0.5, 0);
    Frame4.Size = UDim2.new(0.5, -10, 0, 1);
    Frame4.ZIndex = p14;
    Frame4.Parent = Frame;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.2), NumberSequenceKeypoint.new(1, 1) });
    UIGradient2.Parent = Frame4;

    return Frame;
end;

local function drawLunariumIcon(p15: userdata, p16: number, p17: boolean?) -- Line: 218
    -- upvalues: ItemAtlas (copy), SpecialPassConfig (copy), ItemIcon (copy)
    for _, child in ipairs(p15:GetChildren()) do
        child:Destroy();
    end;

    local v18;

    if p17 then
        v18 = ItemAtlas[112];
    else
        v18 = ItemAtlas[SpecialPassConfig.ICON_ITEM_ID];
    end;

    if v18 then
        ItemIcon.Draw(p15, v18, UDim2.fromScale(1, 1), true);

        for _, descendant in ipairs(p15:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = p16;
            end;
        end;
    end;
end;

local function dailyRewardAmount(p19: table) -- Line: 233
    -- upvalues: SpecialPassConfig (copy)
    local v20;

    if p19.policySubstituted then
        v20 = p19.dailyGemsSubstitute;

        if not v20 then
            return math.floor(SpecialPassConfig.DAILY_LUNARIUM * 12.5);
        end;
    else
        v20 = p19.dailyLunarium;
    end;

    return v20;
end;

local function rewardCurrencyName(p21: table?) -- Line: 237
    return p21 and p21.policySubstituted and "Gems" or "Lunarium";
end;

local function buildState(p22: userdata, p23: table?) -- Line: 241
    -- upvalues: SpecialPassConfig (copy), PlayerPolicy (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local math_floor_ret = math.floor(ServerTimeNow);
    local v24 = SpecialPassConfig.Today(math_floor_ret);
    local v25 = SpecialPassConfig.Parse(p22:GetAttribute(SpecialPassConfig.ATTRIBUTE));
    local v26 = p23 or {};
    local v27;

    if typeof(v26.daysLeft) == "number" then
        local math_floor_ret2 = math.floor(v26.daysLeft);
        v27 = math.max(0, math_floor_ret2);
    else
        v27 = SpecialPassConfig.DaysLeft(v25, v24);
    end;

    local v28;

    if typeof(v26.active) == "boolean" then
        v28 = v26.active;
    else
        v28 = v27 > 0;
    end;

    local v29;

    if typeof(v26.canClaim) == "boolean" then
        v29 = v26.canClaim;
    else
        v29 = SpecialPassConfig.CanClaimToday(v25, v24);
    end;

    local v30;

    if typeof(v26.claimedToday) == "boolean" then
        v30 = v26.claimedToday;
    elseif v25 == nil then
        v30 = false;
    else
        v30 = v24 <= v25.lastClaimDay;
    end;

    local v31;

    if typeof(v26.endDay) == "number" then
        v31 = math.floor(v26.endDay);
    else
        v31 = not v25 and 0 or v25.endDay;
    end;

    local v32;

    if typeof(v26.purchases) == "number" then
        v32 = math.floor(v26.purchases);
    else
        v32 = not v25 and 0 or v25.purchases;
    end;

    local v33;

    if typeof(v26.nextResetAt) == "number" and v26.nextResetAt > 0 then
        v33 = math.floor(v26.nextResetAt);
    else
        v33 = SpecialPassConfig.NextResetAt(math_floor_ret);
    end;

    local v34;

    if typeof(v26.canBuy) == "boolean" then
        v34 = v26.canBuy;
    else
        v34 = SpecialPassConfig.CanBuy(v25, v24);
    end;

    local v35;

    if typeof(v26.capReason) == "string" then
        v35 = v26.capReason;
    else
        v35 = SpecialPassConfig.CapReason(v25, v24);
    end;

    local v36;

    if typeof(v26.price) == "number" then
        v36 = math.floor(v26.price);
    else
        v36 = SpecialPassConfig.ROBUX_PRICE;
    end;

    local v37;

    if typeof(v26.instantLunarium) == "number" then
        v37 = math.floor(v26.instantLunarium);
    else
        v37 = SpecialPassConfig.INSTANT_LUNARIUM;
    end;

    local v38;

    if typeof(v26.dailyLunarium) == "number" then
        v38 = math.floor(v26.dailyLunarium);
    else
        v38 = SpecialPassConfig.DAILY_LUNARIUM;
    end;

    local v39;

    if typeof(v26.totalLunarium) == "number" then
        v39 = math.floor(v26.totalLunarium);
    else
        v39 = SpecialPassConfig.TOTAL_LUNARIUM;
    end;

    local v40;

    if typeof(v26.maxDays) == "number" then
        v40 = math.floor(v26.maxDays);
    else
        v40 = SpecialPassConfig.MAX_DAYS;
    end;

    local v41;

    if typeof(v26.policySubstituted) == "boolean" then
        v41 = v26.policySubstituted;
    else
        v41 = PlayerPolicy.IsLoaded(p22) and PlayerPolicy.IsPaidRandomRestricted(p22);
    end;

    local v42;

    if typeof(v26.dailyGemsSubstitute) == "number" then
        v42 = math.floor(v26.dailyGemsSubstitute);
    else
        v42 = math.floor(SpecialPassConfig.DAILY_LUNARIUM * 12.5);
    end;

    if v41 then
        v34 = false;
    end;

    return {
        active = v28,
        daysLeft = v27,
        canClaim = v29,
        claimedToday = v30,
        endDay = v31,
        purchases = v32,
        nextResetAt = v33,
        canBuy = v34,
        capReason = v35,
        price = v36,
        instantLunarium = v37,
        dailyLunarium = v38,
        totalLunarium = v39,
        maxDays = v40,
        policySubstituted = v41,
        dailyGemsSubstitute = v42
    };
end;

local u43 = nil;
local u44 = nil;
local u45 = nil;
local u46 = nil;

function v1.Mount(u47: userdata, u48: userdata) -- Line: 322
    -- upvalues: u43 (ref), u44 (ref), u45 (ref), Color3_fromRGB_ret (copy), StarlightChrome (copy), GOLD_BRIGHT (copy), EMERALD (copy), LIME (copy), GOLD (copy), AssetImages (copy), Color3_fromRGB_ret7 (copy), Color3_new_ret (copy), CREST (copy), SpecialPassConfig (copy), FONT_SEMI (copy), InventoryChrome (copy), FONT_BOLD (copy), makeGoldDivider (copy), Color3_fromRGB_ret3 (copy), drawLunariumIcon (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret10 (copy), GameConsole (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret9 (copy), ReplicatedStorage (copy), formatHHMM (copy), DialogMotion (copy), GuiService (copy), formatComma (copy), GameAudio (copy), TweenService (copy), UserInputService (copy), RunService (copy), buildState (copy), PlayerPolicy (copy), u46 (ref)
    if u43 == u47 and (u44 == u48 and u45 ~= nil) then
        return;
    end;

    u43 = u47;
    u44 = u48;
    local SpecialPassPopup = u47:FindFirstChild("SpecialPassPopup");

    if SpecialPassPopup then
        SpecialPassPopup:Destroy();
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SpecialPassPopup";
    ScreenGui.DisplayOrder = 26;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui:SetAttribute("TransientModal", true);
    ScreenGui:SetAttribute("WinterCap", false);
    ScreenGui.Parent = u47;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BackgroundTransparency = 0.14;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    Frame.ZIndex = 1;
    Frame.Parent = ScreenGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "CosmicTint";
    Frame2.BackgroundColor3 = Color3.fromRGB(16, 38, 62);
    Frame2.BackgroundTransparency = 0.62;
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 18, 34)), ColorSequenceKeypoint.new(0.45, Color3.fromRGB(22, 54, 76)), ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 12, 22)) });
    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(0.5, 0.45), NumberSequenceKeypoint.new(1, 0.15) });
    UIGradient.Parent = Frame2;
    local u49 = StarlightChrome.Starfield(Frame, 30, 2, 9508);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "AmbientMotes";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ClipsDescendants = true;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.ZIndex = 3;
    Frame3.Parent = Frame;
    local v50 = {
        GOLD_BRIGHT,
        EMERALD,
        LIME,
        GOLD
    };
    local Random_new_ret = Random.new(9508299);
    local u51 = {};

    for i = 1, 14 do
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Mote" .. i;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.BorderSizePixel = 0;
        ImageLabel.Image = AssetImages.Get("firefly_particle.png");
        ImageLabel.ImageColor3 = v50[(i - 1) % #v50 + 1];
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        local v52 = Random_new_ret:NextInteger(8, 16);
        ImageLabel.Size = UDim2.fromOffset(v52, v52);
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.ZIndex = 3;
        ImageLabel.Parent = Frame3;
        local v53 = {
            img = ImageLabel,
            xFrac = Random_new_ret:NextNumber(0.08, 0.92),
            yFrac = Random_new_ret:NextNumber(0.05, 0.98),
            speed = Random_new_ret:NextNumber(0.032, 0.072),
            driftAmp = Random_new_ret:NextNumber(0.012, 0.028),
            phase = Random_new_ret:NextNumber(0, 6.283185307179586),
            baseAlpha = Random_new_ret:NextNumber(0.28, 0.58)
        };
        table.insert(u51, v53);
        local _ = i;
    end;

    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "CornerClose";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.BorderSizePixel = 0;
    ImageButton.AutoButtonColor = false;
    ImageButton.Selectable = true;
    ImageButton.AnchorPoint = Vector2.new(1, 0);
    ImageButton.Size = UDim2.fromOffset(44, 44);
    ImageButton.ZIndex = 24;
    ImageButton.Parent = Frame;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromOffset(24, 24);
    ImageLabel.Image = AssetImages.Get("options_icons.png");
    ImageLabel.ImageRectOffset = Vector2.new(48, 16);
    ImageLabel.ImageRectSize = Vector2.new(16, 16);
    ImageLabel.ImageColor3 = Color3_fromRGB_ret7;
    ImageLabel.ImageTransparency = 0.35;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 25;
    ImageLabel.Parent = ImageButton;
    ImageButton.MouseEnter:Connect(function() -- Line: 445
        -- upvalues: ImageLabel (copy), Color3_new_ret (ref)
        ImageLabel.ImageColor3 = Color3_new_ret;
        ImageLabel.ImageTransparency = 0;
    end);
    ImageButton.MouseLeave:Connect(function() -- Line: 449
        -- upvalues: ImageLabel (copy), Color3_fromRGB_ret7 (ref)
        ImageLabel.ImageColor3 = Color3_fromRGB_ret7;
        ImageLabel.ImageTransparency = 0.35;
    end);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "ArrivalStage";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame4.Position = UDim2.fromScale(0.5, 0.5);
    Frame4.ZIndex = 5;
    Frame4.Parent = Frame;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "EmblemStage";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 6;
    Frame5.Parent = Frame4;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "RaysBack";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.BorderSizePixel = 0;
    ImageLabel2.Image = AssetImages.Get(CREST);
    ImageLabel2.ImageColor3 = GOLD;
    ImageLabel2.ImageTransparency = 0.58;
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ScaleType = Enum.ScaleType.Fit;
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel2.ZIndex = 5;
    ImageLabel2.Parent = Frame5;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "RaysFront";
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.BorderSizePixel = 0;
    ImageLabel3.Image = AssetImages.Get(CREST);
    ImageLabel3.ImageColor3 = EMERALD;
    ImageLabel3.ImageTransparency = 0.66;
    ImageLabel3.Rotation = 45;
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel3.ScaleType = Enum.ScaleType.Fit;
    ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel3.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel3.ZIndex = 6;
    ImageLabel3.Parent = Frame5;
    local ImageLabel4 = Instance.new("ImageLabel");
    ImageLabel4.Name = "OuterRing";
    ImageLabel4.BackgroundTransparency = 1;
    ImageLabel4.BorderSizePixel = 0;
    ImageLabel4.Image = AssetImages.Get("pet_orbit_ring.png");
    ImageLabel4.ImageColor3 = GOLD;
    ImageLabel4.ImageTransparency = 0.14;
    ImageLabel4.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel4.ScaleType = Enum.ScaleType.Fit;
    ImageLabel4.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel4.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel4.ZIndex = 7;
    ImageLabel4.Parent = Frame5;
    local ImageLabel5 = Instance.new("ImageLabel");
    ImageLabel5.Name = "InnerRing";
    ImageLabel5.BackgroundTransparency = 1;
    ImageLabel5.BorderSizePixel = 0;
    ImageLabel5.Image = AssetImages.Get("pet_orbit_ring.png");
    ImageLabel5.ImageColor3 = EMERALD;
    ImageLabel5.ImageTransparency = 0.34;
    ImageLabel5.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel5.ScaleType = Enum.ScaleType.Fit;
    ImageLabel5.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel5.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel5.ZIndex = 8;
    ImageLabel5.Parent = Frame5;
    local u54 = StarlightChrome.Crest(Frame5, "CrestHalo", 124, 9);
    u54.Position = UDim2.fromScale(0.5, 0.5);
    u54.ImageColor3 = GOLD_BRIGHT;
    u54.ImageTransparency = 0.24;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "PassIcon";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame6.Position = UDim2.fromScale(0.5, 0.5);
    Frame6.Size = UDim2.fromOffset(108, 108);
    Frame6.ZIndex = 10;
    Frame6.Parent = Frame5;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = 1;
    UIScale.Parent = Frame6;
    local ImageLabel6 = Instance.new("ImageLabel");
    ImageLabel6.Name = "Art";
    ImageLabel6.BackgroundTransparency = 1;
    ImageLabel6.BorderSizePixel = 0;
    ImageLabel6.Image = AssetImages.Get(SpecialPassConfig.ICON_IMAGE);
    ImageLabel6.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel6.ScaleType = Enum.ScaleType.Fit;
    ImageLabel6.Size = UDim2.fromScale(1, 1);
    ImageLabel6.ZIndex = 10;
    ImageLabel6.Parent = Frame6;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "ArrivalCopy";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = 10;
    Frame7.Parent = Frame4;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Eyebrow";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.FontFace = FONT_SEMI;
    TextLabel.Text = "DAILY STARLIGHT SUPPLY";
    TextLabel.TextColor3 = EMERALD;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = 11;
    TextLabel.Parent = Frame7;
    InventoryChrome.Shadow(TextLabel);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Title";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.FontFace = FONT_BOLD;
    TextLabel2.Text = "FYREFLY SPECIAL PASS";
    TextLabel2.TextColor3 = GOLD_BRIGHT;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.ZIndex = 11;
    TextLabel2.Parent = Frame7;
    InventoryChrome.Shadow(TextLabel2);
    local u55 = makeGoldDivider(Frame7, "Divider", 11);
    local u56 = StarlightChrome.Box("ImageLabel", Frame7, "RewardPill", "frost", Color3_fromRGB_ret3, 0);
    u56.ZIndex = 11;
    local ChatFill = u56:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 10;
    end;

    local Frame8 = Instance.new("Frame");
    Frame8.Name = "Inner";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.Position = UDim2.fromOffset(StarlightChrome.RIM_LEFT + 6, StarlightChrome.RIM_TOP);
    Frame8.Size = UDim2.new(1, -(StarlightChrome.RIM_LEFT + StarlightChrome.RIM_RIGHT + 12), 1, -(StarlightChrome.RIM_TOP + StarlightChrome.RIM_BOTTOM));
    Frame8.ZIndex = 12;
    Frame8.Parent = u56;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 8);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame8;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "PillIcon";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.Size = UDim2.fromOffset(26, 26);
    Frame9.LayoutOrder = 1;
    Frame9.ZIndex = 13;
    Frame9.Parent = Frame8;
    drawLunariumIcon(Frame9, 14);
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "RewardWrap";
    Frame10.BackgroundTransparency = 1;
    Frame10.BorderSizePixel = 0;
    Frame10.AutomaticSize = Enum.AutomaticSize.X;
    Frame10.Size = UDim2.new(0, 0, 1, 0);
    Frame10.LayoutOrder = 2;
    Frame10.ZIndex = 13;
    Frame10.Parent = Frame8;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "RewardText";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.BorderSizePixel = 0;
    TextLabel3.FontFace = FONT_BOLD;
    TextLabel3.Text = "+90 Lunarium";
    TextLabel3.TextColor3 = GOLD_BRIGHT;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel3.ZIndex = 14;
    TextLabel3.Parent = Frame10;
    InventoryChrome.Shadow(TextLabel3);
    TextLabel3.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel3.Size = UDim2.new(0, 0, 1, 0);
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Timer";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.BorderSizePixel = 0;
    TextLabel4.FontFace = FONT_SEMI;
    TextLabel4.Text = "";
    TextLabel4.TextColor3 = Color3_fromRGB_ret6;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel4.ZIndex = 11;
    TextLabel4.Parent = Frame7;
    InventoryChrome.Shadow(TextLabel4);
    TextLabel4.TextWrapped = true;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Status";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.BorderSizePixel = 0;
    TextLabel5.FontFace = FONT_SEMI;
    TextLabel5.Text = "";
    TextLabel5.TextColor3 = Color3_fromRGB_ret10;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel5.ZIndex = 11;
    TextLabel5.Parent = Frame7;
    InventoryChrome.Shadow(TextLabel5);
    TextLabel5.TextWrapped = true;
    TextLabel5.Visible = false;
    local u57, u58 = GameConsole.PixelButton(Frame7, "Claim", Color3_fromRGB_ret5);
    u57.Selectable = true;
    u57.ZIndex = 12;
    u58.FontFace = FONT_BOLD;
    u58.ZIndex = 13;
    local CaptionShadow = u57:FindFirstChild("CaptionShadow");

    if CaptionShadow and CaptionShadow:IsA("TextLabel") then
        CaptionShadow.Visible = false;
    end;

    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "TapHint";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.BorderSizePixel = 0;
    TextLabel6.FontFace = FONT_SEMI;
    TextLabel6.Text = "Tap anywhere to claim";
    TextLabel6.TextColor3 = GOLD_BRIGHT;
    TextLabel6.TextStrokeTransparency = 1;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel6.ZIndex = 11;
    TextLabel6.Parent = Frame7;
    InventoryChrome.Shadow(TextLabel6);
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "BurstCenter";
    Frame11.BackgroundTransparency = 1;
    Frame11.BorderSizePixel = 0;
    Frame11.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame11.Position = UDim2.fromScale(0.5, 0.5);
    Frame11.Size = UDim2.fromOffset(0, 0);
    Frame11.Visible = false;
    Frame11.ZIndex = 18;
    Frame11.Parent = Frame;
    local ImageLabel7 = Instance.new("ImageLabel");
    ImageLabel7.Name = "ShockGold";
    ImageLabel7.BackgroundTransparency = 1;
    ImageLabel7.BorderSizePixel = 0;
    ImageLabel7.Image = AssetImages.Get("pet_orbit_ring.png");
    ImageLabel7.ImageColor3 = GOLD_BRIGHT;
    ImageLabel7.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel7.ScaleType = Enum.ScaleType.Fit;
    ImageLabel7.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel7.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel7.ZIndex = 18;
    ImageLabel7.Parent = Frame11;
    local ImageLabel8 = Instance.new("ImageLabel");
    ImageLabel8.Name = "ShockMint";
    ImageLabel8.BackgroundTransparency = 1;
    ImageLabel8.BorderSizePixel = 0;
    ImageLabel8.Image = AssetImages.Get("pet_orbit_ring.png");
    ImageLabel8.ImageColor3 = EMERALD;
    ImageLabel8.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel8.ScaleType = Enum.ScaleType.Fit;
    ImageLabel8.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel8.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel8.ZIndex = 18;
    ImageLabel8.Parent = Frame11;
    local u59 = {};

    for i = 1, 20 do
        local v60 = i % 5 == 0;
        local ImageLabel9 = Instance.new("ImageLabel");
        ImageLabel9.Name = "Spark" .. i;
        ImageLabel9.BackgroundTransparency = 1;
        ImageLabel9.BorderSizePixel = 0;
        ImageLabel9.Image = AssetImages.Get(not v60 and "firefly_particle.png" or StarlightChrome.ASSETS.CREST);
        ImageLabel9.ImageColor3 = v50[(i - 1) % #v50 + 1];
        ImageLabel9.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel9.ScaleType = Enum.ScaleType.Fit;
        ImageLabel9.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel9.ZIndex = 19;
        ImageLabel9.Parent = Frame11;
        local v61 = {
            img = ImageLabel9,
            angle = (i - 1) / 20 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.14, 0.14),
            dist = Random_new_ret:NextNumber(110, 235)
        };
        local v62;

        if v60 then
            v62 = Random_new_ret:NextInteger(18, 26);
        else
            v62 = Random_new_ret:NextInteger(10, 18);
        end;

        v61.size = v62;
        v61.spin = Random_new_ret:NextNumber(-240, 240);
        table.insert(u59, v61);
        local _ = i;
    end;

    local Frame12 = Instance.new("Frame");
    Frame12.Name = "FlashLayer";
    Frame12.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame12.BackgroundTransparency = 1;
    Frame12.BorderSizePixel = 0;
    Frame12.Size = UDim2.fromScale(1, 1);
    Frame12.Visible = false;
    Frame12.ZIndex = 22;
    Frame12.Parent = Frame;
    local u63 = StarlightChrome.Box("ImageLabel", Frame, "ClaimedCard", "starlight", Color3_fromRGB_ret2, 0);
    u63.AnchorPoint = Vector2.new(0.5, 0.5);
    u63.Position = UDim2.fromScale(0.5, 0.5);
    u63.Active = true;
    u63.Visible = false;
    u63.ZIndex = 14;
    u63:SetAttribute("WinterCap", false);
    local ChatFill2 = u63:FindFirstChild("ChatFill");

    if ChatFill2 then
        ChatFill2.ZIndex = 13;
    end;

    local Frame13 = Instance.new("Frame");
    Frame13.Name = "CardStars";
    Frame13.BackgroundTransparency = 1;
    Frame13.BorderSizePixel = 0;
    Frame13.ClipsDescendants = true;
    Frame13.Position = UDim2.fromOffset(StarlightChrome.RIM_LEFT, StarlightChrome.RIM_TOP);
    Frame13.Size = UDim2.new(1, -(StarlightChrome.RIM_LEFT + StarlightChrome.RIM_RIGHT), 1, -(StarlightChrome.RIM_TOP + StarlightChrome.RIM_BOTTOM));
    Frame13.ZIndex = 14;
    Frame13.Parent = u63;
    local u64 = StarlightChrome.Starfield(Frame13, 16, 14, 3000);
    local Frame14 = Instance.new("Frame");
    Frame14.Name = "Content";
    Frame14.BackgroundTransparency = 1;
    Frame14.BorderSizePixel = 0;
    Frame14.ZIndex = 15;
    Frame14.Parent = u63;
    local Frame15 = Instance.new("Frame");
    Frame15.Name = "HeaderCrest";
    Frame15.BackgroundTransparency = 1;
    Frame15.BorderSizePixel = 0;
    Frame15.ZIndex = 16;
    Frame15.Parent = Frame14;
    local u65 = StarlightChrome.Crest(Frame15, "CrestGlow", 54, 15);
    u65.Position = UDim2.fromScale(0.5, 0.5);
    u65.ImageColor3 = GOLD_BRIGHT;
    u65.ImageTransparency = 0.25;
    local ImageLabel9 = Instance.new("ImageLabel");
    ImageLabel9.Name = "MiniPass";
    ImageLabel9.BackgroundTransparency = 1;
    ImageLabel9.BorderSizePixel = 0;
    ImageLabel9.Image = AssetImages.Get(SpecialPassConfig.ICON_IMAGE);
    ImageLabel9.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel9.ScaleType = Enum.ScaleType.Fit;
    ImageLabel9.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel9.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel9.Size = UDim2.fromOffset(42, 42);
    ImageLabel9.ZIndex = 16;
    ImageLabel9.Parent = Frame15;
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "Header";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.BorderSizePixel = 0;
    TextLabel7.FontFace = FONT_BOLD;
    TextLabel7.Text = "DAILY SUPPLY CLAIMED";
    TextLabel7.TextColor3 = GOLD_BRIGHT;
    TextLabel7.TextStrokeTransparency = 1;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel7.ZIndex = 16;
    TextLabel7.Parent = Frame14;
    InventoryChrome.Shadow(TextLabel7);
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Sub";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.BorderSizePixel = 0;
    TextLabel8.FontFace = FONT_SEMI;
    TextLabel8.Text = "Fyrefly Special Pass";
    TextLabel8.TextColor3 = EMERALD;
    TextLabel8.TextStrokeTransparency = 1;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel8.ZIndex = 16;
    TextLabel8.Parent = Frame14;
    local u66 = makeGoldDivider(Frame14, "Divider", 16);
    local Frame16 = Instance.new("Frame");
    Frame16.Name = "RewardStage";
    Frame16.BackgroundTransparency = 1;
    Frame16.BorderSizePixel = 0;
    Frame16.ZIndex = 16;
    Frame16.Parent = Frame14;
    local ImageLabel10 = Instance.new("ImageLabel");
    ImageLabel10.Name = "RewardRays";
    ImageLabel10.BackgroundTransparency = 1;
    ImageLabel10.BorderSizePixel = 0;
    ImageLabel10.Image = AssetImages.Get("pet_orbit_ring.png");
    ImageLabel10.ImageColor3 = GOLD_BRIGHT;
    ImageLabel10.ImageTransparency = 0.34;
    ImageLabel10.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel10.ScaleType = Enum.ScaleType.Fit;
    ImageLabel10.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel10.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel10.ZIndex = 15;
    ImageLabel10.Parent = Frame16;
    local u67 = StarlightChrome.Box("ImageLabel", Frame16, "RewardTile", "frost", Color3_fromRGB_ret4, 0);
    u67.AnchorPoint = Vector2.new(0.5, 0.5);
    u67.Position = UDim2.fromScale(0.5, 0.5);
    u67.ZIndex = 16;
    local ChatFill3 = u67:FindFirstChild("ChatFill");

    if ChatFill3 then
        ChatFill3.ZIndex = 15;
    end;

    local Frame17 = Instance.new("Frame");
    Frame17.Name = "HeroLunarium";
    Frame17.BackgroundTransparency = 1;
    Frame17.BorderSizePixel = 0;
    Frame17.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame17.Position = UDim2.new(0.5, 0, 0.44, 0);
    Frame17.Size = UDim2.fromOffset(52, 52);
    Frame17.ZIndex = 17;
    Frame17.Parent = u67;
    drawLunariumIcon(Frame17, 18);
    local Frame18 = Instance.new("Frame");
    Frame18.Name = "AmountBanner";
    Frame18.BackgroundColor3 = Color3.fromRGB(6, 14, 24);
    Frame18.BackgroundTransparency = 0.16;
    Frame18.BorderSizePixel = 0;
    Frame18.AnchorPoint = Vector2.new(0.5, 1);
    Frame18.Position = UDim2.new(0.5, 0, 1, -StarlightChrome.RIM_BOTTOM);
    Frame18.Size = UDim2.new(1, -(StarlightChrome.RIM_LEFT + StarlightChrome.RIM_RIGHT), 0, 22);
    Frame18.ZIndex = 18;
    Frame18.Parent = u67;
    local TextLabel9 = Instance.new("TextLabel");
    TextLabel9.Name = "Amount";
    TextLabel9.BackgroundTransparency = 1;
    TextLabel9.BorderSizePixel = 0;
    TextLabel9.FontFace = FONT_BOLD;
    TextLabel9.Text = "+90";
    TextLabel9.TextColor3 = GOLD_BRIGHT;
    TextLabel9.TextStrokeTransparency = 1;
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel9.ZIndex = 19;
    TextLabel9.Parent = Frame18;
    InventoryChrome.Shadow(TextLabel9);
    TextLabel9.Size = UDim2.fromScale(1, 1);
    local Frame19 = Instance.new("Frame");
    Frame19.Name = "ClaimedInfo";
    Frame19.BackgroundTransparency = 1;
    Frame19.BorderSizePixel = 0;
    Frame19.ZIndex = 16;
    Frame19.Parent = Frame14;
    local TextLabel10 = Instance.new("TextLabel");
    TextLabel10.Name = "ItemName";
    TextLabel10.BackgroundTransparency = 1;
    TextLabel10.BorderSizePixel = 0;
    TextLabel10.FontFace = FONT_BOLD;
    TextLabel10.Text = "+90 Lunarium";
    TextLabel10.TextColor3 = Color3_new_ret;
    TextLabel10.TextStrokeTransparency = 1;
    TextLabel10.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel10.ZIndex = 17;
    TextLabel10.Parent = Frame19;
    InventoryChrome.Shadow(TextLabel10);
    local TextLabel11 = Instance.new("TextLabel");
    TextLabel11.Name = "Balance";
    TextLabel11.BackgroundTransparency = 1;
    TextLabel11.BorderSizePixel = 0;
    TextLabel11.FontFace = FONT_SEMI;
    TextLabel11.Text = "";
    TextLabel11.TextColor3 = Color3_fromRGB_ret9;
    TextLabel11.TextStrokeTransparency = 1;
    TextLabel11.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel11.ZIndex = 17;
    TextLabel11.Parent = Frame19;
    local Frame20 = Instance.new("Frame");
    Frame20.Name = "DurationWell";
    Frame20.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame20.BackgroundTransparency = 0;
    Frame20.BorderSizePixel = 0;
    Frame20.ZIndex = 16;
    Frame20.Parent = Frame19;
    local Frame21 = Instance.new("Frame");
    Frame21.Name = "Accent";
    Frame21.BackgroundColor3 = GOLD;
    Frame21.BorderSizePixel = 0;
    Frame21.Position = UDim2.fromOffset(0, 0);
    Frame21.Size = UDim2.new(0, 3, 1, 0);
    Frame21.ZIndex = 17;
    Frame21.Parent = Frame20;
    local TextLabel12 = Instance.new("TextLabel");
    TextLabel12.Name = "DurationText";
    TextLabel12.BackgroundTransparency = 1;
    TextLabel12.BorderSizePixel = 0;
    TextLabel12.FontFace = FONT_SEMI;
    TextLabel12.Text = "";
    TextLabel12.TextColor3 = Color3_fromRGB_ret6;
    TextLabel12.TextStrokeTransparency = 1;
    TextLabel12.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel12.ZIndex = 17;
    TextLabel12.Parent = Frame20;
    TextLabel12.TextWrapped = true;
    TextLabel12.Position = UDim2.fromOffset(10, 2);
    TextLabel12.Size = UDim2.new(1, -16, 1, -4);
    local u68, u69 = GameConsole.PixelButton(Frame14, "Continue", Color3_fromRGB_ret5);
    u68.Selectable = true;
    u68.ZIndex = 17;
    u69.FontFace = FONT_BOLD;
    u69.Text = "Continue";
    u69.ZIndex = 18;
    local CaptionShadow2 = u68:FindFirstChild("CaptionShadow");

    if CaptionShadow2 and CaptionShadow2:IsA("TextLabel") then
        CaptionShadow2.Visible = false;
    end;

    local TextLabel13 = Instance.new("TextLabel");
    TextLabel13.Name = "ContinueHint";
    TextLabel13.BackgroundTransparency = 1;
    TextLabel13.BorderSizePixel = 0;
    TextLabel13.FontFace = FONT_SEMI;
    TextLabel13.Text = "Tap anywhere to continue";
    TextLabel13.TextColor3 = Color3_fromRGB_ret7;
    TextLabel13.TextStrokeTransparency = 1;
    TextLabel13.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel13.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel13.ZIndex = 16;
    TextLabel13.Parent = Frame14;
    local u70 = false;
    local u71 = false;
    local u72 = false;
    local u73 = "arrival";
    local u74 = 0;
    local u75 = nil;
    local u76 = nil;
    local u77 = nil;
    local u78 = 0;
    local u79 = nil;
    local u80 = 0;
    local u81 = 0;
    local u82 = false;
    local u83 = false;
    local u84 = nil;
    local u85 = nil;
    local u86 = {};
    local u87 = nil;
    local u88 = nil;
    local u89 = nil;

    local function trackTween(p90: userdata) -- Line: 924
        -- upvalues: u86 (copy)
        table.insert(u86, p90);
        p90:Play();
    end;

    local function clearTweens() -- Line: 929
        -- upvalues: u86 (copy), u87 (ref)
        for _, v in ipairs(u86) do
            v:Cancel();
        end;

        table.clear(u86);

        if u87 then
            u87:Destroy();
            u87 = nil;
        end;
    end;

    local function remote() -- Line: 940
        -- upvalues: ReplicatedStorage (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Events");
        end;

        if Events and Events:IsA("RemoteEvent") then
            return Events;
        end;

        return nil;
    end;

    local function isBlocked() -- Line: 946
        -- upvalues: u47 (copy)
        return (u47:GetAttribute("WorldMenuOpen") == true or u47:GetAttribute("DialogOpen") == true) and true or u47:GetAttribute("StoreOpen") == true;
    end;

    local function stopAnim() -- Line: 952
        -- upvalues: u79 (ref), u85 (ref), clearTweens (copy), Frame6 (copy), UIScale (copy), Frame11 (copy), Frame12 (copy)
        if u79 then
            u79:Disconnect();
            u79 = nil;
        end;

        if u85 then
            task.cancel(u85);
            u85 = nil;
        end;

        clearTweens();
        Frame6.Position = UDim2.fromScale(0.5, 0.5);
        UIScale.Scale = 1;
        Frame11.Visible = false;
        Frame12.Visible = false;
        Frame12.BackgroundTransparency = 1;
    end;

    local function paintTimers() -- Line: 969
        -- upvalues: u75 (ref), TextLabel4 (copy), TextLabel12 (copy), formatHHMM (ref)
        local v91 = u75;

        if not v91 then
            TextLabel4.Text = "";
            TextLabel12.Text = "";

            return;
        end;

        local v92 = v91.nextResetAt - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v92);
        local string_format = string.format;
        local math_floor_ret = math.floor(v91.daysLeft);
        local math_max_ret2 = math.max(0, math_floor_ret);
        TextLabel4.Text = string_format("%s  |  Resets in %s", math_max_ret2 == 1 and "1 day remaining" or string.format("%d days remaining", math_max_ret2), formatHHMM(math_max_ret));

        if v91.daysLeft <= 0 then
            TextLabel12.Text = v91.policySubstituted and "Final day collected" or "Final day collected  |  Renew in Events";

            return;
        end;

        local string_format2 = string.format;
        local math_floor_ret2 = math.floor(v91.daysLeft);
        local math_max_ret3 = math.max(0, math_floor_ret2);
        TextLabel12.Text = string_format2("%s  |  Next supply in %s", math_max_ret3 == 1 and "1 day remaining" or string.format("%d days remaining", math_max_ret3), formatHHMM(math_max_ret));
    end;

    local function getViewport() -- Line: 987
        -- upvalues: ScreenGui (copy)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X >= 2 and AbsoluteSize.Y >= 2 then
            return AbsoluteSize;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            return workspace_CurrentCamera.ViewportSize;
        end;

        return Vector2.new(1280, 720);
    end;

    local function measure() -- Line: 996
        -- upvalues: DialogMotion (ref), u63 (copy), measure (copy), ScreenGui (copy), GuiService (ref), ImageButton (copy), Frame4 (copy), Frame5 (copy), ImageLabel2 (copy), ImageLabel3 (copy), ImageLabel4 (copy), ImageLabel5 (copy), u54 (copy), Frame6 (copy), Frame7 (copy), TextLabel (copy), TextLabel2 (copy), TextLabel4 (copy), TextLabel5 (copy), TextLabel6 (copy), u55 (copy), u56 (copy), Frame9 (copy), TextLabel3 (copy), u57 (copy), u58 (copy), Frame11 (copy), StarlightChrome (ref), Frame14 (copy), Frame15 (copy), Frame16 (copy), ImageLabel10 (copy), u67 (copy), Frame17 (copy), TextLabel9 (copy), TextLabel7 (copy), TextLabel8 (copy), u66 (copy), Frame19 (copy), TextLabel10 (copy), TextLabel11 (copy), TextLabel12 (copy), Frame20 (copy), u68 (copy), u69 (copy), TextLabel13 (copy), u65 (copy), ImageLabel9 (copy)
        if DialogMotion.DeferLayout(u63, measure) then
            return;
        end;

        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X < 2 or AbsoluteSize.Y < 2 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize = Vector2.new(1280, 720);
            end;
        end;

        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v93 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v93);
        local math_max_ret = math.max(0, math_round_ret);
        local math_max_ret2 = math.max(220, AbsoluteSize.Y - math_max_ret);
        local v94 = AbsoluteSize.Y < 420;
        local v95 = not v94 and AbsoluteSize.X < 600;
        ImageButton.Position = UDim2.new(1, -68, 0, math_max_ret + 8);

        if v94 then
            local math_clamp_ret = math.clamp(AbsoluteSize.X - 36, 400, 560);
            local math_clamp_ret2 = math.clamp(math_max_ret2 - 18, 232, 290);
            Frame4.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_round_ret2 = math.round(AbsoluteSize.X / 2);
            local math_max_ret3 = math.max(AbsoluteSize.Y / 2, math_max_ret + 8 + math_clamp_ret2 / 2);
            Frame4.Position = UDim2_fromOffset(math_round_ret2, (math.round(math_max_ret3)));
            Frame5.AnchorPoint = Vector2.new(0, 0.5);
            Frame5.Position = UDim2.new(0, 0, 0.5, 0);
            Frame5.Size = UDim2.fromOffset(166, 166);
            ImageLabel2.Size = UDim2.fromOffset(210, 210);
            ImageLabel3.Size = UDim2.fromOffset(180, 180);
            ImageLabel4.Size = UDim2.fromOffset(146, 146);
            ImageLabel5.Size = UDim2.fromOffset(112, 112);
            u54.Size = UDim2.fromOffset(102, 102);
            Frame6.Size = UDim2.fromOffset(82, 82);
            local math_max_ret4 = math.max(200, math_clamp_ret - 180);
            Frame7.Position = UDim2.fromOffset(180, 0);
            Frame7.Size = UDim2.fromOffset(math_max_ret4, math_clamp_ret2);
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextSize = 11;
            TextLabel.Position = UDim2.fromOffset(0, 6);
            TextLabel.Size = UDim2.fromOffset(math_max_ret4, 16);
            TextLabel2.TextSize = 20;
            TextLabel2.Position = UDim2.fromOffset(0, 22);
            TextLabel2.Size = UDim2.fromOffset(math_max_ret4, 26);
            u55.AnchorPoint = Vector2.new(0, 0);
            u55.Position = UDim2.fromOffset(0, 52);
            u55.Size = UDim2.fromOffset(math.min(math_max_ret4, 220), 8);
            u56.AnchorPoint = Vector2.new(0, 0);
            u56.Position = UDim2.fromOffset(0, 66);
            u56.Size = UDim2.fromOffset(math.min(math_max_ret4, 236), 44);
            Frame9.Size = UDim2.fromOffset(22, 22);
            TextLabel3.TextSize = 16;
            TextLabel4.TextSize = 12;
            TextLabel4.Position = UDim2.fromOffset(0, 116);
            TextLabel4.Size = UDim2.fromOffset(math_max_ret4, 20);
            TextLabel5.TextSize = 12;
            TextLabel5.Position = UDim2.fromOffset(0, 138);
            TextLabel5.Size = UDim2.fromOffset(math_max_ret4, 24);
            u57.AnchorPoint = Vector2.new(0, 1);
            u57.Position = UDim2.new(0, 0, 1, -26);
            u57.Size = UDim2.fromOffset(math.min(math_max_ret4, 248), 44);
            u58.TextSize = 15;
            TextLabel6.TextSize = 12;
            TextLabel6.Position = UDim2.new(0, 0, 1, -20);
            TextLabel6.Size = UDim2.fromOffset(math_max_ret4, 18);
        elseif v95 then
            local math_clamp_ret = math.clamp(AbsoluteSize.X - 24, 300, 360);
            local math_clamp_ret2 = math.clamp(math_max_ret2 - 36, 400, 468);
            Frame4.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_round_ret2 = math.round(AbsoluteSize.X / 2);
            local math_max_ret3 = math.max(AbsoluteSize.Y / 2, math_max_ret + 12 + math_clamp_ret2 / 2);
            Frame4.Position = UDim2_fromOffset(math_round_ret2, (math.round(math_max_ret3)));
            Frame5.AnchorPoint = Vector2.new(0.5, 0);
            Frame5.Position = UDim2.new(0.5, 0, 0, 0);
            Frame5.Size = UDim2.fromOffset(168, 168);
            ImageLabel2.Size = UDim2.fromOffset(240, 240);
            ImageLabel3.Size = UDim2.fromOffset(204, 204);
            ImageLabel4.Size = UDim2.fromOffset(154, 154);
            ImageLabel5.Size = UDim2.fromOffset(120, 120);
            u54.Size = UDim2.fromOffset(112, 112);
            Frame6.Size = UDim2.fromOffset(92, 92);
            Frame7.Position = UDim2.fromOffset(0, 174);
            Frame7.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2 - 168 - 6);
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.TextSize = 12;
            TextLabel.Position = UDim2.fromOffset(0, 0);
            TextLabel.Size = UDim2.fromOffset(math_clamp_ret, 18);
            TextLabel2.TextSize = 22;
            TextLabel2.Position = UDim2.fromOffset(0, 18);
            TextLabel2.Size = UDim2.fromOffset(math_clamp_ret, 28);
            u55.AnchorPoint = Vector2.new(0.5, 0);
            u55.Position = UDim2.new(0.5, 0, 0, 50);
            u55.Size = UDim2.fromOffset(math.min(math_clamp_ret - 36, 240), 10);
            u56.AnchorPoint = Vector2.new(0.5, 0);
            u56.Position = UDim2.new(0.5, 0, 0, 68);
            u56.Size = UDim2.fromOffset(math.min(math_clamp_ret - 12, 256), 46);
            Frame9.Size = UDim2.fromOffset(24, 24);
            TextLabel3.TextSize = 17;
            TextLabel4.TextSize = 13;
            TextLabel4.Position = UDim2.fromOffset(0, 122);
            TextLabel4.Size = UDim2.fromOffset(math_clamp_ret, 22);
            TextLabel5.TextSize = 12;
            TextLabel5.Position = UDim2.fromOffset(0, 146);
            TextLabel5.Size = UDim2.fromOffset(math_clamp_ret, 28);
            u57.AnchorPoint = Vector2.new(0.5, 1);
            u57.Position = UDim2.new(0.5, 0, 1, -28);
            u57.Size = UDim2.fromOffset(math.min(math_clamp_ret - 12, 276), 48);
            u58.TextSize = 16;
            TextLabel6.TextSize = 13;
            TextLabel6.Position = UDim2.new(0, 0, 1, -22);
            TextLabel6.Size = UDim2.fromOffset(math_clamp_ret, 20);
        else
            Frame4.Size = UDim2.fromOffset(460, 446);
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_round_ret2 = math.round(AbsoluteSize.X / 2);
            local math_max_ret3 = math.max(AbsoluteSize.Y / 2, math_max_ret + 14 + 223);
            Frame4.Position = UDim2_fromOffset(math_round_ret2, (math.round(math_max_ret3)));
            Frame5.AnchorPoint = Vector2.new(0.5, 0);
            Frame5.Position = UDim2.new(0.5, 0, 0, 0);
            Frame5.Size = UDim2.fromOffset(186, 186);
            ImageLabel2.Size = UDim2.fromOffset(290, 290);
            ImageLabel3.Size = UDim2.fromOffset(246, 246);
            ImageLabel4.Size = UDim2.fromOffset(172, 172);
            ImageLabel5.Size = UDim2.fromOffset(134, 134);
            u54.Size = UDim2.fromOffset(124, 124);
            Frame6.Size = UDim2.fromOffset(108, 108);
            Frame7.Position = UDim2.fromOffset(0, 194);
            Frame7.Size = UDim2.fromOffset(460, 252);
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.TextSize = 13;
            TextLabel.Position = UDim2.fromOffset(0, 0);
            TextLabel.Size = UDim2.fromOffset(460, 18);
            TextLabel2.TextSize = 26;
            TextLabel2.Position = UDim2.fromOffset(0, 20);
            TextLabel2.Size = UDim2.fromOffset(460, 32);
            u55.AnchorPoint = Vector2.new(0.5, 0);
            u55.Position = UDim2.new(0.5, 0, 0, 56);
            u55.Size = UDim2.fromOffset(280, 10);
            u56.AnchorPoint = Vector2.new(0.5, 0);
            u56.Position = UDim2.new(0.5, 0, 0, 74);
            u56.Size = UDim2.fromOffset(264, 48);
            Frame9.Size = UDim2.fromOffset(26, 26);
            TextLabel3.TextSize = 19;
            TextLabel4.TextSize = 14;
            TextLabel4.Position = UDim2.fromOffset(0, 130);
            TextLabel4.Size = UDim2.fromOffset(460, 22);
            TextLabel5.TextSize = 13;
            TextLabel5.Position = UDim2.fromOffset(0, 154);
            TextLabel5.Size = UDim2.fromOffset(460, 28);
            u57.AnchorPoint = Vector2.new(0.5, 1);
            u57.Position = UDim2.new(0.5, 0, 1, -30);
            u57.Size = UDim2.fromOffset(280, 48);
            u58.TextSize = 16;
            TextLabel6.TextSize = 13;
            TextLabel6.Position = UDim2.new(0, 0, 1, -22);
            TextLabel6.Size = UDim2.fromOffset(460, 20);
        end;

        local v96, v97;

        if v94 then
            v96 = Frame4.Position.X.Offset - Frame4.Size.X.Offset / 2 + 83;
            v97 = Frame4.Position.Y.Offset;
        else
            v96 = Frame4.Position.X.Offset;
            v97 = Frame4.Position.Y.Offset - Frame4.Size.Y.Offset / 2 + Frame5.Size.Y.Offset / 2;
        end;

        Frame11.Position = UDim2.fromOffset(math.round(v96), (math.round(v97)));
        local v98, v99, v100, v101;

        if v94 then
            v98 = math.clamp(AbsoluteSize.X - 36, 400, 540);
            v99 = math.clamp(math_max_ret2 - 22, 248, 290);
            v100 = 14;
            v101 = 10;
        elseif v95 then
            v98 = math.clamp(AbsoluteSize.X - 28, 304, 356);
            v99 = math.clamp(math_max_ret2 - 36, 408, 448);
            v100 = 14;
            v101 = 12;
        else
            v98 = 452;
            v99 = 444;
            v100 = 18;
            v101 = 14;
        end;

        u63.Size = UDim2.fromOffset(v98, v99);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret2 = math.round(AbsoluteSize.X / 2);
        local math_max_ret3 = math.max(AbsoluteSize.Y / 2, math_max_ret + 10 + v99 / 2);
        u63.Position = UDim2_fromOffset(math_round_ret2, (math.round(math_max_ret3)));
        local v102 = v98 - StarlightChrome.RIM_LEFT - StarlightChrome.RIM_RIGHT - v100 * 2;
        local v103 = v99 - StarlightChrome.RIM_TOP - StarlightChrome.RIM_BOTTOM - v101 * 2;
        Frame14.Position = UDim2.fromOffset(StarlightChrome.RIM_LEFT + v100, StarlightChrome.RIM_TOP + v101);
        Frame14.Size = UDim2.fromOffset(v102, v103);

        if v94 then
            Frame15.Visible = false;
            Frame16.AnchorPoint = Vector2.new(0, 0.5);
            Frame16.Position = UDim2.new(0, 0, 0.5, 0);
            Frame16.Size = UDim2.fromOffset(132, 132);
            ImageLabel10.Size = UDim2.fromOffset(156, 156);
            u67.Size = UDim2.fromOffset(96, 96);
            Frame17.Size = UDim2.fromOffset(48, 48);
            TextLabel9.TextSize = 15;
            local math_max_ret4 = math.max(180, v102 - 146);
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextSize = 18;
            TextLabel7.Position = UDim2.fromOffset(146, 2);
            TextLabel7.Size = UDim2.fromOffset(math_max_ret4, 24);
            TextLabel8.TextSize = 12;
            TextLabel8.Position = UDim2.fromOffset(146, 25);
            TextLabel8.Size = UDim2.fromOffset(math_max_ret4, 16);
            u66.AnchorPoint = Vector2.new(0, 0);
            u66.Position = UDim2.fromOffset(146, 45);
            u66.Size = UDim2.fromOffset(math.min(math_max_ret4, 200), 8);
            Frame19.Position = UDim2.fromOffset(146, 58);
            Frame19.Size = UDim2.fromOffset(math_max_ret4, v103 - 122);
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.TextSize = 17;
            TextLabel10.Position = UDim2.fromOffset(0, 0);
            TextLabel10.Size = UDim2.fromOffset(math_max_ret4, 22);
            TextLabel11.TextSize = 13;
            TextLabel11.Position = UDim2.fromOffset(0, 23);
            TextLabel11.Size = UDim2.fromOffset(math_max_ret4, 18);
            Frame20.Position = UDim2.fromOffset(0, 46);
            Frame20.Size = UDim2.fromOffset(math_max_ret4, 34);
            TextLabel12.TextSize = 12;
            u68.AnchorPoint = Vector2.new(0, 1);
            u68.Position = UDim2.new(0, 146, 1, -20);
            u68.Size = UDim2.fromOffset(math.min(math_max_ret4, 220), 44);
            u69.TextSize = 15;
            TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel13.TextSize = 11;
            TextLabel13.Position = UDim2.new(0, 146, 1, -16);
            TextLabel13.Size = UDim2.fromOffset(math_max_ret4, 16);

            return;
        end;

        Frame15.Visible = true;
        local v104 = v95 and 46 or 52;
        Frame15.AnchorPoint = Vector2.new(0.5, 0);
        Frame15.Position = UDim2.new(0.5, 0, 0, 0);
        Frame15.Size = UDim2.fromOffset(v104, v104);
        u65.Size = UDim2.fromOffset(v104 + 14, v104 + 14);
        ImageLabel9.Size = UDim2.fromOffset(v104 - 6, v104 - 6);
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel8.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel7.TextSize = v95 and 19 or 22;
        TextLabel7.Position = UDim2.fromOffset(0, v104 + 2);
        TextLabel7.Size = UDim2.fromOffset(v102, 26);
        TextLabel8.TextSize = v95 and 12 or 13;
        TextLabel8.Position = UDim2.fromOffset(0, v104 + 28);
        TextLabel8.Size = UDim2.fromOffset(v102, 18);
        u66.AnchorPoint = Vector2.new(0.5, 0);
        u66.Position = UDim2.new(0.5, 0, 0, v104 + 49);
        u66.Size = UDim2.fromOffset(math.min(v102 - 24, 240), 8);
        local v105 = v95 and 88 or 98;
        local v106 = v105 + 16;
        Frame16.AnchorPoint = Vector2.new(0.5, 0);
        Frame16.Position = UDim2.new(0.5, 0, 0, v104 + 60);
        Frame16.Size = UDim2.fromOffset(v106, v106);
        ImageLabel10.Size = UDim2.fromOffset(v106 + 54, v106 + 54);
        u67.Size = UDim2.fromOffset(v105, v105);
        Frame17.Size = UDim2.fromOffset(v95 and 48 or 54, v95 and 48 or 54);
        TextLabel9.TextSize = v95 and 15 or 16;
        local v107 = v104 + 60 + v106 + 2;
        Frame19.Position = UDim2.fromOffset(0, v107);
        Frame19.Size = UDim2.fromOffset(v102, (math.max(82, v103 - v107 - 74)));
        TextLabel10.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel11.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel12.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel10.TextSize = v95 and 17 or 19;
        TextLabel10.Position = UDim2.fromOffset(0, 0);
        TextLabel10.Size = UDim2.fromOffset(v102, 22);
        TextLabel11.TextSize = v95 and 13 or 14;
        TextLabel11.Position = UDim2.fromOffset(0, 23);
        TextLabel11.Size = UDim2.fromOffset(v102, 19);
        Frame20.Position = UDim2.fromOffset(0, 48);
        Frame20.Size = UDim2.fromOffset(v102, 34);
        TextLabel12.TextSize = v95 and 12 or 13;
        u68.AnchorPoint = Vector2.new(0.5, 1);
        u68.Position = UDim2.new(0.5, 0, 1, -22);
        u68.Size = UDim2.fromOffset(math.min(v102, 250), 46);
        u69.TextSize = 15;
        TextLabel13.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel13.TextSize = 12;
        TextLabel13.Position = UDim2.new(0, 0, 1, -18);
        TextLabel13.Size = UDim2.fromOffset(v102, 18);
    end;

    local function enterClaimedPhase(p108: table, p109: number, p110: number?, p111: boolean, p112: string?) -- Line: 1374
        -- upvalues: u73 (ref), u75 (ref), u84 (ref), u88 (ref), SpecialPassConfig (ref), Frame4 (copy), Frame11 (copy), Frame12 (copy), ImageButton (copy), drawLunariumIcon (ref), Frame17 (copy), TextLabel7 (copy), TextLabel8 (copy), Color3_fromRGB_ret6 (ref), TextLabel10 (copy), formatComma (ref), EMERALD (ref), TextLabel11 (copy), paintTimers (copy), u63 (copy), measure (copy), GameAudio (ref), GuiService (ref), TextLabel9 (copy), DialogMotion (ref), GameConsole (ref), u67 (copy), u87 (ref), u70 (ref), TweenService (ref), u86 (copy), UserInputService (ref), u68 (copy)
        u73 = "claimed";
        u75 = p108;
        u84 = nil;
        local Today = SpecialPassConfig.Today;
        local ServerTimeNow = workspace:GetServerTimeNow();
        u88 = Today((math.floor(ServerTimeNow)));
        Frame4.Visible = false;
        Frame11.Visible = false;
        Frame12.Visible = false;
        Frame12.BackgroundTransparency = 1;
        ImageButton.Visible = false;
        local v113 = p108.policySubstituted == true;
        local v114 = p108 and p108.policySubstituted and "Gems" or "Lunarium";
        drawLunariumIcon(Frame17, 18, v113);

        if p111 then
            TextLabel7.Text = "ALREADY COLLECTED TODAY";
            TextLabel8.Text = "Come back after 00:00 UTC!";
            TextLabel8.TextColor3 = Color3_fromRGB_ret6;
            TextLabel10.Text = string.format("+%s %s Claimed", formatComma(p109), v114);
        else
            TextLabel7.Text = "DAILY SUPPLY CLAIMED";
            TextLabel8.Text = not v113 and "Fyrefly Special Pass" or string.format("Regional Substitute (%d Lunarium)", p108.dailyLunarium);
            TextLabel8.TextColor3 = EMERALD;
            TextLabel10.Text = string.format("+%s %s", formatComma(p109), v114);
        end;

        if typeof(p110) == "number" then
            TextLabel11.Text = string.format("Balance: %s %s", formatComma(p110), v114);
            TextLabel11.Visible = true;
        elseif typeof(p112) == "string" and p112 ~= "" then
            TextLabel11.Text = p112;
            TextLabel11.Visible = true;
        else
            TextLabel11.Visible = false;
        end;

        paintTimers();
        u63.Visible = true;
        measure();

        if p111 then
            GameAudio.Play("Click");
        else
            GameAudio.Play("TitlePlay", nil, 0.9);
            GameAudio.Play("GemPickup", nil, 0.85);
        end;

        if GuiService.ReducedMotionEnabled then
            TextLabel9.Text = "+" .. formatComma(p109);
        else
            DialogMotion.Open(u63, {
                shade = nil
            });
            GameConsole.Pop(u67, 1.16);

            if u87 then
                u87:Destroy();
            end;

            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 0;
            u87 = NumberValue;
            TextLabel9.Text = "+0";
            NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 1443
                -- upvalues: u70 (ref), u73 (ref), TextLabel9 (ref), formatComma (ref), NumberValue (copy)
                if u70 and u73 == "claimed" then
                    TextLabel9.Text = "+" .. formatComma((math.round(NumberValue.Value)));
                end;
            end);
            local v115 = TweenService:Create(NumberValue, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Value = p109
            });
            table.insert(u86, v115);
            v115:Play();
        end;

        if UserInputService.GamepadEnabled then
            GuiService.SelectedObject = u68;
        end;
    end;

    local function triggerBurstFX() -- Line: 1459
        -- upvalues: GuiService (ref), GameAudio (ref), Frame12 (copy), Color3_fromRGB_ret8 (ref), TweenService (ref), u86 (copy), Frame11 (copy), ImageLabel7 (copy), ImageLabel8 (copy), u59 (copy), UIScale (copy)
        if GuiService.ReducedMotionEnabled then
            return;
        end;

        GameAudio.Play("TitlePlay", nil, 0.72);
        Frame12.Visible = true;
        Frame12.BackgroundColor3 = Color3_fromRGB_ret8;
        Frame12.BackgroundTransparency = 0.24;
        local v116 = TweenService:Create(Frame12, TweenInfo.new(0.46, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        });
        table.insert(u86, v116);
        v116:Play();
        Frame11.Visible = true;
        ImageLabel7.Size = UDim2.fromOffset(76, 76);
        ImageLabel7.ImageTransparency = 0.05;
        ImageLabel7.Rotation = 0;
        local v117 = TweenService:Create(ImageLabel7, TweenInfo.new(0.52, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            ImageTransparency = 1,
            Rotation = 90,
            Size = UDim2.fromOffset(390, 390)
        });
        table.insert(u86, v117);
        v117:Play();
        ImageLabel8.Size = UDim2.fromOffset(60, 60);
        ImageLabel8.ImageTransparency = 0.12;
        ImageLabel8.Rotation = 25;
        local v118 = TweenService:Create(ImageLabel8, TweenInfo.new(0.58, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            ImageTransparency = 1,
            Rotation = -85,
            Size = UDim2.fromOffset(340, 340)
        });
        table.insert(u86, v118);
        v118:Play();

        for _, v in ipairs(u59) do
            v.img.Position = UDim2.fromOffset(0, 0);
            v.img.Size = UDim2.fromOffset(v.size, v.size);
            v.img.ImageTransparency = 0;
            v.img.Rotation = 0;
            local v119 = math.cos(v.angle) * v.dist;
            local math_round_ret = math.round(v119);
            local v120 = math.sin(v.angle) * v.dist;
            local math_round_ret2 = math.round(v120);
            local img = v.img;
            local TweenInfo_new_ret = TweenInfo.new(0.56, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
            local v121 = {
                ImageTransparency = 1,
                Position = UDim2.fromOffset(math_round_ret, math_round_ret2),
                Rotation = v.spin
            };
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_round_ret3 = math.round(v.size * 0.4);
            local math_max_ret = math.max(4, math_round_ret3);
            local math_round_ret4 = math.round(v.size * 0.4);
            v121.Size = UDim2_fromOffset(math_max_ret, (math.max(4, math_round_ret4)));
            local v122 = TweenService:Create(img, TweenInfo_new_ret, v121);
            table.insert(u86, v122);
            v122:Play();
        end;

        local v123 = TweenService:Create(UIScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1.24
        });
        table.insert(u86, v123);
        v123:Play();
    end;

    local function startAnim() -- Line: 1515
        -- upvalues: stopAnim (copy), u80 (ref), u79 (ref), RunService (ref), u70 (ref), GuiService (ref), u49 (copy), u73 (ref), u64 (copy), u51 (copy), ImageLabel2 (copy), ImageLabel3 (copy), ImageLabel4 (copy), ImageLabel5 (copy), u54 (copy), Frame6 (copy), TextLabel6 (copy), u81 (ref), u82 (ref), triggerBurstFX (copy), u83 (ref), u84 (ref), enterClaimedPhase (copy), ImageLabel10 (copy), u65 (copy), TextLabel13 (copy), u85 (ref), ScreenGui (copy), paintTimers (copy)
        stopAnim();
        u80 = 0;
        u79 = RunService.RenderStepped:Connect(function(p124: number) -- Line: 1518
            -- upvalues: u70 (ref), u80 (ref), GuiService (ref), u49 (ref), u73 (ref), u64 (ref), u51 (ref), ImageLabel2 (ref), ImageLabel3 (ref), ImageLabel4 (ref), ImageLabel5 (ref), u54 (ref), Frame6 (ref), TextLabel6 (ref), u81 (ref), u82 (ref), triggerBurstFX (ref), u83 (ref), u84 (ref), enterClaimedPhase (ref), ImageLabel10 (ref), u65 (ref), TextLabel13 (ref)
            if not u70 then
                return;
            end;

            u80 = u80 + p124;
            local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;

            if u49 then
                u49(u80);
            end;

            if u73 == "claimed" and u64 then
                u64(u80);
            end;

            if ReducedMotionEnabled then
                if u73 == "igniting" then
                    u83 = true;
                    local v125 = u84;

                    if v125 and (v125.ok or v125.alreadyClaimed) then
                        enterClaimedPhase(v125.state, v125.amount, v125.balance, v125.alreadyClaimed, v125.message);
                    end;
                end;
            else
                for _, v in ipairs(u51) do
                    local v126 = (v.yFrac - u80 * v.speed) % 1;
                    local v127 = v.xFrac + math.sin(u80 * 1.4 + v.phase) * v.driftAmp;
                    v.img.Position = UDim2.fromScale(v127, v126);
                    local v128 = math.sin(u80 * 3.1 + v.phase) * 0.5 + 0.5;
                    v.img.ImageTransparency = math.clamp(v.baseAlpha + (1 - v128) * 0.36, 0.1, 0.94);
                end;

                if u73 == "arrival" then
                    ImageLabel2.Rotation = u80 * 9 % 360;
                    ImageLabel3.Rotation = -u80 * 13 % 360;
                    ImageLabel4.Rotation = u80 * 24 % 360;
                    ImageLabel5.Rotation = -u80 * 38 % 360;
                    u54.ImageTransparency = math.sin(u80 * 2.2) * 0.14 + 0.22;
                    local v129 = math.sin(u80 * 2.5) * 4;
                    local math_round_ret = math.round(v129);
                    Frame6.Position = UDim2.new(0.5, 0, 0.5, math_round_ret);
                    TextLabel6.TextTransparency = (math.sin(u80 * 3.6) * 0.5 + 0.5) * 0.34 + 0.18;

                    return;
                end;

                if u73 == "igniting" then
                    u81 = u81 + p124;
                    local v130 = u81 < 0.22 and 280 or 160;
                    ImageLabel2.Rotation = (ImageLabel2.Rotation + p124 * 65) % 360;
                    ImageLabel3.Rotation = (ImageLabel3.Rotation - p124 * 85) % 360;
                    ImageLabel4.Rotation = (ImageLabel4.Rotation + p124 * v130) % 360;
                    ImageLabel5.Rotation = (ImageLabel5.Rotation - p124 * (v130 * 1.35)) % 360;

                    if not u82 and u81 >= 0.22 then
                        u82 = true;
                        triggerBurstFX();
                    end;

                    if not u83 and u81 >= 0.72 then
                        u83 = true;
                        local v131 = u84;

                        if v131 and (v131.ok or v131.alreadyClaimed) then
                            enterClaimedPhase(v131.state, v131.amount, v131.balance, v131.alreadyClaimed, v131.message);
                        end;
                    end;
                elseif u73 == "claimed" then
                    ImageLabel10.Rotation = u80 * 14 % 360;
                    u65.Rotation = u80 * 18 % 360;
                    TextLabel13.TextTransparency = (math.sin(u80 * 3.4) * 0.5 + 0.5) * 0.34 + 0.18;
                end;
            end;
        end);
        u85 = task.spawn(function() -- Line: 1588
            -- upvalues: u70 (ref), ScreenGui (ref), paintTimers (ref)
            while u70 and ScreenGui.Parent do
                paintTimers();
                task.wait(1);
            end;
        end);
    end;

    local function closePopup(p132: boolean?) -- Line: 1596
        -- upvalues: u70 (ref), u71 (ref), u73 (ref), u89 (ref), SpecialPassConfig (ref), stopAnim (copy), GameAudio (ref), ScreenGui (copy), Frame4 (copy), u63 (copy), GuiService (ref), u72 (ref), u47 (copy), DialogMotion (ref), Frame (copy), TweenService (ref), u86 (copy)
        if not u70 or u71 then
            return;
        end;

        if p132 and u73 == "arrival" then
            local Today = SpecialPassConfig.Today;
            local ServerTimeNow = workspace:GetServerTimeNow();
            u89 = Today((math.floor(ServerTimeNow)));
        end;

        u71 = true;
        stopAnim();
        GameAudio.Play("DialogClose");

        local function finish() -- Line: 1607
            -- upvalues: u71 (ref), u70 (ref), ScreenGui (ref), Frame4 (ref), u63 (ref), GuiService (ref), u72 (ref), u47 (ref)
            if not u71 then
                return;
            end;

            u71 = false;
            u70 = false;
            ScreenGui.Enabled = false;
            Frame4.Visible = false;
            u63.Visible = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            if u72 and u47:GetAttribute("DialogVisible") ~= true then
                u47:SetAttribute("DialogOpen", nil);
            end;

            u72 = false;
        end;

        if u73 == "claimed" and u63.Visible then
            DialogMotion.Close(u63, {
                shade = Frame
            }, finish);

            return;
        end;

        if GuiService.ReducedMotionEnabled then
            finish();

            return;
        end;

        local v133 = TweenService:Create(Frame, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            BackgroundTransparency = 1
        });
        v133.Completed:Once(finish);
        table.insert(u86, v133);
        v133:Play();
    end;

    local function beginClaim() -- Line: 1638
        -- upvalues: u70 (ref), u71 (ref), u73 (ref), u81 (ref), u82 (ref), u83 (ref), GuiService (ref), u84 (ref), u74 (ref), TextLabel5 (copy), ImageButton (copy), u58 (copy), TextLabel6 (copy), GameAudio (ref), TweenService (ref), UIScale (copy), u86 (copy), u76 (ref), enterClaimedPhase (copy), ReplicatedStorage (ref), u75 (ref), buildState (ref), u48 (copy), formatComma (ref), SpecialPassConfig (ref), Color3_fromRGB_ret10 (ref)
        if not (u70 and (not u71 and u73 == "arrival")) then
            return;
        end;

        u73 = "igniting";
        u81 = 0;
        u82 = false;
        u83 = GuiService.ReducedMotionEnabled;
        u84 = nil;
        u74 = u74 + 1;
        local u134 = u74;
        TextLabel5.Visible = false;
        ImageButton.Visible = false;
        u58.Text = "Claiming...";
        TextLabel6.Text = "Channeling Starlight...";
        GameAudio.Play("TitleLogo", nil, 0.92);

        if not GuiService.ReducedMotionEnabled then
            local v135 = TweenService:Create(UIScale, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Scale = 0.82
            });
            table.insert(u86, v135);
            v135:Play();
        end;

        local v136 = u76;

        if v136 then
            u76 = nil;

            if u83 then
                enterClaimedPhase(v136.state, v136.amount, v136.balance, false, nil);

                return;
            end;

            u84 = {
                ok = true,
                alreadyClaimed = false,
                message = nil,
                state = v136.state,
                amount = v136.amount,
                balance = v136.balance
            };

            return;
        end;

        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Events");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            Events = nil;
        end;

        if Events then
            Events:FireServer("ClaimSpecialPass");
            task.delay(15, function() -- Line: 1697
                -- upvalues: u73 (ref), u74 (ref), u134 (copy), u70 (ref), u84 (ref), UIScale (ref), ImageButton (ref), u75 (ref), buildState (ref), u48 (ref), u58 (ref), formatComma (ref), SpecialPassConfig (ref), TextLabel6 (ref), TextLabel5 (ref), Color3_fromRGB_ret10 (ref)
                if u73 == "igniting" and (u74 == u134 and u70) then
                    u73 = "arrival";
                    u84 = nil;
                    UIScale.Scale = 1;
                    ImageButton.Visible = true;
                    local v137 = u75 or buildState(u48, nil);
                    local string_format = string.format;
                    local v138;

                    if v137.policySubstituted then
                        v138 = v137.dailyGemsSubstitute or math.floor(SpecialPassConfig.DAILY_LUNARIUM * 12.5);
                    else
                        v138 = v137.dailyLunarium;
                    end;

                    u58.Text = string_format("Claim +%s %s", formatComma(v138), v137 and v137.policySubstituted and "Gems" or "Lunarium");
                    TextLabel6.Text = "Tap anywhere to claim";
                    TextLabel5.Text = "Request timed out. Tap to try again.";
                    TextLabel5.TextColor3 = Color3_fromRGB_ret10;
                    TextLabel5.Visible = true;
                end;
            end);

            return;
        end;

        u73 = "arrival";
        UIScale.Scale = 1;
        ImageButton.Visible = true;
        local v139 = u75 or buildState(u48, nil);
        local string_format = string.format;
        local v140;

        if v139.policySubstituted then
            v140 = v139.dailyGemsSubstitute or math.floor(SpecialPassConfig.DAILY_LUNARIUM * 12.5);
        else
            v140 = v139.dailyLunarium;
        end;

        u58.Text = string_format("Claim +%s %s", formatComma(v140), v139 and v139.policySubstituted and "Gems" or "Lunarium");
        TextLabel6.Text = "Tap anywhere to claim";
        TextLabel5.Text = "Connection unavailable. Please try again.";
        TextLabel5.TextColor3 = Color3_fromRGB_ret10;
        TextLabel5.Visible = true;
    end;

    local function canShowForPolicy(p141: table?) -- Line: 1713
        -- upvalues: PlayerPolicy (ref), u48 (copy), SpecialPassConfig (ref)
        if not PlayerPolicy.IsPaidRandomRestricted(u48) then
            return true;
        end;

        if not PlayerPolicy.IsLoaded(u48) then
            return false;
        end;

        if p141 then
            if p141.autoClaimed == true then
                return true;
            end;

            if typeof(p141.state) == "table" then
                p141 = p141.state;
            end;

            if typeof(p141) == "table" and p141.active == true then
                return true;
            end;
        end;

        local Today = SpecialPassConfig.Today;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v142 = Today((math.floor(ServerTimeNow)));
        local v143 = SpecialPassConfig.Parse(u48:GetAttribute(SpecialPassConfig.ATTRIBUTE));

        return SpecialPassConfig.IsActive(v143, v142);
    end;

    local function openWithState(p144: table?, p145: boolean, p146: boolean) -- Line: 1734
        -- upvalues: canShowForPolicy (copy), u77 (ref), SpecialPassConfig (ref), u88 (ref), u89 (ref), u70 (ref), u71 (ref), u47 (copy), buildState (ref), u48 (copy), u84 (ref), u75 (ref), u76 (ref), u73 (ref), ScreenGui (copy), Frame (copy), GuiService (ref), Frame4 (copy), u63 (copy), Frame11 (copy), Frame12 (copy), ImageButton (copy), drawLunariumIcon (ref), Frame9 (copy), Frame17 (copy), TextLabel (copy), TextLabel2 (copy), TextLabel3 (copy), formatComma (ref), u58 (copy), TextLabel6 (copy), TextLabel5 (copy), u72 (ref), paintTimers (copy), measure (copy), startAnim (copy), GameAudio (ref), TweenService (ref), u86 (copy), UIScale (copy), UserInputService (ref), u57 (copy)
        if not canShowForPolicy(p144) then
            u77 = nil;

            return;
        end;

        local Today = SpecialPassConfig.Today;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v147 = Today((math.floor(ServerTimeNow)));

        if p146 and (u88 == v147 or u89 == v147) then
            return;
        end;

        if u70 and not u71 then
            return;
        end;

        if p145 and (u47:GetAttribute("WorldMenuOpen") == true or u47:GetAttribute("DialogOpen") == true or u47:GetAttribute("StoreOpen") == true) then
            u77 = p144 or {};

            return;
        end;

        local v148;

        if p144 == nil then
            v148 = false;
        else
            v148 = p144.autoClaimed == true;
        end;

        local v149;

        if v148 and typeof(p144.state) == "table" then
            v149 = p144.state;
        else
            v149 = p144;
        end;

        local v150 = buildState(u48, v149);

        if p146 and not (v148 or v150.canClaim) then
            u77 = nil;

            return;
        end;

        u77 = nil;
        u84 = nil;
        u75 = v150;
        local v151;

        if v150.policySubstituted then
            v151 = v150.dailyGemsSubstitute or math.floor(SpecialPassConfig.DAILY_LUNARIUM * 12.5);
        else
            v151 = v150.dailyLunarium;
        end;

        local v152 = v150 and v150.policySubstituted and "Gems" or "Lunarium";
        local v153 = v150.policySubstituted == true;

        if v148 and p144 then
            local v154;

            if typeof(p144.amount) == "number" then
                v154 = p144.amount;
            else
                v154 = v151;
            end;

            local v155;

            if typeof(p144.balance) == "number" then
                v155 = p144.balance;
            else
                v155 = nil;
            end;

            u76 = {
                state = v150,
                amount = v154,
                balance = v155
            };
            u88 = v147;
        else
            u76 = nil;
        end;

        u73 = "arrival";
        u70 = true;
        u71 = false;
        ScreenGui.Enabled = true;
        Frame.Visible = true;
        Frame.BackgroundTransparency = GuiService.ReducedMotionEnabled and 0.14 or 1;
        Frame4.Visible = true;
        u63.Visible = false;
        Frame11.Visible = false;
        Frame12.Visible = false;
        Frame12.BackgroundTransparency = 1;
        ImageButton.Visible = true;
        drawLunariumIcon(Frame9, 14, v153);
        drawLunariumIcon(Frame17, 18, v153);
        TextLabel.Text = v153 and "REGIONAL PASS SUBSTITUTE" or "DAILY STARLIGHT SUPPLY";
        TextLabel2.Text = "FYREFLY SPECIAL PASS";
        TextLabel3.Text = string.format("+%s %s", formatComma(v151), v152);
        u58.Text = string.format("Claim +%s %s", formatComma(v151), v152);
        TextLabel6.Text = "Tap anywhere to claim";
        TextLabel5.Text = "";
        TextLabel5.Visible = false;

        if u47:GetAttribute("DialogOpen") ~= true then
            u72 = true;
            u47:SetAttribute("DialogOpen", true);
        end;

        paintTimers();
        measure();
        startAnim();
        GameAudio.Play("TitleFirstLight", nil, 0.95);

        if not GuiService.ReducedMotionEnabled then
            local v156 = TweenService:Create(Frame, TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                BackgroundTransparency = 0.14
            });
            table.insert(u86, v156);
            v156:Play();
            UIScale.Scale = 0.62;
            local v157 = TweenService:Create(UIScale, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            });
            table.insert(u86, v157);
            v157:Play();
        end;

        if UserInputService.GamepadEnabled then
            GuiService.SelectedObject = u57;
        end;
    end;

    local function tryFlushPending() -- Line: 1825
        -- upvalues: u77 (ref), u70 (ref), canShowForPolicy (copy), u47 (copy), u78 (ref), openWithState (copy)
        if not u77 or u70 then
            return;
        end;

        if not canShowForPolicy(u77) then
            u77 = nil;

            return;
        end;

        if (u47:GetAttribute("WorldMenuOpen") == true or u47:GetAttribute("DialogOpen") == true) and true or u47:GetAttribute("StoreOpen") == true then
            return;
        end;

        u78 = u78 + 1;
        local u158 = u78;
        task.delay(0.25, function() -- Line: 1838
            -- upvalues: u158 (copy), u78 (ref), u77 (ref), u70 (ref), canShowForPolicy (ref), u47 (ref), openWithState (ref)
            if u158 ~= u78 or (not u77 or u70) then
                return;
            end;

            if not canShowForPolicy(u77) then
                u77 = nil;

                return;
            end;

            if (u47:GetAttribute("WorldMenuOpen") == true or u47:GetAttribute("DialogOpen") == true) and true or u47:GetAttribute("StoreOpen") == true then
                return;
            end;

            local v159 = u77;
            u77 = nil;
            openWithState(v159, false, true);
        end);
    end;

    u57.Activated:Connect(function() -- Line: 1856
        -- upvalues: beginClaim (copy)
        beginClaim();
    end);
    u68.Activated:Connect(function() -- Line: 1860
        -- upvalues: u73 (ref), GameAudio (ref), closePopup (copy)
        if u73 == "claimed" then
            GameAudio.Play("Click");
            closePopup(false);
        end;
    end);
    ImageButton.Activated:Connect(function() -- Line: 1867
        -- upvalues: u73 (ref), GameAudio (ref), closePopup (copy)
        if u73 == "arrival" then
            GameAudio.Play("Click");
            closePopup(true);
        end;
    end);

    local function isInsideGui(p160: userdata, p161) -- Line: 1874
        if not p160.Visible then
            return false;
        end;

        local AbsolutePosition = p160.AbsolutePosition;
        local AbsoluteSize = p160.AbsoluteSize;
        local v162;

        if p161.X >= AbsolutePosition.X and (p161.Y >= AbsolutePosition.Y and p161.X <= AbsolutePosition.X + AbsoluteSize.X) then
            v162 = p161.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
        else
            v162 = false;
        end;

        return v162;
    end;

    Frame.InputBegan:Connect(function(p163: userdata) -- Line: 1884
        -- upvalues: u70 (ref), u71 (ref), u73 (ref), ImageButton (copy), u57 (copy), beginClaim (copy), u68 (copy), closePopup (copy)
        if not (u70 and (not u71 and u73 ~= "igniting")) then
            return;
        end;

        local UserInputType = p163.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p163.Position.X, p163.Position.Y);

        if u73 ~= "arrival" then
            if u73 == "claimed" then
                local v164 = u68;
                local v165;

                if v164.Visible then
                    local AbsolutePosition = v164.AbsolutePosition;
                    local AbsoluteSize = v164.AbsoluteSize;

                    if Vector2_new_ret.X >= AbsolutePosition.X and (Vector2_new_ret.Y >= AbsolutePosition.Y and Vector2_new_ret.X <= AbsolutePosition.X + AbsoluteSize.X) then
                        v165 = Vector2_new_ret.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
                    else
                        v165 = false;
                    end;
                else
                    v165 = false;
                end;

                if v165 then
                    return;
                end;

                closePopup(false);
            end;

            return;
        end;

        local v166 = ImageButton;
        local v167;

        if v166.Visible then
            local AbsolutePosition = v166.AbsolutePosition;
            local AbsoluteSize = v166.AbsoluteSize;

            if Vector2_new_ret.X >= AbsolutePosition.X and (Vector2_new_ret.Y >= AbsolutePosition.Y and Vector2_new_ret.X <= AbsolutePosition.X + AbsoluteSize.X) then
                v167 = Vector2_new_ret.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
            else
                v167 = false;
            end;
        else
            v167 = false;
        end;

        if not v167 then
            local v168 = u57;
            local v169;

            if v168.Visible then
                local AbsolutePosition = v168.AbsolutePosition;
                local AbsoluteSize = v168.AbsoluteSize;

                if Vector2_new_ret.X >= AbsolutePosition.X and (Vector2_new_ret.Y >= AbsolutePosition.Y and Vector2_new_ret.X <= AbsolutePosition.X + AbsoluteSize.X) then
                    v169 = Vector2_new_ret.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
                else
                    v169 = false;
                end;
            else
                v169 = false;
            end;

            if not v169 then
                beginClaim();
            end;
        end;
    end);
    u63.InputBegan:Connect(function(p170: userdata) -- Line: 1906
        -- upvalues: u70 (ref), u71 (ref), u73 (ref), u68 (copy), closePopup (copy)
        if not (u70 and (not u71 and u73 == "claimed")) then
            return;
        end;

        local UserInputType = p170.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p170.Position.X, p170.Position.Y);
        local v171 = u68;
        local v172;

        if v171.Visible then
            local AbsolutePosition = v171.AbsolutePosition;
            local AbsoluteSize = v171.AbsoluteSize;

            if Vector2_new_ret.X >= AbsolutePosition.X and (Vector2_new_ret.Y >= AbsolutePosition.Y and Vector2_new_ret.X <= AbsolutePosition.X + AbsoluteSize.X) then
                v172 = Vector2_new_ret.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
            else
                v172 = false;
            end;
        else
            v172 = false;
        end;

        if v172 then
            return;
        end;

        closePopup(false);
    end);
    local u174 = UserInputService.InputBegan:Connect(function(p173: userdata) -- Line: 1921
        -- upvalues: u70 (ref), u71 (ref), u73 (ref), closePopup (copy), beginClaim (copy)
        if not u70 or u71 then
            return;
        end;

        local KeyCode = p173.KeyCode;

        if KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
            if u73 == "arrival" then
                closePopup(true);

                return;
            end;

            if u73 == "claimed" then
                closePopup(false);
            end;
        elseif KeyCode == Enum.KeyCode.Return or (KeyCode == Enum.KeyCode.Space or KeyCode == Enum.KeyCode.ButtonA) then
            if u73 == "arrival" then
                beginClaim();

                return;
            end;

            if u73 == "claimed" then
                closePopup(false);
            end;
        end;
    end);
    local u175 = ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1941
        -- upvalues: u70 (ref), measure (copy)
        if u70 then
            measure();
        end;
    end);
    local u177 = u47.AttributeChanged:Connect(function(p176: string) -- Line: 1947
        -- upvalues: u70 (ref), u71 (ref), u47 (copy), u72 (ref), tryFlushPending (copy)
        if p176 == "WorldMenuOpen" or (p176 == "DialogOpen" or p176 == "StoreOpen") then
            if u70 and not (u71 or (p176 ~= "DialogOpen" or u47:GetAttribute("DialogOpen") == true)) then
                u72 = true;
                u47:SetAttribute("DialogOpen", true);

                return;
            end;

            tryFlushPending();
        end;
    end);
    local u178 = u48:GetAttributeChangedSignal(PlayerPolicy.ATTR.PAID_RANDOM):Connect(function() -- Line: 1958
        -- upvalues: canShowForPolicy (copy), u77 (ref), u75 (ref), u70 (ref), closePopup (copy), tryFlushPending (copy)
        if canShowForPolicy(u77 or u75) then
            tryFlushPending();
        else
            u77 = nil;

            if u70 then
                closePopup(false);
            end;
        end;
    end);
    local u179 = u48:GetAttributeChangedSignal(PlayerPolicy.ATTR.LOADED):Connect(function() -- Line: 1968
        -- upvalues: canShowForPolicy (copy), u77 (ref), u75 (ref), u70 (ref), closePopup (copy), tryFlushPending (copy)
        if canShowForPolicy(u77 or u75) then
            tryFlushPending();
        else
            u77 = nil;

            if u70 then
                closePopup(false);
            end;
        end;
    end);
    local u182 = u48:GetAttributeChangedSignal(SpecialPassConfig.WAITING_ATTR):Connect(function() -- Line: 1981
        -- upvalues: u48 (copy), SpecialPassConfig (ref), u77 (ref), u88 (ref)
        local Attribute = u48:GetAttribute(SpecialPassConfig.WAITING_ATTR);

        if typeof(Attribute) ~= "number" or Attribute <= 0 then
            if u77 and u77.autoClaimed ~= true then
                u77 = nil;
            end;

            local v180 = SpecialPassConfig.Parse(u48:GetAttribute(SpecialPassConfig.ATTRIBUTE));
            local Today = SpecialPassConfig.Today;
            local ServerTimeNow = workspace:GetServerTimeNow();
            local v181 = Today((math.floor(ServerTimeNow)));

            if v180 and (v181 <= v180.lastClaimDay and (not u77 or u77.autoClaimed ~= true)) then
                u88 = v181;
            end;
        end;
    end);
    local u183 = nil;
    task.spawn(function() -- Line: 1996
        -- upvalues: ReplicatedStorage (ref), ScreenGui (copy), u183 (ref), canShowForPolicy (copy), openWithState (copy), u88 (ref), SpecialPassConfig (ref), u77 (ref), u70 (ref), buildState (ref), u48 (copy), u75 (ref), u73 (ref), u83 (ref), u84 (ref), enterClaimedPhase (copy), UIScale (copy), ImageButton (copy), Frame11 (copy), Frame12 (copy), u58 (copy), formatComma (ref), TextLabel6 (copy), TextLabel5 (copy), Color3_fromRGB_ret10 (ref)
        local Events = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Events", 120);

        if not (Events and (Events:IsA("RemoteEvent") and ScreenGui.Parent)) then
            return;
        end;

        u183 = Events.OnClientEvent:Connect(function(p184, p185) -- Line: 2002
            -- upvalues: canShowForPolicy (ref), openWithState (ref), u88 (ref), SpecialPassConfig (ref), u77 (ref), u70 (ref), buildState (ref), u48 (ref), u75 (ref), u73 (ref), u83 (ref), u84 (ref), enterClaimedPhase (ref), UIScale (ref), ImageButton (ref), Frame11 (ref), Frame12 (ref), u58 (ref), formatComma (ref), TextLabel6 (ref), TextLabel5 (ref), Color3_fromRGB_ret10 (ref)
            if p184 ~= "SpecialPassReady" or typeof(p185) ~= "table" then
                if p184 == "SpecialPass" and typeof(p185) == "table" then
                    if p185.ok == true or p185.alreadyClaimed == true then
                        local Today = SpecialPassConfig.Today;
                        local ServerTimeNow = workspace:GetServerTimeNow();
                        u88 = Today((math.floor(ServerTimeNow)));
                        u77 = nil;
                    end;

                    if not u70 then
                        return;
                    end;

                    local v186;

                    if typeof(p185.state) == "table" then
                        v186 = buildState(u48, p185.state);
                    else
                        v186 = buildState(u48, u75);
                    end;

                    if p185.ok == true then
                        if typeof(p185.state) ~= "table" and (u75 and (v186.daysLeft == u75.daysLeft and u75.canClaim)) then
                            v186.daysLeft = math.max(0, v186.daysLeft - 1);
                            v186.canClaim = false;
                            v186.claimedToday = true;
                        end;

                        local v187;

                        if typeof(p185.amount) == "number" then
                            v187 = p185.amount;
                        elseif v186.policySubstituted then
                            v187 = v186.dailyGemsSubstitute or math.floor(SpecialPassConfig.DAILY_LUNARIUM * 12.5);
                        else
                            v187 = v186.dailyLunarium;
                        end;

                        local v188;

                        if typeof(p185.balance) == "number" then
                            v188 = p185.balance;
                        else
                            v188 = nil;
                        end;

                        if u73 == "igniting" and not u83 then
                            u84 = {
                                ok = true,
                                alreadyClaimed = false,
                                message = nil,
                                state = v186,
                                amount = v187,
                                balance = v188
                            };

                            return;
                        end;

                        enterClaimedPhase(v186, v187, v188, false, nil);

                        return;
                    end;

                    if p185.alreadyClaimed == true then
                        local v189;

                        if v186.policySubstituted then
                            v189 = v186.dailyGemsSubstitute or math.floor(SpecialPassConfig.DAILY_LUNARIUM * 12.5);
                        else
                            v189 = v186.dailyLunarium;
                        end;

                        local v190;

                        if typeof(p185.balance) == "number" then
                            v190 = p185.balance;
                        else
                            v190 = nil;
                        end;

                        local v191;

                        if typeof(p185.message) == "string" then
                            v191 = p185.message;
                        else
                            v191 = nil;
                        end;

                        enterClaimedPhase(v186, v189, v190, true, v191);

                        return;
                    end;

                    u73 = "arrival";
                    u84 = nil;
                    UIScale.Scale = 1;
                    ImageButton.Visible = true;
                    Frame11.Visible = false;
                    Frame12.Visible = false;
                    Frame12.BackgroundTransparency = 1;
                    local v192 = (typeof(p185.message) ~= "string" or p185.message == "") and "Could not collect daily blessing." or p185.message;
                    local string_format = string.format;
                    local v193;

                    if v186.policySubstituted then
                        v193 = v186.dailyGemsSubstitute or math.floor(SpecialPassConfig.DAILY_LUNARIUM * 12.5);
                    else
                        v193 = v186.dailyLunarium;
                    end;

                    u58.Text = string_format("Claim +%s %s", formatComma(v193), v186 and v186.policySubstituted and "Gems" or "Lunarium");
                    TextLabel6.Text = "Tap anywhere to claim";
                    TextLabel5.Text = v192;
                    TextLabel5.TextColor3 = Color3_fromRGB_ret10;
                    TextLabel5.Visible = true;
                end;

                return;
            end;

            if not canShowForPolicy(p185) then
                return;
            end;

            if p185.autoClaimed ~= true and p185.canClaim == false then
                return;
            end;

            local v194 = p185.manual == true;
            openWithState(p185, not v194, not v194);
        end);
    end);
    ScreenGui.Destroying:Once(function() -- Line: 2071
        -- upvalues: stopAnim (copy), u174 (copy), u175 (copy), u177 (copy), u178 (copy), u179 (copy), u182 (copy), u183 (ref), u43 (ref), u47 (copy), u44 (ref), u45 (ref), u46 (ref)
        stopAnim();
        u174:Disconnect();
        u175:Disconnect();
        u177:Disconnect();
        u178:Disconnect();
        u179:Disconnect();
        u182:Disconnect();

        if u183 then
            u183:Disconnect();
            u183 = nil;
        end;

        if u43 == u47 then
            u43 = nil;
            u44 = nil;
            u45 = nil;
            u46 = nil;
        end;
    end);

    u45 = function(p195: table?) -- Line: 2091
        -- upvalues: openWithState (copy)
        openWithState(p195, false, false);
    end;

    u46 = function() -- Line: 2094
        -- upvalues: closePopup (copy)
        closePopup(false);
    end;
end;

function v1.Show(p196: table?) -- Line: 2099
    -- upvalues: u45 (ref)
    if u45 then
        u45(p196);
    end;
end;

function v1.Close() -- Line: 2105
    -- upvalues: u46 (ref)
    if u46 then
        u46();
    end;
end;

return v1;