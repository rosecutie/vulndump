-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local HudDevice = require(script_Parent.HudDevice);
local OvenView = require(script_Parent.OvenView);
local StoryNpc = require(script_Parent.StoryNpc);
local StoryQuests = require(script_Parent.StoryQuests);
local TileConfig = require(script_Parent.TileConfig);
local TutorialFocus = require(script_Parent.TutorialFocus);
local v1 = {};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret2 = Color3.fromRGB(8, 30, 44);
local ACCENT = GameConsole.ACCENT;
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;

local function moving() -- Line: 79
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function onScreen(p2: userdata?) -- Line: 84
    while p2 do
        if p2:IsA("GuiObject") and not p2.Visible then
            return false;
        end;

        if p2:IsA("LayerCollector") then
            return p2.Enabled;
        end;

        p2 = p2.Parent;
    end;

    return false;
end;

function v1.mount(u3: table) -- Line: 94
    -- upvalues: Players (copy), Color3_fromRGB_ret2 (copy), ACCENT (copy), AssetImages (copy), GameConsole (copy), Color3_fromRGB_ret (copy), StoryQuests (copy), StoryNpc (copy), FONT (copy), Color3_new_ret (copy), InventoryChrome (copy), FONT_MEDIUM (copy), FONT_SEMI (copy), GameAudio (copy), HudDevice (copy), onScreen (copy), TILE_SIZE_X (copy), OvenView (copy), TutorialFocus (copy), GuiService (copy), TweenService (copy)
    local LocalPlayer = Players.LocalPlayer;
    local Parent = u3.hud.Parent;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "DinerCoach";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.DisplayOrder = 31;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = Parent;
    local u4 = {};

    for i = 1, 4 do
        local Frame = Instance.new("Frame");
        Frame.Name = "Dim" .. i;
        Frame.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame.BackgroundTransparency = 0.45;
        Frame.BorderSizePixel = 0;
        Frame.Active = false;
        Frame.ZIndex = 1;
        Frame.Parent = ScreenGui;
        u4[i] = Frame;
        local _ = i;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Ring";
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 2;
    Frame.Parent = ScreenGui;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 8);
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = ACCENT;
    UIStroke.Thickness = 3;
    UIStroke.Parent = Frame;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Hand";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("diner_hand.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.ZIndex = 5;
    ImageLabel.Parent = ScreenGui;
    local u5 = GameConsole.Box("ImageLabel", ScreenGui, "Coach", Color3_fromRGB_ret, 0.04);
    u5.Active = false;
    u5.ZIndex = 6;

    for _, child in ipairs(u5:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 6;
        end;
    end;

    local u6 = StoryQuests.Npc("pip");
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Face";
    Frame2.BackgroundColor3 = Color3.fromRGB(18, 66, 88);
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 7;
    Frame2.Parent = u5;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 8);
    UICorner2.Parent = Frame2;
    local u7 = nil;

    local function makePortrait(p8: number) -- Line: 162
        -- upvalues: u7 (ref), u6 (copy), StoryNpc (ref), Frame2 (copy)
        if u7 then
            u7.Destroy();
        end;

        u7 = nil;

        if not u6 then
            return;
        end;

        local v9 = StoryNpc.Portrait(Frame2, u6.outfit, p8, 1, u6.skin);
        v9.frame.ZIndex = 8;

        for _, descendant in ipairs(v9.frame:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = 8;
            end;
        end;

        u7 = v9;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Name";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = not u6 and "Pip" or u6.name;
    local v10;

    if u6 then
        v10 = u6.color;
    else
        v10 = Color3_new_ret;
    end;

    TextLabel.TextColor3 = v10;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = u5;
    InventoryChrome.Shadow(TextLabel);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Line";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_MEDIUM;
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel2.ZIndex = 7;
    TextLabel2.Parent = u5;
    local u11, u12 = GameConsole.PixelButton(u5, "Next", ACCENT);
    u11.ZIndex = 7;
    u12.ZIndex = 9;
    u12.FontFace = FONT_SEMI;
    u12.Text = "Next";
    local CaptionShadow = u11:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    local u13 = "welcome";
    local u14 = nil;
    local u15 = nil;
    local u16 = "";
    local u17 = 0;
    local u18 = false;
    local u19 = false;
    local u20 = "";
    local u21 = false;
    local Vector2_new_ret = Vector2.new(340, 112);

    local function go(p22: string) -- Line: 214
        -- upvalues: u13 (ref), GameAudio (ref)
        if p22 == u13 then
            return;
        end;

        u13 = p22;

        if p22 == "cook" or (p22 == "solo" or (p22 == "restock" or p22 == "serve")) then
            GameAudio.Play("InventorySelect");
        end;
    end;

    local function advance() -- Line: 220
        -- upvalues: GameAudio (ref), u13 (ref)
        GameAudio.Play("DialogConfirm");

        if u13 ~= "welcome" then
            if u13 == "menu" then
                if u13 == "wrench" then
                    return;
                end;

                u13 = "wrench";
            end;

            return;
        end;

        if u13 == "menu" then
            return;
        end;

        u13 = "menu";
    end;

    u11.Activated:Connect(advance);
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "TapNext";
    TextButton.Text = "";
    TextButton.BackgroundTransparency = 1;
    TextButton.AutoButtonColor = false;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 6;
    TextButton.Visible = false;
    TextButton.Parent = u5;
    TextButton.Activated:Connect(advance);

    local function layout() -- Line: 243
        -- upvalues: ScreenGui (copy), u21 (ref), HudDevice (ref), u3 (copy), u20 (ref), Vector2_new_ret (ref), u5 (copy), Frame2 (copy), makePortrait (copy), TextLabel (copy), TextLabel2 (copy), u11 (copy), u12 (copy), ImageLabel (copy)
        local AbsoluteSize = ScreenGui.AbsoluteSize;
        u21 = HudDevice.Compact(u3.hud);
        local string_format_ret = string.format("%d:%d:%s", AbsoluteSize.X, AbsoluteSize.Y, (tostring(u21)));

        if string_format_ret == u20 then
            return;
        end;

        u20 = string_format_ret;
        local v23 = u21 and 48 or 64;
        local v24 = u21 and 12 or 16;
        local math_round_ret = math.round(AbsoluteSize.X * 0.32);
        local math_clamp_ret = math.clamp(math_round_ret, 250, 380);
        local v25 = u21 and 12 or 14;
        local v26 = u21 and 4 or 3;
        local math_max_ret = math.max(v23 + v24 * 2 - 4, v24 + 18 + v25 * v26 + 10 + (u21 and 28 or 32) + v24 - 6);
        Vector2_new_ret = Vector2.new(math_clamp_ret, math_max_ret);
        u5.Size = UDim2.fromOffset(math_clamp_ret, math_max_ret);
        u5.SliceScale = u21 and 0.7 or 1;
        Frame2.Position = UDim2.fromOffset(v24, v24);
        Frame2.Size = UDim2.fromOffset(v23, v23);
        makePortrait(v23);
        local v27 = v24 + v23 + 10;
        TextLabel.TextSize = u21 and 14 or 16;
        TextLabel.Position = UDim2.fromOffset(v27, v24 - 4);
        TextLabel.Size = UDim2.fromOffset(math_clamp_ret - v27 - v24, 20);
        TextLabel2.TextSize = v25;
        TextLabel2.Position = UDim2.fromOffset(v27, v24 + 16);
        TextLabel2.Size = UDim2.fromOffset(math_clamp_ret - v27 - v24, v25 * v26 + 8);
        u11.Size = UDim2.fromOffset(u21 and 74 or 88, u21 and 28 or 32);
        u11.AnchorPoint = Vector2.new(1, 1);
        u11.Position = UDim2.new(1, -v24 + 2, 1, -v24 + 4);
        u12.TextSize = u21 and 13 or 15;
        local v28 = u21 and 3 or 4;
        ImageLabel.Size = UDim2.fromOffset(v28 * 16, v28 * 20);
    end;

    local function rectOf(p29: table?) -- Line: 279
        -- upvalues: ScreenGui (copy), onScreen (ref), TILE_SIZE_X (ref)
        if not p29 then
            return nil, nil, nil, nil;
        end;

        local AbsolutePosition = ScreenGui.AbsolutePosition;
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if p29.kind ~= "gui" then
            if not workspace_CurrentCamera then
                return nil, nil, nil, nil;
            end;

            local v30, v31 = workspace_CurrentCamera:WorldToViewportPoint(p29.position);

            if not v31 then
                return nil, nil, nil, nil;
            end;

            local v32 = workspace_CurrentCamera:WorldToViewportPoint(p29.position + Vector3.new(TILE_SIZE_X * p29.w / 2, TILE_SIZE_X * p29.h / 2, 0));
            local math_abs_ret = math.abs(v32.X - v30.X);
            local math_abs_ret2 = math.abs(v32.Y - v30.Y);

            return v30.X - math_abs_ret, v30.Y - math_abs_ret2, math_abs_ret * 2, math_abs_ret2 * 2;
        end;

        local object = p29.object;

        if not onScreen(object) then
            return nil, nil, nil, nil;
        end;

        local AbsolutePosition2 = object.AbsolutePosition;
        local AbsoluteSize = object.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return nil, nil, nil, nil;
        end;

        local v33 = object:FindFirstAncestorWhichIsA("BillboardGui");

        if not v33 then
            return AbsolutePosition2.X - AbsolutePosition.X, AbsolutePosition2.Y - AbsolutePosition.Y, AbsoluteSize.X, AbsoluteSize.Y;
        end;

        local Adornee = v33.Adornee;
        local v34;

        if Adornee and Adornee:IsA("Attachment") then
            v34 = Adornee.WorldPosition;
        elseif Adornee and Adornee:IsA("BasePart") then
            v34 = Adornee.Position;
        else
            v34 = nil;
        end;

        if not (v34 and workspace_CurrentCamera) then
            return nil, nil, nil, nil;
        end;

        local v35, v36 = workspace_CurrentCamera:WorldToViewportPoint(v34 + v33.StudsOffsetWorldSpace);

        if not v36 then
            return nil, nil, nil, nil;
        end;

        local AbsoluteSize2 = v33.AbsoluteSize;

        return v35.X - AbsoluteSize2.X / 2 - v33.SizeOffset.X * AbsoluteSize2.X + AbsolutePosition2.X, v35.Y - AbsoluteSize2.Y / 2 - v33.SizeOffset.Y * AbsoluteSize2.Y + AbsolutePosition2.Y, AbsoluteSize.X, AbsoluteSize.Y;
    end;

    local function findSlot(p37: string) -- Line: 313
        -- upvalues: u3 (copy), onScreen (ref)
        for _, descendant in ipairs(u3.hud:GetDescendants()) do
            if descendant:IsA("GuiButton") and (descendant.Name == p37 and onScreen(descendant)) then
                return descendant;
            end;
        end;

        return nil;
    end;

    local function nearestOven(p38: any, p39: function) -- Line: 320
        -- upvalues: LocalPlayer (copy)
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        local v40 = (1 / 0);
        local v41 = nil;

        for _, v in ipairs(p38.ovens) do
            if p39(v) then
                local v42 = not Character and 0 or (v.position - Character.Position).Magnitude;

                if v42 < v40 then
                    v41 = v.position;
                    v40 = v42;
                end;
            end;
        end;

        return v41;
    end;

    local function world(p43: vector?, p44: number, p45: number) -- Line: 333
        -- upvalues: TILE_SIZE_X (ref)
        return p43 and {
            kind = "world",
            position = p43 + Vector3.new(0, TILE_SIZE_X * (p45 - 1) / 2, 0),
            w = p44,
            h = p45
        } or nil;
    end;

    local function guiTarget(p46: userdata?) -- Line: 337
        return p46 and {
            kind = "gui",
            object = p46
        } or nil;
    end;

    local function evaluate() -- Line: 342
        -- upvalues: u3 (copy), OvenView (ref), Parent (copy), u13 (ref), u15 (ref), u18 (ref), GameAudio (ref), TILE_SIZE_X (ref), findSlot (copy), nearestOven (copy)
        local v47 = u3.shift() or {};
        local v48 = OvenView.Coach();
        local Attribute = Parent:GetAttribute("SelectedItem");
        local v49 = typeof(v47.tray) == "table" and #v47.tray or 0;
        local v50 = typeof(v47.served) ~= "number" and 0 or v47.served;
        local v51 = false;
        local v52 = false;

        for _, v in ipairs(v48.ovens) do
            v51 = v.cooking and true or v51;

            if v.ready then
                v52 = true;
            end;
        end;

        if u13 ~= "cook" and u13 ~= "plate" or (v51 or (v49 ~= 0 or v50 ~= 0)) then
            u15 = nil;
        else
            u15 = u15 or os.clock();

            if os.clock() - u15 >= 1 then
                u18 = true;

                if u13 ~= "oven" then
                    u13 = "oven";
                end;
            end;
        end;

        if v50 >= 1 and (u13 ~= "restock" and (u13 ~= "solo" and u13 ~= "restock")) then
            u13 = "restock";
            GameAudio.Play("InventorySelect");
        end;

        if u13 == "restock" then
            local v53;

            if typeof(v47.restockUntil) == "number" then
                v53 = v47.restockUntil > workspace:GetServerTimeNow();
            else
                v53 = false;
            end;

            if (v53 or v50 >= 2) and u13 ~= "solo" then
                u13 = "solo";
                GameAudio.Play("InventorySelect");
            end;
        end;

        if v50 == 0 and (v49 > 0 and (u13 ~= "customer" and (u13 ~= "serve" and u13 ~= "customer"))) then
            u13 = "customer";
        end;

        if u13 == "welcome" then
            local v54 = u3.pip();

            return "Welcome to the Firefly Diner, chef! Tonight\'s a practice run: no clock, no rush. I\'ll show you everything.", v54 and {
                kind = "world",
                w = 1,
                h = 2,
                position = v54 + Vector3.new(0, TILE_SIZE_X * 1 / 2, 0)
            } or nil, true;
        end;

        if u13 == "menu" then
            local v55 = u3.recipeRow();

            return "This card is tonight\'s menu. Each row is a dish, what goes in it, and how many of each are left in the pantry.", v55 and {
                kind = "gui",
                object = v55
            } or nil, true;
        end;

        if u13 == "wrench" then
            if v51 then
                if u13 ~= "cook" then
                    u13 = "cook";
                    GameAudio.Play("InventorySelect");
                end;
            elseif Attribute == 32 and u13 ~= "oven" then
                u13 = "oven";
            end;

            if u13 == "wrench" then
                local v56 = findSlot("Item_" .. 32);

                return "Pick the Wrench from your hotbar.", v56 and {
                    kind = "gui",
                    object = v56
                } or nil, false;
            end;
        end;

        if u13 == "oven" then
            if v51 then
                if u13 ~= "cook" then
                    u13 = "cook";
                    GameAudio.Play("InventorySelect");
                end;
            else
                if not v48.panel then
                    local v57 = u18 and "Burnt! It happens to everyone. Wrench an oven and let\'s go again." or "Now walk up to an oven and tap it with the Wrench.";

                    if Attribute == 32 then
                        local v58 = nearestOven(v48, function() -- Line: 387
                            return true;
                        end);

                        return v57, v58 and {
                            kind = "world",
                            w = 1,
                            h = 1,
                            position = v58 + Vector3.new(0, TILE_SIZE_X * 0 / 2, 0)
                        } or nil, false;
                    end;

                    local v59 = findSlot("Item_" .. 32);

                    return v57, v59 and {
                        kind = "gui",
                        object = v59
                    } or nil, false;
                end;

                u18 = false;

                if u13 ~= "cookthis" then
                    u13 = "cookthis";
                end;
            end;
        end;

        if u13 == "cookthis" then
            if v51 then
                if u13 ~= "cook" then
                    u13 = "cook";
                    GameAudio.Play("InventorySelect");
                end;
            else
                if not v48.picker then
                    if v48.panel then
                        local cookThis = v48.cookThis;

                        return "This is the Cookbook. Press Cook this on Eggs Benedict.", cookThis and {
                            kind = "gui",
                            object = cookThis
                        } or nil, false;
                    end;

                    if u13 ~= "oven" then
                        u13 = "oven";
                    end;

                    local v60 = nearestOven(v48, function() -- Line: 397
                        return true;
                    end);

                    return "Now walk up to an oven and tap it with the Wrench.", v60 and {
                        kind = "world",
                        w = 1,
                        h = 1,
                        position = v60 + Vector3.new(0, TILE_SIZE_X * 0 / 2, 0)
                    } or nil, false;
                end;

                if u13 ~= "heat" then
                    u13 = "heat";
                end;
            end;
        end;

        if u13 == "heat" then
            if not v51 then
                if v48.picker then
                    local v61 = v48.heats[1];

                    return "Pick Low. It\'s the slowest, so you have the most time to react.", v61 and {
                        kind = "gui",
                        object = v61
                    } or nil, false;
                end;

                local v62 = v48.panel and "cookthis" or "oven";

                if v62 ~= u13 then
                    u13 = v62;

                    if v62 == "cook" or (v62 == "solo" or (v62 == "restock" or v62 == "serve")) then
                        GameAudio.Play("InventorySelect");
                    end;
                end;

                return v48.panel and "This is the Cookbook. Press Cook this on Eggs Benedict." or "Now walk up to an oven and tap it with the Wrench.", nil, false;
            end;

            if u13 ~= "cook" then
                u13 = "cook";
                GameAudio.Play("InventorySelect");
            end;
        end;

        if u13 == "cook" then
            if not v52 then
                local v64 = nearestOven(v48, function(p63) -- Line: 416
                    return p63.cooking;
                end);

                if v48.panel then
                    return "Close the oven panel so you can watch the card over the oven.", nil, false;
                end;

                if v48.add then
                    local add = v48.add;

                    return "There! Press Add to put it in.", add and {
                        kind = "gui",
                        object = add
                    } or nil, false;
                end;

                if v48.card then
                    return "It\'s cooking! Watch the card over the oven. When something is due, an Add button lights up.", {
                        kind = "gui",
                        still = true,
                        object = v48.card
                    }, false;
                end;

                return "It\'s cooking! Watch the card over the oven. When something is due, an Add button lights up.", v64 and {
                    kind = "world",
                    w = 1,
                    h = 1,
                    position = v64 + Vector3.new(0, TILE_SIZE_X * 0 / 2, 0)
                } or nil, false;
            end;

            if u13 ~= "plate" then
                u13 = "plate";
            end;
        end;

        if u13 == "plate" then
            if Attribute == 18 then
                local v66 = nearestOven(v48, function(p65) -- Line: 425
                    return p65.ready;
                end);

                return "Perfect! Pick the Fist and punch the oven to plate it.", v66 and {
                    kind = "world",
                    w = 1,
                    h = 1,
                    position = v66 + Vector3.new(0, TILE_SIZE_X * 0 / 2, 0)
                } or nil, false;
            end;

            local v67 = findSlot("Item_" .. 18);

            return "Pick the Fist from your hotbar.", v67 and {
                kind = "gui",
                object = v67
            } or nil, false;
        end;

        if u13 == "customer" then
            if not u3.serveButton() then
                local v68, v69 = u3.customer();

                if v69 ~= "wait" then
                    return "Here comes your first customer. Wait for them to reach the counter.", v68 and {
                        kind = "world",
                        w = 1,
                        h = 2,
                        position = v68 + Vector3.new(0, TILE_SIZE_X * 1 / 2, 0)
                    } or nil, false;
                end;

                if Attribute == 32 then
                    return "They want Eggs Benedict, and it\'s on your tray. Walk up, pick the Wrench and tap them.", v68 and {
                        kind = "world",
                        w = 1,
                        h = 2,
                        position = v68 + Vector3.new(0, TILE_SIZE_X * 1 / 2, 0)
                    } or nil, false;
                end;

                local v70 = findSlot("Item_" .. 32);

                return "Pick the Wrench, then tap the customer.", v70 and {
                    kind = "gui",
                    object = v70
                } or nil, false;
            end;

            if u13 ~= "serve" then
                u13 = "serve";
                GameAudio.Play("InventorySelect");
            end;
        end;

        if u13 ~= "serve" then
            if u13 ~= "restock" then
                return "One more customer. This one\'s all yours, chef!", nil, false;
            end;

            local v71 = findSlot("DinerRestock");

            return "Pantry running low? Press Restock to fill it back up. Try it now.", v71 and {
                kind = "gui",
                object = v71
            } or nil, false;
        end;

        local v72 = u3.serveButton();

        if v72 then
            return "Press Serve.", v72 and {
                kind = "gui",
                object = v72
            } or nil, false;
        end;

        if u13 ~= "customer" then
            u13 = "customer";
        end;

        return "They want Eggs Benedict, and it\'s on your tray. Walk up, pick the Wrench and tap them.", nil, false;
    end;

    local function hideTarget() -- Line: 451
        -- upvalues: u4 (copy), Frame (copy), ImageLabel (copy)
        for _, v in ipairs(u4) do
            v.Visible = false;
        end;

        Frame.Visible = false;
        ImageLabel.Visible = false;
    end;

    local function placeBox(p73: number?, p74: number?, p75: number?, p76: number?) -- Line: 459
        -- upvalues: ScreenGui (copy), ImageLabel (copy), TutorialFocus (ref), u5 (copy)
        local v77 = {};

        if p73 and (p74 and (p75 and p76)) then
            local v78 = ImageLabel.Size.Y.Offset + 12;
            local v79 = p74 + p76 / 2 > ScreenGui.AbsoluteSize.Y * 0.62;
            table.insert(v77, {
                x0 = p73 - 12,
                y0 = p74 - 12 - (not v79 and 0 or v78),
                x1 = p73 + p75 + 12,
                y1 = p74 + p76 + 12 + (v79 and 0 or v78)
            });
        end;

        TutorialFocus.Place(u5, v77);
    end;

    local function draw(p80: table?) -- Line: 471
        -- upvalues: u14 (ref), rectOf (copy), placeBox (copy), u4 (copy), Frame (copy), ImageLabel (copy), ScreenGui (copy), UIStroke (copy), GuiService (ref)
        local v81;

        if p80 and p80.kind == "gui" then
            v81 = p80.object;
        else
            v81 = nil;
        end;

        u14 = v81;
        local v82, v83, v84, v85 = rectOf(p80);
        placeBox(v82, v83, v84, v85);

        if not (v82 and (v83 and (v84 and v85))) then
            for _, v in ipairs(u4) do
                v.Visible = false;
            end;

            Frame.Visible = false;
            ImageLabel.Visible = false;

            return;
        end;

        local AbsoluteSize = ScreenGui.AbsoluteSize;
        local v86 = v82 - 6;
        local v87 = v83 - 6;
        local v88 = v82 + v84 + 6;
        local v89 = v83 + v85 + 6;
        local v90 = u4[1];
        local v91 = u4[1];
        local UDim2_fromOffset_ret = UDim2.fromOffset(0, 0);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(AbsoluteSize.X, (math.max(0, v87)));
        v90.Position = UDim2_fromOffset_ret;
        v91.Size = UDim2_fromOffset_ret2;
        local v92 = u4[2];
        local v93 = u4[2];
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(0, v89);
        local UDim2_fromOffset_ret4 = UDim2.fromOffset(AbsoluteSize.X, (math.max(0, AbsoluteSize.Y - v89)));
        v92.Position = UDim2_fromOffset_ret3;
        v93.Size = UDim2_fromOffset_ret4;
        local v94 = u4[3];
        local v95 = u4[3];
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(0, v87);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(math.max(0, v86), v89 - v87);
        v94.Position = UDim2_fromOffset_ret5;
        v95.Size = UDim2_fromOffset_ret6;
        local v96 = u4[4];
        local v97 = u4[4];
        local UDim2_fromOffset_ret7 = UDim2.fromOffset(v88, v87);
        local UDim2_fromOffset_ret8 = UDim2.fromOffset(math.max(0, AbsoluteSize.X - v88), v89 - v87);
        v96.Position = UDim2_fromOffset_ret7;
        v97.Size = UDim2_fromOffset_ret8;

        for _, v in ipairs(u4) do
            v.Visible = true;
        end;

        Frame.Visible = true;
        Frame.Position = UDim2.fromOffset(v86, v87);
        Frame.Size = UDim2.fromOffset(v88 - v86, v89 - v87);
        local os_clock_ret = os.clock();
        UIStroke.Transparency = GuiService.ReducedMotionEnabled and 0 or (math.sin(os_clock_ret * 5) * 0.5 + 0.5) * 0.35 + 0.15;
        local v98 = ImageLabel.Size.X.Offset / 16;
        local v99 = v82 + v84 / 2;
        local v100 = v83 + v85 / 2;
        local v101 = GuiService.ReducedMotionEnabled and 4 or (math.sin(os_clock_ret * 6) * 0.5 + 0.5) * 8;
        local v102 = AbsoluteSize.Y * 0.62 < v100;
        ImageLabel.Rotation = v102 and 180 or 0;
        local v103 = 1.5 * v98;
        local v104 = 10 * v98;

        if v102 then
            ImageLabel.Position = UDim2.fromOffset(v99 - v103, v100 - v104 - v101);
        else
            ImageLabel.Position = UDim2.fromOffset(v99 + v103, v100 + v104 + v101);
        end;

        if p80 then
            if p80.kind == "gui" then
                p80 = p80.still == true;
            else
                p80 = false;
            end;
        end;

        ImageLabel.Visible = not p80;
    end;

    local u105 = 0;

    local function update() -- Line: 510
        -- upvalues: u3 (copy), TutorialFocus (ref), u19 (ref), ScreenGui (copy), u20 (ref), layout (copy), evaluate (copy), u16 (ref), TextLabel2 (copy), u17 (ref), GuiService (ref), u5 (copy), TweenService (ref), u11 (copy), TextButton (copy), u7 (ref), u105 (ref), draw (copy), u13 (ref), u14 (ref)
        if not u3.running() then
            TutorialFocus.Release("diner");

            if u19 then
                u19 = false;
                ScreenGui.Enabled = false;
            end;

            return;
        end;

        if not u19 then
            u19 = true;
            ScreenGui.Enabled = true;
            u20 = "";
        end;

        layout();
        local v106, v107, v108 = evaluate();

        if v106 ~= u16 then
            u16 = v106;
            TextLabel2.Text = v106;
            u17 = os.clock();

            if not GuiService.ReducedMotionEnabled then
                u5.ImageTransparency = 0.3;
                TweenService:Create(u5, TweenInfo.new(0.2), {
                    ImageTransparency = 0
                }):Play();
            end;
        end;

        local v109;

        if GuiService.ReducedMotionEnabled then
            v109 = #v106;
        else
            local v110 = (os.clock() - u17) * 70;
            v109 = math.floor(v110);
        end;

        TextLabel2.MaxVisibleGraphemes = #v106 <= v109 and -1 or math.max(0, v109);
        local v111 = v109 < #v106;
        u11.Visible = v108;
        TextButton.Visible = v108;
        local v112 = u7;

        if v112 and os.clock() - u105 > 0.1 then
            u105 = os.clock();
            v112.SetTalking(v111);
            v112.Redraw();
        end;

        draw(v107);

        if u13 == "solo" then
            TutorialFocus.Release("diner");

            return;
        end;

        if not TutorialFocus.Holding("diner") then
            TutorialFocus.Hold("diner", function() -- Line: 553
                -- upvalues: u14 (ref)
                return u14 and { u14 } or {};
            end, { "DinerRecipesCard" });
        end;
    end;

    local function reset() -- Line: 559
        -- upvalues: u13 (ref), u16 (ref), u18 (ref), u15 (ref)
        u13 = "welcome";
        u16 = "";
        u18 = false;
        u15 = nil;
    end;

    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 566
        -- upvalues: u20 (ref)
        u20 = "";
    end);
    local u113 = nil;

    return {
        Update = function() -- Line: 569, Name: Update
            -- upvalues: u3 (copy), u113 (ref), u13 (ref), u16 (ref), u18 (ref), u15 (ref), update (copy)
            local v114 = u3.shift();
            local v115;

            if v114 and typeof(v114.world) == "string" then
                v115 = v114.world;
            else
                v115 = nil;
            end;

            if v115 ~= u113 then
                u113 = v115;
                u13 = "welcome";
                u16 = "";
                u18 = false;
                u15 = nil;
            end;

            update();
        end
    };
end;

return v1;