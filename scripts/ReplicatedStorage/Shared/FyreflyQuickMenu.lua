-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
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
local Color3_fromRGB_ret = Color3.fromRGB(30, 106, 138);
local Text = InventoryChrome.ButtonColors.Text;
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret2 = Color3.fromRGB(20, 107, 76);
local Color3_fromRGB_ret3 = Color3.fromRGB(200, 255, 233);
local Color3_fromRGB_ret4 = Color3.fromRGB(210, 238, 248);
local Color3_fromRGB_ret5 = Color3.fromRGB(24, 84, 120);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 176, 168);
local Color3_fromRGB_ret7 = Color3.fromRGB(10, 38, 52);
local Color3_fromRGB_ret8 = Color3.fromRGB(94, 242, 194);
local Color3_fromRGB_ret9 = Color3.fromRGB(84, 224, 174);
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 224, 140);
local u2 = AssetImages.Get("fyrefly_type_iv.png");
local BATTERY_ATTR = FyreflyCoreConfig.BATTERY_ATTR;
local RESONANCE_ATTR = FyreflyCoreConfig.RESONANCE_ATTR;
local METEORIC_COOLDOWN = PetCompanion.METEORIC_COOLDOWN;
local u3 = 4 * TileConfig.TILE_SIZE_X;
local TweenInfo_new_ret = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local u4 = { "DialogOpen", "WorldMenuOpen", "StoreOpen", "FyreflyPanelOpen", "FyreflyMarkMode", "PetBattleCamera", "PhoneChatOpen" };

local function characterRootPos(p5: userdata) -- Line: 92
    local Character = p5.Character;

    if not Character then
        return nil;
    end;

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        return HumanoidRootPart.Position;
    end;

    return nil;
end;

local function currentWorldEpoch(p6: userdata) -- Line: 102
    local Character = p6.Character;

    if not Character then
        return nil;
    end;

    local Attribute = Character:GetAttribute("WorldEpoch");

    if typeof(Attribute) == "number" then
        return Attribute;
    end;

    return nil;
end;

