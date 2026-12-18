-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local u1 = {
    OPEN_DURATION = 1,
    CLOSE_DURATION = 0.5
};
u1.OPEN_INFO = TweenInfo.new(u1.OPEN_DURATION, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out);
u1.CLOSE_INFO = TweenInfo.new(u1.CLOSE_DURATION, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
u1.SHADE_OPEN_INFO = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
u1.SHADE_CLOSE_INFO = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local Color3_fromRGB_ret = Color3.fromRGB(165, 227, 251);
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = setmetatable({}, {
    __mode = "k"
});

local function isReducedMotion() -- Line: 77
    -- upvalues: GuiService (copy)
    return GuiService.ReducedMotionEnabled;
end;

local function isSliceRim(p5: userdata?) -- Line: 81
    if not (p5 and p5:IsA("ImageLabel")) then
        return false;
    end;

    local v6;

    if p5.ScaleType == Enum.ScaleType.Slice then
        v6 = p5.Image ~= "";
    else
        v6 = false;
    end;

    return v6;
end;

local function isStyleModifier(p7: userdata) -- Line: 86
    return p7:IsA("UICorner") or (p7:IsA("UIGradient") or p7:IsA("UIStroke"));
end;

local function findAutoFill(p8: userdata) -- Line: 90
    local v9 = p8:FindFirstChild("ChatFill") or p8:FindFirstChild("Fill") or (p8:FindFirstChild("BgFill") or p8:FindFirstChild("PanelFill"));

    if v9 and (v9:IsA("Frame") and v9.BackgroundTransparency < 0.99) then
        return v9;
    end;

    for _, child in p8:GetChildren() do
        if child:IsA("Frame") and child.BackgroundTransparency < 0.99 then
            local Size = child.Size;

            if Size.X.Scale >= 0.9 and Size.Y.Scale >= 0.9 then
                local v10 = child;
                local v11 = true;

                for _, child2 in child:GetChildren() do
                    if not (child2:IsA("UICorner") or (child2:IsA("UIGradient") or child2:IsA("UIStroke"))) then
                        v11 = false;
                        break;
                    end;
                end;

                if v11 then
                    return v10;
                end;
            end;
        end;
    end;

    return nil;
end;

local function getAncestorScale(p12: userdata?) -- Line: 118
    local v13 = 1;

    while p12 and not (p12:IsA("ScreenGui") or p12:IsA("PlayerGui")) do
        local v14 = p12:FindFirstChildOfClass("UIScale");

        if v14 then
            v13 = v13 * math.max(v14.Scale, 0.01);
        end;

        p12 = p12.Parent;
    end;

    return v13;
end;

local function getViewportSize(p15: userdata?) -- Line: 131
    -- upvalues: GuiService (copy)
    if p15 and (p15.AbsoluteSize.X >= 2 and p15.AbsoluteSize.Y >= 2) then
        return p15.AbsoluteSize;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v16;

    if workspace_CurrentCamera then
        v16 = workspace_CurrentCamera.ViewportSize;
    else
        v16 = Vector2.new(1280, 720);
    end;

    if not p15 or p15.IgnoreGuiInset then
        return v16;
    end;

    local GuiInset, v17 = GuiService:GetGuiInset();

    return Vector2.new(math.max(1, v16.X - GuiInset.X - v17.X), (math.max(1, v16.Y - GuiInset.Y - v17.Y)));
end;

function u1.Viewport(p18: userdata) -- Line: 149
    -- upvalues: GuiService (copy), getViewportSize (copy)
    local ScreenInsets = p18.ScreenInsets;
    local InsetArea = GuiService:GetInsetArea(ScreenInsets);
    local v19 = InsetArea.Max - InsetArea.Min;

    if v19.X < 2 or v19.Y < 2 then
        v19 = getViewportSize(p18);
    end;

    local v20;

    if ScreenInsets == Enum.ScreenInsets.DeviceSafeInsets then
        local v21 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v21);
        v20 = math.max(0, math_round_ret);
    else
        v20 = 0;
    end;

    return v19, v20;
