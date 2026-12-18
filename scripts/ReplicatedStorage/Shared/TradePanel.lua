-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local ItemAtlas = require(script_Parent.ItemAtlas);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local InventoryConfig = require(script_Parent.InventoryConfig);
local ItemIcon = require(script_Parent.ItemIcon);
local TradeConfig = require(script_Parent.TradeConfig);
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local FONT_BODY = InventoryChrome.FONT_BODY;
local COUNT_FONT = InventoryChrome.COUNT_FONT;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(252, 230, 186);
local Color3_fromRGB_ret3 = Color3.fromRGB(39, 125, 159);
local Danger = InventoryChrome.ButtonColors.Danger;
local Primary = InventoryChrome.ButtonColors.Primary;
local Color3_fromRGB_ret4 = Color3.fromRGB(150, 255, 150);
local Color3_fromRGB_ret5 = Color3.fromRGB(34, 138, 82);
local Disabled = InventoryChrome.ButtonColors.Disabled;
local Color3_fromRGB_ret6 = Color3.fromRGB(19, 44, 54);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 226, 92);
local Color3_fromRGB_ret8 = Color3.fromRGB(9, 24, 33);

local function tween(p1: userdata, p2: number, p3: table, p4: any, p5: any, p6: number?) -- Line: 109
    -- upvalues: TweenService (copy)
    local v7 = TweenService:Create(p1, TweenInfo.new(p2, p4 or Enum.EasingStyle.Quad, p5 or Enum.EasingDirection.Out, 0, false, p6 or 0), p3);
    v7:Play();

    return v7;
end;

local function easeOut(p8: number) -- Line: 118
    return 1 - (1 - p8) ^ 3;
end;

local function commas(p9: number) -- Line: 122
    local math_floor_ret = math.floor(p9);

    return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

local function escape(p10: string) -- Line: 128
    return p10:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

local function colored(p11: string, p12: string) -- Line: 132
    return string.format("<font color=\"%s\">%s</font>", p11, (p12:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
end;

local function corner(p13: userdata, p14: number) -- Line: 136
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p14);
    UICorner.Parent = p13;
end;

local u15 = { "TextSize", "FontFace", "TextXAlignment", "TextYAlignment", "TextTruncate", "TextWrapped", "Size", "AnchorPoint", "Visible", "AutomaticSize", "LineHeight" };

local function label(p16: userdata, p17: string, p18: number, p19, p20: userdata?, p21: boolean?) -- Line: 146
    -- upvalues: FONT (copy), u15 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p17;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p20 or FONT;
    TextLabel.TextSize = p18;
    TextLabel.TextColor3 = p19;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.RichText = true;
    TextLabel.Text = "";
    TextLabel.ZIndex = 3;

    if p21 ~= false then
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = p17 .. "Shadow";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.RichText = true;
        TextLabel2.Text = "";
        TextLabel2.TextColor3 = Color3.fromRGB(4, 12, 20);
        TextLabel2.TextTransparency = 0.64;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.ZIndex = 2;

        for _, v in ipairs(u15) do
            TextLabel2[v] = TextLabel[v];
            TextLabel:GetPropertyChangedSignal(v):Connect(function() -- Line: 169
                -- upvalues: TextLabel2 (copy), v (copy), TextLabel (copy)
                TextLabel2[v] = TextLabel[v];
            end);
        end;

        TextLabel:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 176
            -- upvalues: TextLabel2 (copy), TextLabel (copy)
            TextLabel2.Text = TextLabel.Text:gsub("<[^>]*>", "");
        end);
        TextLabel:GetPropertyChangedSignal("TextTransparency"):Connect(function() -- Line: 179
            -- upvalues: TextLabel2 (copy), TextLabel (copy)
            TextLabel2.TextTransparency = 0.64 + 0.36 * TextLabel.TextTransparency;
        end);
        TextLabel:GetPropertyChangedSignal("Position"):Connect(function() -- Line: 173, Name: place
            -- upvalues: TextLabel2 (copy), TextLabel (copy)
            TextLabel2.Position = TextLabel.Position + UDim2.fromOffset(1, 1);
        end);
        TextLabel:GetPropertyChangedSignal("ZIndex"):Connect(function() -- Line: 183
            -- upvalues: TextLabel2 (copy), TextLabel (copy)
            TextLabel2.ZIndex = TextLabel.ZIndex - 1;
        end);
        TextLabel.Destroying:Once(function() -- Line: 184
            -- upvalues: TextLabel2 (copy)
            TextLabel2:Destroy();
        end);
        TextLabel2.Position = TextLabel.Position + UDim2.fromOffset(1, 1);
        TextLabel2.Parent = p16;
    end;

    TextLabel.Parent = p16;

    return TextLabel;
end;

local function skin(p22: userdata, p23: string) -- Line: 193
    -- upvalues: AssetImages (copy), Color3_fromRGB_ret3 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p23;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box.png");
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 21, 21);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Parent = p22;
    local Frame = Instance.new("Frame");
    Frame.Name = "Fill";
    Frame.Position = UDim2.fromOffset(6, 6);
    Frame.Size = UDim2.new(1, -15, 1, -15);
    Frame.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame.BackgroundTransparency = 0.42;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 0;
    Frame.Parent = ImageLabel;

    return ImageLabel, Frame;
end;

local function isPointer(p24: userdata) -- Line: 218
    return p24.UserInputType == Enum.UserInputType.MouseButton1 and true or p24.UserInputType == Enum.UserInputType.Touch;
end;

local function springy(u25: userdata, u26: userdata, u27: number) -- Line: 223
    -- upvalues: tween (copy)
    local u28 = false;
    local u29 = false;

    local function update() -- Line: 225
        -- upvalues: u29 (ref), u28 (ref), u27 (copy), tween (ref), u26 (copy)
        local v30 = {
            Scale = u29 and 0.92 or (not u28 and 1 or u27)
        };
        local v31;

        if u29 then
            v31 = Enum.EasingStyle.Quad;
        else
            v31 = Enum.EasingStyle.Back;
        end;

        tween(u26, u29 and 0.06 or 0.16, v30, v31);
    end;

    u25.MouseEnter:Connect(function() -- Line: 230
        -- upvalues: u28 (ref), update (copy)
        u28 = true;
        update();
    end);
    u25.MouseLeave:Connect(function() -- Line: 234
        -- upvalues: u28 (ref), u29 (ref), update (copy)
        u28 = false;
        u29 = false;
        update();
    end);
    u25.InputBegan:Connect(function(p32) -- Line: 238
        -- upvalues: u25 (copy), u29 (ref), update (copy)
        if (p32.UserInputType == Enum.UserInputType.MouseButton1 and true or p32.UserInputType == Enum.UserInputType.Touch) and u25.Interactable then
            u29 = true;
            update();
        end;
    end);
    u25.InputEnded:Connect(function(p33) -- Line: 244
        -- upvalues: u29 (ref), u28 (ref), update (copy)
        if p33.UserInputType ~= Enum.UserInputType.MouseButton1 and p33.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        u29 = false;

        if p33.UserInputType == Enum.UserInputType.Touch then
            u28 = false;
        end;

        update();
    end);
end;

local function button(p34: userdata, p35: string, p36: string, p37, p38) -- Line: 253
    -- upvalues: AssetImages (copy), label (copy), FONT_SEMI (copy), springy (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p35;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.AutoButtonColor = false;
    ImageButton.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageButton.ImageColor3 = p37;
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.ScaleType = Enum.ScaleType.Slice;
    ImageButton.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageButton.Parent = p34;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = ImageButton;
    local v39 = label(ImageButton, "Caption", 24, p38, FONT_SEMI, true);
    v39.Position = UDim2.fromOffset(3, 0);
    v39.Size = UDim2.new(1, -8, 1, -5);
    v39.TextXAlignment = Enum.TextXAlignment.Center;
    v39.TextTruncate = Enum.TextTruncate.AtEnd;
    v39.Text = p36;
    springy(ImageButton, UIScale, 1.04);

    return ImageButton, v39;
end;

local function newSlot(p40: userdata, p41: number) -- Line: 278
    -- upvalues: Color3_fromRGB_ret6 (copy), ItemIcon (copy), label (copy), Color3_fromRGB_ret (copy), COUNT_FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret7 (copy), springy (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Slot" .. p41;
    TextButton.LayoutOrder = p41;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.Parent = p40;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = TextButton;
    local Frame = Instance.new("Frame");
    Frame.Name = "Well";
    Frame.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame.BackgroundTransparency = 0.15;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(0.84, 0.84);
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.ZIndex = 1;
    Frame.Parent = TextButton;
    local v42 = ItemIcon.Sprite(TextButton, "gui_itembox.png", Vector2.new(1, 2) * 40, 40, UDim2.fromScale(1, 1));
    v42.Name = "Frame";
    v42.ZIndex = 2;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Art";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 3;
    Frame2.Parent = TextButton;
    local v43 = label(TextButton, "Count", 14, Color3_fromRGB_ret, COUNT_FONT, true);
    v43.AnchorPoint = Vector2.new(1, 1);
    v43.Position = UDim2.fromScale(0.87, 0.89);
    v43.Size = UDim2.fromScale(0.78, InventoryChrome.COUNT_HEIGHT + 0.02);
    v43.TextXAlignment = Enum.TextXAlignment.Right;
    v43.TextYAlignment = Enum.TextYAlignment.Bottom;
    v43.ZIndex = 6;
    local UIScale2 = Instance.new("UIScale");
    UIScale2.Parent = v43;
    local v44 = ItemIcon.Sprite(TextButton, "tiles_page1.png", Vector2.new(20, 1) * 32, 32, UDim2.fromScale(0.55, 0.55));
    v44.Name = "AcceptedCheck";
    v44.AnchorPoint = Vector2.new(0.5, 0.5);
    v44.Position = UDim2.fromScale(0.8, 0.2);
    v44.Visible = false;
    v44.ZIndex = 8;
    local UIScale3 = Instance.new("UIScale");
    UIScale3.Parent = v44;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Changed";
    Frame3.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.5);
    Frame3.Size = UDim2.fromScale(0.9, 0.9);
    Frame3.ZIndex = 7;
    Frame3.Parent = TextButton;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 5);
    UICorner.Parent = Frame3;
    springy(TextButton, UIScale, 1.07);

    return {
        id = nil,
        amount = 0,
        checked = false,
        pet = false,
        note = nil,
        res = nil,
        button = TextButton,
        scale = UIScale,
        frame = v42,
        art = Frame2,
        count = v43,
        countScale = UIScale2,
        check = v44,
        checkScale = UIScale3,
        flash = Frame3
    };
