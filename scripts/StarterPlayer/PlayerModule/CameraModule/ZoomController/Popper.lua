-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local CommonUtils = require(script.Parent.Parent.Parent:WaitForChild("CommonUtils"));
local v1 = CommonUtils.get("FlagUtil");
local v2 = CommonUtils.get("CameraWrapper");
local v3 = CommonUtils.get("ConnectionUtil");
local UserFlag = v1.getUserFlag("UserCurrentCameraUpdate2");
local UserFlag2 = v1.getUserFlag("UserPlayerConnectionMemoryLeak");
local u4;

if UserFlag then
    u4 = v2.new();
else
    u4 = nil;
end;

local u5;

if UserFlag then
    u5 = nil;
else
    u5 = game.Workspace.CurrentCamera;
end;

if UserFlag then
    u4:Enable();
end;

local math_min = math.min;
local math_tan = math.tan;
local math_rad = math.rad;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.IgnoreWater = true;
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.RespectCanCollide = true;
local RaycastParams_new_ret2 = RaycastParams.new();
RaycastParams_new_ret2.IgnoreWater = true;
RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
local u6;

if UserFlag2 then
    u6 = v3.new();
else
    u6 = nil;
end;

local function getTotalTransparency(p7) -- Line: 41
    return 1 - (1 - p7.Transparency) * (1 - p7.LocalTransparencyModifier);
end;

local u8 = nil;
local u9 = nil;
local u10;

if UserFlag then
    local function updateProjection() -- Line: 49
        -- upvalues: u4 (copy), math_rad (copy), u9 (ref), math_tan (copy), u8 (ref)
        local Camera = u4:getCamera();
        local v11 = math_rad(Camera.FieldOfView);
        local ViewportSize = Camera.ViewportSize;
        local v12 = ViewportSize.X / ViewportSize.Y;
        u9 = math_tan(v11 / 2) * 2;
        u8 = v12 * u9;
    end;

    u4:Connect("FieldOfView", updateProjection);
    u4:Connect("ViewportSize", updateProjection);
    local Camera = u4:getCamera();
    local v13 = math_rad(Camera.FieldOfView);
    local ViewportSize = Camera.ViewportSize;
    local v14 = ViewportSize.X / ViewportSize.Y;
    u9 = math_tan(v13 / 2) * 2;
    u8 = v14 * u9;
    u10 = u4:getCamera().NearPlaneZ;
    u4:Connect("NearPlaneZ", function() -- Line: 65
        -- upvalues: u10 (ref), u4 (copy)
        u10 = u4:getCamera().NearPlaneZ;
    end);
else
    local function v17() -- Line: 71
        -- upvalues: u5 (ref), math_rad (copy), u9 (ref), math_tan (copy), u8 (ref)
        local v15 = math_rad(u5.FieldOfView);
        local ViewportSize = u5.ViewportSize;
        local v16 = ViewportSize.X / ViewportSize.Y;
        u9 = math_tan(v15 / 2) * 2;
        u8 = v16 * u9;
    end;

    u5:GetPropertyChangedSignal("FieldOfView"):Connect(v17);
    u5:GetPropertyChangedSignal("ViewportSize"):Connect(v17);
    local v18 = math_rad(u5.FieldOfView);
    local ViewportSize = u5.ViewportSize;
    local v19 = ViewportSize.X / ViewportSize.Y;
    u9 = math_tan(v18 / 2) * 2;
    u8 = v19 * u9;
    u10 = u5.NearPlaneZ;
    u5:GetPropertyChangedSignal("NearPlaneZ"):Connect(function() -- Line: 85
        -- upvalues: u10 (ref), u5 (ref)
        u10 = u5.NearPlaneZ;
    end);
end;

local u20 = {};
local u21 = {};

local function refreshIgnoreList() -- Line: 95
    -- upvalues: u20 (ref), u21 (copy)
    local v22 = 1;
    u20 = {};

    for _, v in pairs(u21) do
        u20[v22] = v;
        v22 = v22 + 1;
    end;
end;

local function playerAdded(u23) -- Line: 104
    -- upvalues: u21 (copy), u20 (ref), UserFlag2 (copy), u6 (copy)
    local function characterAdded(p24) -- Line: 105
        -- upvalues: u21 (ref), u23 (copy), u20 (ref)
        u21[u23] = p24;
        local v25 = 1;
        u20 = {};

        for _, v in pairs(u21) do
            u20[v25] = v;
            v25 = v25 + 1;
        end;
    end;

    local function characterRemoving() -- Line: 109
        -- upvalues: u21 (ref), u23 (copy), u20 (ref)
        u21[u23] = nil;
        local v26 = 1;
        u20 = {};

        for _, v in pairs(u21) do
            u20[v26] = v;
            v26 = v26 + 1;
        end;
    end;

    if UserFlag2 then
        u6:trackConnection(`{u23.UserId}CharacterAdded`, u23.CharacterAdded:Connect(characterAdded));
        u6:trackConnection(`{u23.UserId}CharacterRemoving`, u23.CharacterRemoving:Connect(characterRemoving));
    else
        u23.CharacterAdded:Connect(characterAdded);
        u23.CharacterRemoving:Connect(characterRemoving);
    end;

    if u23.Character then
        u21[u23] = u23.Character;
        local v27 = 1;
        u20 = {};

        for _, v in pairs(u21) do
            u20[v27] = v;
            v27 = v27 + 1;
        end;
    end;
