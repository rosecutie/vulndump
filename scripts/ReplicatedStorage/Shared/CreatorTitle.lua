-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local GraphicsSettings = require(script.Parent.GraphicsSettings);
local InventoryChrome = require(script.Parent.InventoryChrome);
local u1 = {
    ATTRIBUTE = "CreatorTitle"
};
local Color3_fromRGB_ret = Color3.fromRGB(239, 252, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(86, 230, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 137, 182);
local Color3_fromRGB_ret4 = Color3.fromRGB(4, 12, 20);

local function makeBadge(p2: userdata) -- Line: 21
    local Frame = Instance.new("Frame");
    Frame.Name = "CreatorBadge";
    Frame.Size = UDim2.fromOffset(16, 16);
    Frame.AnchorPoint = Vector2.new(1, 0.5);
    Frame.BackgroundTransparency = 1;
    Frame.Visible = false;
    Frame.ZIndex = 2;

    local function layer(p3: number, p4, p5: table) -- Line: 29
        -- upvalues: Frame (copy)
        for _, v in p5 do
            local Frame2 = Instance.new("Frame");
            Frame2.BorderSizePixel = 0;
            Frame2.BackgroundColor3 = p4;
            Frame2.Position = UDim2.fromOffset(v[1], v[2]);
            Frame2.Size = UDim2.fromOffset(v[3], v[4]);
            Frame2.ZIndex = p3;
            Frame2.Parent = Frame;
        end;
    end;

    layer(1, Color3.fromRGB(9, 32, 78), { { 2, 2, 12, 12 }, { 6, 0, 4, 16 }, { 0, 6, 16, 4 }, { 5, 1, 6, 14 }, { 1, 5, 14, 6 } });
    layer(2, Color3.fromRGB(18, 66, 185), { { 3, 10, 10, 3 }, { 1, 6, 14, 4 }, { 6, 14, 4, 1 }, { 2, 5, 12, 6 }, { 5, 13, 6, 1 } });
    layer(3, Color3.fromRGB(0, 114, 240), { { 3, 3, 9, 9 }, { 6, 2, 4, 12 }, { 1, 6, 13, 3 }, { 12, 4, 1, 6 }, { 5, 12, 6, 1 }, { 2, 9, 1, 1 } });
    layer(4, Color3.fromRGB(76, 209, 255), { { 6, 1, 4, 1 }, { 3, 3, 1, 2 }, { 1, 6, 1, 2 }, { 5, 2, 1, 1 }, { 10, 2, 1, 1 }, { 4, 3, 1, 1 }, { 12, 3, 1, 1 }, { 2, 5, 1, 1 } });
    layer(5, Color3.new(1, 1, 1), { { 5, 9, 3, 2 }, { 10, 5, 2, 2 }, { 8, 7, 2, 2 }, { 4, 7, 1, 3 }, { 3, 8, 3, 1 }, { 9, 6, 2, 2 }, { 7, 8, 2, 2 }, { 11, 4, 1, 1 }, { 12, 5, 1, 1 }, { 6, 11, 1, 1 } });
    Frame.Parent = p2;

    return Frame;
end;

local u6 = {};
local u7 = 0;

function u1.new(p8: userdata, p9: userdata, p10: userdata) -- Line: 76
    -- upvalues: makeBadge (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "CreatorName";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(0, 24);
    Frame.ZIndex = 2;
    Frame.Parent = p10;

    return {
        text = "",
        role = nil,
        moving = false,
        gui = p8,
        badge = makeBadge(p9),
        overlay = Frame,
        letters = {},
        born = os.clock()
    };
end;

function u1.SetBadge(p11: table, p12: boolean, p13: boolean) -- Line: 90
    p11.badge.Position = UDim2.new(1, 0, 0.5, p13 and 5 or 0);
    p11.badge.Visible = p12;
end;

local function paint(p14: table, p15: number) -- Line: 95
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy)
    for _, v in p14.letters do
        local math_clamp_ret = math.clamp((p15 - v.delay) / 0.48, 0, 1);
        local v16;

        if math_clamp_ret > 0 then
            v16 = math_clamp_ret < 1;
        else
            v16 = false;
        end;

        if v16 or v.raised then
            v.raised = v16;
            local v17 = not v16 and 0 or math.sin(3.141592653589793 * math_clamp_ret) ^ 2 * -2 / 24;
            local v18;

            if math_clamp_ret < 0.5 then
                v18 = Color3_fromRGB_ret2;
            else
                v18 = Color3_fromRGB_ret3;
            end;

            v.face.TextColor3 = p14.role or Color3_fromRGB_ret:Lerp(v18, math.sin(6.283185307179586 * math_clamp_ret) ^ 2);
            v.face.Position = UDim2.fromScale(0, v17);
            v.shadow.Position = UDim2.new(0, 1, v17, 1);
        end;
    end;
end;

local function build(p19: table, p20: string) -- Line: 111
    -- upvalues: InventoryChrome (copy), Color3_fromRGB_ret4 (copy), paint (copy), u6 (copy)
    local v21 = p20:sub(1, 1) == "@" and 2 or 1;

    for i = 1, #p20 do
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Glyph";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = InventoryChrome.FONT;
        TextLabel.TextSize = 15;
        TextLabel.RichText = true;
        TextLabel.Text = "<font transparency=\"1\">" .. p20:sub(1, i - 1) .. "</font>" .. p20:sub(i, i) .. "<font transparency=\"1\">" .. p20:sub(i + 1) .. "</font>";
        TextLabel.AutoLocalize = false;
        TextLabel.Size = UDim2.fromOffset(0, 24);
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.ZIndex = 2;
        local v22 = TextLabel:Clone();
        v22.Name = "Ink";
        v22.ZIndex = 1;
        v22.TextColor3 = Color3_fromRGB_ret4;
        v22.TextTransparency = 0.16;
        v22.Parent = p19.overlay;
        TextLabel.Parent = p19.overlay;
        local v23 = i < v21 and (1 / 0) or (i - v21) * 0.72 / math.max(1, #p20 - v21);
        table.insert(p19.letters, {
            raised = true,
            face = TextLabel,
            shadow = v22,
            delay = v23
        });
        local _ = i;
    end;

    p19.born = os.clock();
    paint(p19, 0);
    u6[p19] = true;
end;

local function clear(p24: table) -- Line: 143
    -- upvalues: u6 (copy)
    u6[p24] = nil;
    p24.moving = false;
    table.clear(p24.letters);
    p24.overlay:ClearAllChildren();
end;

function u1.SetName(p25: table, p26: string?, p27) -- Line: 151
    -- upvalues: u6 (copy), build (copy), paint (copy)
    local v28 = not (p25.badge.Visible and (p26 and (#p26 <= 21 and p26:match("^@?[A-Za-z0-9]+$")))) and "" or p26;
    local v29 = p25.role ~= p27;
    p25.role = p27;

    if v28 == p25.text then
        if v29 then
            for _, v in p25.letters do
                v.raised = true;
            end;

            paint(p25, 0);
        end;
    else
        u6[p25] = nil;
        p25.moving = false;
        table.clear(p25.letters);
        p25.overlay:ClearAllChildren();
        p25.text = v28;

        if v28 ~= "" then
            build(p25, v28);
        end;
    end;

    return #p25.letters > 0;
end;

function u1.Destroy(p30: table) -- Line: 166
    -- upvalues: u6 (copy)
    u6[p30] = nil;
    p30.moving = false;
    table.clear(p30.letters);
    p30.overlay:ClearAllChildren();
end;

function u1.Step(p31: number) -- Line: 170
    -- upvalues: u6 (copy), u7 (ref), GraphicsSettings (copy), GuiService (copy), paint (copy)
    if not next(u6) or p31 < u7 then
        return;
    end;

    u7 = p31 + GraphicsSettings.AnimationInterval();
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i in u6 do
        local gui = i.gui;

        if gui.Parent then
            local v32 = (p31 - i.born) % 4.2;
            local v33;

            if v32 < 1.2 then
                v33 = gui.Enabled and not GuiService.ReducedMotionEnabled and not GraphicsSettings.CrowdLite(gui);
            else
                v33 = false;
            end;

            local Adornee = gui.Adornee;

            if v33 and (workspace_CurrentCamera and (Adornee and Adornee:IsA("BasePart"))) then
                v33 = (Adornee.Position - workspace_CurrentCamera.CFrame.Position).Magnitude <= gui.MaxDistance;
            end;

            if v33 or i.moving then
                paint(i, not v33 and 0 or v32);
            end;

            i.moving = v33;
        else
            u6[i] = nil;
        end;
    end;
end;

if RunService:IsClient() and RunService:IsRunning() then
    RunService.RenderStepped:Connect(function() -- Line: 193
        -- upvalues: u1 (copy)
        u1.Step(os.clock());
    end);
end;

return u1;