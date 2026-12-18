-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local InventoryChrome = require(script.Parent.InventoryChrome);
local GameConsole = require(script.Parent.GameConsole);
local AssetImages = require(script.Parent.AssetImages);
local GameAudio = require(script.Parent.GameAudio);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(115, 243, 244);
local Color3_fromRGB_ret2 = Color3.fromRGB(209, 184, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 165, 194);

local function label(p2: userdata, p3: string, p4, p5: boolean) -- Line: 17
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p3;
    TextLabel.BackgroundTransparency = 1;
    local v6;

    if p5 then
        v6 = InventoryChrome.FONT;
    else
        v6 = InventoryChrome.FONT_SEMI;
    end;

    TextLabel.FontFace = v6;
    TextLabel.TextColor3 = p4;
    TextLabel.TextSize = p5 and 15 or 13;
    TextLabel.ZIndex = 3;
    local v7;

    if p5 then
        v7 = Enum.TextXAlignment.Left;
    else
        v7 = Enum.TextXAlignment.Right;
    end;

    TextLabel.TextXAlignment = v7;
    TextLabel.Parent = p2;

    return TextLabel;
end;

function v1.new(p8: userdata) -- Line: 27
    -- upvalues: GameConsole (copy), AssetImages (copy), InventoryChrome (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), UserInputService (copy), GameAudio (copy), GuiService (copy)
    local u9 = GameConsole.Box("ImageLabel", p8, "BreathControl", Color3.fromRGB(36, 22, 62), 0);
    u9:SetAttribute("WinterCap", false);
    u9.ZIndex = 9;
    u9.Visible = false;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "DragonFire";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Image = AssetImages.Get("pollux_dragon.png");
    local Vector2_new_ret = Vector2.new(0, 96);
    local Vector2_new_ret2 = Vector2.new(64, 48);
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    local UDim2_fromOffset_ret = UDim2.fromOffset(32, 24);
    local UDim2_fromOffset_ret2 = UDim2.fromOffset(10, 8);
    ImageLabel.Size = UDim2_fromOffset_ret;
    ImageLabel.Position = UDim2_fromOffset_ret2;
    ImageLabel.ZIndex = 2;
    ImageLabel.Parent = u9;
    local Color3_new_ret = Color3.new(1, 1, 1);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Stroke";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextSize = 15;
    TextLabel.ZIndex = 3;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Parent = u9;
    local UDim2_fromOffset_ret3 = UDim2.fromOffset(46, 8);
    local UDim2_fromOffset_ret4 = UDim2.fromOffset(108, 24);
    TextLabel.Position = UDim2_fromOffset_ret3;
    TextLabel.Size = UDim2_fromOffset_ret4;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Price";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = InventoryChrome.FONT_SEMI;
    TextLabel2.TextColor3 = Color3_fromRGB_ret3;
    TextLabel2.TextSize = 13;
    TextLabel2.ZIndex = 3;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.Parent = u9;
    local UDim2_fromOffset_ret5 = UDim2.fromOffset(144, 8);
    local UDim2_new_ret = UDim2.new(1, -160, 0, 24);
    TextLabel2.Position = UDim2_fromOffset_ret5;
    TextLabel2.Size = UDim2_new_ret;
    local Frame = Instance.new("Frame");
    Frame.Name = "DecisionTime";
    Frame.BorderSizePixel = 0;
    local UDim2_fromOffset_ret6 = UDim2.fromOffset(14, 33);
    local UDim2_new_ret2 = UDim2.new(1, -30, 0, 3);
    Frame.Position = UDim2_fromOffset_ret6;
    Frame.Size = UDim2_new_ret2;
    Frame.BackgroundColor3 = Color3.fromRGB(91, 73, 135);
    Frame.ZIndex = 2;
    Frame.Parent = u9;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Remaining";
    Frame2.BorderSizePixel = 0;
    local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
    Frame2.BackgroundColor3 = Color3_fromRGB_ret;
    Frame2.Size = UDim2_fromScale_ret;
    Frame2.ZIndex = 3;
    Frame2.Parent = Frame;

    local function key(p10: string, p11: number, p12) -- Line: 53
        -- upvalues: GameConsole (ref), u9 (copy)
        local v13, v14 = GameConsole.PixelButton(u9, p10, p12);
        v13:SetAttribute("WinterCap", false);
        v13.ZIndex = 3;
        v13.Selectable = true;
        v13.SelectionOrder = p11;
        v14.TextSize = 14;

        return v13, v14;
    end;

    local u15, u16 = GameConsole.PixelButton(u9, "Breathe", Color3_fromRGB_ret);
    u15:SetAttribute("WinterCap", false);
    u15.ZIndex = 3;
    u15.Selectable = true;
    u15.SelectionOrder = 1;
    u16.TextSize = 14;
    local u17, v18 = GameConsole.PixelButton(u9, "Repeat", Color3_fromRGB_ret2);
    u17:SetAttribute("WinterCap", false);
    u17.ZIndex = 3;
    u17.Selectable = true;
    u17.SelectionOrder = 2;
    v18.TextSize = 14;
    local u19 = v18;
    local v20, v21 = GameConsole.PixelButton(u9, "Stop", Color3_fromRGB_ret3);
    v20:SetAttribute("WinterCap", false);
    v20.ZIndex = 3;
    v20.Selectable = true;
    v20.SelectionOrder = 3;
    v21.TextSize = 14;
    local u22 = v20;
    local u23 = v21;
    local u24 = { u15, u17, u22 };
    u15.NextSelectionRight = u17;
    u17.NextSelectionRight = u22;
    u22.NextSelectionLeft = u17;
    u17.NextSelectionLeft = u15;
    local u25 = false;
    local u26 = false;
    local u27 = false;
    local u28 = 0;
    local u29 = 0;

    local function paint() -- Line: 69
        -- upvalues: UserInputService (ref), u16 (copy), u25 (ref), u19 (copy), u26 (ref), u23 (copy), u27 (ref), TextLabel2 (copy), u29 (ref), u15 (copy), InventoryChrome (ref), u17 (copy), u22 (copy), u24 (copy)
        local v30 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse;
        u16.Text = u25 and "Queued" or (v30 and "Breathe [E]" or "Breathe");
        u19.Text = u26 and "Repeating" or (v30 and "Repeat [R]" or "Repeat");
        u23.Text = u27 and "Stopping" or (v30 and "Stop [Q]" or "Stop");
        TextLabel2.Text = u27 and "No more HP cost" or "Next costs " .. u29 .. " HP";
        local v31;

        if u25 then
            v31 = InventoryChrome.ButtonColors.Primary;
        else
            v31 = InventoryChrome.ButtonColors.Secondary;
        end;

        u15.ImageColor3 = v31;
        local v32;

        if u26 then
            v32 = InventoryChrome.ButtonColors.Primary;
        else
            v32 = InventoryChrome.ButtonColors.Secondary;
        end;

        u17.ImageColor3 = v32;
        local v33;

        if u27 then
            v33 = InventoryChrome.ButtonColors.Disabled;
        else
            v33 = InventoryChrome.ButtonColors.Danger;
        end;

        u22.ImageColor3 = v33;

        for _, v in u24 do
            v.Active = not u27;
        end;
    end;

    local function choose(p34: number) -- Line: 80
        -- upvalues: u9 (copy), u27 (ref), u25 (ref), u26 (ref), GameAudio (ref), paint (copy)
        if not u9.Visible or u27 then
            return;
        end;

        if p34 == 1 then
            if u25 then
                return;
            end;

            u25 = true;
            u26 = false;
        elseif p34 == 2 then
            u25 = false;
            u26 = not u26;
        else
            u27 = true;
            u25 = false;
            u26 = false;
        end;

        GameAudio.Play("BattleSelect");
        paint();
    end;

    for i, v in u24 do
        v.Activated:Connect(function() -- Line: 93
            -- upvalues: i (copy), u9 (copy), u27 (ref), u25 (ref), u26 (ref), GameAudio (ref), paint (copy)
            local v35 = i;

            if u9.Visible then
                if u27 then
                    return;
                end;

                if v35 == 1 then
                    if u25 then
                        return;
                    end;

                    u25 = true;
                    u26 = false;
                elseif v35 == 2 then
                    u25 = false;
                    u26 = not u26;
                else
                    u27 = true;
                    u25 = false;
                    u26 = false;
                end;

                GameAudio.Play("BattleSelect");
                paint();
            end;
        end);
    end;

    local function hide(p36: boolean) -- Line: 95
        -- upvalues: u28 (ref), GuiService (ref), u9 (copy), u26 (ref)
        u28 = u28 + 1;
        local SelectedObject = GuiService.SelectedObject;

        if SelectedObject and SelectedObject:IsDescendantOf(u9) then
            GuiService.SelectedObject = nil;
        end;

        u9.Visible = false;

        if p36 then
            u26 = false;
        end;
    end;

    return {
        Layout = function(p37: userdata, p38: boolean) -- Line: 103, Name: Layout
            -- upvalues: u9 (copy), u24 (copy)
            local Offset = p37.Size.X.Offset;
            local v39 = p38 and 46 or 52;
            local AnchorPoint = p37.AnchorPoint;
            u9.Position = p37.Position;
            u9.AnchorPoint = AnchorPoint;
            u9.Size = UDim2.fromOffset(Offset, v39 + 54);
            local math_floor_ret = math.floor((Offset - 36) / 3);

            for i, v in u24 do
                v.Position = UDim2.fromOffset(12 + (i - 1) * (math_floor_ret + 5), 41);
                v.Size = UDim2.fromOffset(math_floor_ret, v39);
                v:FindFirstChild("Caption").TextSize = math_floor_ret < 90 and 12 or 14;
            end;
        end,

        Open = function(p40: number, p41: number) -- Line: 116, Name: Open
            -- upvalues: u28 (ref), u26 (ref), u25 (ref), u27 (ref), u29 (ref), TextLabel (copy), Frame2 (copy), u9 (copy), paint (copy), UserInputService (ref), GuiService (ref), u15 (copy)
            u28 = u28 + 1;

            if p40 == 1 then
                u26 = false;
            end;

            u25 = false;
            u27 = false;
            u29 = p41;
            TextLabel.Text = "Breath " .. p40 .. "/3";
            Frame2.Size = UDim2.fromScale(1, 1);
            u9.Visible = true;
            paint();

            if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                GuiService.SelectedObject = u15;
            end;
        end,

        Key = function(p42) -- Line: 126, Name: Key
            -- upvalues: u9 (copy), u27 (ref), u25 (ref), u26 (ref), GameAudio (ref), paint (copy)
            if not u9.Visible then
                return false;
            end;

            if p42 == Enum.KeyCode.E or p42 == Enum.KeyCode.Space then
                if u9.Visible and not (u27 or u25) then
                    u25 = true;
                    u26 = false;
                    GameAudio.Play("BattleSelect");
                    paint();
                end;
            elseif p42 == Enum.KeyCode.R then
                if u9.Visible and not u27 then
                    u25 = false;
                    u26 = not u26;
                    GameAudio.Play("BattleSelect");
                    paint();
                end;
            else
                if p42 ~= Enum.KeyCode.Q and p42 ~= Enum.KeyCode.ButtonB then
                    return false;
                end;

                if u9.Visible and not u27 then
                    u27 = true;
                    u25 = false;
                    u26 = false;
                    GameAudio.Play("BattleSelect");
                    paint();
                end;
            end;

            return true;
        end,

        Stop = function() -- Line: 134, Name: Stop
            -- upvalues: u9 (copy), u27 (ref), u25 (ref), u26 (ref), GameAudio (ref), paint (copy)
            if u9.Visible then
                if u9.Visible then
                    if u27 then
                        return;
                    end;

                    u27 = true;
                    u25 = false;
                    u26 = false;
                    GameAudio.Play("BattleSelect");
                    paint();
                end;
            else
                u26 = false;
            end;
        end,

        Resolve = function() -- Line: 137, Name: Resolve
            -- upvalues: u9 (copy), u28 (ref), u25 (ref), u26 (ref), u27 (ref), Frame2 (copy), GuiService (ref)
            if not u9.Visible then
                return nil;
            end;

            local v43 = u28;
            local os_clock_ret = os.clock();

            while not (u25 or (u26 or (u27 or u28 ~= v43))) do
                local v44 = 1 - (os.clock() - os_clock_ret) / 3;

                if v44 <= 0 then
                    break;
                end;

                Frame2.Size = UDim2.fromScale(v44, 1);
                task.wait();
            end;

            if v43 ~= u28 then
                return nil;
            end;

            local v45 = not u27 and (u25 or u26);
            u28 = u28 + 1;
            local SelectedObject = GuiService.SelectedObject;

            if SelectedObject and SelectedObject:IsDescendantOf(u9) then
                GuiService.SelectedObject = nil;
            end;

            u9.Visible = false;

            if not v45 then
                u26 = false;
            end;

            return v45 and "again" or "stop";
        end,

        Reset = function() -- Line: 151, Name: Reset
            -- upvalues: u28 (ref), GuiService (ref), u9 (copy), u26 (ref)
            u28 = u28 + 1;
            local SelectedObject = GuiService.SelectedObject;

            if SelectedObject and SelectedObject:IsDescendantOf(u9) then
                GuiService.SelectedObject = nil;
            end;

            u9.Visible = false;
            u26 = false;
        end
    };
end;

return v1;