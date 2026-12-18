-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameConsole = require(script_Parent.GameConsole);
local HudDevice = require(script_Parent.HudDevice);
local MomentumConfig = require(script_Parent.MomentumConfig);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(14, 48, 62);
local Color3_fromRGB_ret2 = Color3.fromRGB(122, 240, 206);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 214, 118);
local Color3_fromRGB_ret4 = Color3.fromRGB(92, 240, 190);
local string_format_ret = string.format("+%d%% GEMS", MomentumConfig.BONUS_PCT);

function v1.mount(u2: userdata, u3: userdata, u4: userdata) -- Line: 27
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), AssetImages (copy), InventoryChrome (copy), string_format_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), MomentumConfig (copy), HudDevice (copy)
    local u5 = GameConsole.Box("ImageLabel", u2, "MomentumPill", Color3_fromRGB_ret, 0.08);
    u5.AnchorPoint = Vector2.new(0, 0);
    u5.Size = UDim2.fromOffset(156, 28);
    u5.Position = UDim2.fromOffset(10, 72);
    u5.SliceScale = 0.6;
    u5.ImageColor3 = Color3_fromRGB_ret2;
    u5.Active = false;
    u5.Selectable = false;
    u5.Visible = false;
    u5.ZIndex = 6;
    local ChatFill = u5:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.Position = UDim2.fromOffset(4, 5);
        ChatFill.Size = UDim2.new(1, -10, 1, -11);
        ChatFill.ZIndex = 6;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "GemHolder";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Position = UDim2.fromOffset(8, 6);
    Frame.Size = UDim2.fromOffset(14, 14);
    Frame.ZIndex = 8;
    Frame.Parent = u5;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "GemIcon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = AssetImages.Get("cash_icon_overlay.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 8;
    ImageLabel.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "BonusLabel";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.Text = string_format_ret;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.TextSize = 12;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.Position = UDim2.fromOffset(25, 5);
    TextLabel.Size = UDim2.fromOffset(80, 17);
    TextLabel.ZIndex = 8;
    TextLabel.Parent = u5;
    InventoryChrome.Shadow(TextLabel);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "TimerLabel";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = InventoryChrome.FONT_SEMI;
    TextLabel2.Text = "00:00";
    TextLabel2.TextColor3 = Color3_fromRGB_ret4;
    TextLabel2.TextSize = 12;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.Position = UDim2.new(1, -50, 0, 5);
    TextLabel2.Size = UDim2.fromOffset(41, 17);
    TextLabel2.ZIndex = 8;
    TextLabel2.Parent = u5;
    InventoryChrome.Shadow(TextLabel2);
    local u6 = false;
    local u7 = false;
    local u8 = 0;
    local u9 = {};

    local function readUntil() -- Line: 103
        -- upvalues: u3 (copy), MomentumConfig (ref)
        local Attribute = u3:GetAttribute(MomentumConfig.ATTR_UNTIL);

        if typeof(Attribute) == "number" then
            return Attribute;
        end;

        return nil;
    end;

    local function isSuppressed() -- Line: 108
        -- upvalues: u2 (copy), u4 (copy), u3 (copy)
        return (u2:GetAttribute("DungeonMode") == true or (u2:GetAttribute("RiftMode") == true or (u2:GetAttribute("DinerMode") == true or (u2:GetAttribute("HudHidden") == true or (u2:GetAttribute("StoreOpen") == true or (u4:GetAttribute("StoreOpen") == true or (u4:GetAttribute("PetBattleCamera") == true or u4:GetAttribute("WorldMenuOpen") == true))))))) and true or u3:GetAttribute("PetBattleActive") == true;
    end;

    local function place() -- Line: 120
        -- upvalues: u2 (copy), HudDevice (ref), u5 (copy), TextLabel (copy), TextLabel2 (copy)
        local AbsoluteSize = u2.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local v10 = HudDevice.Compact(u2) or (AbsoluteSize.X < 590 and true or AbsoluteSize.Y < 430);
        local v11 = v10 and 152 or 158;
        local v12 = v10 and 11 or 12;
        u5.Size = UDim2.fromOffset(v11, 28);
        TextLabel.TextSize = v12;
        TextLabel2.TextSize = v12;
        TextLabel.Position = UDim2.fromOffset(25, 5);
        TextLabel.Size = UDim2.fromOffset(v11 - 76, 17);
        TextLabel2.Position = UDim2.new(1, -50, 0, 5);
        TextLabel2.Size = UDim2.fromOffset(41, 17);
        local Attribute = u2:GetAttribute("HudProfileLeft");
        local Attribute2 = u2:GetAttribute("HudProfileBottom");
        local Attribute3 = u2:GetAttribute("HudShortcutsBottom");
        local v13 = typeof(Attribute) ~= "number" and 10 or math.round(Attribute);
        local v14;

        if typeof(Attribute3) == "number" and typeof(Attribute2) == "number" then
            local math_max_ret = math.max(Attribute2, Attribute3);
            v14 = math.round(math_max_ret) + 6;
        else
            v14 = typeof(Attribute2) ~= "number" and 72 or math.round(Attribute2) + 6;
        end;

        local v15 = math.floor(AbsoluteSize.X) - v11 - 6;
        local math_max_ret = math.max(6, v15);
        local math_clamp_ret = math.clamp(v13, 6, math_max_ret);
        local v16 = math.floor(AbsoluteSize.Y) - 28 - 6;
        local math_max_ret2 = math.max(6, v16);
        local math_clamp_ret2 = math.clamp(v14, 6, math_max_ret2);
        u5.Position = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
    end;

    local u17 = nil;

    local function ensureTicker() -- Line: 159
        -- upvalues: u7 (ref), u6 (ref), u5 (copy), u3 (copy), MomentumConfig (ref), TextLabel2 (copy), u17 (ref)
        if u7 or u6 then
            return;
        end;

        u7 = true;
        task.spawn(function() -- Line: 164
            -- upvalues: u6 (ref), u5 (ref), u3 (ref), MomentumConfig (ref), TextLabel2 (ref), u7 (ref), u17 (ref)
            while not u6 and u5.Visible do
                local Attribute = u3:GetAttribute(MomentumConfig.ATTR_UNTIL);

                if typeof(Attribute) ~= "number" then
                    Attribute = nil;
                end;

                if not Attribute then
                    break;
                end;

                local v18 = Attribute - workspace:GetServerTimeNow();

                if v18 <= 0 then
                    break;
                end;

                TextLabel2.Text = MomentumConfig.FormatClock(v18);
                task.wait(1);
            end;

            u7 = false;

            if not u6 then
                u17();
            end;
        end);
    end;

    u17 = function() -- Line: 184
        -- upvalues: u6 (ref), u3 (copy), MomentumConfig (ref), isSuppressed (copy), u8 (ref), u5 (copy), place (copy), TextLabel2 (copy), GameConsole (ref), ImageLabel (copy), u7 (ref), u17 (ref)
        if u6 then
            return;
        end;

        local Attribute = u3:GetAttribute(MomentumConfig.ATTR_UNTIL);

        if typeof(Attribute) ~= "number" then
            Attribute = nil;
        end;

        local v19 = not Attribute and 0 or Attribute - workspace:GetServerTimeNow();
        local v20 = v19 > 0;
        local v21;

        if v20 then
            v21 = not isSuppressed();
        else
            v21 = v20;
        end;

        local v22;

        if v20 then
            if Attribute == nil then
                v22 = false;
            else
                v22 = u8 < Attribute;
            end;
        else
            v22 = v20;
        end;

        u8 = v20 and Attribute and Attribute or 0;
        u5.Visible = v21;

        if v21 then
            place();
            TextLabel2.Text = MomentumConfig.FormatClock(v19);

            if v22 then
                GameConsole.Pop(ImageLabel, 1.35);
            end;

            if not u7 then
                if u6 then
                    return;
                end;

                u7 = true;
                task.spawn(function() -- Line: 164
                    -- upvalues: u6 (ref), u5 (ref), u3 (ref), MomentumConfig (ref), TextLabel2 (ref), u7 (ref), u17 (ref)
                    while not u6 and u5.Visible do
                        local Attribute2 = u3:GetAttribute(MomentumConfig.ATTR_UNTIL);

                        if typeof(Attribute2) ~= "number" then
                            Attribute2 = nil;
                        end;

                        if not Attribute2 then
                            break;
                        end;

                        local v23 = Attribute2 - workspace:GetServerTimeNow();

                        if v23 <= 0 then
                            break;
                        end;

                        TextLabel2.Text = MomentumConfig.FormatClock(v23);
                        task.wait(1);
                    end;

                    u7 = false;

                    if not u6 then
                        u17();
                    end;
                end);
            end;
        elseif v20 then
            TextLabel2.Text = MomentumConfig.FormatClock(v19);
        end;
    end;

    local AttributeChangedSignal = u3:GetAttributeChangedSignal(MomentumConfig.ATTR_UNTIL);
    table.insert(u9, AttributeChangedSignal:Connect(u17));
    local AttributeChangedSignal2 = u3:GetAttributeChangedSignal("PetBattleActive");
    table.insert(u9, AttributeChangedSignal2:Connect(u17));

    for _, v in ipairs({ "DungeonMode", "RiftMode", "DinerMode", "HudHidden", "StoreOpen", "HudProfileLeft", "HudProfileBottom", "HudShortcutsBottom" }) do
        local AttributeChangedSignal3 = u2:GetAttributeChangedSignal(v);
        table.insert(u9, AttributeChangedSignal3:Connect(u17));
    end;

    for _, v in ipairs({ "StoreOpen", "PetBattleCamera", "WorldMenuOpen" }) do
        local AttributeChangedSignal3 = u4:GetAttributeChangedSignal(v);
        table.insert(u9, AttributeChangedSignal3:Connect(u17));
    end;

    local PropertyChangedSignal = u2:GetPropertyChangedSignal("AbsoluteSize");
    table.insert(u9, PropertyChangedSignal:Connect(function() -- Line: 228
        -- upvalues: u5 (copy), place (copy)
        if u5.Visible then
            place();
        end;
    end));
    u17();

    return {
        Refresh = u17,

        Destroy = function() -- Line: 238, Name: Destroy
            -- upvalues: u6 (ref), u9 (copy), u5 (copy)
            if u6 then
                return;
            end;

            u6 = true;

            for _, v in ipairs(u9) do
                v:Disconnect();
            end;

            table.clear(u9);

            if u5.Parent then
                u5:Destroy();
            end;
        end
    };
end;

return v1;