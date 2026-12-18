-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;

local function getRootFolder() -- Line: 46
    -- upvalues: u2 (ref)
    local v3 = u2;

    if v3 and v3.Parent then
        return v3;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "TopianWorldLandmarks";
    Folder.Parent = workspace;
    u2 = Folder;

    return Folder;
end;

local function getLayerFolder(p4: table) -- Line: 56
    -- upvalues: u2 (ref)
    local folder = p4.folder;

    if folder and folder.Parent then
        return folder;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = p4.name;
    local v5 = u2;

    if not (v5 and v5.Parent) then
        v5 = Instance.new("Folder");
        v5.Name = "TopianWorldLandmarks";
        v5.Parent = workspace;
        u2 = v5;
    end;

    Folder.Parent = v5;
    p4.folder = Folder;

    return Folder;
end;

function v1.Layer(p6: string) -- Line: 66
    return {
        folder = nil,
        name = p6,
        props = {},
        free = {}
    };
end;

local function createProp(p7: table, p8: number) -- Line: 75
    -- upvalues: u2 (ref)
    local Part = Instance.new("Part");
    Part.Name = p7.name .. "_Prop";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 0.01);
    Part.Position = Vector3.new(0, 0, p8 - 0.005);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "LandmarkSurface";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2.new(128, 128);
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.Brightness = 1;
    SurfaceGui.ClipsDescendants = false;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = Part;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Sprite";
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Visible = true;
    ImageLabel.Parent = SurfaceGui;
    local folder = p7.folder;

    if not (folder and folder.Parent) then
        folder = Instance.new("Folder");
        folder.Name = p7.name;
        local v9 = u2;

        if not (v9 and v9.Parent) then
            v9 = Instance.new("Folder");
            v9.Name = "TopianWorldLandmarks";
            v9.Parent = workspace;
            u2 = v9;
        end;

        folder.Parent = v9;
        p7.folder = folder;
    end;

    Part.Parent = folder;
    local v10 = {
        live = false,
        shown = false,
        x = (1 / 0),
        y = (1 / 0),
        w = 0,
        h = 0,
        cw = 128,
        ch = 128,
        rotation = 0,
        transparency = 0,
        image = "",
        layer = p7,
        part = Part,
        gui = SurfaceGui,
        label = ImageLabel,
        z = p8,
        rect = Vector2.zero,
        rectSize = Vector2.zero,
        color = Color3.new(1, 1, 1)
    };
    table.insert(p7.props, v10);

    return v10;
end;

function v1.Acquire(p11: table, p12: number) -- Line: 137
    -- upvalues: createProp (copy)
    local v13 = nil;
    local v14;

    while true do
        if #p11.free <= 0 then
            v14 = v13;
            break;
        end;

        v14 = table.remove(p11.free);

        if v14.part.Parent then
            break;
        end;
    end;

    local v15 = v14 or createProp(p11, p12);
    v15.live = true;
    v15.shown = false;
    v15.z = p12;
    v15.x = (1 / 0);
    v15.y = (1 / 0);
    v15.gui.Enabled = false;

    return v15;
end;

function v1.Release(p16: table?) -- Line: 156
    if not (p16 and p16.live) then
        return;
    end;

    p16.live = false;
    p16.shown = false;

    if p16.part.Parent then
        p16.gui.Enabled = false;

        if p16.rotation ~= 0 then
            p16.rotation = 0;
            p16.label.Rotation = 0;
        end;

        table.insert(p16.layer.free, p16);
    end;
end;

function v1.Clear(p17: table) -- Line: 170
    for _, v in ipairs(p17.props) do
        v.live = false;
        v.shown = false;
    end;

    table.clear(p17.props);
    table.clear(p17.free);

    if p17.folder then
        p17.folder:Destroy();
        p17.folder = nil;
    end;
end;

function v1.Place(p18: table, p19: number, p20: number, p21: number, p22: number, p23: number?) -- Line: 185
    if not (p18.live and p18.part.Parent) then
        return;
    end;

    local v24 = p23 or p18.z;
    local math_max_ret = math.max(0.05, p21);
    local math_max_ret2 = math.max(0.05, p22);

    if math_max_ret ~= p18.w or math_max_ret2 ~= p18.h then
        p18.w = math_max_ret;
        p18.h = math_max_ret2;
        p18.part.Size = Vector3.new(math_max_ret, math_max_ret2, 0.01);
        local v25, v26;

        if math_max_ret2 <= math_max_ret then
            local math_round_ret = math.round(math_max_ret2 * 128 / math_max_ret);
            v25 = math.max(16, math_round_ret);
            v26 = 128;
        else
            local math_round_ret = math.round(math_max_ret * 128 / math_max_ret2);
            v26 = math.max(16, math_round_ret);
            v25 = 128;
        end;

        if v26 ~= p18.cw or v25 ~= p18.ch then
            p18.cw = v26;
            p18.ch = v25;
            p18.gui.CanvasSize = Vector2.new(v26, v25);
        end;
    end;

    if p19 ~= p18.x or (p20 ~= p18.y or v24 ~= p18.z) then
        p18.x = p19;
        p18.y = p20;
        p18.z = v24;
        p18.part.Position = Vector3.new(p19, p20, v24 - 0.005);
    end;

    if not p18.shown then
        p18.shown = true;
        p18.gui.Enabled = true;
    end;
end;

function v1.Look(p27: table, p28: string, p29, p30) -- Line: 220
    if not p27.live then
        return;
    end;

    local label = p27.label;

    if p27.image ~= p28 then
        p27.image = p28;
        label.Image = p28;
    end;

    if p27.rect ~= p29 then
        p27.rect = p29;
        label.ImageRectOffset = p29;
    end;

    if p27.rectSize ~= p30 then
        p27.rectSize = p30;
        label.ImageRectSize = p30;
    end;
end;

function v1.Style(p31: table, p32: number, p33: number) -- Line: 237
    if not p31.live then
        return;
    end;

    local label = p31.label;
    local math_round_ret = math.round(p32);

    if p31.rotation ~= math_round_ret then
        p31.rotation = math_round_ret;
        label.Rotation = math_round_ret;
    end;

    local v34 = math.clamp(p33, 0, 1) * 100;
    local v35 = math.round(v34) / 100;

    if p31.transparency ~= v35 then
        p31.transparency = v35;
        label.ImageTransparency = v35;
    end;
end;

function v1.Tint(p36: table, p37) -- Line: 252
    if not p36.live then
        return;
    end;

    if p36.color ~= p37 then
        p36.color = p37;
        p36.label.ImageColor3 = p37;
    end;
end;

return v1;