end;

local function getHostLocalSize(p22: userdata) -- Line: 164
    -- upvalues: u1 (copy), getAncestorScale (copy), getHostLocalSize (copy), getViewportSize (copy)
    if p22:IsA("ScreenGui") then
        return u1.Viewport(p22);
    end;

    if not p22:IsA("GuiObject") then
        return getViewportSize(p22:FindFirstAncestorOfClass("ScreenGui"));
    end;

    local AbsoluteSize = p22.AbsoluteSize;

    if AbsoluteSize.X >= 2 and AbsoluteSize.Y >= 2 then
        local v23 = getAncestorScale(p22);

        return Vector2.new(AbsoluteSize.X / v23, AbsoluteSize.Y / v23);
    end;

    local v24;

    if p22.Parent then
        v24 = getHostLocalSize(p22.Parent);
    else
        v24 = getViewportSize(p22:FindFirstAncestorOfClass("ScreenGui"));
    end;

    local Size = p22.Size;

    return Vector2.new(math.max(1, Size.X.Scale * v24.X + Size.X.Offset), (math.max(1, Size.Y.Scale * v24.Y + Size.Y.Offset)));
end;

local function measureTarget(p25: userdata, p26: userdata) -- Line: 184
    -- upvalues: getHostLocalSize (copy), getAncestorScale (copy)
    local v27 = getHostLocalSize(p26);
    local v28 = p25:FindFirstChildOfClass("UIScale");
    local v29 = not v28 and 1 or math.max(v28.Scale, 0.01);
    local Size = p25.Size;
    local v30 = Size.X.Scale * v27.X + Size.X.Offset;
    local v31 = Size.Y.Scale * v27.Y + Size.Y.Offset;

    if p25.AutomaticSize ~= Enum.AutomaticSize.None then
        local v32 = getAncestorScale(p26) * v29;
        local AbsoluteSize = p25.AbsoluteSize;

        if (p25.AutomaticSize == Enum.AutomaticSize.X or p25.AutomaticSize == Enum.AutomaticSize.XY) and AbsoluteSize.X >= 4 then
            v30 = AbsoluteSize.X / v32;
        end;

        if (p25.AutomaticSize == Enum.AutomaticSize.Y or p25.AutomaticSize == Enum.AutomaticSize.XY) and AbsoluteSize.Y >= 4 then
            v31 = AbsoluteSize.Y / v32;
        end;
    end;

    local v33 = p25:FindFirstChildOfClass("UISizeConstraint");

    if v33 then
        v30 = math.clamp(v30, v33.MinSize.X, v33.MaxSize.X);
        v31 = math.clamp(v31, v33.MinSize.Y, v33.MaxSize.Y);
    end;

    return v30, v31, v30 * v29, v31 * v29, v29;
end;

local function cancelShadeTween(p34: userdata) -- Line: 216
    -- upvalues: u4 (copy)
    local v35 = u4[p34];

    if v35 then
        v35:Cancel();
        u4[p34] = nil;
    end;
end;

local function tweenShade(u36: userdata?, p37: number, p38: userdata, p39: boolean) -- Line: 224
    -- upvalues: u4 (copy), TweenService (copy)
    if not u36 then
        return nil;
    end;

    local v40 = u4[u36];

    if v40 then
        v40:Cancel();
        u4[u36] = nil;
    end;

    if p39 then
        u36.BackgroundTransparency = p37;

        return nil;
    end;

    local u41 = TweenService:Create(u36, p38, {
        BackgroundTransparency = p37
    });
    u4[u36] = u41;
    u41.Completed:Once(function() -- Line: 233
        -- upvalues: u4 (ref), u36 (copy), u41 (copy)
        if u4[u36] == u41 then
            u4[u36] = nil;
        end;
    end);
    u41:Play();

    return u41;
end;

