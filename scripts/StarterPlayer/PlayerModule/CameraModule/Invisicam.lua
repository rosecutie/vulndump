-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserFlag = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil").getUserFlag("UserPlayerModuleEngineAPI");
local u1 = {
    LIMBS = 2,
    MOVEMENT = 3,
    CORNERS = 4,
    CIRCLE1 = 5,
    CIRCLE2 = 6,
    LIMBMOVE = 7,
    SMART_CIRCLE = 8,
    CHAR_OUTLINE = 9
};
local u2 = {
    Head = true,
    ["Left Arm"] = true,
    ["Right Arm"] = true,
    ["Left Leg"] = true,
    ["Right Leg"] = true,
    LeftLowerArm = true,
    RightLowerArm = true,
    LeftUpperLeg = true,
    RightUpperLeg = true
};
local u3 = { Vector3.new(1, 1, -1), Vector3.new(1, -1, -1), Vector3.new(-1, -1, -1), Vector3.new(-1, 1, -1) };
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
local RaycastParams_new_ret2 = RaycastParams.new();
RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;

local function AssertTypes(p4, ...) -- Line: 74
    local v5 = {};
    local v6 = "";

    for _, v in pairs({ ... }) do
        v5[v] = true;
        v6 = v6 .. (v6 == "" and "" or " or ") .. v;
    end;

    local v7 = type(p4);
    assert(v5[v7], v6 .. " type expected, got: " .. v7);
end;

local function Det3x3(p8: number, p9: number, p10: number, p11: number, p12: number, p13: number, p14: number, p15: number, p16: number) -- Line: 86
    return p8 * (p12 * p16 - p13 * p15) - p9 * (p11 * p16 - p13 * p14) + p10 * (p11 * p15 - p12 * p14);
end;

local function RayIntersection(p17: vector, p18: vector, p19: vector, p20: vector) -- Line: 104
    local v21 = p18:Cross(p20);
    local v22 = p19.X - p17.X;
    local v23 = p19.Y - p17.Y;
    local v24 = p19.Z - p17.Z;
    local Y = p18.Y;
    local v25 = -p20.Y;
    local Y2 = v21.Y;
    local Z = p18.Z;
    local v26 = -p20.Z;
    local Z2 = v21.Z;
    local v27 = p18.X * (v25 * Z2 - Y2 * v26) - -p20.X * (Y * Z2 - Y2 * Z) + v21.X * (Y * v26 - v25 * Z);

    if v27 == 0 then
        return Vector3.new(0, 0, 0);
    end;

    local v28 = -p20.Y;
    local Y3 = v21.Y;
    local v29 = -p20.Z;
    local Z3 = v21.Z;
    local Y4 = p18.Y;
    local Y5 = v21.Y;
    local Z4 = p18.Z;
    local Z5 = v21.Z;
    local v30 = p17 + (v22 * (v28 * Z3 - Y3 * v29) - -p20.X * (v23 * Z3 - Y3 * v24) + v21.X * (v23 * v29 - v28 * v24)) / v27 * p18;
    local v31 = p19 + (p18.X * (v23 * Z5 - Y5 * v24) - v22 * (Y4 * Z5 - Y5 * Z4) + v21.X * (Y4 * v24 - v23 * Z4)) / v27 * p20;

    return (v31 - v30).Magnitude >= 0.25 and Vector3.new(0, 0, 0) or v30 + (v31 - v30) * 0.5;
end;

local BaseOcclusion = require(script.Parent:WaitForChild("BaseOcclusion"));
local u32 = setmetatable({}, BaseOcclusion);
u32.__index = u32;