end;

local function playerRemoving(p28) -- Line: 133
    -- upvalues: u21 (copy), u20 (ref), UserFlag2 (copy), u6 (copy)
    u21[p28] = nil;
    local v29 = 1;
    u20 = {};

    for _, v in pairs(u21) do
        u20[v29] = v;
        v29 = v29 + 1;
    end;

    if UserFlag2 then
        u6:disconnect((`{p28.UserId}CharacterAdded`));
        u6:disconnect((`{p28.UserId}CharacterRemoving`));
    end;
end;

Players.PlayerAdded:Connect(playerAdded);
Players.PlayerRemoving:Connect(playerRemoving);

for _, v in ipairs(Players:GetPlayers()) do
    playerAdded(v);
end;

local v30 = 1;
u20 = {};

for _, v in pairs(u21) do
    u20[v30] = v;
    v30 = v30 + 1;
end;

local u31 = nil;
local u32 = nil;

if UserFlag then
    u4:Connect("CameraSubject", function() -- Line: 173
        -- upvalues: u4 (copy), u32 (ref)
        local CameraSubject = u4:getCamera().CameraSubject;

        if CameraSubject and CameraSubject:IsA("Humanoid") then
            u32 = CameraSubject.RootPart;

            return;
        end;

        if CameraSubject and CameraSubject:IsA("BasePart") then
            u32 = CameraSubject;

            return;
        end;

        u32 = nil;
    end);
else
    u5:GetPropertyChangedSignal("CameraSubject"):Connect(function() -- Line: 184
        -- upvalues: u5 (ref), u32 (ref)
        local CameraSubject = u5.CameraSubject;

        if CameraSubject:IsA("Humanoid") then
            u32 = CameraSubject.RootPart;

            return;
        end;

        if CameraSubject:IsA("BasePart") then
            u32 = CameraSubject;

            return;
        end;

        u32 = nil;
    end);
end;

local function canOcclude(p33) -- Line: 196
    -- upvalues: u31 (ref)
    local v34;

    if 1 - (1 - p33.Transparency) * (1 - p33.LocalTransparencyModifier) < 0.25 and u31 ~= (p33:GetRootPart() or p33) then
        v34 = not p33:IsA("TrussPart");
    else
        v34 = false;
    end;

    return v34;
end;

local u35 = {
    Vector2.new(0.4, 0),
    Vector2.new(-0.4, 0),
    Vector2.new(0, -0.4),
    Vector2.new(0, 0.4),
    Vector2.new(0, 0.2)
};

local function getCollisionPoint(p36, p37) -- Line: 222
    -- upvalues: RaycastParams_new_ret (copy), u20 (ref)
    RaycastParams_new_ret.FilterDescendantsInstances = u20;
    local v38 = workspace:Raycast(p36, p37, RaycastParams_new_ret);

    if v38 then
        return v38.Position, true;
    end;

    return p36 + p37, false;
end;

local function queryPoint(p39, p40, p41, p42) -- Line: 235
    -- upvalues: u10 (ref), RaycastParams_new_ret (copy), u20 (ref), u31 (ref), RaycastParams_new_ret2 (copy)
    debug.profilebegin("queryPoint");
    local v43 = p41 + u10;
    local v44 = p39 + p40 * v43;
    RaycastParams_new_ret.FilterDescendantsInstances = u20;
    local v45 = p39;
    local v46 = 0;
    local v47 = (1 / 0);
    local v48 = (1 / 0);
    local v49;

    while true do
        local v50 = workspace:Raycast(p39, v44 - p39, RaycastParams_new_ret);

        if not v50 then
            v49 = v47;
            break;
        end;

        v46 = v46 + 1;
        local Instance = v50.Instance;
        local Position = v50.Position;
        v49 = (Position - v45).Magnitude;

        if v46 >= 64 then
            v48 = v49;
            v49 = v47;
        else
            local v51;

            if 1 - (1 - Instance.Transparency) * (1 - Instance.LocalTransparencyModifier) < 0.25 and u31 ~= (Instance:GetRootPart() or Instance) then
                v51 = not Instance:IsA("TrussPart");
            else
                v51 = false;
            end;

            if v51 then
                RaycastParams_new_ret2.FilterDescendantsInstances = { Instance };

                if workspace:Raycast(v44, Position - v44, RaycastParams_new_ret2) then
                    local v52;

                    if p42 then
                        v52 = workspace:Raycast(p42, v44 - p42, RaycastParams_new_ret2) or workspace:Raycast(v44, p42 - v44, RaycastParams_new_ret2);
                    else
                        v52 = false;
                    end;

                    if v52 then
                        v48 = v49;
                        v49 = v47;
                    elseif v43 >= v47 then
                        v49 = v47;
                    end;
                else
                    v48 = v49;
                    v49 = v47;
                end;
            else
                v49 = v47;
            end;
        end;

        RaycastParams_new_ret:AddToFilter(Instance);
        p39 = Position - p40 * 0.001;

        if v48 < (1 / 0) or not Instance then
            break;
        end;

        v47 = v49;
    end;

    debug.profileend();

    return v49 - u10, v48 - u10;
