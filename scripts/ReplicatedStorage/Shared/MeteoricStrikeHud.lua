-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local FyreflyCoreConfig = require(script_Parent.FyreflyCoreConfig);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local HudDevice = require(script_Parent.HudDevice);
local PetCompanion = require(script_Parent.PetCompanion);
local TileConfig = require(script_Parent.TileConfig);
local v1 = {};
local Primary = InventoryChrome.ButtonColors.Primary;
local Disabled = InventoryChrome.ButtonColors.Disabled;
local Color3_fromRGB_ret = Color3.fromRGB(54, 224, 174);
local Color3_fromRGB_ret2 = Color3.fromRGB(110, 150, 172);
local Color3_fromRGB_ret3 = Color3.fromRGB(9, 31, 42);
local Color3_fromRGB_ret4 = Color3.fromRGB(8, 26, 36);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 224, 140);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 214, 118);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 240, 170);
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 165, 155);
local Color3_new_ret = Color3.new(1, 1, 1);
local u2 = AssetImages.Get("fyrefly_type_iv.png");
local R = Enum.KeyCode.R;
local BATTERY_ATTR = FyreflyCoreConfig.BATTERY_ATTR;
local RESONANCE_ATTR = FyreflyCoreConfig.RESONANCE_ATTR;
local REMOTE_NAME = FyreflyCoreConfig.REMOTE_NAME;

