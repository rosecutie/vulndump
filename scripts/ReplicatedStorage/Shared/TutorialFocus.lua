-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local StarterGui = game:GetService("StarterGui");
local u1 = {};
local u2 = {
    FireflyTopia_HUD = true,
    GameHud = true,
    GameCallout = true,
    RiftRoomChip = true,
    VersionCorner = true,
    AdventureNotification = true,
    GloomAtticHud = true,
    GloomToast = true,
    AchievementToast = true
};
local u3 = { Enum.CoreGuiType.Chat, Enum.CoreGuiType.PlayerList, Enum.CoreGuiType.EmotesMenu };
local u4 = {
    InventoryDock = true
};
local LocalPlayer = Players.LocalPlayer;
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = {};
local u9 = false;

local function anyHolder() -- Line: 44
    -- upvalues: u5 (copy)
    return next(u5) ~= nil;
end;

local function playerGui() -- Line: 48
    -- upvalues: LocalPlayer (copy)
    local v10 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

    return v10;
end;

local function setCore(p11: boolean) -- Line: 52
    -- upvalues: u8 (ref), StarterGui (copy), u3 (copy)
    if not p11 then
        for _, v in ipairs(u3) do
            local success, result = pcall(StarterGui.GetCoreGuiEnabled, StarterGui, v);

            if success and (result and not table.find(u8, v)) then
                pcall(StarterGui.SetCoreGuiEnabled, StarterGui, v, false);
                table.insert(u8, v);
            end;
        end;

        return;
    end;

    for _, v in ipairs(u8) do
        pcall(StarterGui.SetCoreGuiEnabled, StarterGui, v, true);
    end;

    u8 = {};
end;

local function restoreAll() -- Line: 67
    -- upvalues: u7 (ref), u8 (ref), StarterGui (copy)
    for i in pairs(u7) do
        if i.Parent then
            i.Visible = true;
        end;
    end;

    u7 = {};

    for _, v in ipairs(u8) do
        pcall(StarterGui.SetCoreGuiEnabled, StarterGui, v, true);
    end;

    u8 = {};
end;

local function apply() -- Line: 75
    -- upvalues: LocalPlayer (copy), u5 (copy), u2 (copy), u4 (copy), u6 (copy), u7 (ref), setCore (copy)
    local v12 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v12 then
        return;
    end;

    local v13 = {};

    for _, v in pairs(u5) do
        local success, result = pcall(v);

        if success and typeof(result) == "table" then
            for _, v2 in ipairs(result) do
                if typeof(v2) == "Instance" and v2:IsA("GuiObject") then
                    table.insert(v13, v2);
                end;
            end;
        end;
    end;

    local v14 = {};

    for _, child in ipairs(v12:GetChildren()) do
        if child:IsA("ScreenGui") and u2[child.Name] then
            for _, child2 in ipairs(child:GetChildren()) do
                if child2:IsA("GuiObject") and not u4[child2.Name] then
                    local v15 = child2;
                    local v16 = false;

                    for _, v in pairs(u6) do
                        if v[v15.Name] then
                            v16 = true;
                        end;
                    end;

                    for _, v in ipairs(v13) do
                        if v == v15 or v:IsDescendantOf(v15) then
                            v16 = true;
                            break;
                        end;
                    end;

                    if not v16 then
                        v14[v15] = true;

                        if v15.Visible then
                            u7[v15] = true;
                            v15.Visible = false;
                        end;
                    end;
                end;
            end;
        end;
    end;

    for i in pairs(u7) do
        if not v14[i] then
            u7[i] = nil;

            if i.Parent then
                i.Visible = true;
            end;
        end;
    end;

    setCore(false);
end;

local function start() -- Line: 120
    -- upvalues: u9 (ref), RunService (copy), u5 (copy), apply (copy)
    if u9 then
        return;
    end;

    u9 = true;
    RunService:BindToRenderStep("TutorialFocus", Enum.RenderPriority.Last.Value, function() -- Line: 124
        -- upvalues: u5 (ref), apply (ref)
        if next(u5) ~= nil then
            apply();
        end;
    end);
end;

