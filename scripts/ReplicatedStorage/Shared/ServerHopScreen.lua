-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local StarlightChrome = require(script.Parent.StarlightChrome);
local WorldLoadingView = require(script.Parent.WorldLoadingView);
local WorldNames = require(script.Parent.WorldNames);
local u1 = {
    NAME = "ServerHopCover"
};
local u2 = nil;

local function viewportSize(p3: userdata?) -- Line: 59
    -- upvalues: Players (copy), u1 (copy)
    if p3 and (p3.AbsoluteSize.X > 1 and p3.AbsoluteSize.Y > 1) then
        return p3.AbsoluteSize;
    end;

    local v4 = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v4 then
        for _, v in ipairs({ "WorldMenuGui", "FireflyTopia_HUD", u1.NAME }) do
            local v5 = v4:FindFirstChild(v);

            if v5 and (v5:IsA("ScreenGui") and (v5.AbsoluteSize.X > 1 and v5.AbsoluteSize.Y > 1)) then
                return v5.AbsoluteSize;
            end;
        end;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X > 1 and workspace_CurrentCamera.ViewportSize.Y > 1) then
        return workspace_CurrentCamera.ViewportSize;
    end;

    return Vector2.new(1280, 720);
end;

local function writeAttributes(p6: userdata, p7: string?, p8: any) -- Line: 79
    -- upvalues: WorldNames (copy)
    if typeof(p7) == "string" and p7 ~= "" then
        p6:SetAttribute("HopWorld", WorldNames.Display(p7));
    end;

    if typeof(p8.tipIndex) == "number" then
        p6:SetAttribute("HopTipIndex", p8.tipIndex);
    end;

    p6:SetAttribute("HopProgress", p8.shown);

    if typeof(p8.playerName) == "string" and p8.playerName ~= "" then
        p6:SetAttribute("HopPlayerName", p8.playerName);
    end;

    p6:SetAttribute("HopStage", p8.stage);
end;

