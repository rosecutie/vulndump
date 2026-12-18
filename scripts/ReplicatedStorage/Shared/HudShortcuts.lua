-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local FireflySwordLevels = require(script_Parent.FireflySwordLevels);
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local ClientSettings = require(script_Parent.ClientSettings);
local FyreflyCoreConfig = require(script_Parent.FyreflyCoreConfig);
local LevelRewardTable = require(script_Parent.LevelRewardTable);
local SurgeonLevels = require(script_Parent.SurgeonLevels);
local FisherLevels = require(script_Parent.FisherLevels);
local CarnivalTrack = require(script_Parent.CarnivalTrack);
local HudDevice = require(script_Parent.HudDevice);
local PetCompanion = require(script_Parent.PetCompanion);
local PlayerPolicy = require(script_Parent.PlayerPolicy);
local SpecialPassConfig = require(script_Parent.SpecialPassConfig);
local WelcomeGift = require(script_Parent.WelcomeGift);
local TowerConfig = require(script_Parent.TowerConfig);
local RiftConfig = require(script_Parent.RiftConfig);
local v1 = {};
local GLASS = GameConsole.GLASS;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(19, 38, 12);
local Color3_fromRGB_ret3 = Color3.fromRGB(84, 224, 174);
local Color3_fromRGB_ret4 = Color3.fromRGB(9, 31, 42);
local Color3_fromRGB_ret5 = Color3.fromRGB(10, 38, 52);
local Color3_fromRGB_ret6 = Color3.fromRGB(94, 242, 194);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 224, 140);
local BATTERY_ATTR = FyreflyCoreConfig.BATTERY_ATTR;
local RESONANCE_ATTR = FyreflyCoreConfig.RESONANCE_ATTR;
local TweenInfo_new_ret = TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret3 = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local Color3_fromRGB_ret8 = Color3.fromRGB(71, 121, 146);

local function attrCount(p2) -- Line: 76
    if typeof(p2) ~= "number" then
        return p2 == true and 1 or 0;
    end;

    local math_floor_ret = math.floor(p2);

    return math.max(0, math_floor_ret);
end;

