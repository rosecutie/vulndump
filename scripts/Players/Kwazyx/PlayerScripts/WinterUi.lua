-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local WinterSeason = require(Shared:WaitForChild("WinterSeason"));
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local u1 = AssetImages.Get("gui_box.png");
local u2 = AssetImages.Get("snowflake.png");
local CAP_RISE = WinterSeason.CAP_RISE;
local Vector2_new_ret = Vector2.new(150, 70);
local Vector2_new_ret2 = Vector2.new(280, 160);
local CAP_NAME = WinterSeason.CAP_NAME;
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = setmetatable({}, {
    __mode = "k"
});
local u5 = {};
local u6 = {};
local u7 = {};
local Random_new_ret = Random.new();

local function isImage(p8: userdata) -- Line: 45
    return p8:IsA("ImageLabel") or p8:IsA("ImageButton");
end;

local function optedIn(p9: userdata) -- Line: 50
    return p9:GetAttribute("WinterCap") == true;
end;

local function isBox(p10: userdata) -- Line: 54
    -- upvalues: u1 (copy)
    if p10:GetAttribute("WinterCap") == false then
        return false;
    end;

    local v11 = (p10:IsA("ImageLabel") or p10:IsA("ImageButton")) and (p10.Image == u1 and true or p10:GetAttribute("WinterCap") == true);

    return v11;
end;

local function inScreen(p12: userdata) -- Line: 59
    local v13 = p12:FindFirstAncestorWhichIsA("LayerCollector");
    local v14;

    if v13 == nil then
        v14 = false;
    else
        v14 = v13:IsA("ScreenGui");
    end;

    return v14;
end;

local function insideCapped(p15: userdata) -- Line: 66
    -- upvalues: u3 (copy)
    local AbsolutePosition = p15.AbsolutePosition;
    local AbsoluteSize = p15.AbsoluteSize;
    local v16 = p15:FindFirstAncestorWhichIsA("LayerCollector");

    for i in pairs(u3) do
        if i ~= p15 and (i.Parent and i:FindFirstAncestorWhichIsA("LayerCollector") == v16) then
            local AbsolutePosition2 = i.AbsolutePosition;
            local AbsoluteSize2 = i.AbsoluteSize;

            if AbsolutePosition.X >= AbsolutePosition2.X - 2 and (AbsolutePosition.Y >= AbsolutePosition2.Y - 2 and (AbsolutePosition.X + AbsoluteSize.X <= AbsolutePosition2.X + AbsoluteSize2.X + 2 and AbsolutePosition.Y + AbsoluteSize.Y <= AbsolutePosition2.Y + AbsoluteSize2.Y + 2)) then
                return true;
            end;

            if i:IsAncestorOf(p15) then
                return true;
            end;
        end;
    end;

    return false;
end;

local function pixel(p17: userdata, p18: string, p19: string) -- Line: 82
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p18;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = p19;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Parent = p17;

    return ImageLabel;
end;

local function snowScale(p20: userdata) -- Line: 94
    -- upvalues: Vector2_new_ret (copy)
    if p20:GetAttribute("WinterCap") == true and p20.AbsoluteSize.Y < Vector2_new_ret.Y then
        local math_round_ret = math.round(p20.SliceScale or 1);

        return math.max(1, math_round_ret);
    end;

    local math_round_ret = math.round(p20.SliceScale or 1);

    return math.max(2, math_round_ret);
end;

local function riseOf(p21: userdata, p22: number) -- Line: 101
    -- upvalues: CAP_RISE (copy)
    local v23 = CAP_RISE * p22;
    local v24 = p21:FindFirstAncestorWhichIsA("CanvasGroup");

    if v24 then
        v23 = math.clamp(p21.AbsolutePosition.Y - v24.AbsolutePosition.Y, 0, v23);
    end;

    return v23;
end;

local function addCap(p25: userdata) -- Line: 108
    -- upvalues: Vector2_new_ret (copy), WinterSeason (copy), CAP_RISE (copy)
    local v26;

    if p25:GetAttribute("WinterCap") == true and p25.AbsoluteSize.Y < Vector2_new_ret.Y then
        local math_round_ret = math.round(p25.SliceScale or 1);
        v26 = math.max(1, math_round_ret);
    else
        local math_round_ret = math.round(p25.SliceScale or 1);
        v26 = math.max(2, math_round_ret);
    end;

    local v27 = p25.SliceScale or 1;
    local ImageRectSize = p25.ImageRectSize;
    local v28 = ImageRectSize.X > 0 and ImageRectSize.X <= 30 and 1 or 3;
    local ChatFill = p25:FindFirstChild("ChatFill");
    local v29;

    if ChatFill and ChatFill:IsA("GuiObject") then
        v29 = math.max(3, ChatFill.ZIndex + 1);
    else
        v29 = nil;
    end;

    local SnowCap = WinterSeason.SnowCap;
    local v30 = CAP_RISE * v26;
    local v31 = p25:FindFirstAncestorWhichIsA("CanvasGroup");

    if v31 then
        v30 = math.clamp(p25.AbsolutePosition.Y - v31.AbsolutePosition.Y, 0, v30);
    end;

    SnowCap(p25, v26, v30, v28 * v27, v29);