function u32.new() -- Line: 136
    -- upvalues: BaseOcclusion (copy), u32 (copy), u1 (copy)
    local v33 = BaseOcclusion.new();
    local v34 = setmetatable(v33, u32);
    v34.char = nil;
    v34.humanoidRootPart = nil;
    v34.torsoPart = nil;
    v34.headPart = nil;
    v34.childAddedConn = nil;
    v34.childRemovedConn = nil;
    v34.behaviors = {};
    v34.behaviors[u1.LIMBS] = v34.LimbBehavior;
    v34.behaviors[u1.MOVEMENT] = v34.MoveBehavior;
    v34.behaviors[u1.CORNERS] = v34.CornerBehavior;
    v34.behaviors[u1.CIRCLE1] = v34.CircleBehavior;
    v34.behaviors[u1.CIRCLE2] = v34.CircleBehavior;
    v34.behaviors[u1.LIMBMOVE] = v34.LimbMoveBehavior;
    v34.behaviors[u1.SMART_CIRCLE] = v34.SmartCircleBehavior;
    v34.behaviors[u1.CHAR_OUTLINE] = v34.CharacterOutlineBehavior;
    v34.mode = u1.SMART_CIRCLE;
    v34.behaviorFunction = v34.SmartCircleBehavior;
    v34.savedHits = {};
    v34.trackedLimbs = {};
    v34.camera = game.Workspace.CurrentCamera;
    v34.enabled = false;

    return v34;
end;

function u32.Enable(p35, p36) -- Line: 169
    p35.enabled = p36;

    if not p36 then
        p35:Cleanup();
    end;
end;

function u32.GetOcclusionMode(p37) -- Line: 177
    return Enum.DevCameraOcclusionMode.Invisicam;
end;