local function playStarlightSweep(p9: userdata) -- Line: 94
    -- upvalues: GuiService (copy), StarlightChrome (copy), TweenService (copy)
    if GuiService.ReducedMotionEnabled then
        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "StarlightSweep";
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BackgroundTransparency = 0.72;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 20;
    Frame.Parent = p9;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 16;
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, StarlightChrome.EMERALD), ColorSequenceKeypoint.new(0.5, StarlightChrome.GOLD_BRIGHT), ColorSequenceKeypoint.new(1, StarlightChrome.FROST) });
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.36, 1),
        NumberSequenceKeypoint.new(0.5, 0.35),
        NumberSequenceKeypoint.new(0.64, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Offset = Vector2.new(-1.1, 0);
    UIGradient.Parent = Frame;
    local v10 = TweenService:Create(UIGradient, TweenInfo.new(0.58, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Offset = Vector2.new(1.1, 0)
    });
    local v11 = TweenService:Create(Frame, TweenInfo.new(0.58, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        BackgroundTransparency = 1
    });
    v10.Completed:Once(function() -- Line: 132
        -- upvalues: Frame (copy)
        if Frame.Parent then
            Frame:Destroy();
        end;
    end);
    v10:Play();
    v11:Play();
end;

local function createLiveCover(p12: string?, p13: table?) -- Line: 139
    -- upvalues: WorldLoadingView (copy), u1 (copy), viewportSize (copy), writeAttributes (copy), RunService (copy), u2 (ref)
    local v14 = p13 or {};
    local v15;

    if v14.fromView then
        v15 = WorldLoadingView.snapshot(v14.fromView);
    else
        v15 = nil;
    end;

    local v16 = v14.caption or "Switching servers";
    local tipIndex = v14.tipIndex;

    if not tipIndex then
        if v15 then
            tipIndex = v15.tipIndex;
        else
            tipIndex = nil;
        end;
    end;

    local playerName = v14.playerName;

    if not playerName then
        if v15 then
            playerName = v15.playerName;
        else
            playerName = nil;
        end;
    end;

    local v17 = v14.progress or ((not v15 or typeof(v15.progress) ~= "number") and 0.16 or math.max(v15.progress, 0.16));
    local math_clamp_ret = math.clamp(v17, 0.06, 0.92);
    local v18 = v14.stage or "Preparing server transfer...";
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = u1.NAME;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.ClipToDeviceSafeArea = false;
    ScreenGui.DisplayOrder = 1000;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Fade";
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
    CanvasGroup.Position = UDim2.fromScale(0.5, 0.5);
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.GroupTransparency = 0;
    CanvasGroup.Parent = ScreenGui;
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "HopScale";
    UIScale.Scale = 1;
    UIScale.Parent = CanvasGroup;
    local v19 = WorldLoadingView.new(ScreenGui);
    v19.root.Parent = CanvasGroup;
    v19.root.Visible = true;
    v19.root.BackgroundTransparency = 0;
    v19.backdrop.Visible = true;
    local v20 = viewportSize(ScreenGui);
    WorldLoadingView.layout(v19, v20);
    WorldLoadingView.continueFrom(v19, p12, v16, {
        tipIndex = tipIndex,
        progress = math_clamp_ret,
        stage = v18,
        playerName = playerName
    });
    WorldLoadingView.set(v19, true);
    writeAttributes(ScreenGui, p12, v19);
    local u21 = nil;
    local u22 = {
        creepRate = 0.085,
        conn = nil,
        sizeConn = nil,
        gui = ScreenGui,
        fade = CanvasGroup,
        fadeScale = UIScale,
        view = v19,
        creepCeiling = v14.creepTo or 0.38,
        creepStage = v18
    };
    u21 = RunService.PreRender:Connect(function(p23) -- Line: 208
        -- upvalues: ScreenGui (copy), u1 (ref), u21 (ref), u22 (ref), WorldLoadingView (ref)
        if not ScreenGui.Parent or ScreenGui.Name ~= u1.NAME then
            u21:Disconnect();

            return;
        end;

        if u22.view.target < u22.creepCeiling then
            local v24 = u22.creepCeiling - u22.view.target;
            local v25 = math.max(0.015, v24 * 1.4) * p23 * (u22.creepRate / 0.085);
            local math_min_ret = math.min(v24, v25);
            WorldLoadingView.report(u22.view, u22.view.target + math_min_ret, u22.creepStage);
        end;

        WorldLoadingView.step(u22.view, p23);
        ScreenGui:SetAttribute("HopProgress", u22.view.shown);

        if typeof(u22.view.tipIndex) == "number" then
            ScreenGui:SetAttribute("HopTipIndex", u22.view.tipIndex);
        end;
    end);
    local u26 = ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 225
        -- upvalues: ScreenGui (copy), WorldLoadingView (ref), u22 (ref), viewportSize (ref)
        if ScreenGui.Parent then
            WorldLoadingView.layout(u22.view, viewportSize(ScreenGui));
        end;
    end);
    u22.conn = u21;
    u22.sizeConn = u26;
    ScreenGui.Destroying:Once(function() -- Line: 234
        -- upvalues: u21 (ref), u26 (ref), u2 (ref), u22 (ref)
        if u21.Connected then
            u21:Disconnect();
        end;

        if u26.Connected then
            u26:Disconnect();
        end;

        if u2 == u22 then
            u2 = nil;
        end;
    end);

    return u22;
end;

local function cloneForTeleport(p27: table, p28: string?) -- Line: 244
    -- upvalues: WorldLoadingView (copy), viewportSize (copy), writeAttributes (copy), u1 (copy)
    local shown = p27.view.shown;
    local target = p27.view.target;
    local stage = p27.view.stage;
    local GroupTransparency = p27.fade.GroupTransparency;
    local Scale = p27.fadeScale.Scale;
    local GroupTransparency2 = p27.view.card.GroupTransparency;
    p27.fade.GroupTransparency = 0;
    p27.fadeScale.Scale = 1;
    p27.view.card.GroupTransparency = 0;
    WorldLoadingView.layout(p27.view, viewportSize(p27.gui));
    WorldLoadingView.setProgressImmediate(p27.view, math.max(shown, 0.36), "Traveling to world server...");
    WorldLoadingView.flush(p27.view);
    writeAttributes(p27.gui, p28, p27.view);
    local v29 = p27.gui:Clone();
    v29.Name = u1.NAME;
    v29.DisplayOrder = 1000;
    p27.fade.GroupTransparency = GroupTransparency;
    p27.fadeScale.Scale = Scale;
    p27.view.card.GroupTransparency = GroupTransparency2;
    WorldLoadingView.setProgressImmediate(p27.view, shown, stage);
    p27.view.target = target;
    writeAttributes(p27.gui, p28, p27.view);

    return v29;
