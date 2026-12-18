-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local AssetImages = require(script.Parent.AssetImages);
local BonfireWearables = require(script.Parent.BonfireWearables);
local ItemRenderer = require(script.Parent.ItemRenderer);
local Transmute = require(script.Parent.Transmute);
local TopianRig = require(ReplicatedStorage.Character.TopianRig);
local v1 = {};
local u2 = {
    Hat = TopianRig.EquipHat,
    Hair = TopianRig.EquipHair,
    FaceItem = TopianRig.EquipFaceItem,
    Shirt = TopianRig.EquipShirt,
    Pants = TopianRig.EquipPants,
    Feet = TopianRig.EquipFeet,
    Back = TopianRig.EquipBack,
    Chest = TopianRig.EquipChest,
    Hand = TopianRig.EquipHand,
    Ances = TopianRig.EquipAnces
};
local u3 = {
    Hair = true,
    Hat = true,
    FaceItem = true
};

local function liveOutfit(p4: number) -- Line: 23
    -- upvalues: Players (copy), u2 (copy), Transmute (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p4);
    local v5;

    if PlayerByUserId then
        v5 = PlayerByUserId.Character;
    else
        v5 = PlayerByUserId;
    end;

    if not (PlayerByUserId and v5) then
        return nil;
    end;

    local v6 = {};

    for _, v in { "SkinId", "RoleSkin", "HairColor", "EyeColor", "PlaymodTint" } do
        local Attribute = v5:GetAttribute(v);

        if Attribute == nil then
            Attribute = PlayerByUserId:GetAttribute(v);
        end;

        if typeof(Attribute) == "number" or typeof(Attribute) == "Color3" then
            v6[v] = Attribute;
        end;
    end;

    for i in u2 do
        local v7 = i .. "Id";
        local Attribute = v5:GetAttribute(v7);

        if typeof(Attribute) == "number" and Attribute > 0 then
            local v8 = Transmute.LOOK[v7];
            local v9;

            if v8 then
                v9 = v5:GetAttribute(v8);
            else
                v9 = nil;
            end;

            if typeof(v9) == "number" and v9 > 0 then
                Attribute = v9;
            end;

            v6[v7] = Attribute;
        end;
    end;

    if v6.SkinId == nil then
        return nil;
    end;

    return v6;
end;

local u10 = nil;
local u11 = false;

local function acquire() -- Line: 49
    -- upvalues: u10 (ref), TopianRig (copy)
    local v12 = u10;

    if v12 then
        u10 = nil;

        return v12;
    end;

    local Part = Instance.new("Part");
    local Frame = Instance.new("Frame");
    Frame.Parent = Part;
    local v13 = TopianRig.new(Part);
    v13.shadowGui.Enabled = false;
    v13:MountToCanvas(Frame);

    return {
        root = Part,
        rig = v13,
        canvas = Frame
    };
end;

local function dispose(p14: table) -- Line: 64
    p14.rig:Destroy();
    p14.root:Destroy();
end;

local function release(p15: table) -- Line: 69
    -- upvalues: u10 (ref), u11 (ref)
    if u10 then
        p15.rig:Destroy();
        p15.root:Destroy();

        return;
    end;

    u10 = p15;

    if u11 then
        return;
    end;

    u11 = true;
    task.defer(function() -- Line: 77
        -- upvalues: u11 (ref), u10 (ref)
        u11 = false;
        local v16 = u10;
        u10 = nil;

        if v16 then
            v16.rig:Destroy();
            v16.root:Destroy();
        end;
    end);
end;