local function resolveShadeOpenAlpha(p42: userdata, p43: number?) -- Line: 242
    -- upvalues: u3 (copy), u4 (copy)
    if p43 ~= nil then
        u3[p42] = p43;

        return p43;
    end;

    if u4[p42] and u3[p42] then
        return u3[p42];
    end;

    if p42.BackgroundTransparency >= 0.99 then
        return u3[p42] or 0.56;
    end;

    u3[p42] = p42.BackgroundTransparency;

    return p42.BackgroundTransparency;
end;

local function cloneStyleChildren(p44: userdata, p45: userdata, p46: number) -- Line: 255
    for _, child in p44:GetChildren() do
        if child:IsA("UICorner") then
            local v47 = child:Clone();

            if p46 ~= 1 then
                v47.CornerRadius = UDim.new(child.CornerRadius.Scale, (math.round(child.CornerRadius.Offset * p46)));
            end;

            v47.Parent = p45;
        elseif child:IsA("UIStroke") then
            local v48 = child:Clone();

            if p46 ~= 1 then
                v48.Thickness = child.Thickness * p46;
            end;

            v48.Parent = p45;
        elseif child:IsA("UIGradient") then
            child:Clone().Parent = p45;
        end;
    end;
end;

local function restoreState(p49: userdata, p50: table, p51: boolean) -- Line: 275
    -- upvalues: u2 (copy)
    if p50.tween then
        p50.tween:Cancel();
        p50.tween = nil;
    end;

    if p50.resizeConn then
        p50.resizeConn:Disconnect();
    end;

    if p50.destroyConn then
        p50.destroyConn:Disconnect();
        p50.destroyConn = nil;
    end;

    if u2[p49] == p50 then
        u2[p49] = nil;
    end;

    if p49.Parent ~= nil then
        if p50.origParent.Parent ~= nil or (p50.origParent:IsA("ScreenGui") or p50.origParent:IsA("PlayerGui")) then
            p49.Parent = p50.origParent;
        end;

        p49.AnchorPoint = p50.origAnchor;
        p49.Position = p50.origPosition;
        p49.Size = p50.origSize;
        p49.BackgroundTransparency = p50.origBgTrans;

        if p50.rim and p50.origRimTrans ~= nil then
            p50.rim.ImageTransparency = p50.origRimTrans;
        end;

        if p50.fill and p50.origFillVisible ~= nil then
            p50.fill.Visible = p50.origFillVisible;
        end;

        for _, v in p50.hiddenStrokes do
            if v.stroke.Parent ~= nil then
                v.stroke.Enabled = v.wasEnabled;
            end;
        end;

        if p51 then
            p49.Visible = false;
        end;
    end;

    if p50.shell.Parent ~= nil then
        p50.shell:Destroy();
    end;
end;

