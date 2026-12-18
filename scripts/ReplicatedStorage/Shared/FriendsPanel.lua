-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local DialogMotion = require(script.Parent.DialogMotion);
local GameConsole = require(script.Parent.GameConsole);
local GameAudio = require(script.Parent.GameAudio);
local FriendsChrome = require(script.Parent.FriendsChrome);
local FriendsView = require(script.Parent.FriendsView);
local FriendPortrait = require(script.Parent.FriendPortrait);
local v1 = {};
local UDim2_fromOffset = UDim2.fromOffset;

local function fresh() -- Line: 16
    return {
        page = "Loading",
        selected = nil,
        inspect = false,
        query = "",
        add = "",
        edit = nil,
        detail = nil,
        error = nil,
        busy = false,
        confirm = nil,
        groups = {
            Friends = {},
            Received = {},
            Sent = {},
            Ignored = {}
        },
        checked = {},
        options = {},
        draft = {}
    };
end;

function v1.mount(u2: userdata, u3: userdata, u4: userdata, u5: function) -- Line: 23
    -- upvalues: FriendsChrome (copy), GameConsole (copy), fresh (copy), UDim2_fromOffset (copy), UserInputService (copy), GuiService (copy), DialogMotion (copy), GameAudio (copy), FriendPortrait (copy), FriendsView (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "FireflyTopia_Friends";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 19;
    ScreenGui.Enabled = false;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.Parent = u2;
    local u6 = FriendsChrome.frame(ScreenGui, "Modal", 0, 0, 0, 0, Color3.fromRGB(4, 12, 28));
    u6.Size = UDim2.fromScale(1, 1);
    u6.BackgroundTransparency = 1;
    u6.Active = true;
    u6.SelectionGroup = true;
    u6.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    u6.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    u6.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    u6.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    local u7 = GameConsole.Box("ImageLabel", u6, "Friends", FriendsChrome.deep, 0);
    u7.AnchorPoint = Vector2.new(0.5, 0.5);
    local u8 = FriendsChrome.frame(u7, "Layout", 7, 8, 0, 0);
    u8.Size = UDim2.new(1, -17, 1, -18);
    u8.ZIndex = 2;
    local u9 = FriendsChrome.frame(ScreenGui, "Feedback", 0, 0, 0, 0, Color3.fromRGB(6, 37, 54));
    u9.ZIndex = 20;
    u9.Visible = false;
    u9.AnchorPoint = Vector2.new(0.5, 1);
    u9.Position = UDim2.fromScale(0.5, 0.92);
    FriendsChrome.outline(u9, FriendsChrome.ice);
    local u10 = FriendsChrome.label(u9, "", 12, 2, 0, 0, 16);
    u10.Size = UDim2.new(1, -24, 1, -4);
    u10.TextWrapped = true;
    local u11 = fresh();
    local u12 = false;
    local u13 = false;
    local u14 = 0;
    local u15 = 0;
    local u16 = 0;
    local u17 = 0;
    local u18 = 0;
    local u19 = 0;
    local u20 = 0;
    local u21 = "";
    local u22 = {};
    local u23 = {};
    local u24 = {};
    local u25 = {};
    local u26 = nil;
    local u27 = nil;
    local u28 = nil;
    local u29 = false;
    local u30 = false;
    local u31 = nil;
    local u32 = {};

    local function current() -- Line: 72
        -- upvalues: u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy)
        local v33 = u12 and (not u13 and u3.Character);

        if v33 then
            if u3.Character:GetAttribute("WorldEpoch") == u14 then
                v33 = not u2:GetAttribute("WorldMenuOpen");
            else
                v33 = false;
            end;
        end;

        return v33;
    end;

    local function notify(p34: string, p35: boolean?, p36: boolean?) -- Line: 76
        -- upvalues: u17 (ref), u9 (copy), UDim2_fromOffset (ref), ScreenGui (copy), u10 (copy), FriendsChrome (ref)
        u17 = u17 + 1;
        local u37 = u17;
        local math_max_ret = math.max(240, ScreenGui.AbsoluteSize.X - 28);
        u9.Size = UDim2_fromOffset(math.min(520, math_max_ret), #p34 > 42 and 78 or 54);
        local v38;

        if p35 then
            v38 = FriendsChrome.gold;
        else
            v38 = FriendsChrome.white;
        end;

        u10.TextColor3 = v38;
        u10.Text = p34;
        u9.Visible = true;

        if not p36 then
            task.delay(p35 and 4 or 2, function() -- Line: 84
                -- upvalues: u37 (copy), u17 (ref), u9 (ref)
                if u37 == u17 then
                    u9.Visible = false;
                end;
            end);
        end;
    end;

    local function close(p39: boolean?, u40: boolean?) -- Line: 89
        -- upvalues: u12 (ref), u13 (ref), u16 (ref), u17 (ref), u9 (copy), u31 (ref), UserInputService (ref), ScreenGui (copy), GuiService (ref), u8 (copy), u25 (copy), u22 (ref), u28 (ref), u11 (ref), fresh (ref), u2 (copy), u26 (ref), DialogMotion (ref), u7 (copy), GameAudio (ref), u6 (copy)
        if not (u12 and (not u13 or p39)) then
            return;
        end;

        u13 = true;
        u16 = u16 + 1;
        u17 = u17 + 1;
        u9.Visible = false;

        if u31 then
            u31:Disconnect();
            u31 = nil;
        end;

        local FocusedTextBox = UserInputService:GetFocusedTextBox();

        if FocusedTextBox and FocusedTextBox:IsDescendantOf(ScreenGui) then
            FocusedTextBox:ReleaseFocus();
        end;

        local function finish() -- Line: 98
            -- upvalues: u12 (ref), u13 (ref), ScreenGui (ref), GuiService (ref), u8 (ref), u25 (ref), u22 (ref), u28 (ref), u11 (ref), fresh (ref), u40 (copy), u2 (ref), u26 (ref)
            if not u12 then
                return;
            end;

            u12 = false;
            u13 = false;
            ScreenGui.Enabled = false;
            local SelectedObject = GuiService.SelectedObject;

            if SelectedObject and SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            u8:ClearAllChildren();
            table.clear(u25);
            table.clear(u22);
            u28 = nil;
            u11 = fresh();

            if not (u40 or u2:FindFirstChild("DialogRequest")) then
                u2:SetAttribute("DialogOpen", nil);
                u2:SetAttribute("DialogVisible", nil);

                if u26 and (u26.Parent and not GuiService.SelectedObject) then
                    GuiService.SelectedObject = u26;
                end;
            end;
        end;

        if p39 then
            DialogMotion.Stop(u7);
            finish();

            return;
        end;

        GameAudio.Play("DialogClose");
        DialogMotion.Close(u7, {
            duration = 0.18,
            shade = u6
        }, finish);
    end;

    local function send(p41: string, p42: any) -- Line: 126
        -- upvalues: u15 (ref), u4 (copy), u14 (ref)
        u15 = u15 + 1;
        u4:FireServer(u14, u15, p41, p42);

        return u15;
    end;

    local u43 = false;

    local function schedulePortraits() -- Line: 134
        -- upvalues: u43 (ref), u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy), u25 (copy), u8 (copy), FriendPortrait (ref), u24 (copy), u19 (ref), u15 (ref), u4 (copy), schedulePortraits (copy)
        if u43 then
            return;
        end;

        u43 = true;
        task.defer(function() -- Line: 137
            -- upvalues: u43 (ref), u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u25 (ref), u8 (ref), FriendPortrait (ref), u24 (ref), u19 (ref), u15 (ref), u4 (ref), schedulePortraits (ref)
            u43 = false;
            local v44 = u12 and (not u13 and u3.Character);

            if v44 then
                if u3.Character:GetAttribute("WorldEpoch") == u14 then
                    v44 = not u2:GetAttribute("WorldMenuOpen");
                else
                    v44 = false;
                end;
            end;

            if not v44 then
                return;
            end;

            local v45 = {};
            local v46 = {};

            for i, v in u25 do
                if i:IsDescendantOf(u8) then
                    local list = v.list;
                    local Y = i.AbsolutePosition.Y;

                    if list and (Y + i.AbsoluteSize.Y <= list.AbsolutePosition.Y or list.AbsolutePosition.Y + list.AbsoluteSize.Y <= Y) then
                        if v.drawn then
                            i:ClearAllChildren();
                            v.drawn = false;
                        end;
                    else
                        local row = v.row;

                        if not v.drawn or v.last ~= row.outfit then
                            v.last = row.outfit;
                            v.drawn = true;
                            FriendPortrait.Draw(i, row.id, row.outfit, v.head);
                        end;

                        if not (row.outfit or (v45[row.id] or (u24[row.id] or #v46 >= 18))) then
                            table.insert(v46, row.id);
                            v45[row.id] = true;
                        end;
                    end;
                else
                    u25[i] = nil;
                end;
            end;

            if #v46 > 0 and u19 == 0 then
                local v47 = u12 and (not u13 and u3.Character);

                if v47 then
                    if u3.Character:GetAttribute("WorldEpoch") == u14 then
                        v47 = not u2:GetAttribute("WorldMenuOpen");
                    else
                        v47 = false;
                    end;
                end;

                if v47 then
                    for _, v in v46 do
                        u24[v] = true;
                    end;

                    u15 = u15 + 1;
                    u4:FireServer(u14, u15, "Outfits", v46);
                    u19 = u15;
                    local u48 = u19;
                    task.delay(15, function() -- Line: 165
                        -- upvalues: u48 (copy), u19 (ref), schedulePortraits (ref)
                        if u48 == u19 then
                            u19 = 0;
                            schedulePortraits();
                        end;
                    end);
                end;
            end;
        end);
    end;

    local function bindPortrait(p49: userdata, p50: any, p51: boolean) -- Line: 171
        -- upvalues: u25 (copy), u43 (ref), u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy), u8 (copy), FriendPortrait (ref), u24 (copy), u19 (ref), u15 (ref), u4 (copy), schedulePortraits (copy)
        u25[p49] = {
            drawn = false,
            row = p50,
            head = p51,
            list = p49:FindFirstAncestorWhichIsA("ScrollingFrame")
        };

        if u43 then
            return;
        end;

        u43 = true;
        task.defer(function() -- Line: 137
            -- upvalues: u43 (ref), u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u25 (ref), u8 (ref), FriendPortrait (ref), u24 (ref), u19 (ref), u15 (ref), u4 (ref), schedulePortraits (ref)
            u43 = false;
            local v52 = u12 and (not u13 and u3.Character);

            if v52 then
                if u3.Character:GetAttribute("WorldEpoch") == u14 then
                    v52 = not u2:GetAttribute("WorldMenuOpen");
                else
                    v52 = false;
                end;
            end;

            if not v52 then
                return;
            end;

            local v53 = {};
            local v54 = {};

            for i, v in u25 do
                if i:IsDescendantOf(u8) then
                    local list = v.list;
                    local Y = i.AbsolutePosition.Y;

                    if list and (Y + i.AbsoluteSize.Y <= list.AbsolutePosition.Y or list.AbsolutePosition.Y + list.AbsoluteSize.Y <= Y) then
                        if v.drawn then
                            i:ClearAllChildren();
                            v.drawn = false;
                        end;
                    else
                        local row = v.row;

                        if not v.drawn or v.last ~= row.outfit then
                            v.last = row.outfit;
                            v.drawn = true;
                            FriendPortrait.Draw(i, row.id, row.outfit, v.head);
                        end;

                        if not (row.outfit or (v53[row.id] or (u24[row.id] or #v54 >= 18))) then
                            table.insert(v54, row.id);
                            v53[row.id] = true;
                        end;
                    end;
                else
                    u25[i] = nil;
                end;
            end;

            if #v54 > 0 and u19 == 0 then
                local v55 = u12 and (not u13 and u3.Character);

                if v55 then
                    if u3.Character:GetAttribute("WorldEpoch") == u14 then
                        v55 = not u2:GetAttribute("WorldMenuOpen");
                    else
                        v55 = false;
                    end;
                end;

                if v55 then
                    for _, v in v54 do
                        u24[v] = true;
                    end;

                    u15 = u15 + 1;
                    u4:FireServer(u14, u15, "Outfits", v54);
                    u19 = u15;
                    local u56 = u19;
                    task.delay(15, function() -- Line: 165
                        -- upvalues: u56 (copy), u19 (ref), schedulePortraits (ref)
                        if u56 == u19 then
                            u19 = 0;
                            schedulePortraits();
                        end;
                    end);
                end;
            end;
        end);
    end;

    local function bindScroll(u57: userdata) -- Line: 175
        -- upvalues: u23 (copy), u43 (ref), u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy), u25 (copy), u8 (copy), FriendPortrait (ref), u24 (copy), u19 (ref), u15 (ref), u4 (copy), schedulePortraits (copy)
        local Name = u57.Name;
        local v58 = u23[Name] or 0;
        local math_max_ret = math.max(0, u57.CanvasSize.Y.Offset - u57.Size.Y.Offset);
        u57.CanvasPosition = Vector2.new(0, (math.clamp(v58, 0, math_max_ret)));
        u57:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 180
            -- upvalues: u57 (copy), u23 (ref), Name (copy), u43 (ref), u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u25 (ref), u8 (ref), FriendPortrait (ref), u24 (ref), u19 (ref), u15 (ref), u4 (ref), schedulePortraits (ref)
            if not u57.Parent then
                return;
            end;

            u23[Name] = u57.CanvasPosition.Y;

            if u43 then
                return;
            end;

            u43 = true;
            task.defer(function() -- Line: 137
                -- upvalues: u43 (ref), u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u25 (ref), u8 (ref), FriendPortrait (ref), u24 (ref), u19 (ref), u15 (ref), u4 (ref), schedulePortraits (ref)
                u43 = false;
                local v59 = u12 and (not u13 and u3.Character);

                if v59 then
                    if u3.Character:GetAttribute("WorldEpoch") == u14 then
                        v59 = not u2:GetAttribute("WorldMenuOpen");
                    else
                        v59 = false;
                    end;
                end;

                if not v59 then
                    return;
                end;

                local v60 = {};
                local v61 = {};

                for i, v in u25 do
                    if i:IsDescendantOf(u8) then
                        local list = v.list;
                        local Y = i.AbsolutePosition.Y;

                        if list and (Y + i.AbsoluteSize.Y <= list.AbsolutePosition.Y or list.AbsolutePosition.Y + list.AbsoluteSize.Y <= Y) then
                            if v.drawn then
                                i:ClearAllChildren();
                                v.drawn = false;
                            end;
                        else
                            local row = v.row;

                            if not v.drawn or v.last ~= row.outfit then
                                v.last = row.outfit;
                                v.drawn = true;
                                FriendPortrait.Draw(i, row.id, row.outfit, v.head);
                            end;

                            if not (row.outfit or (v60[row.id] or (u24[row.id] or #v61 >= 18))) then
                                table.insert(v61, row.id);
                                v60[row.id] = true;
                            end;
                        end;
                    else
                        u25[i] = nil;
                    end;
                end;

                if #v61 > 0 and u19 == 0 then
                    local v62 = u12 and (not u13 and u3.Character);

                    if v62 then
                        if u3.Character:GetAttribute("WorldEpoch") == u14 then
                            v62 = not u2:GetAttribute("WorldMenuOpen");
                        else
                            v62 = false;
                        end;
                    end;

                    if v62 then
                        for _, v in v61 do
                            u24[v] = true;
                        end;

                        u15 = u15 + 1;
                        u4:FireServer(u14, u15, "Outfits", v61);
                        u19 = u15;
                        local u63 = u19;
                        task.delay(15, function() -- Line: 165
                            -- upvalues: u63 (copy), u19 (ref), schedulePortraits (ref)
                            if u63 == u19 then
                                u19 = 0;
                                schedulePortraits();
                            end;
                        end);
                    end;
                end;
            end);
        end);
        u57:GetPropertyChangedSignal("AbsoluteSize"):Connect(schedulePortraits);
    end;

    local u64 = nil;
    local u65 = 0;
    local u76 = {
        act = function(p66, p67) -- Line: 223, Name: act
            -- upvalues: u27 (ref)
            u27(p66, p67);
        end,

        portrait = bindPortrait,
        scroll = bindScroll,

        inspect = function(u68: number?) -- Line: 190, Name: inspect
            -- upvalues: u64 (ref), u65 (ref), u20 (ref), u11 (ref), u22 (ref), u24 (copy), u16 (ref), u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy), UserInputService (ref), u8 (copy), u15 (ref), u4 (copy), u28 (ref)
            if u68 == u64 then
                return;
            end;

            u65 = u65 + 1;
            local u69 = u65;
            u64 = u68;
            u20 = 0;
            u11.detail = nil;

            if not u68 then
                return;
            end;

            local u70 = u22[u68];

            if not u70 then
                return;
            end;

            if not u70.outfit then
                u24[u68] = nil;
            end;

            local u71 = u16;
            task.delay(0.28, function() -- Line: 203
                -- upvalues: u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u69 (copy), u65 (ref), u16 (ref), u71 (copy), UserInputService (ref), u8 (ref), u64 (ref), u68 (copy), u20 (ref), u15 (ref), u4 (ref), u11 (ref), u70 (copy), u28 (ref)
                while true do
                    local v72 = u12 and (not u13 and u3.Character);

                    if v72 then
                        if u3.Character:GetAttribute("WorldEpoch") == u14 then
                            v72 = not u2:GetAttribute("WorldMenuOpen");
                        else
                            v72 = false;
                        end;
                    end;

                    if not (v72 and (u69 == u65 and u16 == u71)) then
                        break;
                    end;

                    local FocusedTextBox = UserInputService:GetFocusedTextBox();

                    if not (FocusedTextBox and (FocusedTextBox.Name == "SearchInput" and FocusedTextBox:IsDescendantOf(u8))) then
                        break;
                    end;

                    task.wait(0.12);
                end;

                if u69 ~= u65 then
                    return;
                end;

                if u16 == u71 then
                    local v73 = u12 and (not u13 and u3.Character);

                    if v73 then
                        if u3.Character:GetAttribute("WorldEpoch") == u14 then
                            v73 = not u2:GetAttribute("WorldMenuOpen");
                        else
                            v73 = false;
                        end;
                    end;

                    if v73 and (u64 == u68 and u20 == 0) then
                        u15 = u15 + 1;
                        u4:FireServer(u14, u15, "Detail", u68);
                        u20 = u15;
                        local u74 = u20;
                        task.delay(12, function() -- Line: 213
                            -- upvalues: u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u20 (ref), u74 (copy), u11 (ref), u68 (ref), u70 (ref), u28 (ref)
                            local v75 = u12 and (not u13 and u3.Character);

                            if v75 then
                                if u3.Character:GetAttribute("WorldEpoch") == u14 then
                                    v75 = not u2:GetAttribute("WorldMenuOpen");
                                else
                                    v75 = false;
                                end;
                            end;

                            if v75 and u20 == u74 then
                                u20 = 0;
                                u11.detail = {
                                    error = "Unable to check location.",
                                    id = u68,
                                    online = u70.online
                                };

                                if u28 then
                                    u28();
                                end;
                            end;
                        end);
                    end;
                end;
            end);
        end
    };

    local function controls() -- Line: 226
        -- upvalues: u8 (copy)
        local v77 = {};

        for _, descendant in (u8:FindFirstChild("Confirm") or u8):GetDescendants() do
            if (descendant:IsA("GuiButton") or descendant:IsA("TextBox")) and (descendant.Selectable and (descendant.Interactable and descendant.Visible)) then
                local Parent = descendant.Parent;
                local v78 = descendant;
                local v79 = true;

                while Parent and Parent ~= u8 do
                    if Parent:IsA("GuiObject") and not Parent.Visible then
                        v79 = false;
                        break;
                    end;

                    Parent = Parent.Parent;
                end;

                if v79 then
                    table.insert(v77, v78);
                end;
            end;
        end;

        return v77;
    end;

    local function focus(p80: string?) -- Line: 242
        -- upvalues: controls (copy), UserInputService (ref), GuiService (ref)
        local v81 = controls();
        local v82 = nil;

        for i, v in v81 do
            v.SelectionOrder = i;

            if v.Name == p80 then
                v82 = v;
            end;
        end;

        if p80 or UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            GuiService.SelectedObject = v82 or v81[1];
        end;
    end;

    local function keyboard() -- Line: 254
        -- upvalues: u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy), DialogMotion (ref), u7 (copy), keyboard (copy), ScreenGui (copy), UserInputService (ref), u8 (copy), u29 (ref)
        local v83 = u12 and (not u13 and u3.Character);

        if v83 then
            if u3.Character:GetAttribute("WorldEpoch") == u14 then
                v83 = not u2:GetAttribute("WorldMenuOpen");
            else
                v83 = false;
            end;
        end;

        if not v83 or DialogMotion.DeferLayout(u7, keyboard) then
            return;
        end;

        local v84, v85 = DialogMotion.Viewport(ScreenGui);
        local math_floor_ret = math.floor(v85 / 2);
        local FocusedTextBox = UserInputService:GetFocusedTextBox();

        if FocusedTextBox and (FocusedTextBox:IsDescendantOf(u8) and UserInputService.OnScreenKeyboardVisible) then
            local v86 = FocusedTextBox.AbsolutePosition.Y - ScreenGui.AbsolutePosition.Y + FocusedTextBox.AbsoluteSize.Y + 10;

            if FocusedTextBox.Name == "PlayerNameInput" and u29 then
                v86 = v86 + 58;
            end;

            local math_ceil_ret = math.ceil(v86 + math_floor_ret - u7.Position.Y.Offset - (v84.Y - UserInputService.OnScreenKeyboardSize.Y));
            math_floor_ret = math_floor_ret - math.max(0, math_ceil_ret);
        end;

        u7.Position = UDim2.new(0.5, 0, 0.5, math_floor_ret);
    end;

    local function layout() -- Line: 268
        -- upvalues: DialogMotion (ref), ScreenGui (copy), u29 (ref), u30 (ref), u7 (copy), UDim2_fromOffset (ref)
        local v87, v88 = DialogMotion.Viewport(ScreenGui);
        u29 = v87.X < 620;
        u30 = not u29 and v87.Y <= 490;
        local v89;

        if u30 then
            v89 = 8;
        elseif u29 then
            v89 = 12;
        else
            local math_floor_ret = math.floor(v87.Y * 0.036);
            v89 = math.clamp(math_floor_ret, 10, 40);
        end;

        local v90 = math.floor(v87.X) - (u29 and 6 or 12) * 2;
        local math_min_ret = math.min(944, v90);
        local v91 = math.floor(v87.Y - v88) - v89 * 2;
        local math_min_ret2 = math.min(u29 and 710 or 628, v91);

        if math_min_ret < 270 then
            math_min_ret = math.max(260, v87.X - 4);
        end;

        if math_min_ret2 < 262 then
            math_min_ret2 = math.min(262, v87.Y - v88 - 2);
        end;

        if not DialogMotion.IsAnimating(u7) then
            u7.Size = UDim2_fromOffset(math_min_ret, math_min_ret2);
            u7.Position = UDim2.new(0.5, 0, 0.5, (math.floor(v88 / 2)));
        end;

        return math_min_ret - 17, math_min_ret2 - 18;
    end;

    local function u101() -- Line: 284
        -- upvalues: u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy), GuiService (ref), u8 (copy), layout (copy), u25 (copy), u11 (ref), u29 (ref), u64 (ref), u65 (ref), u20 (ref), u28 (ref), FriendsView (ref), u30 (ref), u76 (copy), UserInputService (ref), focus (copy), u43 (ref), FriendPortrait (ref), u24 (copy), u19 (ref), u15 (ref), u4 (copy), schedulePortraits (copy)
        local v92 = u12 and (not u13 and u3.Character);

        if v92 then
            if u3.Character:GetAttribute("WorldEpoch") == u14 then
                v92 = not u2:GetAttribute("WorldMenuOpen");
            else
                v92 = false;
            end;
        end;

        if not v92 then
            return;
        end;

        local SelectedObject = GuiService.SelectedObject;
        local v93;

        if SelectedObject and SelectedObject:IsDescendantOf(u8) then
            v93 = SelectedObject.Name;
        else
            v93 = nil;
        end;

        local v94, v95 = layout();
        table.clear(u25);

        if (u11.page ~= "Friends" or (u11.edit or u29 and not u11.inspect)) and u64 ~= nil then
            u65 = u65 + 1;
            u64 = nil;
            u20 = 0;
            u11.detail = nil;
        end;

        u28 = FriendsView.Draw(u8, v94, v95, u29, u30, u11, u76);

        if u11.confirm then
            for _, child in u8:GetChildren() do
                if child:IsA("GuiObject") then
                    child.Interactable = child.Name == "Confirm";
                end;
            end;

            v93 = (v93 or UserInputService.PreferredInput == Enum.PreferredInput.Gamepad) and "Keep" or v93;
        elseif v93 and (u29 and u11.inspect) then
            v93 = "Back";
        elseif v93 == "Back" and u11.selected then
            v93 = "Friend_" .. u11.selected;
        end;

        focus(v93);

        if u43 then
            return;
        end;

        u43 = true;
        task.defer(function() -- Line: 137
            -- upvalues: u43 (ref), u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u25 (ref), u8 (ref), FriendPortrait (ref), u24 (ref), u19 (ref), u15 (ref), u4 (ref), schedulePortraits (ref)
            u43 = false;
            local v96 = u12 and (not u13 and u3.Character);

            if v96 then
                if u3.Character:GetAttribute("WorldEpoch") == u14 then
                    v96 = not u2:GetAttribute("WorldMenuOpen");
                else
                    v96 = false;
                end;
            end;

            if not v96 then
                return;
            end;

            local v97 = {};
            local v98 = {};

            for i, v in u25 do
                if i:IsDescendantOf(u8) then
                    local list = v.list;
                    local Y = i.AbsolutePosition.Y;

                    if list and (Y + i.AbsoluteSize.Y <= list.AbsolutePosition.Y or list.AbsolutePosition.Y + list.AbsoluteSize.Y <= Y) then
                        if v.drawn then
                            i:ClearAllChildren();
                            v.drawn = false;
                        end;
                    else
                        local row = v.row;

                        if not v.drawn or v.last ~= row.outfit then
                            v.last = row.outfit;
                            v.drawn = true;
                            FriendPortrait.Draw(i, row.id, row.outfit, v.head);
                        end;

                        if not (row.outfit or (v97[row.id] or (u24[row.id] or #v98 >= 18))) then
                            table.insert(v98, row.id);
                            v97[row.id] = true;
                        end;
                    end;
                else
                    u25[i] = nil;
                end;
            end;

            if #v98 > 0 and u19 == 0 then
                local v99 = u12 and (not u13 and u3.Character);

                if v99 then
                    if u3.Character:GetAttribute("WorldEpoch") == u14 then
                        v99 = not u2:GetAttribute("WorldMenuOpen");
                    else
                        v99 = false;
                    end;
                end;

                if v99 then
                    for _, v in v98 do
                        u24[v] = true;
                    end;

                    u15 = u15 + 1;
                    u4:FireServer(u14, u15, "Outfits", v98);
                    u19 = u15;
                    local u100 = u19;
                    task.delay(15, function() -- Line: 165
                        -- upvalues: u100 (copy), u19 (ref), schedulePortraits (ref)
                        if u100 == u19 then
                            u19 = 0;
                            schedulePortraits();
                        end;
                    end);
                end;
            end;
        end);
    end;

    local function index(p102) -- Line: 303
        -- upvalues: u22 (ref), u11 (ref)
        local v103 = {
            Friends = {},
            Received = {},
            Sent = {},
            Ignored = {}
        };
        local v104 = u22;
        u22 = {};

        for _, v in ipairs(p102.rows) do
            local v105 = v104[v.id];

            if v105 and not v.outfit then
                v.outfit = v105.outfit;
            end;

            u22[v.id] = v;

            if v.ignored then
                table.insert(v103.Ignored, v);
            elseif v.friend then
                table.insert(v103.Friends, v);
            elseif v.request == "received" then
                table.insert(v103.Received, v);
            elseif v.request == "sent" then
                table.insert(v103.Sent, v);
            end;
        end;

        u11.groups = v103;
        u11.options = p102.options;

        if not (p102.focus and (u22[p102.focus] and not u22[p102.focus].ignored)) then
            if u11.selected and not u22[u11.selected] then
                u11.selected = nil;
                u11.inspect = false;
            end;

            return;
        end;

        u11.selected = p102.focus;
        u11.inspect = true;
    end;

    local function page(p106: string) -- Line: 326
        -- upvalues: u11 (ref), u23 (copy)
        u11.page = p106;
        u11.edit = nil;
        u11.inspect = false;
        u11.query = "";
        u11.confirm = nil;
        u11.add = "";
        u11.draft = table.clone(u11.options);
        table.clear(u11.checked);
        table.clear(u23);
    end;

    local function submit(p107: string, p108: any) -- Line: 337
        -- upvalues: u11 (ref), u21 (ref), u18 (ref), u15 (ref), u4 (copy), u14 (ref), u17 (ref), u9 (copy), UDim2_fromOffset (ref), ScreenGui (copy), u10 (copy), FriendsChrome (ref), u12 (ref), u13 (ref), u3 (copy), u2 (copy), u101 (ref)
        if u11.busy then
            return;
        end;

        u11.busy = true;
        u21 = p107;
        u15 = u15 + 1;
        u4:FireServer(u14, u15, p107, p108);
        u18 = u15;
        local u109 = u18;
        local v110 = typeof(p108) == "table" and #p108 or 0;

        if p107 ~= "List" then
            local v111 = p107 == "Warp" and "Warping..." or "Saving...";
            u17 = u17 + 1;
            local math_max_ret = math.max(240, ScreenGui.AbsoluteSize.X - 28);
            u9.Size = UDim2_fromOffset(math.min(520, math_max_ret), #v111 > 42 and 78 or 54);
            u10.TextColor3 = FriendsChrome.white;
            u10.Text = v111;
            u9.Visible = true;
        end;

        task.delay(math.max(16, v110 * 3.2 + 10), function() -- Line: 345
            -- upvalues: u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u18 (ref), u109 (copy), u11 (ref), u9 (ref), u101 (ref)
            local v112 = u12 and (not u13 and u3.Character);

            if v112 then
                if u3.Character:GetAttribute("WorldEpoch") == u14 then
                    v112 = not u2:GetAttribute("WorldMenuOpen");
                else
                    v112 = false;
                end;
            end;

            if not v112 or u18 ~= u109 then
                return;
            end;

            u18 = 0;
            u11.busy = false;
            u9.Visible = false;
            u11.error = "The server didn\'t answer. Refresh your list.";
            u101();
        end);
    end;

    local function selectedIds() -- Line: 355
        -- upvalues: u11 (ref)
        local v113 = {};

        for i in u11.checked do
            table.insert(v113, i);
        end;

        return v113;
    end;

    u27 = function(p114: string, p115: any) -- Line: 360
        -- upvalues: u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy), close (copy), u23 (copy), u11 (ref), fresh (ref), u64 (ref), u65 (ref), u20 (ref), u21 (ref), u18 (ref), u15 (ref), u4 (copy), u9 (copy), u101 (ref), u29 (ref), submit (copy), notify (copy), u22 (ref), UserInputService (ref), u8 (copy)
        local v116 = u12 and (not u13 and u3.Character);

        if v116 then
            if u3.Character:GetAttribute("WorldEpoch") == u14 then
                v116 = not u2:GetAttribute("WorldMenuOpen");
            else
                v116 = false;
            end;
        end;

        if not v116 then
            return;
        end;

        if p114 == "Close" then
            close();

            return;
        end;

        if p114 == "ResetScroll" then
            u23.FriendsList = 0;

            return;
        end;

        if u11.busy then
            if p114 == "Back" then
                close();
            end;

            return;
        end;

        if p114 == "Retry" then
            u11 = fresh();

            if u64 ~= nil then
                u65 = u65 + 1;
                u64 = nil;
                u20 = 0;
                u11.detail = nil;
            end;

            if not u11.busy then
                u11.busy = true;
                u21 = "List";
                u15 = u15 + 1;
                u4:FireServer(u14, u15, "List", nil);
                u18 = u15;
                local u117 = u18;
                task.delay(16, function() -- Line: 345
                    -- upvalues: u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u18 (ref), u117 (copy), u11 (ref), u9 (ref), u101 (ref)
                    local v118 = u12 and (not u13 and u3.Character);

                    if v118 then
                        if u3.Character:GetAttribute("WorldEpoch") == u14 then
                            v118 = not u2:GetAttribute("WorldMenuOpen");
                        else
                            v118 = false;
                        end;
                    end;

                    if not v118 or u18 ~= u117 then
                        return;
                    end;

                    u18 = 0;
                    u11.busy = false;
                    u9.Visible = false;
                    u11.error = "The server didn\'t answer. Refresh your list.";
                    u101();
                end);
            end;
        else
            if u11.error then
                if p114 == "Back" then
                    close();
                end;

                return;
            end;

            if p114 == "Back" then
                if u11.confirm then
                    u11.confirm = nil;
                elseif u11.edit then
                    u11.edit = nil;
                    table.clear(u11.checked);
                elseif u11.inspect and u29 then
                    u11.inspect = false;
                else
                    if u11.page == "Friends" then
                        close();

                        return;
                    end;

                    u11.page = "Friends";
                    u11.edit = nil;
                    u11.inspect = false;
                    u11.query = "";
                    u11.confirm = nil;
                    u11.add = "";
                    u11.draft = table.clone(u11.options);
                    table.clear(u11.checked);
                    table.clear(u23);
                end;
            elseif p114 == "Confirm" then
                local confirm = u11.confirm;

                if not confirm then
                    return;
                end;

                u11.confirm = nil;
                submit(confirm.op, confirm.ids);
            else
                if u11.confirm then
                    return;
                end;

                if p114 == "Page" then
                    u11.page = p115;
                    u11.edit = nil;
                    u11.inspect = false;
                    u11.query = "";
                    u11.confirm = nil;
                    u11.add = "";
                    u11.draft = table.clone(u11.options);
                    table.clear(u11.checked);
                    table.clear(u23);
                elseif p114 == "Edit" then
                    local v119;

                    if u11.edit then
                        v119 = nil;
                    else
                        v119 = p115;
                    end;

                    u11.edit = v119;
                    table.clear(u11.checked);
                elseif p114 == "Pick" then
                    if u11.edit then
                        if u11.checked[p115] then
                            u11.checked[p115] = nil;
                        else
                            local v120 = {};

                            for i in u11.checked do
                                table.insert(v120, i);
                            end;

                            if #v120 >= 18 then
                                notify("Select up to 18 players at a time.", true);

                                return;
                            end;

                            u11.checked[p115] = true;
                        end;
                    else
                        if u11.selected == p115 and (u11.detail and u64 ~= nil) then
                            u65 = u65 + 1;
                            u64 = nil;
                            u20 = 0;
                            u11.detail = nil;
                        end;

                        u11.selected = p115;
                        u11.inspect = u29;
                    end;
                elseif p114 == "RetryDetail" then
                    if u64 ~= nil then
                        u65 = u65 + 1;
                        u64 = nil;
                        u20 = 0;
                        u11.detail = nil;
                    end;
                else
                    if p114 == "Warp" then
                        local detail = u11.detail;

                        if detail and (detail.id == p115 and (detail.world and not detail.here)) then
                            submit("Warp", {
                                id = p115,
                                world = detail.world
                            });
                        end;

                        return;
                    end;

                    if p114 == "Send" then
                        local v121 = string.match(u11.add, "^%s*(.-)%s*$") or "";

                        if v121 == "" then
                            notify("Enter a player name.", true);

                            return;
                        end;

                        for _, v in u11.groups.Received do
                            if v.name:lower() == v121:lower() then
                                submit("Accept", { v.id });

                                return;
                            end;
                        end;

                        submit("Add", v121);

                        return;
                    end;

                    if p114 == "Toggle" then
                        u11.draft[p115] = not u11.draft[p115];
                    else
                        if p114 == "Save" then
                            submit("Options", u11.draft);

                            return;
                        end;

                        if p114 ~= "Remove" and (p114 ~= "Cancel" and (p114 ~= "Decline" and (p114 ~= "Accept" and p114 ~= "Unignore"))) then
                            return;
                        end;

                        local v122;

                        if p115 then
                            v122 = { p115 };
                        else
                            v122 = {};

                            for i in u11.checked do
                                table.insert(v122, i);
                            end;
                        end;

                        if #v122 == 0 then
                            return;
                        end;

                        if p114 ~= "Remove" and (#v122 <= 1 or p114 ~= "Decline" and p114 ~= "Cancel") then
                            submit(p114, v122);

                            return;
                        end;

                        local v123 = u22[v122[1]];
                        local v124;

                        if p114 == "Remove" then
                            if #v122 > 1 then
                                v124 = string.format("Remove %d friends?", #v122);
                            elseif v123.ignored then
                                v124 = "Remove " .. v123.name .. " as a friend and keep ignoring them?";
                            else
                                v124 = "Remove " .. v123.name .. " from friends?";
                            end;
                        else
                            v124 = string.format("%s %d requests?", p114, #v122);
                        end;

                        u11.confirm = {
                            op = p114,
                            ids = v122,
                            text = v124
                        };
                    end;
                end;
            end;
        end;

        u101();

        if p114 == "Page" and (p115 == "Add" and UserInputService.PreferredInput ~= Enum.PreferredInput.Touch) then
            local PlayerNameInput = u8:FindFirstChild("PlayerNameInput", true);

            if PlayerNameInput and PlayerNameInput:IsA("TextBox") then
                PlayerNameInput:CaptureFocus();
            end;
        end;
    end;

    local function start(p125) -- Line: 443
        -- upvalues: u3 (copy), u12 (ref), u2 (copy), u16 (ref), u14 (ref), u18 (ref), u19 (ref), u20 (ref), u64 (ref), u24 (copy), u23 (copy), u11 (ref), fresh (ref), index (copy), u21 (ref), u15 (ref), u4 (copy), u13 (ref), u9 (copy), u101 (ref), u26 (ref), GuiService (ref), u5 (copy), ScreenGui (copy), u7 (copy), u31 (ref), close (copy), GameAudio (ref), DialogMotion (ref), u6 (copy), schedulePortraits (copy)
        local Character = u3.Character;
        local v126;

        if Character then
            v126 = Character:GetAttribute("WorldEpoch");
        else
            v126 = nil;
        end;

        if u12 or not (Character and (typeof(v126) == "number" and not (u2:GetAttribute("DialogOpen") or u2:GetAttribute("WorldMenuOpen")))) then
            return;
        end;

        u16 = u16 + 1;
        u14 = v126;
        u18 = 0;
        u19 = 0;
        u20 = 0;
        u64 = nil;
        table.clear(u24);
        table.clear(u23);
        u11 = fresh();

        if p125 then
            index(p125);
            u11.page = "Friends";
        elseif not u11.busy then
            u11.busy = true;
            u21 = "List";
            u15 = u15 + 1;
            u4:FireServer(u14, u15, "List", nil);
            u18 = u15;
            local u127 = u18;
            task.delay(16, function() -- Line: 345
                -- upvalues: u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u18 (ref), u127 (copy), u11 (ref), u9 (ref), u101 (ref)
                local v128 = u12 and (not u13 and u3.Character);

                if v128 then
                    if u3.Character:GetAttribute("WorldEpoch") == u14 then
                        v128 = not u2:GetAttribute("WorldMenuOpen");
                    else
                        v128 = false;
                    end;
                end;

                if not v128 or u18 ~= u127 then
                    return;
                end;

                u18 = 0;
                u11.busy = false;
                u9.Visible = false;
                u11.error = "The server didn\'t answer. Refresh your list.";
                u101();
            end);
        end;

        u26 = GuiService.SelectedObject;
        GuiService.SelectedObject = nil;
        u12 = true;
        u2:SetAttribute("DialogOpen", true);
        u2:SetAttribute("DialogKeepInventory", nil);
        u5();
        u2:SetAttribute("DialogVisible", true);
        ScreenGui.Enabled = true;
        u7.Visible = true;
        u31 = Character:GetAttributeChangedSignal("WorldEpoch"):Connect(function() -- Line: 470
            -- upvalues: u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), close (ref)
            local v129 = u12 and (not u13 and u3.Character);

            if v129 then
                if u3.Character:GetAttribute("WorldEpoch") == u14 then
                    v129 = not u2:GetAttribute("WorldMenuOpen");
                else
                    v129 = false;
                end;
            end;

            if not v129 then
                close(true);
            end;
        end);
        u101();
        GameAudio.Play("DialogOpen");
        DialogMotion.Open(u7, {
            shadeAlpha = 0.82,
            duration = 0.32,
            shade = u6,
            onDone = schedulePortraits
        });
    end;

    table.insert(u32, u4.OnClientEvent:Connect(function(p130: number, p131: number, p132: any) -- Line: 478, Name: receive
        -- upvalues: u16 (ref), u2 (copy), ScreenGui (copy), u3 (copy), start (copy), u14 (ref), u12 (ref), u13 (ref), u19 (ref), u22 (ref), u43 (ref), u25 (copy), u8 (copy), FriendPortrait (ref), u24 (copy), u15 (ref), u4 (copy), schedulePortraits (copy), u20 (ref), u64 (ref), u11 (ref), u101 (ref), u28 (ref), u18 (ref), u21 (ref), u9 (copy), close (copy), index (copy), u23 (copy), notify (copy)
        if p131 ~= 0 then
            if p130 == u14 then
                local v133 = u12 and (not u13 and u3.Character);

                if v133 then
                    if u3.Character:GetAttribute("WorldEpoch") == u14 then
                        v133 = not u2:GetAttribute("WorldMenuOpen");
                    else
                        v133 = false;
                    end;
                end;

                if v133 then
                    if p131 == u19 then
                        u19 = 0;

                        for _, v in ipairs(p132.outfits or {}) do
                            local v134 = u22[v.id];

                            if v134 and not v134.outfit then
                                v134.outfit = v.outfit;
                            end;
                        end;

                        if u43 then
                            return;
                        end;

                        u43 = true;
                        task.defer(function() -- Line: 137
                            -- upvalues: u43 (ref), u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u25 (ref), u8 (ref), FriendPortrait (ref), u24 (ref), u19 (ref), u15 (ref), u4 (ref), schedulePortraits (ref)
                            u43 = false;
                            local v135 = u12 and (not u13 and u3.Character);

                            if v135 then
                                if u3.Character:GetAttribute("WorldEpoch") == u14 then
                                    v135 = not u2:GetAttribute("WorldMenuOpen");
                                else
                                    v135 = false;
                                end;
                            end;

                            if not v135 then
                                return;
                            end;

                            local v136 = {};
                            local v137 = {};

                            for i, v in u25 do
                                if i:IsDescendantOf(u8) then
                                    local list = v.list;
                                    local Y = i.AbsolutePosition.Y;

                                    if list and (Y + i.AbsoluteSize.Y <= list.AbsolutePosition.Y or list.AbsolutePosition.Y + list.AbsoluteSize.Y <= Y) then
                                        if v.drawn then
                                            i:ClearAllChildren();
                                            v.drawn = false;
                                        end;
                                    else
                                        local row = v.row;

                                        if not v.drawn or v.last ~= row.outfit then
                                            v.last = row.outfit;
                                            v.drawn = true;
                                            FriendPortrait.Draw(i, row.id, row.outfit, v.head);
                                        end;

                                        if not (row.outfit or (v136[row.id] or (u24[row.id] or #v137 >= 18))) then
                                            table.insert(v137, row.id);
                                            v136[row.id] = true;
                                        end;
                                    end;
                                else
                                    u25[i] = nil;
                                end;
                            end;

                            if #v137 > 0 and u19 == 0 then
                                local v138 = u12 and (not u13 and u3.Character);

                                if v138 then
                                    if u3.Character:GetAttribute("WorldEpoch") == u14 then
                                        v138 = not u2:GetAttribute("WorldMenuOpen");
                                    else
                                        v138 = false;
                                    end;
                                end;

                                if v138 then
                                    for _, v in v137 do
                                        u24[v] = true;
                                    end;

                                    u15 = u15 + 1;
                                    u4:FireServer(u14, u15, "Outfits", v137);
                                    u19 = u15;
                                    local u139 = u19;
                                    task.delay(15, function() -- Line: 165
                                        -- upvalues: u139 (copy), u19 (ref), schedulePortraits (ref)
                                        if u139 == u19 then
                                            u19 = 0;
                                            schedulePortraits();
                                        end;
                                    end);
                                end;
                            end;
                        end);

                        return;
                    end;

                    if p131 ~= u20 then
                        if p131 == u18 then
                            local v140 = u21;
                            u18 = 0;
                            u11.busy = false;
                            u9.Visible = false;

                            if p132.warped then
                                close(true);

                                return;
                            end;

                            if p132.detail then
                                u11.detail = p132.detail;
                            end;

                            if p132.rows then
                                index(p132);

                                if v140 == "List" then
                                    u11.page = "Friends";
                                elseif v140 == "Add" and not p132.error then
                                    u11.page = p132.sent and "Requests" or "Friends";
                                    u11.edit = nil;
                                    u11.inspect = false;
                                    u11.query = "";
                                    u11.confirm = nil;
                                    u11.add = "";
                                    u11.draft = table.clone(u11.options);
                                    table.clear(u11.checked);
                                    table.clear(u23);
                                elseif v140 == "Options" or v140 == "Accept" and u11.page == "Add" then
                                    u11.page = "Friends";
                                    u11.edit = nil;
                                    u11.inspect = false;
                                    u11.query = "";
                                    u11.confirm = nil;
                                    u11.add = "";
                                    u11.draft = table.clone(u11.options);
                                    table.clear(u11.checked);
                                    table.clear(u23);
                                elseif p132.error then
                                    if u11.edit then
                                        local v141 = {};

                                        for _, v in u11.groups[u11.edit] do
                                            if u11.checked[v.id] then
                                                v141[v.id] = true;
                                            end;
                                        end;

                                        u11.checked = v141;

                                        if not next(v141) then
                                            u11.edit = nil;
                                        end;
                                    end;
                                else
                                    u11.edit = nil;
                                    u11.inspect = false;
                                    table.clear(u11.checked);
                                end;
                            end;

                            if v140 == "List" and not p132.rows then
                                u11.error = p132.error or "Please try again.";
                            elseif p132.error then
                                notify(p132.error, true);
                            elseif p132.message then
                                notify(p132.message);
                            end;

                            u101();
                        end;

                        return;
                    end;

                    u20 = 0;
                    local v142;

                    if u64 then
                        v142 = u22[u64];
                    else
                        v142 = nil;
                    end;

                    if not v142 or u11.selected ~= v142.id then
                        return;
                    end;

                    u11.detail = p132.detail or {
                        id = v142.id,
                        online = v142.online,
                        error = p132.error or "Unable to check location."
                    };

                    if p132.detail and p132.detail.outfit then
                        v142.outfit = p132.detail.outfit;
                    end;

                    if p132.detail and v142.online ~= p132.detail.online then
                        v142.online = p132.detail.online;
                        u101();
                    elseif u28 then
                        u28();
                    end;

                    if u43 then
                        return;
                    end;

                    u43 = true;
                    task.defer(function() -- Line: 137
                        -- upvalues: u43 (ref), u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), u25 (ref), u8 (ref), FriendPortrait (ref), u24 (ref), u19 (ref), u15 (ref), u4 (ref), schedulePortraits (ref)
                        u43 = false;
                        local v143 = u12 and (not u13 and u3.Character);

                        if v143 then
                            if u3.Character:GetAttribute("WorldEpoch") == u14 then
                                v143 = not u2:GetAttribute("WorldMenuOpen");
                            else
                                v143 = false;
                            end;
                        end;

                        if not v143 then
                            return;
                        end;

                        local v144 = {};
                        local v145 = {};

                        for i, v in u25 do
                            if i:IsDescendantOf(u8) then
                                local list = v.list;
                                local Y = i.AbsolutePosition.Y;

                                if list and (Y + i.AbsoluteSize.Y <= list.AbsolutePosition.Y or list.AbsolutePosition.Y + list.AbsoluteSize.Y <= Y) then
                                    if v.drawn then
                                        i:ClearAllChildren();
                                        v.drawn = false;
                                    end;
                                else
                                    local row = v.row;

                                    if not v.drawn or v.last ~= row.outfit then
                                        v.last = row.outfit;
                                        v.drawn = true;
                                        FriendPortrait.Draw(i, row.id, row.outfit, v.head);
                                    end;

                                    if not (row.outfit or (v144[row.id] or (u24[row.id] or #v145 >= 18))) then
                                        table.insert(v145, row.id);
                                        v144[row.id] = true;
                                    end;
                                end;
                            else
                                u25[i] = nil;
                            end;
                        end;

                        if #v145 > 0 and u19 == 0 then
                            local v146 = u12 and (not u13 and u3.Character);

                            if v146 then
                                if u3.Character:GetAttribute("WorldEpoch") == u14 then
                                    v146 = not u2:GetAttribute("WorldMenuOpen");
                                else
                                    v146 = false;
                                end;
                            end;

                            if v146 then
                                for _, v in v145 do
                                    u24[v] = true;
                                end;

                                u15 = u15 + 1;
                                u4:FireServer(u14, u15, "Outfits", v145);
                                u19 = u15;
                                local u147 = u19;
                                task.delay(15, function() -- Line: 165
                                    -- upvalues: u147 (copy), u19 (ref), schedulePortraits (ref)
                                    if u147 == u19 then
                                        u19 = 0;
                                        schedulePortraits();
                                    end;
                                end);
                            end;
                        end;
                    end);

                    return;
                end;
            end;

            return;
        end;

        local v148 = u16;
        local v149 = os.clock() + 1.5;

        while u2:GetAttribute("DialogVisible") and (os.clock() < v149 and u16 == v148) do
            task.wait();
        end;

        if u16 == v148 and (ScreenGui.Parent and (u3.Character and (u3.Character:GetAttribute("WorldEpoch") == p130 and p132.rows))) then
            start(p132);
        end;
    end));
    table.insert(u32, u3.CharacterRemoving:Connect(function() -- Line: 541
        -- upvalues: close (copy)
        close(true);
    end));
    table.insert(u32, u2.ChildAdded:Connect(function(p150) -- Line: 542
        -- upvalues: close (copy)
        if p150.Name == "DialogRequest" then
            close(true, true);
        end;
    end));
    local AttributeChangedSignal = u2:GetAttributeChangedSignal("WorldMenuOpen");
    table.insert(u32, AttributeChangedSignal:Connect(function() -- Line: 545
        -- upvalues: u2 (copy), close (copy)
        if u2:GetAttribute("WorldMenuOpen") then
            close(true);
        end;
    end));
    local u151 = false;

    local function resize() -- Line: 549
        -- upvalues: u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy), u151 (ref), DialogMotion (ref), u7 (copy), resize (copy), u101 (ref)
        local v152 = u12 and (not u13 and u3.Character);

        if v152 then
            if u3.Character:GetAttribute("WorldEpoch") == u14 then
                v152 = not u2:GetAttribute("WorldMenuOpen");
            else
                v152 = false;
            end;
        end;

        if not v152 or u151 then
            return;
        end;

        u151 = true;
        task.defer(function() -- Line: 552
            -- upvalues: u151 (ref), u12 (ref), u13 (ref), u3 (ref), u14 (ref), u2 (ref), DialogMotion (ref), u7 (ref), resize (ref), u101 (ref)
            u151 = false;
            local v153 = u12 and (not u13 and u3.Character);

            if v153 then
                if u3.Character:GetAttribute("WorldEpoch") == u14 then
                    v153 = not u2:GetAttribute("WorldMenuOpen");
                else
                    v153 = false;
                end;
            end;

            if v153 and not DialogMotion.DeferLayout(u7, resize) then
                u101();
            end;
        end);
    end;

    local PropertyChangedSignal = ScreenGui:GetPropertyChangedSignal("AbsoluteSize");
    table.insert(u32, PropertyChangedSignal:Connect(resize));
    local PropertyChangedSignal2 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible");
    table.insert(u32, PropertyChangedSignal2:Connect(keyboard));
    local PropertyChangedSignal3 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize");
    table.insert(u32, PropertyChangedSignal3:Connect(keyboard));
    local PropertyChangedSignal4 = UserInputService:GetPropertyChangedSignal("PreferredInput");
    table.insert(u32, PropertyChangedSignal4:Connect(function() -- Line: 560
        -- upvalues: u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy), UserInputService (ref), focus (copy)
        local v154 = u12 and (not u13 and u3.Character);

        if v154 then
            if u3.Character:GetAttribute("WorldEpoch") == u14 then
                v154 = not u2:GetAttribute("WorldMenuOpen");
            else
                v154 = false;
            end;
        end;

        if v154 and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            focus(nil);
        end;
    end));
    table.insert(u32, UserInputService.InputBegan:Connect(function(p155, p156) -- Line: 563
        -- upvalues: u12 (ref), u13 (ref), u3 (copy), u14 (ref), u2 (copy), UserInputService (ref), u27 (ref), controls (copy), GuiService (ref), u8 (copy), FriendsChrome (ref)
        local v157 = u12 and (not u13 and u3.Character);

        if v157 then
            if u3.Character:GetAttribute("WorldEpoch") == u14 then
                v157 = not u2:GetAttribute("WorldMenuOpen");
            else
                v157 = false;
            end;
        end;

        if not v157 then
            return;
        end;

        local FocusedTextBox = UserInputService:GetFocusedTextBox();
        local KeyCode = p155.KeyCode;

        if KeyCode ~= Enum.KeyCode.Escape and KeyCode ~= Enum.KeyCode.ButtonB then
            if KeyCode == Enum.KeyCode.Tab then
                local v158 = controls();

                if #v158 == 0 then
                    return;
                end;

                local v159 = FocusedTextBox or GuiService.SelectedObject;
                local v160 = v159 and (table.find(v158, v159) or 0) or 0;
                local v161;

                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
                    v161 = (v160 - 2) % #v158 + 1;
                else
                    v161 = v160 % #v158 + 1;
                end;

                local v162 = v158[v161];

                if FocusedTextBox then
                    FocusedTextBox:ReleaseFocus();
                end;

                GuiService.SelectedObject = v162;

                if v162:IsA("TextBox") then
                    v162:CaptureFocus();

                    return;
                end;
            elseif not (p156 or (FocusedTextBox or KeyCode ~= Enum.KeyCode.Return and KeyCode ~= Enum.KeyCode.KeypadEnter)) then
                local SelectedObject = GuiService.SelectedObject;

                if SelectedObject and SelectedObject:IsDescendantOf(u8) then
                    if SelectedObject:IsA("TextBox") then
                        SelectedObject:CaptureFocus();

                        return;
                    end;

                    if SelectedObject:IsA("GuiButton") then
                        FriendsChrome.activate(SelectedObject);
                    end;
                end;
            end;

            return;
        end;

        if FocusedTextBox then
            FocusedTextBox:ReleaseFocus();

            return;
        end;

        u27("Back");
    end));
    ScreenGui.Destroying:Once(function() -- Line: 587
        -- upvalues: u16 (ref), u31 (ref), u32 (copy), u25 (copy), u12 (ref)
        u16 = u16 + 1;

        if u31 then
            u31:Disconnect();
        end;

        for _, v in u32 do
            v:Disconnect();
        end;

        table.clear(u25);
        u12 = false;
    end);

    return {
        Open = function() -- Line: 594, Name: Open
            -- upvalues: start (copy)
            start(nil);
        end,

        Close = function() -- Line: 594, Name: Close
            -- upvalues: close (copy)
            close();
        end
    };
end;

return v1;