local function dress(p17: table, u18: table, u19: boolean) -- Line: 85
    -- upvalues: u2 (copy), u3 (copy), ItemRenderer (copy), BonfireWearables (copy)
    local rig = p17.rig;

    local function color(p20: string) -- Line: 87
        -- upvalues: u18 (copy)
        local v21 = u18[p20];

        if typeof(v21) == "Color3" then
            return v21;
        end;

        return nil;
    end;

    local SkinId = u18.SkinId;
    local RoleSkin = u18.RoleSkin;
    rig:SetSkinColor(0);

    if typeof(SkinId) == "number" then
        rig:SetSkinColor(SkinId);
    end;

    if typeof(RoleSkin) ~= "number" then
        RoleSkin = nil;
    end;

    rig:SetRoleSkin(RoleSkin);
    local u22 = {};
    local v23 = false;

    for i, v in u2 do
        v(rig, 0);

        if not u19 or u3[i] then
            local v24 = u18[i .. "Id"];

            if typeof(v24) == "number" and (v24 > 0 and v(rig, v24)) then
                u22[i] = v24;

                if ItemRenderer.Has(v24) then
                    v23 = true;
                end;
            end;
        end;
    end;

    local function pose(p25) -- Line: 106
        -- upvalues: rig (copy), u18 (copy), u19 (copy)
        local v26 = {
            state = "Idle",
            facing = 1,
            stride = 1,
            reach = 0,
            placing = false,
            fallProgress = 0,
            blinking = false,
            target = Vector2.zero,
            jitter = Vector2.zero
        };
        local HairColor = u18.HairColor;

        if typeof(HairColor) ~= "Color3" then
            HairColor = nil;
        end;

        v26.hairColor = HairColor;
        local EyeColor = u18.EyeColor;

        if typeof(EyeColor) ~= "Color3" then
            EyeColor = nil;
        end;

        v26.eyeColor = EyeColor;
        local PlaymodTint = u18.PlaymodTint;

        if typeof(PlaymodTint) ~= "Color3" then
            PlaymodTint = nil;
        end;

        v26.playmodTint = PlaymodTint;
        v26.headOnly = u19;
        local v27;

        if p25 then
            v27 = p25.options;
        else
            v27 = nil;
        end;

        v26.xmlOptions = v27;
        local v28;

        if p25 then
            v28 = p25.transforms;
        else
            v28 = nil;
        end;

        v26.xmlTransforms = v28;
        rig:ApplyPose(v26);
    end;

    pose(nil);
    local v29;

    if v23 then
        local u30 = ItemRenderer.NewAvatar();
        local os_clock_ret = os.clock();

        local function resolve() -- Line: 121
            -- upvalues: ItemRenderer (ref), u30 (copy), os_clock_ret (copy), u19 (copy), u22 (copy), rig (copy)
            return ItemRenderer.Update(u30, {
                now = os_clock_ret,
                dt = 0,
                onGround = true,
                vx = 0,
                vy = 0,
                facing = 1,
                action = "IDLE",
                punching = false,
                building = false,
                sitting = false,
                sleeping = false,
                dancing = false,
                zombie = false,
                dead = false,
                invisible = false,
                underWater = false,
                surfing = false,
                holdingJump = false,
                flying = false,
                transformed = false,
                headOnly = u19,
                isMannequin = true,
                slots = u22,
                targetPx = Vector2.zero,
                worldPos = Vector3.new(0, 0, 0),
                handPx = rig.handPx,
                backHandPx = rig.backHandPx,
                frontPivotPx = rig.frontPivotPx,
                backPivotPx = rig.backPivotPx,
                armAngle = rig.armAngles.X,
                backArmAngle = rig.armAngles.Y,
                torsoY = rig.torsoY,
                footY = 0,
                punchAt = 0,
                punchSeq = 0
            }, nil);
        end;

        v29 = resolve();

        if v29.active then
            pose(v29);

            if v29.options.clothingOffsetFromShoes ~= 0 or (v29.transforms.arm1Angle ~= nil or v29.transforms.arm2Angle ~= nil) then
                v29 = resolve();
            end;
        end;
    else
        v29 = nil;
    end;

    rig:ApplyXmlDraws(v29);
    BonfireWearables.ApplyStaticToRig(rig, p17.canvas, u22.Hat or 0, u22.Back or 0, true);
end;

local function snapshot(p31: table, p32: boolean) -- Line: 147
    -- upvalues: TopianRig (copy)
    local v33 = p32 and 32 or 120;
    local v34 = p32 and 32 or 64;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.Size = UDim2.fromScale(v33 / 32, v34 / (p32 and 32 or 48));
    CanvasGroup.AnchorPoint = Vector2.new(0.5, p32 and 1 or 0.625);
    CanvasGroup.Position = UDim2.fromScale(0.5, p32 and 1 or 0.6666666666666666);
    local Frame = Instance.new("Frame");
    Frame.Name = "Rig";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(CanvasGroup.AnchorPoint.X, CanvasGroup.AnchorPoint.Y);
    Frame.Size = UDim2.fromScale(TopianRig.CANVAS_PX / v33, TopianRig.CANVAS_PX / v34);
    Frame.Parent = CanvasGroup;

    for _, child in p31.canvas:GetChildren() do
        if child:IsA("ImageLabel") and child.Visible then
            child:Clone().Parent = Frame;
        end;
    end;

    return CanvasGroup;
end;

local function replace(p35: userdata, p36: userdata) -- Line: 172
    local FriendPortrait = p35:FindFirstChild("FriendPortrait");

    if FriendPortrait then
        FriendPortrait:Destroy();
    end;

    p36.Name = "FriendPortrait";
    p36.ZIndex = p35.ZIndex + 1;
    p36.Parent = p35;
end;

