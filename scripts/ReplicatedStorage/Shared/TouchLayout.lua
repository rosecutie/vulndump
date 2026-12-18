-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local ClientSettings = require(script_Parent.ClientSettings);
local GameConsole = require(script_Parent.GameConsole);
local LayoutToolbar = require(script_Parent.LayoutToolbar);
local HudLayoutRules = require(script_Parent.HudLayoutRules);
local v1 = {};
local u2 = { "m", "j", "p" };
local u3 = {
    m = "Arrows",
    j = "Jump",
    p = "Punch"
};
local ACCENT = GameConsole.ACCENT;

local function decode(p4) -- Line: 48
    -- upvalues: u2 (copy)
    if typeof(p4) ~= "string" or p4 == "" then
        return {};
    end;

    local v5 = {};

    for i in p4:gmatch("[^,]+") do
        local v6 = tonumber(i);

        if not v6 then
            return {};
        end;

        table.insert(v5, v6);
    end;

    if #v5 ~= 9 then
        return {};
    end;

    local v7 = {};

    for i, v in ipairs(u2) do
        local v8 = (i - 1) * 3;

        if v5[v8 + 3] ~= 0 then
            v7[v] = {
                x = math.clamp(v5[v8 + 1] / 1000, 0, 1),
                y = math.clamp(v5[v8 + 2] / 1000, 0, 1),
                s = math.clamp(v5[v8 + 3] / 100, 0.5, 2)
            };
        end;
    end;

    return v7;
end;

local function encode(p9: table) -- Line: 70
    -- upvalues: u2 (copy)
    if not next(p9) then
        return "";
    end;

    local v10 = {};

    for _, v in ipairs(u2) do
        local v11 = p9[v];

        if v11 then
            local string_format = string.format;
            local math_round_ret = math.round(v11.x * 1000);
            local math_round_ret2 = math.round(v11.y * 1000);
            local math_round_ret3 = math.round(v11.s * 100);
            table.insert(v10, string_format("%d,%d,%d", math_round_ret, math_round_ret2, math_round_ret3));
        else
            table.insert(v10, "0,0,0");
        end;
    end;

    return table.concat(v10, ",");
end;