end;

local function reducedMotion() -- Line: 344
    -- upvalues: GuiService (copy)
    return GuiService.ReducedMotionEnabled;
end;

local function setSlot(p45: table, p46: table?, p47: boolean, p48: boolean, p49: boolean, p50: number) -- Line: 350
    -- upvalues: ItemAtlas (copy), GuiService (copy), InventoryConfig (copy), ItemIcon (copy), tween (copy)
    local v51;

    if p46 then
        v51 = ItemAtlas[p46.id];
    else
        v51 = nil;
    end;

    local v52;

    if p46 and v51 then
        v52 = p46.id;
    else
        v52 = nil;
    end;

    local v53 = not (p46 and v51) and 0 or p46.count;
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;

    if v52 == p45.id then
        if v52 and (v53 ~= p45.amount and (p48 and not ReducedMotionEnabled)) then
            p45.countScale.Scale = 1.45;
            tween(p45.countScale, 0.3, {
                Scale = 1
            }, Enum.EasingStyle.Back);
        end;
    else
        p45.art:ClearAllChildren();
        local v54;

        if v51 then
            local v55, v56;
            v55, v56, v54 = InventoryConfig.Category(v51);
            local v57 = v51.seed and 0.45 or 0.73;
            ItemIcon.Draw(p45.art, v51, UDim2.fromScale(v57, v57), true);
        else
            v54 = 7;
        end;

        p45.frame:Destroy();
        local v58 = ItemIcon.Sprite(p45.button, "gui_itembox.png", Vector2.new(v54 % 3, v54 // 3) * 40, 40, UDim2.fromScale(1, 1));
        v58.Name = "Frame";
        v58.ZIndex = 2;
        p45.frame = v58;

        if v51 and (p48 and not ReducedMotionEnabled) then
            p45.scale.Scale = 0.55;
            tween(p45.scale, 0.34, {
                Scale = 1
            }, Enum.EasingStyle.Back);
        end;
    end;

    local v59 = p46 and not p46.pet and p46.note;
    local v60;

    if p46 and (p46.pet and (typeof(p46.res) == "number" and p46.res > 0)) then
        v60 = p46.res;
    else
        v60 = nil;
    end;

    local count = p45.count;
    local v61;

    if v52 then
        if v60 then
            local v62;

            if v53 > 1 then
                local math_floor_ret = math.floor(v53 - 1);
                v62 = "+" .. tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
            else
                v62 = "";
            end;

            v61 = string.format("<font color=\"%s\">%s</font>", "#ffd24a", (("R" .. v60 .. v62):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
        elseif v59 and (v53 == 1 and not v59:find(",", 1, true)) then
            v61 = string.format("<font color=\"%s\">%s</font>", "#ffd24a", (v59:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
        else
            local math_floor_ret = math.floor(v53);
            v61 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
        end;
    else
        v61 = "";
    end;

    count.Text = v61;
    p45.id = v52;
    p45.amount = v53;
    local v63;

    if p46 == nil then
        v63 = false;
    else
        v63 = p46.pet == true;
    end;

    p45.pet = v63;
    local v64;

    if p46 then
        v64 = p46.note;
    else
        v64 = nil;
    end;

    p45.note = v64;
    p45.res = v60;

    if p47 ~= p45.checked then
        p45.checked = p47;
        p45.check.Visible = p47;

        if p47 and (p48 and not ReducedMotionEnabled) then
            p45.checkScale.Scale = 0;
            tween(p45.checkScale, 0.32, {
                Scale = 1
            }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, (p50 - 1) * 0.06);
        else
            p45.checkScale.Scale = 1;
        end;
    end;

    if p49 then
        p45.flash.BackgroundTransparency = 0.2;
        tween(p45.flash, 1.4, {
            BackgroundTransparency = 1
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    end;
end;

local function sameEntry(p65: table?, p66: table?) -- Line: 406
    if p65 == nil or p66 == nil then
        return p65 == p66;
    end;

    local v67;

    if p65.id == p66.id and (p65.count == p66.count and (p65.pet == p66.pet and p65.note == p66.note)) then
        v67 = p65.res == p66.res;
    else
        v67 = false;
    end;

    return v67;
end;

return {
    new = function(u68: userdata, u69: table) -- Line: 413, Name: new
        -- upvalues: skin (copy), Color3_fromRGB_ret7 (copy), TradeConfig (copy), newSlot (copy), label (copy), Color3_fromRGB_ret2 (copy), FONT_BODY (copy), AssetImages (copy), FONT_SEMI (copy), Color3_fromRGB_ret (copy), ItemAtlas (copy), ItemIcon (copy), tween (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy), button (copy), Danger (copy), InventoryChrome (copy), Color3_fromRGB_ret8 (copy), FONT (copy), FONT_MEDIUM (copy), GuiService (copy), DialogMotion (copy), setSlot (copy), Disabled (copy), Primary (copy), RunService (copy), GameAudio (copy)
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "TradeGui";
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.IgnoreGuiInset = false;
        ScreenGui.DisplayOrder = 12;
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        ScreenGui.Enabled = false;
        ScreenGui.Parent = u68;

        local function newBox(p70: string, p71: boolean) -- Line: 424
            -- upvalues: ScreenGui (copy), skin (ref), Color3_fromRGB_ret7 (ref), TradeConfig (ref), newSlot (ref), label (ref), Color3_fromRGB_ret2 (ref), FONT_BODY (ref), AssetImages (ref), FONT_SEMI (ref), Color3_fromRGB_ret (ref), ItemAtlas (ref), ItemIcon (ref), tween (ref)
            local CanvasGroup = Instance.new("CanvasGroup");
            CanvasGroup.Name = p70;
            CanvasGroup.BackgroundTransparency = 1;
            CanvasGroup.GroupTransparency = 1;
            CanvasGroup.Parent = ScreenGui;
            local v72, v73 = skin(CanvasGroup, "Window");
            v72.Position = UDim2.fromOffset(0, 10);
            v72.Size = UDim2.new(1, 0, 1, -10);
            local Frame = Instance.new("Frame");
            Frame.Name = "ChangeFlash";
            Frame.BackgroundColor3 = Color3_fromRGB_ret7;
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.Position = UDim2.fromOffset(6, 6);
            Frame.Size = UDim2.new(1, -15, 1, -15);
            Frame.ZIndex = 1;
            Frame.Parent = v72;
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Slots";
            Frame2.BackgroundTransparency = 1;
            Frame2.ZIndex = 3;
            Frame2.Parent = v72;
            local UIListLayout = Instance.new("UIListLayout");
            UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
            UIListLayout.Parent = Frame2;
            local v74 = {};

            for i = 1, TradeConfig.SLOTS do
                v74[i] = newSlot(Frame2, i);
                local _ = i;
            end;

            local v75 = label(v72, "Caption", 16, Color3_fromRGB_ret2, FONT_BODY, true);
            v75.TextXAlignment = Enum.TextXAlignment.Left;
            v75.TextTruncate = Enum.TextTruncate.AtEnd;
            local v76, v77, v78;

            if p71 then
                v76 = nil;
                v77 = nil;
                v78 = nil;
            else
                v77 = Instance.new("Frame");
                v77.Name = "ChatMutedBadge";
                v77.BackgroundColor3 = Color3.fromRGB(14, 36, 48);
                v77.BackgroundTransparency = 0.08;
                v77.BorderSizePixel = 0;
                v77.Visible = false;
                v77.ZIndex = 4;
                v77.Parent = v72;
                local Frame3 = Instance.new("Frame");
                Frame3.Name = "Accent";
                Frame3.BackgroundColor3 = Color3.fromRGB(255, 108, 108);
                Frame3.BorderSizePixel = 0;
                Frame3.Size = UDim2.new(0, 2, 1, 0);
                Frame3.ZIndex = 5;
                Frame3.Parent = v77;

                for _, v in ipairs({
                    {
                        n = "TopEdge",
                        p = UDim2.fromOffset(2, 0),
                        s = UDim2.new(1, -2, 0, 1)
                    },
                    {
                        n = "BotEdge",
                        p = UDim2.new(0, 2, 1, -1),
                        s = UDim2.new(1, -2, 0, 1)
                    },
                    {
                        n = "RightEdge",
                        p = UDim2.new(1, -1, 0, 0),
                        s = UDim2.new(0, 1, 1, 0)
                    }
                }) do
                    local Frame4 = Instance.new("Frame");
                    Frame4.Name = v.n;
                    Frame4.BackgroundColor3 = Color3.fromRGB(84, 134, 158);
                    Frame4.BackgroundTransparency = 0.4;
                    Frame4.BorderSizePixel = 0;
                    Frame4.Position = v.p;
                    Frame4.Size = v.s;
                    Frame4.ZIndex = 5;
                    Frame4.Parent = v77;
                end;

                v78 = Instance.new("ImageLabel");
                v78.Name = "Icon";
                v78.BackgroundTransparency = 1;
                v78.BorderSizePixel = 0;
                v78.Image = AssetImages.Get("chat_muted_icon.png");
                v78.ScaleType = Enum.ScaleType.Fit;
                v78.ResampleMode = Enum.ResamplerMode.Pixelated;
                v78.AnchorPoint = Vector2.new(0, 0.5);
                v78.ZIndex = 5;
                v78.Parent = v77;
                v76 = Instance.new("TextLabel");
                v76.Name = "Label";
                v76.BackgroundTransparency = 1;
                v76.BorderSizePixel = 0;
                v76.FontFace = FONT_SEMI;
                v76.Text = "No chat";
                v76.TextColor3 = Color3.fromRGB(255, 218, 138);
                v76.TextStrokeTransparency = 1;
                v76.TextXAlignment = Enum.TextXAlignment.Left;
                v76.TextTruncate = Enum.TextTruncate.AtEnd;
                v76.ZIndex = 5;
                v76.Parent = v77;
            end;

            local TextButton = Instance.new("TextButton");
            TextButton.Name = "Gems";
            TextButton.Text = "";
            TextButton.AutoButtonColor = false;
            TextButton.BackgroundColor3 = Color3_fromRGB_ret;
            TextButton.BackgroundTransparency = 1;
            TextButton.BorderSizePixel = 0;
            TextButton.Active = p71;
            TextButton.Interactable = p71;
            TextButton.ZIndex = 3;
            TextButton.Visible = TradeConfig.GEMS;
            TextButton.Parent = v72;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 5);
            UICorner.Parent = TextButton;
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Changed";
            Frame3.BackgroundColor3 = Color3_fromRGB_ret7;
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Size = UDim2.fromScale(1, 1);
            Frame3.ZIndex = 1;
            Frame3.Parent = TextButton;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, 5);
            UICorner2.Parent = Frame3;
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "GemIcon";
            Frame4.BackgroundTransparency = 1;
            Frame4.ZIndex = 2;
            Frame4.Parent = TextButton;

            if ItemAtlas[112] then
                ItemIcon.Draw(Frame4, ItemAtlas[112], UDim2.fromScale(1.6, 1.6), true);
            end;

            local v79 = label(TextButton, "Amount", 16, Color3_fromRGB_ret, FONT_BODY, true);
            v79.TextXAlignment = Enum.TextXAlignment.Left;
            v79.TextTruncate = Enum.TextTruncate.AtEnd;
            local TextButton2 = Instance.new("TextButton");
            TextButton2.Name = "Pets";
            TextButton2.Text = "";
            TextButton2.AutoButtonColor = false;
            TextButton2.BackgroundColor3 = Color3_fromRGB_ret;
            TextButton2.BackgroundTransparency = 1;
            TextButton2.BorderSizePixel = 0;
            TextButton2.Active = p71;
            TextButton2.Interactable = p71;
            TextButton2.ZIndex = 3;
            TextButton2.Visible = TradeConfig.PETS;
            TextButton2.Parent = v72;
            local UICorner3 = Instance.new("UICorner");
            UICorner3.CornerRadius = UDim.new(0, 5);
            UICorner3.Parent = TextButton2;
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "PetIcon";
            Frame5.BackgroundTransparency = 1;
            Frame5.ZIndex = 2;
            Frame5.Parent = TextButton2;

            if ItemAtlas[3548] then
                ItemIcon.Draw(Frame5, ItemAtlas[3548], UDim2.fromScale(1, 1), true);
            end;

            local v80 = label(TextButton2, "Summary", 16, Color3_fromRGB_ret, FONT_BODY, true);
            v80.TextXAlignment = Enum.TextXAlignment.Left;
            v80.TextTruncate = Enum.TextTruncate.AtEnd;

            if p71 then
                for _, v in ipairs({ TextButton, TextButton2 }) do
                    v.MouseEnter:Connect(function() -- Line: 577
                        -- upvalues: tween (ref), v (copy)
                        tween(v, 0.12, {
                            BackgroundTransparency = 0.82
                        });
                    end);
                    v.MouseLeave:Connect(function() -- Line: 578
                        -- upvalues: tween (ref), v (copy)
                        tween(v, 0.12, {
                            BackgroundTransparency = 1
                        });
                    end);
                end;
            end;

            return {
                accepted = false,
                group = CanvasGroup,
                skin = v72,
                fill = v73,
                flash = Frame,
                row = Frame2,
                rowLayout = UIListLayout,
                slots = v74,
                caption = v75,
                chatBadge = v77,
                chatBadgeIcon = v78,
                chatBadgeText = v76,
                gems = TextButton,
                gemIcon = Frame4,
                gemText = v79,
                gemFlash = Frame3,
                pets = TextButton2,
                petIcon = Frame5,
                petText = v80
            };
        end;

        local u81 = newBox("YourOffer", true);
        local u82 = newBox("TheirOffer", false);

        local function setAccepted(p83: table, p84: boolean) -- Line: 592
            -- upvalues: tween (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret3 (ref)
            if p83.accepted == p84 then
                return;
            end;

            p83.accepted = p84;
            local skin2 = p83.skin;
            local v85 = {};
            local v86;

            if p84 then
                v86 = Color3_fromRGB_ret4;
            else
                v86 = Color3_fromRGB_ret;
            end;

            v85.ImageColor3 = v86;
            tween(skin2, 0.25, v85);
            local fill = p83.fill;
            local v87 = {};
            local v88;

            if p84 then
                v88 = Color3_fromRGB_ret5;
            else
                v88 = Color3_fromRGB_ret3;
            end;

            v87.BackgroundColor3 = v88;
            tween(fill, 0.25, v87);
        end;

        local function buttonGroup(p89: string) -- Line: 600
            -- upvalues: ScreenGui (copy)
            local CanvasGroup = Instance.new("CanvasGroup");
            CanvasGroup.Name = p89;
            CanvasGroup.BackgroundTransparency = 1;
            CanvasGroup.GroupTransparency = 1;
            CanvasGroup.Parent = ScreenGui;

            return CanvasGroup;
        end;

        local CanvasGroup = Instance.new("CanvasGroup");
        CanvasGroup.Name = "CancelTrade";
        CanvasGroup.BackgroundTransparency = 1;
        CanvasGroup.GroupTransparency = 1;
        CanvasGroup.Parent = ScreenGui;
        local CanvasGroup2 = Instance.new("CanvasGroup");
        CanvasGroup2.Name = "AcceptTrade";
        CanvasGroup2.BackgroundTransparency = 1;
        CanvasGroup2.GroupTransparency = 1;
        CanvasGroup2.Parent = ScreenGui;
        local u90, u91 = button(CanvasGroup, "Cancel", "Cancel", Danger, Color3_fromRGB_ret);
        local u92, u93 = button(CanvasGroup2, "Accept", "Accept", InventoryChrome.ButtonColors.Secondary, Color3_fromRGB_ret);
        local Frame = Instance.new("Frame");
        Frame.Name = "Lock";
        Frame.BackgroundColor3 = Color3_fromRGB_ret7;
        Frame.BackgroundTransparency = 0.15;
        Frame.BorderSizePixel = 0;
        Frame.AnchorPoint = Vector2.new(0, 1);
        Frame.Visible = false;
        Frame.ZIndex = 4;
        Frame.Parent = u92;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 2);
        UICorner.Parent = Frame;
        local CanvasGroup3 = Instance.new("CanvasGroup");
        CanvasGroup3.Name = "TradeStatus";
        CanvasGroup3.AutomaticSize = Enum.AutomaticSize.XY;
        CanvasGroup3.Size = UDim2.fromOffset(0, 0);
        CanvasGroup3.BackgroundColor3 = Color3_fromRGB_ret8;
        CanvasGroup3.BackgroundTransparency = 0.15;
        CanvasGroup3.BorderSizePixel = 0;
        CanvasGroup3.GroupTransparency = 1;
        CanvasGroup3.Visible = false;
        CanvasGroup3.ZIndex = 5;
        CanvasGroup3.Parent = ScreenGui;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 8);
        UICorner2.Parent = CanvasGroup3;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.Parent = CanvasGroup3;
        local UIScale = Instance.new("UIScale");
        UIScale.Parent = CanvasGroup3;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Text";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI or FONT;
        TextLabel.TextSize = 18;
        TextLabel.TextColor3 = Color3_fromRGB_ret2;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.RichText = true;
        TextLabel.Text = "";
        TextLabel.ZIndex = 3;
        TextLabel.Parent = CanvasGroup3;
        TextLabel.AutomaticSize = Enum.AutomaticSize.XY;
        TextLabel.Size = UDim2.fromOffset(0, 0);
        local u94 = 24;
        local u95, u96, u97 = InventoryChrome.Tip(ScreenGui, "TradeItemTip", 30);
        u95.AnchorPoint = Vector2.new(0.5, 1);
        local u98 = nil;
        local u99 = 0;

        local function hideTip() -- Line: 653
            -- upvalues: u98 (ref), u95 (copy)
            u98 = nil;
            u95.Visible = false;
        end;

        local function placeTip() -- Line: 657
            -- upvalues: u98 (ref), ScreenGui (copy), u95 (copy)
            local v100 = u98;

            if not v100 then
                return;
            end;

            local v101 = v100.button.AbsolutePosition - ScreenGui.AbsolutePosition;
            local v102 = u95.AbsoluteSize.X / 2;
            local v103 = v101.X + v100.button.AbsoluteSize.X / 2;
            local math_max_ret = math.max(v102 + 4, ScreenGui.AbsoluteSize.X - v102 - 4);
            local math_clamp_ret = math.clamp(v103, v102 + 4, math_max_ret);
            u95.Position = UDim2.fromOffset(math_clamp_ret, v101.Y - 2);
        end;

        local function showTip(p104: table, p105: number?) -- Line: 666
            -- upvalues: ItemAtlas (ref), u98 (ref), u95 (copy), u96 (copy), u97 (copy), placeTip (copy), u99 (ref)
            local v106;

            if p104.id then
                v106 = ItemAtlas[p104.id];
            else
                v106 = nil;
            end;

            if not v106 then
                u98 = nil;
                u95.Visible = false;

                return;
            end;

            u96.Text = v106.name;
            local v107;

            if p104.pet then
                local math_floor_ret = math.floor(p104.amount);
                v107 = "Battle Pet x" .. tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. (not p104.res and "" or " (R" .. p104.res .. ")") .. (not p104.note and "" or ". " .. p104.note);
            else
                local math_floor_ret = math.floor(p104.amount);
                v107 = "x" .. tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. (not p104.note and "" or "  ·  Serial " .. p104.note);
            end;

            u97.Text = v107;
            u98 = p104;
            u95.Visible = true;
            placeTip();
            u99 = u99 + 1;

            if p105 then
                local u108 = u99;
                task.delay(p105, function() -- Line: 683
                    -- upvalues: u99 (ref), u108 (copy), u98 (ref), u95 (ref)
                    if u99 == u108 then
                        u98 = nil;
                        u95.Visible = false;
                    end;
                end);
            end;
        end;

        for _, v in ipairs({ u81, u82 }) do
            for _, v2 in ipairs(v.slots) do
                v2.button.MouseEnter:Connect(function() -- Line: 690
                    -- upvalues: showTip (copy), v2 (copy)
                    showTip(v2);
                end);
                v2.button.MouseLeave:Connect(function() -- Line: 691
                    -- upvalues: u98 (ref), v2 (copy), u95 (copy)
                    if u98 == v2 then
                        u98 = nil;
                        u95.Visible = false;
                    end;
                end);
            end;
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.Name = "TradeConfirmation";
        Frame2.BackgroundColor3 = Color3.fromRGB(4, 16, 24);
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Size = UDim2.fromScale(1, 1);
        Frame2.Active = true;
        Frame2.Visible = false;
        Frame2.ZIndex = 20;
        Frame2.Parent = ScreenGui;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Sheet";
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.fromScale(0.5, 0.5);
        Frame3.BackgroundTransparency = 1;
        Frame3.Parent = Frame2;
        local u109 = skin(Frame3, "Window");
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "Body";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.ScrollBarThickness = 5;
        ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(158, 218, 240);
        ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.Always;
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.ZIndex = 2;
        ScrollingFrame.Parent = u109;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = ScrollingFrame;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Content";
        Frame4.BackgroundTransparency = 1;
        Frame4.Size = UDim2.fromScale(1, 0);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        Frame4.LayoutOrder = 1;
        Frame4.Parent = ScrollingFrame;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Parent = Frame4;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "PartnerStatus";
        Frame5.BackgroundTransparency = 1;
        Frame5.Size = UDim2.fromScale(1, 0);
        Frame5.AutomaticSize = Enum.AutomaticSize.Y;
        Frame5.LayoutOrder = 2;
        Frame5.Parent = ScrollingFrame;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Text";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_MEDIUM or FONT;
        TextLabel2.TextSize = 20;
        TextLabel2.TextColor3 = Color3_fromRGB_ret2;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.RichText = true;
        TextLabel2.Text = "";
        TextLabel2.ZIndex = 3;
        TextLabel2.Parent = Frame5;
        TextLabel2.Size = UDim2.new(1, -4, 0, 0);
        TextLabel2.AutomaticSize = Enum.AutomaticSize.Y;
        TextLabel2.TextWrapped = true;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Actions";
        Frame6.BackgroundTransparency = 1;
        Frame6.Size = UDim2.fromScale(1, 0);
        Frame6.AutomaticSize = Enum.AutomaticSize.Y;
        Frame6.LayoutOrder = 3;
        Frame6.Parent = ScrollingFrame;
        local UIListLayout3 = Instance.new("UIListLayout");
        UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout3.Parent = Frame6;
        local u110, u111 = button(Frame6, "DoTheTrade", "Do The Trade!", InventoryChrome.ButtonColors.Primary, Color3_fromRGB_ret);
        u110.LayoutOrder = 1;
        local u112, u113 = button(Frame6, "Cancel", "Cancel", InventoryChrome.ButtonColors.Secondary, Color3_fromRGB_ret);
        u112.LayoutOrder = 2;
        local u114 = {
            edge = 8,
            gap = 4,
            pad = 9,
            slot = 50,
            boxW = 0,
            boxH = 0,
            btnW = 120,
            btnH = 44,
            text = 16,
            gemH = 20
        };
        local u115 = 1;
        local Vector2_zero = Vector2.zero;

        local function measure(p116) -- Line: 778
            -- upvalues: Vector2_zero (ref), u114 (copy), TradeConfig (ref), u81 (copy), u82 (copy), CanvasGroup (copy), CanvasGroup2 (copy), u90 (copy), u92 (copy), u91 (copy), u93 (copy), Frame (copy), u94 (ref), TextLabel (copy), UIPadding (copy), u96 (copy), u97 (copy), u115 (ref), ScrollingFrame (copy), TextLabel2 (copy), UIListLayout3 (copy), UIListLayout (copy), u110 (copy), u112 (copy), u111 (copy), u113 (copy)
            Vector2_zero = p116;
            local math_min_ret = math.min(p116.X / 1280, p116.Y / 960);
            local math_clamp_ret = math.clamp(math_min_ret, 0.5, 1.25);
            local math_clamp_ret2 = math.clamp(p116.X * 0.028, 8, 48);
            local math_round_ret = math.round(math_clamp_ret2);
            local math_min_ret2 = math.min(p116.Y * 0.11, p116.X * 0.13);
            local math_round_ret2 = math.round(math_min_ret2);
            local math_clamp_ret3 = math.clamp(math_round_ret2, 50, 104);
            local math_round_ret3 = math.round(math_clamp_ret * 6);
            local math_max_ret = math.max(4, math_round_ret3);
            local math_round_ret4 = math.round(math_clamp_ret * 13);
            local math_max_ret2 = math.max(9, math_round_ret4);
            local math_round_ret5 = math.round(math_clamp_ret * 24);
            local math_max_ret3 = math.max(12, math_round_ret5);
            local math_floor_ret = math.floor((p116.X - math_round_ret * 2 - math_max_ret3 - (math_max_ret * 3 + math_max_ret2 * 2) * 2) / 8);
            local math_round_ret6 = math.round(math_clamp_ret3 * 0.9);
            local math_min_ret3 = math.min(math_round_ret6, math_floor_ret);
            local math_max_ret4 = math.max(28, math_min_ret3);
            local math_round_ret7 = math.round(math_clamp_ret * 20);
            local math_max_ret5 = math.max(13, math_round_ret7);
            local math_round_ret8 = math.round(math_max_ret5 * 1.35);
            local math_max_ret6 = math.max(18, math_round_ret8);
            local math_round_ret9 = math.round(math_clamp_ret * 5);
            local v117 = math_max_ret2 + math_max_ret4 + math.max(3, math_round_ret9);
            u114.edge = math_round_ret;
            u114.gap = math_max_ret;
            u114.pad = math_max_ret2;
            u114.slot = math_max_ret4;
            u114.text = math_max_ret5;
            u114.gemH = math_max_ret6;
            u114.boxW = math_max_ret4 * 4 + math_max_ret * 3 + math_max_ret2 * 2;
            local v118 = (TradeConfig.GEMS and 1 or 0) + (TradeConfig.PETS and 1 or 0);
            u114.boxH = v117 + math_max_ret5 + 4 + math.max(1, v118) * math_max_ret6 + math.max(0, v118 - 1) * 2 + math_max_ret2 - 3;
            local v119 = v117 + math_max_ret5 + 4 + (not TradeConfig.GEMS and 0 or math_max_ret6 + 2);
            local math_round_ret10 = math.round(math_clamp_ret * 184);
            u114.btnW = math.max(104, math_round_ret10);
            local math_round_ret11 = math.round(math_clamp_ret * 58);
            u114.btnH = math.max(40, math_round_ret11);

            for _, v in ipairs({ u81, u82 }) do
                v.group.Size = UDim2.fromOffset(u114.boxW, u114.boxH + 10);
                v.row.Position = UDim2.fromOffset(math_max_ret2, math_max_ret2);
                v.row.Size = UDim2.fromOffset(math_max_ret4 * 4 + math_max_ret * 3, math_max_ret4);
                v.rowLayout.Padding = UDim.new(0, math_max_ret);
                local v120 = v;

                for _, v2 in ipairs(v.slots) do
                    v2.button.Size = UDim2.fromOffset(math_max_ret4, math_max_ret4);
                    local count = v2.count;
                    local math_round_ret12 = math.round(math_max_ret4 * 0.24);
                    count.TextSize = math.max(12, math_round_ret12);
                end;

                local v121 = u114.boxW - math_max_ret2 * 2 - 4;

                if v120.chatBadge and v120.chatBadge.Visible then
                    local math_max_ret7 = math.max(19, math_max_ret5 + 4);
                    local v122 = u114.boxW < 210;
                    local v123 = u114.boxW < 310;
                    local v124;

                    if v122 then
                        v124 = math_max_ret7 + 4;
                    elseif v123 then
                        local math_round_ret12 = math.round(math_clamp_ret * 86);
                        v124 = math.max(76, math_round_ret12);
                    else
                        local math_round_ret12 = math.round(math_clamp_ret * 128);
                        v124 = math.max(110, math_round_ret12);
                    end;

                    v120.chatBadge.Position = UDim2.fromOffset(u114.boxW - math_max_ret2 - v124, v117 - 1);
                    v120.chatBadge.Size = UDim2.fromOffset(v124, math_max_ret7);

                    if v120.chatBadgeIcon then
                        local math_max_ret8 = math.max(14, math_max_ret7 - 4);
                        v120.chatBadgeIcon.Position = UDim2.fromOffset(not v122 and 5 or math.floor((v124 - math_max_ret8) / 2), (math.floor(math_max_ret7 / 2)));
                        v120.chatBadgeIcon.Size = UDim2.fromOffset(math_max_ret8, math_max_ret8);
                    end;

                    if v120.chatBadgeText then
                        v120.chatBadgeText.Visible = not v122;
                        v120.chatBadgeText.Text = v123 and "No chat" or "Cannot chat";
                        v120.chatBadgeText.TextSize = math.max(11, math_max_ret5 - 3);
                        local v125 = math.max(14, math_max_ret7 - 4) + 5 + 4;
                        v120.chatBadgeText.Position = UDim2.fromOffset(v125, 0);
                        v120.chatBadgeText.Size = UDim2.new(1, -(v125 + 4), 1, 0);
                    end;

                    v121 = math.max(56, v121 - v124 - 6);
                end;

                v120.caption.Position = UDim2.fromOffset(math_max_ret2 + 2, v117);
                v120.caption.Size = UDim2.fromOffset(v121, math_max_ret5 + 2);
                v120.caption.TextSize = math_max_ret5;
                v120.gems.Position = UDim2.fromOffset(math_max_ret2 - 2, v117 + math_max_ret5 + 4);
                v120.gems.Size = UDim2.fromOffset(u114.boxW - math_max_ret2 * 2 + 4, math_max_ret6);
                v120.gemIcon.Position = UDim2.fromOffset(3, 1);
                v120.gemIcon.Size = UDim2.fromOffset(math_max_ret6 - 2, math_max_ret6 - 2);
                v120.gemText.Position = UDim2.fromOffset(math_max_ret6 + 5, 0);
                v120.gemText.Size = UDim2.new(1, -math_max_ret6 - 8, 1, 0);
                v120.gemText.TextSize = math_max_ret5;
                v120.pets.Position = UDim2.fromOffset(math_max_ret2 - 2, v119);
                v120.pets.Size = UDim2.fromOffset(u114.boxW - math_max_ret2 * 2 + 4, math_max_ret6);
                v120.petIcon.Position = UDim2.fromOffset(3, 1);
                v120.petIcon.Size = UDim2.fromOffset(math_max_ret6 - 2, math_max_ret6 - 2);
                v120.petText.Position = UDim2.fromOffset(math_max_ret6 + 5, 0);
                v120.petText.Size = UDim2.new(1, -math_max_ret6 - 8, 1, 0);
                v120.petText.TextSize = math_max_ret5;
            end;

            for _, v in ipairs({ CanvasGroup, CanvasGroup2 }) do
                v.Size = UDim2.fromOffset(u114.btnW + 16, u114.btnH + 16);
            end;

            for _, v in ipairs({ u90, u92 }) do
                v.Position = UDim2.fromOffset(8, 8);
                v.Size = UDim2.fromOffset(u114.btnW, u114.btnH);
            end;

            local math_round_ret12 = math.round(math_clamp_ret * 30);
            u91.TextSize = math.max(18, math_round_ret12);
            u93.TextSize = u91.TextSize;
            Frame.Position = UDim2.new(0, 7, 1, -9);
            local UDim2_new = UDim2.new;
            local math_round_ret13 = math.round(math_clamp_ret * 5);
            Frame.Size = UDim2_new(1, -14, 0, (math.max(3, math_round_ret13)));
            local math_round_ret14 = math.round(math_clamp_ret * 30);
            u94 = math.max(18, math_round_ret14);
            TextLabel.TextSize = u94;
            local math_round_ret15 = math.round(math_clamp_ret * 8);
            local math_max_ret7 = math.max(5, math_round_ret15);
            UIPadding.PaddingLeft = UDim.new(0, math_max_ret7 * 2);
            UIPadding.PaddingRight = UDim.new(0, math_max_ret7 * 2);
            UIPadding.PaddingTop = UDim.new(0, math_max_ret7);
            UIPadding.PaddingBottom = UDim.new(0, math_max_ret7);
            u96.TextSize = math_max_ret5;
            u97.TextSize = math_max_ret5;
            local math_min_ret4 = math.min(p116.X / 1100, p116.Y / 720);
            u115 = math.clamp(math_min_ret4, 0.62, 1.15);
            local v126 = u115;
            local math_round_ret16 = math.round(v126 * 20);
            ScrollingFrame.Position = UDim2.fromOffset(math_round_ret16 + 2, math_round_ret16);
            ScrollingFrame.Size = UDim2.new(1, math_round_ret16 * -2 - 2, 1, math_round_ret16 * -2 + 2);
            TextLabel2.TextSize = math.round(v126 * 22);
            UIListLayout3.Padding = UDim.new(0, (math.round(v126 * 10)));
            UIListLayout.Padding = UDim.new(0, (math.round(v126 * 10)));
            local math_round_ret17 = math.round(v126 * 30);
            u110.Size = UDim2.fromOffset(math.round(v126 * 300), (math.round(v126 * 60)));
            u112.Size = UDim2.fromOffset(math.round(v126 * 190), (math.round(v126 * 56)));
            u111.TextSize = math_round_ret17;
            u113.TextSize = math_round_ret17;
        end;

        local u127 = "";

        local function sheetRow(p128: number, p129: number) -- Line: 890
            -- upvalues: Frame4 (copy)
            local Frame7 = Instance.new("Frame");
            Frame7.BackgroundTransparency = 1;
            Frame7.Size = UDim2.new(1, 0, 0, p129);
            Frame7.LayoutOrder = p128;
            Frame7.Parent = Frame4;

            return Frame7;
        end;

        local function sheetText(p130: number, p131: string, p132: number, p133, p134: number, p135: userdata?, p136: boolean?) -- Line: 899
            -- upvalues: Frame4 (copy), label (ref), FONT_MEDIUM (ref)
            local Frame7 = Instance.new("Frame");
            Frame7.BackgroundTransparency = 1;
            Frame7.Size = UDim2.new(1, 0, 0, 0);
            Frame7.LayoutOrder = p130;
            Frame7.Parent = Frame4;
            Frame7.AutomaticSize = Enum.AutomaticSize.Y;

            if p136 == nil then
                p136 = false;
            end;

            local v137 = label(Frame7, "Line", p132, p133, p135 or FONT_MEDIUM, p136);
            v137.Position = UDim2.fromOffset(p134, 0);
            v137.Size = UDim2.new(1, -p134 - 4, 0, 0);
            v137.AutomaticSize = Enum.AutomaticSize.Y;
            v137.TextWrapped = true;
            v137.TextXAlignment = Enum.TextXAlignment.Left;
            v137.Text = p131;

            return Frame7;
        end;

        local function sheetItem(p138: number, p139: number, p140: string) -- Line: 912
            -- upvalues: u115 (ref), Frame4 (copy), ItemAtlas (ref), ItemIcon (ref), Color3_fromRGB_ret2 (ref), FONT_BODY (ref), FONT (ref)
            local v141 = u115;
            local math_round_ret = math.round(v141 * 26);
            local math_round_ret2 = math.round(v141 * 34);
            local math_round_ret3 = math.round(v141 * 14);
            local v142 = math_round_ret2 + math.round(v141 * 6);
            local Frame7 = Instance.new("Frame");
            Frame7.BackgroundTransparency = 1;
            Frame7.Size = UDim2.new(1, 0, 0, v142);
            Frame7.LayoutOrder = p138;
            Frame7.Parent = Frame4;
            local Frame8 = Instance.new("Frame");
            Frame8.BackgroundTransparency = 1;
            Frame8.AnchorPoint = Vector2.new(0, 0.5);
            Frame8.Position = UDim2.new(0, math_round_ret3, 0.5, 0);
            Frame8.Size = UDim2.fromOffset(math_round_ret2, math_round_ret2);
            Frame8.Parent = Frame7;
            local v143 = ItemAtlas[p139];

            if v143 then
                local v144 = v143.seed and 0.6 or (p139 == 112 and 1.4 or 1);
                ItemIcon.Draw(Frame8, v143, UDim2.fromScale(v144, v144), true);
            end;

            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Line";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_BODY or FONT;
            TextLabel3.TextSize = math_round_ret;
            TextLabel3.TextColor3 = Color3_fromRGB_ret2;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.RichText = true;
            TextLabel3.Text = "";
            TextLabel3.ZIndex = 3;
            TextLabel3.Parent = Frame7;
            TextLabel3.Position = UDim2.fromOffset(math_round_ret3 + math_round_ret2 + math.round(v141 * 12), 0);
            TextLabel3.Size = UDim2.new(1, -(math_round_ret3 + math_round_ret2 + math.round(v141 * 16)), 1, 0);
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.Text = p140;
        end;

        local function fillSheet(p145) -- Line: 937
            -- upvalues: u115 (ref), u127 (ref), Frame4 (copy), UIListLayout2 (copy), AssetImages (ref), label (ref), Color3_fromRGB_ret (ref), sheetText (copy), FONT_SEMI (ref), FONT_MEDIUM (ref), ItemAtlas (ref), sheetItem (copy), Color3_fromRGB_ret2 (ref), FONT_BODY (ref)
            local v146 = { p145.partner };

            for _, v in ipairs({ p145.mine, p145.theirs }) do
                local v147 = v;

                for _, v2 in ipairs(v.items) do
                    table.insert(v146, v2.id .. "x" .. v2.count .. (not v2.pet and "" or "p" .. (v2.res or 0)) .. (v2.note or ""));
                end;

                table.insert(v146, "g" .. v147.gems .. (v147.swapped and "!" or ""));
            end;

            local v148 = tostring(u115);
            table.insert(v146, v148);
            local table_concat_ret = table.concat(v146, "|");

            if table_concat_ret == u127 then
                return;
            end;

            u127 = table_concat_ret;

            for _, child in ipairs(Frame4:GetChildren()) do
                if child:IsA("GuiObject") then
                    child:Destroy();
                end;
            end;

            local u149 = u115;
            UIListLayout2.Padding = UDim.new(0, (math.round(u149 * 4)));
            local u150 = 0;

            local function nextOrder() -- Line: 955
                -- upvalues: u150 (ref)
                u150 = u150 + 1;

                return u150;
            end;

            local math_round_ret = math.round(u149 * 48);
            u150 = u150 + 1;
            local v151 = math_round_ret + math.round(u149 * 8);
            local Frame7 = Instance.new("Frame");
            Frame7.BackgroundTransparency = 1;
            Frame7.Size = UDim2.new(1, 0, 0, v151);
            Frame7.LayoutOrder = u150;
            Frame7.Parent = Frame4;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = AssetImages.Get("friend_button.png");
            ImageLabel.ImageRectOffset = Vector2.new(18, 18);
            ImageLabel.ImageRectSize = Vector2.new(109, 109);
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
            ImageLabel.Parent = Frame7;
            local v152 = label(Frame7, "Title", math.round(u149 * 38), Color3_fromRGB_ret);
            v152.Position = UDim2.fromOffset(math_round_ret + math.round(u149 * 12), 0);
            v152.Size = UDim2.new(1, -math_round_ret - math.round(u149 * 12), 0, math_round_ret);
            v152.TextXAlignment = Enum.TextXAlignment.Left;
            v152.Text = "Trade Confirmation";

            local function section(p153: string, p154: any) -- Line: 977
                -- upvalues: sheetText (ref), u150 (ref), u149 (copy), Color3_fromRGB_ret (ref), FONT_SEMI (ref), FONT_MEDIUM (ref), ItemAtlas (ref), sheetItem (ref)
                u150 = u150 + 1;
                sheetText(u150, p153, math.round(u149 * 30), Color3_fromRGB_ret, 0, FONT_SEMI, true);

                if #p154.items == 0 and p154.gems <= 0 then
                    u150 = u150 + 1;
                    sheetText(u150, "Nothing", math.round(u149 * 26), Color3.fromRGB(190, 205, 212), math.round(u149 * 14), FONT_MEDIUM, false);
                end;

                for _, v in ipairs(p154.items) do
                    local v155 = ItemAtlas[v.id];
                    local v156;

                    if v155 then
                        v156 = v155.name;
                    else
                        v156 = "Item #" .. v.id;
                    end;

                    local v157;

                    if v.pet or not v.note then
                        v157 = not (v.pet and (v.res and v.res > 0)) and "" or " " .. string.format("<font color=\"%s\">%s</font>", "#ffd24a", (("R" .. v.res):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
                    else
                        local v158 = v.note:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
                        v157 = " " .. string.format("<font color=\"%s\">%s</font>", "#ffd24a", (v158:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
                    end;

                    u150 = u150 + 1;
                    local id = v.id;
                    local string_format = string.format;
                    local math_floor_ret = math.floor(v.count);
                    sheetItem(u150, id, string_format("(%s) %s%s", tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""), v156:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), v157));

                    if v.pet then
                        u150 = u150 + 1;
                        sheetText(u150, ("Battle Pet" .. (not v.note and "" or ". " .. v.note)):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), math.round(u149 * 22), Color3.fromRGB(176, 226, 242), math.round(u149 * 60), FONT_MEDIUM, false);
                    end;
                end;

                if p154.gems > 0 then
                    u150 = u150 + 1;
                    local string_format = string.format;
                    local math_floor_ret = math.floor(p154.gems);
                    sheetItem(u150, 112, string_format("(%s) Gems", (tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))));
                end;
            end;

            section(string.format("<font color=\"%s\">%s</font>", "#ff5a4a", (("You\'ll give:"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))), p145.mine);
            u150 = u150 + 1;
            local math_round_ret2 = math.round(u149 * 6);
            local Frame8 = Instance.new("Frame");
            Frame8.BackgroundTransparency = 1;
            Frame8.Size = UDim2.new(1, 0, 0, math_round_ret2);
            Frame8.LayoutOrder = u150;
            Frame8.Parent = Frame4;
            section(string.format("<font color=\"%s\">%s</font>", "#5ce64a", (("You\'ll get:"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))), p145.theirs);
            local v159 = {};
            local string_format_ret = string.format("<font color=\"%s\">%s</font>", "#ff8ff3", (p145.partner:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));

            if p145.theirs.swapped then
                table.insert(v159, string_format_ret .. " changed their offer after you accepted it. Check every item you\'re getting before you trade!");
            end;

            local v160 = #p145.mine.items > 0 and true or p145.mine.gems > 0;
            local v161;

            if #p145.theirs.items == 0 then
                v161 = p145.theirs.gems <= 0;
            else
                v161 = false;
            end;

            for _, v in ipairs(p145.mine.items) do
                if v.pet and (v.note and v.note:find("last one", 1, true)) then
                    local v162 = ItemAtlas[v.id];
                    local v163 = (not v162 and "pet" or v162.name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
                    local v164;

                    if v.res and v.res > 0 then
                        v164 = string.format("This is your last %s. Its R%d Resonance goes with it. Its level and traces stay saved on your account, and its relics and charm go back to your bags.", v163, v.res);
                    else
                        v164 = string.format("This is your last %s. Its level and traces stay saved on your account, and its relics and charm go back to your bags.", v163);
                    end;

                    table.insert(v159, v164);
                end;
            end;

            if v160 and v161 then
                table.insert(v159, "You\'re getting nothing back from " .. string_format_ret .. ". Only do this if it\'s a gift!");
            end;

            for _, v in ipairs(v159) do
                u150 = u150 + 1;
                local math_round_ret3 = math.round(u149 * 4);
                local Frame9 = Instance.new("Frame");
                Frame9.BackgroundTransparency = 1;
                Frame9.Size = UDim2.new(1, 0, 0, math_round_ret3);
                Frame9.LayoutOrder = u150;
                Frame9.Parent = Frame4;
                u150 = u150 + 1;
                sheetText(u150, string.format("<font color=\"%s\">%s</font>", "#ff4b3a", (("WARNING: "):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))) .. v, math.round(u149 * 24), Color3_fromRGB_ret2, 0, FONT_BODY, false);
            end;

            u150 = u150 + 1;
            local math_round_ret3 = math.round(u149 * 6);
            local Frame9 = Instance.new("Frame");
            Frame9.BackgroundTransparency = 1;
            Frame9.Size = UDim2.new(1, 0, 0, math_round_ret3);
            Frame9.LayoutOrder = u150;
            Frame9.Parent = Frame4;
        end;

        local function sizeSheet() -- Line: 1031
            -- upvalues: ScreenGui (copy), u115 (ref), UIListLayout (copy), Frame3 (copy)
            local AbsoluteSize = ScreenGui.AbsoluteSize;
            local v165 = u115;
            local math_round_ret = math.round(v165 * 640);
            local math_min_ret = math.min(math_round_ret, AbsoluteSize.X - 24);
            local math_round_ret2 = math.round(v165 * 20);
            local math_min_ret2 = math.min(UIListLayout.AbsoluteContentSize.Y + math_round_ret2 * 2 + 4, AbsoluteSize.Y - 24);
            Frame3.Size = UDim2.fromOffset(math.max(0, math_min_ret), (math.max(0, math_min_ret2)));
        end;

        UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(sizeSheet);
        local u166 = nil;
        local u167 = 0;
        local u168 = 0;
        local u169 = -1;
        local u170 = "";

        local function selectedName() -- Line: 1048
            -- upvalues: u68 (copy), ItemAtlas (ref)
            local Attribute = u68:GetAttribute("SelectedItem");
            local v171;

            if typeof(Attribute) == "number" then
                v171 = ItemAtlas[Attribute];
            else
                v171 = nil;
            end;

            if v171 and v171.kind > 1 then
                return v171.name;
            end;

            return nil;
        end;

        local function myCaption() -- Line: 1054
            -- upvalues: u166 (ref), TradeConfig (ref), u68 (copy), ItemAtlas (ref), u81 (copy)
            local v172 = u166;

            if not v172 then
                return;
            end;

            local v173 = #v172.mine.items >= TradeConfig.SLOTS;
            local Attribute = u68:GetAttribute("SelectedItem");
            local v174;

            if typeof(Attribute) == "number" then
                v174 = ItemAtlas[Attribute];
            else
                v174 = nil;
            end;

            local v175;

            if v174 and v174.kind > 1 then
                v175 = v174.name;
            else
                v175 = nil;
            end;

            u81.caption.Text = v173 and "Tap an item to change how many." or (not v175 and "Select item then tap above." or "Tap a slot to offer " .. string.format("<font color=\"%s\">%s</font>", "#ffffff", (v175:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))) .. ".");
        end;

        u68:GetAttributeChangedSignal("SelectedItem"):Connect(myCaption);

        local function setPill(p176: string, p177: boolean, p178: number?) -- Line: 1065
            -- upvalues: u170 (ref), TextLabel (copy), GuiService (ref), UIScale (copy), tween (ref)
            if p176 ~= u170 then
                u170 = p176;
                TextLabel.Text = p176;
                p177 = p177 or p176 ~= "";
            end;

            if p177 and (p176 ~= "" and not GuiService.ReducedMotionEnabled) then
                UIScale.Scale = p178 or 1.18;
                tween(UIScale, 0.3, {
                    Scale = 1
                }, Enum.EasingStyle.Back);
            end;
        end;

        local function render(p179) -- Line: 1077
            -- upvalues: u166 (ref), Frame3 (copy), DialogMotion (ref), u109 (copy), Frame2 (copy), u98 (ref), u95 (copy), ScreenGui (copy), u167 (ref), u127 (ref), u168 (ref), u169 (ref), u170 (ref), TradeConfig (ref), setSlot (ref), u81 (copy), u82 (copy), showTip (copy), setAccepted (copy), tween (ref), u68 (copy), ItemAtlas (ref), measure (copy), Vector2_zero (ref), u93 (copy), sizeSheet (copy), fillSheet (copy), TextLabel2 (copy), Frame5 (copy), u111 (copy), u110 (copy), Disabled (ref), InventoryChrome (ref)
            local v180 = u166;
            u166 = p179;

            if v180 and (v180.phase == "Confirm" and (not p179 or p179.phase ~= "Confirm")) then
                Frame3.Interactable = false;
                DialogMotion.Close(u109, {
                    shade = Frame2
                }, function() -- Line: 1082
                    -- upvalues: Frame2 (ref)
                    Frame2.Visible = false;
                end);
            end;

            if not p179 then
                u98 = nil;
                u95.Visible = false;

                return;
            end;

            if not (ScreenGui.Enabled and v180) then
                ScreenGui.Enabled = true;

                if not v180 then
                    u167 = 0;
                    u127 = "";
                    u168 = 0;
                    u169 = -1;
                    u170 = "";
                end;
            end;

            local v181 = v180 ~= nil;
            local v182;

            if v180 == nil then
                v182 = false;
            else
                v182 = p179.theirs.changedAt ~= v180.theirs.changedAt;
            end;

            for i = 1, TradeConfig.SLOTS do
                setSlot(u81.slots[i], p179.mine.items[i], p179.mine.accepted, v181, false, i);
                local v183;

                if v180 then
                    v183 = v180.theirs.items[i];
                else
                    v183 = nil;
                end;

                local v184 = p179.theirs.items[i];
                local v185;

                if v182 then
                    local v186;

                    if v183 == nil or v184 == nil then
                        v186 = v183 == v184;
                    elseif v183.id == v184.id and (v183.count == v184.count and (v183.pet == v184.pet and v183.note == v184.note)) then
                        v186 = v183.res == v184.res;
                    else
                        v186 = false;
                    end;

                    v185 = not v186;
                else
                    v185 = v182;
                end;

                setSlot(u82.slots[i], v184, p179.theirs.accepted, v181, v185, i);
                local _ = i;
            end;

            if u98 then
                showTip(u98);
            end;

            setAccepted(u81, p179.mine.accepted);
            setAccepted(u82, p179.theirs.accepted);

            if v182 then
                u82.flash.BackgroundTransparency = 0.55;
                tween(u82.flash, 0.6, {
                    BackgroundTransparency = 1
                });

                if v180 and v180.theirs.gems ~= p179.theirs.gems then
                    u82.gemFlash.BackgroundTransparency = 0.2;
                    tween(u82.gemFlash, 1.4, {
                        BackgroundTransparency = 1
                    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                end;
            end;

            local v187 = u166;

            if v187 then
                local v188 = #v187.mine.items >= TradeConfig.SLOTS;
                local Attribute = u68:GetAttribute("SelectedItem");
                local v189;

                if typeof(Attribute) == "number" then
                    v189 = ItemAtlas[Attribute];
                else
                    v189 = nil;
                end;

                local v190;

                if v189 and v189.kind > 1 then
                    v190 = v189.name;
                else
                    v190 = nil;
                end;

                u81.caption.Text = v188 and "Tap an item to change how many." or (not v190 and "Select item then tap above." or "Tap a slot to offer " .. string.format("<font color=\"%s\">%s</font>", "#ffffff", (v190:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))) .. ".");
            end;

            u82.caption.Text = string.format("<font color=\"%s\">%s</font>", "#49fc00", (p179.partner:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))) .. "\'s offer.";

            if u82.chatBadge then
                local v191 = p179.partnerCanChat == false;

                if u82.chatBadge.Visible ~= v191 then
                    u82.chatBadge.Visible = v191;

                    if ScreenGui.AbsoluteSize.X > 0 and ScreenGui.AbsoluteSize.Y > 0 then
                        measure(ScreenGui.AbsoluteSize);
                    else
                        Vector2_zero = Vector2.zero;
                    end;
                end;
            end;

            local gemText = u81.gemText;
            local v192;

            if p179.mine.gems > 0 then
                local math_floor_ret = math.floor(p179.mine.gems);
                v192 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems " .. string.format("<font color=\"%s\">%s</font>", "#9fd6ea", (("(tap to change)"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
            else
                v192 = string.format("<font color=\"%s\">%s</font>", "#cfe6ee", (("Tap to add Gems"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
            end;

            gemText.Text = v192;
            local gemText2 = u82.gemText;
            local v193;

            if p179.theirs.gems > 0 then
                local math_floor_ret = math.floor(p179.theirs.gems);
                v193 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";
            else
                v193 = string.format("<font color=\"%s\">%s</font>", "#9fbcc8", (("No Gems"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
            end;

            gemText2.Text = v193;
            u81.petText.Text = string.format("<font color=\"%s\">%s</font>", "#cfe6ee", (("Add a Battle Pet"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
            local v194 = {};

            for _, v in ipairs(p179.theirs.items) do
                if v.pet then
                    local v195 = ItemAtlas[v.id];
                    local v196 = not v195 and "Battle Pet" or v195.name;

                    if v.note then
                        v196 = v196 .. ": " .. v.note;
                    end;

                    table.insert(v194, v196);
                end;
            end;

            local petText = u82.petText;
            local v197;

            if #v194 > 0 then
                v197 = table.concat(v194, ", "):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
            else
                v197 = string.format("<font color=\"%s\">%s</font>", "#9fbcc8", (("No Battle Pets"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
            end;

            petText.Text = v197;
            u93.Text = p179.mine.accepted and "Accepted" or "Accept";
            local changedAt = p179.theirs.changedAt;
            u168 = not changedAt and 0 or changedAt + TradeConfig.ACCEPT_LOCK;

            if p179.phase == "Confirm" then
                Frame2.Visible = true;
                Frame3.Interactable = true;

                if Vector2_zero ~= ScreenGui.AbsoluteSize then
                    measure(ScreenGui.AbsoluteSize);
                end;

                if not v180 or v180.phase ~= "Confirm" then
                    sizeSheet();
                end;

                fillSheet(p179);
                local string_format_ret = string.format("<font color=\"%s\">%s</font>", "#49fc00", (p179.partner:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
                local v198;

                if p179.mine.confirmed then
                    v198 = "Waiting for " .. string_format_ret .. " to confirm...";
                else
                    v198 = not p179.theirs.confirmed and "" or string_format_ret .. " is ready to trade.";
                end;

                TextLabel2.Text = v198;
                Frame5.Visible = TextLabel2.Text ~= "";
                u111.Text = p179.mine.confirmed and "Waiting..." or "Do The Trade!";
                u110.Interactable = not p179.mine.confirmed;
                local v199 = {};
                local v200;

                if p179.mine.confirmed then
                    v200 = Disabled;
                else
                    v200 = InventoryChrome.ButtonColors.Primary;
                end;

                v199.ImageColor3 = v200;
                tween(u110, 0.15, v199);
                u98 = nil;
                u95.Visible = false;
                sizeSheet();

                if not v180 or v180.phase ~= "Confirm" then
                    DialogMotion.Open(u109, {
                        shadeAlpha = 0.55,
                        shade = Frame2
                    });
                end;
            end;
        end;

        local function statusText(p201: any, p202: number) -- Line: 1177
            -- upvalues: u168 (ref), u169 (ref)
            local string_format_ret = string.format("<font color=\"%s\">%s</font>", "#49fc00", (p201.partner:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));

            if p202 < u168 then
                return string.format("<font color=\"%s\">%s</font>", "#ffee7d", (("Offer changed! "):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))) .. "Check " .. string_format_ret .. "\'s items.", false;
            end;

            if p201.phase ~= "Countdown" or not p201.endsAt then
                u169 = -1;

                if p201.mine.accepted and not p201.theirs.accepted then
                    return "Waiting for " .. string_format_ret .. "...", false;
                end;

                if p201.theirs.accepted and not p201.mine.accepted then
                    return string_format_ret .. " accepted. Your turn!", false;
                end;

                return "", false;
            end;

            local math_ceil_ret = math.ceil(p201.endsAt - p202);
            local math_max_ret = math.max(1, math_ceil_ret);
            local v203 = math_max_ret ~= u169;
            u169 = math_max_ret;
            local string_format_ret2 = string.format("<font color=\"%s\">%s</font>", "#5ce64a", (("Both accepted! "):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
            local v204 = tostring(math_max_ret);

            return string_format_ret2 .. "Trading in " .. string.format("<font color=\"%s\">%s</font>", "#ffffff", (v204:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))) .. "...", v203;
        end;

        local u205 = nil;

        local function findHotbar() -- Line: 1196
            -- upvalues: u205 (ref), u68 (copy)
            if u205 and u205.Parent then
                return u205;
            end;

            local ToolSelectMenu = u68:FindFirstChild("ToolSelectMenu", true);

            if not (ToolSelectMenu and ToolSelectMenu:IsA("GuiObject")) then
                ToolSelectMenu = nil;
            end;

            u205 = ToolSelectMenu;

            return u205;
        end;

        local u248 = RunService.RenderStepped:Connect(function(u206: number) -- Line: 1203, Name: step
            -- upvalues: ScreenGui (copy), u166 (ref), Vector2_zero (ref), measure (copy), fillSheet (copy), sizeSheet (copy), u167 (ref), Frame2 (copy), u114 (copy), u205 (ref), u68 (copy), GuiService (ref), u81 (copy), u82 (copy), CanvasGroup (copy), CanvasGroup2 (copy), u90 (copy), u168 (ref), Frame (copy), TradeConfig (ref), Disabled (ref), InventoryChrome (ref), Primary (ref), u92 (copy), statusText (copy), u94 (ref), TextLabel (copy), setPill (copy), u170 (ref), CanvasGroup3 (copy), u95 (copy), u98 (ref), placeTip (copy)
            if not ScreenGui.Enabled then
                return;
            end;

            local v207 = u166;
            local AbsoluteSize = ScreenGui.AbsoluteSize;

            if AbsoluteSize ~= Vector2_zero then
                measure(AbsoluteSize);

                if v207 and v207.phase == "Confirm" then
                    fillSheet(v207);
                    sizeSheet();
                end;
            end;

            local v208 = v207 and v207.phase ~= "Confirm" and 1 or 0;

            local function approach(p209: number, p210: number) -- Line: 1217
                -- upvalues: u206 (copy)
                if p209 < p210 then
                    return math.min(p210, p209 + u206 / 0.28);
                end;

                return math.max(p210, p209 - u206 / 0.16);
            end;

            local v211 = u167;
            local v212;

            if v211 < v208 then
                v212 = math.min(v208, v211 + u206 / 0.28);
            else
                v212 = math.max(v208, v211 - u206 / 0.16);
            end;

            u167 = v212;

            if not (v207 or (u167 > 0 or Frame2.Visible)) then
                ScreenGui.Enabled = false;

                return;
            end;

            local AbsolutePosition = ScreenGui.AbsolutePosition;
            local v213 = AbsoluteSize.Y - 8;
            local v214 = AbsoluteSize.Y - 8 - u114.btnH / 2;
            local v215 = AbsoluteSize.X / 2;
            local v216 = AbsoluteSize.X / 2;
            local v217;

            if u205 and u205.Parent then
                v217 = u205;
            else
                local ToolSelectMenu = u68:FindFirstChild("ToolSelectMenu", true);

                if not (ToolSelectMenu and ToolSelectMenu:IsA("GuiObject")) then
                    ToolSelectMenu = nil;
                end;

                u205 = ToolSelectMenu;
                v217 = u205;
            end;

            local v218;

            if v217 then
                v218 = v217:FindFirstAncestorOfClass("ScreenGui");
            else
                v218 = v217;
            end;

            local v219, v220, v221;

            if v217 and (v218 and (v218.Enabled and v217.Visible)) then
                local v222 = v217.AbsolutePosition - AbsolutePosition;
                v213 = v222.Y;
                v215 = v222.X;
                v216 = v222.X + v217.AbsoluteSize.X;
                v214 = v222.Y + v217.AbsoluteSize.Y / 2;
                local InventoryHandle = v217:FindFirstChild("InventoryHandle");

                if InventoryHandle and (InventoryHandle:IsA("GuiObject") and InventoryHandle.Visible) then
                    local v223 = InventoryHandle.AbsolutePosition - AbsolutePosition;
                    v219 = v223.Y;
                    v220 = v223.X;
                    v221 = v223.X + InventoryHandle.AbsoluteSize.X;
                else
                    v219 = v213;
                    v220 = v215;
                    v221 = v216;
                end;
            else
                v219 = v213;
                v220 = v215;
                v221 = v216;
            end;

            local v224;

            if v215 - u114.edge >= u114.btnW + 10 then
                v224 = AbsoluteSize.X - u114.edge - v216 >= u114.btnW + 10;
            else
                v224 = false;
            end;

            local v225, v226;

            if v224 then
                v225 = math.min(v214 - u114.btnH / 2, AbsoluteSize.Y - u114.btnH - 4);
                v226 = v213 - u114.gap * 2;
            else
                v225 = v213 - u114.gap * 2 - u114.btnH;
                v226 = v225 - u114.gap;
            end;

            local v227 = u114.edge + u114.boxW;
            local v228 = AbsoluteSize.X - u114.edge - u114.boxW;

            if v220 - u114.gap < v227 or v228 < v221 + u114.gap then
                v226 = math.min(v226, v219 - u114.gap);
            end;

            local v229 = math.max(v226, u114.boxH + 8) - u114.boxH;
            local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
            local v230 = 1 - (1 - u167) ^ 3;
            local v231 = ReducedMotionEnabled and 0 or (1 - v230) * 44;
            u81.group.Position = UDim2.fromOffset(math.round(u114.edge - v231), (math.round(v229 - 10)));
            u82.group.Position = UDim2.fromOffset(math.round(v228 + v231), (math.round(v229 - 10)));
            u81.group.GroupTransparency = 1 - v230;
            u82.group.GroupTransparency = 1 - v230;
            local v232 = u167 > 0;
            local group = u82.group;
            u81.group.Visible = v232;
            group.Visible = v232;
            CanvasGroup.Visible = v232;
            CanvasGroup2.Visible = v232;
            local v233 = 1 - (1 - math.clamp(u167 * 1.25 - 0.25, 0, 1)) ^ 3;
            local v234 = ReducedMotionEnabled and 0 or (1 - v233) * 14;
            CanvasGroup.Position = UDim2.fromOffset(math.round(u114.edge - 8), (math.round(v225 - 8 + v234)));
            CanvasGroup2.Position = UDim2.fromOffset(math.round(AbsoluteSize.X - u114.edge - u114.btnW - 8), (math.round(v225 - 8 + v234)));
            CanvasGroup.GroupTransparency = 1 - v233;
            CanvasGroup2.GroupTransparency = 1 - v233;
            local v235;

            if v207 == nil then
                v235 = false;
            else
                v235 = v208 == 1;
            end;

            local group2 = u82.group;
            u81.group.Interactable = v235;
            group2.Interactable = v235;
            u90.Interactable = v235;
            local ServerTimeNow = workspace:GetServerTimeNow();
            local v236;

            if v207 == nil or ServerTimeNow >= u168 then
                v236 = false;
            else
                v236 = not v207.mine.accepted;
            end;

            Frame.Visible = v236;

            if v236 then
                Frame.Size = UDim2.new(math.clamp((u168 - ServerTimeNow) / TradeConfig.ACCEPT_LOCK, 0, 1), -14, 0, Frame.Size.Y.Offset);
            end;

            local v237;

            if v236 then
                v237 = Disabled;
            else
                v237 = InventoryChrome.ButtonColors.Secondary;
            end;

            if not v236 and (v207 and v207.mine.accepted) then
                if ReducedMotionEnabled then
                    v237 = Primary;
                else
                    v237 = Primary:Lerp(InventoryChrome.ButtonColors.Hover, math.sin(ServerTimeNow * 2 * 3.141592653589793) * 0.5 + 0.5);
                end;
            end;

            local v238 = ReducedMotionEnabled and 1 or math.min(1, u206 * 12);
            u92.ImageColor3 = u92.ImageColor3:Lerp(v237, v238);

            if v235 then
                v235 = not v236;
            end;

            u92.Interactable = v235;

            if v207 then
                local v239, v240 = statusText(v207, ServerTimeNow);
                local v241;

                if v207.phase == "Countdown" then
                    v241 = u168 <= ServerTimeNow;
                else
                    v241 = false;
                end;

                local v242 = #v239:gsub("<[^>]*>", "");
                local v243 = (AbsoluteSize.X - 48) / math.max(1, v242 * 0.56);
                local math_floor_ret = math.floor(v243);
                local v244;

                if v241 then
                    v244 = u94 * 1.6;
                else
                    v244 = u94;
                end;

                local math_round_ret = math.round(v244);
                local math_min_ret = math.min(math_round_ret, math_floor_ret);
                local math_max_ret = math.max(14, math_min_ret);

                if TextLabel.TextSize ~= math_max_ret then
                    TextLabel.TextSize = math_max_ret;
                end;

                setPill(v239, v240, v241 and 1.3 or nil);
            end;

            local v245;

            if u170 == "" then
                v245 = false;
            else
                v245 = u167 > 0;
            end;

            CanvasGroup3.Visible = v245;

            if v245 then
                CanvasGroup3.GroupTransparency = 1 - v230;
                local v246 = v228 - v227 >= CanvasGroup3.AbsoluteSize.X + u114.gap * 2;
                CanvasGroup3.AnchorPoint = Vector2.new(0.5, v246 and 0.5 or 1);
                local UDim2_fromOffset = UDim2.fromOffset;
                local math_round_ret = math.round(AbsoluteSize.X / 2);
                local v247;

                if v246 then
                    v247 = v229 + u114.boxH / 2;
                else
                    v247 = v229 - u114.gap;
                end;

                CanvasGroup3.Position = UDim2_fromOffset(math_round_ret, (math.round(v247)));
            end;

            if u95.Visible then
                if u167 < 1 or not v207 then
                    u98 = nil;
                    u95.Visible = false;

                    return;
                end;

                placeTip();
            end;
        end);
        ScreenGui.Destroying:Once(function() -- Line: 1330
            -- upvalues: u248 (copy)
            u248:Disconnect();
        end);

        for i, v in ipairs(u81.slots) do
            v.button.Activated:Connect(function() -- Line: 1336
                -- upvalues: GameAudio (ref), u98 (ref), u95 (copy), u69 (copy), i (copy)
                GameAudio.Play("Click");
                u98 = nil;
                u95.Visible = false;
                u69.add(i);
            end);
        end;

        for _, v in ipairs(u82.slots) do
            v.button.Activated:Connect(function() -- Line: 1344
                -- upvalues: GameAudio (ref), u98 (ref), v (copy), u95 (copy), showTip (copy)
                GameAudio.Play("Click");

                if u98 ~= v then
                    showTip(v, 2);

                    return;
                end;

                u98 = nil;
                u95.Visible = false;
            end);
        end;

        u81.gems.Activated:Connect(function() -- Line: 1349
            -- upvalues: GameAudio (ref), u69 (copy)
            GameAudio.Play("Click");
            u69.gems();
        end);
        u81.pets.Activated:Connect(function() -- Line: 1353
            -- upvalues: GameAudio (ref), u69 (copy)
            GameAudio.Play("Click");
            u69.pets();
        end);
        u90.Activated:Connect(function() -- Line: 1357
            -- upvalues: GameAudio (ref), u69 (copy)
            GameAudio.Play("DialogCancel");
            u69.cancel();
        end);
        u92.Activated:Connect(function() -- Line: 1361
            -- upvalues: u166 (ref), u168 (ref), GameAudio (ref), u69 (copy)
            local v249 = u166;

            if not (v249 and (workspace:GetServerTimeNow() >= u168 or v249.mine.accepted)) then
                GameAudio.Play("UiBlocked");

                return;
            end;

            GameAudio.Play("Click");
            u69.accept();
        end);
        u110.Activated:Connect(function() -- Line: 1370
            -- upvalues: u166 (ref), GameAudio (ref), u69 (copy)
            local v250 = u166;

            if v250 and (v250.phase == "Confirm" and not v250.mine.confirmed) then
                GameAudio.Play("DialogConfirm");
                u69.confirm();
            end;
        end);
        u112.Activated:Connect(function() -- Line: 1377
            -- upvalues: GameAudio (ref), u69 (copy)
            GameAudio.Play("Click");
            u69.unconfirm();
        end);

        return {
            Render = render,

            State = function() -- Line: 1384, Name: State
                -- upvalues: u166 (ref)
                return u166;
            end
        };
    end
};