end;

local function queryViewport(p53, p54) -- Line: 296
    -- upvalues: u5 (ref), UserFlag (copy), u4 (copy), u8 (ref), u9 (ref), u10 (ref), queryPoint (copy)
    debug.profilebegin("queryViewport");
    local Position = p53.Position;
    local rightVector = p53.rightVector;
    local upVector = p53.upVector;
    local v55 = -p53.lookVector;
    local v56;

    if UserFlag then
        v56 = u4:getCamera();
    else
        v56 = u5;
    end;

    u5 = v56;
    local ViewportSize = u5.ViewportSize;
    local v57 = (1 / 0);
    local v58 = (1 / 0);

    for i = 0, 1 do
        local v59 = rightVector * ((i - 0.5) * u8);
        local v60 = i;

        for i2 = 0, 1 do
            local v61, v62 = queryPoint(Position + u10 * (v59 + upVector * ((i2 - 0.5) * u9)), v55, p54, u5:ViewportPointToRay(ViewportSize.x * v60, ViewportSize.y * i2).Origin);

            if v62 >= v57 then
                v62 = v57;
            end;

            local v63;

            if v61 < v58 then
                v58 = v61;
                v63 = i2;
                v57 = v62;
            else
                v63 = i2;
                v57 = v62;
            end;
        end;
    end;

    debug.profileend();

    return v58, v57;
end;

local function testPromotion(p64, p65, p66) -- Line: 336
    -- upvalues: RaycastParams_new_ret (copy), u20 (ref), math_min (copy), queryPoint (copy), u35 (copy)
    debug.profilebegin("testPromotion");
    local Position = p64.Position;
    local rightVector = p64.rightVector;
    local upVector = p64.upVector;
    local v67 = -p64.lookVector;
    debug.profilebegin("extrapolate");
    local v68 = p66.posVelocity * 1.25;
    RaycastParams_new_ret.FilterDescendantsInstances = u20;
    local v69 = workspace:Raycast(Position, v68, RaycastParams_new_ret);
    local v70;

    if v69 then
        v70 = v69.Position;
    else
        v70 = Position + v68;
    end;

    for i = 0, math_min(1.25, p66.rotVelocity.magnitude + (v70 - Position).Magnitude / p66.posVelocity.magnitude), 0.0625 do
        local v71 = p66.extrapolate(i);

        if p65 <= queryPoint(v71.Position, -v71.lookVector, p65) then
            return false;
        end;

        local _ = i;
    end;

    debug.profileend();
    debug.profilebegin("testOffsets");

    for _, v in ipairs(u35) do
        local v72 = rightVector * v.x + upVector * v.y;
        RaycastParams_new_ret.FilterDescendantsInstances = u20;
        local v73 = workspace:Raycast(Position, v72, RaycastParams_new_ret);
        local v74;

        if v73 then
            v74 = v73.Position;
        else
            v74 = Position + v72;
        end;

        if queryPoint(v74, (Position + v67 * p65 - v74).Unit, p65) == (1 / 0) then
            return false;
        end;
    end;

    debug.profileend();
    debug.profileend();

    return true;
end;

return function(p75, p76, p77) -- Line: 385, Name: Popper
    -- upvalues: u31 (ref), u32 (ref), queryViewport (copy), testPromotion (copy)
    debug.profilebegin("popper");
    u31 = u32 and u32:GetRootPart() or u32;
    local v78, v79 = queryViewport(p75, p76);

    if v79 >= p76 then
        v79 = p76;
    end;

    if v78 < v79 then
        if not testPromotion(p75, p76, p77) then
            v78 = v79;
        end;
    else
        v78 = v79;
    end;

    u31 = nil;
    debug.profileend();

    return v78;
end;