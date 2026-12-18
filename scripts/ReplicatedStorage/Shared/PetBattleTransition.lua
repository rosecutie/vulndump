-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local GameAudio = require(script_Parent.GameAudio);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local TileConfig = require(script_Parent.TileConfig);
local TileIndex = require(script_Parent.TileIndex);
local TileMath = require(script_Parent.TileMath);
local WeatherCatalog = require(script_Parent.WeatherCatalog);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(8, 20, 29);
local Color3_fromRGB_ret2 = Color3.fromRGB(93, 213, 192);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 203, 117);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 234, 188);
local u2 = {
    Vector2.new(-0.41421356237309515, -1),
    Vector2.new(0.41421356237309515, -1),
    Vector2.new(1, -0.41421356237309515),
    Vector2.new(1, 0.41421356237309515),
    Vector2.new(0.41421356237309515, 1),
    Vector2.new(-0.41421356237309515, 1),
    Vector2.new(-1, 0.41421356237309515),
    Vector2.new(-1, -0.41421356237309515)
};
local u3 = {
    Vector2.new(-19, -10),
    Vector2.new(19, -10),
    Vector2.new(-15, 8),
    Vector2.new(15, 8)
};

local function solid(p4: userdata, p5: string, p6, p7: number) -- Line: 52
    local Frame = Instance.new("Frame");
    Frame.Name = p5;
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p6;
    Frame.ZIndex = p7;
    Frame.Parent = p4;

    return Frame;
end;

local function positionRectangle(p8: userdata, p9: number, p10: number, p11: number, p12: number) -- Line: 62
    local v13;

    if p11 > 0 then
        v13 = p12 > 0;
    else
        v13 = false;
    end;

    p8.Visible = v13;

    if p8.Visible then
        p8.Position = UDim2.fromOffset(p9, p10);
        p8.Size = UDim2.fromOffset(p11, p12);
    end;
end;

local function line(p14: userdata, p15, p16, p17: number) -- Line: 70
    local v18 = p16 - p15;
    local v19 = (p15 + p16) * 0.5;
    p14.Position = UDim2.fromOffset(v19.X, v19.Y);
    p14.Size = UDim2.fromOffset(v18.Magnitude + p17, p17);
    local math_atan2_ret = math.atan2(v18.Y, v18.X);
    p14.Rotation = math.deg(math_atan2_ret);
end;

local function outCubic(p20: number) -- Line: 78
    return 1 - (1 - p20) ^ 3;
end;

local function visiblePoint(p21: userdata, p22: vector) -- Line: 82
    local _, v23 = p21:WorldToViewportPoint(p22);

    return v23;
end;

local function worldFocus(p24: userdata, p25: userdata) -- Line: 87
    -- upvalues: TileMath (copy), TileIndex (copy), TileConfig (copy), PetBattleConfig (copy)
    local Character = p24.Character;

    if Character then
        Character = Character:FindFirstChild("TopianVisualRoot") or Character.PrimaryPart;
    end;

    if not (Character and Character:IsA("BasePart")) then
        return nil;
    end;

    local v26, v27 = TileMath.WorldToGrid(Character.Position);
    local v28 = (1 / 0);
    local v29 = nil;

    for i = v27 - 5, v27 + 5 do
        local v30 = i;

        for i2 = v26 - 5, v26 + 5 do
            local v31 = TileIndex.At(TileConfig.Layers.FOREGROUND, i2, v30);
            local v32;

            if v31 and v31.id == PetBattleConfig.ITEMS.TRAINER then
                local Vector3_new_ret = Vector3.new(v31.Position.X, v31.Position.Y, v31.faceZ);
                local Magnitude = (v31.Position - Character.Position).Magnitude;

                if Magnitude < v28 then
                    local _, v33 = p25:WorldToViewportPoint(Vector3_new_ret);

                    if v33 then
                        v29 = Vector3_new_ret;
                        v32 = i2;
                        v28 = Magnitude;
                    else
                        v32 = i2;
                    end;
                else
                    v32 = i2;
                end;
            else
                v32 = i2;
            end;
        end;
    end;

    if v29 then
        return v29;
    end;

    local _, v34 = p25:WorldToViewportPoint(Character.Position);

    if v34 then
        return Character.Position;
    end;

    return nil;
end;

