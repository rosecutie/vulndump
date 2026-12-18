-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local SuggestionConfig = require(script_Parent.SuggestionConfig);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local u1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret3 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret4 = Color3.fromRGB(71, 121, 146);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 168, 156);
local Color3_fromRGB_ret6 = Color3.fromRGB(8, 30, 44);
local u2 = nil;
local u3 = false;

local function blank(p4: userdata, p5: string) -- Line: 41
    local Frame = Instance.new("Frame");
    Frame.Name = p5;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p4;

    return Frame;
end;

local function label(p6: userdata, p7: string, p8: string, p9, p10: number, p11: boolean?) -- Line: 50
    -- upvalues: FONT_MEDIUM (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p7;
    TextLabel.BackgroundTransparency = 1;
    local v12;

    if p11 then
        v12 = FONT_MEDIUM;
    else
        v12 = FONT;
    end;

    TextLabel.FontFace = v12;
    TextLabel.Text = p8;
    TextLabel.TextColor3 = p9;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = p10;
    TextLabel.Parent = p6;

    if not p11 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function cross(p13: userdata) -- Line: 65
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p13;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.44, 0, 0, 3);
        Frame.Rotation = v;
        Frame.ZIndex = 6;
    end;
end;

local function firstChars(p14: string, p15: number) -- Line: 79
    local utf8_offset_ret = utf8.offset(p14, p15 + 1);

    if utf8_offset_ret then
        return p14:sub(1, utf8_offset_ret - 1);
    end;

    return p14;
end;

