-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TextService = game:GetService("TextService");
local TweenService = game:GetService("TweenService");
local AssetImages = require(script.Parent.AssetImages);
local InventoryChrome = require(script.Parent.InventoryChrome);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local u1 = {};
local FONT = InventoryChrome.FONT;
local FONT_BODY = InventoryChrome.FONT_BODY;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(17, 44, 57);
local Color3_fromRGB_ret3 = Color3.fromRGB(121, 227, 95);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 107, 107);
local Color3_fromRGB_ret5 = Color3.fromRGB(39, 125, 159);
local Color3_fromRGB_ret6 = Color3.fromRGB(176, 50, 56);
local u2 = nil;
local u3 = 0;
local u4 = {};

local function play(p5: userdata, p6: number, p7: any, p8: any, p9: table) -- Line: 53
    -- upvalues: TweenService (copy), u4 (copy)
    local v10 = TweenService:Create(p5, TweenInfo.new(p6, p7, p8), p9);
    table.insert(u4, v10);
    v10:Play();

    return v10;
end;

local function stopAll() -- Line: 61
    -- upvalues: u4 (copy)
    for _, v in ipairs(u4) do
        v:Cancel();
    end;

    table.clear(u4);
end;

local function text(p11: userdata, p12: string, p13: number, p14: userdata, p15: boolean?) -- Line: 66
    -- upvalues: Color3_fromRGB_ret (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p12;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p14;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextSize = p13;
    TextLabel.TextWrapped = true;
    TextLabel.RichText = true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = 5;
    TextLabel.Parent = p11;

    if p15 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function build() -- Line: 84
    -- upvalues: Players (copy), AssetImages (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy), text (copy), FONT (copy), FONT_BODY (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u1 (copy)
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "PurchasePopup";
    ScreenGui.DisplayOrder = 60;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = PlayerGui;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Card";
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0);
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.GroupTransparency = 1;
    CanvasGroup.Parent = ScreenGui;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = CanvasGroup;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Frame";
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box.png");
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 21, 21);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 2;
    ImageLabel.Parent = CanvasGroup;
    local Frame = Instance.new("Frame");
    Frame.Name = "Fill";
    Frame.Position = UDim2.fromOffset(4, 4);
    Frame.Size = UDim2.new(1, -9, 1, -9);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame.BackgroundTransparency = 0;
    Frame.ZIndex = 1;
    Frame.Parent = CanvasGroup;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Accent";
    Frame2.Position = UDim2.fromOffset(4, 4);
    Frame2.Size = UDim2.new(0, 6, 1, -9);
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame2.ZIndex = 3;
    Frame2.Parent = CanvasGroup;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Icon";
    Frame3.BackgroundTransparency = 1;
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Size = UDim2.fromOffset(64, 64);
    Frame3.ZIndex = 4;
    Frame3.Parent = CanvasGroup;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Ring";
    Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame4.Position = UDim2.fromScale(0.5, 0.5);
    Frame4.BackgroundTransparency = 1;
    Frame4.ZIndex = 3;
    Frame4.Parent = Frame3;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame4;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 3;
    UIStroke.Color = Color3_fromRGB_ret3;
    UIStroke.Parent = Frame4;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Art";
    Frame5.BackgroundTransparency = 1;
    Frame5.Size = UDim2.fromScale(1, 1);
    Frame5.ZIndex = 4;
    Frame5.Parent = Frame3;
    local UIScale2 = Instance.new("UIScale");
    UIScale2.Parent = Frame5;
    local v16 = text(CanvasGroup, "Title", 24, FONT, true);
    v16.TextWrapped = false;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Body";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_BODY;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextSize = 17;
    TextLabel.TextWrapped = true;
    TextLabel.RichText = true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = 5;
    TextLabel.Parent = CanvasGroup;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "TimerTrack";
    Frame6.AnchorPoint = Vector2.new(0, 1);
    Frame6.BorderSizePixel = 0;
    Frame6.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame6.BackgroundTransparency = 0.5;
    Frame6.ZIndex = 3;
    Frame6.Parent = CanvasGroup;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Timer";
    Frame7.BorderSizePixel = 0;
    Frame7.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame7.ZIndex = 4;
    Frame7.Parent = Frame6;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Dismiss";
    TextButton.Text = "";
    TextButton.BackgroundTransparency = 1;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 10;
    TextButton.Parent = CanvasGroup;
    TextButton.Activated:Connect(function() -- Line: 190
        -- upvalues: u1 (ref)
        u1.Hide();
    end);

    return {
        gui = ScreenGui,
        card = CanvasGroup,
        scale = UIScale,
        frame = ImageLabel,
        fill = Frame,
        accent = Frame2,
        iconArt = Frame5,
        iconScale = UIScale2,
        ring = Frame4,
        ringStroke = UIStroke,
        title = v16,
        body = TextLabel,
        timer = Frame7
    };
