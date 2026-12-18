-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local Workspace = game:GetService("Workspace");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent:WaitForChild("AssetImages"));
local GraphicsSettings = require(script_Parent:WaitForChild("GraphicsSettings"));
local u1 = {
    ATTRIBUTE = "VoidTitle",
    NAME = "Void Terminal",
    PROMPT = ">"
};
local Font_new_ret = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
u1.FONT = Font_new_ret;
local u2 = AssetImages.Get("supporter_titles.png");
local Vector2_new_ret = Vector2.new(84, 0);
local Vector2_new_ret2 = Vector2.new(12, 12);
local u3 = {
    Color3.fromRGB(200, 150, 255),
    Color3.fromRGB(255, 160, 230),
    Color3.fromRGB(150, 120, 255),
    Color3.fromRGB(240, 220, 255)
};
u1.COLORS = u3;
local Color3_fromRGB_ret = Color3.fromRGB(40, 6, 70);
local Color3_fromRGB_ret2 = Color3.fromRGB(4, 12, 20);
local Color3_fromRGB_ret3 = Color3.fromRGB(170, 110, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(80, 240, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 60, 200);
local Color3_fromRGB_ret6 = Color3.fromRGB(240, 220, 255);

function u1.Text(p4: string) -- Line: 82
    -- upvalues: u1 (copy)
    return u1.PROMPT .. p4;
end;

function u1.Reserve(p5: string) -- Line: 87
    -- upvalues: u1 (copy)
    return u1.PROMPT .. p5 .. "_";
end;

local function loop(p6: table, p7: number) -- Line: 91
    local v8 = p7 % 1 * #p6;
    local math_floor_ret = math.floor(v8);

    return p6[math_floor_ret + 1]:Lerp(p6[(math_floor_ret + 1) % #p6 + 1], v8 - math_floor_ret);
end;

local u10 = (function() -- Line: 97, Name: sequence
    -- upvalues: loop (copy), u3 (copy)
    local v9 = {};

    for i = 0, 11 do
        v9[#v9 + 1] = ColorSequenceKeypoint.new(i / 11, loop(u3, i / 11 / 1.5));
        local _ = i;
    end;

    return ColorSequence.new(v9);
end)();

local function textLabel(p11: userdata, p12: string, p13, p14: number, p15: number) -- Line: 106
    -- upvalues: Font_new_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p12;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = p15;
    TextLabel.TextColor3 = p13;
    TextLabel.Text = "";
    TextLabel.ZIndex = p14;
    TextLabel.Parent = p11;

    return TextLabel;
end;

local function typed(p16: number, p17: number) -- Line: 122
    local v18 = p16 * 0.09;
    local v19 = p17 % (v18 + 6 + p16 * 0.04 + 0.4);

    if v19 < v18 then
        return math.floor(v19 / 0.09) + 1, false;
    end;

    if v19 < v18 + 6 then
        return p16, true;
    end;

    local v20 = p16 - math.floor((v19 - v18 - 6) / 0.04);

    return math.max(v20, 0), false;
end;

local function build(p21: userdata, p22: number, p23: number) -- Line: 131
    -- upvalues: u2 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Font_new_ret (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), u10 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret6 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "VoidTerminal";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p22;
    Frame.Visible = false;
    Frame.Parent = p21;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Glow";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.new(1, 40, 1, 10);
    ImageLabel.Image = u2;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = Color3_fromRGB_ret3;
    ImageLabel.ImageTransparency = 0.6;
    ImageLabel.ZIndex = p22;
    ImageLabel.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Shadow";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = p23;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.Text = "";
    TextLabel.ZIndex = p22 + 1;
    TextLabel.Parent = Frame;
    TextLabel.Position = UDim2.fromOffset(1, 1);
    TextLabel.TextTransparency = 0.45;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "SplitCyan";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Size = UDim2.fromScale(1, 1);
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.FontFace = Font_new_ret;
    TextLabel2.TextSize = p23;
    TextLabel2.TextColor3 = Color3_fromRGB_ret4;
    TextLabel2.Text = "";
    TextLabel2.ZIndex = p22 + 2;
    TextLabel2.Parent = Frame;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "SplitPink";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.Size = UDim2.fromScale(1, 1);
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.FontFace = Font_new_ret;
    TextLabel3.TextSize = p23;
    TextLabel3.TextColor3 = Color3_fromRGB_ret5;
    TextLabel3.Text = "";
    TextLabel3.ZIndex = p22 + 2;
    TextLabel3.Parent = Frame;
    TextLabel2.TextTransparency = 1;
    TextLabel3.TextTransparency = 1;
    local Color3_new_ret = Color3.new(1, 1, 1);
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Line";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.Size = UDim2.fromScale(1, 1);
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.FontFace = Font_new_ret;
    TextLabel4.TextSize = p23;
    TextLabel4.TextColor3 = Color3_new_ret;
    TextLabel4.Text = "";
    TextLabel4.ZIndex = p22 + 3;
    TextLabel4.Parent = Frame;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = u10;
    UIGradient.Parent = TextLabel4;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 1.2;
    UIStroke.Color = Color3_fromRGB_ret;
    UIStroke.Parent = TextLabel4;
    local v24 = {};

    for i = 1, 8 do
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Mote";
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Size = UDim2.fromOffset(2, 2);
        Frame2.BackgroundColor3 = Color3_fromRGB_ret6;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = p22 + 1;
        Frame2.Visible = false;
        Frame2.Parent = Frame;
        v24[i] = Frame2;
        local _ = i;
    end;

    return Frame, TextLabel4, TextLabel, TextLabel2, TextLabel3, UIGradient, ImageLabel, v24;
end;

local u25 = {};
local u26 = nil;

local function step(p27: table, p28: number) -- Line: 188
    -- upvalues: Workspace (copy), GraphicsSettings (copy), GuiService (copy)
    if not p27.worn then
        return;
    end;

    local v29 = true;

    if p27.mode == "nameplate" then
        local gui = p27.gui;

        if not (gui and (gui.Parent and gui.Enabled)) then
            return;
        end;

        local CurrentCamera = Workspace.CurrentCamera;
        local Adornee = gui.Adornee;

        if CurrentCamera and (Adornee and Adornee:IsA("BasePart")) then
            local Magnitude = (Adornee.Position - CurrentCamera.CFrame.Position).Magnitude;

            if Magnitude > 115 then
                return;
            end;

            v29 = Magnitude <= 60;
        end;
    end;

    if GraphicsSettings.Tier() == "Low" or GraphicsSettings.Boost() then
        v29 = false;
    end;

    local name = p27.name;
    local content = p27.content;

    if name and content then
        local math_max_ret = math.max(not p27.scale and 1 or p27.scale.Scale, 0.01);
        local v30 = (name.AbsolutePosition - content.AbsolutePosition) / math_max_ret;
        local v31 = name.AbsoluteSize / math_max_ret;
        p27.layer.Position = UDim2.fromOffset(v30.X, v30.Y);
        p27.layer.Size = UDim2.fromOffset(v31.X, v31.Y);
    end;

    local v32 = p28 - p27.born;
    local text = p27.text;
    local v33 = #text;
    local v34, v35;

    if GuiService.ReducedMotionEnabled then
        v34 = text .. "_";
        v35 = false;
    else
        local v36 = v33 * 0.09;
        local v37 = v32 % (v36 + 6 + v33 * 0.04 + 0.4);

        if v37 < v36 then
            v33 = math.floor(v37 / 0.09) + 1;
            v35 = false;
        elseif v37 < v36 + 6 then
            v35 = true;
        else
            local v38 = v33 - math.floor((v37 - v36 - 6) / 0.04);
            v33 = math.max(v38, 0);
            v35 = false;
        end;

        local v39 = not v35 or math.floor(v32 * 2.5) % 2 == 0;
        v34 = text:sub(1, v33) .. (v39 and "_" or " ");
    end;

    p27.main.Text = v34;
    p27.ink.Text = v34;
    p27.grad.Offset = Vector2.new(v32 / 4 % 1 * 2 - 1, 0);
    p27.glow.ImageTransparency = math.sin(v32 * 1.8) * 0.15 + 0.55;
    local v40 = v35 and not GuiService.ReducedMotionEnabled;

    if v40 then
        if v32 % 2.3 < 0.25 then
            v40 = math.floor(v32 * 30) % 2 == 0;
        else
            v40 = false;
        end;
    end;

    if v40 then
        local pink = p27.pink;
        p27.cyan.Text = v34;
        pink.Text = v34;
        p27.cyan.Position = UDim2.fromOffset(-2, 0);
        p27.pink.Position = UDim2.fromOffset(2, 0);
        p27.main.Position = UDim2.fromOffset(math.random(-1, 1), 0);
    else
        p27.main.Position = UDim2.fromOffset(0, 0);
    end;

    p27.cyan.TextTransparency = v40 and 0.2 or 1;
    p27.pink.TextTransparency = v40 and 0.2 or 1;

    if v29 then
        v29 = not GuiService.ReducedMotionEnabled;
    end;

    local math_max_ret = math.max(p27.width, 40);

    for i, v in p27.motes do
        v.Visible = v29;

        if v29 then
            local v41 = (v32 * 0.35 + i / 8) % 1;
            v.Position = UDim2.new(0, i * 37 % 100 / 100 * math_max_ret, 0.5, 12 - v41 * 32);
            v.BackgroundTransparency = math.abs(v41 - 0.5) * 2;
        end;
    end;
end;

local function ensureStepper() -- Line: 255
    -- upvalues: u26 (ref), RunService (copy), u25 (copy), step (copy)
    if u26 or not RunService:IsClient() then
        return;
    end;

    u26 = RunService.RenderStepped:Connect(function() -- Line: 257
        -- upvalues: u25 (ref), step (ref), u26 (ref)
        local os_clock_ret = os.clock();

        for i in u25 do
            step(i, os_clock_ret);
        end;

        if next(u25) == nil and u26 then
            u26:Disconnect();
            u26 = nil;
        end;
    end);
end;

local function measure(u42: table) -- Line: 267
    -- upvalues: Font_new_ret (copy), TextService (copy)
    local u43 = u42.text .. "_";
    task.spawn(function() -- Line: 269
        -- upvalues: u43 (copy), Font_new_ret (ref), u42 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u43;
        GetTextBoundsParams.Font = Font_new_ret;
        GetTextBoundsParams.Size = u42.main.TextSize;
        GetTextBoundsParams.Width = 2000;
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

        if success and u42.text .. "_" == u43 then
            u42.width = result.X;
        end;
    end);
end;

function u1.new(p44: userdata, p45: userdata, p46: userdata, p47: userdata, p48: userdata, p49: userdata) -- Line: 282
    -- upvalues: build (copy)
    local v50, v51, v52, v53, v54, v55, v56, v57 = build(p45, p48.ZIndex + 1, 15);
    v50.Size = UDim2.fromOffset(0, 0);

    return {
        mode = "nameplate",
        worn = false,
        text = "",
        width = 0,
        gui = p44,
        content = p45,
        scale = p46,
        holder = p47,
        name = p48,
        shadow = p49,
        layer = v50,
        main = v51,
        ink = v52,
        cyan = v53,
        pink = v54,
        grad = v55,
        glow = v56,
        motes = v57,
        born = os.clock()
    };
end;

function u1.Active(p58: table) -- Line: 293
    return p58.worn;
end;

function u1.Set(p59: table, p60: boolean) -- Line: 297
    -- upvalues: Font_new_ret (copy), Font_new_ret2 (copy), u25 (copy), u26 (ref), RunService (copy), step (copy)
    if p59.worn == p60 then
        return;
    end;

    p59.worn = p60;
    p59.layer.Visible = p60;
    local v61;

    if p60 then
        v61 = Font_new_ret;
    else
        v61 = Font_new_ret2;
    end;

    if p59.name then
        p59.name.FontFace = v61;
    end;

    if p59.shadow then
        p59.shadow.FontFace = v61;
    end;

    if p60 then
        p59.born = os.clock();
        u25[p59] = true;

        if not u26 then
            if not RunService:IsClient() then
                return;
            end;

            u26 = RunService.RenderStepped:Connect(function() -- Line: 257
                -- upvalues: u25 (ref), step (ref), u26 (ref)
                local os_clock_ret = os.clock();

                for i in u25 do
                    step(i, os_clock_ret);
                end;

                if next(u25) == nil and u26 then
                    u26:Disconnect();
                    u26 = nil;
                end;
            end);
        end;
    else
        u25[p59] = nil;
    end;
end;

function u1.SetText(u62: table, p63: string) -- Line: 314
    -- upvalues: u1 (copy), Font_new_ret (copy), TextService (copy)
    local v64 = u1.Text(p63);

    if u62.text == v64 then
        return;
    end;

    u62.text = v64;
    u62.born = os.clock();
    local u65 = u62.text .. "_";
    task.spawn(function() -- Line: 269
        -- upvalues: u65 (copy), Font_new_ret (ref), u62 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u65;
        GetTextBoundsParams.Font = Font_new_ret;
        GetTextBoundsParams.Size = u62.main.TextSize;
        GetTextBoundsParams.Width = 2000;
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

        if success and u62.text .. "_" == u65 then
            u62.width = result.X;
        end;
    end);
end;

function u1.AttachPreview(p66: userdata, p67: string, p68: number?, p69: number?) -- Line: 323
    -- upvalues: build (copy), u1 (copy), Font_new_ret (copy), TextService (copy), u25 (copy), u26 (ref), RunService (copy), step (copy)
    if typeof(p69) ~= "number" then
        p69 = p66.ZIndex + 1;
    end;

    local u70, v71, v72, v73, v74, v75, u76, v77 = build(p66, p69, p68 or 16);
    u70.ClipsDescendants = false;
    local u78 = {
        mode = "preview",
        gui = nil,
        content = nil,
        scale = nil,
        name = nil,
        shadow = nil,
        worn = true,
        width = 0,
        holder = p66,
        layer = u70,
        main = v71,
        ink = v72,
        cyan = v73,
        pink = v74,
        grad = v75,
        glow = u76,
        motes = v77,
        text = u1.Text(p67),
        born = os.clock()
    };
    u70.Visible = true;
    local u79 = u78.text .. "_";
    task.spawn(function() -- Line: 269
        -- upvalues: u79 (copy), Font_new_ret (ref), u78 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u79;
        GetTextBoundsParams.Font = Font_new_ret;
        GetTextBoundsParams.Size = u78.main.TextSize;
        GetTextBoundsParams.Width = 2000;
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

        if success and u78.text .. "_" == u79 then
            u78.width = result.X;
        end;
    end);
    u76.AnchorPoint = Vector2.new(0, 0.5);
    u76.Position = UDim2.new(0, -20, 0.5, 0);
    task.spawn(function() -- Line: 338
        -- upvalues: u70 (copy), u78 (copy), u76 (copy)
        while u70.Parent and u78.width == 0 do
            task.wait();
        end;

        u76.Size = UDim2.new(0, u78.width + 40, 1, 10);
    end);
    u25[u78] = true;

    if not u26 and RunService:IsClient() then
        u26 = RunService.RenderStepped:Connect(function() -- Line: 257
            -- upvalues: u25 (ref), step (ref), u26 (ref)
            local os_clock_ret = os.clock();

            for i in u25 do
                step(i, os_clock_ret);
            end;

            if next(u25) == nil and u26 then
                u26:Disconnect();
                u26 = nil;
            end;
        end);
    end;

    u70.Destroying:Once(function() -- Line: 344
        -- upvalues: u25 (ref), u78 (copy)
        u25[u78] = nil;
        u78.worn = false;
    end);

    return u78;
end;

function u1.Destroy(p80: table) -- Line: 351
    -- upvalues: u25 (copy)
    u25[p80] = nil;
    p80.worn = false;
    p80.layer:Destroy();
end;

return u1;