local function moving() -- Line: 85
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function icon(p3: userdata, p4: any, p5: number) -- Line: 90
    -- upvalues: AssetImages (copy), ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = p5;
    Frame.Parent = p3;

    if typeof(p4) == "string" then
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get(p4);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Parent = Frame;
    end;

    local v6;

    if typeof(p4) == "number" then
        v6 = ItemAtlas[p4];
    else
        v6 = nil;
    end;

    if v6 then
        ItemIcon.Draw(Frame, v6, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = p5;
        end;
    end;

    return Frame;
end;

local function text(p7: userdata, p8: string, p9: string, p10, p11: number, p12: userdata?, p13: boolean?) -- Line: 113
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p8;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p12 or InventoryChrome.FONT;
    TextLabel.Text = p9;
    TextLabel.TextColor3 = p10;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = p11;
    TextLabel.Parent = p7;

    if p13 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function tile(p14: userdata, p15: string, p16: any, p17: string, p18: string?, p19, p20: number) -- Line: 133
    -- upvalues: GameConsole (copy), icon (copy), Color3_new_ret (copy), InventoryChrome (copy), Color3_fromRGB_ret (copy)
    local v21 = GameConsole.Box("ImageButton", p14, p15, p19, GameConsole.GLASS_TRANSPARENCY);
    v21.Selectable = true;
    v21.ZIndex = p20;
    local ChatFill = v21:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = p20;
    end;

    GameConsole.Pressable(v21);
    local v22 = icon(v21, p16, p20 + 2);
    local FONT_SEMI = InventoryChrome.FONT_SEMI;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI or InventoryChrome.FONT;
    TextLabel.Text = p17;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = p20 + 2;
    TextLabel.Parent = v21;
    InventoryChrome.Shadow(TextLabel);
    local v23;

    if p18 then
        v23 = Enum.TextYAlignment.Bottom;
    else
        v23 = Enum.TextYAlignment.Center;
    end;

    TextLabel.TextYAlignment = v23;
    TextLabel.LineHeight = 0.92;
    local v24;

    if p18 then
        local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
        v24 = Instance.new("TextLabel");
        v24.Name = "Note";
        v24.BackgroundTransparency = 1;
        v24.FontFace = FONT_MEDIUM or InventoryChrome.FONT;
        v24.Text = p18;
        v24.TextColor3 = Color3_fromRGB_ret;
        v24.TextStrokeTransparency = 1;
        v24.TextXAlignment = Enum.TextXAlignment.Left;
        v24.ZIndex = p20 + 2;
        v24.Parent = v21;
    else
        v24 = nil;
    end;

    if v24 then
        v24.TextYAlignment = Enum.TextYAlignment.Top;
        v24.TextTruncate = Enum.TextTruncate.AtEnd;
    end;

    return {
        button = v21,
        icon = v22,
        title = TextLabel,
        note = v24
    };
end;

local function fitTile(p25: table, p26: number, p27: number, p28: number, p29: boolean?) -- Line: 155
    p25.button.Size = UDim2.fromOffset(p26, p27);
    p25.title.Visible = not p29;

    if p25.note then
        p25.note.Visible = not p29;
    end;

    if p29 then
        local v30 = p27 - 22;
        p25.icon.Position = UDim2.fromOffset(math.round((p26 - v30) / 2) - 1, 9);
        p25.icon.Size = UDim2.fromOffset(v30, v30);

        return;
    end;

    local v31 = p27 - 20;
    p25.icon.Position = UDim2.fromOffset(10, 9);
    p25.icon.Size = UDim2.fromOffset(v31, v31);
    local v32 = v31 + 10 + 6;
    local v33 = p26 - v32 - 12;
    p25.title.TextSize = p28;

    if not p25.note then
        p25.title.Position = UDim2.fromOffset(v32, 6);
        p25.title.Size = UDim2.fromOffset(v33, p27 - 16);

        return;
    end;

    local math_floor_ret = math.floor((p27 - 18) / 2);
    p25.title.Position = UDim2.fromOffset(v32, 8);
    p25.title.Size = UDim2.fromOffset(v33, math_floor_ret);
    p25.note.TextSize = math.max(11, p28 - 3);
    p25.note.Position = UDim2.fromOffset(v32, math_floor_ret + 8 + 1);
    p25.note.Size = UDim2.fromOffset(v33, math_floor_ret);
end;

function v1.mount(u34: userdata, u35: table) -- Line: 185
    -- upvalues: tile (copy), GLASS (copy), icon (copy), GameAudio (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret4 (copy), InventoryChrome (copy), Color3_new_ret (copy), Players (copy), PetCompanion (copy), FireflySwordLevels (copy), script_Parent (copy), AssetImages (copy), GameConsole (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret8 (copy), ClientSettings (copy), HudDevice (copy), fitTile (copy), SurgeonLevels (copy), FisherLevels (copy), CarnivalTrack (copy), LevelRewardTable (copy), WelcomeGift (copy), TowerConfig (copy), RiftConfig (copy), PlayerPolicy (copy), SpecialPassConfig (copy), TweenService (copy), TweenInfo_new_ret (copy), GuiService (copy), TweenInfo_new_ret3 (copy), RESONANCE_ATTR (copy), FyreflyCoreConfig (copy), BATTERY_ATTR (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret3 (copy), TweenInfo_new_ret2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Shortcuts";
    Frame.BackgroundTransparency = 1;
    Frame.Visible = false;
    Frame.ZIndex = 6;
    Frame.Parent = u34;
    local u36 = tile(Frame, "Lantern", "lantern_icon.png", "Lantern", nil, GLASS, 6);
    local u37 = { u36 };
    local u38;

    if u35.events then
        u38 = tile(Frame, "Events", "events_icon.png", "Events", nil, GLASS, 6);
    else
        u38 = nil;
    end;

    if u38 then
        table.insert(u37, u38);
    end;

    local v39;

    if u35.pets then
        v39 = tile(Frame, "Pets", "pet_menu_button.png", "Pets", nil, GLASS, 6);
    else
        v39 = nil;
    end;

    if v39 then
        table.insert(u37, v39);
    end;

    local u40 = tile(Frame, "WinterTools", 17210, "Tools", nil, GLASS, 6);
    local u41 = icon(u40.button, 17110, 8);
    local u42 = false;
    u40.button.Activated:Connect(function() -- Line: 205
        -- upvalues: GameAudio (ref)
        GameAudio.Play("Click");
        require(script.Parent.WinterTools).Open();
    end);
    local u43 = u35.fyrefly or u35.onFyrefly;
    local u44;

    if u43 then
        u44 = tile(Frame, "Fyrefly", "sam_icon.png", "Fyrefly", nil, GLASS, 6);
    else
        u44 = nil;
    end;

    local u45, u46, u47, u48;

    if u44 then
        u44.button.Visible = false;
        u45 = Instance.new("Frame");
        u45.Name = "BatteryTrack";
        u45.BackgroundColor3 = Color3_fromRGB_ret5;
        u45.BorderSizePixel = 0;
        u45.Position = UDim2.new(0, 8, 1, -11);
        u45.Size = UDim2.new(1, -18, 0, 3);
        u45.ZIndex = 9;
        u45.Parent = u44.button;
        u46 = Instance.new("Frame");
        u46.Name = "BatteryFill";
        u46.BackgroundColor3 = Color3_fromRGB_ret6;
        u46.BorderSizePixel = 0;
        u46.Size = UDim2.fromScale(0, 1);
        u46.Visible = false;
        u46.ZIndex = 10;
        u46.Parent = u45;
        u47 = Instance.new("Frame");
        u47.Name = "CooldownVeil";
        u47.BackgroundColor3 = Color3_fromRGB_ret4;
        u47.BackgroundTransparency = 0.45;
        u47.BorderSizePixel = 0;
        u47.Position = UDim2.fromOffset(7, 8);
        u47.Size = UDim2.new(1, -17, 1, -18);
        u47.Visible = false;
        u47.ZIndex = 9;
        u47.Parent = u44.button;
        u48 = Instance.new("TextLabel");
        u48.Name = "CooldownText";
        u48.BackgroundTransparency = 1;
        u48.FontFace = InventoryChrome.FONT;
        u48.TextColor3 = Color3_new_ret;
        u48.TextSize = 13;
        u48.TextStrokeTransparency = 1;
        u48.Text = "";
        u48.Position = UDim2.fromOffset(-1, -1);
        u48.Size = UDim2.fromScale(1, 1);
        u48.Visible = false;
        u48.ZIndex = 11;
        u48.Parent = u44.button;
        InventoryChrome.Shadow(u48);
    else
        u48 = nil;
        u45 = nil;
        u46 = nil;
        u47 = nil;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local u49 = u34:FindFirstAncestorOfClass("PlayerGui");
    local u50 = {};
    local u51 = tile(Frame, "Form", 0, "Form", "Hold to choose", GLASS, 6);
    u51.title.FontFace = InventoryChrome.FONT;
    local u52 = false;
    local u53 = false;
    local u54 = false;
    local meteoricHud = u35.meteoricHud;
    local u55 = nil;
    local u56 = false;

    local function rebuildButtons() -- Line: 276
        -- upvalues: u44 (copy), PetCompanion (ref), LocalPlayer (copy), u50 (copy), u37 (copy), u40 (copy), u41 (copy), FireflySwordLevels (ref), u53 (ref), u42 (ref), u51 (copy), u52 (ref), script_Parent (ref), u54 (ref), u34 (copy), Frame (copy)
        local v57;

        if u44 == nil then
            v57 = false;
        else
            v57 = PetCompanion.HasMeteoricStrike(LocalPlayer.Character);
        end;

        table.clear(u50);

        for _, v in ipairs(u37) do
            table.insert(u50, v);
        end;

        if u44 then
            u44.button.Visible = v57;

            if v57 then
                table.insert(u50, u44);
            end;
        end;

        local v58 = LocalPlayer:GetAttribute("WinterHat") ~= nil and true or LocalPlayer:GetAttribute("WinterEnabled") == true;
        u40.button.Visible = v58;

        if v58 then
            table.insert(u50, u40);
        end;

        u41.Visible = LocalPlayer:GetAttribute("WinterHat") == nil;
        u40.icon.Visible = not u41.Visible;
        local Character = LocalPlayer.Character;
        local v59;

        if Character == nil then
            v59 = false;
        else
            v59 = FireflySwordLevels.IsSword(Character:GetAttribute("HandId")) and Character:GetAttribute("FireflyForm") ~= nil;
        end;

        local v60 = (v57 ~= u53 or v58 ~= u42) and true or v59 ~= u51.button.Visible;
        u51.button.Visible = v59;

        if v59 then
            table.insert(u50, u51);

            if not u52 then
                u52 = true;
                task.defer(function() -- Line: 301
                    -- upvalues: script_Parent (ref), u54 (ref), u34 (ref), Frame (ref), u51 (ref)
                    local FireflyFormPicker = require(script_Parent.FireflyFormPicker);

                    if not u54 then
                        FireflyFormPicker.Mount(u34, Frame, u51.button, u51.icon, u51.title);
                    end;
                end);
            end;
        end;

        u42 = v58;
        u53 = v57;

        return v60;
    end;

    rebuildButtons();
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Waiting";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = GameConsole.ACCENT;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Visible = false;
    ImageLabel.ZIndex = 9;
    ImageLabel.Parent = u36.button;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Count";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Position = UDim2.fromOffset(-1, -2);
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.ZIndex = 10;
    TextLabel.Parent = ImageLabel;
    local u61 = 0;
    local u62 = ImageLabel:Clone();
    local v63;

    if u38 then
        v63 = u38.button;
    else
        v63 = nil;
    end;

    u62.Parent = v63;
    local Count = u62:FindFirstChild("Count");
    local u64 = GameConsole.PixelButton(u34, "ShortcutsHandle", Color3_fromRGB_ret8);
    u64.AnchorPoint = Vector2.new(0.5, 0.5);
    u64.Selectable = true;
    u64.Visible = false;
    u64.ZIndex = 6;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Chevron";
    Frame2.BackgroundTransparency = 1;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.new(0.5, -1, 0.5, -2);
    Frame2.ZIndex = 8;
    Frame2.Parent = u64;
    local u65 = {};
    local u66 = 0;

    for i, v in ipairs({ -45, 45 }) do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Stroke" .. i;
        Frame3.BorderSizePixel = 0;
        Frame3.BackgroundColor3 = Color3_new_ret;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Rotation = v;
        Frame3.ZIndex = 8;
        Frame3.Parent = Frame2;
        table.insert(u65, Frame3);
    end;

    local u67 = false;
    local u68 = ClientSettings.Get("sc") == true;
    local u69 = 48;
    local u70 = 130;
    local Vector2_zero = Vector2.zero;
    local u71 = false;
    local u72 = 130;

    local function publish() -- Line: 382
        -- upvalues: u71 (ref), Frame (copy), Vector2_zero (ref), u72 (ref), u64 (copy), u69 (ref), u70 (ref), u50 (copy), u34 (copy)
        local v73, v74;

        if u71 then
            if Frame.Visible then
                v73 = Vector2_zero.X + u72 + 6 + u64.Size.X.Offset;
            elseif u64.Visible then
                v73 = Vector2_zero.X + u64.Size.X.Offset;
            else
                v73 = nil;
            end;

            if Frame.Visible or u64.Visible then
                v74 = Vector2_zero.Y + u69;
            else
                v74 = nil;
            end;
        else
            if Frame.Visible then
                v73 = Vector2_zero.X + u70;
            elseif u64.Visible then
                v73 = Vector2_zero.X + u64.Size.X.Offset;
            else
                v73 = nil;
            end;

            if Frame.Visible then
                v74 = Vector2_zero.Y + #u50 * (u69 + 6) + u64.Size.Y.Offset;
            elseif u64.Visible then
                v74 = Vector2_zero.Y + u64.Size.Y.Offset;
            else
                v74 = nil;
            end;
        end;

        local v75;

        if v73 then
            v75 = math.round(v73);
        else
            v75 = nil;
        end;

        u34:SetAttribute("HudShortcutsRight", v75);
        local v76;

        if v74 then
            v76 = math.round(v74);
        else
            v76 = nil;
        end;

        u34:SetAttribute("HudShortcutsBottom", v76);
        u34:SetAttribute("HudShortcutsRow", u71 and v74 and true or nil);
    end;

    local function layout() -- Line: 400
        -- upvalues: u34 (copy), HudDevice (ref), u69 (ref), u70 (ref), u71 (ref), u72 (ref), u50 (copy), Vector2_zero (ref), Frame (copy), fitTile (ref), u51 (copy), u40 (copy), u41 (copy), u45 (ref), u48 (ref), ImageLabel (copy), TextLabel (copy), u62 (copy), Count (copy), u64 (copy), Frame2 (copy), u65 (copy)
        local AbsoluteSize = u34.AbsoluteSize;
        local Attribute = u34:GetAttribute("HudProfileLeft");
        local Attribute2 = u34:GetAttribute("HudProfileBottom");

        if AbsoluteSize.Y < 1 or (typeof(Attribute) ~= "number" or typeof(Attribute2) ~= "number") then
            return false;
        end;

        local v77 = HudDevice.Compact(u34);
        local v78;

        if v77 then
            local v79 = math.min(AbsoluteSize.X, AbsoluteSize.Y) * 0.11;
            local math_round_ret = math.round(v79);
            v78 = math.clamp(math_round_ret, 44, 50);
        else
            local math_round_ret = math.round(AbsoluteSize.Y * 0.1);
            v78 = math.clamp(math_round_ret, 46, 66);
        end;

        u69 = v78;
        local v80;

        if v77 then
            v80 = u69;
        else
            local math_round_ret = math.round(u69 * 3.1);
            v80 = math.clamp(math_round_ret, 140, 200);
        end;

        u70 = v80;
        u71 = v77;
        local v81;

        if u71 then
            v81 = #u50 * (u69 + 6) - 6;
        else
            v81 = u70;
        end;

        u72 = v81;
        local Vector2_new = Vector2.new;
        local math_round_ret = math.round(u69 * 0.12);
        Vector2_zero = Vector2_new(Attribute, Attribute2 + math.max(6, math_round_ret));
        Frame.Position = UDim2.fromOffset(Vector2_zero.X, Vector2_zero.Y);
        local v82;

        if u71 then
            v82 = UDim2.fromOffset(u72, u69);
        else
            v82 = UDim2.fromOffset(u70, #u50 * (u69 + 6) - 6);
        end;

        Frame.Size = v82;
        local math_round_ret2 = math.round(u69 * 0.31);
        local math_clamp_ret = math.clamp(math_round_ret2, 14, 19);

        for i, v in ipairs(u50) do
            fitTile(v, u70, u69, math_clamp_ret, v77);

            if v == u51 then
                local v83;

                if v77 then
                    v83 = Enum.TextXAlignment.Center;
                else
                    v83 = Enum.TextXAlignment.Left;
                end;

                u51.title.TextXAlignment = v83;
            end;

            if v77 and v == u51 then
                u51.icon.Size = UDim2.fromOffset(19, 19);
                u51.icon.Position = UDim2.new(0.5, -11, 0, 7);
                u51.title.Visible = true;
                u51.title.TextSize = 12;
                u51.title.Position = UDim2.new(0, -1, 1, -21);
                u51.title.Size = UDim2.new(1, 0, 0, 15);
            end;

            if v == u40 then
                local Position = u40.icon.Position;
                local AnchorPoint = u40.icon.AnchorPoint;
                u41.Size = u40.icon.Size;
                u41.Position = Position;
                u41.AnchorPoint = AnchorPoint;
            end;

            v.button.AnchorPoint = Vector2.new(0.5, 0.5);
            local math_round_ret3 = math.round((i - 1) * (u69 + 6) + u69 / 2);
            local button = v.button;
            local v84;

            if u71 then
                v84 = UDim2.fromOffset(math_round_ret3, (math.round(u69 / 2)));
            else
                v84 = UDim2.fromOffset(math.round(u70 / 2), math_round_ret3);
            end;

            button.Position = v84;
        end;

        if u45 then
            local v85;

            if v77 then
                v85 = UDim2.new(0, 8, 1, -11);
            else
                v85 = UDim2.new(0, 10, 1, -11);
            end;

            u45.Position = v85;
            local v86;

            if v77 then
                v86 = UDim2.new(1, -18, 0, 3);
            else
                v86 = UDim2.new(1, -22, 0, 3);
            end;

            u45.Size = v86;
        end;

        if u48 then
            u48.TextSize = v77 and 13 or 15;
        end;

        local math_round_ret3 = math.round(u69 * 0.44);
        local math_max_ret = math.max(22, math_round_ret3);
        ImageLabel.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
        local math_round_ret4 = math.round(math_max_ret * 0.55);
        TextLabel.TextSize = math.max(12, math_round_ret4);
        u62.Size = ImageLabel.Size;
        Count.TextSize = TextLabel.TextSize;
        local v87 = u71 and 44 or math.round(u69 * 0.95);
        local v88;

        if u71 then
            v88 = math.max(44, u69);
        else
            local math_round_ret5 = math.round(u69 * 0.55);
            v88 = math.max(26, math_round_ret5);
        end;

        u64.Size = UDim2.fromOffset(v87, v88);
        local v89 = math.min(v87, v88) * 0.34;
        local math_round_ret5 = math.round(v89);
        local math_clamp_ret2 = math.clamp(math_round_ret5, 8, 16);
        Frame2.Size = UDim2.fromOffset(math_clamp_ret2, math_clamp_ret2);

        for i, v in ipairs(u65) do
            v.Size = UDim2.fromOffset(math_clamp_ret2, 4);
            v.Position = UDim2.new(0.5, 0, 0.5, (math.round((i == 1 and -1 or 1) * math_clamp_ret2 * 0.3)));
        end;

        return true;
    end;

    local function handleSpot() -- Line: 465
        -- upvalues: u64 (copy), u71 (ref), u68 (ref), Vector2_zero (ref), u72 (ref), u69 (ref), u50 (copy)
        local Size = u64.Size;

        if u71 then
            local v90;

            if u68 then
                v90 = Vector2_zero.X;
            else
                v90 = Vector2_zero.X + u72 + 6;
            end;

            return UDim2.fromOffset(math.round(v90 + Size.X.Offset / 2), (math.round(Vector2_zero.Y + u69 / 2)));
        end;

        local v91;

        if u68 then
            v91 = Vector2_zero.Y;
        else
            v91 = Vector2_zero.Y + #u50 * (u69 + 6);
        end;

        return UDim2.fromOffset(math.round(Vector2_zero.X + Size.X.Offset / 2), (math.round(v91 + Size.Y.Offset / 2)));
    end;

    local function paintBadge() -- Line: 475
        -- upvalues: LocalPlayer (copy), SurgeonLevels (ref), FisherLevels (ref), CarnivalTrack (ref), LevelRewardTable (ref), u38 (copy), WelcomeGift (ref), TowerConfig (ref), RiftConfig (ref), PlayerPolicy (ref), SpecialPassConfig (ref), u68 (ref), u62 (copy), Count (copy), u66 (ref), Frame (copy), GameConsole (ref), ImageLabel (copy), u64 (copy), u36 (copy), TextLabel (copy), u61 (ref)
        local Attribute = LocalPlayer:GetAttribute(SurgeonLevels.WAITING_ATTRIBUTE);
        local Attribute2 = LocalPlayer:GetAttribute(FisherLevels.WAITING_ATTRIBUTE);
        local Attribute3 = LocalPlayer:GetAttribute(CarnivalTrack.WAITING_ATTRIBUTE);
        local Attribute4 = LocalPlayer:GetAttribute("ChefRewardsWaiting");
        local Attribute5 = LocalPlayer:GetAttribute("GhostRewardsWaiting");
        local Attribute6 = LocalPlayer:GetAttribute("GoalsWaiting");
        local Attribute7 = LocalPlayer:GetAttribute("RoleQuestWaiting");
        local Attribute8 = LocalPlayer:GetAttribute("TrainingWaiting");
        local Attribute9 = LocalPlayer:GetAttribute("OrdersWaiting");
        local v92 = LevelRewardTable.Waiting(LocalPlayer) + (typeof(Attribute) ~= "number" and 0 or math.max(0, Attribute)) + (typeof(Attribute2) ~= "number" and 0 or math.max(0, Attribute2)) + (typeof(Attribute3) ~= "number" and 0 or math.max(0, Attribute3)) + (typeof(Attribute4) ~= "number" and 0 or math.max(0, Attribute4)) + (typeof(Attribute5) ~= "number" and 0 or math.max(0, Attribute5)) + (typeof(Attribute6) ~= "number" and 0 or math.max(0, Attribute6)) + (typeof(Attribute7) ~= "number" and 0 or math.max(0, Attribute7)) + (typeof(Attribute8) ~= "number" and 0 or math.max(0, Attribute8));
        local v93;

        if typeof(Attribute9) == "number" then
            local math_floor_ret = math.floor(Attribute9);
            v93 = math.max(0, math_floor_ret);
        else
            v93 = Attribute9 == true and 1 or 0;
        end;

        local v94 = v92 + v93;
        local v95;

        if u38 then
            local v96 = WelcomeGift.Waiting(LocalPlayer:GetAttribute(WelcomeGift.ATTRIBUTE));
            local Claimable = TowerConfig.Claimable;
            local Parse = TowerConfig.Parse;
            local Attribute10 = LocalPlayer:GetAttribute(TowerConfig.ATTRIBUTE);
            local Cycle = TowerConfig.Cycle;
            local ServerTimeNow = workspace:GetServerTimeNow();
            local v97 = v96 + Claimable(Parse(Attribute10, Cycle((math.floor(ServerTimeNow)))));
            local Claimable2 = RiftConfig.Claimable;
            local Parse2 = RiftConfig.Parse;
            local Attribute11 = LocalPlayer:GetAttribute(RiftConfig.ATTRIBUTE);
            local Week = RiftConfig.Week;
            local ServerTimeNow2 = workspace:GetServerTimeNow();
            local v98 = v97 + Claimable2(Parse2(Attribute11, Week((math.floor(ServerTimeNow2))))) + (LocalPlayer:GetAttribute("CalendarWaiting") == 1 and 1 or 0);
            local Attribute12 = LocalPlayer:GetAttribute("RookieWaiting");
            local v99;

            if typeof(Attribute12) == "number" then
                local math_floor_ret = math.floor(Attribute12);
                v99 = math.max(0, math_floor_ret);
            else
                v99 = Attribute12 == true and 1 or 0;
            end;

            local Attribute13 = LocalPlayer:GetAttribute("FishingCupWaiting");
            local v100;

            if typeof(Attribute13) == "number" then
                local math_floor_ret = math.floor(Attribute13);
                v100 = math.max(0, math_floor_ret);
            else
                v100 = Attribute13 == true and 1 or 0;
            end;

            local v101;

            if PlayerPolicy.IsPaidRandomRestricted(LocalPlayer) then
                v101 = 0;
            else
                local Attribute14 = LocalPlayer:GetAttribute(SpecialPassConfig.WAITING_ATTR);

                if typeof(Attribute14) == "number" then
                    local math_floor_ret = math.floor(Attribute14);
                    v101 = math.max(0, math_floor_ret);
                else
                    v101 = Attribute14 == true and 1 or 0;
                end;
            end;

            v95 = v98 + v99 + v100 + v101;
        else
            v95 = 0;
        end;

        if u68 then
            v94 = v94 + v95;
        end;

        u62.Position = UDim2.new(1, -6, 0, 4);
        local v102;

        if v95 > 0 then
            v102 = not u68;
        else
            v102 = false;
        end;

        u62.Visible = v102;
        Count.Text = v95 > 9 and "9+" or tostring(v95);

        if u66 < v95 and (Frame.Visible and not u68) then
            GameConsole.Pop(u62, 1.5);
        end;

        u66 = v95;
        local v103;

        if u68 then
            v103 = u64;
        else
            v103 = u36.button;
        end;

        ImageLabel.Parent = v103;
        local v104;

        if u68 then
            v104 = UDim2.new(1, -4, 0, 2);
        else
            v104 = UDim2.new(1, -6, 0, 4);
        end;

        ImageLabel.Position = v104;
        ImageLabel.Visible = v94 > 0;
        TextLabel.Text = v94 > 9 and "9+" or tostring(v94);

        if u61 < v94 and (Frame.Visible or u64.Visible) then
            GameConsole.Pop(ImageLabel, 1.5);
        end;

        u61 = v94;
    end;

    local u105 = 0;

    local function slideIn(p106: number) -- Line: 523
        -- upvalues: u105 (ref), u50 (copy), u72 (ref), Vector2_zero (ref), TweenService (ref), TweenInfo_new_ret (ref)
        u105 = u105 + 1;
        local u107 = u105;

        for i, v in ipairs(u50) do
            local Position = v.button.Position;
            v.button.Position = Position - UDim2.fromOffset(u72 + Vector2_zero.X + 20, 0);
            task.delay(p106 + (i - 1) * 0.07, function() -- Line: 529
                -- upvalues: u107 (copy), u105 (ref), TweenService (ref), v (copy), TweenInfo_new_ret (ref), Position (copy)
                if u107 == u105 then
                    TweenService:Create(v.button, TweenInfo_new_ret, {
                        Position = Position
                    }):Play();
                end;
            end);
        end;
    end;

    local function pointChevron(p108: boolean) -- Line: 535
        -- upvalues: u68 (ref), GuiService (ref), TweenService (ref), Frame2 (copy), TweenInfo_new_ret3 (ref)
        local v109 = u68 and 180 or 0;

        if p108 and not GuiService.ReducedMotionEnabled then
            TweenService:Create(Frame2, TweenInfo_new_ret3, {
                Rotation = v109
            }):Play();

            return;
        end;

        Frame2.Rotation = v109;
    end;

    local function readFyreflyTelemetry() -- Line: 544
        -- upvalues: LocalPlayer (copy), RESONANCE_ATTR (ref), FyreflyCoreConfig (ref), BATTERY_ATTR (ref), meteoricHud (ref), u34 (copy)
        local v110 = 0;
        local Attribute = LocalPlayer:GetAttribute(RESONANCE_ATTR);
        local v111 = FyreflyCoreConfig.TierFor(Attribute);
        local v112 = FyreflyCoreConfig.ClampBattery(LocalPlayer:GetAttribute(BATTERY_ATTR), v111.maxBattery);

        if meteoricHud and typeof(meteoricHud.GetState) == "function" then
            local State = meteoricHud.GetState();

            if typeof(State) == "table" then
                if typeof(State.cooldownRemaining) == "number" then
                    v110 = math.max(0, State.cooldownRemaining);
                elseif typeof(State.remaining) == "number" then
                    v110 = math.max(0, State.remaining);
                end;

                local v113 = State.pending == true;

                if typeof(State.battery) == "number" then
                    v112 = FyreflyCoreConfig.ClampBattery(State.battery, v111.maxBattery);
                end;

                return v110, v113, v112, Attribute;
            end;
        end;

        local Attribute2 = u34:GetAttribute("MeteoricCooldownUntil");

        if typeof(Attribute2) == "number" then
            local v114 = Attribute2 - workspace:GetServerTimeNow();
            v110 = math.max(0, v114);
        end;

        return v110, u34:GetAttribute("MeteoricPending") == true, v112, Attribute;
    end;

    local u115 = nil;

    local function startFyreflyCooldownTicker() -- Line: 575
        -- upvalues: u56 (ref), u44 (copy), u54 (ref), readFyreflyTelemetry (copy), u115 (ref)
        if u56 or not u44 then
            return;
        end;

        u56 = true;
        task.spawn(function() -- Line: 578
            -- upvalues: u54 (ref), readFyreflyTelemetry (ref), u115 (ref), u56 (ref)
            while not u54 do
                local v116 = readFyreflyTelemetry();
                u115();

                if v116 <= 0.05 then
                    break;
                end;

                task.wait(0.1);
            end;

            u56 = false;

            if not u54 then
                u115();
            end;
        end);
    end;

    u115 = function() -- Line: 594
        -- upvalues: u54 (ref), u44 (copy), readFyreflyTelemetry (copy), FyreflyCoreConfig (ref), u46 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref), u47 (ref), u48 (ref), u56 (ref), u115 (ref), u49 (copy), Color3_fromRGB_ret3 (ref), Color3_new_ret (ref)
        if u54 or not u44 then
            return;
        end;

        local v117, v118, v119, v120 = readFyreflyTelemetry();
        local v121 = v117 > 0.05;
        local v122 = FyreflyCoreConfig.TierFor(v120);

        if u46 then
            if v122.unlimited then
                u46.Visible = true;
                u46.Size = UDim2.fromScale(1, 1);
                local v123;

                if v122.sovereign then
                    v123 = Color3_fromRGB_ret7;
                else
                    v123 = Color3_fromRGB_ret6;
                end;

                u46.BackgroundColor3 = v123;
            else
                local v124 = FyreflyCoreConfig.BatteryRatio(v119, v120);

                if v124 > 0 then
                    u46.Visible = true;
                    u46.Size = UDim2.fromScale(math.max(0.06, v124), 1);
                    local v125;

                    if v124 <= 0.25 then
                        v125 = Color3_fromRGB_ret7;
                    else
                        v125 = Color3_fromRGB_ret6;
                    end;

                    u46.BackgroundColor3 = v125;
                else
                    u46.Visible = false;
                    u46.Size = UDim2.fromScale(0, 1);
                end;
            end;
        end;

        if u47 and u48 then
            if v121 then
                u47.Visible = true;
                u47.BackgroundTransparency = 0.45;
                u48.Visible = true;
                u48.Text = string.format("%ds", (math.ceil(v117)));

                if not u56 and u44 then
                    u56 = true;
                    task.spawn(function() -- Line: 578
                        -- upvalues: u54 (ref), readFyreflyTelemetry (ref), u115 (ref), u56 (ref)
                        while not u54 do
                            local v126 = readFyreflyTelemetry();
                            u115();

                            if v126 <= 0.05 then
                                break;
                            end;

                            task.wait(0.1);
                        end;

                        u56 = false;

                        if not u54 then
                            u115();
                        end;
                    end);
                end;
            elseif v118 then
                u47.Visible = true;
                u47.BackgroundTransparency = 0.55;
                u48.Visible = true;
                u48.Text = "...";
            else
                u47.Visible = false;
                u48.Visible = false;
                u48.Text = "";
            end;
        end;

        local v127;

        if u49 == nil then
            v127 = false;
        else
            v127 = u49:GetAttribute("FyreflyQuickMenuOpen") == true;
        end;

        local v128;

        if v127 then
            v128 = Color3_fromRGB_ret3;
        else
            v128 = Color3_new_ret;
        end;

        u44.button.ImageColor3 = v128;
    end;

    local function sync(p129: boolean?) -- Line: 639
        -- upvalues: rebuildButtons (copy), layout (copy), u34 (copy), u67 (ref), u68 (ref), Frame (copy), u64 (copy), handleSpot (copy), Frame2 (copy), publish (copy), paintBadge (copy), u115 (ref), GuiService (ref), slideIn (copy)
        rebuildButtons();
        local v130 = layout();
        local v131 = u34:GetAttribute("TutorialOverrideHud") == true;
        local v132 = u67;

        if v132 then
            if v130 then
                if u34:GetAttribute("StoreOpen") == true then
                    v130 = false;
                else
                    v130 = v131 or u34:GetAttribute("HudHidden") ~= true;
                end;
            end;
        else
            v130 = v132;
        end;

        local v133 = u68 and not v131;
        local v134 = v130 and not v133 and not Frame.Visible;
        local v135;

        if v130 then
            v135 = not v133;
        else
            v135 = v130;
        end;

        Frame.Visible = v135;
        u64.Visible = v130;
        u64.Position = handleSpot();
        Frame2.Rotation = u68 and 180 or 0;
        publish();
        paintBadge();
        u115();

        if v134 and (p129 and not (GuiService.ReducedMotionEnabled or v131)) then
            slideIn(0.12);
        end;
    end;

    local function setTucked(p136: boolean, p137: boolean) -- Line: 657
        -- upvalues: u68 (ref), handleSpot (copy), GuiService (ref), u64 (copy), sync (copy), pointChevron (copy), TweenService (ref), TweenInfo_new_ret3 (ref), paintBadge (copy), u105 (ref), u50 (copy), TweenInfo_new_ret2 (ref), u72 (ref), Vector2_zero (ref), Frame (copy), layout (copy), publish (copy), slideIn (copy)
        if u68 == p136 then
            return;
        end;

        u68 = p136;
        local v138 = handleSpot();

        if not (p137 and (not GuiService.ReducedMotionEnabled and u64.Visible)) then
            sync();

            return;
        end;

        pointChevron(true);
        TweenService:Create(u64, TweenInfo_new_ret3, {
            Position = v138
        }):Play();
        paintBadge();

        if p136 then
            u105 = u105 + 1;
            local u139 = u105;

            for i = #u50, 1, -1 do
                local v140 = u50[i];
                local u141 = TweenService:Create(v140.button, TweenInfo_new_ret2, {
                    Position = v140.button.Position - UDim2.fromOffset(u72 + Vector2_zero.X + 20, 0)
                });
                task.delay((#u50 - i) * 0.05, function() -- Line: 676
                    -- upvalues: u139 (copy), u105 (ref), u141 (copy)
                    if u139 == u105 then
                        u141:Play();
                    end;
                end);
                local _ = i;
            end;

            task.delay((#u50 - 1) * 0.05 + 0.2, function() -- Line: 680
                -- upvalues: u139 (copy), u105 (ref), u68 (ref), Frame (ref), layout (ref), publish (ref)
                if u139 ~= u105 or not u68 then
                    return;
                end;

                Frame.Visible = false;
                layout();
                publish();
            end);

            return;
        end;

        Frame.Visible = true;
        layout();
        publish();
        slideIn(0.05);
    end;

    u64.Activated:Connect(function() -- Line: 694
        -- upvalues: GameAudio (ref), setTucked (copy), u68 (ref), ClientSettings (ref)
        GameAudio.Play("UiSwoosh");
        setTucked(not u68, true);
        ClientSettings.Set("sc", u68);
    end);
    u36.button.Activated:Connect(function() -- Line: 700
        -- upvalues: GameAudio (ref), u35 (copy)
        GameAudio.Play("Click");
        u35.lantern();
    end);

    if u38 and u35.events then
        u38.button.Activated:Connect(function() -- Line: 705
            -- upvalues: GameAudio (ref), u35 (copy)
            GameAudio.Play("Click");
            u35.events();
        end);
    end;

    if v39 and u35.pets then
        v39.button.Activated:Connect(function() -- Line: 711
            -- upvalues: GameAudio (ref), u35 (copy)
            GameAudio.Play("Click");
            u35.pets();
        end);
    end;

    if u44 and u43 then
        u44.button.Activated:Connect(function() -- Line: 717
            -- upvalues: GameAudio (ref), u43 (copy), u44 (copy)
            GameAudio.Play("Click");
            u43(u44.button);
        end);
    end;

    local u142 = {};

    local function refreshCompanion() -- Line: 724
        -- upvalues: u54 (ref), rebuildButtons (copy), sync (copy), u115 (ref)
        if u54 then
            return;
        end;

        if rebuildButtons() then
            sync(false);

            return;
        end;

        u115();
    end;

    local function watchCharacter(p143: userdata?) -- Line: 733
        -- upvalues: u142 (copy), refreshCompanion (copy), u54 (ref), rebuildButtons (copy), sync (copy), u115 (ref)
        for _, v in ipairs(u142) do
            v:Disconnect();
        end;

        table.clear(u142);

        if p143 then
            local AttributeChangedSignal = p143:GetAttributeChangedSignal("HandId");
            table.insert(u142, AttributeChangedSignal:Connect(refreshCompanion));
            local AttributeChangedSignal2 = p143:GetAttributeChangedSignal("FireflyForm");
            table.insert(u142, AttributeChangedSignal2:Connect(refreshCompanion));
        end;

        if u54 then
            return;
        end;

        if rebuildButtons() then
            sync(false);

            return;
        end;

        u115();
    end;

    local function bindMeteoric(p144) -- Line: 743
        -- upvalues: u55 (ref), meteoricHud (ref), u115 (ref)
        if u55 then
            u55:Disconnect();
            u55 = nil;
        end;

        meteoricHud = p144;

        if p144 and typeof(p144.OnStateChanged) == "function" then
            u55 = p144.OnStateChanged(function() -- Line: 750
                -- upvalues: u115 (ref)
                u115();
            end);
        end;

        u115();
    end;

    if meteoricHud then
        bindMeteoric(meteoricHud);
    end;

    local u147 = {
        u34:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 761
            -- upvalues: sync (copy)
            sync();
        end),
        u34:GetAttributeChangedSignal("StoreOpen"):Connect(function() -- Line: 762
            -- upvalues: sync (copy)
            sync();
        end),
        u34:GetAttributeChangedSignal("HudHidden"):Connect(function() -- Line: 763
            -- upvalues: sync (copy)
            sync(true);
        end),
        u34:GetAttributeChangedSignal("TutorialOverrideHud"):Connect(function() -- Line: 764
            -- upvalues: sync (copy)
            sync();
        end),
        u34:GetAttributeChangedSignal("HudProfileLeft"):Connect(function() -- Line: 765
            -- upvalues: sync (copy)
            sync(true);
        end),
        u34:GetAttributeChangedSignal("HudProfileBottom"):Connect(function() -- Line: 766
            -- upvalues: sync (copy)
            sync(true);
        end),
        u34:GetAttributeChangedSignal("MeteoricCooldownUntil"):Connect(u115),
        u34:GetAttributeChangedSignal("MeteoricPending"):Connect(u115),
        LocalPlayer.CharacterAdded:Connect(watchCharacter),
        LocalPlayer:GetAttributeChangedSignal(PetCompanion.OUT):Connect(refreshCompanion),
        LocalPlayer:GetAttributeChangedSignal("WinterEnabled"):Connect(refreshCompanion),
        LocalPlayer:GetAttributeChangedSignal("WinterHat"):Connect(refreshCompanion),
        LocalPlayer:GetAttributeChangedSignal("PetLeash"):Connect(refreshCompanion),
        LocalPlayer:GetAttributeChangedSignal(BATTERY_ATTR):Connect(u115),
        LocalPlayer:GetAttributeChangedSignal(RESONANCE_ATTR):Connect(u115),
        LocalPlayer:GetAttributeChangedSignal("Level"):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(LevelRewardTable.ATTRIBUTE):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(LevelRewardTable.LOADED_ATTRIBUTE):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(SurgeonLevels.WAITING_ATTRIBUTE):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(FisherLevels.WAITING_ATTRIBUTE):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(CarnivalTrack.WAITING_ATTRIBUTE):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal("ChefRewardsWaiting"):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal("GhostRewardsWaiting"):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal("GoalsWaiting"):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal("RoleQuestWaiting"):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal("TrainingWaiting"):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal("OrdersWaiting"):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(WelcomeGift.ATTRIBUTE):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(TowerConfig.ATTRIBUTE):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal("CalendarWaiting"):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal("RookieWaiting"):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal("FishingCupWaiting"):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(SpecialPassConfig.WAITING_ATTR):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(PlayerPolicy.ATTR.LOADED):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(PlayerPolicy.ATTR.PAID_RANDOM):Connect(paintBadge),
        LocalPlayer:GetAttributeChangedSignal(RiftConfig.ATTRIBUTE):Connect(paintBadge),
        ClientSettings.Changed:Connect(function(p145) -- Line: 798
            -- upvalues: ClientSettings (ref), u68 (ref), handleSpot (copy), sync (copy)
            if p145 == nil or p145 == "sc" then
                local v146 = ClientSettings.Get("sc") == true;

                if u68 == v146 then
                    return;
                end;

                u68 = v146;
                handleSpot();
                sync();
            end;
        end)
    };

    if u49 then
        local AttributeChangedSignal = u49:GetAttributeChangedSignal("FyreflyQuickMenuOpen");
        table.insert(u147, AttributeChangedSignal:Connect(u115));
    end;

    watchCharacter(LocalPlayer.Character);
    paintBadge();
    u115();
    u34.Destroying:Once(function() -- Line: 808
        -- upvalues: u54 (ref), u147 (copy), u142 (copy), u55 (ref), u34 (copy)
        u54 = true;

        for _, v in ipairs(u147) do
            v:Disconnect();
        end;

        for _, v in ipairs(u142) do
            v:Disconnect();
        end;

        table.clear(u142);

        if u55 then
            u55:Disconnect();
            u55 = nil;
        end;

        u34:SetAttribute("HudShortcutsRight", nil);
        u34:SetAttribute("HudShortcutsBottom", nil);
        u34:SetAttribute("HudShortcutsRow", nil);
    end);

    return {
        SetVisible = function(p148: boolean) -- Line: 823, Name: SetVisible
            -- upvalues: u67 (ref), sync (copy)
            if u67 == p148 then
                return;
            end;

            u67 = p148;
            sync(p148);
        end,

        BindMeteoric = bindMeteoric
    };
end;

v1.Mount = v1.mount;

return v1;