function v1.Draw(p37: userdata, p38: number, p39: table?, p40: boolean) -- Line: 180
    -- upvalues: liveOutfit (copy), acquire (copy), dress (copy), snapshot (copy), u10 (ref), u11 (ref), AssetImages (copy)
    local v41 = p39 or liveOutfit(p38);

    if v41 then
        local v42 = acquire();
        local success, result = pcall(dress, v42, v41, p40);

        if success then
            local v43 = snapshot(v42, p40);

            if u10 then
                v42.rig:Destroy();
                v42.root:Destroy();
            else
                u10 = v42;

                if not u11 then
                    u11 = true;
                    task.defer(function() -- Line: 77
                        -- upvalues: u11 (ref), u10 (ref)
                        u11 = false;
                        local v44 = u10;
                        u10 = nil;

                        if v44 then
                            v44.rig:Destroy();
                            v44.root:Destroy();
                        end;
                    end);
                end;
            end;

            local FriendPortrait = p37:FindFirstChild("FriendPortrait");

            if FriendPortrait then
                FriendPortrait:Destroy();
            end;

            v43.Name = "FriendPortrait";
            v43.ZIndex = p37.ZIndex + 1;
            v43.Parent = p37;

            return;
        end;

        v42.rig:Destroy();
        v42.root:Destroy();
        warn("[FriendPortrait]", result);
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Image = AssetImages.Get("friend_button.png");
    ImageLabel.ImageRectOffset = Vector2.new(18, 18);
    ImageLabel.ImageRectSize = Vector2.new(109, 109);
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(0.76, p40 and 0.76 or 0.5066666666666667);
    local FriendPortrait = p37:FindFirstChild("FriendPortrait");

    if FriendPortrait then
        FriendPortrait:Destroy();
    end;

    ImageLabel.Name = "FriendPortrait";
    ImageLabel.ZIndex = p37.ZIndex + 1;
    ImageLabel.Parent = p37;
end;

function v1.Sample(p45: userdata, p46: number) -- Line: 208
    -- upvalues: AssetImages (copy)
    local u47 = p46 == 1;
    local u48;

    if u47 then
        u48 = Color3.fromRGB(255, 213, 164);
    else
        u48 = Color3.fromRGB(223, 163, 123);
    end;

    local u49;

    if u47 then
        u49 = Color3.fromRGB(39, 102, 173);
    else
        u49 = Color3.fromRGB(222, 92, 153);
    end;

    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    local u50 = 0;

    local function piece(p51: string, p52: number, p53: number, p54: number, p55: number, p56: number, p57: number, p58) -- Line: 216
        -- upvalues: u50 (ref), AssetImages (ref), u47 (copy), Frame (copy)
        local ImageLabel = Instance.new("ImageLabel");
        u50 = u50 + 1;
        ImageLabel.Name = p51;
        ImageLabel.ZIndex = u50;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Image = AssetImages.Get("player_" .. p51 .. ".png");
        ImageLabel.ImageColor3 = p58 or Color3.new(1, 1, 1);

        if not u47 then
            p52 = p52 + p54;
        end;

        ImageLabel.ImageRectOffset = Vector2.new(p52, p53);
        local v59;

        if u47 then
            v59 = p54;
        else
            v59 = -p54;
        end;

        ImageLabel.ImageRectSize = Vector2.new(v59, p55);

        if not u47 then
            p56 = 32 - p56 - p54;
        end;

        ImageLabel.Position = UDim2.fromScale(p56 / 32, p57 / 48);
        ImageLabel.Size = UDim2.fromScale(p54 / 32, p55 / 48);
        ImageLabel.Parent = Frame;
    end;

    local function arm(p60: number) -- Line: 232
        -- upvalues: piece (copy), u48 (copy), u49 (copy)
        piece("arm", 0, 0, 8, 10, p60, 33, u48);
        piece("sleeve", 13, 15, 8, 10, p60, 33, u49);
    end;

    piece("back", 0, u47 and 64 or 0, 32, 32, 0, 13);
    piece("arm", 0, 0, 8, 10, 21, 33, u48);
    piece("sleeve", 13, 15, 8, 10, 21, 33, u49);
    piece("head", 96, 0, 32, 28, 0, 16, u48);
    piece("pants", u47 and 32 or 224, 0, 32, 32, 0, 16);
    piece("feet", 96, 0, 32, 32, 0, 16);
    piece("feet", 96, 32, 32, 32, 0, 16);
    piece("shirt", u47 and 192 or 160, u47 and 192 or 32, 32, 32, 0, 16);
    piece("eyes", 0, 5, 32, 4, 0, 21);
    piece("face", 0, 0, 32, 16, 0, 16, Color3.fromRGB(89, 54, 40));

    if u47 then
        piece("hairhair", 0, 0, 32, 32, 0, 0);
        piece("hairhair2", 160, 64, 32, 32, 0, 0);
    else
        piece("hair", 0, 32, 32, 32, 0, 0);
        piece("hair", 128, 0, 32, 32, 0, 0);
    end;

    piece("arm", 0, 0, 8, 10, 6, 33, u48);
    piece("sleeve", 13, 15, 8, 10, 6, 33, u49);
    local FriendPortrait = p45:FindFirstChild("FriendPortrait");

    if FriendPortrait then
        FriendPortrait:Destroy();
    end;

    Frame.Name = "FriendPortrait";
    Frame.ZIndex = p45.ZIndex + 1;
    Frame.Parent = p45;
end;

return v1;