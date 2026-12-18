-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;
local u3 = 0;
local u4 = 0;
local u5 = nil;

local function graphics() -- Line: 67
    -- upvalues: u5 (ref), u4 (ref)
    local v6 = u5;

    if v6 then
        return v6;
    end;

    local GraphicsSettings = require(script.Parent.GraphicsSettings);
    u5 = GraphicsSettings;
    u4 = GraphicsSettings.ParticleBudget();
    GraphicsSettings.Changed:Connect(function() -- Line: 73
        -- upvalues: u4 (ref), GraphicsSettings (copy)
        u4 = GraphicsSettings.ParticleBudget();
    end);

    return GraphicsSettings;
end;

local function holder() -- Line: 79
    -- upvalues: u2 (ref)
    local v7 = u2;

    if v7 and v7.Parent then
        return v7;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "TopianWorldSprites";
    Folder.Parent = workspace;
    u2 = Folder;

    return Folder;
end;

function v1.Layer(p8: string) -- Line: 89
    return {
        live = 0,
        name = p8,
        canvases = {}
    };
end;

function v1.Clock() -- Line: 97
    return {
        last = os.clock()
    };
end;

function v1.Due(p9: table, p10: number, p11: number) -- Line: 98
    local v12 = p10 - p9.last;

    if v12 < p11 * 0.75 then
        return false, 0;
    end;

    p9.last = p10;

    return true, v12;
end;

function v1.Live() -- Line: 106
    -- upvalues: u3 (ref)
    return u3;
end;

function v1.Budget() -- Line: 107
    -- upvalues: graphics (copy), u4 (ref)
    graphics();

    return u4;
end;

function v1.Interval() -- Line: 112
    -- upvalues: graphics (copy)
    return graphics().ParticleInterval();
end;

local function fit(p13: table, p14: vector, p15, p16: number) -- Line: 115
    local math_max_ret = math.max((p14.Z - p13.z) * 2 * p16, 0.01);
    local v17 = math_max_ret * p15.X / p15.Y;

    if p13.x == p14.X and (p13.y == p14.Y and (p13.width == v17 and p13.height == math_max_ret)) then
        return;
    end;

    local Y = p14.Y;
    p13.x = p14.X;
    p13.y = Y;
    p13.width = v17;
    p13.height = math_max_ret;
    p13.part.Size = Vector3.new(v17, math_max_ret, 0.01);
    p13.part.Position = Vector3.new(p14.X, p14.Y, p13.z - 0.005);

    if p13.gui.CanvasSize ~= p15 then
        p13.gui.CanvasSize = p15;
    end;
end;

