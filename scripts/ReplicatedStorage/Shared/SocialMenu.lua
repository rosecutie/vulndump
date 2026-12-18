-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GuildConfig = require(script_Parent.GuildConfig);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(30, 106, 138);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret2 = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret3 = Color3.fromRGB(19, 38, 12);
local Vector2_new_ret = Vector2.new(18, 18);
local Vector2_new_ret2 = Vector2.new(109, 109);

local function text(p2: userdata, p3: string, p4: string, p5, p6: number) -- Line: 47
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p3;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.Text = p4;
    TextLabel.TextColor3 = p5;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = p6;
    TextLabel.Parent = p2;
    InventoryChrome.Shadow(TextLabel);

    return TextLabel;
end;

local function badge(p7: userdata, p8: number) -- Line: 63
    -- upvalues: AssetImages (copy), GameConsole (copy), InventoryChrome (copy), Color3_fromRGB_ret3 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Invites";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = GameConsole.ACCENT;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Visible = false;
    ImageLabel.ZIndex = p8;
    ImageLabel.Parent = p7;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Count";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.Position = UDim2.fromOffset(-1, -2);
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.ZIndex = p8 + 1;
    TextLabel.Parent = ImageLabel;

    return ImageLabel, TextLabel;
end;

local function tile(p9: userdata, p10: string, p11: string, p12: string, p13: number) -- Line: 89
    -- upvalues: GameConsole (copy), Secondary (copy), AssetImages (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), Color3_new_ret (copy), InventoryChrome (copy), Color3_fromRGB_ret2 (copy)
    local v14 = GameConsole.Box("ImageButton", p9, p10, Secondary, 0.12);
    v14.Selectable = true;
    v14.ZIndex = p13;
    local ChatFill = v14:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = p13;
    end;

    GameConsole.Pressable(v14);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Art";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(p11);
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = p13 + 2;
    ImageLabel.Parent = v14;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.Text = p12;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = p13 + 2;
    TextLabel.Parent = v14;
    InventoryChrome.Shadow(TextLabel);
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Note";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = InventoryChrome.FONT;
    TextLabel2.Text = "";
    TextLabel2.TextColor3 = Color3_fromRGB_ret2;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = p13 + 2;
    TextLabel2.Parent = v14;
    InventoryChrome.Shadow(TextLabel2);
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;

    return {
        button = v14,
        art = ImageLabel,
        title = TextLabel,
        note = TextLabel2
    };
end;

local function fitTile(p15: table, p16: number, p17: number, p18: number) -- Line: 112
    p15.button.Size = UDim2.fromOffset(p16, p17);
    local v19 = p17 - 18;
    p15.art.Position = UDim2.fromOffset(10, 8);
    p15.art.Size = UDim2.fromOffset(v19, v19);
    local v20 = v19 + 10 + 8;
    local v21 = p16 - v20 - 14;
    local math_floor_ret = math.floor((p17 - 18) / 2);
    p15.title.TextSize = p18;
    p15.title.Position = UDim2.fromOffset(v20, 7);
    p15.title.Size = UDim2.fromOffset(v21, math_floor_ret);
    p15.note.TextSize = math.max(11, p18 - 4);
    p15.note.Position = UDim2.fromOffset(v20, math_floor_ret + 7 + 2);
    p15.note.Size = UDim2.fromOffset(v21, math_floor_ret);
end;

