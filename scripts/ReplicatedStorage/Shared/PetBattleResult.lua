-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local BattleHudSprites = require(script_Parent.BattleHudSprites);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GlowMeter = require(script_Parent.GlowMeter);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PetStats = require(script_Parent.PetStats);
local v1 = {};
local FONT = InventoryChrome.FONT;
local Color3_fromRGB_ret = Color3.fromRGB(9, 28, 40);
local Color3_fromRGB_ret2 = Color3.fromRGB(22, 58, 76);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 238, 200);
local Color3_fromRGB_ret4 = Color3.fromRGB(176, 210, 224);
local Color3_fromRGB_ret5 = Color3.fromRGB(120, 150, 164);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 218, 114);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 214, 110);
local Color3_fromRGB_ret8 = Color3.fromRGB(201, 242, 101);
local Color3_fromRGB_ret9 = Color3.fromRGB(28, 48, 60);
local Color3_fromRGB_ret10 = Color3.fromRGB(6, 18, 26);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Disabled = InventoryChrome.ButtonColors.Disabled;
local u2 = AssetImages.Get("pet_artifacts.png");
local u3 = {
    win = {
        word = "VICTORY",
        fill = Color3.fromRGB(128, 88, 24),
        text = Color3_fromRGB_ret6,
        stroke = Color3.fromRGB(48, 28, 4)
    },
    loss = {
        word = "DEFEAT",
        fill = Color3.fromRGB(116, 38, 44),
        text = Color3_fromRGB_ret3,
        stroke = Color3.fromRGB(44, 10, 14)
    },
    forfeit = {
        word = "FORFEITED",
        fill = Color3.fromRGB(58, 74, 86),
        text = Color3_fromRGB_ret4,
        stroke = Color3_fromRGB_ret10
    }
};

local function label(p4: userdata, p5: string, p6: number, p7, p8: any) -- Line: 71
    -- upvalues: FONT (copy), Color3_fromRGB_ret10 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p5;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.TextSize = p6;
    TextLabel.TextColor3 = p7;
    TextLabel.TextXAlignment = p8 or Enum.TextXAlignment.Left;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret10;
    TextLabel.TextStrokeTransparency = 0.4;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p4;

    return TextLabel;
end;