local function fitToCamera(p18: table) -- Line: 125
    -- upvalues: fit (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;

    if ViewportSize.X < 1 or ViewportSize.Y < 1 then
        return;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local v19 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    fit(p18, Position, ViewportSize, (math.tan(v19)));
end;

function v1.Fit(p20: table) -- Line: 134
    -- upvalues: fit (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;

    if ViewportSize.X < 1 or ViewportSize.Y < 1 then
        return;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local v21 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    local math_tan_ret = math.tan(v21);
    local os_clock_ret = os.clock();

    for i, v in p20.canvases do
        if v.live > 0 then
            fit(v, Position, ViewportSize, math_tan_ret);
        elseif os_clock_ret - v.idleSince > 10 then
            v.dead = true;
            v.part:Destroy();
            p20.canvases[i] = nil;
        end;
    end;
end;

local function newCanvas(p22: table, p23: number) -- Line: 153
    -- upvalues: u2 (ref)
    local Part = Instance.new("Part");
    Part.Name = p22.name;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 0.01);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "SpriteCanvas";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.Brightness = 1;
    SurfaceGui.ClipsDescendants = false;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = Part;
    local v24 = u2;

    if not (v24 and v24.Parent) then
        v24 = Instance.new("Folder");
        v24.Name = "TopianWorldSprites";
        v24.Parent = workspace;
        u2 = v24;
    end;

    Part.Parent = v24;

    return {
        x = (1 / 0),
        y = (1 / 0),
        width = 1,
        height = 1,
        live = 0,
        dead = false,
        layer = p22,
        part = Part,
        gui = SurfaceGui,
        z = p23,
        idleSince = os.clock(),
        free = {}
    };
end;

local function newSprite(p25: table) -- Line: 180
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Sprite";
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p25.gui;

    return {
        live = false,
        shown = false,
        x = 0,
        y = 0,
        w = 0,
        h = 0,
        rotation = 0,
        transparency = 0,
        image = "",
        canvas = p25,
        label = ImageLabel,
        rect = Vector2.zero,
        rectSize = Vector2.zero,
        color = Color3.new(1, 1, 1)
    };
end;

function v1.Acquire(p26: table, p27: number, p28: number?) -- Line: 199
    -- upvalues: graphics (copy), u3 (ref), u4 (ref), newCanvas (copy), fit (copy), newSprite (copy)
    graphics();

    if u3 >= math.min(u4 * (p28 or 1), 400) then
        return nil;
    end;

    local math_round_ret = math.round(p27 * 100);
    local v29 = p26.canvases[math_round_ret];

    if not (v29 and (not v29.dead and v29.part.Parent)) then
        v29 = newCanvas(p26, math_round_ret / 100);
        p26.canvases[math_round_ret] = v29;
    end;

    if v29.live == 0 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            local ViewportSize = workspace_CurrentCamera.ViewportSize;

            if ViewportSize.X >= 1 and ViewportSize.Y >= 1 then
                local Position = workspace_CurrentCamera.CFrame.Position;
                local v30 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
                fit(v29, Position, ViewportSize, (math.tan(v30)));
            end;
        end;

        v29.gui.Enabled = true;
    end;

    local v31 = table.remove(v29.free) or newSprite(v29);
    v31.live = true;
    v29.live = v29.live + 1;
    p26.live = p26.live + 1;
    u3 = u3 + 1;

    return v31;
end;

function v1.Release(p32: table) -- Line: 222
    -- upvalues: u3 (ref)
    if not p32.live then
        return;
    end;

    p32.live = false;
    local canvas = p32.canvas;

    if canvas.dead then
        return;
    end;

    if p32.shown then
        p32.shown = false;
        p32.label.Visible = false;
    end;

    local label = p32.label;

    if p32.w ~= 0 or p32.h ~= 0 then
        p32.w = 0;
        p32.h = 0;
        label.Size = UDim2.new();
    end;

    if p32.rotation ~= 0 then
        p32.rotation = 0;
        label.Rotation = 0;
    end;

    canvas.live = canvas.live - 1;
    local layer = canvas.layer;
    layer.live = layer.live - 1;
    u3 = u3 - 1;

    if canvas.live <= 0 then
        canvas.gui.Enabled = false;
        canvas.idleSince = os.clock();
    end;

    table.insert(canvas.free, p32);
end;

function v1.Clear(p33: table) -- Line: 255
    -- upvalues: u3 (ref)
    for _, v in p33.canvases do
        v.dead = true;
        u3 = u3 - v.live;
        p33.live = p33.live - v.live;
        v.live = 0;
        v.part:Destroy();
    end;

    table.clear(p33.canvases);
end;

function v1.Place(p34: table, p35: number, p36: number, p37: number, p38: number) -- Line: 267
    local canvas = p34.canvas;
    local label = p34.label;
    local v39 = (p35 - canvas.x) / canvas.width + 0.5;
    local v40 = 0.5 - (p36 - canvas.y) / canvas.height;

    if v39 ~= p34.x or v40 ~= p34.y then
        p34.x = v39;
        p34.y = v40;
        label.Position = UDim2.fromScale(v39, v40);
    end;

    local v41 = p37 / canvas.width;
    local v42 = p38 / canvas.height;

    if v41 ~= p34.w or v42 ~= p34.h then
        p34.w = v41;
        p34.h = v42;
        label.Size = UDim2.fromScale(v41, v42);
    end;

    if not p34.shown then
        p34.shown = true;
        label.Visible = true;
    end;
end;

function v1.Look(p43: table, p44: string, p45, p46) -- Line: 288
    local label = p43.label;

    if p43.image ~= p44 then
        p43.image = p44;
        label.Image = p44;
    end;

    if p43.rect ~= p45 then
        p43.rect = p45;
        label.ImageRectOffset = p45;
    end;

    if p43.rectSize ~= p46 then
        p43.rectSize = p46;
        label.ImageRectSize = p46;
    end;
end;

function v1.Style(p47: table, p48: number, p49: number) -- Line: 305
    local label = p47.label;
    local math_round_ret = math.round(p48);

    if p47.rotation ~= math_round_ret then
        p47.rotation = math_round_ret;
        label.Rotation = math_round_ret;
    end;

    local v50 = math.clamp(p49, 0, 1) * 100;
    local v51 = math.round(v50) / 100;

    if p47.transparency ~= v51 then
        p47.transparency = v51;
        label.ImageTransparency = v51;
    end;
end;

function v1.Tint(p52: table, p53) -- Line: 319
    if p52.color ~= p53 then
        p52.color = p53;
        p52.label.ImageColor3 = p53;
    end;
end;

return v1;