function u1.Hold(p17: string, p18: function?, p19: table?) -- Line: 132
    -- upvalues: u5 (copy), u6 (copy), u9 (ref), RunService (copy), apply (copy)
    u5[p17] = p18 or function() -- Line: 133
        return {};
    end;
    local v20 = {};

    for _, v in ipairs(p19 or {}) do
        v20[v] = true;
    end;

    u6[p17] = v20;

    if not u9 then
        u9 = true;
        RunService:BindToRenderStep("TutorialFocus", Enum.RenderPriority.Last.Value, function() -- Line: 124
            -- upvalues: u5 (ref), apply (ref)
            if next(u5) ~= nil then
                apply();
            end;
        end);
    end;

    apply();
end;

function u1.Release(p21: string) -- Line: 141
    -- upvalues: u5 (copy), u6 (copy), restoreAll (copy)
    if u5[p21] == nil then
        return;
    end;

    u5[p21] = nil;
    u6[p21] = nil;

    if next(u5) == nil then
        restoreAll();
    end;
end;

function u1.Holding(p22: string) -- Line: 148
    -- upvalues: u5 (copy)
    return u5[p22] ~= nil;
end;

function u1.RectOf(p23: userdata, p24: number?) -- Line: 153
    -- upvalues: GuiService (copy)
    local v25 = p23;

    while p23 do
        if p23:IsA("GuiObject") and not p23.Visible then
            return nil;
        end;

        if p23:IsA("LayerCollector") then
            if not p23.Enabled then
                return nil;
            end;

            break;
        end;

        p23 = p23.Parent;
    end;

    local AbsoluteSize = v25.AbsoluteSize;

    if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
        return nil;
    end;

    local v26 = p24 or 0;
    local v27 = v25:FindFirstAncestorWhichIsA("BillboardGui");

    if not v27 then
        if not v25:FindFirstAncestorWhichIsA("ScreenGui") then
            return nil;
        end;

        local v28 = v25.AbsolutePosition + GuiService:GetGuiInset();

        return {
            x0 = v28.X - v26,
            y0 = v28.Y - v26,
            x1 = v28.X + AbsoluteSize.X + v26,
            y1 = v28.Y + AbsoluteSize.Y + v26
        };
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v29 = v27.Adornee or v27.Parent;
    local v30;

    if v29 and v29:IsA("Attachment") then
        v30 = v29.WorldPosition;
    elseif v29 and v29:IsA("BasePart") then
        v30 = v29.Position;
    else
        v30 = nil;
    end;

    if not (v30 and workspace_CurrentCamera) then
        return nil;
    end;

    local v31, v32 = workspace_CurrentCamera:WorldToViewportPoint(v30 + v27.StudsOffsetWorldSpace);

    if not v32 then
        return nil;
    end;

    local AbsoluteSize2 = v27.AbsoluteSize;
    local v33 = v31.X - AbsoluteSize2.X / 2 - v27.SizeOffset.X * AbsoluteSize2.X;
    local v34 = v31.Y - AbsoluteSize2.Y / 2 - v27.SizeOffset.Y * AbsoluteSize2.Y;
    local v35 = v25.AbsolutePosition - v27.AbsolutePosition;

    return {
        x0 = v33 + v35.X - v26,
        y0 = v34 + v35.Y - v26,
        x1 = v33 + v35.X + AbsoluteSize.X + v26,
        y1 = v34 + v35.Y + AbsoluteSize.Y + v26
    };
end;

local function drawsSomething(p36: userdata) -- Line: 195
    return (p36:IsA("TextLabel") or (p36:IsA("TextButton") or p36:IsA("TextBox"))) and (p36.Text ~= "" and p36.TextTransparency < 0.95) and true or ((p36:IsA("ImageLabel") or p36:IsA("ImageButton")) and (p36.Image ~= "" and p36.ImageTransparency < 0.95) and true or p36.BackgroundTransparency < 0.95);
end;

local u37 = nil;