function v1.mount(u12: userdata, u13: table, u14: function, u15: function, u16: function) -- Line: 87
    -- upvalues: Players (copy), decode (copy), ClientSettings (copy), GuiService (copy), u2 (copy), HudLayoutRules (copy), ACCENT (copy), u3 (copy), encode (copy), LayoutToolbar (copy), UserInputService (copy)
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    local u17 = decode(ClientSettings.Get("tl"));
    local u18 = false;
    local u19 = false;
    local u20 = nil;
    local u21 = false;
    local DisplayOrder = u12.DisplayOrder;
    local u22 = nil;
    local Frame = Instance.new("Frame");
    Frame.Name = "ArrangeShield";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 0;
    Frame.Active = true;
    Frame.Visible = false;
    Frame.Parent = u12;
    local u23 = 0;

    local function measure() -- Line: 110
        -- upvalues: GuiService (ref), u23 (ref)
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v24 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        u23 = math.max(0, v24);
    end;

    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
    local v25 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
    u23 = math.max(0, v25);

    local function dimensions(p26: table) -- Line: 119
        local Size = p26.object.Size;

        return Vector2.new(Size.X.Offset, Size.Y.Offset);
    end;

    local function centerNow(p27: table) -- Line: 123
        -- upvalues: u12 (copy)
        local AbsoluteSize = u12.AbsoluteSize;
        local Position = p27.object.Position;
        local Vector2_new_ret = Vector2.new(Position.X.Scale * AbsoluteSize.X + Position.X.Offset, Position.Y.Scale * AbsoluteSize.Y + Position.Y.Offset);
        local v28 = Vector2.new(0.5, 0.5) - p27.object.AnchorPoint;
        local Size = p27.object.Size;

        return Vector2_new_ret + v28 * Vector2.new(Size.X.Offset, Size.Y.Offset) * p27.scale.Scale;
    end;

    local function clampCenter(p29, p30) -- Line: 128
        -- upvalues: u12 (copy), u23 (ref)
        local AbsoluteSize = u12.AbsoluteSize;
        local Vector2_new = Vector2.new;
        local X = p29.X;
        local X2 = p30.X;
        local math_max_ret = math.max(p30.X, AbsoluteSize.X - p30.X);
        local math_clamp_ret = math.clamp(X, X2, math_max_ret);
        local Y = p29.Y;
        local v31 = u23 + p30.Y;
        local math_max_ret2 = math.max(u23 + p30.Y, AbsoluteSize.Y - p30.Y);

        return Vector2_new(math_clamp_ret, (math.clamp(Y, v31, math_max_ret2)));
    end;

    local function place() -- Line: 134
        -- upvalues: u12 (copy), u14 (copy), u23 (ref), u13 (copy), u17 (ref), centerNow (copy), u2 (ref), HudLayoutRules (ref), u15 (copy)
        local AbsoluteSize = u12.AbsoluteSize;
        local v32 = u14();

        if AbsoluteSize.X < 1 or AbsoluteSize.Y <= u23 then
            return;
        end;

        local v33 = {
            x = 0,
            y = u23,
            w = AbsoluteSize.X,
            h = AbsoluteSize.Y - u23
        };
        local v34 = {};

        for i, v in pairs(u13) do
            if not u17[i] then
                v.scale.Scale = v32;
                v.object.AnchorPoint = v.anchor;
                v.object.Position = v.place(v32);
                local Size = v.object.Size;
                local v35 = Vector2.new(Size.X.Offset, Size.Y.Offset) * v32;
                local v36 = centerNow(v) - v35 / 2;
                table.insert(v34, {
                    x = v36.X,
                    y = v36.Y,
                    w = v35.X,
                    h = v35.Y
                });
            end;
        end;

        for _, v in ipairs(u2) do
            local v37 = u17[v];

            if v37 then
                local v38 = u13[v];
                local Size = v38.object.Size;
                local Vector2_new_ret = Vector2.new(Size.X.Offset, Size.Y.Offset);
                local math_min_ret = math.min(AbsoluteSize.X / Vector2_new_ret.X, (AbsoluteSize.Y - u23) / Vector2_new_ret.Y);
                local scale = v38.scale;
                local math_max_ret = math.max(44 / Vector2_new_ret.Y, v32 * v37.s);
                scale.Scale = math.min(math_min_ret, math_max_ret);
                local v39 = Vector2_new_ret * v38.scale.Scale;
                local v40 = HudLayoutRules.fit(v33, v34, v37.x * AbsoluteSize.X, v37.y * AbsoluteSize.Y, v39.X, v39.Y);
                table.insert(v34, v40);
                v38.object.AnchorPoint = Vector2.new(0.5, 0.5);
                v38.object.Position = UDim2.fromScale((v40.x + v39.X / 2) / AbsoluteSize.X, (v40.y + v39.Y / 2) / AbsoluteSize.Y);
            end;
        end;

        u15();
    end;

    local function paint() -- Line: 166
        -- upvalues: u13 (copy), u20 (ref), ACCENT (ref)
        for i, v in pairs(u13) do
            local v41 = i;

            for _, v2 in ipairs(v.images) do
                v2.ImageTransparency = 0.05;
                local v42;

                if v41 == u20 then
                    v42 = ACCENT;
                else
                    v42 = Color3.new(1, 1, 1);
                end;

                v2.ImageColor3 = v42;
            end;
        end;
    end;

    local u43 = nil;

    local function describe() -- Line: 176
        -- upvalues: u20 (ref), u17 (ref), u43 (ref), u3 (ref)
        local v44 = u20;
        local v45;

        if v44 then
            v45 = u17[v44];
        else
            v45 = nil;
        end;

        local v46 = not v45 and 1 or v45.s;
        local v47;

        if v44 then
            v47 = u3[v44];
        else
            v47 = nil;
        end;

        local v48;

        if v46 <= 1 then
            v48 = (v46 - 0.5) * 100;
        else
            v48 = v46 * 50;
        end;

        u43.Select(v47, v48);
    end;

    local function update(p49: string, p50, p51: number) -- Line: 183
        -- upvalues: u12 (copy), u23 (ref), u17 (ref), u21 (ref), place (copy)
        local AbsoluteSize = u12.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y <= u23 then
            return;
        end;

        u17[p49] = {
            x = p50.X / AbsoluteSize.X,
            y = p50.Y / AbsoluteSize.Y,
            s = p51
        };
        u21 = true;
        place();
    end;

    local function close(p52: boolean, p53: boolean?) -- Line: 204
        -- upvalues: u18 (ref), u22 (ref), u20 (ref), Frame (copy), u43 (ref), u12 (copy), DisplayOrder (copy), u21 (ref), ClientSettings (ref), encode (ref), u17 (ref), u19 (ref), PlayerGui (copy), decode (ref), place (copy), u16 (copy)
        if not u18 then
            return;
        end;

        u18 = false;
        u22 = nil;
        u20 = nil;
        Frame.Visible = false;
        u43.Show(false);
        u12.DisplayOrder = DisplayOrder;

        if p52 and u21 then
            ClientSettings.Set("tl", encode(u17));
        end;

        if u19 then
            u19 = false;
            PlayerGui:SetAttribute("DialogOpen", nil);
        end;

        PlayerGui:SetAttribute("EditTouchLayout", nil);

        if not p53 then
            u17 = decode(ClientSettings.Get("tl"));
            place();
            u16();
        end;
    end;

    u43 = LayoutToolbar.mount(u12, function(p54: number) -- Line: 190, Name: resizePicked
        -- upvalues: u20 (ref), u18 (ref), u22 (ref), update (copy), centerNow (copy), u13 (copy), u17 (ref), u43 (ref), u3 (ref)
        local v55 = u20;

        if not (u18 and (v55 and not u22)) then
            return;
        end;

        local v56;

        if p54 <= 50 then
            v56 = p54 / 100 + 0.5;
        else
            v56 = p54 / 50;
        end;

        update(v55, centerNow(u13[v55]), v56);
        local v57 = u20;
        local v58;

        if v57 then
            v58 = u17[v57];
        else
            v58 = nil;
        end;

        local v59 = not v58 and 1 or v58.s;
        local v60;

        if v57 then
            v60 = u3[v57];
        else
            v60 = nil;
        end;

        local v61;

        if v59 <= 1 then
            v61 = (v59 - 0.5) * 100;
        else
            v61 = v59 * 50;
        end;

        u43.Select(v60, v61);
    end, function() -- Line: 197, Name: reset
        -- upvalues: u17 (ref), u20 (ref), u22 (ref), u21 (ref), place (copy), u43 (ref), u3 (ref), paint (copy)
        u17 = {};
        u20 = nil;
        u22 = nil;
        u21 = true;
        place();
        local v62 = u20;
        local v63;

        if v62 then
            v63 = u17[v62];
        else
            v63 = nil;
        end;

        local v64 = not v63 and 1 or v63.s;
        local v65;

        if v62 then
            v65 = u3[v62];
        else
            v65 = nil;
        end;

        local v66;

        if v64 <= 1 then
            v66 = (v64 - 0.5) * 100;
        else
            v66 = v64 * 50;
        end;

        u43.Select(v65, v66);
        paint();
    end, function() -- Line: 223
        -- upvalues: close (copy)
        close(false);
    end, function() -- Line: 223
        -- upvalues: close (copy)
        close(true);
    end);

    local function open() -- Line: 225
        -- upvalues: u18 (ref), u20 (ref), u22 (ref), u21 (ref), PlayerGui (copy), u19 (ref), u12 (copy), DisplayOrder (copy), Frame (copy), place (copy), u17 (ref), u43 (ref), u3 (ref), paint (copy)
        if u18 then
            return;
        end;

        u18 = true;
        u20 = nil;
        u22 = nil;
        u21 = false;

        if not PlayerGui:GetAttribute("DialogOpen") then
            u19 = true;
            PlayerGui:SetAttribute("DialogOpen", true);
        end;

        u12.Enabled = true;
        u12.DisplayOrder = math.max(DisplayOrder, 40);
        Frame.Visible = true;
        place();
        local v67 = u20;
        local v68;

        if v67 then
            v68 = u17[v67];
        else
            v68 = nil;
        end;

        local v69 = not v68 and 1 or v68.s;
        local v70;

        if v67 then
            v70 = u3[v67];
        else
            v70 = nil;
        end;

        local v71;

        if v69 <= 1 then
            v71 = (v69 - 0.5) * 100;
        else
            v71 = v69 * 50;
        end;

        u43.Select(v70, v71);
        u43.Show(true);
        paint();
    end;

    local function grab(p72: string, p73: userdata) -- Line: 242
        -- upvalues: u18 (ref), u22 (ref), u20 (ref), centerNow (copy), u13 (copy), u17 (ref), u43 (ref), u3 (ref), paint (copy)
        if not u18 or u22 then
            return;
        end;

        u20 = p72;
        u22 = {
            moved = false,
            key = p72,
            input = p73,
            start = p73.Position,
            center = centerNow(u13[p72])
        };
        local v74 = u20;
        local v75;

        if v74 then
            v75 = u17[v74];
        else
            v75 = nil;
        end;

        local v76 = not v75 and 1 or v75.s;
        local v77;

        if v74 then
            v77 = u3[v74];
        else
            v77 = nil;
        end;

        local v78;

        if v76 <= 1 then
            v78 = (v76 - 0.5) * 100;
        else
            v78 = v76 * 50;
        end;

        u43.Select(v77, v78);
        paint();
    end;

    local u87 = UserInputService.InputChanged:Connect(function(p79) -- Line: 250
        -- upvalues: u22 (ref), u43 (ref), u13 (copy), u17 (ref), clampCenter (copy), update (copy)
        local v80 = u22;

        if not v80 then
            return;
        end;

        local v81;

        if v80.input.UserInputType == Enum.UserInputType.MouseButton1 then
            v81 = p79.UserInputType == Enum.UserInputType.MouseMovement;
        else
            v81 = false;
        end;

        if p79 ~= v80.input and not v81 then
            return;
        end;

        local v82 = p79.Position - v80.start;

        if not v80.moved then
            if math.abs(v82.X) + math.abs(v82.Y) < 6 then
                return;
            end;

            v80.moved = true;
            u43.Show(false);
        end;

        local v83 = u13[v80.key];
        local v84 = u17[v80.key];
        local v85 = v80.center + Vector2.new(v82.X, v82.Y);
        local Size = v83.object.Size;
        local v86 = clampCenter(v85, Vector2.new(Size.X.Offset, Size.Y.Offset) * v83.scale.Scale / 2);
        update(v80.key, v86, not v84 and 1 or v84.s);
    end);

    local function release() -- Line: 266
        -- upvalues: u22 (ref), u18 (ref), u43 (ref)
        u22 = nil;

        if u18 then
            u43.Show(true);
        end;
    end;

    local u90 = UserInputService.InputEnded:Connect(function(p88) -- Line: 270
        -- upvalues: u22 (ref), u18 (ref), u43 (ref)
        local v89 = u22;

        if v89 and (p88 == v89.input or v89.input.UserInputType == Enum.UserInputType.MouseButton1 and p88.UserInputType == Enum.UserInputType.MouseButton1) then
            u22 = nil;

            if u18 then
                u43.Show(true);
            end;
        end;
    end);
    local u91 = UserInputService.WindowFocusReleased:Connect(release);
    local u92 = PlayerGui:GetAttributeChangedSignal("EditTouchLayout"):Connect(function() -- Line: 278
        -- upvalues: PlayerGui (copy), open (copy), close (copy)
        if PlayerGui:GetAttribute("EditTouchLayout") == true then
            open();

            return;
        end;

        close(false);
    end);
    local u94 = ClientSettings.Changed:Connect(function(p93) -- Line: 281
        -- upvalues: u18 (ref), u17 (ref), decode (ref), ClientSettings (ref), place (copy)
        if u18 or p93 ~= nil and p93 ~= "tl" then
            return;
        end;

        u17 = decode(ClientSettings.Get("tl"));
        place();
    end);

    local function resize() -- Line: 286
        -- upvalues: GuiService (ref), u23 (ref), u22 (ref), u18 (ref), u43 (ref), place (copy)
        local InsetArea2 = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v95 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea2.Min.Y;
        u23 = math.max(0, v95);
        u22 = nil;

        if u18 then
            u43.Show(true);
        end;

        place();
    end;

    local u96 = u12:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    local u97 = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(resize);
    u12.Destroying:Once(function() -- Line: 293
        -- upvalues: u18 (ref), u22 (ref), u20 (ref), Frame (copy), u43 (ref), u12 (copy), DisplayOrder (copy), u19 (ref), PlayerGui (copy), u87 (copy), u90 (copy), u91 (copy), u92 (copy), u94 (copy), u96 (copy), u97 (copy)
        if u18 then
            u18 = false;
            u22 = nil;
            u20 = nil;
            Frame.Visible = false;
            u43.Show(false);
            u12.DisplayOrder = DisplayOrder;

            if u19 then
                u19 = false;
                PlayerGui:SetAttribute("DialogOpen", nil);
            end;

            PlayerGui:SetAttribute("EditTouchLayout", nil);
        end;

        u87:Disconnect();
        u90:Disconnect();
        u91:Disconnect();
        u92:Disconnect();
        u94:Disconnect();
        u96:Disconnect();
        u97:Disconnect();
    end);
    task.defer(function() -- Line: 304
        -- upvalues: u12 (copy), PlayerGui (copy), open (copy)
        if u12.Parent and PlayerGui:GetAttribute("EditTouchLayout") == true then
            open();
        end;
    end);

    return {
        Place = place,

        Editing = function() -- Line: 310, Name: Editing
            -- upvalues: u18 (ref)
            return u18;
        end,

        Grab = grab,

        Spot = function(p98: string) -- Line: 312, Name: Spot
            -- upvalues: u17 (ref), u13 (copy), u14 (copy)
            if not u17[p98] then
                return nil, 1;
            end;

            local v99 = u13[p98];
            local Position = v99.object.Position;

            return Vector2.new(Position.X.Scale, Position.Y.Scale), v99.scale.Scale / u14();
        end
    };
end;

return v1;