function u32.LimbBehavior(p38, p39) -- Line: 183
    for i, _ in pairs(p38.trackedLimbs) do
        p39[#p39 + 1] = i.Position;
    end;
end;

function u32.MoveBehavior(p40, p41) -- Line: 189
    for i = 1, 3 do
        local Position = p40.humanoidRootPart.Position;
        local Velocity = p40.humanoidRootPart.Velocity;
        local v42 = Vector3.new(Velocity.X, 0, Velocity.Z).Magnitude / 2;
        p41[#p41 + 1] = Position + (i - 1) * p40.humanoidRootPart.CFrame.lookVector * v42;
        local _ = i;
    end;
end;

function u32.CornerBehavior(p43, p44) -- Line: 198
    -- upvalues: u3 (copy)
    local CFrame2 = p43.humanoidRootPart.CFrame;
    local Position = CFrame2.Position;
    local v45 = CFrame2 - Position;
    local v46 = p43.char:GetExtentsSize() / 2;
    p44[#p44 + 1] = Position;

    for i = 1, #u3 do
        p44[#p44 + 1] = Position + v45 * (v46 * u3[i]);
        local _ = i;
    end;
end;

function u32.CircleBehavior(p47, p48) -- Line: 209
    -- upvalues: u1 (copy)
    local v49;

    if p47.mode == u1.CIRCLE1 then
        v49 = p47.humanoidRootPart.CFrame;
    else
        local CoordinateFrame = p47.camera.CoordinateFrame;
        v49 = CoordinateFrame - CoordinateFrame.Position + p47.humanoidRootPart.Position;
    end;

    p48[#p48 + 1] = v49.Position;

    for i = 0, 9 do
        local v50 = 0.6283185307179586 * i;
        local math_cos_ret = math.cos(v50);
        local math_sin_ret = math.sin(v50);
        local v51 = Vector3.new(math_cos_ret, math_sin_ret, 0) * 3;
        p48[#p48 + 1] = v49 * v51;
        local _ = i;
    end;
end;

function u32.LimbMoveBehavior(p52, p53) -- Line: 225
    p52:LimbBehavior(p53);
    p52:MoveBehavior(p53);
end;

function u32.CharacterOutlineBehavior(p54, p55) -- Line: 230
    -- upvalues: RaycastParams_new_ret2 (copy)
    local unit = p54.torsoPart.CFrame.upVector.unit;
    local unit2 = p54.torsoPart.CFrame.rightVector.unit;
    p55[#p55 + 1] = p54.torsoPart.CFrame.Position;
    p55[#p55 + 1] = p54.torsoPart.CFrame.Position + unit;
    p55[#p55 + 1] = p54.torsoPart.CFrame.Position - unit;
    p55[#p55 + 1] = p54.torsoPart.CFrame.Position + unit2;
    p55[#p55 + 1] = p54.torsoPart.CFrame.Position - unit2;

    if p54.headPart then
        p55[#p55 + 1] = p54.headPart.CFrame.Position;
    end;

    local CFrame_new_ret = CFrame.new(Vector3.new(0, 0, 0), (Vector3.new(p54.camera.CoordinateFrame.lookVector.X, 0, p54.camera.CoordinateFrame.lookVector.Z)));
    local v56 = p54.torsoPart and p54.torsoPart.Position or p54.humanoidRootPart.Position;
    local v57 = { p54.torsoPart };

    if p54.headPart then
        v57[#v57 + 1] = p54.headPart;
    end;

    for i = 1, 24 do
        local v58 = 6.283185307179586 * i / 24;
        local math_cos_ret = math.cos(v58);
        local math_sin_ret = math.sin(v58);
        local v59 = CFrame_new_ret * (Vector3.new(math_cos_ret, math_sin_ret, 0) * 3);
        local X = v59.X;
        local math_max_ret = math.max(v59.Y, -2.25);
        local Vector3_new_ret = Vector3.new(X, math_max_ret, v59.Z);
        RaycastParams_new_ret2.FilterDescendantsInstances = v57;
        local v60 = game.Workspace:Raycast(v56 + Vector3_new_ret, -3 * Vector3_new_ret, RaycastParams_new_ret2);
        local v61;

        if v60 then
            local Position = v60.Position;
            p55[#p55 + 1] = Position + 0.2 * (v56 - Position).unit;
            v61 = i;
        else
            v61 = i;
        end;
    end;
end;

function u32.SmartCircleBehavior(p62, p63) -- Line: 273
    -- upvalues: RaycastParams_new_ret (copy), RayIntersection (copy)
    local unit = p62.torsoPart.CFrame.upVector.unit;
    local unit2 = p62.torsoPart.CFrame.rightVector.unit;
    p63[#p63 + 1] = p62.torsoPart.CFrame.Position;
    p63[#p63 + 1] = p62.torsoPart.CFrame.Position + unit;
    p63[#p63 + 1] = p62.torsoPart.CFrame.Position - unit;
    p63[#p63 + 1] = p62.torsoPart.CFrame.Position + unit2;
    p63[#p63 + 1] = p62.torsoPart.CFrame.Position - unit2;

    if p62.headPart then
        p63[#p63 + 1] = p62.headPart.CFrame.Position;
    end;

    local v64 = p62.camera.CFrame - p62.camera.CFrame.Position;
    local v65 = Vector3.new(0, 0.5, 0) + (p62.torsoPart and p62.torsoPart.Position or p62.humanoidRootPart.Position);

    for i = 1, 24 do
        local v66 = 0.2617993877991494 * i - 1.5707963267948966;
        local math_cos_ret = math.cos(v66);
        local math_sin_ret = math.sin(v66);
        local v67 = v65 + v64 * (Vector3.new(math_cos_ret, math_sin_ret, 0) * 2.5);
        local v68 = v67 - p62.camera.CFrame.Position;
        RaycastParams_new_ret.FilterDescendantsInstances = { p62.char };
        local v69 = game.Workspace:Raycast(v65, v67 - v65, RaycastParams_new_ret);

        if v69 then
            local Normal = v69.Normal;
            local v70 = v69.Position + 0.1 * Normal.unit;
            local v71 = v70 - v65;
            local unit3 = v71:Cross(v68).unit:Cross(Normal).unit;
            local unit4 = (v70 - p62.camera.CFrame.Position).unit;

            if v71.unit:Dot(-unit3) < v71.unit:Dot(unit4) then
                v67 = RayIntersection(v70, unit3, v67, v68);

                if v67.Magnitude > 0 then
                    local v72 = game.Workspace:Raycast(v70, v67 - v70, RaycastParams_new_ret);

                    if v72 then
                        v67 = v72.Position + 0.1 * v72.Normal.Unit;
                    end;
                else
                    v67 = v70;
                end;
            else
                v67 = v70;
            end;

            local v73 = game.Workspace:Raycast(v65, v67 - v65, RaycastParams_new_ret);

            if v73 then
                v67 = v73.Position - 0.1 * (v67 - v65).unit;
            end;
        end;

        p63[#p63 + 1] = v67;
        local _ = i;
    end;
end;

function u32.CheckTorsoReference(p74) -- Line: 359
    if p74.char then
        p74.torsoPart = p74.char:FindFirstChild("Torso");

        if not p74.torsoPart then
            p74.torsoPart = p74.char:FindFirstChild("UpperTorso");

            if not p74.torsoPart then
                p74.torsoPart = p74.char:FindFirstChild("HumanoidRootPart");
            end;
        end;

        p74.headPart = p74.char:FindFirstChild("Head");
    end;
end;

function u32.CharacterAdded(u75: table, p76: userdata, p77: userdata) -- Line: 373
    -- upvalues: Players (copy), u2 (copy)
    if p77 ~= Players.LocalPlayer then
        return;
    end;

    if u75.childAddedConn then
        u75.childAddedConn:Disconnect();
        u75.childAddedConn = nil;
    end;

    if u75.childRemovedConn then
        u75.childRemovedConn:Disconnect();
        u75.childRemovedConn = nil;
    end;

    u75.char = p76;
    u75.trackedLimbs = {};
    u75.childAddedConn = p76.ChildAdded:Connect(function(p78) -- Line: 391, Name: childAdded
        -- upvalues: u2 (ref), u75 (copy)
        if p78:IsA("BasePart") then
            if u2[p78.Name] then
                u75.trackedLimbs[p78] = true;
            end;

            if p78.Name == "Torso" or p78.Name == "UpperTorso" then
                u75.torsoPart = p78;
            end;

            if p78.Name == "Head" then
                u75.headPart = p78;
            end;
        end;
    end);
    u75.childRemovedConn = p76.ChildRemoved:Connect(function(p79) -- Line: 407, Name: childRemoved
        -- upvalues: u75 (copy)
        u75.trackedLimbs[p79] = nil;
        u75:CheckTorsoReference();
    end);

    for _, child in pairs(u75.char:GetChildren()) do
        if child:IsA("BasePart") then
            if u2[child.Name] then
                u75.trackedLimbs[child] = true;
            end;

            if child.Name == "Torso" or child.Name == "UpperTorso" then
                u75.torsoPart = child;
            end;

            if child.Name == "Head" then
                u75.headPart = child;
            end;
        end;
    end;
end;

function u32.SetMode(p80: table, p81: number) -- Line: 421
    -- upvalues: AssertTypes (copy), u1 (copy)
    AssertTypes(p81, "number");

    for _, v in pairs(u1) do
        if v == p81 then
            p80.mode = p81;
            p80.behaviorFunction = p80.behaviors[p80.mode];

            return;
        end;
    end;

    error("Invalid mode number");
end;

function u32.GetObscuredParts(p82) -- Line: 433
    return p82.savedHits;
end;

function u32.Cleanup(p83) -- Line: 438
    for i, v in pairs(p83.savedHits) do
        i.LocalTransparencyModifier = v;
    end;
end;

function u32.Update(u84: table, p85: number, p86, p87, p88: any) -- Line: 444
    -- upvalues: UserFlag (copy)
    local engineInterface = p88.engineInterface;
    local player = engineInterface.player;
    local character = engineInterface.character;

    if UserFlag and (engineInterface.characterChanged and (player and character)) then
        u84:CharacterAdded(character, player);
    end;

    if not (u84.enabled and u84.char) then
        return p86, p87;
    end;

    u84.camera = game.Workspace.CurrentCamera;

    if not u84.humanoidRootPart then
        local v89 = u84.char:FindFirstChildOfClass("Humanoid");

        if v89 and v89.RootPart then
            u84.humanoidRootPart = v89.RootPart;
        else
            u84.humanoidRootPart = u84.char:FindFirstChild("HumanoidRootPart");

            if not u84.humanoidRootPart then
                return p86, p87;
            end;
        end;

        local u90 = nil;
        u90 = u84.humanoidRootPart.AncestryChanged:Connect(function(p91, p92) -- Line: 477
            -- upvalues: u84 (copy), u90 (ref)
            if p91 == u84.humanoidRootPart and not p92 then
                u84.humanoidRootPart = nil;

                if u90 and u90.Connected then
                    u90:Disconnect();
                    u90 = nil;
                end;
            end;
        end);
    end;

    if not u84.torsoPart then
        u84:CheckTorsoReference();

        if not u84.torsoPart then
            return p86, p87;
        end;
    end;

    local v93 = {};
    u84.behaviorFunction(u84, v93);
    local u94 = {};
    local v95 = { u84.char };

    local function add(p96) -- Line: 503
        -- upvalues: u94 (copy), u84 (copy)
        u94[p96] = true;

        if not u84.savedHits[p96] then
            u84.savedHits[p96] = p96.LocalTransparencyModifier;
        end;
    end;

    local PartsObscuringTarget = u84.camera:GetPartsObscuringTarget({ u84.headPart and u84.headPart.CFrame.Position or v93[1], u84.torsoPart and u84.torsoPart.CFrame.Position or v93[2] }, v95);
    local v97 = 0;
    local v98 = {};
    local v99 = 0.75;
    local v100 = 0.75;

    for i = 1, #PartsObscuringTarget do
        local v101 = PartsObscuringTarget[i];
        v97 = v97 + 1;
        v98[v101] = true;
        local _ = i;

        for _, child in pairs(v101:GetChildren()) do
            if child:IsA("Decal") or child:IsA("Texture") then
                v97 = v97 + 1;
                break;
            end;
        end;
    end;

    if v97 > 0 then
        v99 = math.pow(0.375 / v97 + 0.375, 1 / v97);
        v100 = math.pow(0.25 / v97 + 0.25, 1 / v97);
    end;

    local PartsObscuringTarget2 = u84.camera:GetPartsObscuringTarget(v93, v95);
    local v102 = {};

    for i = 1, #PartsObscuringTarget2 do
        local v103 = PartsObscuringTarget2[i];
        v102[v103] = v98[v103] and v99 and v99 or v100;

        if v103.Transparency < v102[v103] then
            u94[v103] = true;

            if not u84.savedHits[v103] then
                u84.savedHits[v103] = v103.LocalTransparencyModifier;
            end;
        end;

        local _ = i;

        for _, child in pairs(v103:GetChildren()) do
            if (child:IsA("Decal") or child:IsA("Texture")) and child.Transparency < v102[v103] then
                v102[child] = v102[v103];
                u94[child] = true;

                if not u84.savedHits[child] then
                    u84.savedHits[child] = child.LocalTransparencyModifier;
                end;
            end;
        end;
    end;

    for i, v in pairs(u84.savedHits) do
        if u94[i] then
            i.LocalTransparencyModifier = i.Transparency < 1 and ((v102[i] - i.Transparency) / (1 - i.Transparency) or 0) or 0;
        else
            i.LocalTransparencyModifier = v;
            u84.savedHits[i] = nil;
        end;
    end;

    return p86, p87;
end;

return u32;