local function playMeteoricExplosion(p3: vector, u4: boolean, u5: number?, p6: boolean?) -- Line: 71
    -- upvalues: GuiService (copy), PetCompanion (copy), Debris (copy), u2 (copy), Color3_fromRGB_ret7 (copy), TweenService (copy), TileConfig (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), GameAudio (copy)
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local u7 = p6 == true;

    if typeof(u5) ~= "number" or u5 <= 0 then
        u5 = PetCompanion.METEORIC_RADIUS;
    end;

    local Vector3_new_ret = Vector3.new(p3.X, p3.Y, p3.Z + 0.35);

    local function makeAnchor(p8: string, p9: vector, p10: number) -- Line: 84
        -- upvalues: Debris (ref)
        local Part = Instance.new("Part");
        Part.Name = p8;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.Position = p9;
        Part.Parent = workspace;
        Debris:AddItem(Part, p10);

        return Part;
    end;

    if not ReducedMotionEnabled then
        local Part = Instance.new("Part");
        Part.Name = "MeteoricDive";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.Position = Vector3_new_ret + Vector3.new(-3.2, 7.4, 0.05);
        Part.Parent = workspace;
        Debris:AddItem(Part, 0.32);
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Size = UDim2.fromScale(6.2, 6.2);
        BillboardGui.LightInfluence = 0;
        BillboardGui.Brightness = u7 and 2.2 or 1.8;
        BillboardGui.MaxDistance = 220;
        BillboardGui.Adornee = Part;
        BillboardGui.Parent = Part;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = u2;
        ImageLabel.ImageRectOffset = Vector2.new(192, 128);
        ImageLabel.ImageRectSize = Vector2.new(64, 64);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;

        if u7 then
            ImageLabel.ImageColor3 = Color3_fromRGB_ret7;
        end;

        ImageLabel.Rotation = 18;
        ImageLabel.Parent = BillboardGui;
        TweenService:Create(Part, TweenInfo.new(0.14, Enum.EasingStyle.Cubic, Enum.EasingDirection.In), {
            Position = Vector3_new_ret
        }):Play();
        task.delay(0.12, function() -- Line: 125
            -- upvalues: ImageLabel (copy), TweenService (ref)
            if ImageLabel.Parent then
                TweenService:Create(ImageLabel, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ImageTransparency = 1
                }):Play();
            end;
        end);
    end;

    task.delay(ReducedMotionEnabled and 0 or 0.11, function() -- Line: 136
        -- upvalues: Vector3_new_ret (copy), Debris (ref), u7 (copy), u2 (ref), Color3_fromRGB_ret7 (ref), u5 (copy), TileConfig (ref), TweenService (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), ReducedMotionEnabled (copy), u4 (copy), GameAudio (ref)
        local Part = Instance.new("Part");
        Part.Name = "MeteoricBlast";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.Position = Vector3_new_ret;
        Part.Parent = workspace;
        Debris:AddItem(Part, 0.72);
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Size = UDim2.fromScale(6, 6);
        BillboardGui.LightInfluence = 0;
        BillboardGui.Brightness = u7 and 2.8 or 2.4;
        BillboardGui.MaxDistance = 240;
        BillboardGui.Adornee = Part;
        BillboardGui.Parent = Part;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = u2;
        ImageLabel.ImageRectOffset = Vector2.new(256, 320);
        ImageLabel.ImageRectSize = Vector2.new(64, 64);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;

        if u7 then
            ImageLabel.ImageColor3 = Color3_fromRGB_ret7;
        end;

        ImageLabel.Parent = BillboardGui;
        local v11 = (u5 * 2 + 1) * TileConfig.TILE_SIZE_X + 2.5;
        TweenService:Create(BillboardGui, TweenInfo.new(0.44, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(v11, v11)
        }):Play();
        task.spawn(function() -- Line: 162
            -- upvalues: ImageLabel (copy), TweenService (ref)
            for i = 0, 3 do
                if not ImageLabel.Parent then
                    return;
                end;

                ImageLabel.ImageRectOffset = Vector2.new(i * 64 + 256, 320);

                if i == 3 then
                    TweenService:Create(ImageLabel, TweenInfo.new(0.105, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        ImageTransparency = 1
                    }):Play();
                end;

                task.wait(0.105);
                local _ = i;
            end;
        end);
        local v12 = {
            {
                dur = 0.42,
                rot = 45,
                col = Color3_fromRGB_ret,
                toSize = v11 * 1.06
            },
            {
                dur = 0.34,
                rot = 0,
                col = Color3_fromRGB_ret5,
                toSize = v11 * 0.76
            }
        };

        if u7 then
            table.insert(v12, {
                dur = 0.48,
                rot = 45,
                col = Color3_fromRGB_ret6,
                toSize = v11 * 1.24
            });
        end;

        for i, v in ipairs(v12) do
            local v13 = v.dur + 0.08;
            local Part2 = Instance.new("Part");
            Part2.Name = "MeteoricRing_" .. i;
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Transparency = 1;
            Part2.Size = Vector3.new(0.2, 0.2, 0.2);
            Part2.Position = Vector3_new_ret + Vector3.new(0, 0, -0.05);
            Part2.Parent = workspace;
            Debris:AddItem(Part2, v13);
            local BillboardGui2 = Instance.new("BillboardGui");
            BillboardGui2.Size = UDim2.fromScale(3.2, 3.2);
            BillboardGui2.LightInfluence = 0;
            BillboardGui2.Brightness = u7 and i == 3 and 2.6 or 2.2;
            BillboardGui2.MaxDistance = 240;
            BillboardGui2.Adornee = Part2;
            BillboardGui2.Parent = Part2;
            local Frame = Instance.new("Frame");
            Frame.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame.Position = UDim2.fromScale(0.5, 0.5);
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.Size = UDim2.fromScale(0.7, 0.7);
            Frame.Rotation = v.rot;
            Frame.Parent = BillboardGui2;
            local v14 = {
                {
                    pos = UDim2.fromScale(0, 0),
                    anc = Vector2.new(0, 0),
                    sz = UDim2.new(1, 0, 0, 4)
                },
                {
                    pos = UDim2.fromScale(0, 1),
                    anc = Vector2.new(0, 1),
                    sz = UDim2.new(1, 0, 0, 4)
                },
                {
                    pos = UDim2.fromScale(0, 0),
                    anc = Vector2.new(0, 0),
                    sz = UDim2.new(0, 4, 1, 0)
                },
                {
                    pos = UDim2.fromScale(1, 0),
                    anc = Vector2.new(1, 0),
                    sz = UDim2.new(0, 4, 1, 0)
                }
            };
            local TweenInfo_new_ret = TweenInfo.new(v.dur, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            local v15 = v;

            for _, v2 in ipairs(v14) do
                local Frame2 = Instance.new("Frame");
                Frame2.BackgroundColor3 = v15.col;
                Frame2.BackgroundTransparency = 0.1;
                Frame2.BorderSizePixel = 0;
                Frame2.AnchorPoint = v2.anc;
                Frame2.Position = v2.pos;
                Frame2.Size = v2.sz;
                Frame2.Parent = Frame;
                TweenService:Create(Frame2, TweenInfo_new_ret, {
                    BackgroundTransparency = 1
                }):Play();
            end;

            TweenService:Create(BillboardGui2, TweenInfo.new(v15.dur, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(v15.toSize, v15.toSize)
            }):Play();
        end;

        if not ReducedMotionEnabled then
            local v16 = u7 and 12 or 8;
            local v17 = u7 and 6.5 or 5;
            local v18 = u7 and 5.5 or 4.5;

            for i = 1, v16 do
                local v19 = i / v16 * 3.141592653589793 * 2 + (math.random() - 0.5) * 0.35;
                local v20 = v17 + math.random() * v18;
                local Part2 = Instance.new("Part");
                Part2.Name = "MeteoricSpark_" .. i;
                Part2.Anchored = true;
                Part2.CanCollide = false;
                Part2.CanQuery = false;
                Part2.CanTouch = false;
                Part2.Transparency = 1;
                Part2.Size = Vector3.new(0.2, 0.2, 0.2);
                Part2.Position = Vector3_new_ret;
                Part2.Parent = workspace;
                Debris:AddItem(Part2, 0.58);
                local BillboardGui2 = Instance.new("BillboardGui");
                local v21;

                if u7 then
                    v21 = UDim2.fromScale(1.3, 1.3);
                else
                    v21 = UDim2.fromScale(1.15, 1.15);
                end;

                BillboardGui2.Size = v21;
                BillboardGui2.LightInfluence = 0;
                BillboardGui2.Brightness = u7 and 2.4 or 2;
                BillboardGui2.MaxDistance = 200;
                BillboardGui2.Adornee = Part2;
                BillboardGui2.Parent = Part2;
                local ImageLabel2 = Instance.new("ImageLabel");
                ImageLabel2.BackgroundTransparency = 1;
                ImageLabel2.Size = UDim2.fromScale(1, 1);
                ImageLabel2.Image = u2;
                ImageLabel2.ImageRectOffset = Vector2.new(i % 2 == 0 and 456 or 448, 64);
                ImageLabel2.ImageRectSize = Vector2.new(8, 8);
                ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;

                if u7 and i % 3 == 0 then
                    ImageLabel2.ImageColor3 = Color3_fromRGB_ret7;
                end;

                ImageLabel2.Parent = BillboardGui2;
                local TweenInfo_new_ret = TweenInfo.new(0.46, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                local v22 = {};
                local v23 = math.cos(v19) * v20;
                local v24 = math.sin(v19) * v20 + 1.2;
                v22.Position = Vector3_new_ret + Vector3.new(v23, v24, 0);
                TweenService:Create(Part2, TweenInfo_new_ret, v22):Play();
                TweenService:Create(ImageLabel2, TweenInfo.new(0.46, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    ImageTransparency = 1
                }):Play();
                local _ = i;
            end;
        end;

        if u4 and not ReducedMotionEnabled then
            GameAudio.Play("BattleBreak");
        end;
    end);
end;

function v1.mount(u25: userdata, u26: userdata, u27: userdata, u28: function, u29: function, u30: function) -- Line: 267
    -- upvalues: ReplicatedStorage (copy), REMOTE_NAME (copy), Color3_new_ret (copy), GameConsole (copy), Primary (copy), Color3_fromRGB_ret (copy), u2 (copy), Color3_fromRGB_ret3 (copy), InventoryChrome (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), FyreflyCoreConfig (copy), RESONANCE_ATTR (copy), HudDevice (copy), UserInputService (copy), PetCompanion (copy), BATTERY_ATTR (copy), Color3_fromRGB_ret5 (copy), Disabled (copy), Color3_fromRGB_ret8 (copy), GameAudio (copy), R (copy), playMeteoricExplosion (copy)
    local Events = ReplicatedStorage:WaitForChild("Events");
    local PetCompanionStrike = Events:WaitForChild("PetCompanionStrike");
    local u31 = Events:FindFirstChild(REMOTE_NAME);

    if not (u31 and u31:IsA("RemoteEvent")) then
        u31 = nil;
    end;

    local u32 = {};
    local u33 = {};

    local function attachFocusRim(p34: userdata, p35: number) -- Line: 288
        -- upvalues: Color3_new_ret (ref), u32 (copy)
        local Frame = Instance.new("Frame");
        Frame.Name = "FocusRim";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.Visible = false;
        Frame.ZIndex = p35;
        Frame.Parent = p34;

        for _, v in ipairs({
            {
                anc = Vector2.new(0, 0),
                pos = UDim2.fromScale(0, 0),
                sz = UDim2.new(1, 0, 0, 2)
            },
            {
                anc = Vector2.new(0, 1),
                pos = UDim2.fromScale(0, 1),
                sz = UDim2.new(1, 0, 0, 2)
            },
            {
                anc = Vector2.new(0, 0),
                pos = UDim2.fromScale(0, 0),
                sz = UDim2.new(0, 2, 1, 0)
            },
            {
                anc = Vector2.new(1, 0),
                pos = UDim2.fromScale(1, 0),
                sz = UDim2.new(0, 2, 1, 0)
            }
        }) do
            local Frame2 = Instance.new("Frame");
            Frame2.BackgroundColor3 = Color3_new_ret;
            Frame2.BorderSizePixel = 0;
            Frame2.AnchorPoint = v.anc;
            Frame2.Position = v.pos;
            Frame2.Size = v.sz;
            Frame2.ZIndex = p35;
            Frame2.Parent = Frame;
        end;

        table.insert(u32, p34.SelectionGained:Connect(function() -- Line: 312
            -- upvalues: Frame (copy)
            Frame.Visible = true;
        end));
        table.insert(u32, p34.SelectionLost:Connect(function() -- Line: 313
            -- upvalues: Frame (copy)
            Frame.Visible = false;
        end));
    end;

    local u36 = GameConsole.Box("ImageButton", u25, "MeteoricStrikeButton", Primary, 0);
    u36.AnchorPoint = Vector2.new(1, 1);
    u36.Size = UDim2.fromOffset(54, 54);
    u36.ZIndex = 12;
    u36.Visible = false;
    u36.Selectable = true;
    u36.ImageColor3 = Color3_fromRGB_ret;
    GameConsole.Pressable(u36);
    local ChatFill = u36:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 12;
    end;

    attachFocusRim(u36, 18);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "BurstIcon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.48, 0.48);
    ImageLabel.Size = UDim2.fromScale(0.78, 0.78);
    ImageLabel.Image = u2;
    ImageLabel.ImageRectOffset = Vector2.new(384, 128);
    ImageLabel.ImageRectSize = Vector2.new(64, 64);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 13;
    ImageLabel.Parent = u36;
    local Frame = Instance.new("Frame");
    Frame.Name = "CooldownCurtain";
    Frame.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame.BackgroundTransparency = 0.35;
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(0, 1);
    Frame.Position = UDim2.new(0, 4, 1, -6);
    Frame.Size = UDim2.new(1, -10, 0, 0);
    Frame.Visible = false;
    Frame.ZIndex = 14;
    Frame.Parent = u36;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "CooldownText";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.TextSize = 18;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret3;
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.Text = "";
    TextLabel.Visible = false;
    TextLabel.ZIndex = 15;
    TextLabel.Parent = u36;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "KeyBadge";
    Frame2.AnchorPoint = Vector2.new(1, 1);
    Frame2.Position = UDim2.new(1, -5, 1, -7);
    Frame2.Size = UDim2.fromOffset(18, 16);
    Frame2.BackgroundColor3 = InventoryChrome.ButtonColors.Secondary;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 16;
    Frame2.Parent = u36;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Size = UDim2.fromScale(1, 1);
    TextLabel2.FontFace = InventoryChrome.FONT;
    TextLabel2.TextSize = 11;
    TextLabel2.TextColor3 = InventoryChrome.ButtonColors.Text;
    TextLabel2.Text = "R";
    TextLabel2.ZIndex = 17;
    TextLabel2.Parent = Frame2;
    local u37 = GameConsole.Box("ImageButton", u25, "FyreflyCoreButton", Primary, 0);
    u37.AnchorPoint = Vector2.new(1, 1);
    u37.Size = UDim2.fromOffset(54, 54);
    u37.ZIndex = 12;
    u37.Visible = false;
    u37.Selectable = true;
    u37.ImageColor3 = Color3_fromRGB_ret2;
    GameConsole.Pressable(u37);
    local ChatFill2 = u37:FindFirstChild("ChatFill");

    if ChatFill2 then
        ChatFill2.ZIndex = 12;
    end;

    attachFocusRim(u37, 18);
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "CoreTitle";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.Position = UDim2.new(0, 4, 0, 6);
    TextLabel3.Size = UDim2.new(1, -10, 0, 12);
    TextLabel3.FontFace = InventoryChrome.FONT;
    TextLabel3.TextSize = 11;
    TextLabel3.TextColor3 = InventoryChrome.ButtonColors.Text;
    TextLabel3.Text = "CORE";
    TextLabel3.ZIndex = 14;
    TextLabel3.Parent = u37;
    InventoryChrome.Shadow(TextLabel3);
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "BatteryPercent";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.Position = UDim2.new(0, 4, 0, 19);
    TextLabel4.Size = UDim2.new(1, -10, 0, 16);
    TextLabel4.FontFace = InventoryChrome.FONT;
    TextLabel4.TextSize = 14;
    TextLabel4.TextColor3 = Color3_new_ret;
    TextLabel4.Text = "0%";
    TextLabel4.ZIndex = 14;
    TextLabel4.Parent = u37;
    InventoryChrome.Shadow(TextLabel4);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "BatteryTrack";
    Frame3.AnchorPoint = Vector2.new(0, 1);
    Frame3.Position = UDim2.new(0, 6, 1, -9);
    Frame3.Size = UDim2.new(1, -14, 0, 6);
    Frame3.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 14;
    Frame3.Parent = u37;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "BatteryInset";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Position = UDim2.fromOffset(1, 1);
    Frame4.Size = UDim2.new(1, -2, 1, -2);
    Frame4.ZIndex = 15;
    Frame4.Parent = Frame3;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "BatteryFill";
    Frame5.BackgroundColor3 = Color3_fromRGB_ret;
    Frame5.BorderSizePixel = 0;
    Frame5.Size = UDim2.fromScale(0, 1);
    Frame5.Visible = false;
    Frame5.ZIndex = 15;
    Frame5.Parent = Frame4;

    local function currentTier() -- Line: 455
        -- upvalues: FyreflyCoreConfig (ref), u26 (copy), RESONANCE_ATTR (ref)
        return FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR));
    end;

    local u38 = 0;
    local strikeCooldown = FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR)).strikeCooldown;
    local u39 = false;
    local u40 = 0;
    local u41 = false;
    local u42 = false;
    local u43 = false;
    local BindableEvent = Instance.new("BindableEvent");
    local u44 = nil;

    local function inSpecialMode() -- Line: 469
        -- upvalues: u26 (copy), u25 (copy), u27 (copy)
        local Character = u26.Character;
        local v45;

        if u25:GetAttribute("DungeonMode") == true or (u25:GetAttribute("HudHidden") == true or (u27:GetAttribute("DialogOpen") == true or (u27:GetAttribute("WorldMenuOpen") == true or (u27:GetAttribute("StoreOpen") == true or (u27:GetAttribute("PetBattleCamera") == true or (u26:GetAttribute("PetBattleActive") == true or Character ~= nil and (Character:GetAttribute("TradeLocked") == true or Character:GetAttribute("DungeonGuard") == true))))))) then
            v45 = true;
        elseif Character == nil or typeof(Character:GetAttribute("WorldName")) ~= "string" then
            v45 = false;
        else
            local Attribute = Character:GetAttribute("WorldName");

            if string.sub(Attribute, 1, 5) == "RIFT_" then
                v45 = true;
            else
                local Attribute2 = Character:GetAttribute("WorldName");

                if string.sub(Attribute2, 1, 6) == "DINER_" then
                    v45 = true;
                else
                    local Attribute3 = Character:GetAttribute("WorldName");
                    v45 = string.sub(Attribute3, 1, 8) == "DUNGEON_";
                end;
            end;
        end;

        return v45;
    end;

    local function isMobileHud() -- Line: 485
        -- upvalues: HudDevice (ref), u25 (copy), UserInputService (ref)
        local v46 = HudDevice.Compact(u25) or UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch;

        return v46;
    end;

    local function canAct() -- Line: 490
        -- upvalues: u42 (ref), PetCompanion (ref), u26 (copy), inSpecialMode (copy)
        local v47 = not u42 and PetCompanion.HasMeteoricStrike(u26.Character) and not inSpecialMode();

        return v47;
    end;

    local function getState() -- Line: 494
        -- upvalues: FyreflyCoreConfig (ref), u26 (copy), RESONANCE_ATTR (ref), u38 (ref), u42 (ref), PetCompanion (ref), inSpecialMode (copy), BATTERY_ATTR (ref), strikeCooldown (ref), u39 (ref), u43 (ref)
        local v48 = FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR));
        local v49 = u38 - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v49);
        local v50 = math_max_ret > 0.05;
        local v51 = not v50 and 0 or math_max_ret;
        local v52 = not u42 and PetCompanion.HasMeteoricStrike(u26.Character) and not inSpecialMode();
        local v53 = FyreflyCoreConfig.ClampBattery(u26:GetAttribute(BATTERY_ATTR), v48.maxBattery);
        local v54;

        if v50 and strikeCooldown > 0 then
            v54 = strikeCooldown;
        else
            v54 = v48.strikeCooldown;
        end;

        return {
            canUse = v52,
            available = v52,
            cooling = v50,
            cooldownRemaining = v51,
            remaining = v51,
            cooldownTotal = v54,
            pending = u39,
            battery = v53,
            maxBattery = v48.maxBattery,
            unlimited = v48.unlimited,
            resonance = v48.resonance,
            sovereign = v48.sovereign,
            autoOn = u43
        };
    end;

    local function notifyState() -- Line: 520
        -- upvalues: u42 (ref), u25 (copy), u38 (ref), u39 (ref), BindableEvent (copy), getState (copy)
        if u42 then
            return;
        end;

        local v55;

        if u38 > 0 then
            v55 = u38;
        else
            v55 = nil;
        end;

        u25:SetAttribute("MeteoricCooldownUntil", v55);
        u25:SetAttribute("MeteoricPending", u39 and true or nil);
        BindableEvent:Fire((getState()));
    end;

    local function attachFyreflyRemote(p56: userdata) -- Line: 527
        -- upvalues: u31 (ref), u44 (ref), u42 (ref), u43 (ref), u25 (copy), u38 (ref), u39 (ref), BindableEvent (copy), getState (copy)
        if u31 == p56 and u44 then
            return;
        end;

        if u44 then
            u44:Disconnect();
            u44 = nil;
        end;

        u31 = p56;
        u44 = p56.OnClientEvent:Connect(function(p57, p58) -- Line: 534
            -- upvalues: u42 (ref), u43 (ref), u25 (ref), u38 (ref), u39 (ref), BindableEvent (ref), getState (ref)
            if u42 then
                return;
            end;

            if (p57 == "Open" or p57 == "State") and (typeof(p58) == "table" and (typeof(p58.autoOn) == "boolean" and u43 ~= p58.autoOn)) then
                u43 = p58.autoOn;

                if u42 then
                    return;
                end;

                local v59;

                if u38 > 0 then
                    v59 = u38;
                else
                    v59 = nil;
                end;

                u25:SetAttribute("MeteoricCooldownUntil", v59);
                u25:SetAttribute("MeteoricPending", u39 and true or nil);
                BindableEvent:Fire((getState()));
            end;
        end);
    end;

    if u31 then
        local v60 = u31;

        if u31 ~= v60 or not u44 then
            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            u31 = v60;
            u44 = v60.OnClientEvent:Connect(function(p61, p62) -- Line: 534
                -- upvalues: u42 (ref), u43 (ref), u25 (copy), u38 (ref), u39 (ref), BindableEvent (copy), getState (copy)
                if u42 then
                    return;
                end;

                if (p61 == "Open" or p61 == "State") and (typeof(p62) == "table" and (typeof(p62.autoOn) == "boolean" and u43 ~= p62.autoOn)) then
                    u43 = p62.autoOn;

                    if u42 then
                        return;
                    end;

                    local v63;

                    if u38 > 0 then
                        v63 = u38;
                    else
                        v63 = nil;
                    end;

                    u25:SetAttribute("MeteoricCooldownUntil", v63);
                    u25:SetAttribute("MeteoricPending", u39 and true or nil);
                    BindableEvent:Fire((getState()));
                end;
            end);
        end;
    end;

    table.insert(u32, Events.ChildAdded:Connect(function(p64: userdata) -- Line: 547
        -- upvalues: REMOTE_NAME (ref), u31 (ref), u44 (ref), u42 (ref), u43 (ref), u25 (copy), u38 (ref), u39 (ref), BindableEvent (copy), getState (copy)
        if p64.Name == REMOTE_NAME and p64:IsA("RemoteEvent") then
            if u31 == p64 and u44 then
                return;
            end;

            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            u31 = p64;
            u44 = p64.OnClientEvent:Connect(function(p65, p66) -- Line: 534
                -- upvalues: u42 (ref), u43 (ref), u25 (ref), u38 (ref), u39 (ref), BindableEvent (ref), getState (ref)
                if u42 then
                    return;
                end;

                if (p65 == "Open" or p65 == "State") and (typeof(p66) == "table" and (typeof(p66.autoOn) == "boolean" and u43 ~= p66.autoOn)) then
                    u43 = p66.autoOn;

                    if u42 then
                        return;
                    end;

                    local v67;

                    if u38 > 0 then
                        v67 = u38;
                    else
                        v67 = nil;
                    end;

                    u25:SetAttribute("MeteoricCooldownUntil", v67);
                    u25:SetAttribute("MeteoricPending", u39 and true or nil);
                    BindableEvent:Fire((getState()));
                end;
            end);
        end;
    end));

    local function readTouchRect(p68: userdata, p69: string, p70: string, p71) -- Line: 553
        local Attribute = p68:GetAttribute(p69);

        if typeof(Attribute) == "Rect" and (Attribute.Width > 10 and Attribute.Height > 10) then
            local v72 = p68.AbsolutePosition - p71;

            return Rect.new(Attribute.Min + v72, Attribute.Max + v72);
        end;

        local v73 = p68:FindFirstChild(p70);

        if not (v73 and (v73:IsA("GuiObject") and (v73.Visible and v73.AbsoluteSize.X > 10))) then
            return nil;
        end;

        local v74 = v73.AbsolutePosition - p71;

        return Rect.new(v74, v74 + v73.AbsoluteSize);
    end;

    local function place() -- Line: 567
        -- upvalues: u25 (copy), UserInputService (ref), u36 (copy), u37 (copy), Frame2 (copy), u27 (copy), readTouchRect (copy)
        local AbsoluteSize = u25.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            return;
        end;

        local AbsolutePosition = u25.AbsolutePosition;
        local v75 = UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch;
        local _ = AbsoluteSize.X < 836 and true or AbsoluteSize.Y < 430;
        local v76 = AbsoluteSize.X < 590;
        local v77 = 54;
        local v78 = 54;
        u36.Size = UDim2.fromOffset(v77, v77);
        u37.Size = UDim2.fromOffset(v78, v78);
        Frame2.Visible = not v75 and UserInputService.KeyboardEnabled;
        local Attribute = u25:GetAttribute("HudColumnLeft");
        local Attribute2 = u25:GetAttribute("HudColumnBottom");

        if typeof(Attribute) ~= "number" then
            Attribute = AbsoluteSize.X;
        end;

        local v79 = typeof(Attribute2) ~= "number" and 0 or Attribute2;
        local v80;

        if v75 then
            v80 = u27:FindFirstChild("TopianTouchControls");
        else
            v80 = nil;
        end;

        if not (v80 and v80:IsA("ScreenGui")) then
            v80 = nil;
        end;

        local v81, v82, v83, v84;

        if v75 then
            local v85;

            if v80 then
                v85 = readTouchRect(v80, "JumpRect", "Jump", AbsolutePosition);
            else
                v85 = nil;
            end;

            local v86;

            if v80 then
                v86 = readTouchRect(v80, "PunchRect", "Punch", AbsolutePosition);
            else
                v86 = nil;
            end;

            local _ = AbsoluteSize.Y - 120;
            local _ = AbsoluteSize.X - 12;
            local v87, v88;

            if v85 and v86 then
                v87 = math.min(v85.Min.Y, v86.Min.Y);
                v88 = v86.Max.X;
            elseif v85 then
                v87 = v85.Min.Y;
                v88 = v85.Max.X;
            elseif v86 then
                v87 = v86.Min.Y;
                v88 = v86.Max.X;
            elseif v76 then
                v87 = AbsoluteSize.Y - 136;
                v88 = AbsoluteSize.X - 12;
            else
                v87 = AbsoluteSize.Y - 118;
                v88 = AbsoluteSize.X - 18;
            end;

            local math_round_ret = math.round(v87 - 12);
            v81 = math.clamp(math_round_ret, v77 + 12, AbsoluteSize.Y - 12);

            if v81 - v77 < v79 + 28 then
                v88 = math.min(v88, Attribute - 10);
            end;

            local math_round_ret2 = math.round(v88);
            v82 = math.clamp(math_round_ret2, v78 + 8 + v77 + 12, AbsoluteSize.X - 10);
            v83 = v82 - v77 - 8;
            v84 = v81;
        else
            if v76 then
                v82 = AbsoluteSize.X - 12;
                v81 = AbsoluteSize.Y - 116;
            else
                v82 = AbsoluteSize.X - 14;
                v81 = AbsoluteSize.Y - 108;
            end;

            local v89 = v82 - v77;
            v83 = v82 - math.floor((v77 - v78) * 0.5);
            v84 = v81 - v77 - 8;
            local v90 = v84 - v78;
            local v91;

            if Attribute - 6 <= v83 then
                v91 = v90 < v79 + 6;
            else
                v91 = false;
            end;

            if v91 or v90 < 10 then
                v83 = v89 - 8;
                v84 = v81;
            end;
        end;

        local math_round_ret = math.round(v82);
        local math_clamp_ret = math.clamp(math_round_ret, v77 + 8, AbsoluteSize.X - 8);
        local math_round_ret2 = math.round(v81);
        local math_clamp_ret2 = math.clamp(math_round_ret2, v77 + 8, AbsoluteSize.Y - 8);
        local math_round_ret3 = math.round(v83);
        local math_clamp_ret3 = math.clamp(math_round_ret3, v78 + 8, AbsoluteSize.X - 8);
        local math_round_ret4 = math.round(v84);
        local math_clamp_ret4 = math.clamp(math_round_ret4, v78 + 8, AbsoluteSize.Y - 8);
        u36.Position = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
        u37.Position = UDim2.fromOffset(math_clamp_ret3, math_clamp_ret4);
    end;

    local function paintCoreState(p92: boolean?) -- Line: 661
        -- upvalues: FyreflyCoreConfig (ref), u26 (copy), RESONANCE_ATTR (ref), ChatFill2 (copy), Primary (ref), u37 (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret (ref), TextLabel4 (copy), Color3_new_ret (ref), Frame5 (copy), BATTERY_ATTR (ref), Disabled (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret8 (ref), u42 (ref), u25 (copy), u38 (ref), u39 (ref), BindableEvent (copy), getState (copy)
        local v93 = FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR));

        if v93.unlimited then
            if ChatFill2 then
                ChatFill2.BackgroundColor3 = Primary;
            end;

            local v94;

            if v93.sovereign then
                v94 = Color3_fromRGB_ret5;
            else
                v94 = Color3_fromRGB_ret;
            end;

            u37.ImageColor3 = v94;
            TextLabel4.TextColor3 = Color3_new_ret;
            TextLabel4.Text = "INF";
            Frame5.Visible = true;
            Frame5.Size = UDim2.fromScale(1, 1);
            local v95;

            if v93.sovereign then
                v95 = Color3_fromRGB_ret5;
            else
                v95 = Color3_fromRGB_ret;
            end;

            Frame5.BackgroundColor3 = v95;
        else
            local Attribute = u26:GetAttribute(BATTERY_ATTR);
            local v96 = FyreflyCoreConfig.ClampBattery(Attribute, v93.maxBattery);
            local v97 = v96 / math.max(1, v93.maxBattery);
            local math_clamp_ret = math.clamp(v97, 0, 1);
            local math_floor_ret = math.floor(math_clamp_ret * 100 + 0.5);
            local math_clamp_ret2 = math.clamp(math_floor_ret, 0, 100);
            local v98 = v96 > 0;

            if ChatFill2 then
                local v99;

                if v98 then
                    v99 = Primary;
                else
                    v99 = Disabled;
                end;

                ChatFill2.BackgroundColor3 = v99;
            end;

            local v100;

            if v98 then
                v100 = Color3_fromRGB_ret;
            else
                v100 = Color3_fromRGB_ret2;
            end;

            u37.ImageColor3 = v100;
            local v101;

            if v98 then
                v101 = Color3_new_ret;
            else
                v101 = Color3_fromRGB_ret8;
            end;

            TextLabel4.TextColor3 = v101;
            TextLabel4.Text = string.format("%d%%", math_clamp_ret2);

            if v98 then
                Frame5.Visible = true;
                Frame5.Size = UDim2.fromScale(math.max(0.06, math_clamp_ret), 1);
                local v102;

                if math_clamp_ret <= 0.25 then
                    v102 = Color3_fromRGB_ret5;
                else
                    v102 = Color3_fromRGB_ret;
                end;

                Frame5.BackgroundColor3 = v102;
            else
                Frame5.Visible = false;
                Frame5.Size = UDim2.fromScale(0, 1);
            end;
        end;

        if not p92 then
            if u42 then
                return;
            end;

            local v103;

            if u38 > 0 then
                v103 = u38;
            else
                v103 = nil;
            end;

            u25:SetAttribute("MeteoricCooldownUntil", v103);
            u25:SetAttribute("MeteoricPending", u39 and true or nil);
            BindableEvent:Fire((getState()));
        end;
    end;

    local function paintState(p104: boolean?) -- Line: 701
        -- upvalues: FyreflyCoreConfig (ref), u26 (copy), RESONANCE_ATTR (ref), u38 (ref), u39 (ref), Disabled (ref), Primary (ref), ChatFill (copy), u36 (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), ImageLabel (copy), Frame2 (copy), InventoryChrome (ref), strikeCooldown (ref), Frame (copy), TextLabel (copy), u42 (ref), u25 (copy), BindableEvent (copy), getState (copy)
        local v105 = FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR));
        local v106 = u38 - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v106);
        local v107 = math_max_ret > 0.05;
        local v108;

        if v107 or u39 then
            v108 = Disabled;
        else
            v108 = Primary;
        end;

        if ChatFill then
            ChatFill.BackgroundColor3 = v108;
        end;

        local v109;

        if v107 or u39 then
            v109 = Color3_fromRGB_ret2;
        else
            v109 = Color3_fromRGB_ret;
        end;

        u36.ImageColor3 = v109;
        ImageLabel.ImageTransparency = v107 and 0.52 or (u39 and 0.35 or 0);
        local v110;

        if v107 or u39 then
            v110 = Disabled;
        else
            v110 = InventoryChrome.ButtonColors.Secondary;
        end;

        Frame2.BackgroundColor3 = v110;

        if v107 then
            local v111;

            if strikeCooldown > 0 then
                v111 = strikeCooldown;
            else
                v111 = v105.strikeCooldown;
            end;

            local v112 = math_max_ret / math.max(0.1, v111);
            local math_clamp_ret = math.clamp(v112, 0, 1);
            local math_max_ret2 = math.max(0, u36.AbsoluteSize.Y - 12);
            Frame.Visible = true;
            Frame.Size = UDim2.new(1, -10, 0, (math.round(math_max_ret2 * math_clamp_ret)));
            TextLabel.Visible = true;
            TextLabel.Text = string.format("%ds", (math.ceil(math_max_ret)));
        elseif u39 then
            Frame.Visible = false;
            TextLabel.Visible = true;
            TextLabel.Text = "...";
        else
            Frame.Visible = false;
            TextLabel.Visible = false;
            TextLabel.Text = "";
        end;

        if not p104 then
            if u42 then
                return;
            end;

            local v113;

            if u38 > 0 then
                v113 = u38;
            else
                v113 = nil;
            end;

            u25:SetAttribute("MeteoricCooldownUntil", v113);
            u25:SetAttribute("MeteoricPending", u39 and true or nil);
            BindableEvent:Fire((getState()));
        end;
    end;

    local function startCooldownTicker() -- Line: 734
        -- upvalues: u41 (ref), u42 (ref), paintState (copy), u38 (ref), strikeCooldown (ref), FyreflyCoreConfig (ref), u26 (copy), RESONANCE_ATTR (ref)
        if u41 then
            return;
        end;

        u41 = true;
        task.spawn(function() -- Line: 737
            -- upvalues: u42 (ref), paintState (ref), u38 (ref), strikeCooldown (ref), FyreflyCoreConfig (ref), u26 (ref), RESONANCE_ATTR (ref), u41 (ref)
            while not u42 do
                paintState();

                if u38 <= workspace:GetServerTimeNow() then
                    u38 = 0;
                    strikeCooldown = FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR)).strikeCooldown;
                    paintState();
                    break;
                end;

                task.wait(0.1);
            end;

            u41 = false;
        end);
    end;

    local function refresh() -- Line: 752
        -- upvalues: u42 (ref), PetCompanion (ref), u26 (copy), inSpecialMode (copy), HudDevice (ref), u25 (copy), UserInputService (ref), u36 (copy), u37 (copy), place (copy), paintState (copy), paintCoreState (copy), u38 (ref), u39 (ref), BindableEvent (copy), getState (copy)
        if u42 then
            return;
        end;

        local v114 = not u42 and PetCompanion.HasMeteoricStrike(u26.Character) and not inSpecialMode();

        if v114 then
            local v115 = HudDevice.Compact(u25) or UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch;
            v114 = not v115;
        end;

        u36.Visible = v114;
        u37.Visible = v114;

        if v114 then
            place();
        end;

        paintState(true);
        paintCoreState(true);

        if u42 then
            return;
        end;

        local v116;

        if u38 > 0 then
            v116 = u38;
        else
            v116 = nil;
        end;

        u25:SetAttribute("MeteoricCooldownUntil", v116);
        u25:SetAttribute("MeteoricPending", u39 and true or nil);
        BindableEvent:Fire((getState()));
    end;

    local function openFyreflyCore() -- Line: 765
        -- upvalues: u42 (ref), PetCompanion (ref), u26 (copy), inSpecialMode (copy), u29 (copy), u31 (ref), Events (copy), REMOTE_NAME (ref), u44 (ref), u43 (ref), u25 (copy), u38 (ref), u39 (ref), BindableEvent (copy), getState (copy), GameAudio (ref)
        local v117 = not u42 and PetCompanion.HasMeteoricStrike(u26.Character) and not inSpecialMode();

        if not v117 or u29() then
            return false;
        end;

        if not (u31 and u31.Parent) then
            local v118 = Events:FindFirstChild(REMOTE_NAME);

            if v118 and (v118:IsA("RemoteEvent") and (u31 ~= v118 or not u44)) then
                if u44 then
                    u44:Disconnect();
                    u44 = nil;
                end;

                u31 = v118;
                u44 = v118.OnClientEvent:Connect(function(p119, p120) -- Line: 534
                    -- upvalues: u42 (ref), u43 (ref), u25 (ref), u38 (ref), u39 (ref), BindableEvent (ref), getState (ref)
                    if u42 then
                        return;
                    end;

                    if (p119 == "Open" or p119 == "State") and (typeof(p120) == "table" and (typeof(p120.autoOn) == "boolean" and u43 ~= p120.autoOn)) then
                        u43 = p120.autoOn;

                        if u42 then
                            return;
                        end;

                        local v121;

                        if u38 > 0 then
                            v121 = u38;
                        else
                            v121 = nil;
                        end;

                        u25:SetAttribute("MeteoricCooldownUntil", v121);
                        u25:SetAttribute("MeteoricPending", u39 and true or nil);
                        BindableEvent:Fire((getState()));
                    end;
                end);
            end;
        end;

        if not u31 then
            return false;
        end;

        GameAudio.Play("Click");
        u31:FireServer("Open");

        return true;
    end;

    local function trigger() -- Line: 779
        -- upvalues: u42 (ref), PetCompanion (ref), u26 (copy), inSpecialMode (copy), u39 (ref), u29 (copy), u38 (ref), u30 (copy), u40 (ref), GameAudio (ref), paintState (copy), PetCompanionStrike (copy)
        local v122 = not u42 and PetCompanion.HasMeteoricStrike(u26.Character) and not inSpecialMode();

        if not v122 or (u39 or u29()) then
            return false;
        end;

        if workspace:GetServerTimeNow() < u38 then
            return false;
        end;

        local v123 = u30();

        if not v123 then
            return false;
        end;

        u39 = true;
        u40 = u40 + 1;
        local u124 = u40;
        GameAudio.Play("Click");
        paintState();
        PetCompanionStrike:FireServer(v123);
        task.delay(1.5, function() -- Line: 791
            -- upvalues: u39 (ref), u40 (ref), u124 (copy), u42 (ref), paintState (ref)
            if u39 and (u40 == u124 and not u42) then
                u39 = false;
                paintState();
            end;
        end);

        return true;
    end;

    table.insert(u32, u36.Activated:Connect(function() -- Line: 800
        -- upvalues: trigger (copy)
        trigger();
    end));
    table.insert(u32, u37.Activated:Connect(function() -- Line: 801
        -- upvalues: openFyreflyCore (copy)
        openFyreflyCore();
    end));
    table.insert(u32, UserInputService.InputBegan:Connect(function(p125: userdata, p126: boolean) -- Line: 803
        -- upvalues: u42 (ref), PetCompanion (ref), u26 (copy), inSpecialMode (copy), UserInputService (ref), R (ref), trigger (copy)
        if not p126 then
            local v127 = not u42 and PetCompanion.HasMeteoricStrike(u26.Character) and not inSpecialMode();

            if v127 and not UserInputService:GetFocusedTextBox() then
                if p125.KeyCode == R then
                    trigger();
                end;
            end;
        end;
    end));
    table.insert(u32, PetCompanionStrike.OnClientEvent:Connect(function(p128, p129, p130, p131, p132, p133, p134, p135, p136, p137, p138) -- Line: 810
        -- upvalues: u42 (ref), u26 (copy), u39 (ref), strikeCooldown (ref), FyreflyCoreConfig (ref), RESONANCE_ATTR (ref), u38 (ref), u41 (ref), paintState (copy), playMeteoricExplosion (ref), u28 (copy)
        if u42 then
            return;
        end;

        if p128 == "Detonate" then
            if typeof(p136) ~= "number" or p136 <= 0 then
                p136 = nil;
            end;

            if typeof(p137) ~= "number" or p137 <= 0 then
                p137 = nil;
            end;

            local v139 = p138 == true;
            local Character = u26.Character;
            local v140;

            if Character then
                v140 = Character:GetAttribute("WorldName");
            else
                v140 = nil;
            end;

            local v141 = p130 == u26.UserId;

            if v141 then
                u39 = false;

                if p137 then
                    strikeCooldown = p137;
                else
                    strikeCooldown = FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR)).strikeCooldown;
                end;

                if typeof(p135) == "number" then
                    u38 = p135;

                    if not u41 then
                        u41 = true;
                        task.spawn(function() -- Line: 737
                            -- upvalues: u42 (ref), paintState (ref), u38 (ref), strikeCooldown (ref), FyreflyCoreConfig (ref), u26 (ref), RESONANCE_ATTR (ref), u41 (ref)
                            while not u42 do
                                paintState();

                                if u38 <= workspace:GetServerTimeNow() then
                                    u38 = 0;
                                    strikeCooldown = FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR)).strikeCooldown;
                                    paintState();
                                    break;
                                end;

                                task.wait(0.1);
                            end;

                            u41 = false;
                        end);
                    end;
                else
                    paintState();
                end;
            end;

            if typeof(p133) == "Vector3" and (v140 == nil or v140 == p129) then
                playMeteoricExplosion(p133, v141, p136, v139);
            end;
        elseif p128 == "Refused" then
            u39 = false;
            paintState();

            if typeof(p129) == "string" and p129 ~= "" then
                u28(p129);
            end;
        elseif p128 == "Cooldown" then
            u39 = false;

            if typeof(p129) == "number" then
                u38 = p129;

                if typeof(p130) == "number" and p130 > 0 then
                    strikeCooldown = p130;
                elseif strikeCooldown <= 0 then
                    strikeCooldown = FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR)).strikeCooldown;
                end;

                if u41 then
                    return;
                end;

                u41 = true;
                task.spawn(function() -- Line: 737
                    -- upvalues: u42 (ref), paintState (ref), u38 (ref), strikeCooldown (ref), FyreflyCoreConfig (ref), u26 (ref), RESONANCE_ATTR (ref), u41 (ref)
                    while not u42 do
                        paintState();

                        if u38 <= workspace:GetServerTimeNow() then
                            u38 = 0;
                            strikeCooldown = FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR)).strikeCooldown;
                            paintState();
                            break;
                        end;

                        task.wait(0.1);
                    end;

                    u41 = false;
                end);

                return;
            end;

            paintState();
        end;
    end));

    local function watchCharacter(p142: userdata?) -- Line: 874
        -- upvalues: u33 (copy), u43 (ref), refresh (copy), u42 (ref), PetCompanion (ref), u26 (copy), inSpecialMode (copy), HudDevice (ref), u25 (copy), UserInputService (ref), u36 (copy), u37 (copy), place (copy), paintState (copy), paintCoreState (copy), u38 (ref), u39 (ref), BindableEvent (copy), getState (copy)
        for _, v in ipairs(u33) do
            v:Disconnect();
        end;

        table.clear(u33);
        u43 = false;

        if p142 then
            for _, v in ipairs({ "HandId", "TradeLocked", "DungeonGuard" }) do
                local AttributeChangedSignal = p142:GetAttributeChangedSignal(v);
                table.insert(u33, AttributeChangedSignal:Connect(refresh));
            end;

            local AttributeChangedSignal = p142:GetAttributeChangedSignal("WorldName");
            table.insert(u33, AttributeChangedSignal:Connect(function() -- Line: 882
                -- upvalues: u43 (ref), u42 (ref), PetCompanion (ref), u26 (ref), inSpecialMode (ref), HudDevice (ref), u25 (ref), UserInputService (ref), u36 (ref), u37 (ref), place (ref), paintState (ref), paintCoreState (ref), u38 (ref), u39 (ref), BindableEvent (ref), getState (ref)
                u43 = false;

                if u42 then
                    return;
                end;

                local v143 = not u42 and PetCompanion.HasMeteoricStrike(u26.Character) and not inSpecialMode();

                if v143 then
                    local v144 = HudDevice.Compact(u25) or UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch;
                    v143 = not v144;
                end;

                u36.Visible = v143;
                u37.Visible = v143;

                if v143 then
                    place();
                end;

                paintState(true);
                paintCoreState(true);

                if u42 then
                    return;
                end;

                local v145;

                if u38 > 0 then
                    v145 = u38;
                else
                    v145 = nil;
                end;

                u25:SetAttribute("MeteoricCooldownUntil", v145);
                u25:SetAttribute("MeteoricPending", u39 and true or nil);
                BindableEvent:Fire((getState()));
            end));
        end;

        if u42 then
            return;
        end;

        local v146 = not u42 and PetCompanion.HasMeteoricStrike(u26.Character) and not inSpecialMode();

        if v146 then
            local v147 = HudDevice.Compact(u25) or UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch;
            v146 = not v147;
        end;

        u36.Visible = v146;
        u37.Visible = v146;

        if v146 then
            place();
        end;

        paintState(true);
        paintCoreState(true);

        if u42 then
            return;
        end;

        local v148;

        if u38 > 0 then
            v148 = u38;
        else
            v148 = nil;
        end;

        u25:SetAttribute("MeteoricCooldownUntil", v148);
        u25:SetAttribute("MeteoricPending", u39 and true or nil);
        BindableEvent:Fire((getState()));
    end;

    table.insert(u32, u26.CharacterAdded:Connect(watchCharacter));
    local AttributeChangedSignal = u26:GetAttributeChangedSignal(BATTERY_ATTR);
    table.insert(u32, AttributeChangedSignal:Connect(function() -- Line: 891
        -- upvalues: paintCoreState (copy)
        paintCoreState();
    end));
    local AttributeChangedSignal2 = u26:GetAttributeChangedSignal(RESONANCE_ATTR);
    table.insert(u32, AttributeChangedSignal2:Connect(function() -- Line: 894
        -- upvalues: u42 (ref), u38 (ref), strikeCooldown (ref), FyreflyCoreConfig (ref), u26 (copy), RESONANCE_ATTR (ref), paintState (copy), paintCoreState (copy), u25 (copy), u39 (ref), BindableEvent (copy), getState (copy)
        if u42 then
            return;
        end;

        if u38 <= workspace:GetServerTimeNow() + 0.05 then
            strikeCooldown = FyreflyCoreConfig.TierFor(u26:GetAttribute(RESONANCE_ATTR)).strikeCooldown;
        end;

        paintState(true);
        paintCoreState(true);

        if u42 then
            return;
        end;

        local v149;

        if u38 > 0 then
            v149 = u38;
        else
            v149 = nil;
        end;

        u25:SetAttribute("MeteoricCooldownUntil", v149);
        u25:SetAttribute("MeteoricPending", u39 and true or nil);
        BindableEvent:Fire((getState()));
    end));

    for _, v in ipairs({ PetCompanion.OUT, "PetLeash", "PetBattleActive" }) do
        local AttributeChangedSignal3 = u26:GetAttributeChangedSignal(v);
        table.insert(u32, AttributeChangedSignal3:Connect(refresh));
    end;

    for _, v in ipairs({ "DialogOpen", "WorldMenuOpen", "StoreOpen", "PetBattleCamera" }) do
        local AttributeChangedSignal3 = u27:GetAttributeChangedSignal(v);
        table.insert(u32, AttributeChangedSignal3:Connect(refresh));
    end;

    for _, v in ipairs({ "DungeonMode", "HudHidden" }) do
        local AttributeChangedSignal3 = u25:GetAttributeChangedSignal(v);
        table.insert(u32, AttributeChangedSignal3:Connect(refresh));
    end;

    for _, v in ipairs({ "HudColumnLeft", "HudColumnBottom" }) do
        local AttributeChangedSignal3 = u25:GetAttributeChangedSignal(v);
        table.insert(u32, AttributeChangedSignal3:Connect(function() -- Line: 914
            -- upvalues: u36 (copy), place (copy)
            if u36.Visible then
                place();
            end;
        end));
    end;

    local PropertyChangedSignal = u25:GetPropertyChangedSignal("AbsoluteSize");
    table.insert(u32, PropertyChangedSignal:Connect(refresh));
    local PropertyChangedSignal2 = UserInputService:GetPropertyChangedSignal("PreferredInput");
    table.insert(u32, PropertyChangedSignal2:Connect(refresh));
    local u150 = {};

    local function watchTouchGui(p151: userdata) -- Line: 923
        -- upvalues: u150 (copy), u36 (copy), place (copy)
        if not p151:IsA("ScreenGui") or p151.Name ~= "TopianTouchControls" then
            return;
        end;

        for _, v in ipairs(u150) do
            v:Disconnect();
        end;

        table.clear(u150);

        for _, v in ipairs({ "JumpRect", "PunchRect", "MoveRect", "TouchBaseScale" }) do
            local AttributeChangedSignal3 = p151:GetAttributeChangedSignal(v);
            table.insert(u150, AttributeChangedSignal3:Connect(function() -- Line: 928
                -- upvalues: u36 (ref), place (ref)
                if u36.Visible then
                    place();
                end;
            end));
        end;

        if u36.Visible then
            place();
        end;
    end;

    local TopianTouchControls = u27:FindFirstChild("TopianTouchControls");

    if TopianTouchControls then
        watchTouchGui(TopianTouchControls);
    end;

    table.insert(u32, u27.ChildAdded:Connect(watchTouchGui));
    watchCharacter(u26.Character);

    return {
        Refresh = refresh,
        TriggerStrike = trigger,
        OpenCore = openFyreflyCore,
        CanUse = canAct,
        GetState = getState,

        OnStateChanged = function(p152: function) -- Line: 945, Name: OnStateChanged
            -- upvalues: BindableEvent (copy)
            return BindableEvent.Event:Connect(p152);
        end,

        Destroy = function() -- Line: 948, Name: Destroy
            -- upvalues: u42 (ref), u32 (copy), u33 (copy), u150 (copy), u44 (ref), u25 (copy), BindableEvent (copy), u36 (copy), u37 (copy)
            if u42 then
                return;
            end;

            u42 = true;

            for _, v in ipairs(u32) do
                v:Disconnect();
            end;

            for _, v in ipairs(u33) do
                v:Disconnect();
            end;

            for _, v in ipairs(u150) do
                v:Disconnect();
            end;

            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            table.clear(u32);
            table.clear(u33);
            table.clear(u150);
            u25:SetAttribute("MeteoricCooldownUntil", nil);
            u25:SetAttribute("MeteoricPending", nil);
            BindableEvent:Destroy();

            if u36.Parent then
                u36:Destroy();
            end;

            if u37.Parent then
                u37:Destroy();
            end;
        end
    };
end;

return v1;