local function build(u16: userdata) -- Line: 84
    -- upvalues: Color3_fromRGB_ret6 (copy), GameConsole (copy), Color3_fromRGB_ret2 (copy), ItemAtlas (copy), ItemIcon (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret4 (copy), cross (copy), SuggestionConfig (copy), FONT_SEMI (copy), Color3_fromRGB_ret3 (copy), ACCENT (copy), DialogMotion (copy), Color3_fromRGB_ret5 (copy), ReplicatedStorage (copy), GameAudio (copy), UserInputService (copy), GuiService (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SuggestionModal";
    ScreenGui.DisplayOrder = 24;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u16;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    Frame.BackgroundTransparency = 0.4;
    Frame.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    Frame.ClipsDescendants = false;
    local u17 = GameConsole.Box("ImageLabel", Frame, "Card", Color3_fromRGB_ret2, 0);
    u17.AnchorPoint = Vector2.new(0.5, 0.5);
    u17.Position = UDim2.fromScale(0.5, 0.5);
    u17.Active = true;
    u17.ZIndex = 2;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Icon";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u17;
    Frame2.ZIndex = 4;
    local v18 = ItemAtlas[660];

    if v18 then
        ItemIcon.Draw(Frame2, v18, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame2:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 4;
        end;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Send a Suggestion";
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = u17;
    InventoryChrome.Shadow(TextLabel);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Subtitle";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_MEDIUM;
    TextLabel2.Text = "An idea for an item, a world or a change? The Firefly Team reads every one.";
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.ZIndex = 4;
    TextLabel2.Parent = u17;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    local u19 = GameConsole.PixelButton(u17, "Close", Color3_fromRGB_ret4);
    u19.AnchorPoint = Vector2.new(0.5, 0.5);
    u19.Selectable = true;
    u19.ZIndex = 5;
    cross(u19);
    local u20 = SuggestionConfig.CATEGORIES[1];
    local u21 = {};

    for _, v in ipairs(SuggestionConfig.CATEGORIES) do
        local v22, v23 = GameConsole.PixelButton(u17, "Category_" .. v, Color3_fromRGB_ret4);
        v22.Selectable = true;
        v22.ZIndex = 5;
        v23.FontFace = FONT_SEMI;
        v23.Text = v;
        local v24 = {
            name = v,
            button = v22,
            caption = v23,
            shadow = v22:FindFirstChild("CaptionShadow")
        };
        table.insert(u21, v24);
    end;

    local function paintChips() -- Line: 139
        -- upvalues: u21 (copy), u20 (ref), InventoryChrome (ref)
        for _, v in ipairs(u21) do
            local v25 = v.name == u20;
            local v26;

            if v25 then
                v26 = InventoryChrome.ButtonColors.Primary;
            else
                v26 = InventoryChrome.ButtonColors.Secondary;
            end;

            v.button.ImageColor3 = v26;

            if v.shadow then
                v.shadow.Visible = not v25;
            end;
        end;
    end;

    paintChips();
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "TextWell";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u17;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame3.ZIndex = 4;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = Frame3;
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "Suggestion";
    TextBox.BackgroundTransparency = 1;
    TextBox.ClearTextOnFocus = false;
    TextBox.MultiLine = true;
    TextBox.TextWrapped = true;
    TextBox.FontFace = FONT_MEDIUM;
    TextBox.PlaceholderText = "Type your suggestion...";
    TextBox.PlaceholderColor3 = Color3.fromRGB(120, 156, 172);
    TextBox.Text = "";
    TextBox.TextColor3 = Color3_new_ret;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.TextYAlignment = Enum.TextYAlignment.Top;
    TextBox.ZIndex = 5;
    TextBox.Parent = Frame3;
    local v27 = "0 / " .. SuggestionConfig.MAX_CHARS;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Counter";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_MEDIUM;
    TextLabel3.Text = v27;
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.ZIndex = 5;
    TextLabel3.Parent = Frame3;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
    local u28, u29 = GameConsole.PixelButton(u17, "Send", ACCENT);
    u28.Selectable = true;
    u28.ZIndex = 5;
    u29.FontFace = FONT_SEMI;
    u29.Text = "Send";
    local CaptionShadow = u28:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Status";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT_MEDIUM;
    TextLabel4.Text = "";
    TextLabel4.TextColor3 = Color3_fromRGB_ret;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.ZIndex = 4;
    TextLabel4.Parent = u17;
    TextLabel4.TextWrapped = true;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
    local u30 = false;
    local u31 = false;
    local u32 = false;
    local u33 = false;

    local function measure() -- Line: 192
        -- upvalues: DialogMotion (ref), u17 (copy), measure (copy), ScreenGui (copy), u19 (copy), Frame2 (copy), TextLabel (copy), TextLabel2 (copy), u21 (copy), Frame3 (copy), TextBox (copy), TextLabel3 (copy), u28 (copy), u29 (copy), TextLabel4 (copy)
        if DialogMotion.DeferLayout(u17, measure) then
            return;
        end;

        local v34, v35 = DialogMotion.Viewport(ScreenGui);
        local math_max_ret = math.max(220, v34.Y - v35);
        local v36 = math_max_ret < 460 and true or v34.X < 620;
        local math_clamp_ret = math.clamp(v34.X - 24, 300, 520);
        local v37 = not v36 and 400 or math.min(math_max_ret - 12, 320);
        u17.Size = UDim2.fromOffset(math_clamp_ret, v37);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret = math.round(v34.X / 2);
        local math_max_ret2 = math.max(v34.Y / 2, v35 + 6 + v37 / 2);
        u17.Position = UDim2_fromOffset(math_round_ret, (math.round(math_max_ret2)));
        local v38 = v36 and 12 or 20;
        local v39 = math_clamp_ret - 19 - v38 * 2;
        local v40 = v38 + 8;
        local v41 = v38 + 8;
        local v42 = v36 and 32 or 40;
        u19.Size = UDim2.fromOffset(v42, v42);
        u19.Position = UDim2.fromOffset(v40 + v39 - math.round(v42 / 2), v41 + math.round(v42 / 2));
        local v43 = v36 and 30 or 42;
        Frame2.Position = UDim2.fromOffset(v40, v41);
        Frame2.Size = UDim2.fromOffset(v43, v43);
        TextLabel.TextSize = v36 and 18 or 22;
        TextLabel.Position = UDim2.fromOffset(v40 + v43 + 10, v41);
        TextLabel.Size = UDim2.fromOffset(v39 - v43 - v42 - 18, v43);
        local v44 = v41 + math.max(v43, v42) + (v36 and 4 or 10);
        local v45 = v36 and 30 or 36;
        TextLabel2.TextSize = v36 and 12 or 14;
        TextLabel2.Position = UDim2.fromOffset(v40, v44);
        TextLabel2.Size = UDim2.fromOffset(v39, v45);
        local v46 = v44 + v45 + (v36 and 4 or 8);
        local math_floor_ret = math.floor((v39 - (#u21 - 1) * 6) / #u21);
        local v47 = v36 and 30 or 36;

        for i, v in ipairs(u21) do
            v.button.Position = UDim2.fromOffset(v40 + (i - 1) * (math_floor_ret + 6), v46);
            v.button.Size = UDim2.fromOffset(math_floor_ret, v47);
            v.caption.TextSize = v36 and 13 or 15;
        end;

        local v48 = v36 and 36 or 44;
        local v49 = v37 - (v38 + 11) - v48;
        local v50 = v46 + v47 + (v36 and 6 or 10);
        local math_max_ret3 = math.max(56, v49 - (v36 and 6 or 10) - v50);
        Frame3.Position = UDim2.fromOffset(v40, v50);
        Frame3.Size = UDim2.fromOffset(v39, math_max_ret3);
        local v51 = v36 and 14 or 16;
        TextBox.Position = UDim2.fromOffset(10, 8);
        TextBox.Size = UDim2.new(1, -20, 1, -(v51 + 12));
        TextBox.TextSize = v36 and 14 or 16;
        TextLabel3.TextSize = v36 and 11 or 12;
        TextLabel3.Position = UDim2.new(0, 10, 1, -(v51 + 4));
        TextLabel3.Size = UDim2.new(1, -20, 0, v51);
        local v52 = v36 and 104 or 128;
        u28.Position = UDim2.fromOffset(v40 + v39 - v52, v49);
        u28.Size = UDim2.fromOffset(v52, v48);
        u29.TextSize = v36 and 15 or 16;
        TextLabel4.TextSize = v36 and 12 or 14;
        TextLabel4.Position = UDim2.fromOffset(v40, v49);
        TextLabel4.Size = UDim2.fromOffset(v39 - v52 - 10, v48);
    end;

    local function paintCounter() -- Line: 258
        -- upvalues: TextBox (copy), TextLabel3 (copy), SuggestionConfig (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret (ref)
        local v53 = utf8.len(TextBox.Text) or #TextBox.Text;
        TextLabel3.Text = v53 .. " / " .. SuggestionConfig.MAX_CHARS;
        local v54;

        if v53 > 0 and v53 < SuggestionConfig.MIN_CHARS then
            v54 = Color3_fromRGB_ret5;
        else
            v54 = Color3_fromRGB_ret;
        end;

        TextLabel3.TextColor3 = v54;
    end;

    local function submit() -- Line: 264
        -- upvalues: u33 (ref), TextBox (copy), SuggestionConfig (ref), TextLabel4 (copy), Color3_fromRGB_ret5 (ref), ReplicatedStorage (ref), u29 (copy), u28 (copy), InventoryChrome (ref), Color3_fromRGB_ret (ref), Color3_new_ret (ref), GameAudio (ref), u20 (ref)
        if u33 then
            return;
        end;

        local Text = TextBox.Text;

        if (utf8.len(Text:gsub("%s+", " "):match("^%s*(.-)%s*$") or "") or 0) < SuggestionConfig.MIN_CHARS then
            TextLabel4.TextColor3 = Color3_fromRGB_ret5;
            TextLabel4.Text = "Tell us a bit more: at least " .. SuggestionConfig.MIN_CHARS .. " characters.";

            return;
        end;

        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("SubmitSuggestion");
        end;

        if not (Events and Events:IsA("RemoteFunction")) then
            TextLabel4.TextColor3 = Color3_fromRGB_ret5;
            TextLabel4.Text = "Suggestions aren\'t available right now. Try again in a minute.";

            return;
        end;

        u33 = true;
        u29.Text = "...";
        u28.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
        TextLabel4.TextColor3 = Color3_fromRGB_ret;
        TextLabel4.Text = "Sending...";
        local u55 = false;

        local function finish(p56: boolean, p57: string) -- Line: 286
            -- upvalues: u55 (ref), u33 (ref), u29 (ref), u28 (ref), InventoryChrome (ref), TextLabel4 (ref), Color3_new_ret (ref), Color3_fromRGB_ret5 (ref), TextBox (ref), GameAudio (ref)
            if u55 then
                return;
            end;

            u55 = true;
            u33 = false;
            u29.Text = "Send";
            u28.ImageColor3 = InventoryChrome.ButtonColors.Primary;
            local v58;

            if p56 then
                v58 = Color3_new_ret;
            else
                v58 = Color3_fromRGB_ret5;
            end;

            TextLabel4.TextColor3 = v58;
            TextLabel4.Text = p57;

            if p56 then
                TextBox.Text = "";
                GameAudio.Play("Click");
            end;
        end;

        task.delay(15, function() -- Line: 299
            -- upvalues: u55 (ref), u33 (ref), u29 (ref), u28 (ref), InventoryChrome (ref), TextLabel4 (ref), Color3_fromRGB_ret5 (ref)
            if u55 then
                return;
            end;

            u55 = true;
            u33 = false;
            u29.Text = "Send";
            u28.ImageColor3 = InventoryChrome.ButtonColors.Primary;
            TextLabel4.TextColor3 = Color3_fromRGB_ret5;
            TextLabel4.Text = "The server didn\'t answer. Try again in a minute.";
        end);
        local u59 = u20;
        task.spawn(function() -- Line: 303
            -- upvalues: Events (copy), u59 (copy), Text (copy), u55 (ref), u33 (ref), u29 (ref), u28 (ref), InventoryChrome (ref), TextLabel4 (ref), Color3_fromRGB_ret5 (ref), Color3_new_ret (ref), TextBox (ref), GameAudio (ref)
            local v60, v61, v62 = pcall(function() -- Line: 304
                -- upvalues: Events (ref), u59 (ref), Text (ref)
                return Events:InvokeServer(u59, Text);
            end);

            if not v60 then
                if u55 then
                    return;
                end;

                u55 = true;
                u33 = false;
                u29.Text = "Send";
                u28.ImageColor3 = InventoryChrome.ButtonColors.Primary;
                TextLabel4.TextColor3 = Color3_fromRGB_ret5;
                TextLabel4.Text = "Something went wrong. Try again in a minute.";

                return;
            end;

            local v63 = v61 == true;
            local v64 = typeof(v62) ~= "string" and (v61 == true and "Thanks! Your suggestion was sent." or "That couldn\'t be sent.") or v62;

            if u55 then
                return;
            end;

            u55 = true;
            u33 = false;
            u29.Text = "Send";
            u28.ImageColor3 = InventoryChrome.ButtonColors.Primary;
            local v65;

            if v63 then
                v65 = Color3_new_ret;
            else
                v65 = Color3_fromRGB_ret5;
            end;

            TextLabel4.TextColor3 = v65;
            TextLabel4.Text = v64;

            if v63 then
                TextBox.Text = "";
                GameAudio.Play("Click");
            end;
        end);
    end;

    local function closeModal() -- Line: 316
        -- upvalues: u30 (ref), u31 (ref), TextBox (copy), GameAudio (ref), ScreenGui (copy), u32 (ref), u16 (copy), DialogMotion (ref), u17 (copy), Frame (copy)
        if not u30 or u31 then
            return;
        end;

        u31 = true;
        TextBox:ReleaseFocus();
        GameAudio.Play("DialogClose");
        DialogMotion.Close(u17, {
            shade = Frame
        }, function() -- Line: 321, Name: done
            -- upvalues: u31 (ref), u30 (ref), ScreenGui (ref), u32 (ref), u16 (ref)
            if not u31 then
                return;
            end;

            u31 = false;
            u30 = false;
            ScreenGui.Enabled = false;

            if u32 and u16:GetAttribute("DialogVisible") ~= true then
                u16:SetAttribute("DialogOpen", nil);
            end;

            u32 = false;
        end);
    end;

    local function openModal(p66: string?) -- Line: 334
        -- upvalues: TextBox (copy), SuggestionConfig (ref), u30 (ref), u31 (ref), u33 (ref), TextLabel4 (copy), ScreenGui (copy), Frame (copy), u16 (copy), u32 (ref), GameAudio (ref), measure (copy), TextLabel3 (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret (ref), DialogMotion (ref), u17 (copy)
        if p66 and p66 ~= "" then
            local utf8_offset_ret = utf8.offset(p66, SuggestionConfig.MAX_CHARS + 1);

            if utf8_offset_ret then
                p66 = p66:sub(1, utf8_offset_ret - 1);
            end;

            TextBox.Text = p66;
        end;

        if u30 and not u31 then
            return;
        end;

        u30 = true;
        u31 = false;

        if not u33 then
            TextLabel4.Text = "";
        end;

        ScreenGui.Enabled = true;
        Frame.Visible = true;

        if u16:GetAttribute("DialogOpen") ~= true then
            u32 = true;
            u16:SetAttribute("DialogOpen", true);
        end;

        GameAudio.Play("DialogOpen");
        measure();
        local v67 = utf8.len(TextBox.Text) or #TextBox.Text;
        TextLabel3.Text = v67 .. " / " .. SuggestionConfig.MAX_CHARS;
        local v68;

        if v67 > 0 and v67 < SuggestionConfig.MIN_CHARS then
            v68 = Color3_fromRGB_ret5;
        else
            v68 = Color3_fromRGB_ret;
        end;

        TextLabel3.TextColor3 = v68;
        DialogMotion.Open(u17, {
            shadeAlpha = 0.4,
            shade = Frame
        });
    end;

    for _, v in ipairs(u21) do
        v.button.Activated:Connect(function() -- Line: 353
            -- upvalues: u20 (ref), v (copy), GameAudio (ref), paintChips (copy)
            u20 = v.name;
            GameAudio.Play("Click");
            paintChips();
        end);
    end;

    TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 359
        -- upvalues: TextBox (copy), SuggestionConfig (ref), TextLabel3 (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret (ref)
        local utf8_len_ret = utf8.len(TextBox.Text);

        if utf8_len_ret and SuggestionConfig.MAX_CHARS < utf8_len_ret then
            local Text = TextBox.Text;
            local utf8_offset_ret = utf8.offset(Text, SuggestionConfig.MAX_CHARS + 1);

            if utf8_offset_ret then
                Text = Text:sub(1, utf8_offset_ret - 1);
            end;

            TextBox.Text = Text;

            return;
        end;

        local v69 = utf8.len(TextBox.Text) or #TextBox.Text;
        TextLabel3.Text = v69 .. " / " .. SuggestionConfig.MAX_CHARS;
        local v70;

        if v69 > 0 and v69 < SuggestionConfig.MIN_CHARS then
            v70 = Color3_fromRGB_ret5;
        else
            v70 = Color3_fromRGB_ret;
        end;

        TextLabel3.TextColor3 = v70;
    end);
    u28.Activated:Connect(submit);
    u19.Activated:Connect(closeModal);
    Frame.InputBegan:Connect(function(p71) -- Line: 369
        -- upvalues: u17 (copy), closeModal (copy)
        local UserInputType = p71.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p71.Position.X, p71.Position.Y);
        local AbsolutePosition = u17.AbsolutePosition;
        local AbsoluteSize = u17.AbsoluteSize;

        if Vector2_new_ret.X < AbsolutePosition.X or (Vector2_new_ret.Y < AbsolutePosition.Y or (Vector2_new_ret.X > AbsolutePosition.X + AbsoluteSize.X or Vector2_new_ret.Y > AbsolutePosition.Y + AbsoluteSize.Y)) then
            closeModal();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p72, p73) -- Line: 376
        -- upvalues: u30 (ref), UserInputService (ref), closeModal (copy)
        if not u30 then
            return;
        end;

        if p72.KeyCode == Enum.KeyCode.Escape or p72.KeyCode == Enum.KeyCode.ButtonB then
            if p73 and UserInputService:GetFocusedTextBox() then
                return;
            end;

            closeModal();
        end;
    end);
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 383
        -- upvalues: u30 (ref), u31 (ref), measure (copy)
        if u30 and not u31 then
            measure();
        end;
    end);
    GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function() -- Line: 384
        -- upvalues: u30 (ref), u31 (ref), measure (copy)
        if u30 and not u31 then
            measure();
        end;
    end);

    return {
        Open = openModal,
        Close = closeModal
    };
end;

function u1.Open(p74: userdata, p75: string?) -- Line: 389
    -- upvalues: u2 (ref), build (copy)
    if not u2 then
        u2 = build(p74);
    end;

    if u2 then
        u2.Open(p75);
    end;
end;

function u1.Listen(u76: userdata) -- Line: 395
    -- upvalues: u3 (ref), ReplicatedStorage (copy), u1 (copy)
    if u3 then
        return;
    end;

    u3 = true;
    task.spawn(function() -- Line: 398
        -- upvalues: ReplicatedStorage (ref), u1 (ref), u76 (copy)
        local SuggestionOpen = ReplicatedStorage:WaitForChild("Events"):WaitForChild("SuggestionOpen", 60);

        if not (SuggestionOpen and SuggestionOpen:IsA("RemoteEvent")) then
            return;
        end;

        SuggestionOpen.OnClientEvent:Connect(function(p77) -- Line: 402
            -- upvalues: u1 (ref), u76 (ref)
            local Open = u1.Open;

            if typeof(p77) ~= "string" then
                p77 = nil;
            end;

            Open(u76, p77);
        end);
    end);
end;

return u1;