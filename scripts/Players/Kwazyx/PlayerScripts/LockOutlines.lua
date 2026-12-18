-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Shared = game:GetService("ReplicatedStorage").Shared;
local TileConfig = require(Shared.TileConfig);
local TileIndex = require(Shared.TileIndex);
local TileMath = require(Shared.TileMath);
local LocalPlayer = Players.LocalPlayer;
local u1 = "Access_" .. LocalPlayer.UserId;
local Color3_fromRGB_ret = Color3.fromRGB(0, 172, 0);
local Color3_fromRGB_ret2 = Color3.fromRGB(172, 0, 0);
local Color3_fromRGB_ret3 = Color3.fromRGB(172, 172, 0);
local FOREGROUND = TileConfig.Layers.FOREGROUND;
local u2 = { {
        dx = 1,
        dy = 0,
        x = 31,
        y = 0,
        vertical = true,
        shift = -1
    }, {
        dx = 0,
        dy = -1,
        x = 0,
        y = 31,
        vertical = false,
        shift = 1
    }, {
        dx = -1,
        dy = 0,
        x = 0,
        y = 0,
        vertical = true,
        shift = 1
    }, {
        dx = 0,
        dy = 1,
        x = 0,
        y = 0,
        vertical = false,
        shift = -1
    } };
local u3 = {};
local u4 = nil;
local u5 = -1;

local function unmount(p6: table) -- Line: 37
    if p6.outline then
        p6.outline.anchor:Destroy();
        p6.outline = nil;
    end;
end;

local function readFootprint(p7: any, p8: string) -- Line: 44
    -- upvalues: TileMath (copy)
    local x = p7.x;
    local y = p7.y;
    local Vector2_new_ret = Vector2.new(x, y);
    local v9 = {
        cells = {
            [TileMath.TileKey(x, y)] = Vector2_new_ret
        },
        min = Vector2_new_ret,
        max = Vector2_new_ret
    };

    for i in string.gmatch(p8, "[^;]+") do
        local v10, v11 = TileMath.ParseTileKey(i);

        if v10 and v11 then
            v9.cells[i] = Vector2.new(v10, v11);
            v9.min = Vector2.new(math.min(v9.min.X, v10), (math.min(v9.min.Y, v11)));
            v9.max = Vector2.new(math.max(v9.max.X, v10), (math.max(v9.max.Y, v11)));
        end;
    end;

    return v9;
end;

local function frame(p12: userdata, p13: string, p14: number, p15: number, p16: number, p17: number) -- Line: 59
    local Frame = Instance.new("Frame");
    Frame.Name = p13;
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 1;
    Frame.Position = UDim2.fromOffset(p14, p15);
    Frame.Size = UDim2.fromOffset(p16, p17);
    Frame.Parent = p12;

    return Frame;
end;