local function mountShell(u52: userdata, u53: userdata, p54: userdata?, p55: userdata?, p56: number?, p57: number?) -- Line: 320
    -- upvalues: measureTarget (copy), findAutoFill (copy), cloneStyleChildren (copy), Color3_fromRGB_ret (copy), u2 (copy), getHostLocalSize (copy)
    local v58, v59, v60, v61, v62 = measureTarget(u52, u53);

    if v60 < 4 or v61 < 4 then
        return nil;
    end;

    local v63 = nil;
    local v64;

    if p54 then
        local v65;

        if p54 and p54:IsA("ImageLabel") and p54.ScaleType == Enum.ScaleType.Slice then
            v65 = p54.Image ~= "";
        else
            v65 = false;
        end;

        if v65 then
            v63 = p54;
        else
            if u52 and u52:IsA("ImageLabel") and u52.ScaleType == Enum.ScaleType.Slice then
                v64 = u52.Image ~= "";
            else
                v64 = false;
            end;

            if v64 then
                v63 = u52;
            end;
        end;
    else
        if u52 and u52:IsA("ImageLabel") and u52.ScaleType == Enum.ScaleType.Slice then
            v64 = u52.Image ~= "";
        else
            v64 = false;
        end;

        if v64 then
            v63 = u52;
        end;
    end;

    local v66 = u53:FindFirstAncestorOfClass("ScreenGui");

    if u53:IsA("ScreenGui") then
        v66 = u53;
    end;

    local v67;

    if v66 == nil then
        v67 = false;
    else
        v67 = v66.ZIndexBehavior == Enum.ZIndexBehavior.Global;
    end;

    local math_round_ret = math.round(v61);
    local math_max_ret = math.max(8, math_round_ret);
    local math_clamp_ret = math.clamp(p57 or 24, 8, math_max_ret);
    local Parent = u52.Parent;
    local Position = u52.Position;
    local AnchorPoint = u52.AnchorPoint;
    local Size = u52.Size;
    local BackgroundTransparency = u52.BackgroundTransparency;
    local v68 = nil;
    local v69 = nil;
    local v70 = {};
    local v71, v72;

    if v63 then
        v71 = Instance.new("ImageLabel");
        v71.Name = "DialogMotionShell";
        v71.BackgroundTransparency = 1;
        v71.Image = v63.Image;
        v71.ImageRectOffset = v63.ImageRectOffset;
        v71.ImageRectSize = v63.ImageRectSize;
        v71.ScaleType = v63.ScaleType;
        v71.SliceCenter = v63.SliceCenter;
        v71.SliceScale = v63.SliceScale * v62;
        v71.ResampleMode = v63.ResampleMode;
        v71.ImageColor3 = v63.ImageColor3;
        v71.ImageTransparency = v63.ImageTransparency;
        v71.ZIndex = u52.ZIndex;
        v68 = v63.ImageTransparency;
        v63.ImageTransparency = 1;
        v72 = p55 or findAutoFill(v63);

        if v72 then
            v69 = v72.Visible;
            local Frame = Instance.new("Frame");
            Frame.Name = "ShellFill";
            Frame.BorderSizePixel = 0;
            Frame.BackgroundColor3 = v72.BackgroundColor3;
            Frame.BackgroundTransparency = v72.BackgroundTransparency;
            local Position2 = v72.Position;
            local Size2 = v72.Size;
            Frame.Position = UDim2.new(Position2.X.Scale, math.round(Position2.X.Offset * v62), Position2.Y.Scale, (math.round(Position2.Y.Offset * v62)));
            Frame.Size = UDim2.new(Size2.X.Scale, math.round(Size2.X.Offset * v62), Size2.Y.Scale, (math.round(Size2.Y.Offset * v62)));
            Frame.ZIndex = not v67 and 0 or v72.ZIndex;
            cloneStyleChildren(v72, Frame, v62);
            Frame.Parent = v71;
            v72.Visible = false;
        else
            v72 = p55;
        end;

        if p56 == nil then
            p56 = math.round(9 * v62);
        end;
    elseif u52:IsA("Frame") and u52.BackgroundTransparency < 0.99 then
        v71 = Instance.new("Frame");
        v71.Name = "DialogMotionShell";
        v71.BorderSizePixel = 0;
        v71.BackgroundColor3 = u52.BackgroundColor3;
        v71.BackgroundTransparency = u52.BackgroundTransparency;
        v71.ZIndex = u52.ZIndex;
        cloneStyleChildren(u52, v71, v62);
        u52.BackgroundTransparency = 1;

        for _, child in u52:GetChildren() do
            if child:IsA("UIStroke") then
                table.insert(v70, {
                    stroke = child,
                    wasEnabled = child.Enabled
                });
                child.Enabled = false;
            end;
        end;

        if p56 == nil then
            v72 = p55;
            p56 = 2;
        else
            v72 = p55;
        end;
    else
        v71 = Instance.new("Frame");
        v71.Name = "DialogMotionShell";
        v71.BackgroundTransparency = 1;
        v71.BorderSizePixel = 0;
        v71.ZIndex = u52.ZIndex;
        local Frame = Instance.new("Frame");
        Frame.Name = "UnrollEdge";
        Frame.AnchorPoint = Vector2.new(0, 1);
        Frame.Position = UDim2.fromScale(0, 1);
        Frame.Size = UDim2.new(1, 0, 0, 2);
        Frame.BorderSizePixel = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret;
        Frame.BackgroundTransparency = 0.25;
        Frame.ZIndex = not v67 and 50 or u52.ZIndex + 40;
        Frame.Parent = v71;

        if p56 == nil then
            v72 = p55;
            p56 = 0;
        else
            v72 = p55;
        end;
    end;

    local UDim2_fromOffset_ret = UDim2.fromOffset(math.round(v60), (math.round(v61)));
    local v73;

    if (Size.X.Scale ~= 0 or Size.Y.Scale ~= 0) and (u52.AutomaticSize == Enum.AutomaticSize.None and u52.SizeConstraint == Enum.SizeConstraint.RelativeXY) then
        v73 = not (u52:FindFirstChildOfClass("UISizeConstraint") or u52:FindFirstChildOfClass("UIAspectRatioConstraint")) and not u52:FindFirstChildOfClass("UIScale");
    else
        v73 = false;
    end;

    if v73 then
        UDim2_fromOffset_ret = Size;
    end;

    v71.AnchorPoint = Vector2.new(AnchorPoint.X, 0);
    v71.Position = Position - UDim2.new(0, 0, UDim2_fromOffset_ret.Y.Scale * AnchorPoint.Y, UDim2_fromOffset_ret.Y.Offset * AnchorPoint.Y);
    v71.Size = UDim2_fromOffset_ret;
    v71.ClipsDescendants = false;
    v71.Parent = u53;
    local Frame = Instance.new("Frame");
    Frame.Name = "UnrollClip";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ClipsDescendants = true;
    Frame.Position = UDim2.fromOffset(-28, -44);
    Frame.Size = UDim2.new(1, 56, 1, 44 - p56);
    Frame.ZIndex = not v67 and 2 or u52.ZIndex;
    Frame.Parent = v71;
    u52.AnchorPoint = Vector2.new(0, 0);
    u52.Position = UDim2.fromOffset(28, 44);
    u52.Size = UDim2.fromOffset(math.round(v58), (math.round(v59)));
    u52.Visible = true;
    u52.Parent = Frame;
    local u74 = {
        seq = 1,
        mode = "open",
        tween = nil,
        shadeTween = nil,
        destroyConn = nil,
        shell = v71,
        clip = Frame,
        origParent = Parent,
        origPosition = Position,
        origAnchor = AnchorPoint,
        origSize = Size,
        origBgTrans = BackgroundTransparency,
        rim = v63,
        origRimTrans = v68,
        fill = v72,
        origFillVisible = v69,
        hiddenStrokes = v70,
        fullSize = UDim2_fromOffset_ret,
        stripSize = UDim2.new(UDim2_fromOffset_ret.X.Scale, UDim2_fromOffset_ret.X.Offset, 0, math_clamp_ret)
    };

    if v73 and u53:IsA("GuiBase2d") then
        u74.resizeConn = u53:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 505
            -- upvalues: u2 (ref), u52 (copy), u74 (copy), getHostLocalSize (ref), u53 (copy), Size (copy)
            if u2[u52] ~= u74 then
                return;
            end;

            local v75 = getHostLocalSize(u53);
            u52.Size = UDim2.fromOffset(math.round(v75.X * Size.X.Scale + Size.X.Offset), (math.round(v75.Y * Size.Y.Scale + Size.Y.Offset)));
        end);
    end;

    u74.destroyConn = u52.Destroying:Once(function() -- Line: 515
        -- upvalues: u74 (copy), u2 (ref), u52 (copy)
        if u74.resizeConn then
            u74.resizeConn:Disconnect();
        end;

        if u74.tween then
            u74.tween:Cancel();
            u74.tween = nil;
        end;

        if u2[u52] == u74 then
            u2[u52] = nil;
        end;

        if u74.shell.Parent ~= nil then
            u74.shell:Destroy();
        end;
    end);
    u2[u52] = u74;

    return u74;