end;

local function plain(p17: string) -- Line: 199
    return p17:gsub("<[^>]->", ""):gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("&quot;", "\""):gsub("&amp;", "&");
end;

local function drawIcon(p18: table, p19: number?) -- Line: 204
    -- upvalues: ItemAtlas (copy), ItemIcon (copy), AssetImages (copy)
    p18.iconArt:ClearAllChildren();
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = p18.iconArt;
    p18.iconScale = UIScale;
    local v20;

    if p19 then
        v20 = ItemAtlas[p19];
    else
        v20 = nil;
    end;

    if v20 then
        ItemIcon.Draw(p18.iconArt, v20, UDim2.fromScale(1, 1));

        for _, descendant in ipairs(p18.iconArt:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = 5;
            end;
        end;

        return;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = AssetImages.Get("cash_icon_overlay.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.ZIndex = 5;
    ImageLabel.Parent = p18.iconArt;
end;

local function layout(p21: table, p22: string) -- Line: 228
    -- upvalues: TextService (copy), plain (copy)
    local AbsoluteSize = p21.gui.AbsoluteSize;
    local math_floor_ret = math.floor((AbsoluteSize.X <= 0 and 800 or AbsoluteSize.X) - 32);
    local math_clamp_ret = math.clamp(math_floor_ret, 280, 500);
    local v23 = math_clamp_ret - 98 - 14 - 6;
    local Y = TextService:GetTextSize(plain(p22), 17, Enum.Font.MontserratMedium, Vector2.new(v23, 1000)).Y;
    local math_max_ret = math.max(96, 44 + Y + 14 + 12);
    p21.card.Size = UDim2.fromOffset(math_clamp_ret, math_max_ret);
    p21.iconArt.Parent.Position = UDim2.fromOffset(52, math.floor(math_max_ret / 2) - 2);
    p21.title.Position = UDim2.fromOffset(98, 12);
    p21.title.Size = UDim2.fromOffset(v23, 26);
    p21.body.Position = UDim2.fromOffset(98, 44);
    p21.body.Size = UDim2.fromOffset(v23, Y + 4);
    local Parent = p21.timer.Parent;
    Parent.Position = UDim2.new(0, 10, 1, -8);
    Parent.Size = UDim2.new(1, -19, 0, 3);

    return Vector2.new(math_clamp_ret, math_max_ret);
end;

function u1.Hide() -- Line: 249
    -- upvalues: u2 (ref), u3 (ref), u4 (copy), TweenService (copy)
    local u24 = u2;

    if not (u24 and u24.gui.Enabled) then
        return;
    end;

    u3 = u3 + 1;
    local u25 = u3;

    for _, v in ipairs(u4) do
        v:Cancel();
    end;

    table.clear(u4);
    local card = u24.card;
    local Quad = Enum.EasingStyle.Quad;
    local In = Enum.EasingDirection.In;
    local v26 = {
        GroupTransparency = 1,
        Position = UDim2.new(0.5, 0, 0, -6)
    };
    local v27 = TweenService:Create(card, TweenInfo.new(0.28, Quad, In), v26);
    table.insert(u4, v27);
    v27:Play();
    local v28 = TweenService:Create(u24.scale, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Scale = 0.94
    });
    table.insert(u4, v28);
    v28:Play();
    task.delay(0.3, function() -- Line: 258
        -- upvalues: u3 (ref), u25 (copy), u24 (copy)
        if u3 == u25 then
            u24.gui.Enabled = false;
        end;
    end);
end;

function u1.Show(p29: boolean, p30: string, p31: string, p32: number?) -- Line: 264
    -- upvalues: u2 (ref), build (copy), u3 (ref), u4 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret (copy), drawIcon (copy), layout (copy), TweenService (copy), plain (copy), u1 (copy)
    local u33 = u2 or build();
    u2 = u33;
    u3 = u3 + 1;
    local u34 = u3;

    for _, v in ipairs(u4) do
        v:Cancel();
    end;

    table.clear(u4);
    local v35;

    if p29 then
        v35 = Color3_fromRGB_ret3;
    else
        v35 = Color3_fromRGB_ret4;
    end;

    local v36;

    if p29 then
        v36 = Color3_fromRGB_ret5;
    else
        v36 = Color3_fromRGB_ret6;
    end;

    u33.fill.BackgroundColor3 = v36;
    local frame = u33.frame;
    local v37;

    if p29 then
        v37 = Color3_fromRGB_ret;
    else
        v37 = Color3.fromRGB(255, 120, 120);
    end;

    frame.ImageColor3 = v37;
    u33.accent.BackgroundColor3 = v35;
    u33.ringStroke.Color = v35;
    u33.timer.BackgroundColor3 = v35;
    u33.title.Text = p30;
    u33.title.TextColor3 = v35;
    u33.body.Text = p31;
    drawIcon(u33, p32);
    u33.gui.Enabled = true;
    local v38 = layout(u33, p31);
    u33.card.Position = UDim2.new(0.5, 0, 0, 18 - v38.Y * 0.6);
    u33.card.GroupTransparency = 1;
    u33.scale.Scale = 0.86;
    local card = u33.card;
    local Quint = Enum.EasingStyle.Quint;
    local Out = Enum.EasingDirection.Out;
    local v39 = {
        Position = UDim2.new(0.5, 0, 0, 18)
    };
    local v40 = TweenService:Create(card, TweenInfo.new(0.42, Quint, Out), v39);
    table.insert(u4, v40);
    v40:Play();
    local v41 = TweenService:Create(u33.card, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        GroupTransparency = 0
    });
    table.insert(u4, v41);
    v41:Play();
    local v42 = TweenService:Create(u33.scale, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    });
    table.insert(u4, v42);
    v42:Play();
    u33.iconScale.Scale = 0.2;
    task.delay(0.08, function() -- Line: 294
        -- upvalues: u3 (ref), u34 (copy), u33 (copy), TweenService (ref), u4 (ref)
        if u3 ~= u34 then
            return;
        end;

        local v43 = TweenService:Create(u33.iconScale, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        });
        table.insert(u4, v43);
        v43:Play();
        u33.ring.Size = UDim2.fromScale(0.7, 0.7);
        u33.ringStroke.Transparency = 0;
        local ring = u33.ring;
        local Quad = Enum.EasingStyle.Quad;
        local Out2 = Enum.EasingDirection.Out;
        local v44 = {
            Size = UDim2.fromScale(1.9, 1.9)
        };
        local v45 = TweenService:Create(ring, TweenInfo.new(0.65, Quad, Out2), v44);
        table.insert(u4, v45);
        v45:Play();
        local v46 = TweenService:Create(u33.ringStroke, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1
        });
        table.insert(u4, v46);
        v46:Play();
    end);

    if not p29 then
        task.delay(0.3, function() -- Line: 305
            -- upvalues: u3 (ref), u34 (copy), u33 (copy), TweenService (ref), u4 (ref)
            for _, v in ipairs({ -9, 8, -6, 4, 0 }) do
                if u3 ~= u34 then
                    return;
                end;

                local card2 = u33.card;
                local Sine = Enum.EasingStyle.Sine;
                local InOut = Enum.EasingDirection.InOut;
                local v47 = {
                    Position = UDim2.new(0.5, v, 0, 18)
                };
                local v48 = TweenService:Create(card2, TweenInfo.new(0.045, Sine, InOut), v47);
                table.insert(u4, v48);
                v48:Play();
                task.wait(0.045);
            end;
        end);
    end;

    local v49 = #plain(p31) / 120;
    local v50 = math.min(2, v49) + 4;
    u33.timer.Size = UDim2.fromScale(1, 1);
    local timer = u33.timer;
    local Linear = Enum.EasingStyle.Linear;
    local Out2 = Enum.EasingDirection.Out;
    local v51 = {
        Size = UDim2.fromScale(0, 1)
    };
    local v52 = TweenService:Create(timer, TweenInfo.new(v50, Linear, Out2), v51);
    table.insert(u4, v52);
    v52:Play();
    task.delay(v50, function() -- Line: 318
        -- upvalues: u3 (ref), u34 (copy), u1 (ref)
        if u3 == u34 then
            u1.Hide();
        end;
    end);
end;

return u1;