local function build(p18: table) -- Line: 70
    -- upvalues: TileConfig (copy), TileMath (copy), u2 (copy)
    local min = p18.min;
    local max = p18.max;
    local v19 = max.X - min.X + 1;
    local v20 = max.Y - min.Y + 1;
    local Part = Instance.new("Part");
    Part.Name = "LockOutline";
    Part.Anchored = true;
    Part.Transparency = 1;
    Part.CastShadow = false;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Size = Vector3.new(v19 * TileConfig.TILE_SIZE_X, v20 * TileConfig.TILE_SIZE_Y, 0.01);
    Part.Position = TileMath.GridToWorld((min.X + max.X) / 2, (min.Y + max.Y) / 2) + Vector3.new(0, 0, TileConfig.FOREGROUND_DEPTH / 2 + 0.002);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "Perimeter";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2.new(v19 * 32, v20 * 32);
    SurfaceGui.Parent = Part;
    local v21 = {
        anchor = Part,
        edges = {},
        pixels = {}
    };

    for _, v in pairs(p18.cells) do
        local v22 = v;

        for i, v2 in ipairs(u2) do
            local v23 = v22.X + v2.dx;
            local v24 = v22.Y + v2.dy;

            if TileMath.IsInsideWorld(v23, v24) and not p18.cells[TileMath.TileKey(v23, v24)] then
                local v25 = (v22.X - min.X) * 32 + v2.x;
                local v26 = (max.Y - v22.Y) * 32 + v2.y;
                local v27 = v2.vertical and 1 or 32;
                local v28 = v2.vertical and 32 or 1;
                local Frame = Instance.new("Frame");
                Frame.Name = "Edge" .. i;
                Frame.BorderSizePixel = 0;
                Frame.BackgroundTransparency = 1;
                Frame.Position = UDim2.fromOffset(v25, v26);
                Frame.Size = UDim2.fromOffset(v27, v28);
                Frame.Parent = SurfaceGui;
                Frame.ClipsDescendants = true;
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "DashTrack";
                Frame2.BorderSizePixel = 0;
                Frame2.BackgroundTransparency = 1;
                Frame2.Position = UDim2.fromOffset(0, 0);
                Frame2.Size = UDim2.fromOffset(32, 32);
                Frame2.Parent = Frame;
                local v29 = v2;

                for i2 = -4, 28, 4 do
                    local v30;

                    if v29.vertical then
                        v30 = Instance.new("Frame");
                        v30.Name = "Dash";
                        v30.BorderSizePixel = 0;
                        v30.BackgroundTransparency = 1;
                        v30.Position = UDim2.fromOffset(0, i2);
                        v30.Size = UDim2.fromOffset(1, 2);
                        v30.Parent = Frame2;
                    else
                        v30 = Instance.new("Frame");
                        v30.Name = "Dash";
                        v30.BorderSizePixel = 0;
                        v30.BackgroundTransparency = 1;
                        v30.Position = UDim2.fromOffset(i2, 0);
                        v30.Size = UDim2.fromOffset(2, 1);
                        v30.Parent = Frame2;
                    end;

                    v30.BackgroundTransparency = 0;
                    table.insert(v21.pixels, v30);
                    local _ = i2;
                end;

                local v31;

                if i == 2 then
                    v31 = Instance.new("Frame");
                    v31.Name = "BottomPixel";
                    v31.BorderSizePixel = 0;
                    v31.BackgroundTransparency = 1;
                    v31.Position = UDim2.fromOffset(1, 0);
                    v31.Size = UDim2.fromOffset(1, 1);
                    v31.Parent = Frame;
                    v31.BackgroundTransparency = 0;
                    table.insert(v21.pixels, v31);
                else
                    v31 = nil;
                end;

                table.insert(v21.edges, {
                    track = Frame2,
                    vertical = v29.vertical,
                    shift = v29.shift,
                    extraPixel = v31
                });
            end;
        end;
    end;

    Part.Parent = workspace;

    return v21;
end;

local function watch(p32) -- Line: 125
    -- upvalues: TileConfig (copy), FOREGROUND (copy), u4 (ref), u3 (copy)
    local id = p32.id;

    if not (id and (TileConfig.AreaLockSize(id) and p32.layer == FOREGROUND)) then
        return;
    end;

    if p32.world == u4 and not u3[p32] then
        u3[p32] = {};
    end;
end;

local function clear() -- Line: 139
    -- upvalues: u3 (copy)
    for _, v in pairs(u3) do
        if v.outline then
            v.outline.anchor:Destroy();
            v.outline = nil;
        end;
    end;

    table.clear(u3);
end;

local function follow(p33) -- Line: 146
    -- upvalues: u4 (ref), u3 (copy), u5 (ref), TileIndex (copy), watch (copy), FOREGROUND (copy)
    if p33 == u4 then
        return;
    end;

    for _, v in pairs(u3) do
        if v.outline then
            v.outline.anchor:Destroy();
            v.outline = nil;
        end;
    end;

    table.clear(u3);
    u4 = p33;
    u5 = -1;

    if p33 then
        TileIndex.ForEach(watch, p33, FOREGROUND);
    end;
end;