end;

function u1.Stop(p76: userdata) -- Line: 534
    -- upvalues: u2 (copy), restoreState (copy)
    local v77 = u2[p76];

    if v77 then
        v77.seq = v77.seq + 1;
        restoreState(p76, v77, false);
    end;
end;

function u1.IsAnimating(p78: userdata) -- Line: 543
    -- upvalues: u2 (copy)
    return u2[p78] ~= nil;
end;

function u1.DeferLayout(p79: userdata, p80: function) -- Line: 549
    -- upvalues: u2 (copy)
    local v81 = u2[p79];

    if not v81 then
        return false;
    end;

    if v81.mode == "open" then
        v81.afterLayout = p80;
    end;

    return true;
end;

function u1.Open(u82: userdata, p83: table?) -- Line: 557
    -- upvalues: u3 (copy), u4 (copy), GuiService (copy), u1 (copy), u2 (copy), mountShell (copy), tweenShade (copy), restoreState (copy), TweenService (copy)
    local u84 = p83 or {};
    local shade = u84.shade;
    local v85;

    if shade then
        v85 = u84.shadeAlpha;

        if v85 == nil then
            if u4[shade] and u3[shade] then
                v85 = u3[shade];
            elseif shade.BackgroundTransparency < 0.99 then
                u3[shade] = shade.BackgroundTransparency;
                v85 = shade.BackgroundTransparency;
            else
                v85 = u3[shade] or 0.56;
            end;
        else
            u3[shade] = v85;
        end;
    else
        v85 = nil;
    end;

    if GuiService.ReducedMotionEnabled then
        u1.Stop(u82);
        u82.Visible = true;

        if shade and v85 ~= nil then
            local _ = u1.SHADE_OPEN_INFO;

            if shade then
                local v86 = u4[shade];

                if v86 then
                    v86:Cancel();
                    u4[shade] = nil;
                end;

                shade.BackgroundTransparency = v85;
            end;
        end;

        if u84.onDone then
            u84.onDone();
        end;

        return;
    end;

    local u87 = u2[u82];

    if u87 then
        u87.seq = u87.seq + 1;

        if u87.tween then
            u87.tween:Cancel();
            u87.tween = nil;
        end;

        u87.mode = "open";
    else
        local Parent = u82.Parent;

        if not Parent then
            u82.Visible = true;

            if shade and v85 ~= nil then
                local _ = u1.SHADE_OPEN_INFO;

                if shade then
                    local v88 = u4[shade];

                    if v88 then
                        v88:Cancel();
                        u4[shade] = nil;
                    end;

                    shade.BackgroundTransparency = v85;
                end;
            end;

            if u84.onDone then
                u84.onDone();
            end;

            return;
        end;

        u82.Visible = true;
        u87 = mountShell(u82, Parent, u84.rim, u84.fill, u84.bottomInset, u84.minHeight);

        if not u87 then
            if shade and v85 ~= nil then
                tweenShade(shade, v85, u1.SHADE_OPEN_INFO, false);
            end;

            if u84.onDone then
                u84.onDone();
            end;

            return;
        end;

        u87.shell.Size = u87.stripSize;
    end;

    local seq = u87.seq;
    local v89 = u84.duration or u1.OPEN_DURATION;
    local v90;

    if v89 == u1.OPEN_DURATION then
        v90 = u1.OPEN_INFO;
    else
        v90 = TweenInfo.new(v89, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out);
    end;

    u87.clip.Interactable = true;

    if shade and v85 ~= nil then
        if shade.BackgroundTransparency < 0.99 and not u4[shade] then
            shade.BackgroundTransparency = 1;
        end;

        u87.shadeTween = tweenShade(shade, v85, u1.SHADE_OPEN_INFO, false);
    end;

    local u91 = false;

    local function finish() -- Line: 627
        -- upvalues: u91 (ref), u2 (ref), u82 (copy), u87 (ref), seq (copy), restoreState (ref), u84 (copy)
        if u91 or (u2[u82] ~= u87 or u87.seq ~= seq) then
            return;
        end;

        u91 = true;
        restoreState(u82, u87, false);

        if u87.afterLayout then
            u87.afterLayout();
        end;

        if u84.onDone then
            u84.onDone();
        end;
    end;

    local v92 = TweenService:Create(u87.shell, v90, {
        Size = u87.fullSize
    });
    u87.tween = v92;
    v92.Completed:Once(finish);
    v92:Play();
    task.delay(v89 + 0.35, finish);
