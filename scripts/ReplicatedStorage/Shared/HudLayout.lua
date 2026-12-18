-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local ClientSettings = require(script_Parent.ClientSettings);
local HudDevice = require(script_Parent.HudDevice);
local HudLayoutRules = require(script_Parent.HudLayoutRules);
local LayoutToolbar = require(script_Parent.LayoutToolbar);
local GameConsole = require(script_Parent.GameConsole);
local WorldNames = require(script_Parent.WorldNames);
local v1 = {};
local u2 = { "Menu", "Chat", "Friends", "Shop", "Banners" };

local function profile(p3: userdata) -- Line: 18
    -- upvalues: HudDevice (copy)
    return HudDevice.Compact(p3) and (p3.AbsoluteSize.X < p3.AbsoluteSize.Y and "hp" or "hl") or "hc";
end;

function v1.mount(u4: userdata, u5: userdata, u6: table, u7: userdata, u8: function) -- Line: 23
    -- upvalues: Players (copy), HudDevice (copy), GameConsole (copy), u2 (copy), HudLayoutRules (copy), ClientSettings (copy), WorldNames (copy), LayoutToolbar (copy), UserInputService (copy)
    local LocalPlayer = Players.LocalPlayer;
    local Parent = u4.Parent;
    local u9 = nil;
    local u10 = nil;
    local u11 = nil;
    local u12 = nil;
    local u13 = {};
    local u14 = {};
    local u15 = HudDevice.Compact(u4) and (u4.AbsoluteSize.X < u4.AbsoluteSize.Y and "hp" or "hl") or "hc";
    local u16 = {};
    local u17 = {};

    local function selectButton(p18: number?) -- Line: 36
        -- upvalues: u11 (ref), u13 (copy), GameConsole (ref), u10 (ref), u14 (copy), u15 (ref), u7 (copy), u2 (ref), HudLayoutRules (ref), u17 (ref)
        u11 = p18;

        for i, v in pairs(u13) do
            local v19;

            if i == p18 then
                v19 = GameConsole.ACCENT;
            else
                v19 = Color3.new(1, 1, 1);
            end;

            v.ImageColor3 = v19;
        end;

        if not u10 then
            return;
        end;

        if not p18 then
            u10.Select(nil, 0);

            return;
        end;

        local v20 = u14[u15][p18];
        local v21 = p18 == 3 and u7.Visible and "Rift" or u2[p18];
        local Select = u10.Select;
        local v22;

        if v20 then
            v22 = v20.size;
        else
            v22 = HudLayoutRules.percent(u17[p18]);
        end;

        Select(v21, v22);
    end;

    local function apply(p23: boolean, p24: number) -- Line: 52
        -- upvalues: u4 (copy), HudDevice (ref), u15 (ref), u12 (ref), selectButton (copy), u10 (ref), u14 (copy), HudLayoutRules (ref), ClientSettings (ref), u9 (ref), u5 (copy), u7 (copy), u6 (copy), u17 (ref), Parent (copy), u16 (ref), u13 (copy)
        local AbsoluteSize = u4.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local v25 = u4;
        local v26 = HudDevice.Compact(v25) and (v25.AbsoluteSize.X < v25.AbsoluteSize.Y and "hp" or "hl") or "hc";

        if u15 ~= v26 then
            u15 = v26;
            u12 = nil;
            selectButton(nil);

            if u10 then
                u10.Show(true);
            end;
        end;

        local v27 = u14[v26] or HudLayoutRules.decode(ClientSettings.Get(v26));

        if u9 then
            u14[v26] = v27;
        end;

        if not (u9 or next(v27)) then
            return;
        end;

        local v28 = AbsoluteSize.X + u5.Position.X.Offset - u5.Size.X.Offset;
        local Offset = u5.Position.Y.Offset;
        local v29;

        if p23 then
            v29 = u7.Visible and 3 or 2;
        else
            v29 = u6[5].Visible and 5 or 4;
        end;

        u17 = {};

        for i = 1, v29 do
            local v30 = u6[i];
            local Offset2 = v30.Size.X.Offset;
            local Offset3 = v30.Size.Y.Offset;
            u17[i] = {
                x = math.round(v28 + (u5.Size.X.Offset - Offset2) / 2),
                y = Offset + v30.Position.Y.Offset,
                w = Offset2,
                h = Offset3
            };
            local _ = i;
        end;

        local v31 = {};
        local TopianTouchControls = Parent:FindFirstChild("TopianTouchControls");

        if TopianTouchControls then
            for _, v in ipairs({ "MoveRect", "JumpRect", "PunchRect" }) do
                local Attribute = TopianTouchControls:GetAttribute(v);

                if typeof(Attribute) == "Rect" then
                    table.insert(v31, {
                        x = Attribute.Min.X,
                        y = Attribute.Min.Y,
                        w = Attribute.Width,
                        h = Attribute.Height
                    });
                end;
            end;
        end;

        u16 = HudLayoutRules.resolve(u17, v27, AbsoluteSize.X, AbsoluteSize.Y, {
            x = 6,
            y = p24 + 6,
            w = AbsoluteSize.X - 12,
            h = AbsoluteSize.Y - p24 - 12
        }, v31);

        for i, v in ipairs(u16) do
            local v32;

            if i == 3 and u7.Visible then
                v32 = u7;
            else
                v32 = u6[i];
            end;

            if v27[i] then
                v32.Size = UDim2.fromOffset(v.w, v.h);
                v32.Position = UDim2.fromOffset(v.x + v.w / 2 - v28, v.y - Offset);
            end;

            local v33 = u13[i];

            if v33 then
                v33.Size = UDim2.fromOffset(v.w, v.h);
                v33.Position = UDim2.fromOffset(v.x, v.y);
            end;
        end;
    end;

    local function close(p34: boolean, p35: boolean?) -- Line: 103
        -- upvalues: u9 (ref), u10 (ref), u11 (ref), u12 (ref), Parent (copy), u13 (copy), u14 (copy), ClientSettings (ref), HudLayoutRules (ref), u5 (copy), u8 (copy)
        local v36 = u9;

        if not v36 then
            return;
        end;

        u9 = nil;
        u10 = nil;
        u11 = nil;
        u12 = nil;
        v36:Destroy();
        Parent:SetAttribute("ArrangingHud", nil);
        table.clear(u13);

        if p34 then
            for i, v in pairs(u14) do
                ClientSettings.Set(i, HudLayoutRules.encode(v));
            end;
        end;

        table.clear(u14);

        if not p35 then
            u5:SetAttribute("Editing", nil);
            u8();
        end;

        if not (Parent:FindFirstChild("DialogRequest") or Parent:GetAttribute("DialogVisible")) then
            Parent:SetAttribute("DialogOpen", nil);
        end;
    end;

    local function change(p37: number, p38: number, p39: number, p40: number) -- Line: 123
        -- upvalues: u4 (copy), u14 (copy), u15 (ref), u8 (copy), selectButton (copy)
        local AbsoluteSize = u4.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        u14[u15][p37] = {
            x = math.clamp(p38 / AbsoluteSize.X, 0, 1),
            y = math.clamp(p39 / AbsoluteSize.Y, 0, 1),
            size = p40
        };
        u8();
        selectButton(p37);
    end;

    local function addPreview(p41: userdata, u42: number, p43: userdata) -- Line: 133
        -- upvalues: u13 (copy), u12 (ref), u16 (ref), u14 (copy), u15 (ref), HudLayoutRules (ref), u17 (ref), selectButton (copy), u10 (ref), change (copy)
        local v44 = p43:Clone();
        u13[u42] = v44;
        v44.AnchorPoint = Vector2.zero;
        v44.Visible = true;
        v44.AutoButtonColor = false;
        v44.ImageTransparency = 0;
        v44.ZIndex = 5;
        v44.Parent = p41;
        local UIDragDetector = Instance.new("UIDragDetector");
        UIDragDetector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset;
        UIDragDetector.Parent = v44;
        local Vector2_zero = Vector2.zero;
        local Vector2_zero2 = Vector2.zero;
        local u45 = 0;
        UIDragDetector.DragStart:Connect(function(p46) -- Line: 147
            -- upvalues: u12 (ref), u16 (ref), u42 (copy), Vector2_zero (ref), Vector2_zero2 (ref), u14 (ref), u15 (ref), u45 (ref), HudLayoutRules (ref), u17 (ref), selectButton (ref)
            if u12 or not u16[u42] then
                return;
            end;

            local v47 = u16[u42];
            u12 = u42;
            Vector2_zero = p46;
            Vector2_zero2 = Vector2.new(v47.x + v47.w / 2, v47.y + v47.h / 2);
            local v48 = u14[u15][u42];
            local v49;

            if v48 then
                v49 = v48.size;
            else
                v49 = HudLayoutRules.percent(u17[u42]);
            end;

            u45 = v49;
            selectButton(u42);
        end);
        UIDragDetector.DragContinue:Connect(function(p50) -- Line: 157
            -- upvalues: u12 (ref), u42 (copy), Vector2_zero (ref), u10 (ref), Vector2_zero2 (ref), change (ref), u45 (ref)
            if u12 ~= u42 or (p50 - Vector2_zero).Magnitude < 4 then
                return;
            end;

            if u10 then
                u10.Show(false);
            end;

            local v51 = Vector2_zero2 + p50 - Vector2_zero;
            change(u42, v51.X, v51.Y, u45);
        end);
        UIDragDetector.DragEnd:Connect(function() -- Line: 163
            -- upvalues: u12 (ref), u42 (copy), u10 (ref)
            if u12 ~= u42 then
                return;
            end;

            u12 = nil;

            if u10 then
                u10.Show(true);
            end;
        end);
    end;

    local function open() -- Line: 170
        -- upvalues: u9 (ref), u4 (copy), Parent (copy), WorldNames (ref), LocalPlayer (copy), u10 (ref), LayoutToolbar (ref), u11 (ref), u12 (ref), u16 (ref), change (copy), u14 (copy), u15 (ref), selectButton (copy), u8 (copy), close (copy), u5 (copy), u6 (copy), u7 (copy), addPreview (copy)
        if u9 or (not u4.Enabled or (Parent:GetAttribute("DialogOpen") or (Parent:GetAttribute("WorldMenuOpen") or (u4:GetAttribute("TutorialOverrideHud") or not WorldNames.Current(LocalPlayer))))) then
            return;
        end;

        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "HudLayoutEditor";
        ScreenGui.ScreenInsets = u4.ScreenInsets;
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.DisplayOrder = 40;
        ScreenGui.Parent = Parent;
        u9 = ScreenGui;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "InputShield";
        TextButton.Text = "";
        TextButton.BackgroundTransparency = 1;
        TextButton.Size = UDim2.fromScale(1, 1);
        TextButton.Selectable = false;
        TextButton.Parent = ScreenGui;
        u10 = LayoutToolbar.mount(ScreenGui, function(p52) -- Line: 188
            -- upvalues: u11 (ref), u12 (ref), u16 (ref), change (ref)
            local v53 = u11;

            if not v53 or u12 then
                return;
            end;

            local v54 = u16[v53];
            change(v53, v54.x + v54.w / 2, v54.y + v54.h / 2, p52);
        end, function() -- Line: 193
            -- upvalues: u14 (ref), u15 (ref), selectButton (ref), u8 (ref)
            u14[u15] = {};
            selectButton(nil);
            u8();
        end, function() -- Line: 197
            -- upvalues: close (ref)
            close(false);
        end, function() -- Line: 197
            -- upvalues: close (ref)
            close(true);
        end);
        Parent:SetAttribute("ArrangingHud", true);
        Parent:SetAttribute("DialogOpen", true);
        u5:SetAttribute("Editing", true);

        for i, v in ipairs(u6) do
            local v55;

            if i == 3 and u7.Visible then
                v55 = u7;
            else
                v55 = v;
            end;

            if v55.Visible then
                addPreview(ScreenGui, i, v55);
            end;
        end;

        u8();
        u10.Show(true);
    end;

    local function cancel() -- Line: 209
        -- upvalues: close (copy)
        close(false);
    end;

    local u59 = {
        Parent:GetAttributeChangedSignal("EditHudLayout"):Connect(function() -- Line: 211
            -- upvalues: Parent (copy), open (copy)
            if Parent:GetAttribute("EditHudLayout") then
                Parent:SetAttribute("EditHudLayout", nil);
                open();
            end;
        end),
        ClientSettings.Changed:Connect(function(p56) -- Line: 217
            -- upvalues: u9 (ref), u4 (copy), HudDevice (ref), u5 (copy), u8 (copy)
            if not u9 then
                if p56 == nil then
                    task.defer(function() -- Line: 219
                        -- upvalues: u5 (ref), u8 (ref)
                        if u5.Parent then
                            u8();
                        end;
                    end);
                else
                    local v57 = u4;

                    if p56 == (HudDevice.Compact(v57) and (v57.AbsoluteSize.X < v57.AbsoluteSize.Y and "hp" or "hl") or "hc") or (p56 == "tl" or p56 == "tb") then
                        task.defer(function() -- Line: 219
                            -- upvalues: u5 (ref), u8 (ref)
                            if u5.Parent then
                                u8();
                            end;
                        end);
                    end;
                end;
            end;
        end),
        Parent.ChildAdded:Connect(function(p58) -- Line: 222
            -- upvalues: u5 (copy), u8 (copy), close (copy)
            if p58.Name == "TopianTouchControls" then
                task.defer(function() -- Line: 224
                    -- upvalues: u5 (ref), u8 (ref)
                    if u5.Parent then
                        u8();
                    end;
                end);

                return;
            end;

            if p58.Name == "DialogRequest" then
                close(false);
            end;
        end),
        Parent:GetAttributeChangedSignal("WorldMenuOpen"):Connect(cancel),
        u4:GetPropertyChangedSignal("Enabled"):Connect(cancel),
        u4:GetAttributeChangedSignal("DungeonMode"):Connect(cancel),
        u4:GetAttributeChangedSignal("RiftMode"):Connect(cancel),
        u4:GetAttributeChangedSignal("DinerMode"):Connect(cancel),
        u6[5]:GetPropertyChangedSignal("Visible"):Connect(cancel),
        LocalPlayer.CharacterRemoving:Connect(cancel),
        UserInputService.WindowFocusReleased:Connect(function() -- Line: 234
            -- upvalues: u12 (ref), u10 (ref)
            u12 = nil;

            if u10 then
                u10.Show(true);
            end;
        end)
    };
    u5.Destroying:Once(function() -- Line: 239
        -- upvalues: u59 (copy), u9 (ref), u10 (ref), u11 (ref), u12 (ref), Parent (copy), u13 (copy), u14 (copy)
        for _, v in ipairs(u59) do
            v:Disconnect();
        end;

        local v60 = u9;

        if not v60 then
            return;
        end;

        u9 = nil;
        u10 = nil;
        u11 = nil;
        u12 = nil;
        v60:Destroy();
        Parent:SetAttribute("ArrangingHud", nil);
        table.clear(u13);
        table.clear(u14);

        if not (Parent:FindFirstChild("DialogRequest") or Parent:GetAttribute("DialogVisible")) then
            Parent:SetAttribute("DialogOpen", nil);
        end;
    end);

    return {
        Apply = apply
    };
end;

return v1;