local function sprite(p9: userdata, p10: string, p11: any, p12: number) -- Line: 86
    -- upvalues: BattleHudSprites (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p10;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromOffset(p12, p12);
    ImageLabel.ZIndex = 3;
    BattleHudSprites.Apply(ImageLabel, p11);
    ImageLabel.Parent = p9;

    return ImageLabel;
end;

local function plain(p13: userdata, p14: string) -- Line: 97
    local Frame = Instance.new("Frame");
    Frame.Name = p14;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p13;

    return Frame;
end;

local function textWidth(p15: string, p16: number) -- Line: 106
    -- upvalues: FONT (copy), TextService (copy)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p15;
    GetTextBoundsParams.Font = FONT;
    GetTextBoundsParams.Size = p16;
    GetTextBoundsParams.Width = 2000;
    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

    if success then
        return result.X;
    end;

    return p16 * 0.7 * #p15;
end;

local function hudIcon(u17) -- Line: 119
    -- upvalues: BattleHudSprites (copy)
    return function(p18: userdata) -- Line: 120
        -- upvalues: u17 (copy), BattleHudSprites (ref)
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Icon";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromOffset(32, 32);
        ImageLabel.ZIndex = 3;
        BattleHudSprites.Apply(ImageLabel, u17);
        ImageLabel.Parent = p18;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    end;
end;

local function itemIcon(u19: number) -- Line: 127
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    return function(p20: userdata) -- Line: 128
        -- upvalues: ItemAtlas (ref), u19 (copy), ItemIcon (ref)
        local v21 = ItemAtlas[u19];

        if v21 then
            ItemIcon.Draw(p20, v21, UDim2.fromOffset(32, 32), true);
        end;
    end;
end;

local function artifactIcon(u22: string, u23: string) -- Line: 134
    -- upvalues: PetStats (copy), u2 (copy)
    return function(p24: userdata) -- Line: 135
        -- upvalues: PetStats (ref), u22 (copy), u23 (copy), u2 (ref)
        local v25 = (table.find(PetStats.SET_ORDER, u22) or 1) - 1;
        local v26 = (table.find(PetStats.SLOTS, u23) or 1) - 1;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Artifact";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = u2;
        ImageLabel.ImageRectOffset = Vector2.new(v26 * 32, v25 * 32);
        ImageLabel.ImageRectSize = Vector2.new(32, 32);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(32, 32);
        ImageLabel.ZIndex = 3;
        ImageLabel.Parent = p24;
    end;
end;

local function rewardsOf(p27) -- Line: 154
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), PetStats (copy), PetBattleConfig (copy), ItemAtlas (copy), ItemIcon (copy), u2 (copy), BattleHudSprites (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret6 (copy)
    local v28 = {};
    local v29 = {};
    local v30;

    if typeof(p27.trial) == "table" then
        v30 = p27.trial;
    else
        v30 = nil;
    end;

    local v31;

    if typeof(p27.rift) == "table" then
        v31 = p27.rift;
    else
        v31 = nil;
    end;

    local v32 = p27.outcome == "win";

    if p27.isTest then
        table.insert(v29, {
            text = "Test Match: no rewards.",
            color = Color3_fromRGB_ret4
        });

        return v28, v29;
    end;

    if v31 then
        for i, v in ipairs(typeof(v31.lines) ~= "table" and {} or v31.lines) do
            local v33 = {
                text = tostring(v)
            };
            local v34;

            if i == 1 then
                v34 = Color3_fromRGB_ret3;
            else
                v34 = Color3_fromRGB_ret4;
            end;

            v33.color = v34;
            table.insert(v29, v33);
        end;

        return v28, v29;
    end;

    if v30 then
        for _, v in ipairs(typeof(v30.drops) ~= "table" and {} or v30.drops) do
            local v35 = tonumber(v.amount) or 0;

            if v.kind == "artifact" then
                local v36 = tonumber(v.rarity) or 4;
                local v37 = PetStats.SETS[v.setId];

                if v.toDust then
                    local v38 = {
                        text = string.format("Artifact bag full: a %d-Star %s became %d Relic Essence Crystals.", v36, not v37 and "artifact" or v37.name, tonumber(v.toDust) or 0),
                        color = Color3_fromRGB_ret4
                    };
                    table.insert(v29, v38);
                    local v39 = {};
                    local u40 = tonumber(v.dustItemId) or PetBattleConfig.MATERIALS.CRYSTAL;

                    function v39.icon(p41: userdata) -- Line: 128
                        -- upvalues: ItemAtlas (ref), u40 (copy), ItemIcon (ref)
                        local v42 = ItemAtlas[u40];

                        if v42 then
                            ItemIcon.Draw(p41, v42, UDim2.fromOffset(32, 32), true);
                        end;
                    end;

                    v39.amount = tonumber(v.toDust) or 0;
                    table.insert(v28, v39);
                else
                    local v43 = {
                        amount = 1
                    };
                    local setId = v.setId;
                    local slot = v.slot;

                    function v43.icon(p44: userdata) -- Line: 135
                        -- upvalues: PetStats (ref), setId (copy), slot (copy), u2 (ref)
                        local v45 = (table.find(PetStats.SET_ORDER, setId) or 1) - 1;
                        local v46 = (table.find(PetStats.SLOTS, slot) or 1) - 1;
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Name = "Artifact";
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.Image = u2;
                        ImageLabel.ImageRectOffset = Vector2.new(v46 * 32, v45 * 32);
                        ImageLabel.ImageRectSize = Vector2.new(32, 32);
                        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
                        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
                        ImageLabel.Size = UDim2.fromOffset(32, 32);
                        ImageLabel.ZIndex = 3;
                        ImageLabel.Parent = p44;
                    end;

                    v43.caption = string.format("%d-Star", v36);
                    v43.gold = v36 >= 5;
                    table.insert(v28, v43);
                end;
            else
                local u47 = tonumber(v.itemId);

                if not u47 then
                    if v.kind == "treats" then
                        u47 = PetBattleConfig.MATERIALS.GUIDE;
                    elseif v.kind == "cores" then
                        u47 = PetBattleConfig.MATERIALS.CORE;
                    elseif v.kind == "dust" then
                        u47 = PetBattleConfig.MATERIALS.CRYSTAL;
                    elseif v.kind == "crests" then
                        u47 = PetBattleConfig.MATERIALS.CREST;
                    elseif v.kind == "seeds" and typeof(v.element) == "string" then
                        u47 = PetBattleConfig.TOME_BY_ELEMENT[v.element];
                    end;
                end;

                if u47 and ItemAtlas[u47] then
                    table.insert(v28, {
                        icon = function(p48: userdata) -- Line: 128
                            -- upvalues: ItemAtlas (ref), u47 (copy), ItemIcon (ref)
                            local v49 = ItemAtlas[u47];

                            if v49 then
                                ItemIcon.Draw(p48, v49, UDim2.fromOffset(32, 32), true);
                            end;
                        end,

                        amount = v35
                    });
                else
                    local v50;

                    if v.kind == "seeds" then
                        v50 = "seed_" .. tostring(v.element);
                    else
                        v50 = v.kind;
                    end;

                    local v51 = {};
                    local u52 = BattleHudSprites.REWARD[v50];

                    function v51.icon(p53: userdata) -- Line: 120
                        -- upvalues: u52 (copy), BattleHudSprites (ref)
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Name = "Icon";
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.Size = UDim2.fromOffset(32, 32);
                        ImageLabel.ZIndex = 3;
                        BattleHudSprites.Apply(ImageLabel, u52);
                        ImageLabel.Parent = p53;
                        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
                    end;

                    v51.amount = v35;
                    table.insert(v28, v51);
                end;
            end;
        end;

        if v32 and (tonumber(v30.spent) or 0) > 0 then
            local v54 = {
                glow = true,
                text = string.format("Spent %d Glow", v30.spent),
                color = Color3_fromRGB_ret4
            };
            table.insert(v29, 1, v54);

            if v30.quickOpened then
                table.insert(v29, {
                    text = "Three stars: Quick Run is open on this tier.",
                    color = Color3_fromRGB_ret8
                });

                return v28, v29;
            end;
        else
            local v55 = typeof(v30.lines) ~= "table" and {} or v30.lines;

            if v55[1] then
                local v56 = {
                    text = tostring(v55[1]),
                    color = Color3_fromRGB_ret4
                };
                table.insert(v29, v56);
            end;

            if v32 and (typeof(v30.quickClearLine) == "string" and v30.quickClearLine ~= "") then
                table.insert(v29, {
                    text = v30.quickClearLine,
                    color = Color3_fromRGB_ret8
                });
            end;

            if v32 and (typeof(v30.nextFloorBlocked) == "string" and v30.nextFloorBlocked ~= "") then
                table.insert(v29, {
                    text = v30.nextFloorBlocked,
                    color = Color3_fromRGB_ret6
                });

                return v28, v29;
            end;
        end;
    elseif v32 then
        if (tonumber(p27.gems) or 0) > 0 then
            local v57 = {};
            local u58 = 112;

            function v57.icon(p59: userdata) -- Line: 128
                -- upvalues: ItemAtlas (ref), u58 (copy), ItemIcon (ref)
                local v60 = ItemAtlas[u58];

                if v60 then
                    ItemIcon.Draw(p59, v60, UDim2.fromOffset(32, 32), true);
                end;
            end;

            v57.amount = p27.gems;
            table.insert(v28, v57);
        end;

        if p27.medalAwarded then
            local v61 = {
                amount = 1
            };
            local MEDAL = PetBattleConfig.ITEMS.MEDAL;

            function v61.icon(p62: userdata) -- Line: 128
                -- upvalues: ItemAtlas (ref), MEDAL (copy), ItemIcon (ref)
                local v63 = ItemAtlas[MEDAL];

                if v63 then
                    ItemIcon.Draw(p62, v63, UDim2.fromOffset(32, 32), true);
                end;
            end;

            table.insert(v28, v61);
        end;

        if p27.medalFull then
            table.insert(v29, {
                text = "Backpack full: win again with space for the Pet Trainer Medal.",
                color = Color3_fromRGB_ret4
            });

            return v28, v29;
        end;

        if #v28 == 0 then
            table.insert(v29, {
                text = "No gems: today\'s paid wins are used up.",
                color = Color3_fromRGB_ret4
            });
        end;
    end;

    return v28, v29;
end;

function v1.new(p64: userdata, u65: table) -- Line: 232
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret7 (copy), InventoryChrome (copy), Secondary (copy), TweenService (copy), RunService (copy), Disabled (copy), GuiService (copy), u3 (copy), GameAudio (copy), Color3_new_ret (copy), FONT (copy), TextService (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret4 (copy), BattleHudSprites (copy), Color3_fromRGB_ret5 (copy), rewardsOf (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret8 (copy), GlowMeter (copy), Color3_fromRGB_ret3 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "ResultOverlay";
    Frame.Position = UDim2.fromOffset(-200, -200);
    Frame.Size = UDim2.new(1, 400, 1, 400);
    Frame.BackgroundColor3 = Color3.fromRGB(4, 12, 18);
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Active = true;
    Frame.Visible = false;
    Frame.ZIndex = 30;
    Frame.Parent = p64;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Skip";
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Stage";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromOffset(500, 360);
    Frame2.ZIndex = 2;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame2;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Card";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.GroupTransparency = 1;
    CanvasGroup.Parent = Frame2;
    local UIScale2 = Instance.new("UIScale");
    UIScale2.Parent = CanvasGroup;
    GameConsole.Box("ImageLabel", CanvasGroup, "Box", Color3_fromRGB_ret, 0).Size = UDim2.fromScale(1, 1);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Content";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = CanvasGroup;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.ZIndex = 2;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Band";
    Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame4.BorderSizePixel = 0;
    Frame4.Size = UDim2.new(1, 64, 0, 58);
    Frame4.Rotation = -2.5;
    Frame4.ZIndex = 5;
    Frame4.Parent = Frame2;
    local UIScale3 = Instance.new("UIScale");
    UIScale3.Parent = Frame4;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Parent = Frame4;

    for _, v in ipairs({ 0, 1 }) do
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Edge";
        Frame5.AnchorPoint = Vector2.new(0, v);
        Frame5.Position = UDim2.fromScale(0, v);
        Frame5.Size = UDim2.new(1, 0, 0, 3);
        Frame5.BorderSizePixel = 0;
        Frame5.BackgroundColor3 = Color3_fromRGB_ret7;
        Frame5.ZIndex = 6;
        Frame5.Parent = Frame4;
    end;

    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Word";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = Frame4;
    Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame5.Position = UDim2.fromScale(0.5, 0.5);
    Frame5.ZIndex = 6;
    local u66, u67 = GameConsole.PixelButton(CanvasGroup, "NextFloorButton", InventoryChrome.ButtonColors.Primary);
    u66.Selectable = true;
    u66.ZIndex = 4;
    u66.Visible = false;
    u67.TextSize = 15;
    local u68, u69 = GameConsole.PixelButton(CanvasGroup, "RematchButton", InventoryChrome.ButtonColors.Primary);
    u68.Selectable = true;
    u68.ZIndex = 4;
    u69.TextSize = 15;
    local u70, u71 = GameConsole.PixelButton(CanvasGroup, "ReturnToWorldButton", Secondary);
    u70.Selectable = true;
    u70.ZIndex = 4;
    u71.TextSize = 15;
    u71.Text = "Return to World";
    local u72 = 0;
    local u73 = false;
    local u74 = false;
    local u75 = false;
    local u76 = true;
    local u77 = false;
    local u78 = false;
    local u79 = 360;
    local u80 = 500;
    local Vector2_new_ret = Vector2.new(960, 540);
    local u81 = {};

    local function finishTweens() -- Line: 333
        -- upvalues: u81 (copy)
        for _, v in ipairs(u81) do
            v.tween:Cancel();
            local v82 = v;

            for i, v2 in pairs(v.goal) do
                v82.object[i] = v2;
            end;
        end;

        table.clear(u81);
    end;

    local function tween(p83: userdata, p84: number, p85: table, p86: any, p87: any) -- Line: 341
        -- upvalues: u73 (ref), TweenService (ref), u81 (copy)
        if u73 then
            for i, v in pairs(p85) do
                p83[i] = v;
            end;

            return;
        end;

        local v88 = TweenService:Create(p83, TweenInfo.new(p84, p86 or Enum.EasingStyle.Quad, p87 or Enum.EasingDirection.Out), p85);
        table.insert(u81, {
            tween = v88,
            object = p83,
            goal = p85
        });
        v88:Play();
    end;

    local function pause(p89: number, p90: number) -- Line: 354
        -- upvalues: u73 (ref), u72 (ref), RunService (ref)
        local v91 = os.clock() + p90;

        while os.clock() < v91 and (not u73 and p89 == u72) do
            RunService.Heartbeat:Wait();
        end;

        return p89 == u72;
    end;

    local function fit() -- Line: 362
        -- upvalues: Vector2_new_ret (ref), u80 (ref), u79 (ref), UIScale (copy), Frame2 (copy)
        local math_min_ret = math.min(1, (Vector2_new_ret.X - 24) / (u80 + 64), (Vector2_new_ret.Y - 12) / (u79 + 29));
        UIScale.Scale = math.max(0.4, math_min_ret);
        Frame2.Size = UDim2.fromOffset(u80, u79);
        Frame2.Position = UDim2.new(0.5, 0, 0.5, (math.floor(14.5 * UIScale.Scale)));
    end;

    local function paintRematch() -- Line: 370
        -- upvalues: u77 (ref), u66 (copy), u74 (ref), u78 (ref), u75 (ref), InventoryChrome (ref), Disabled (ref), u68 (copy), u76 (ref), Secondary (ref), u70 (copy)
        if u77 then
            u66.Active = u74 and u78 and not u75;
            local v92;

            if u78 and not u75 then
                v92 = InventoryChrome.ButtonColors.Primary;
            else
                v92 = Disabled;
            end;

            u66.ImageColor3 = v92;
            u68.Active = u74 and u76 and not u75;
            local v93;

            if u76 and not u75 then
                v93 = Secondary;
            else
                v93 = Disabled;
            end;

            u68.ImageColor3 = v93;
        else
            u66.Active = false;
            u68.Active = u74 and u76 and not u75;
            local v94;

            if u76 and not u75 then
                v94 = InventoryChrome.ButtonColors.Primary;
            else
                v94 = Disabled;
            end;

            u68.ImageColor3 = v94;
        end;

        u70.Active = u74 and not u75;
        local v95;

        if u75 then
            v95 = Disabled;
        else
            v95 = Secondary;
        end;

        u70.ImageColor3 = v95;
    end;

    u66.Activated:Connect(function() -- Line: 385
        -- upvalues: u66 (copy), u65 (copy)
        if u66.Active and u65.onNext then
            u65.onNext();
        end;
    end);
    u68.Activated:Connect(function() -- Line: 388
        -- upvalues: u68 (copy), u65 (copy)
        if u68.Active then
            u65.onRematch();
        end;
    end);
    u70.Activated:Connect(function() -- Line: 391
        -- upvalues: u70 (copy), u65 (copy)
        if u70.Active then
            u65.onReturn();
        end;
    end);
    TextButton.Activated:Connect(function() -- Line: 394
        -- upvalues: Frame (copy), u74 (ref), u73 (ref), finishTweens (copy)
        if Frame.Visible and not u74 then
            u73 = true;
            finishTweens();
        end;
    end);

    local function show(p96) -- Line: 401
        -- upvalues: u72 (ref), u73 (ref), GuiService (ref), u74 (ref), u75 (ref), finishTweens (copy), Frame3 (copy), Frame5 (copy), u3 (ref), GameAudio (ref), Frame4 (copy), Color3_new_ret (ref), UIGradient (copy), FONT (ref), TextService (ref), Color3_fromRGB_ret10 (ref), Vector2_new_ret (ref), u80 (ref), Color3_fromRGB_ret4 (ref), BattleHudSprites (ref), Color3_fromRGB_ret5 (ref), rewardsOf (ref), GameConsole (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref), u65 (copy), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret8 (ref), u77 (ref), u78 (ref), u66 (copy), u68 (copy), u70 (copy), GlowMeter (ref), u76 (ref), u69 (copy), u71 (copy), u67 (copy), paintRematch (copy), u79 (ref), fit (copy), Frame (copy), tween (copy), CanvasGroup (copy), UIScale2 (copy), UIScale3 (copy), pause (copy), Color3_fromRGB_ret3 (ref), RunService (ref)
        u72 = u72 + 1;
        local u97 = u72;
        u73 = GuiService.ReducedMotionEnabled;
        u74 = false;
        u75 = false;
        finishTweens();
        Frame3:ClearAllChildren();
        Frame5:ClearAllChildren();
        local v98 = p96.outcome ~= "win" and p96.outcome ~= "loss" and "forfeit" or p96.outcome;
        local v99 = u3[v98];
        local v100;

        if typeof(p96.trial) == "table" then
            v100 = p96.trial;
        else
            v100 = nil;
        end;

        local v101;

        if typeof(p96.rift) == "table" then
            v101 = p96.rift;
        else
            v101 = nil;
        end;

        local v102 = tonumber(p96.turnsTaken) or 0;
        GameAudio.DuckBattleMusic(0.32, 1.58);

        if v98 == "win" then
            GameAudio.Play("BattleVictory");
        elseif v98 == "loss" then
            GameAudio.Play("BattleDefeat");
        end;

        Frame4.BackgroundColor3 = Color3_new_ret;
        local v103 = v99.fill:Lerp(Color3_new_ret, 0.45);
        UIGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v99.fill),
            ColorSequenceKeypoint.new(0.44, v99.fill),
            ColorSequenceKeypoint.new(0.5, v103),
            ColorSequenceKeypoint.new(0.56, v99.fill),
            ColorSequenceKeypoint.new(1, v99.fill)
        });
        UIGradient.Rotation = 20;
        UIGradient.Offset = Vector2.new(-1, 0);
        local v104 = 0;
        local v105 = {};

        for _, v in utf8.codes(v99.word) do
            local utf8_char_ret = utf8.char(v);
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams.Text = utf8_char_ret;
            GetTextBoundsParams.Font = FONT;
            GetTextBoundsParams.Size = 42;
            GetTextBoundsParams.Width = 2000;
            local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
            local v106;

            if success then
                v106 = result.X;
            else
                v106 = #utf8_char_ret * 29.4;
            end;

            local v107 = v106 + 3;
            local text = v99.text;
            local Center = Enum.TextXAlignment.Center;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Letter";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT;
            TextLabel.TextSize = 42;
            TextLabel.TextColor3 = text;
            TextLabel.TextXAlignment = Center or Enum.TextXAlignment.Left;
            TextLabel.TextStrokeColor3 = Color3_fromRGB_ret10;
            TextLabel.TextStrokeTransparency = 0.4;
            TextLabel.ZIndex = 3;
            TextLabel.Parent = Frame5;
            TextLabel.Text = utf8_char_ret;
            TextLabel.TextStrokeColor3 = v99.stroke;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextTransparency = 1;
            TextLabel.Position = UDim2.fromOffset(v104, -26);
            TextLabel.Size = UDim2.fromOffset(v107, 42);
            TextLabel.ZIndex = 7;
            TextLabel:SetAttribute("X", v104);
            table.insert(v105, TextLabel);
            v104 = v104 + v107;
        end;

        Frame5.Size = UDim2.fromOffset(v104, 42);

        if u97 ~= u72 then
            return;
        end;

        local v108;

        if Vector2_new_ret.Y < 430 then
            v108 = Vector2_new_ret.X >= 700;
        else
            v108 = false;
        end;

        u80 = v108 and 690 or 500;
        local v109 = v108 and 390 or u80;
        local v110 = 38;
        local Center = Enum.TextXAlignment.Center;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Subtitle";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.TextSize = 13;
        TextLabel.TextColor3 = Color3_fromRGB_ret4;
        TextLabel.TextXAlignment = Center or Enum.TextXAlignment.Left;
        TextLabel.TextStrokeColor3 = Color3_fromRGB_ret10;
        TextLabel.TextStrokeTransparency = 0.4;
        TextLabel.ZIndex = 3;
        TextLabel.Parent = Frame3;
        TextLabel.Position = UDim2.fromOffset(20, v110);
        TextLabel.Size = UDim2.new(1, -40, 0, 16);
        local v111;

        if v101 then
            v111 = tostring(v101.name or "Starlight Rift");
        elseif v100 then
            v111 = tostring(v100.name or "Trial");
        else
            v111 = tostring(p96.trainerName or "BobYou");
        end;

        TextLabel.Text = string.format("%s · %d turn%s", v111, v102, v102 == 1 and "" or "s");
        local v112 = v110 + 24;
        local v113 = {};
        local v114;

        if v100 and (v98 == "win" and (tonumber(v100.stars) or 0) > 0) then
            local v115 = tonumber(v100.turnLimit) or 8;
            local v116 = tonumber(v100.standing) or 0;
            local v117 = tonumber(v100.alliesTotal) or 2;
            local math_max_ret = math.max(1, v117);
            local v118 = math_max_ret <= v116;
            local v119;

            if tonumber(v100.cycleLimit) then
                local v120 = tonumber(v100.cyclesLeft) or 0;
                local v121 = tonumber(v100.cycleStarTarget) or 5;
                v119 = {
                    text = string.format("≥ %d Cycles left (%d left)", v121, v120),
                    met = v121 <= v120
                };
            else
                v119 = {};
                local v122;

                if v102 <= v115 then
                    v122 = string.format("Win in %d turns", v115);
                else
                    v122 = string.format("Win in %d turns (took %d)", v115, v102);
                end;

                v119.text = v122;
                v119.met = v102 <= v115;
            end;

            local v123 = {
                {
                    met = true,
                    text = tonumber(v100.cycleLimit) and "Clear the Floor" or "Win the Trial"
                },
                {
                    text = v118 and "All pets standing" or string.format("All pets standing (%d/%d stood)", v116, math_max_ret),
                    met = v118
                },
                v119
            };
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Stars";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = Frame3;
            Frame6.Position = UDim2.fromOffset(20, v112);
            Frame6.Size = UDim2.fromOffset(v109 - 40, 60);

            for i, v in ipairs(v123) do
                local Frame7 = Instance.new("Frame");
                Frame7.Name = "Star" .. i;
                Frame7.BackgroundTransparency = 1;
                Frame7.BorderSizePixel = 0;
                Frame7.Parent = Frame6;
                Frame7.Position = UDim2.fromScale((i - 1) / 3, 0);
                Frame7.Size = UDim2.fromScale(0.3333333333333333, 1);
                local STAR_EMPTY = BattleHudSprites.HUD.STAR_EMPTY;
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.Name = "Icon";
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.Size = UDim2.fromOffset(32, 32);
                ImageLabel.ZIndex = 3;
                BattleHudSprites.Apply(ImageLabel, STAR_EMPTY);
                ImageLabel.Parent = Frame7;
                ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                ImageLabel.Position = UDim2.new(0.5, 0, 0, 16);
                Instance.new("UIScale").Parent = ImageLabel;
                local Center2 = Enum.TextXAlignment.Center;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Rule";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT;
                TextLabel2.TextSize = 12;
                TextLabel2.TextColor3 = Color3_fromRGB_ret5;
                TextLabel2.TextXAlignment = Center2 or Enum.TextXAlignment.Left;
                TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret10;
                TextLabel2.TextStrokeTransparency = 0.4;
                TextLabel2.ZIndex = 3;
                TextLabel2.Parent = Frame7;
                TextLabel2.Position = UDim2.fromOffset(2, 36);
                TextLabel2.Size = UDim2.new(1, -4, 0, 24);
                TextLabel2.TextWrapped = true;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel2.Text = v.text;
                table.insert(v113, {
                    icon = ImageLabel,
                    rule = TextLabel2,
                    met = v.met
                });
            end;

            v114 = v112 + 66;
        else
            v114 = v112;
        end;

        local v124, v125 = rewardsOf(p96);
        local v126 = {};

        if #v124 > 0 then
            local v127 = #v124 * 62 + (#v124 - 1) * 8;

            for i, v in ipairs(v124) do
                local v128 = GameConsole.Box("ImageLabel", Frame3, "Reward", Color3_fromRGB_ret2, 0);
                v128.AnchorPoint = Vector2.new(0.5, 0.5);
                v128.Position = UDim2.fromOffset(math.floor((v109 - v127) / 2) + (i - 1) * 70 + 31, v114 + 31);
                v128.Size = UDim2.fromOffset(62, 62);
                v128.ZIndex = 3;
                local v129;

                if v.gold then
                    v129 = Color3_fromRGB_ret7;
                else
                    v129 = Color3_new_ret;
                end;

                v128.ImageColor3 = v129;
                v128.ImageTransparency = 1;
                v128:FindFirstChild("ChatFill").BackgroundTransparency = 1;
                local Frame6 = Instance.new("Frame");
                Frame6.Name = "IconHolder";
                Frame6.BackgroundTransparency = 1;
                Frame6.BorderSizePixel = 0;
                Frame6.Parent = v128;
                Frame6.Position = UDim2.fromOffset(4, 2);
                Frame6.Size = UDim2.new(1, -9, 1, -18);
                Frame6.ZIndex = 4;
                Frame6.Visible = false;
                v.icon(Frame6);
                local v130 = v;

                for _, descendant in ipairs(Frame6:GetDescendants()) do
                    if descendant:IsA("GuiObject") then
                        descendant.ZIndex = 4;
                    end;
                end;

                local v131;

                if v130.gold then
                    v131 = Color3_fromRGB_ret6;
                else
                    v131 = Color3_new_ret;
                end;

                local Center2 = Enum.TextXAlignment.Center;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Count";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT;
                TextLabel2.TextSize = 12;
                TextLabel2.TextColor3 = v131;
                TextLabel2.TextXAlignment = Center2 or Enum.TextXAlignment.Left;
                TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret10;
                TextLabel2.TextStrokeTransparency = 0.4;
                TextLabel2.ZIndex = 3;
                TextLabel2.Parent = v128;
                TextLabel2.Position = UDim2.new(0, 3, 1, -22);
                TextLabel2.Size = UDim2.new(1, -9, 0, 14);
                TextLabel2.ZIndex = 5;
                TextLabel2.Text = v130.caption or "x0";
                TextLabel2.Visible = false;
                Instance.new("UIScale").Parent = v128;
                table.insert(v126, {
                    frame = v128,
                    count = TextLabel2,
                    tile = v130
                });
            end;

            v114 = v114 + 68;
        end;

        local v132 = {};

        for _, v in ipairs(v125) do
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Note";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = Frame3;
            Frame6.Size = UDim2.fromOffset(v109 - 40, 18);
            Frame6.Position = UDim2.fromOffset(20, v114);
            local color = v.color;
            local Center2 = Enum.TextXAlignment.Center;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Text";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT;
            TextLabel2.TextSize = 13;
            TextLabel2.TextColor3 = color;
            TextLabel2.TextXAlignment = Center2 or Enum.TextXAlignment.Left;
            TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret10;
            TextLabel2.TextStrokeTransparency = 0.4;
            TextLabel2.ZIndex = 3;
            TextLabel2.Parent = Frame6;
            TextLabel2.Size = UDim2.fromScale(1, 1);
            TextLabel2.Text = v.text;
            TextLabel2.TextScaled = true;
            local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
            UITextSizeConstraint.MaxTextSize = 13;
            UITextSizeConstraint.MinTextSize = 9;
            UITextSizeConstraint.Parent = TextLabel2;

            if v.glow then
                local text = v.text;
                local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams.Text = text;
                GetTextBoundsParams.Font = FONT;
                GetTextBoundsParams.Size = 13;
                GetTextBoundsParams.Width = 2000;
                local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
                local v133;

                if success then
                    v133 = result.X;
                else
                    v133 = #text * 9.1;
                end;

                local glow = BattleHudSprites.REWARD.glow;
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.Name = "Glow";
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.Size = UDim2.fromOffset(16, 16);
                ImageLabel.ZIndex = 3;
                BattleHudSprites.Apply(ImageLabel, glow);
                ImageLabel.Parent = Frame6;
                ImageLabel.AnchorPoint = Vector2.new(1, 0.5);
                ImageLabel.Position = UDim2.new(0.5, -math.floor(v133 / 2) - 4, 0.5, 0);
            end;

            Frame6.Visible = false;
            table.insert(v132, Frame6);
            v114 = v114 + 20;
        end;

        local v134 = v114 + 8;
        local v135;

        if v108 then
            v135 = v112 + 6;
        else
            v135 = v134;
        end;

        local v136 = typeof(p96.pets) ~= "table" and {} or p96.pets;
        local v137 = false;
        local v138 = {};

        for _, v in ipairs(v136) do
            if (tonumber(v.gained) or 0) > 0 then
                v137 = true;
            end;
        end;

        if v137 then
            for _, v in ipairs(v136) do
                local Frame6 = Instance.new("Frame");
                Frame6.Name = "Pet";
                Frame6.BackgroundTransparency = 1;
                Frame6.BorderSizePixel = 0;
                Frame6.Parent = Frame3;
                Frame6.Position = UDim2.fromOffset(not v108 and 28 or v109, v135);
                local v139;

                if v108 then
                    v139 = u80 - v109 - 28;
                else
                    v139 = u80 - 56;
                end;

                Frame6.Size = UDim2.fromOffset(v139, 34);
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.Name = "Face";
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.Size = UDim2.fromOffset(32, 32);
                ImageLabel.ZIndex = 3;
                ImageLabel.Parent = Frame6;
                u65.face(ImageLabel, tonumber(v.id) or 0);
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Name";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT;
                TextLabel2.TextSize = 14;
                TextLabel2.TextColor3 = Color3_new_ret;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret10;
                TextLabel2.TextStrokeTransparency = 0.4;
                TextLabel2.ZIndex = 3;
                TextLabel2.Parent = Frame6;
                TextLabel2.Position = UDim2.fromOffset(40, 0);
                TextLabel2.Size = UDim2.new(1, -190, 0, 18);
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.Text = tostring(v.name or "Pet");
                local Right = Enum.TextXAlignment.Right;
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Level";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT;
                TextLabel3.TextSize = 13;
                TextLabel3.TextColor3 = Color3_fromRGB_ret4;
                TextLabel3.TextXAlignment = Right or Enum.TextXAlignment.Left;
                TextLabel3.TextStrokeColor3 = Color3_fromRGB_ret10;
                TextLabel3.TextStrokeTransparency = 0.4;
                TextLabel3.ZIndex = 3;
                TextLabel3.Parent = Frame6;
                TextLabel3.AnchorPoint = Vector2.new(1, 0.5);
                TextLabel3.Position = UDim2.new(1, -92, 0, 9);
                TextLabel3.Size = UDim2.fromOffset(56, 15);
                TextLabel3.Text = string.format("Lv %d", tonumber(v.levelBefore) or 1);
                Instance.new("UIScale").Parent = TextLabel3;
                local Frame7 = Instance.new("Frame");
                Frame7.Name = "Track";
                Frame7.BorderSizePixel = 0;
                Frame7.BackgroundColor3 = Color3_fromRGB_ret9;
                Frame7.Position = UDim2.fromOffset(40, 22);
                Frame7.Size = UDim2.new(1, -132, 0, 8);
                Frame7.ZIndex = 3;
                Frame7.Parent = Frame6;
                local Frame8 = Instance.new("Frame");
                Frame8.Name = "Fill";
                Frame8.BorderSizePixel = 0;
                Frame8.BackgroundColor3 = Color3_fromRGB_ret8;
                local UDim2_fromScale = UDim2.fromScale;
                local v140 = tonumber(v.xpBefore) or 0;
                local v141 = tonumber(v.needBefore) or 100;
                local v142 = v140 / math.max(1, v141);
                Frame8.Size = UDim2_fromScale(math.clamp(v142, 0, 1), 1);
                Frame8.ZIndex = 4;
                Frame8.Parent = Frame7;
                local xp = BattleHudSprites.REWARD.xp;
                local ImageLabel2 = Instance.new("ImageLabel");
                ImageLabel2.Name = "Xp";
                ImageLabel2.BackgroundTransparency = 1;
                ImageLabel2.Size = UDim2.fromOffset(16, 16);
                ImageLabel2.ZIndex = 3;
                BattleHudSprites.Apply(ImageLabel2, xp);
                ImageLabel2.Parent = Frame6;
                ImageLabel2.AnchorPoint = Vector2.new(1, 0.5);
                ImageLabel2.Position = UDim2.new(1, -62, 0, 17);
                local Right2 = Enum.TextXAlignment.Right;
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Gain";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT;
                TextLabel4.TextSize = 13;
                TextLabel4.TextColor3 = Color3_fromRGB_ret8;
                TextLabel4.TextXAlignment = Right2 or Enum.TextXAlignment.Left;
                TextLabel4.TextStrokeColor3 = Color3_fromRGB_ret10;
                TextLabel4.TextStrokeTransparency = 0.4;
                TextLabel4.ZIndex = 3;
                TextLabel4.Parent = Frame6;
                TextLabel4.AnchorPoint = Vector2.new(1, 0);
                TextLabel4.Position = UDim2.new(1, 0, 0, 9);
                TextLabel4.Size = UDim2.fromOffset(58, 16);
                TextLabel4.Text = string.format("+%d XP", tonumber(v.gained) or 0);
                TextLabel4.TextTransparency = 1;
                table.insert(v138, {
                    fill = Frame8,
                    level = TextLabel3,
                    gain = TextLabel4,
                    row = v
                });
                v135 = v135 + 38;
            end;

            v135 = v135 + 4;
        end;

        if v108 then
            v135 = math.max(v135, v134);
        end;

        local v143 = v135 + 4;
        local v144;

        if v98 == "win" and (not v101 and (v100 and tonumber(v100.nextFloor))) then
            local v145 = tonumber(v100.nextFloor);
            v144 = math.floor(v145);
        else
            v144 = nil;
        end;

        local v146;

        if v144 == nil then
            v146 = false;
        else
            v146 = u65.onNext ~= nil;
        end;

        u77 = v146;
        u78 = u77 and v100.nextFloorReady ~= false;
        u66.Visible = false;
        u68.Visible = false;
        u70.Visible = false;
        local v147;

        if v100 then
            v147 = tonumber(v100.cost);
        else
            v147 = nil;
        end;

        if v147 and (v147 > 0 and not p96.isTest) then
            local os_time_ret = os.time();
            u76 = v147 <= GlowMeter.Settle(GlowMeter.Decode(u65.player:GetAttribute(GlowMeter.ATTRIBUTE), os_time_ret), os_time_ret).g;
            local v148;

            if u76 then
                v148 = string.format("Rematch · %d Glow", v147);
            else
                v148 = string.format("Needs %d Glow", v147);
            end;

            u69.Text = v148;
        else
            u76 = true;
            u69.Text = "Rematch";
        end;

        if v101 then
            u76 = false;
            u77 = false;
            u78 = false;
            u70.Position = UDim2.fromOffset(20, v143);
            u70.Size = UDim2.fromOffset(u80 - 40, 48);
            u71.TextSize = 15;
            u71.Text = "Continue";
        elseif u77 then
            local v149 = v108 and 10 or 8;
            local v150 = v108 and 250 or 184;
            local v151 = v108 and 160 or 108;
            local v152 = v108 and 15 or 14;
            u66.Position = UDim2.fromOffset(20, v143);
            u66.Size = UDim2.fromOffset(v150, 48);
            u67.TextSize = v152;
            u67.Text = not u78 and "Needs Team 2" or string.format("Next: Floor %d", v144);
            u68.Position = UDim2.fromOffset(v150 + 20 + v149, v143);
            u68.Size = UDim2.fromOffset(v151, 48);
            u69.TextSize = v152;
            u70.Position = UDim2.fromOffset(v150 + 20 + v149 + v151 + v149, v143);
            u70.Size = UDim2.fromOffset(u80 - 40 - v149 * 2 - v150 - v151, 48);
            u71.TextSize = v152;
            u71.Text = "Return to World";
        else
            local math_floor_ret = math.floor((u80 - 40 - 12) / 2);
            u68.Position = UDim2.fromOffset(20, v143);
            u68.Size = UDim2.fromOffset(math_floor_ret, 48);
            u69.TextSize = 15;
            u70.Position = UDim2.fromOffset(math_floor_ret + 20 + 12, v143);
            u70.Size = UDim2.fromOffset(math_floor_ret, 48);
            u71.TextSize = 15;
            u71.Text = "Return to World";
        end;

        paintRematch();
        u79 = v143 + 68;
        fit();
        Frame.Visible = true;
        Frame.BackgroundTransparency = 1;
        tween(Frame, 0.4, {
            BackgroundTransparency = 0.35
        });
        CanvasGroup.GroupTransparency = 1;
        UIScale2.Scale = 0.92;
        Frame4.Position = UDim2.new(-2.5, 0, 0, (math.floor(u79 / 2)));
        UIScale3.Scale = 1.2;

        if not pause(u97, 0.3) then
            return;
        end;

        tween(Frame4, 0.32, {
            Position = UDim2.new(0.5, 0, 0, (math.floor(u79 / 2)))
        }, Enum.EasingStyle.Quint);

        for i, v in ipairs(v105) do
            task.delay(u73 and 0 or 0.12 + (i - 1) * 0.045, function() -- Line: 716
                -- upvalues: u97 (copy), u72 (ref), tween (ref), v (copy)
                if u97 ~= u72 then
                    return;
                end;

                tween(v, 0.3, {
                    TextTransparency = 0,
                    TextStrokeTransparency = 0,
                    Position = UDim2.fromOffset(v:GetAttribute("X"), 0)
                }, Enum.EasingStyle.Back);
            end);
        end;

        if not pause(u97, 0.55) then
            return;
        end;

        tween(UIGradient, 0.45, {
            Offset = Vector2.new(1, 0)
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);

        if not pause(u97, 0.3) then
            return;
        end;

        tween(Frame4, 0.34, {
            Position = UDim2.new(0.5, 0, 0, 0)
        }, Enum.EasingStyle.Quint);
        tween(UIScale3, 0.34, {
            Scale = 1
        }, Enum.EasingStyle.Quint);
        tween(CanvasGroup, 0.3, {
            GroupTransparency = 0
        });
        tween(UIScale2, 0.34, {
            Scale = 1
        }, Enum.EasingStyle.Back);

        if not pause(u97, 0.3) then
            return;
        end;

        for _, v in ipairs(v113) do
            if v.met then
                BattleHudSprites.Apply(v.icon, BattleHudSprites.HUD.STAR);
                v.rule.TextColor3 = Color3_fromRGB_ret3;
                local v153 = v.icon:FindFirstChildOfClass("UIScale");
                v153.Scale = u73 and 1 or 2.2;
                tween(v153, 0.22, {
                    Scale = 1
                }, Enum.EasingStyle.Back);

                if not u73 then
                    GameAudio.Play("BattleBasicConfirm");
                end;
            end;

            if not pause(u97, 0.2) then
                return;
            end;
        end;

        for _, v in ipairs(v126) do
            local frame = v.frame;
            local ChatFill = frame:FindFirstChild("ChatFill");
            local IconHolder = frame:FindFirstChild("IconHolder");
            frame.ImageTransparency = 0;
            ChatFill.BackgroundTransparency = 0;
            IconHolder.Visible = true;
            local count = v.count;
            count.Visible = true;
            local v154 = frame:FindFirstChildOfClass("UIScale");
            v154.Scale = u73 and 1 or 0.4;
            tween(v154, 0.26, {
                Scale = 1
            }, Enum.EasingStyle.Back);

            if not u73 then
                GameAudio.Play("BattleSelect");
            end;

            if not v.tile.caption then
                local amount = v.tile.amount;
                task.spawn(function() -- Line: 760
                    -- upvalues: u73 (ref), u97 (copy), u72 (ref), count (copy), amount (copy), RunService (ref)
                    local os_clock_ret = os.clock();

                    while not (u73 or (u97 ~= u72 or os.clock() - os_clock_ret >= 0.35)) do
                        local v155 = amount * (os.clock() - os_clock_ret) / 0.35;
                        count.Text = "x" .. math.floor(v155);
                        RunService.Heartbeat:Wait();
                    end;

                    if u97 == u72 then
                        count.Text = "x" .. amount;
                    end;
                end);
            end;

            if not pause(u97, 0.14) then
                return;
            end;
        end;

        for _, v in ipairs(v132) do
            v.Visible = true;
        end;

        if not pause(u97, 0.15) then
            return;
        end;

        for _, v in ipairs(v138) do
            local row = v.row;
            tween(v.gain, 0.2, {
                TextTransparency = 0
            });
            local u156 = tonumber(row.level) or 1;
            local v157 = tonumber(row.xp) or 0;
            local v158 = tonumber(row.need) or 100;
            local v159 = v157 / math.max(1, v158);
            local math_clamp_ret = math.clamp(v159, 0, 1);
            task.spawn(function() -- Line: 779
                -- upvalues: u156 (copy), row (copy), tween (ref), v (copy), pause (ref), u97 (copy), Color3_new_ret (ref), Color3_fromRGB_ret6 (ref), u73 (ref), GameAudio (ref), Color3_fromRGB_ret8 (ref), math_clamp_ret (copy)
                if u156 > (tonumber(row.levelBefore) or 1) then
                    tween(v.fill, 0.45, {
                        Size = UDim2.fromScale(1, 1)
                    });

                    if not pause(u97, 0.45) then
                        return;
                    end;

                    v.fill.BackgroundColor3 = Color3_new_ret;
                    v.level.Text = string.format("Lv %d", u156);
                    v.level.TextColor3 = Color3_fromRGB_ret6;
                    local v160 = v.level:FindFirstChildOfClass("UIScale");
                    v160.Scale = u73 and 1 or 1.6;
                    tween(v160, 0.3, {
                        Scale = 1
                    }, Enum.EasingStyle.Back);

                    if not u73 then
                        GameAudio.Play("BattleHeal");
                    end;

                    v.fill.Size = UDim2.fromScale(0, 1);
                    tween(v.fill, 0.2, {
                        BackgroundColor3 = Color3_fromRGB_ret8
                    });
                end;

                tween(v.fill, 0.45, {
                    Size = UDim2.fromScale(math_clamp_ret, 1)
                });
            end);

            if not pause(u97, 0.12) then
                return;
            end;
        end;

        if not pause(u97, 0.45) then
            return;
        end;

        local v161;

        if v101 then
            v161 = { u70 };
        elseif u77 then
            v161 = { u66, u68, u70 };
        else
            v161 = { u68, u70 };
        end;

        for _, v in ipairs(v161) do
            v.Visible = true;

            if not u73 then
                GameConsole.ScaleTo(v, 1, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), 0.85);
            end;
        end;

        u74 = true;
        paintRematch();

        if GuiService.SelectedObject == nil and (not GuiService.MenuIsOpen and game:GetService("UserInputService").GamepadEnabled) then
            local v162;

            if u77 and u78 then
                v162 = u66;
            else
                v162 = u70;
            end;

            GuiService.SelectedObject = v162;
        end;
    end;

    return {
        Show = function(p163) -- Line: 839, Name: Show
            -- upvalues: show (copy)
            task.spawn(show, p163);
        end,

        Hide = function() -- Line: 815, Name: hide
            -- upvalues: u72 (ref), finishTweens (copy), Frame (copy), u74 (ref), GuiService (ref)
            u72 = u72 + 1;
            finishTweens();
            Frame.Visible = false;
            u74 = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(Frame) then
                GuiService.SelectedObject = nil;
            end;
        end,

        Fold = function() -- Line: 825, Name: fold
            -- upvalues: Frame (copy), u72 (ref), u74 (ref), paintRematch (copy), GuiService (ref), TweenService (ref), UIScale2 (copy), CanvasGroup (copy), Frame4 (copy)
            if not Frame.Visible then
                return;
            end;

            u72 = u72 + 1;
            u74 = false;
            paintRematch();

            if GuiService.ReducedMotionEnabled then
                return;
            end;

            TweenService:Create(UIScale2, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Scale = 0.9
            }):Play();
            TweenService:Create(CanvasGroup, TweenInfo.new(0.16), {
                GroupTransparency = 1
            }):Play();
            TweenService:Create(Frame4, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                Position = UDim2.new(2.5, 0, 0, 0)
            }):Play();
            task.wait(0.18);
        end,

        IsVisible = function() -- Line: 842, Name: IsVisible
            -- upvalues: Frame (copy)
            return Frame.Visible;
        end,

        Layout = function(p164) -- Line: 843, Name: Layout
            -- upvalues: Vector2_new_ret (ref), fit (copy)
            Vector2_new_ret = p164;
            fit();
        end,

        SetPending = function(p165: boolean) -- Line: 847, Name: SetPending
            -- upvalues: u75 (ref), paintRematch (copy)
            u75 = p165;
            paintRematch();
        end
    };
end;

return v1;