end;

function u1.Close(u93: userdata, p94: table?, u95: function?) -- Line: 651
    -- upvalues: u4 (copy), u3 (copy), GuiService (copy), u1 (copy), u2 (copy), tweenShade (copy), mountShell (copy), restoreState (copy), TweenService (copy)
    local v96 = p94 or {};
    local shade = v96.shade;
    local u97 = v96.hideOnDone == nil and true or v96.hideOnDone;

    if shade and (not u4[shade] and shade.BackgroundTransparency < 0.99) then
        u3[shade] = shade.BackgroundTransparency;
    end;

    if GuiService.ReducedMotionEnabled then
        u1.Stop(u93);

        if u97 then
            u93.Visible = false;
        end;

        if shade then
            local _ = u1.SHADE_CLOSE_INFO;

            if shade then
                local v98 = u4[shade];

                if v98 then
                    v98:Cancel();
                    u4[shade] = nil;
                end;

                shade.BackgroundTransparency = 1;
            end;
        end;

        if u95 then
            u95();
        end;

        return;
    end;

    local u99 = u2[u93];

    if u99 then
        u99.seq = u99.seq + 1;

        if u99.tween then
            u99.tween:Cancel();
            u99.tween = nil;
        end;

        u99.mode = "close";
    else
        local Parent = u93.Parent;

        if not (Parent and u93.Visible) then
            if u97 then
                u93.Visible = false;
            end;

            if shade then
                tweenShade(shade, 1, u1.SHADE_CLOSE_INFO, false);
            end;

            if u95 then
                u95();
            end;

            return;
        end;

        u99 = mountShell(u93, Parent, v96.rim, v96.fill, v96.bottomInset, v96.minHeight);

        if not u99 then
            if u97 then
                u93.Visible = false;
            end;

            if shade then
                tweenShade(shade, 1, u1.SHADE_CLOSE_INFO, false);
            end;

            if u95 then
                u95();
            end;

            return;
        end;

        u99.mode = "close";
    end;

    local seq = u99.seq;
    local v100 = v96.duration or u1.CLOSE_DURATION;
    local v101;

    if v100 == u1.CLOSE_DURATION then
        v101 = u1.CLOSE_INFO;
    else
        v101 = TweenInfo.new(v100, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    end;

    u99.clip.Interactable = false;
    u99.afterLayout = nil;

    if shade then
        u99.shadeTween = tweenShade(shade, 1, u1.SHADE_CLOSE_INFO, false);
    end;

    local u102 = false;

    local function v103() -- Line: 729
        -- upvalues: u102 (ref), u2 (ref), u93 (copy), u99 (ref), seq (copy), restoreState (ref), u97 (copy), u95 (copy)
        if u102 or (u2[u93] ~= u99 or u99.seq ~= seq) then
            return;
        end;

        u102 = true;
        restoreState(u93, u99, u97);

        if u95 then
            u95();
        end;
    end;

    local v104 = TweenService:Create(u99.shell, v101, {
        Size = u99.stripSize
    });
    u99.tween = v104;
    v104.Completed:Once(v103);
    v104:Play();
    task.delay(v100 + 0.35, v103);
end;

return u1;