function v1.new(u35: userdata, u36: userdata) -- Line: 111
    -- upvalues: PetBattleConfig (copy), AssetImages (copy), WeatherCatalog (copy), ContentProvider (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), GuiService (copy), u2 (copy), u3 (copy), RunService (copy), worldFocus (copy), GameAudio (copy)
    task.spawn(function() -- Line: 112
        -- upvalues: PetBattleConfig (ref), AssetImages (ref), WeatherCatalog (ref), ContentProvider (ref)
        local u37 = { PetBattleConfig.UI_SHEET, AssetImages.Get("flytopian_pets.png"), AssetImages.Get("cloud_monochrome.png") };
        local v38 = WeatherCatalog.Get(2);

        if v38 then
            for _, v in ipairs(v38.layers) do
                table.insert(u37, AssetImages.Get(v.image));
            end;
        end;

        pcall(function() -- Line: 120
            -- upvalues: ContentProvider (ref), u37 (copy)
            ContentProvider:PreloadAsync(u37);
        end);
    end);
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "PetBattleTransition";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.DisplayOrder = 76;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u35;
    local Frame = Instance.new("Frame");
    Frame.Name = "Iris";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundTransparency = 1;
    Frame.ClipsDescendants = true;
    Frame.Active = true;
    Frame.Parent = ScreenGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Shutters";
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.BackgroundTransparency = 1;
    Frame2.Parent = Frame;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "CoveredCut";
    Frame3.BorderSizePixel = 0;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret;
    Frame3.ZIndex = 2;
    Frame3.Parent = Frame2;
    Frame3.Size = UDim2.fromScale(1, 1);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Top";
    Frame4.BorderSizePixel = 0;
    Frame4.BackgroundColor3 = Color3_fromRGB_ret;
    Frame4.ZIndex = 2;
    Frame4.Parent = Frame2;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Bottom";
    Frame5.BorderSizePixel = 0;
    Frame5.BackgroundColor3 = Color3_fromRGB_ret;
    Frame5.ZIndex = 2;
    Frame5.Parent = Frame2;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Left";
    Frame6.BorderSizePixel = 0;
    Frame6.BackgroundColor3 = Color3_fromRGB_ret;
    Frame6.ZIndex = 2;
    Frame6.Parent = Frame2;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Right";
    Frame7.BorderSizePixel = 0;
    Frame7.BackgroundColor3 = Color3_fromRGB_ret;
    Frame7.ZIndex = 2;
    Frame7.Parent = Frame2;
    local NumberSequence_new_ret = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.497, 0),
        NumberSequenceKeypoint.new(0.503, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    local u39 = {};

    for i, v in ipairs({ 45, 135, -135, -45 }) do
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Bevel";
        Frame8.BorderSizePixel = 0;
        Frame8.BackgroundColor3 = Color3_fromRGB_ret;
        Frame8.ZIndex = 2;
        Frame8.Parent = Frame2;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = v;
        UIGradient.Transparency = NumberSequence_new_ret;
        UIGradient.Parent = Frame8;
        u39[i] = Frame8;
    end;

    local Frame8 = Instance.new("Frame");
    Frame8.Name = "FireflySeal";
    Frame8.Size = UDim2.fromScale(1, 1);
    Frame8.BackgroundTransparency = 1;
    Frame8.Parent = Frame;
    local u40 = {};
    local u41 = {};
    local u42 = {};
    local u43 = {};

    for i = 1, 8 do
        local v44;

        if i % 2 == 0 then
            v44 = Color3_fromRGB_ret2;
        else
            v44 = Color3_fromRGB_ret3;
        end;

        local Frame9 = Instance.new("Frame");
        Frame9.Name = "BronzeEdge";
        Frame9.BorderSizePixel = 0;
        Frame9.BackgroundColor3 = v44;
        Frame9.ZIndex = 3;
        Frame9.Parent = Frame8;
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "EdgeInlay";
        Frame10.BorderSizePixel = 0;
        Frame10.BackgroundColor3 = Color3_fromRGB_ret4;
        Frame10.ZIndex = 4;
        Frame10.Parent = Frame8;
        local v45;

        if i % 2 == 0 then
            v45 = Color3_fromRGB_ret2;
        else
            v45 = Color3_fromRGB_ret3;
        end;

        local Frame11 = Instance.new("Frame");
        Frame11.Name = "SealMark";
        Frame11.BorderSizePixel = 0;
        Frame11.BackgroundColor3 = v45;
        Frame11.ZIndex = 4;
        Frame11.Parent = Frame8;
        Frame9.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame10.AnchorPoint = Frame9.AnchorPoint;
        Frame11.AnchorPoint = Frame9.AnchorPoint;
        u41[i] = Frame9;
        u42[i] = Frame10;
        u40[i] = Frame11;
        local _ = i;
    end;

    for i = 1, 18 do
        local v46;

        if i % 3 == 0 then
            v46 = Color3_fromRGB_ret2;
        else
            v46 = Color3_fromRGB_ret3;
        end;

        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Ember";
        Frame9.BorderSizePixel = 0;
        Frame9.BackgroundColor3 = v46;
        Frame9.ZIndex = 5;
        Frame9.Parent = Frame8;
        Frame9.AnchorPoint = Vector2.new(0.5, 0.5);
        u43[i] = Frame9;
        local _ = i;
    end;

    local u47 = {};

    for i = 1, 4 do
        local v48;

        if i <= 2 then
            v48 = Color3_fromRGB_ret4;
        else
            v48 = Color3_fromRGB_ret2;
        end;

        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Wing";
        Frame9.BorderSizePixel = 0;
        Frame9.BackgroundColor3 = v48;
        Frame9.ZIndex = 5;
        Frame9.Parent = Frame8;
        Frame9.AnchorPoint = Vector2.new(0.5, 0.5);
        u47[i] = Frame9;
        local _ = i;
    end;

    local Frame9 = Instance.new("Frame");
    Frame9.Name = "Firefly";
    Frame9.BorderSizePixel = 0;
    Frame9.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame9.ZIndex = 5;
    Frame9.Parent = Frame8;
    Frame9.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame9.Rotation = 45;
    local u49 = 0;
    local u50 = nil;

    local function releaseWorld(p51: boolean) -- Line: 200
        -- upvalues: u50 (ref), u35 (copy)
        local v52 = u50;

        if not v52 then
            return;
        end;

        u50 = nil;
        v52.camera.CameraType = v52.kind;

        if p51 then
            v52.camera.CFrame = v52.pose;
        end;

        u35:SetAttribute("PetBattleCamera", v52.owned);
    end;

    local function screenSize(p53: userdata?) -- Line: 218
        -- upvalues: Frame (copy)
        local AbsoluteSize = Frame.AbsoluteSize;

        if AbsoluteSize.X > 1 and AbsoluteSize.Y > 1 then
            return AbsoluteSize;
        end;

        if p53 then
            return p53.ViewportSize;
        end;

        return Vector2.new(960, 540);
    end;

    local function project(p54: userdata?, p55: vector?, p56, p57: boolean) -- Line: 223
        -- upvalues: GuiService (ref)
        local Vector2_new_ret = Vector2.new(p56.X * 0.5, p56.Y * (p57 and 0.54 or 0.5));

        if not (p54 and p55) then
            return Vector2_new_ret;
        end;

        local v58 = p54:WorldToViewportPoint(p55);

        if v58.Z <= 0 then
            return Vector2_new_ret;
        end;

        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local InsetArea2 = GuiService:GetInsetArea(Enum.ScreenInsets.None);
        local v59 = InsetArea.Min - InsetArea2.Min;

        return Vector2.new(math.clamp(v58.X + v59.X, p56.X * 0.1, p56.X * 0.9), (math.clamp(v58.Y + v59.Y, p56.Y * 0.15, p56.Y * 0.82)));
    end;

    local function drawMask(p60, p61, p62: number) -- Line: 235
        -- upvalues: Frame2 (copy), Frame3 (copy), Frame4 (copy), Frame5 (copy), Frame6 (copy), Frame7 (copy), u39 (copy)
        Frame2.Visible = true;
        Frame3.Visible = p62 <= 1;

        if Frame3.Visible then
            Frame4.Visible = false;
            Frame5.Visible = false;
            Frame6.Visible = false;
            Frame7.Visible = false;

            for _, v in ipairs(u39) do
                v.Visible = false;
            end;

            return;
        end;

        local v63 = p60.X - p62;
        local v64 = p60.Y - p62;
        local v65 = p62 * 2;
        local v66 = p62 * 0.5857864376269049;
        local v67 = Frame4;
        local X = p61.X;
        local v68;

        if X > 0 then
            v68 = v64 > 0;
        else
            v68 = false;
        end;

        v67.Visible = v68;

        if v67.Visible then
            v67.Position = UDim2.fromOffset(0, 0);
            v67.Size = UDim2.fromOffset(X, v64);
        end;

        local v69 = Frame5;
        local v70 = v64 + v65 - 0.4;
        local X2 = p61.X;
        local v71 = p61.Y - v64 - v65 + 0.4;
        local v72;

        if X2 > 0 then
            v72 = v71 > 0;
        else
            v72 = false;
        end;

        v69.Visible = v72;

        if v69.Visible then
            v69.Position = UDim2.fromOffset(0, v70);
            v69.Size = UDim2.fromOffset(X2, v71);
        end;

        local v73 = Frame6;
        local v74 = v64 - 0.4;
        local v75 = v63 + 0.4;
        local v76 = v65 + 0.8;
        local v77;

        if v75 > 0 then
            v77 = v76 > 0;
        else
            v77 = false;
        end;

        v73.Visible = v77;

        if v73.Visible then
            v73.Position = UDim2.fromOffset(0, v74);
            v73.Size = UDim2.fromOffset(v75, v76);
        end;

        local v78 = Frame7;
        local v79 = v63 + v65 - 0.4;
        local v80 = v64 - 0.4;
        local v81 = p61.X - v63 - v65 + 0.4;
        local v82 = v65 + 0.8;
        local v83;

        if v81 > 0 then
            v83 = v82 > 0;
        else
            v83 = false;
        end;

        v78.Visible = v83;

        if v78.Visible then
            v78.Position = UDim2.fromOffset(v79, v80);
            v78.Size = UDim2.fromOffset(v81, v82);
        end;

        local v84 = u39[1];
        local v85;

        if v66 > 0 then
            v85 = v66 > 0;
        else
            v85 = false;
        end;

        v84.Visible = v85;

        if v84.Visible then
            v84.Position = UDim2.fromOffset(v63, v64);
            v84.Size = UDim2.fromOffset(v66, v66);
        end;

        local v86 = u39[2];
        local v87 = v63 + v65 - v66;
        local v88;

        if v66 > 0 then
            v88 = v66 > 0;
        else
            v88 = false;
        end;

        v86.Visible = v88;

        if v86.Visible then
            v86.Position = UDim2.fromOffset(v87, v64);
            v86.Size = UDim2.fromOffset(v66, v66);
        end;

        local v89 = u39[3];
        local v90 = v63 + v65 - v66;
        local v91 = v64 + v65 - v66;
        local v92;

        if v66 > 0 then
            v92 = v66 > 0;
        else
            v92 = false;
        end;

        v89.Visible = v92;

        if v89.Visible then
            v89.Position = UDim2.fromOffset(v90, v91);
            v89.Size = UDim2.fromOffset(v66, v66);
        end;

        local v93 = u39[4];
        local v94 = v64 + v65 - v66;
        local v95;

        if v66 > 0 then
            v95 = v66 > 0;
        else
            v95 = false;
        end;

        v93.Visible = v95;

        if v93.Visible then
            v93.Position = UDim2.fromOffset(v63, v94);
            v93.Size = UDim2.fromOffset(v66, v66);
        end;
    end;

    local function drawRing(p96, p97: number, p98: number, p99: number, p100: number) -- Line: 256
        -- upvalues: u41 (copy), u42 (copy), u40 (copy), u2 (ref)
        if p97 <= 2 then
            for i, v in ipairs(u41) do
                local v101 = u42[i];
                local v102 = u40[i];
                v.Visible = false;
                v101.Visible = false;
                v102.Visible = false;
            end;

            return;
        end;

        local math_cos_ret = math.cos(p98);
        local math_sin_ret = math.sin(p98);

        for i, v in ipairs(u2) do
            local v103 = u2[i % 8 + 1];
            local v104 = p96 + Vector2.new(v.X * math_cos_ret - v.Y * math_sin_ret, v.X * math_sin_ret + v.Y * math_cos_ret) * p97;
            local v105 = p96 + Vector2.new(v103.X * math_cos_ret - v103.Y * math_sin_ret, v103.X * math_sin_ret + v103.Y * math_cos_ret) * p97;
            local v106 = u41[i];
            local v107 = u42[i];
            local v108 = u40[i];
            local v109 = (v104 + v105) * 0.5;
            local Unit = (v109 - p96).Unit;
            v106.Visible = true;
            v107.Visible = p97 > 4;
            v108.Visible = p97 > 12;
            v106.BackgroundTransparency = 1 - p99 * 0.88;
            v107.BackgroundTransparency = 1 - p99 * 0.78;
            v108.BackgroundTransparency = 1 - p99 * 0.78;
            local v110 = p100 * 6;
            local v111 = v105 - v104;
            local v112 = (v104 + v105) * 0.5;
            v106.Position = UDim2.fromOffset(v112.X, v112.Y);
            v106.Size = UDim2.fromOffset(v111.Magnitude + v110, v110);
            local math_atan2_ret = math.atan2(v111.Y, v111.X);
            v106.Rotation = math.deg(math_atan2_ret);
            local v113 = p100 * 2;
            local v114 = v105 - v104;
            local v115 = (v104 + v105) * 0.5;
            v107.Position = UDim2.fromOffset(v115.X, v115.Y);
            v107.Size = UDim2.fromOffset(v114.Magnitude + v113, v113);
            local math_atan2_ret2 = math.atan2(v114.Y, v114.X);
            v107.Rotation = math.deg(math_atan2_ret2);
            local v116 = v109 + Unit * (p100 * 7);
            local v117 = v109 + Unit * (p100 * 15);
            local v118 = p100 * 2.5;
            local v119 = v117 - v116;
            local v120 = (v116 + v117) * 0.5;
            v108.Position = UDim2.fromOffset(v120.X, v120.Y);
            v108.Size = UDim2.fromOffset(v119.Magnitude + v118, v118);
            local math_atan2_ret3 = math.atan2(v119.Y, v119.X);
            v108.Rotation = math.deg(math_atan2_ret3);
        end;
    end;

    local function drawEmbers(p121, p122: number, p123: number, p124: boolean, p125: number) -- Line: 281
        -- upvalues: u43 (copy)
        for i, v in ipairs(u43) do
            local v126;

            if p124 then
                v126 = p123 * 0.55;
            else
                v126 = p123 * -1.3;
            end;

            local v127 = i * 2.39996 + v126;
            local Vector2_new_ret = Vector2.new(math.cos(v127), (math.sin(v127)));
            local v128;

            if p124 then
                v128 = p123 + 1;
            else
                v128 = 1 - p123 * 0.65;
            end;

            local v129 = p121 + Vector2_new_ret * (p122 + (i * 23 % 37 + 13) * p125 * v128);
            local v130;

            if p124 then
                v130 = p123 * 15 + 6;
            else
                v130 = 13 - p123 * 7;
            end;

            local v131 = v129 - Vector2_new_ret * (v130 * p125);
            local v132 = (i % 3 + 2) * p125;
            local v133 = v131 - v129;
            local v134 = (v129 + v131) * 0.5;
            v.Position = UDim2.fromOffset(v134.X, v134.Y);
            v.Size = UDim2.fromOffset(v133.Magnitude + v132, v132);
            local math_atan2_ret = math.atan2(v133.Y, v133.X);
            v.Rotation = math.deg(math_atan2_ret);
            v.Visible = true;
            local v135;

            if p124 then
                v135 = math.clamp(p123 * 0.8 + 0.16, 0, 1);
            else
                v135 = 0.7 - p123 * 0.52;
            end;

            v.BackgroundTransparency = v135;
        end;
    end;

    local function drawFirefly(p136, p137: number, p138: number) -- Line: 294
        -- upvalues: Frame9 (copy), u47 (copy), u3 (ref)
        Frame9.Position = UDim2.fromOffset(p136.X, p136.Y);
        Frame9.Size = UDim2.fromOffset(p137 * 10, p137 * 17);
        Frame9.BackgroundTransparency = p138;

        for i, v in ipairs(u47) do
            local v139 = p136 + u3[i] * p137;
            local v140 = p136 + Vector2.new(0, i <= 2 and -2 or 3) * p137;
            local v141 = (i <= 2 and 4 or 3) * p137;
            local v142 = v139 - v140;
            local v143 = (v140 + v139) * 0.5;
            v.Position = UDim2.fromOffset(v143.X, v143.Y);
            v.Size = UDim2.fromOffset(v142.Magnitude + v141, v141);
            local math_atan2_ret = math.atan2(v142.Y, v142.X);
            v.Rotation = math.deg(math_atan2_ret);
            v.BackgroundTransparency = p138;
        end;
    end;

    local function reveal(p144: number, p145, p146: vector?) -- Line: 307
        -- upvalues: u49 (ref), Frame (copy), project (copy), drawMask (copy), drawRing (copy), drawEmbers (copy), drawFirefly (copy), RunService (ref), ScreenGui (copy)
        local os_clock_ret = os.clock();

        while p144 == u49 do
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local AbsoluteSize = Frame.AbsoluteSize;

            if AbsoluteSize.X <= 1 or AbsoluteSize.Y <= 1 then
                if workspace_CurrentCamera then
                    AbsoluteSize = workspace_CurrentCamera.ViewportSize;
                else
                    AbsoluteSize = Vector2.new(960, 540);
                end;
            end;

            local v147 = math.min(AbsoluteSize.X, AbsoluteSize.Y) / 530;
            local math_clamp_ret = math.clamp(v147, 0.6, 1.55);
            local v148 = (os.clock() - os_clock_ret) / 0.49;
            local math_clamp_ret2 = math.clamp(v148, 0, 1);
            local v149 = (p145 * AbsoluteSize):Lerp(project(workspace_CurrentCamera, p146, AbsoluteSize, true), 1 - (1 - math.min(1, math_clamp_ret2 * 2.6)) ^ 3);
            local v150 = (AbsoluteSize.X + AbsoluteSize.Y) * (math_clamp_ret2 * 0.06 + math_clamp_ret2 ^ 1.85 * 0.94);
            drawMask(v149, AbsoluteSize, v150);
            drawRing(v149, v150, 0, 1 - math_clamp_ret2 * 0.72, math_clamp_ret);
            drawEmbers(v149, v150 * 0.9, math_clamp_ret2, true, math_clamp_ret);
            drawFirefly(v149, math_clamp_ret * (math_clamp_ret2 * 0.34 + 1.06), (math.min(1, math_clamp_ret2 * 4)));
            RunService.PreRender:Wait();

            if os.clock() - os_clock_ret >= 0.49 then
                if p144 ~= u49 then
                    return false;
                end;

                ScreenGui.Enabled = false;

                return true;
            end;
        end;

        return false;
    end;

    local function playerPoint() -- Line: 403
        -- upvalues: u36 (copy)
        local Character = u36.Character;

        if Character then
            Character = Character:FindFirstChild("TopianVisualRoot") or Character.PrimaryPart;
        end;

        if Character and Character:IsA("BasePart") then
            return Character.Position;
        end;

        return nil;
    end;

    return {
        Play = function(p151: function) -- Line: 329, Name: play
            -- upvalues: u49 (ref), u35 (copy), RunService (ref), GuiService (ref), worldFocus (ref), u36 (copy), u50 (ref), Frame2 (copy), ScreenGui (copy), GameAudio (ref), Frame (copy), project (copy), drawRing (copy), drawEmbers (copy), drawFirefly (copy), drawMask (copy), u41 (copy), u42 (copy), u40 (copy), u43 (copy), reveal (copy)
            u49 = u49 + 1;
            local v152 = u49;
            local v153 = os.clock() + 0.36;

            while u35:GetAttribute("DialogVisible") == true and os.clock() < v153 do
                RunService.Heartbeat:Wait();

                if v152 ~= u49 then
                    return false;
                end;
            end;

            if GuiService.ReducedMotionEnabled then
                p151(0);

                return true;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v154;

            if workspace_CurrentCamera then
                v154 = worldFocus(u36, workspace_CurrentCamera);
            else
                v154 = nil;
            end;

            if workspace_CurrentCamera and v154 then
                u50 = {
                    camera = workspace_CurrentCamera,
                    pose = workspace_CurrentCamera.CFrame,
                    kind = workspace_CurrentCamera.CameraType,
                    owned = u35:GetAttribute("PetBattleCamera")
                };
                u35:SetAttribute("PetBattleCamera", true);
                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            end;

            Frame2.Visible = false;
            ScreenGui.Enabled = true;
            GameAudio.Play("BattleAirRelease", nil, 0.56);
            local os_clock_ret = os.clock();
            local _ = Vector2.zero;

            while v152 == u49 do
                local v155 = os.clock() - os_clock_ret;
                local math_clamp_ret = math.clamp(v155 / 0.26, 0, 1);
                local math_clamp_ret2 = math.clamp((v155 - 0.26) / 0.22, 0, 1);
                local AbsoluteSize = Frame.AbsoluteSize;

                if AbsoluteSize.X <= 1 or AbsoluteSize.Y <= 1 then
                    if workspace_CurrentCamera then
                        AbsoluteSize = workspace_CurrentCamera.ViewportSize;
                    else
                        AbsoluteSize = Vector2.new(960, 540);
                    end;
                end;

                local v156 = math.min(AbsoluteSize.X, AbsoluteSize.Y) / 530;
                local math_clamp_ret3 = math.clamp(v156, 0.6, 1.55);
                local v157 = u50;

                if v157 and v154 then
                    v157.camera.CFrame = v157.pose + (v154 - v157.pose.Position) * (math_clamp_ret ^ 2 * 0.26 + math_clamp_ret2 ^ 2 * 0.15);
                end;

                local v158 = project(workspace_CurrentCamera, v154, AbsoluteSize, false);

                if math_clamp_ret2 == 0 then
                    local v159 = (128 - (1 - (1 - math_clamp_ret) ^ 3) * 42) * math_clamp_ret3;
                    drawRing(v158, v159, (1 - math_clamp_ret) ^ 2 * -0.53, math_clamp_ret * 0.62 + 0.38, math_clamp_ret3);
                    drawEmbers(v158, v159, math_clamp_ret, false, math_clamp_ret3);
                    drawFirefly(v158, math_clamp_ret3 * (math_clamp_ret * 0.25 + 0.7), 0.72 - math_clamp_ret * 0.38);
                else
                    local v160 = (AbsoluteSize.X + AbsoluteSize.Y) * (1 - math_clamp_ret2) ^ 2;
                    drawMask(v158, AbsoluteSize, v160);
                    local math_min_ret = math.min(v160, math_clamp_ret3 * 86 * (1 - math_clamp_ret2) + math_clamp_ret3 * 25);
                    drawRing(v158, math_min_ret, 0, 1, math_clamp_ret3);
                    drawEmbers(v158, math_min_ret, 1, false, math_clamp_ret3);
                    drawFirefly(v158, math_clamp_ret3 * ((1 - (1 - math_clamp_ret2) ^ 3) * 0.18 + 1), 0);
                end;

                RunService.PreRender:Wait();

                if os.clock() - os_clock_ret >= 0.48 then
                    if v152 ~= u49 then
                        return false;
                    end;

                    local AbsoluteSize2 = Frame.AbsoluteSize;

                    if AbsoluteSize2.X <= 1 or AbsoluteSize2.Y <= 1 then
                        if workspace_CurrentCamera then
                            AbsoluteSize2 = workspace_CurrentCamera.ViewportSize;
                        else
                            AbsoluteSize2 = Vector2.new(960, 540);
                        end;
                    end;

                    local Vector2_new_ret = Vector2.new(v158.X / math.max(1, AbsoluteSize2.X), v158.Y / math.max(1, AbsoluteSize2.Y));
                    drawMask(v158, AbsoluteSize2, 0);

                    for i, v in ipairs(u41) do
                        local v161 = u42[i];
                        local v162 = u40[i];
                        v.Visible = false;
                        v161.Visible = false;
                        v162.Visible = false;
                    end;

                    for _, v in ipairs(u43) do
                        v.Visible = false;
                    end;

                    drawFirefly(v158, 1.06, 0);
                    RunService.PreRender:Wait();

                    if v152 ~= u49 then
                        return false;
                    end;

                    local v163 = u50;

                    if v163 then
                        u50 = nil;
                        v163.camera.CameraType = v163.kind;
                        u35:SetAttribute("PetBattleCamera", v163.owned);
                    end;

                    local v164 = p151(0.49);
                    GameAudio.Play("BattleGong", nil, 0.32);
                    RunService.PreRender:Wait();

                    return reveal(v152, Vector2_new_ret, v164);
                end;
            end;

            return false;
        end,

        PlayReturn = function(p165: function) -- Line: 409, Name: playReturn
            -- upvalues: u49 (ref), GuiService (ref), Frame2 (copy), ScreenGui (copy), GameAudio (ref), Frame (copy), drawMask (copy), drawRing (copy), drawEmbers (copy), drawFirefly (copy), RunService (ref), u41 (copy), u42 (copy), u40 (copy), u43 (copy), reveal (copy), u36 (copy)
            u49 = u49 + 1;
            local v166 = u49;

            if GuiService.ReducedMotionEnabled then
                p165();

                return true;
            end;

            Frame2.Visible = false;
            ScreenGui.Enabled = true;
            GameAudio.Play("BattleAirRelease", nil, 0.56);
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local os_clock_ret = os.clock();
            local _ = Vector2.zero;
            local AbsoluteSize = Frame.AbsoluteSize;

            if AbsoluteSize.X <= 1 or AbsoluteSize.Y <= 1 then
                if workspace_CurrentCamera then
                    local _ = workspace_CurrentCamera.ViewportSize;
                else
                    Vector2.new(960, 540);
                end;
            end;

            while v166 == u49 do
                local v167 = (os.clock() - os_clock_ret) / 0.36;
                local math_clamp_ret = math.clamp(v167, 0, 1);
                local AbsoluteSize2 = Frame.AbsoluteSize;

                if AbsoluteSize2.X <= 1 or AbsoluteSize2.Y <= 1 then
                    if workspace_CurrentCamera then
                        AbsoluteSize2 = workspace_CurrentCamera.ViewportSize;
                    else
                        AbsoluteSize2 = Vector2.new(960, 540);
                    end;
                end;

                local v168 = math.min(AbsoluteSize2.X, AbsoluteSize2.Y) / 530;
                local math_clamp_ret2 = math.clamp(v168, 0.6, 1.55);
                local Vector2_new_ret = Vector2.new(AbsoluteSize2.X * 0.5, AbsoluteSize2.Y * 0.5);
                local v169 = (AbsoluteSize2.X + AbsoluteSize2.Y) * (1 - (1 - (1 - math_clamp_ret) ^ 3)) ^ 1.6;
                drawMask(Vector2_new_ret, AbsoluteSize2, v169);
                local math_min_ret = math.min(v169, math_clamp_ret2 * 86 * (1 - math_clamp_ret) + math_clamp_ret2 * 25);
                drawRing(Vector2_new_ret, math_min_ret, math_clamp_ret * 0.53, math_clamp_ret * 0.5 + 0.5, math_clamp_ret2);
                drawEmbers(Vector2_new_ret, math_min_ret, math_clamp_ret, false, math_clamp_ret2);
                drawFirefly(Vector2_new_ret, math_clamp_ret2 * (math_clamp_ret * 0.26 + 0.8), 0.6 - math_clamp_ret * 0.6);
                RunService.PreRender:Wait();

                if os.clock() - os_clock_ret >= 0.36 then
                    if v166 ~= u49 then
                        return false;
                    end;

                    drawMask(Vector2_new_ret, AbsoluteSize2, 0);

                    for i, v in ipairs(u41) do
                        local v170 = u42[i];
                        local v171 = u40[i];
                        v.Visible = false;
                        v170.Visible = false;
                        v171.Visible = false;
                    end;

                    for _, v in ipairs(u43) do
                        v.Visible = false;
                    end;

                    drawFirefly(Vector2_new_ret, 1.06, 0);
                    RunService.PreRender:Wait();

                    if v166 ~= u49 then
                        return false;
                    end;

                    p165();
                    RunService.PreRender:Wait();
                    RunService.PreRender:Wait();

                    if v166 ~= u49 then
                        return false;
                    end;

                    local Vector2_new_ret2 = Vector2.new(0.5, 0.5);
                    local Character = u36.Character;

                    if Character then
                        Character = Character:FindFirstChild("TopianVisualRoot") or Character.PrimaryPart;
                    end;

                    local v172;

                    if Character and Character:IsA("BasePart") then
                        v172 = Character.Position;
                    else
                        v172 = nil;
                    end;

                    return reveal(v166, Vector2_new_ret2, v172);
                end;
            end;

            return false;
        end,

        Cancel = function() -- Line: 212, Name: cancel
            -- upvalues: u49 (ref), ScreenGui (copy), u50 (ref), u35 (copy)
            u49 = u49 + 1;
            ScreenGui.Enabled = false;
            local v173 = u50;

            if not v173 then
                return;
            end;

            u50 = nil;
            v173.camera.CameraType = v173.kind;
            v173.camera.CFrame = v173.pose;
            u35:SetAttribute("PetBattleCamera", v173.owned);
        end
    };
end;

return v1;