local u34 = TileIndex.Added(watch);
local u37 = TileIndex.Removed(function(p35) -- Line: 131, Name: forget
    -- upvalues: u3 (copy)
    local v36 = u3[p35];

    if v36 then
        if v36.outline then
            v36.outline.anchor:Destroy();
            v36.outline = nil;
        end;

        u3[p35] = nil;
    end;
end);
local u39 = TileIndex.WorldChanged(function(p38) -- Line: 155
    -- upvalues: u4 (ref), u3 (copy), u5 (ref), TileIndex (copy), watch (copy), FOREGROUND (copy)
    if p38 == u4 then
        return;
    end;

    for _, v in pairs(u3) do
        if v.outline then
            v.outline.anchor:Destroy();
            v.outline = nil;
        end;
    end;

    table.clear(u3);
    u4 = p38;
    u5 = -1;

    if p38 then
        TileIndex.ForEach(watch, p38, FOREGROUND);
    end;
end);
local v40 = TileIndex.Current();

if v40 ~= u4 then
    for _, v in pairs(u3) do
        if v.outline then
            v.outline.anchor:Destroy();
            v.outline = nil;
        end;
    end;

    table.clear(u3);
    u4 = v40;
    u5 = -1;

    if v40 then
        TileIndex.ForEach(watch, v40, FOREGROUND);
    end;
end;

local u50 = RunService.PreRender:Connect(function() -- Line: 158
    -- upvalues: u4 (ref), u5 (ref), u3 (copy), readFootprint (copy), TileMath (copy), build (copy), LocalPlayer (copy), u1 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (u4 and workspace_CurrentCamera) then
        return;
    end;

    local v41 = workspace:GetServerTimeNow() * 5;
    local math_floor_ret = math.floor(v41);

    if math_floor_ret == u5 then
        return;
    end;

    u5 = math_floor_ret;
    local v42 = math_floor_ret % 4;
    local ViewportSize = workspace_CurrentCamera.ViewportSize;

    for i, v in pairs(u3) do
        local Attribute = i:GetAttribute("AreaCells");

        if typeof(Attribute) == "string" then
            if v.encoded ~= Attribute then
                if v.outline then
                    v.outline.anchor:Destroy();
                    v.outline = nil;
                end;

                v.encoded = Attribute;
                v.footprint = readFootprint(i, Attribute);
            end;

            local footprint = v.footprint;

            if footprint then
                local v43 = workspace_CurrentCamera:WorldToViewportPoint(TileMath.GridToWorld(footprint.min.X - 0.5, footprint.min.Y - 0.5));
                local v44 = workspace_CurrentCamera:WorldToViewportPoint(TileMath.GridToWorld(footprint.max.X + 0.5, footprint.max.Y + 0.5));

                if v43.Z <= 0 or (v44.Z <= 0 or (v44.X < 0 or (v43.X > ViewportSize.X or (v43.Y < 0 or v44.Y > ViewportSize.Y)))) then
                    if v.outline then
                        v.outline.anchor:Destroy();
                        v.outline = nil;
                    end;
                else
                    local v45 = v.outline or build(footprint);
                    v.outline = v45;
                    local v46 = i:GetAttribute("LockOwnerUserId") == LocalPlayer.UserId and true or i:GetAttribute(u1) == true;
                    local v47;

                    if i:GetAttribute("LockPublic") == true then
                        v47 = Color3_fromRGB_ret3;
                    elseif v46 then
                        v47 = Color3_fromRGB_ret;
                    else
                        v47 = Color3_fromRGB_ret2;
                    end;

                    if v45.color ~= v47 then
                        v45.color = v47;

                        for _, v2 in ipairs(v45.pixels) do
                            v2.BackgroundColor3 = v47;
                        end;
                    end;

                    for _, v2 in ipairs(v45.edges) do
                        local v48 = (1 + v42 * v2.shift) % 4;
                        local track = v2.track;
                        local v49;

                        if v2.vertical then
                            v49 = UDim2.fromOffset(0, v48);
                        else
                            v49 = UDim2.fromOffset(v48, 0);
                        end;

                        track.Position = v49;

                        if v2.extraPixel then
                            v2.extraPixel.Visible = v42 == 2;
                        end;
                    end;
                end;
            end;
        end;
    end;
end);
script.Destroying:Once(function() -- Line: 199
    -- upvalues: u50 (copy), u34 (copy), u37 (copy), u39 (copy), u3 (copy)
    u50:Disconnect();
    u34();
    u37();
    u39();

    for _, v in pairs(u3) do
        if v.outline then
            v.outline.anchor:Destroy();
            v.outline = nil;
        end;
    end;

    table.clear(u3);
end);