end;

function u1.Build(p30: string?) -- Line: 280
    -- upvalues: createLiveCover (copy)
    local v31 = createLiveCover(p30, {
        progress = 0.36,
        stage = "Traveling to world server..."
    });

    if v31.conn.Connected then
        v31.conn:Disconnect();
    end;

    if v31.sizeConn.Connected then
        v31.sizeConn:Disconnect();
    end;

    return v31.gui;
end;

function u1.Current() -- Line: 288
    -- upvalues: Players (copy), u1 (copy)
    local v32 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v32 then
        v32 = v32:FindFirstChild(u1.NAME);
    end;

    if v32 and v32:IsA("ScreenGui") then
        return v32;
    end;

    return nil;
end;

function u1.Cover(p33: string?, p34: table?) -- Line: 296
    -- upvalues: Players (copy), u2 (ref), u1 (copy), WorldLoadingView (copy), cloneForTeleport (copy), createLiveCover (copy), GuiService (copy), viewportSize (copy), playStarlightSweep (copy), TweenService (copy)
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    local v35 = p34 or {};

    if u2 and (u2.gui.Parent == PlayerGui and u2.gui.Name == u1.NAME) then
        if typeof(p33) == "string" and p33 ~= "" then
            WorldLoadingView.name(u2.view, p33);
        end;

        if v35.playerName then
            WorldLoadingView.setPlayerName(u2.view, v35.playerName);
        end;

        u2.creepCeiling = math.max(u2.creepCeiling, v35.creepTo or 0.42);
        u2.creepStage = v35.stage or "Traveling to world server...";
        WorldLoadingView.report(u2.view, math.max(u2.view.target, 0.24), u2.creepStage);

        return u2.gui, cloneForTeleport(u2, p33);
    end;

    local v36 = u1.Current();

    if v36 then
        v36:SetAttribute("HopAdopted", true);
        v36:Destroy();
    end;

    local u37 = createLiveCover(p33, {
        seamless = v35.seamless,
        fromView = v35.fromView,
        playerName = v35.playerName,
        caption = v35.caption or "Switching servers",
        progress = v35.progress,
        stage = v35.stage or "Preparing server transfer...",
        tipIndex = v35.tipIndex,
        creepTo = v35.creepTo or 0.4
    });
    u2 = u37;
    local v38 = cloneForTeleport(u37, p33);
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;

    if v35.seamless or ReducedMotionEnabled then
        u37.fade.GroupTransparency = 0;
        u37.fadeScale.Scale = 1;
        u37.gui.Parent = PlayerGui;
        WorldLoadingView.layout(u37.view, viewportSize(u37.gui));
        task.defer(function() -- Line: 341
            -- upvalues: u37 (copy), WorldLoadingView (ref), viewportSize (ref)
            if u37.gui.Parent then
                WorldLoadingView.layout(u37.view, viewportSize(u37.gui));
            end;
        end);

        if not ReducedMotionEnabled then
            playStarlightSweep(u37.fade);
        end;
    else
        u37.fade.GroupTransparency = 1;
        u37.fadeScale.Scale = 1.03;
        u37.gui.Parent = PlayerGui;
        WorldLoadingView.layout(u37.view, viewportSize(u37.gui));
        task.defer(function() -- Line: 352
            -- upvalues: u37 (copy), WorldLoadingView (ref), viewportSize (ref)
            if u37.gui.Parent then
                WorldLoadingView.layout(u37.view, viewportSize(u37.gui));
            end;
        end);
        local TweenInfo_new_ret = TweenInfo.new(0.28, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        TweenService:Create(u37.fade, TweenInfo_new_ret, {
            GroupTransparency = 0
        }):Play();
        TweenService:Create(u37.fadeScale, TweenInfo_new_ret, {
            Scale = 1
        }):Play();
        playStarlightSweep(u37.fade);
    end;

    u37.creepStage = "Traveling to world server...";
    WorldLoadingView.report(u37.view, math.max(u37.view.shown, 0.22), "Preparing server transfer...");
    task.delay(0.26, function() -- Line: 364
        -- upvalues: u2 (ref), u37 (copy), WorldLoadingView (ref)
        if u2 == u37 and u37.gui.Parent then
            WorldLoadingView.report(u37.view, math.max(u37.view.target, 0.36), "Traveling to world server...");
        end;
    end);

    return u37.gui, v38;
end;

function u1.Adopt(p39: string?, p40: string?) -- Line: 376
    -- upvalues: Players (copy), u1 (copy), u2 (ref), WorldLoadingView (copy), createLiveCover (copy), GuiService (copy), viewportSize (copy), TweenService (copy)
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    local u41 = u1.Current();

    if u2 and u2.gui == u41 then
        if typeof(p39) == "string" and p39 ~= "" then
            WorldLoadingView.name(u2.view, p39);
        end;

        if typeof(p40) == "string" and p40 ~= "" then
            WorldLoadingView.setPlayerName(u2.view, p40);
        end;

        return u2.gui;
    end;

    local v42 = nil;
    local v43 = 0.48;
    local v44, v45, v46;

    if u41 then
        local Attribute = u41:GetAttribute("HopTipIndex");

        if typeof(Attribute) == "number" then
            v42 = math.floor(Attribute);
        end;

        local Attribute2 = u41:GetAttribute("HopProgress");

        if typeof(Attribute2) == "number" then
            v43 = math.clamp(Attribute2, 0.4, 0.72);
        end;

        v44 = u41:GetAttribute("HopPlayerName");

        if p40 and p40 ~= "" or typeof(v44) ~= "string" then
            v44 = p40;
        elseif v44 == "" then
            v44 = p40;
        end;

        v45 = u41:GetAttribute("HopWorld");

        if p39 and p39 ~= "" or typeof(v45) ~= "string" then
            v45 = p39;
        elseif v45 == "" then
            v45 = p39;
        end;

        v46 = u41:GetAttribute("HopFallbackCover") == true;
        u41:SetAttribute("HopAdopted", true);
    else
        v44 = p40;
        v45 = p39;
        v46 = false;
    end;

    local u47 = createLiveCover(v45, {
        caption = "Switching servers",
        stage = "Verifying your FireflyID...",
        creepTo = 0.62,
        playerName = v44,
        tipIndex = v42,
        progress = v43
    });
    u2 = u47;

    if u41 then
        if v46 and not GuiService.ReducedMotionEnabled then
            u47.gui.DisplayOrder = 1001;
            u47.fade.GroupTransparency = 1;
            u47.gui.Parent = PlayerGui;
            WorldLoadingView.layout(u47.view, viewportSize(u47.gui));
            task.defer(function() -- Line: 430
                -- upvalues: u47 (copy), WorldLoadingView (ref), viewportSize (ref)
                if u47.gui.Parent then
                    WorldLoadingView.layout(u47.view, viewportSize(u47.gui));
                end;
            end);
            local v48 = TweenService:Create(u47.fade, TweenInfo.new(0.24, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                GroupTransparency = 0
            });
            v48.Completed:Once(function() -- Line: 438
                -- upvalues: u41 (copy), u47 (copy)
                if u41.Parent then
                    u41:Destroy();
                end;

                if u47.gui.Parent then
                    u47.gui.DisplayOrder = 1000;
                end;
            end);
            v48:Play();
        else
            u47.gui.DisplayOrder = 1001;
            u47.gui.Parent = PlayerGui;
            WorldLoadingView.layout(u47.view, viewportSize(u47.gui));
            task.defer(function() -- Line: 448
                -- upvalues: u47 (copy), WorldLoadingView (ref), viewportSize (ref)
                if u47.gui.Parent then
                    WorldLoadingView.layout(u47.view, viewportSize(u47.gui));
                end;
            end);
            u41.Name = u1.NAME .. "Adopted";
            u41:Destroy();
            u47.gui.DisplayOrder = 1000;
        end;
    else
        u47.gui.Parent = PlayerGui;
        WorldLoadingView.layout(u47.view, viewportSize(u47.gui));
        task.defer(function() -- Line: 458
            -- upvalues: u47 (copy), WorldLoadingView (ref), viewportSize (ref)
            if u47.gui.Parent then
                WorldLoadingView.layout(u47.view, viewportSize(u47.gui));
            end;
        end);
    end;

    return u47.gui;
end;

function u1.Update(p49: number, p50: string, p51: string?) -- Line: 467
    -- upvalues: u2 (ref), WorldLoadingView (copy), WorldNames (copy)
    if not (u2 and u2.gui.Parent) then
        return;
    end;

    if typeof(p51) == "string" and p51 ~= "" then
        WorldLoadingView.name(u2.view, p51);
        u2.gui:SetAttribute("HopWorld", WorldNames.Display(p51));
    end;

    u2.creepStage = p50;
    local creepCeiling = u2.creepCeiling;
    local math_clamp_ret = math.clamp(p49 + 0.08, 0, 0.82);
    u2.creepCeiling = math.max(creepCeiling, math_clamp_ret);
    WorldLoadingView.report(u2.view, p49, p50);
end;

function u1.SetPlayerName(p52: string?) -- Line: 479
    -- upvalues: u2 (ref), WorldLoadingView (copy)
    if not (u2 and u2.gui.Parent) then
        return;
    end;

    WorldLoadingView.setPlayerName(u2.view, p52);

    if typeof(p52) == "string" and p52 ~= "" then
        u2.gui:SetAttribute("HopPlayerName", p52);
    end;
end;

function u1.Snapshot() -- Line: 489
    -- upvalues: u2 (ref), WorldLoadingView (copy), u1 (copy)
    if u2 and u2.gui.Parent then
        return WorldLoadingView.snapshot(u2.view);
    end;

    local v53 = u1.Current();

    if not v53 then
        return {
            progress = 0.52,
            stage = "Preparing world..."
        };
    end;

    local Attribute = v53:GetAttribute("HopTipIndex");
    local Attribute2 = v53:GetAttribute("HopProgress");
    local Attribute3 = v53:GetAttribute("HopPlayerName");
    local Attribute4 = v53:GetAttribute("HopStage");
    local v54 = {};
    local v55;

    if typeof(Attribute) == "number" then
        v55 = math.floor(Attribute);
    else
        v55 = nil;
    end;

    v54.tipIndex = v55;
    v54.progress = typeof(Attribute2) ~= "number" and 0.52 or Attribute2;
    v54.stage = typeof(Attribute4) ~= "string" and "Preparing world..." or Attribute4;

    if typeof(Attribute3) ~= "string" then
        Attribute3 = nil;
    end;

    v54.playerName = Attribute3;

    return v54;
end;

function u1.Release(p56: boolean?) -- Line: 512
    -- upvalues: u2 (ref), u1 (copy), GuiService (copy), TweenService (copy)
    local v57 = u2;
    u2 = nil;
    local u58;

    if v57 and v57.gui.Parent then
        u58 = v57.gui;
    else
        u58 = u1.Current();
    end;

    if not u58 then
        return;
    end;

    u58:SetAttribute("HopAdopted", true);
    u58.Name = u1.NAME .. "Leaving";

    if v57 then
        if v57.conn.Connected then
            v57.conn:Disconnect();
        end;

        if v57.sizeConn.Connected then
            v57.sizeConn:Disconnect();
        end;
    end;

    if GuiService.ReducedMotionEnabled then
        u58:Destroy();

        return;
    end;

    local Fade = u58:FindFirstChild("Fade");

    if not (Fade and Fade:IsA("CanvasGroup")) then
        u58:Destroy();

        return;
    end;

    local TweenInfo_new_ret = TweenInfo.new(p56 and 0.14 or 0.36, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    local v59 = TweenService:Create(Fade, TweenInfo_new_ret, {
        GroupTransparency = 1
    });
    local v60 = not p56 and Fade:FindFirstChildOfClass("UIScale");

    if v60 then
        TweenService:Create(v60, TweenInfo_new_ret, {
            Scale = 1.02
        }):Play();
    end;

    v59.Completed:Once(function() -- Line: 541
        -- upvalues: u58 (copy)
        if u58.Parent then
            u58:Destroy();
        end;
    end);
    v59:Play();
end;

return u1;