function v1.mount(u22: userdata, u23: userdata, u24: userdata, u25: table) -- Line: 129
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret (copy), tile (copy), badge (copy), GuildConfig (copy), DialogMotion (copy), fitTile (copy), GameAudio (copy), GuiService (copy), UserInputService (copy)
    local u26 = GameConsole.Box("ImageLabel", u22, "SocialMenu", Color3_fromRGB_ret, 0.04);
    u26.Active = true;
    u26.Visible = false;
    u26.AnchorPoint = Vector2.new(1, 0);
    u26.ZIndex = 20;
    local ChatFill = u26:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 20;
    end;

    local u27 = tile(u26, "Friends", "friend_button.png", "Friends", 21);
    u27.note.Text = "Who\'s online, requests";
    local u28 = tile(u26, "Guild", "guild_button.png", "Guild", 21);
    local u29, u30 = badge(u28.button, 24);
    local u31, u32 = badge(u23, 9);
    local u33 = false;
    local u34 = 0;

    local function invites() -- Line: 147
        -- upvalues: u24 (copy)
        local Attribute = u24:GetAttribute("GuildInvites");

        return (typeof(Attribute) ~= "number" or Attribute <= 0) and 0 or math.floor(Attribute);
    end;

    local function paintState() -- Line: 153
        -- upvalues: u24 (copy), u28 (copy), GuildConfig (ref), u29 (copy), u30 (copy), u31 (copy), u32 (copy), u34 (ref), u23 (copy), GameConsole (ref), u33 (ref)
        local Attribute = u24:GetAttribute("GuildName");
        local Attribute2 = u24:GetAttribute("GuildRank");
        local Attribute3 = u24:GetAttribute("GuildInvites");
        local v35 = (typeof(Attribute3) ~= "number" or Attribute3 <= 0) and 0 or math.floor(Attribute3);

        if typeof(Attribute) == "string" and Attribute ~= "" then
            local note = u28.note;

            if typeof(Attribute2) == "number" then
                Attribute = Attribute .. ", " .. GuildConfig.RankName(Attribute2);
            end;

            note.Text = Attribute;
        elseif v35 > 0 then
            u28.note.Text = v35 == 1 and "1 invitation waiting" or v35 .. " invitations waiting";
        else
            u28.note.Text = "Found or join a guild";
        end;

        local v36 = v35 > 9 and "9+" or tostring(v35);
        u29.Visible = v35 > 0;
        u30.Text = v36;
        u31.Visible = v35 > 0;
        u32.Text = v36;

        if u34 < v35 then
            if u31.Visible and u23.Visible then
                GameConsole.Pop(u31, 1.5);
            end;

            if u33 then
                GameConsole.Pop(u29, 1.5);
            end;
        end;

        u34 = v35;
    end;

    local function place() -- Line: 176
        -- upvalues: DialogMotion (ref), u26 (copy), u22 (copy), u23 (copy), u27 (copy), u28 (copy), fitTile (ref), u29 (copy), u30 (copy), u31 (copy), u32 (copy)
        if DialogMotion.IsAnimating(u26) then
            return;
        end;

        local AbsoluteSize = u22.AbsoluteSize;
        local AbsolutePosition = u22.AbsolutePosition;
        local math_round_ret = math.round(AbsoluteSize.Y * 0.1);
        local math_clamp_ret = math.clamp(math_round_ret, 46, 66);
        local math_round_ret2 = math.round(math_clamp_ret * 4.6);
        local math_clamp_ret2 = math.clamp(math_round_ret2, 210, 300);
        local math_max_ret = math.max(160, u23.AbsolutePosition.X - AbsolutePosition.X - 14);
        local math_min_ret = math.min(math_clamp_ret2, math_max_ret);
        local v37 = math_clamp_ret * 2 + 14 + 6 + 6 + 10;
        local math_round_ret3 = math.round(math_clamp_ret * 0.32);
        local math_clamp_ret3 = math.clamp(math_round_ret3, 13, 18);

        for i, v in ipairs({ u27, u28 }) do
            fitTile(v, math_min_ret - 7 - 10 - 12, math_clamp_ret, math_clamp_ret3);
            v.button.Position = UDim2.fromOffset(13, 14 + (i - 1) * (math_clamp_ret + 6));
        end;

        local math_round_ret4 = math.round(math_clamp_ret * 0.44);
        local math_max_ret2 = math.max(22, math_round_ret4);
        u29.Size = UDim2.fromOffset(math_max_ret2, math_max_ret2);
        u29.Position = UDim2.new(1, -6, 0, 4);
        local math_round_ret5 = math.round(math_max_ret2 * 0.55);
        u30.TextSize = math.max(12, math_round_ret5);
        local math_round_ret6 = math.round(u23.AbsoluteSize.X * 0.4);
        local math_max_ret3 = math.max(20, math_round_ret6);
        u31.Size = UDim2.fromOffset(math_max_ret3, math_max_ret3);
        u31.Position = UDim2.new(0.86, 0, 0.12, 0);
        local math_round_ret7 = math.round(math_max_ret3 * 0.55);
        u32.TextSize = math.max(11, math_round_ret7);
        local v38 = u23.AbsolutePosition.X - AbsolutePosition.X - 8;
        local v39 = u23.AbsolutePosition.Y - AbsolutePosition.Y;
        local math_max_ret4 = math.max(4, AbsoluteSize.Y - v37 - 4);
        local math_clamp_ret4 = math.clamp(v39, 4, math_max_ret4);
        u26.Position = UDim2.fromOffset(math.round(v38), (math.round(math_clamp_ret4)));
        u26.Size = UDim2.fromOffset(math_min_ret, v37);
    end;

    local function close(p40: boolean?, p41: boolean?) -- Line: 204
        -- upvalues: u33 (ref), GameAudio (ref), GuiService (ref), u26 (copy), u23 (copy), DialogMotion (ref)
        if not u33 then
            return;
        end;

        u33 = false;

        if not (p40 or p41) then
            GameAudio.Play("DialogClose");
        end;

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u26) then
            GuiService.SelectedObject = u23;
        end;

        u26.Interactable = false;

        if not p40 then
            DialogMotion.Close(u26);

            return;
        end;

        DialogMotion.Stop(u26);
        u26.Visible = false;
    end;

    local function openMenu() -- Line: 220
        -- upvalues: u33 (ref), GameAudio (ref), paintState (copy), place (copy), u26 (copy), DialogMotion (ref), UserInputService (ref), GuiService (ref), u27 (copy)
        u33 = true;
        GameAudio.Play("DialogOpen");
        paintState();
        place();
        u26.Interactable = true;
        DialogMotion.Open(u26, {
            onDone = place
        });

        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            GuiService.SelectedObject = u27.button;
        end;
    end;

    local function toggle() -- Line: 232
        -- upvalues: u33 (ref), close (copy), openMenu (copy)
        if u33 then
            close();

            return;
        end;

        openMenu();
    end;

    u27.button.Activated:Connect(function() -- Line: 236
        -- upvalues: u33 (ref), GameAudio (ref), GuiService (ref), u26 (copy), u23 (copy), DialogMotion (ref), u25 (copy)
        if not u33 then
            return;
        end;

        GameAudio.Play("Click");

        if u33 then
            u33 = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u26) then
                GuiService.SelectedObject = u23;
            end;

            u26.Interactable = false;
            DialogMotion.Close(u26);
        end;

        u25.friends();
    end);
    u28.button.Activated:Connect(function() -- Line: 242
        -- upvalues: u33 (ref), GameAudio (ref), GuiService (ref), u26 (copy), u23 (copy), DialogMotion (ref), u25 (copy)
        if not u33 then
            return;
        end;

        GameAudio.Play("Click");

        if u33 then
            u33 = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u26) then
                GuiService.SelectedObject = u23;
            end;

            u26.Interactable = false;
            DialogMotion.Close(u26);
        end;

        u25.guild();
    end);

    local function inside(p42: userdata, p43) -- Line: 249
        local AbsolutePosition = p42.AbsolutePosition;
        local AbsoluteSize = p42.AbsoluteSize;
        local v44;

        if p43.X >= AbsolutePosition.X and (p43.Y >= AbsolutePosition.Y and p43.X <= AbsolutePosition.X + AbsoluteSize.X) then
            v44 = p43.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
        else
            v44 = false;
        end;

        return v44;
    end;

    local u50 = {
        UserInputService.InputBegan:Connect(function(p45) -- Line: 256
            -- upvalues: u33 (ref), u26 (copy), u23 (copy), close (copy)
            if not u33 then
                return;
            end;

            local UserInputType = p45.UserInputType;

            if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
                local Vector2_new_ret3 = Vector2.new(p45.Position.X, p45.Position.Y);
                local v46 = u26;
                local AbsolutePosition = v46.AbsolutePosition;
                local AbsoluteSize = v46.AbsoluteSize;
                local v47;

                if Vector2_new_ret3.X >= AbsolutePosition.X and (Vector2_new_ret3.Y >= AbsolutePosition.Y and Vector2_new_ret3.X <= AbsolutePosition.X + AbsoluteSize.X) then
                    v47 = Vector2_new_ret3.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
                else
                    v47 = false;
                end;

                if not v47 then
                    local v48 = u23;
                    local AbsolutePosition2 = v48.AbsolutePosition;
                    local AbsoluteSize2 = v48.AbsoluteSize;
                    local v49;

                    if Vector2_new_ret3.X >= AbsolutePosition2.X and (Vector2_new_ret3.Y >= AbsolutePosition2.Y and Vector2_new_ret3.X <= AbsolutePosition2.X + AbsoluteSize2.X) then
                        v49 = Vector2_new_ret3.Y <= AbsolutePosition2.Y + AbsoluteSize2.Y;
                    else
                        v49 = false;
                    end;

                    if not v49 then
                        close();
                    end;
                end;
            elseif p45.KeyCode == Enum.KeyCode.Escape or p45.KeyCode == Enum.KeyCode.ButtonB then
                close();
            end;
        end),
        u22:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 267
            -- upvalues: u22 (copy), u33 (ref), GuiService (ref), u26 (copy), u23 (copy), DialogMotion (ref)
            if not u22.Enabled then
                if not u33 then
                    return;
                end;

                u33 = false;

                if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u26) then
                    GuiService.SelectedObject = u23;
                end;

                u26.Interactable = false;
                DialogMotion.Stop(u26);
                u26.Visible = false;
            end;
        end),
        u22:GetAttributeChangedSignal("StoreOpen"):Connect(function() -- Line: 270
            -- upvalues: u33 (ref), GuiService (ref), u26 (copy), u23 (copy), DialogMotion (ref)
            if not u33 then
                return;
            end;

            u33 = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u26) then
                GuiService.SelectedObject = u23;
            end;

            u26.Interactable = false;
            DialogMotion.Stop(u26);
            u26.Visible = false;
        end),
        u22:GetAttributeChangedSignal("HudHidden"):Connect(function() -- Line: 271
            -- upvalues: u33 (ref), GuiService (ref), u26 (copy), u23 (copy), DialogMotion (ref)
            if not u33 then
                return;
            end;

            u33 = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u26) then
                GuiService.SelectedObject = u23;
            end;

            u26.Interactable = false;
            DialogMotion.Stop(u26);
            u26.Visible = false;
        end),
        u22:GetAttributeChangedSignal("RiftMode"):Connect(function() -- Line: 273
            -- upvalues: u33 (ref), GuiService (ref), u26 (copy), u23 (copy), DialogMotion (ref)
            if not u33 then
                return;
            end;

            u33 = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u26) then
                GuiService.SelectedObject = u23;
            end;

            u26.Interactable = false;
            DialogMotion.Stop(u26);
            u26.Visible = false;
        end),
        u22:GetAttributeChangedSignal("DungeonMode"):Connect(function() -- Line: 274
            -- upvalues: u33 (ref), GuiService (ref), u26 (copy), u23 (copy), DialogMotion (ref)
            if not u33 then
                return;
            end;

            u33 = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u26) then
                GuiService.SelectedObject = u23;
            end;

            u26.Interactable = false;
            DialogMotion.Stop(u26);
            u26.Visible = false;
        end),
        u23:GetPropertyChangedSignal("AbsolutePosition"):Connect(function() -- Line: 275
            -- upvalues: u33 (ref), place (copy)
            if u33 then
                place();
            end;
        end),
        u23:GetPropertyChangedSignal("AbsoluteSize"):Connect(place),
        u22:GetPropertyChangedSignal("AbsoluteSize"):Connect(place),
        u24:GetAttributeChangedSignal("GuildInvites"):Connect(paintState),
        u24:GetAttributeChangedSignal("GuildName"):Connect(paintState),
        u24:GetAttributeChangedSignal("GuildRank"):Connect(paintState)
    };
    u26.Destroying:Once(function() -- Line: 284
        -- upvalues: u50 (copy)
        for _, v in ipairs(u50) do
            v:Disconnect();
        end;
    end);
    place();
    paintState();

    return {
        Toggle = toggle,
        Close = close,

        IsOpen = function() -- Line: 293, Name: IsOpen
            -- upvalues: u33 (ref)
            return u33;
        end
    };
end;

return v1;