local function panels(p38: userdata?, p39) -- Line: 212
    -- upvalues: u37 (ref), LocalPlayer (copy), u1 (copy), drawsSomething (copy)
    local v40 = u37;

    if v40 and (v40.own == p38 and os.clock() - v40.at < 0.25) then
        return v40.rects;
    end;

    local u41 = {};
    local v42 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v42 then
        return u41;
    end;

    local u43 = p39.X * p39.Y;

    local function consider(p44: userdata, p45: number) -- Line: 219
        -- upvalues: u1 (ref), u43 (copy), drawsSomething (ref), u41 (copy), consider (copy)
        local v46 = u1.RectOf(p44, 6);

        if not v46 then
            return;
        end;

        if (v46.x1 - v46.x0) * (v46.y1 - v46.y0) < u43 * 0.7 and drawsSomething(p44) then
            table.insert(u41, v46);

            return;
        end;

        if p45 >= 4 then
            return;
        end;

        for _, child in ipairs(p44:GetChildren()) do
            if child:IsA("GuiObject") then
                consider(child, p45 + 1);
            end;
        end;
    end;

    for _, child in ipairs(v42:GetChildren()) do
        if child:IsA("ScreenGui") and (child.Enabled and child ~= p38) then
            for _, child2 in ipairs(child:GetChildren()) do
                if child2:IsA("GuiObject") then
                    consider(child2, 0);
                end;
            end;
        end;
    end;

    u37 = {
        at = os.clock(),
        own = p38,
        rects = u41
    };

    return u41;
end;

function u1.Place(p47: userdata, p48: table?) -- Line: 246
    -- upvalues: GuiService (copy), panels (copy)
    local v49 = p47:FindFirstAncestorWhichIsA("ScreenGui");

    if not v49 then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v50;

    if workspace_CurrentCamera then
        v50 = workspace_CurrentCamera.ViewportSize;
    else
        v50 = v49.AbsoluteSize;
    end;

    local X = p47.AbsoluteSize.X;
    local Y = p47.AbsoluteSize.Y;
    local v51 = GuiService:GetGuiInset().Y + 12;
    local v52 = {
        Vector2.new(v50.X - X - 12, v51),
        Vector2.new(12, v51),
        Vector2.new(math.round((v50.X - X) / 2), v51),
        Vector2.new(12, v50.Y - Y - 12),
        Vector2.new(v50.X - X - 12, v50.Y - Y - 12)
    };
    local table_clone_ret = table.clone((panels(v49, v50)));

    for _, v in ipairs(p48 or {}) do
        table.insert(table_clone_ret, v);
    end;

    local v53 = v52[1];
    local v54 = (1 / 0);

    for _, v in ipairs(v52) do
        local v55 = v;
        local v56 = 0;

        for _, v2 in ipairs(table_clone_ret) do
            local v57 = math.min(v55.X + X, v2.x1) - math.max(v55.X, v2.x0);
            local math_max_ret = math.max(0, v57);
            local v58 = math.min(v55.Y + Y, v2.y1) - math.max(v55.Y, v2.y0);
            v56 = v56 + math_max_ret * math.max(0, v58);
        end;

        if v56 < v54 then
            if v56 == 0 then
                v53 = v55;
                break;
            end;

            v53 = v55;
            v54 = v56;
        end;
    end;

    local Vector2_new = Vector2.new;
    local X2 = v53.X;
    local math_max_ret = math.max(12, v50.X - X - 12);
    local math_clamp_ret = math.clamp(X2, 12, math_max_ret);
    local Y2 = v53.Y;
    local math_max_ret2 = math.max(v51, v50.Y - Y - 12);
    local v59 = Vector2_new(math_clamp_ret, (math.clamp(Y2, v51, math_max_ret2)));
    local Parent = p47.Parent;
    local v60 = Parent.AbsolutePosition + GuiService:GetGuiInset();
    local v61 = 1;

    while Parent do
        local v62 = Parent:FindFirstChildOfClass("UIScale");

        if v62 then
            v61 = v61 * v62.Scale;
        end;

        if Parent == v49 then
            break;
        end;

        Parent = Parent.Parent;
    end;

    local v63 = v61 <= 0 and 1 or v61;
    p47.AnchorPoint = Vector2.zero;
    p47.Position = UDim2.fromOffset(math.floor((v59.X - v60.X) / v63), (math.floor((v59.Y - v60.Y) / v63)));
end;

return u1;