end;

local function addSnow(p32: userdata) -- Line: 124
    -- upvalues: Vector2_new_ret (copy), Random_new_ret (copy), u2 (copy), PlayerGui (copy), u5 (copy)
    local v33 = p32:FindFirstAncestorWhichIsA("ScreenGui");
    local v34 = p32.SliceScale or 1;
    local v35;

    if p32:GetAttribute("WinterCap") == true and p32.AbsoluteSize.Y < Vector2_new_ret.Y then
        local math_round_ret = math.round(p32.SliceScale or 1);
        v35 = math.max(1, math_round_ret);
    else
        local math_round_ret = math.round(p32.SliceScale or 1);
        v35 = math.max(2, math_round_ret);
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "WinterSnowfall";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = v33.DisplayOrder + 1;
    ScreenGui.IgnoreGuiInset = v33.IgnoreGuiInset;
    ScreenGui.ScreenInsets = v33.ScreenInsets;
    ScreenGui.Enabled = false;
    local Frame = Instance.new("Frame");
    Frame.Name = "Area";
    Frame.BackgroundTransparency = 1;
    Frame.ClipsDescendants = true;
    Frame.Active = false;
    Frame.Parent = ScreenGui;
    local v36 = {};

    for i = 1, 6 do
        local v37 = (Random_new_ret:NextNumber() < 0.35 and 7 or 5) * v35;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Flake";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = u2;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Parent = Frame;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(v37, v37);
        local v38 = {
            label = ImageLabel,
            x = Random_new_ret:NextNumber(0.04, 0.96),
            y = Random_new_ret:NextNumber(-0.1, 1),
            speed = Random_new_ret:NextNumber(0.045, 0.09),
            sway = Random_new_ret:NextNumber(0.008, 0.02),
            phase = Random_new_ret:NextNumber(0, 6.283185307179586),
            alpha = Random_new_ret:NextNumber(0.45, 0.65)
        };
        table.insert(v36, v38);
        local _ = i;
    end;

    ScreenGui.Parent = PlayerGui;
    table.insert(u5, {
        fade = -1,
        box = p32,
        screen = ScreenGui,
        frame = Frame,
        flakes = v36,
        inset = 8 * v34,
        shadow = 11 * v34
    });
end;

local function shown(p39: userdata) -- Line: 163
    local v40 = 0;

    while p39 and not p39:IsA("LayerCollector") do
        if p39:IsA("GuiObject") and not p39.Visible then
            return 1;
        end;

        if p39:IsA("CanvasGroup") then
            v40 = 1 - (1 - v40) * (1 - p39.GroupTransparency);
        end;

        p39 = p39.Parent;
    end;

    return not (p39 and p39.Enabled) and 1 or v40;
end;

local function consider(u41: userdata) -- Line: 175
    -- upvalues: u3 (copy), CAP_NAME (copy), u4 (copy), u6 (copy), addCap (copy), Vector2_new_ret (copy), insideCapped (copy), Vector2_new_ret2 (copy), addSnow (copy)
    if not u3[u41] and u41.Parent then
        local v42 = u41:FindFirstAncestorWhichIsA("LayerCollector");
        local v43;

        if v42 == nil then
            v43 = false;
        else
            v43 = v42:IsA("ScreenGui");
        end;

        if v43 then
            if u41:FindFirstChild(CAP_NAME) then
                return;
            end;

            if u41.ImageTransparency >= 0.9 and u41:GetAttribute("WinterCap") ~= true then
                return;
            end;

            local AbsoluteSize = u41.AbsoluteSize;

            if u41:GetAttribute("WinterCap") == true then
                if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
                    if not u4[u41] then
                        u4[u41] = u41:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 183
                            -- upvalues: u6 (ref), u41 (copy)
                            u6[u41] = true;
                        end);
                    end;

                    return;
                end;

                if u4[u41] then
                    u4[u41]:Disconnect();
                    u4[u41] = nil;
                end;

                u3[u41] = true;
                addCap(u41);

                return;
            end;

            if AbsoluteSize.X < Vector2_new_ret.X or AbsoluteSize.Y < Vector2_new_ret.Y then
                if not u4[u41] then
                    u4[u41] = u41:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 198
                        -- upvalues: u6 (ref), u41 (copy)
                        u6[u41] = true;
                    end);
                end;

                return;
            end;

            if u4[u41] then
                u4[u41]:Disconnect();
                u4[u41] = nil;
            end;

            if insideCapped(u41) then
                return;
            end;

            u3[u41] = true;
            addCap(u41);

            if AbsoluteSize.X >= Vector2_new_ret2.X and (AbsoluteSize.Y >= Vector2_new_ret2.Y and not u41:FindFirstAncestor("GameConsole")) then
                addSnow(u41);
            end;
        end;
    end;