function v1.Mount(u7: userdata, u8: userdata, u9: any) -- Line: 109
    -- upvalues: ACCENT (copy), GameConsole (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u2 (copy), InventoryChrome (copy), Text (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret8 (copy), u4 (copy), HudDevice (copy), UserInputService (copy), GuiService (copy), RESONANCE_ATTR (copy), FyreflyCoreConfig (copy), METEORIC_COOLDOWN (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret10 (copy), BATTERY_ATTR (copy), Color3_fromRGB_ret6 (copy), TweenService (copy), TweenInfo_new_ret2 (copy), RunService (copy), u3 (copy), TweenInfo_new_ret (copy), GameAudio (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "FyreflyQuickMenu";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 19;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui:SetAttribute("TransientModal", true);
    ScreenGui.Parent = u7;
    local u10 = {};
    local u11 = nil;
    local u12 = nil;
    local u13 = false;
    local u14 = false;
    local u15 = 0;
    local u16 = 0;
    local u17 = 0;
    local u18 = nil;
    local u19 = nil;
    local u20 = nil;
    local u21 = "pet";
    local Vector2_zero = Vector2.zero;

    local function attachFocusRim(p22: userdata, p23: number) -- Line: 136
        -- upvalues: ACCENT (ref), u10 (copy)
        local Frame = Instance.new("Frame");
        Frame.Name = "FocusRim";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.Visible = false;
        Frame.ZIndex = p23;
        Frame.Parent = p22;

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
            Frame2.BackgroundColor3 = ACCENT;
            Frame2.BorderSizePixel = 0;
            Frame2.AnchorPoint = v.anc;
            Frame2.Position = v.pos;
            Frame2.Size = v.sz;
            Frame2.ZIndex = p23;
            Frame2.Parent = Frame;
        end;

        table.insert(u10, p22.SelectionGained:Connect(function() -- Line: 160
            -- upvalues: Frame (copy)
            Frame.Visible = true;
        end));
        table.insert(u10, p22.SelectionLost:Connect(function() -- Line: 161
            -- upvalues: Frame (copy)
            Frame.Visible = false;
        end));
    end;

    local TextButton = Instance.new("TextButton");
    TextButton.Name = "OutsideCatcher";
    TextButton.Text = "";
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.Active = true;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 1;
    TextButton.Parent = ScreenGui;
    local u24 = GameConsole.Box("ImageLabel", ScreenGui, "PopoverCard", Color3_fromRGB_ret, 0.14);
    u24.Active = true;
    u24.AnchorPoint = Vector2.new(0.5, 0.5);
    u24.Size = UDim2.fromOffset(256, 70);
    u24.ZIndex = 2;
    local ChatFill = u24:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 2;
    end;

    local UIScale = Instance.new("UIScale");
    UIScale.Name = "RevealScale";
    UIScale.Scale = 1;
    UIScale.Parent = u24;
    local u25, v26 = GameConsole.PixelButton(u24, "StrikeButton", Color3_fromRGB_ret2);
    u25.Size = UDim2.fromOffset(115, 48);
    u25.Position = UDim2.fromOffset(8, 10);
    u25.Selectable = true;
    u25.SelectionOrder = 1;
    u25.ZIndex = 5;
    v26.Visible = false;
    attachFocusRim(u25, 10);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "BurstIcon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u2;
    ImageLabel.ImageRectOffset = Vector2.new(384, 128);
    ImageLabel.ImageRectSize = Vector2.new(64, 64);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(22, 22);
    ImageLabel.Position = UDim2.fromOffset(8, 11);
    ImageLabel.ZIndex = 7;
    ImageLabel.Parent = u25;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.TextSize = 13;
    TextLabel.TextColor3 = Text;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.Text = "Strike";
    TextLabel.Position = UDim2.fromOffset(34, 6);
    TextLabel.Size = UDim2.fromOffset(72, 16);
    TextLabel.ZIndex = 8;
    TextLabel.Parent = u25;
    InventoryChrome.Shadow(TextLabel);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Status";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = InventoryChrome.FONT;
    TextLabel2.TextSize = 11;
    TextLabel2.TextColor3 = Color3_fromRGB_ret3;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.Text = "READY";
    TextLabel2.Position = UDim2.fromOffset(34, 21);
    TextLabel2.Size = UDim2.fromOffset(72, 14);
    TextLabel2.ZIndex = 8;
    TextLabel2.Parent = u25;
    InventoryChrome.Shadow(TextLabel2);
    local Frame = Instance.new("Frame");
    Frame.Name = "CooldownTrack";
    Frame.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame.BorderSizePixel = 0;
    Frame.Position = UDim2.fromOffset(8, 37);
    Frame.Size = UDim2.fromOffset(97, 4);
    Frame.Visible = false;
    Frame.ZIndex = 7;
    Frame.Parent = u25;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "CooldownFill";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret9;
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2.fromScale(0, 1);
    Frame2.ZIndex = 8;
    Frame2.Parent = Frame;
    local u27, v28 = GameConsole.PixelButton(u24, "CoreButton", Color3_fromRGB_ret5);
    u27.Size = UDim2.fromOffset(115, 48);
    u27.Position = UDim2.fromOffset(129, 10);
    u27.Selectable = true;
    u27.SelectionOrder = 2;
    u27.ZIndex = 5;
    v28.Visible = false;
    attachFocusRim(u27, 10);
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Title";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = InventoryChrome.FONT;
    TextLabel3.TextSize = 13;
    TextLabel3.TextColor3 = Text;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel3.Text = "Core";
    TextLabel3.Position = UDim2.fromOffset(10, 8);
    TextLabel3.Size = UDim2.fromOffset(44, 16);
    TextLabel3.ZIndex = 8;
    TextLabel3.Parent = u27;
    InventoryChrome.Shadow(TextLabel3);
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Battery";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = InventoryChrome.FONT;
    TextLabel4.TextSize = 13;
    TextLabel4.TextColor3 = Text;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel4.Text = "0%";
    TextLabel4.Position = UDim2.fromOffset(52, 8);
    TextLabel4.Size = UDim2.fromOffset(51, 16);
    TextLabel4.ZIndex = 8;
    TextLabel4.Parent = u27;
    InventoryChrome.Shadow(TextLabel4);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "BatteryTrack";
    Frame3.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame3.BorderSizePixel = 0;
    Frame3.Position = UDim2.fromOffset(10, 29);
    Frame3.Size = UDim2.fromOffset(93, 6);
    Frame3.ZIndex = 7;
    Frame3.Parent = u27;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "BatteryInset";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Position = UDim2.fromOffset(1, 1);
    Frame4.Size = UDim2.new(1, -2, 1, -2);
    Frame4.ZIndex = 8;
    Frame4.Parent = Frame3;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "BatteryFill";
    Frame5.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame5.BorderSizePixel = 0;
    Frame5.Size = UDim2.fromScale(0, 1);
    Frame5.Visible = false;
    Frame5.ZIndex = 8;
    Frame5.Parent = Frame4;

    local function cancelTween() -- Line: 334
        -- upvalues: u12 (ref)
        if u12 then
            u12:Cancel();
            u12 = nil;
        end;
    end;

    local function stopRenderLoop() -- Line: 341
        -- upvalues: u11 (ref)
        if u11 then
            u11:Disconnect();
            u11 = nil;
        end;
    end;

    local function hasBlockingModal() -- Line: 348
        -- upvalues: u4 (ref), u7 (copy)
        for _, v in ipairs(u4) do
            if u7:GetAttribute(v) == true then
                return true;
            end;
        end;

        return false;
    end;

    local function isDesktopLayout() -- Line: 357
        -- upvalues: ScreenGui (copy), HudDevice (ref), UserInputService (ref)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            end;
        end;

        if HudDevice.Compact(ScreenGui) then
            return false;
        end;

        if UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch then
            return false;
        end;

        return AbsoluteSize.X >= 960;
    end;

    local function cardDimensions() -- Line: 370
        -- upvalues: ScreenGui (copy), HudDevice (ref), UserInputService (ref)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            end;
        end;

        local v29;

        if HudDevice.Compact(ScreenGui) or UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch then
            v29 = false;
        else
            v29 = AbsoluteSize.X >= 960;
        end;

        return 256, v29 and 72 or 70, v29 and 11 or 10;
    end;

    local function readTouchRect(p30: userdata, p31: string, p32: string, p33) -- Line: 377
        local Attribute = p30:GetAttribute(p31);

        if typeof(Attribute) == "Rect" and (Attribute.Width > 10 and Attribute.Height > 10) then
            local v34 = p30.AbsolutePosition - p33;

            return Rect.new(Attribute.Min + v34, Attribute.Max + v34);
        end;

        local v35 = p30:FindFirstChild(p32);

        if not (v35 and (v35:IsA("GuiObject") and (v35.Visible and v35.AbsoluteSize.X > 10))) then
            return nil;
        end;

        local v36 = v35.AbsolutePosition - p33;

        return Rect.new(v36, v36 + v35.AbsoluteSize);
    end;

    local function safeViewportBounds() -- Line: 391
        -- upvalues: ScreenGui (copy), GuiService (ref)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize = Vector2.new(800, 480);
            end;
        end;

        local v37 = 8;
        local v38 = 8;
        local v39 = AbsoluteSize.X - 8;
        local v40 = AbsoluteSize.Y - 8;
        local success, result = pcall(GuiService.GetInsetArea, GuiService, Enum.ScreenInsets.DeviceSafeInsets);

        if success and (typeof(result) == "Rect" and (result.Width > 0 and result.Height > 0)) then
            local v41 = math.round(result.Min.X) + 8;
            v37 = math.max(v37, v41);
            local v42 = math.round(result.Min.Y) + 8;
            v38 = math.max(v38, v42);
            local v43 = math.round(result.Max.X) - 8;
            v39 = math.min(v39, v43);
            local v44 = math.round(result.Max.Y) - 8;
            v40 = math.min(v40, v44);
        end;

        local GuiInset, v45 = GuiService:GetGuiInset();
        local v46 = math.round(GuiInset.X) + 8;
        local math_max_ret = math.max(v37, v46);
        local v47 = math.round(GuiInset.Y) + 8;
        local math_max_ret2 = math.max(v38, v47);
        local v48 = math.round(AbsoluteSize.X - v45.X) - 8;
        local math_min_ret = math.min(v39, v48);
        local v49 = math.round(AbsoluteSize.Y - v45.Y) - 8;

        return math_max_ret, math_max_ret2, math_min_ret, math.min(v40, v49), AbsoluteSize;
    end;

    local function clampAvoidTouchPads(p50: number, p51: number, p52: number, p53: number, p54: number, p55: number) -- Line: 418
        -- upvalues: UserInputService (ref), u7 (copy), ScreenGui (copy), readTouchRect (copy)
        if UserInputService.TouchEnabled then
            local TopianTouchControls = u7:FindFirstChild("TopianTouchControls");

            if TopianTouchControls and (TopianTouchControls:IsA("ScreenGui") and TopianTouchControls.Enabled) then
                local AbsolutePosition = ScreenGui.AbsolutePosition;
                local v56 = { readTouchRect(TopianTouchControls, "JumpRect", "Jump", AbsolutePosition), (readTouchRect(TopianTouchControls, "PunchRect", "Punch", AbsolutePosition)) };

                for _, v in ipairs(v56) do
                    if v then
                        local v57;

                        if p50 + p52 > v.Min.X - 6 then
                            v57 = p50 < v.Max.X + 6;
                        else
                            v57 = false;
                        end;

                        if v57 then
                            local v58 = math.round(v.Min.Y) - 8;
                            p55 = math.min(p55, v58);
                        end;
                    end;
                end;
            end;
        end;

        local math_round_ret = math.round(p51);
        local math_max_ret = math.max(p54, p55 - p53);

        return math.clamp(math_round_ret, p54, math_max_ret);
    end;

    local function applyCardLayout(p59: number, p60: number, p61: number, p62: number, p63: number) -- Line: 439
        -- upvalues: u24 (copy), u25 (copy), u27 (copy)
        u24.Size = UDim2.fromOffset(p59, p60);
        u25.Position = UDim2.fromOffset(8, p61);
        u27.Position = UDim2.fromOffset(129, p61);
        u24.Position = UDim2.fromOffset(math.round(p62 + p59 * 0.5), (math.round(p63 + p60 * 0.5)));
    end;

    local function positionNearPoint(p64) -- Line: 446
        -- upvalues: ScreenGui (copy), HudDevice (ref), UserInputService (ref), safeViewportBounds (copy), clampAvoidTouchPads (copy), applyCardLayout (copy)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            end;
        end;

        local v65;

        if HudDevice.Compact(ScreenGui) or UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch then
            v65 = false;
        else
            v65 = AbsoluteSize.X >= 960;
        end;

        local v66 = v65 and 72 or 70;
        local v67 = 256;
        local v68, v69, v70, v71 = safeViewportBounds();
        local math_round_ret = math.round(p64.X - v67 * 0.5);
        local math_max_ret = math.max(v68, v70 - v67);
        local math_clamp_ret = math.clamp(math_round_ret, v68, math_max_ret);
        local v72 = p64.Y - 24 - v66 - 14;

        if v69 > v72 then
            v72 = p64.Y + 24 + 14;
        end;

        applyCardLayout(v67, v66, v65 and 11 or 10, math_clamp_ret, (clampAvoidTouchPads(math_clamp_ret, v72, v67, v66, v69, v71)));
    end;

    local function positionNearGui(p73: userdata) -- Line: 457
        -- upvalues: ScreenGui (copy), HudDevice (ref), UserInputService (ref), safeViewportBounds (copy), clampAvoidTouchPads (copy), applyCardLayout (copy)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            end;
        end;

        local v74;

        if HudDevice.Compact(ScreenGui) or UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch then
            v74 = false;
        else
            v74 = AbsoluteSize.X >= 960;
        end;

        local v75 = v74 and 72 or 70;
        local v76 = 256;
        local v77, v78, v79, v80 = safeViewportBounds();
        local v81 = p73.AbsolutePosition - ScreenGui.AbsolutePosition;
        local AbsoluteSize2 = p73.AbsoluteSize;
        local v82, v83;

        if AbsoluteSize2.X > 64 then
            v82 = v81.X + AbsoluteSize2.X + 8;
            v83 = v81.Y + math.round((AbsoluteSize2.Y - v75) * 0.5);
        else
            v82 = v81.X;
            v83 = v81.Y + AbsoluteSize2.Y + 6;
        end;

        local math_round_ret = math.round(v82);
        local math_max_ret = math.max(v77, v79 - v76);
        local math_clamp_ret = math.clamp(math_round_ret, v77, math_max_ret);
        applyCardLayout(v76, v75, v74 and 11 or 10, math_clamp_ret, (clampAvoidTouchPads(math_clamp_ret, v83, v76, v75, v78, v80)));
    end;

    local function paintState() -- Line: 478
        -- upvalues: u13 (ref), u17 (ref), u9 (copy), u8 (copy), RESONANCE_ATTR (ref), FyreflyCoreConfig (ref), METEORIC_COOLDOWN (ref), u25 (copy), InventoryChrome (ref), ImageLabel (copy), TextLabel2 (copy), Color3_fromRGB_ret4 (ref), Frame (copy), Frame2 (copy), Text (ref), Color3_fromRGB_ret3 (ref), u27 (copy), TextLabel3 (copy), TextLabel4 (copy), Frame5 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret8 (ref), BATTERY_ATTR (ref), Color3_fromRGB_ret6 (ref)
        if u13 then
            return;
        end;

        u17 = os.clock();
        local State = u9.GetState();
        local Attribute = u8:GetAttribute(RESONANCE_ATTR);
        local v84 = FyreflyCoreConfig.TierFor(Attribute);
        local v85;

        if typeof(State.cooldownRemaining) == "number" then
            v85 = State.cooldownRemaining;
        else
            v85 = typeof(State.remaining) ~= "number" and 0 or State.remaining;
        end;

        local v86;

        if typeof(State.cooldownTotal) == "number" and State.cooldownTotal > 0 then
            v86 = State.cooldownTotal;
        elseif v84.strikeCooldown > 0 then
            v86 = v84.strikeCooldown;
        else
            v86 = METEORIC_COOLDOWN;
        end;

        local v87 = State.pending == true;

        if v85 > 0.05 then
            u25.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            ImageLabel.ImageTransparency = 0.45;
            TextLabel2.TextColor3 = Color3_fromRGB_ret4;
            TextLabel2.Text = string.format("%ds", (math.ceil(v85)));
            Frame.Visible = true;
            Frame2.Size = UDim2.fromScale(math.clamp(v85 / v86, 0, 1), 1);
        elseif v87 then
            u25.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            ImageLabel.ImageTransparency = 0.25;
            TextLabel2.TextColor3 = Text;
            TextLabel2.Text = "...";
            Frame.Visible = false;
        else
            u25.ImageColor3 = InventoryChrome.ButtonColors.Primary;
            ImageLabel.ImageTransparency = 0;
            TextLabel2.TextColor3 = Color3_fromRGB_ret3;
            TextLabel2.Text = "READY";
            Frame.Visible = false;
        end;

        if v84.unlimited then
            u27.ImageColor3 = InventoryChrome.ButtonColors.Secondary;
            TextLabel3.TextColor3 = Text;
            TextLabel4.TextColor3 = Text;
            TextLabel4.Text = "INF";
            Frame5.Visible = true;
            Frame5.Size = UDim2.fromScale(1, 1);
            local v88;

            if v84.sovereign then
                v88 = Color3_fromRGB_ret10;
            else
                v88 = Color3_fromRGB_ret8;
            end;

            Frame5.BackgroundColor3 = v88;

            return;
        end;

        local v89;

        if typeof(State.battery) == "number" then
            v89 = State.battery;
        else
            v89 = u8:GetAttribute(BATTERY_ATTR);
        end;

        local v90 = FyreflyCoreConfig.ClampBattery(v89, v84.maxBattery);
        local v91 = v90 / math.max(1, v84.maxBattery);
        local math_clamp_ret = math.clamp(v91, 0, 1);
        local math_floor_ret = math.floor(math_clamp_ret * 100 + 0.5);
        local math_clamp_ret2 = math.clamp(math_floor_ret, 0, 100);
        local v92 = v90 > 0;
        local v93;

        if v92 then
            v93 = InventoryChrome.ButtonColors.Secondary;
        else
            v93 = InventoryChrome.ButtonColors.Disabled;
        end;

        u27.ImageColor3 = v93;
        local v94;

        if v92 then
            if math_clamp_ret <= 0.25 then
                v94 = Color3_fromRGB_ret10;
            else
                v94 = Text;
            end;
        else
            v94 = Color3_fromRGB_ret6;
        end;

        TextLabel4.TextColor3 = v94;
        TextLabel4.Text = string.format("%d%%", math_clamp_ret2);

        if not v92 then
            Frame5.Visible = false;
            Frame5.Size = UDim2.fromScale(0, 1);

            return;
        end;

        Frame5.Visible = true;
        Frame5.Size = UDim2.fromScale(math.max(0.05, math_clamp_ret), 1);
        local v95;

        if math_clamp_ret <= 0.25 then
            v95 = Color3_fromRGB_ret10;
        else
            v95 = Color3_fromRGB_ret8;
        end;

        Frame5.BackgroundColor3 = v95;
    end;

    local function close(p96: boolean?) -- Line: 546
        -- upvalues: u14 (ref), ScreenGui (copy), u20 (ref), u18 (ref), u19 (ref), u11 (ref), u7 (copy), GuiService (ref), u15 (ref), u12 (ref), UIScale (copy), TweenService (ref), TweenInfo_new_ret2 (ref)
        if not (u14 or ScreenGui.Enabled) then
            return;
        end;

        u14 = false;
        u20 = nil;
        u18 = nil;
        u19 = nil;

        if u11 then
            u11:Disconnect();
            u11 = nil;
        end;

        u7:SetAttribute("FyreflyQuickMenuOpen", nil);

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            GuiService.SelectedObject = nil;
        end;

        u15 = u15 + 1;
        local u97 = u15;

        if u12 then
            u12:Cancel();
            u12 = nil;
        end;

        if p96 or (GuiService.ReducedMotionEnabled or not ScreenGui.Enabled) then
            UIScale.Scale = 1;
            ScreenGui.Enabled = false;

            return;
        end;

        local v98 = TweenService:Create(UIScale, TweenInfo_new_ret2, {
            Scale = 0.94
        });
        u12 = v98;
        v98.Completed:Once(function() -- Line: 567
            -- upvalues: u15 (ref), u97 (copy), u14 (ref), u12 (ref), UIScale (ref), ScreenGui (ref)
            if u15 ~= u97 or u14 then
                return;
            end;

            u12 = nil;
            UIScale.Scale = 1;
            ScreenGui.Enabled = false;
        end);
        v98:Play();
    end;

    local function startRenderLoop() -- Line: 576
        -- upvalues: u11 (ref), RunService (ref), u13 (ref), u14 (ref), u9 (copy), hasBlockingModal (copy), ScreenGui (copy), u20 (ref), u18 (ref), u19 (ref), u7 (copy), GuiService (ref), u15 (ref), u12 (ref), UIScale (copy), u8 (copy), u3 (ref), close (copy), u17 (ref), paintState (copy)
        if u11 then
            u11:Disconnect();
            u11 = nil;
        end;

        u11 = RunService.RenderStepped:Connect(function() -- Line: 578
            -- upvalues: u13 (ref), u14 (ref), u11 (ref), u9 (ref), hasBlockingModal (ref), ScreenGui (ref), u20 (ref), u18 (ref), u19 (ref), u7 (ref), GuiService (ref), u15 (ref), u12 (ref), UIScale (ref), u8 (ref), u3 (ref), close (ref), u17 (ref), paintState (ref)
            if u13 or not u14 then
                if u11 then
                    u11:Disconnect();
                    u11 = nil;
                end;

                return;
            end;

            if not u9.CanUse() or hasBlockingModal() then
                if not (u14 or ScreenGui.Enabled) then
                    return;
                end;

                u14 = false;
                u20 = nil;
                u18 = nil;
                u19 = nil;

                if u11 then
                    u11:Disconnect();
                    u11 = nil;
                end;

                u7:SetAttribute("FyreflyQuickMenuOpen", nil);

                if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                    GuiService.SelectedObject = nil;
                end;

                u15 = u15 + 1;

                if u12 then
                    u12:Cancel();
                    u12 = nil;
                end;

                UIScale.Scale = 1;
                ScreenGui.Enabled = false;

                return;
            end;

            local Character = u8.Character;
            local v99;

            if Character then
                v99 = Character:GetAttribute("WorldEpoch");

                if typeof(v99) ~= "number" then
                    v99 = nil;
                end;
            else
                v99 = nil;
            end;

            if u19 == nil or v99 == u19 then
                if u18 then
                    local Character2 = u8.Character;
                    local v100;

                    if Character2 then
                        local HumanoidRootPart = Character2:FindFirstChild("HumanoidRootPart");

                        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                            v100 = HumanoidRootPart.Position;
                        else
                            v100 = nil;
                        end;
                    else
                        v100 = nil;
                    end;

                    if not v100 or u3 < (v100 - u18).Magnitude then
                        close(false);

                        return;
                    end;
                end;

                if os.clock() - u17 >= 0.1 then
                    paintState();
                end;

                return;
            end;

            if not (u14 or ScreenGui.Enabled) then
                return;
            end;

            u14 = false;
            u20 = nil;
            u18 = nil;
            u19 = nil;

            if u11 then
                u11:Disconnect();
                u11 = nil;
            end;

            u7:SetAttribute("FyreflyQuickMenuOpen", nil);

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            u15 = u15 + 1;

            if u12 then
                u12:Cancel();
                u12 = nil;
            end;

            UIScale.Scale = 1;
            ScreenGui.Enabled = false;
        end);
    end;

    local function reveal(p101: vector?) -- Line: 605
        -- upvalues: u13 (ref), u9 (copy), hasBlockingModal (copy), u14 (ref), u16 (ref), u18 (ref), u8 (copy), u19 (ref), u7 (copy), paintState (copy), u15 (ref), u12 (ref), ScreenGui (copy), GuiService (ref), UIScale (copy), TweenService (ref), TweenInfo_new_ret (ref), u11 (ref), RunService (ref), u20 (ref), u3 (ref), close (copy), u17 (ref)
        if u13 or (not u9.CanUse() or hasBlockingModal()) then
            return;
        end;

        u14 = true;
        u16 = os.clock();
        local Character = u8.Character;
        local v102;

        if Character then
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                v102 = HumanoidRootPart.Position;
            else
                v102 = nil;
            end;
        else
            v102 = nil;
        end;

        u18 = v102 or p101;
        local Character2 = u8.Character;
        local v103;

        if Character2 then
            v103 = Character2:GetAttribute("WorldEpoch");

            if typeof(v103) ~= "number" then
                v103 = nil;
            end;
        else
            v103 = nil;
        end;

        u19 = v103;
        u7:SetAttribute("FyreflyQuickMenuOpen", true);
        paintState();
        u15 = u15 + 1;

        if u12 then
            u12:Cancel();
            u12 = nil;
        end;

        ScreenGui.Enabled = true;

        if GuiService.ReducedMotionEnabled then
            UIScale.Scale = 1;
        else
            UIScale.Scale = 0.92;
            local u104 = TweenService:Create(UIScale, TweenInfo_new_ret, {
                Scale = 1
            });
            u12 = u104;
            u104.Completed:Once(function() -- Line: 622
                -- upvalues: u12 (ref), u104 (copy)
                if u12 == u104 then
                    u12 = nil;
                end;
            end);
            u104:Play();
        end;

        if u11 then
            u11:Disconnect();
            u11 = nil;
        end;

        u11 = RunService.RenderStepped:Connect(function() -- Line: 578
            -- upvalues: u13 (ref), u14 (ref), u11 (ref), u9 (ref), hasBlockingModal (ref), ScreenGui (ref), u20 (ref), u18 (ref), u19 (ref), u7 (ref), GuiService (ref), u15 (ref), u12 (ref), UIScale (ref), u8 (ref), u3 (ref), close (ref), u17 (ref), paintState (ref)
            if u13 or not u14 then
                if u11 then
                    u11:Disconnect();
                    u11 = nil;
                end;

                return;
            end;

            if not u9.CanUse() or hasBlockingModal() then
                if not (u14 or ScreenGui.Enabled) then
                    return;
                end;

                u14 = false;
                u20 = nil;
                u18 = nil;
                u19 = nil;

                if u11 then
                    u11:Disconnect();
                    u11 = nil;
                end;

                u7:SetAttribute("FyreflyQuickMenuOpen", nil);

                if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                    GuiService.SelectedObject = nil;
                end;

                u15 = u15 + 1;

                if u12 then
                    u12:Cancel();
                    u12 = nil;
                end;

                UIScale.Scale = 1;
                ScreenGui.Enabled = false;

                return;
            end;

            local Character3 = u8.Character;
            local v105;

            if Character3 then
                v105 = Character3:GetAttribute("WorldEpoch");

                if typeof(v105) ~= "number" then
                    v105 = nil;
                end;
            else
                v105 = nil;
            end;

            if u19 == nil or v105 == u19 then
                if u18 then
                    local Character4 = u8.Character;
                    local v106;

                    if Character4 then
                        local HumanoidRootPart = Character4:FindFirstChild("HumanoidRootPart");

                        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                            v106 = HumanoidRootPart.Position;
                        else
                            v106 = nil;
                        end;
                    else
                        v106 = nil;
                    end;

                    if not v106 or u3 < (v106 - u18).Magnitude then
                        close(false);

                        return;
                    end;
                end;

                if os.clock() - u17 >= 0.1 then
                    paintState();
                end;

                return;
            end;

            if not (u14 or ScreenGui.Enabled) then
                return;
            end;

            u14 = false;
            u20 = nil;
            u18 = nil;
            u19 = nil;

            if u11 then
                u11:Disconnect();
                u11 = nil;
            end;

            u7:SetAttribute("FyreflyQuickMenuOpen", nil);

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            u15 = u15 + 1;

            if u12 then
                u12:Cancel();
                u12 = nil;
            end;

            UIScale.Scale = 1;
            ScreenGui.Enabled = false;
        end);
    end;

    local function activateStrike() -- Line: 630
        -- upvalues: u13 (ref), u14 (ref), u16 (ref), u9 (copy), GameAudio (ref), paintState (copy), ScreenGui (copy), u20 (ref), u18 (ref), u19 (ref), u11 (ref), u7 (copy), GuiService (ref), u15 (ref), u12 (ref), UIScale (copy)
        if u13 or not u14 then
            return;
        end;

        if os.clock() - u16 < 0.15 then
            return;
        end;

        local State = u9.GetState();

        if State.pending == true then
            return;
        end;

        local v107;

        if typeof(State.cooldownRemaining) == "number" then
            v107 = State.cooldownRemaining;
        else
            v107 = typeof(State.remaining) ~= "number" and 0 or State.remaining;
        end;

        if v107 > 0.05 then
            GameAudio.Play("AlreadyUsed");
            paintState();

            return;
        end;

        if not u9.TriggerStrike() then
            paintState();

            return;
        end;

        if not (u14 or ScreenGui.Enabled) then
            return;
        end;

        u14 = false;
        u20 = nil;
        u18 = nil;
        u19 = nil;

        if u11 then
            u11:Disconnect();
            u11 = nil;
        end;

        u7:SetAttribute("FyreflyQuickMenuOpen", nil);

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            GuiService.SelectedObject = nil;
        end;

        u15 = u15 + 1;

        if u12 then
            u12:Cancel();
            u12 = nil;
        end;

        UIScale.Scale = 1;
        ScreenGui.Enabled = false;
    end;

    local function activateCore() -- Line: 654
        -- upvalues: u13 (ref), u14 (ref), ScreenGui (copy), u20 (ref), u18 (ref), u19 (ref), u11 (ref), u7 (copy), GuiService (ref), u15 (ref), u12 (ref), UIScale (copy), u9 (copy)
        if u13 or not u14 then
            return;
        end;

        if u14 or ScreenGui.Enabled then
            u14 = false;
            u20 = nil;
            u18 = nil;
            u19 = nil;

            if u11 then
                u11:Disconnect();
                u11 = nil;
            end;

            u7:SetAttribute("FyreflyQuickMenuOpen", nil);

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            u15 = u15 + 1;

            if u12 then
                u12:Cancel();
                u12 = nil;
            end;

            UIScale.Scale = 1;
            ScreenGui.Enabled = false;
        end;

        u9.OpenCore();
    end;

    table.insert(u10, TextButton.Activated:Connect(function() -- Line: 660
        -- upvalues: close (copy)
        close(false);
    end));
    table.insert(u10, TextButton.MouseButton2Click:Connect(function() -- Line: 661
        -- upvalues: close (copy)
        close(false);
    end));
    table.insert(u10, u25.Activated:Connect(activateStrike));
    table.insert(u10, u27.Activated:Connect(activateCore));

    if u9.OnStateChanged then
        table.insert(u10, u9.OnStateChanged(function() -- Line: 666
            -- upvalues: u14 (ref), u13 (ref), u9 (copy), ScreenGui (copy), u20 (ref), u18 (ref), u19 (ref), u11 (ref), u7 (copy), GuiService (ref), u15 (ref), u12 (ref), UIScale (copy), paintState (copy)
            if not u14 or u13 then
                return;
            end;

            if u9.CanUse() then
                paintState();

                return;
            end;

            if not (u14 or ScreenGui.Enabled) then
                return;
            end;

            u14 = false;
            u20 = nil;
            u18 = nil;
            u19 = nil;

            if u11 then
                u11:Disconnect();
                u11 = nil;
            end;

            u7:SetAttribute("FyreflyQuickMenuOpen", nil);

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            u15 = u15 + 1;

            if u12 then
                u12:Cancel();
                u12 = nil;
            end;

            UIScale.Scale = 1;
            ScreenGui.Enabled = false;
        end));
    end;

    local AttributeChangedSignal = u8:GetAttributeChangedSignal(RESONANCE_ATTR);
    table.insert(u10, AttributeChangedSignal:Connect(function() -- Line: 676
        -- upvalues: u14 (ref), u13 (ref), paintState (copy)
        if not u14 or u13 then
            return;
        end;

        paintState();
    end));
    table.insert(u10, UserInputService.InputBegan:Connect(function(p108: userdata, p109: boolean) -- Line: 681
        -- upvalues: u13 (ref), u14 (ref), close (copy), UserInputService (ref), GuiService (ref), u25 (copy), u27 (copy), activateStrike (copy), ScreenGui (copy), u20 (ref), u18 (ref), u19 (ref), u11 (ref), u7 (copy), u15 (ref), u12 (ref), UIScale (copy), u9 (copy)
        if u13 or not u14 then
            return;
        end;

        local KeyCode = p108.KeyCode;

        if KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
            close(false);

            return;
        end;

        if UserInputService:GetFocusedTextBox() then
            return;
        end;

        if KeyCode ~= Enum.KeyCode.Tab then
            if not (p109 or KeyCode ~= Enum.KeyCode.Return and KeyCode ~= Enum.KeyCode.Space) then
                local SelectedObject = GuiService.SelectedObject;

                if SelectedObject == u25 then
                    activateStrike();

                    return;
                end;

                if SelectedObject == u27 and not u13 then
                    if not u14 then
                        return;
                    end;

                    if u14 or ScreenGui.Enabled then
                        u14 = false;
                        u20 = nil;
                        u18 = nil;
                        u19 = nil;

                        if u11 then
                            u11:Disconnect();
                            u11 = nil;
                        end;

                        u7:SetAttribute("FyreflyQuickMenuOpen", nil);

                        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                            GuiService.SelectedObject = nil;
                        end;

                        u15 = u15 + 1;

                        if u12 then
                            u12:Cancel();
                            u12 = nil;
                        end;

                        UIScale.Scale = 1;
                        ScreenGui.Enabled = false;
                    end;

                    u9.OpenCore();
                end;
            end;

            return;
        end;

        local v110;

        if GuiService.SelectedObject == u25 then
            v110 = u27;
        else
            v110 = u25;
        end;

        GuiService.SelectedObject = v110;
    end));

    for _, v in ipairs(u4) do
        local AttributeChangedSignal2 = u7:GetAttributeChangedSignal(v);
        table.insert(u10, AttributeChangedSignal2:Connect(function() -- Line: 706
            -- upvalues: u14 (ref), u7 (copy), v (copy), ScreenGui (copy), u20 (ref), u18 (ref), u19 (ref), u11 (ref), GuiService (ref), u15 (ref), u12 (ref), UIScale (copy)
            if u14 and u7:GetAttribute(v) == true then
                if not (u14 or ScreenGui.Enabled) then
                    return;
                end;

                u14 = false;
                u20 = nil;
                u18 = nil;
                u19 = nil;

                if u11 then
                    u11:Disconnect();
                    u11 = nil;
                end;

                u7:SetAttribute("FyreflyQuickMenuOpen", nil);

                if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                    GuiService.SelectedObject = nil;
                end;

                u15 = u15 + 1;

                if u12 then
                    u12:Cancel();
                    u12 = nil;
                end;

                UIScale.Scale = 1;
                ScreenGui.Enabled = false;
            end;
        end));
    end;

    local PropertyChangedSignal = ScreenGui:GetPropertyChangedSignal("AbsoluteSize");
    table.insert(u10, PropertyChangedSignal:Connect(function() -- Line: 713
        -- upvalues: u14 (ref), u13 (ref), u21 (ref), u20 (ref), positionNearGui (copy), positionNearPoint (copy), Vector2_zero (ref)
        if not u14 or u13 then
            return;
        end;

        if u21 == "anchor" and (u20 and u20.Parent) then
            positionNearGui(u20);

            return;
        end;

        positionNearPoint(Vector2_zero);
    end));

    return {
        OpenAt = function(p111, p112: vector?) -- Line: 722, Name: openAt
            -- upvalues: u13 (ref), u9 (copy), hasBlockingModal (copy), u20 (ref), u21 (ref), Vector2_zero (ref), positionNearPoint (copy), reveal (copy)
            if u13 or (not u9.CanUse() or hasBlockingModal()) then
                return;
            end;

            u20 = nil;
            u21 = "pet";
            Vector2_zero = p111;
            positionNearPoint(p111);
            reveal(p112);
        end,

        ToggleNear = function(p113: userdata) -- Line: 731, Name: toggleNear
            -- upvalues: u13 (ref), u14 (ref), u20 (ref), close (copy), u9 (copy), hasBlockingModal (copy), u21 (ref), positionNearGui (copy), reveal (copy)
            if u13 then
                return;
            end;

            if u14 and u20 == p113 then
                close(false);

                return;
            end;

            if not u9.CanUse() or hasBlockingModal() then
                return;
            end;

            u20 = p113;
            u21 = "anchor";
            positionNearGui(p113);
            reveal(nil);
        end,

        Close = function() -- Line: 747, Name: Close
            -- upvalues: close (copy)
            close(false);
        end,

        IsOpen = function() -- Line: 748, Name: IsOpen
            -- upvalues: u14 (ref)
            return u14;
        end,

        Destroy = function() -- Line: 749, Name: Destroy
            -- upvalues: u13 (ref), u14 (ref), ScreenGui (copy), u20 (ref), u18 (ref), u19 (ref), u11 (ref), u7 (copy), GuiService (ref), u15 (ref), u12 (ref), UIScale (copy), u10 (copy)
            if u13 then
                return;
            end;

            if u14 or ScreenGui.Enabled then
                u14 = false;
                u20 = nil;
                u18 = nil;
                u19 = nil;

                if u11 then
                    u11:Disconnect();
                    u11 = nil;
                end;

                u7:SetAttribute("FyreflyQuickMenuOpen", nil);

                if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                    GuiService.SelectedObject = nil;
                end;

                u15 = u15 + 1;

                if u12 then
                    u12:Cancel();
                    u12 = nil;
                end;

                UIScale.Scale = 1;
                ScreenGui.Enabled = false;
            end;

            u13 = true;

            for _, v in ipairs(u10) do
                v:Disconnect();
            end;

            table.clear(u10);

            if ScreenGui.Parent then
                ScreenGui:Destroy();
            end;
        end
    };
end;

v1.mount = v1.Mount;

return v1;