end;

local function flush() -- Line: 215
    -- upvalues: u6 (copy), consider (copy)
    if next(u6) == nil then
        return;
    end;

    local v44 = {};

    for i in pairs(u6) do
        table.insert(v44, i);
    end;

    table.clear(u6);
    table.sort(v44, function(p45, p46) -- Line: 221
        local AbsoluteSize = p45.AbsoluteSize;
        local AbsoluteSize2 = p46.AbsoluteSize;

        return AbsoluteSize.X * AbsoluteSize.Y > AbsoluteSize2.X * AbsoluteSize2.Y;
    end);

    for _, v in ipairs(v44) do
        consider(v);
    end;
end;

local function step(p47: number) -- Line: 228
    -- upvalues: flush (copy), u5 (copy), PlayerGui (copy), shown (copy), Random_new_ret (copy)
    flush();
    local os_clock_ret = os.clock();

    for i = #u5, 1, -1 do
        local v48 = u5[i];
        local v49;

        if v48.box.Parent and v48.box:IsDescendantOf(PlayerGui) then
            local v50 = shown(v48.box);
            v48.screen.Enabled = v50 < 0.98;

            if v50 >= 0.98 then
                v49 = i;
            else
                local AbsolutePosition = v48.box.AbsolutePosition;
                local AbsoluteSize = v48.box.AbsoluteSize;
                v48.frame.Position = UDim2.fromOffset(AbsolutePosition.X + v48.inset, AbsolutePosition.Y + v48.inset);
                v48.frame.Size = UDim2.fromOffset(math.max(0, AbsoluteSize.X - v48.inset - v48.shadow), (math.max(0, AbsoluteSize.Y - v48.inset - v48.shadow)));
                local v51 = v50 ~= v48.fade;
                v48.fade = v50;
                v49 = i;

                for _, v in ipairs(v48.flakes) do
                    v.y = v.y + v.speed * p47;

                    if v.y > 1.08 then
                        v.y = -0.08;
                        v.x = Random_new_ret:NextNumber(0.04, 0.96);
                    end;

                    local v52 = v.x + math.sin(os_clock_ret * 0.9 + v.phase) * v.sway;
                    v.label.Position = UDim2.fromScale(v52, v.y);

                    if v51 then
                        v.label.ImageTransparency = 1 - (1 - v.alpha) * (1 - v50);
                    end;
                end;
            end;
        else
            v48.screen:Destroy();
            table.remove(u5, i);
            v49 = i;
        end;
    end;
end;

local function watch(u53: userdata) -- Line: 260
    -- upvalues: u1 (copy), u6 (copy)
    if not (u53:IsA("ImageLabel") or u53:IsA("ImageButton")) then
        return;
    end;

    local v54;

    if u53:GetAttribute("WinterCap") == false then
        v54 = false;
    else
        v54 = (u53:IsA("ImageLabel") or u53:IsA("ImageButton")) and (u53.Image == u1 and true or u53:GetAttribute("WinterCap") == true);
    end;

    if v54 then
        u6[u53] = true;

        return;
    end;

    task.defer(function() -- Line: 266
        -- upvalues: u53 (copy), u6 (ref)
        if u53.Parent and u53:GetAttribute("WinterCap") == true then
            u6[u53] = true;
        end;
    end);
end;

local function start() -- Line: 272
    -- upvalues: PlayerGui (copy), watch (copy), u7 (copy), RunService (copy), step (copy)
    for _, descendant in ipairs(PlayerGui:GetDescendants()) do
        watch(descendant);
    end;

    table.insert(u7, PlayerGui.DescendantAdded:Connect(watch));
    table.insert(u7, RunService.Heartbeat:Connect(step));
end;

local function stop() -- Line: 278
    -- upvalues: u7 (copy), u4 (copy), u6 (copy), u5 (copy), u3 (copy), CAP_NAME (copy)
    for _, v in ipairs(u7) do
        v:Disconnect();
    end;

    table.clear(u7);

    for _, v in pairs(u4) do
        v:Disconnect();
    end;

    table.clear(u4);
    table.clear(u6);

    for _, v in ipairs(u5) do
        v.screen:Destroy();
    end;

    table.clear(u5);

    for i in pairs(u3) do
        local v55 = i:FindFirstChild(CAP_NAME);

        if v55 then
            v55:Destroy();
        end;
    end;

    table.clear(u3);
end;

if WinterSeason.IsOn() then
    start();
end;

WinterSeason.Changed(function(p56: boolean) -- Line: 294
    -- upvalues: start (copy), stop (copy)
    if p56 then
        start();

        return;
    end;

    stop();
end);