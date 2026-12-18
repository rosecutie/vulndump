-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ItemAtlas = require(ReplicatedStorage.Shared.ItemAtlas);
local ItemRenderer = require(ReplicatedStorage.Shared.ItemRenderer);
local TileConfig = require(ReplicatedStorage.Shared.TileConfig);
local TileIndex = require(ReplicatedStorage.Shared.TileIndex);
local TopianRig = require(ReplicatedStorage.Character.TopianRig);
local PIXEL_SIZE = TopianRig.PIXEL_SIZE;
local FLIPPED = TileConfig.TileFlag.FLIPPED;
local FOREGROUND = TileConfig.Layers.FOREGROUND;
local Vector3_new_ret = Vector3.new(TileConfig.TILE_SIZE_X, TileConfig.TILE_SIZE_Y, TileConfig.FOREGROUND_DEPTH);
local Vector3_new_ret2 = Vector3.new(0, 2 * PIXEL_SIZE, 0.09);
local Color3_fromRGB_ret = Color3.fromRGB(230, 230, 230);
local u1 = { "FaceItem", "Shirt", "Pants", "Feet", "Hair", "Hand", "Back", "Hat", "Chest" };
local u2 = {
    FaceItem = TopianRig.EquipFaceItem,
    Shirt = TopianRig.EquipShirt,
    Pants = TopianRig.EquipPants,
    Feet = TopianRig.EquipFeet,
    Hair = TopianRig.EquipHair,
    Hand = TopianRig.EquipHand,
    Back = TopianRig.EquipBack,
    Hat = TopianRig.EquipHat,
    Chest = TopianRig.EquipChest
};
local u3 = {
    [6214] = {
        skin = Color3.fromRGB(120, 214, 236)
    },
    [10072] = {
        face = 11
    },
    [10074] = {
        face = 9
    },
    [10076] = {
        face = 15
    },
    [10078] = {
        face = 22
    },
    [13000] = {
        skin = Color3.fromRGB(255, 226, 96)
    },
    [15498] = {
        skin = Color3.fromRGB(255, 204, 255)
    },
    [16868] = {
        skin = Color3.fromRGB(176, 236, 236)
    }
};
local u4 = {};
local u5 = nil;
local Folder = Instance.new("Folder");
Folder.Name = "MannequinAnchors";
Folder.Parent = workspace;

local function isMannequin(p6) -- Line: 64
    -- upvalues: ItemAtlas (copy), FOREGROUND (copy)
    local id = p6.id;
    local v7;

    if id then
        v7 = ItemAtlas[id];
    else
        v7 = nil;
    end;

    local v8;

    if v7 == nil or v7.kind ~= 49 then
        v8 = false;
    else
        v8 = p6.layer == FOREGROUND;
    end;

    return v8;
end;

local function render(u9: any, p10: table) -- Line: 70
    -- upvalues: FLIPPED (copy), u1 (copy), u2 (copy), ItemRenderer (copy), u3 (copy), Color3_fromRGB_ret (copy), Vector3_new_ret2 (copy)
    local Attribute = u9:GetAttribute("mannequin_clothes");
    local Attribute2 = u9:GetAttribute("TileFlags");
    local u11 = typeof(Attribute2) == "number" and bit32.band(Attribute2, FLIPPED) ~= 0 and -1 or 1;
    local v12 = (typeof(Attribute) ~= "string" and "" or Attribute) .. ":" .. u11;

    if v12 == p10.key then
        return;
    end;

    p10.key = v12;
    local v13 = typeof(Attribute) ~= "string" and {} or string.split(Attribute, ",");
    local rig = p10.rig;
    local u14 = {};
    local v15 = false;

    for i, v in ipairs(u1) do
        local v16 = tonumber(v13[i]) or 0;
        u2[v](rig, 0);

        if v16 ~= 0 and u2[v](rig, v16) then
            u14[v] = v16;

            if ItemRenderer.Has(v16) then
                v15 = true;
            end;
        end;
    end;

    local id = u9.id;
    local v17;

    if id then
        v17 = u3[id];
    else
        v17 = nil;
    end;

    local v18 = {
        state = "Idle",
        stride = 1,
        reach = 0,
        placing = false,
        fallProgress = 0,
        blinking = false,
        facing = u11,
        target = Vector2.zero,
        jitter = Vector2.zero,
        playmodTint = v17 and v17.skin or Color3_fromRGB_ret,
        actionFace = v17 and v17.face or 25
    };

    if not v15 then
        rig:ApplyPose(v18);
        rig:ApplyXmlDraws(nil);

        return;
    end;

    rig:ApplyPose(v18);
    local xmlAvatar = p10.xmlAvatar;

    if not xmlAvatar then
        xmlAvatar = ItemRenderer.NewAvatar();
        p10.xmlAvatar = xmlAvatar;
    end;

    local os_clock_ret = os.clock();

    local function buildXmlCtx() -- Line: 105
        -- upvalues: os_clock_ret (copy), u11 (copy), u14 (copy), u9 (copy), Vector3_new_ret2 (ref), rig (copy)
        return {
            now = os_clock_ret,
            dt = 0,
            onGround = true,
            vx = 0,
            vy = 0,
            facing = u11,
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
            headOnly = false,
            isMannequin = true,
            slots = u14,
            targetPx = Vector2.zero,
            worldPos = u9.Position + Vector3_new_ret2,
            targetWorld = nil,
            handPx = rig.handPx,
            backHandPx = rig.backHandPx,
            frontPivotPx = rig.frontPivotPx,
            backPivotPx = rig.backPivotPx,
            armAngle = rig.armAngles.X,
            backArmAngle = rig.armAngles.Y,
            frontArmShown = rig.frontArmShown,
            backArmShown = rig.backArmShown,
            backArmZ = rig.backArmZ,
            torsoY = rig.torsoY,
            footY = 0,
            punchAt = 0,
            punchSeq = 0
        };
    end;

    local v19 = ItemRenderer.Update(xmlAvatar, buildXmlCtx(), nil);

    if v19.active then
        local table_clone_ret = table.clone(v18);
        table_clone_ret.xmlOptions = v19.options;
        table_clone_ret.xmlTransforms = v19.transforms;
        rig:ApplyPose(table_clone_ret);

        if v19.options.clothingOffsetFromShoes ~= 0 or (v19.transforms.arm1Angle ~= nil or v19.transforms.arm2Angle ~= nil) then
            v19 = ItemRenderer.Update(xmlAvatar, buildXmlCtx(), nil);
        end;
    end;

    rig:ApplyXmlDraws(v19);
end;

local function track(p20) -- Line: 146
    -- upvalues: ItemAtlas (copy), FOREGROUND (copy), u4 (copy), u5 (ref), Vector3_new_ret (copy), Folder (copy), TopianRig (copy), Vector3_new_ret2 (copy), render (copy)
    local id = p20.id;
    local v21;

    if id then
        v21 = ItemAtlas[id];
    else
        v21 = nil;
    end;

    local v22;

    if v21 == nil or v21.kind ~= 49 then
        v22 = false;
    else
        v22 = p20.layer == FOREGROUND;
    end;

    if not (v22 and (not u4[p20] and p20.world == u5)) then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = p20.Name;
    Part.Anchored = true;
    Part.Transparency = 1;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3_new_ret;
    Part.Position = p20.Position;
    Part.Parent = Folder;
    local v23 = TopianRig.new(Part);
    v23.gui.Name = "MannequinRig";
    v23.gui.StudsOffsetWorldSpace = Vector3_new_ret2;
    v23.shadowGui.Enabled = false;
    local v24 = {
        key = "",
        rig = v23,
        anchor = Part
    };
    u4[p20] = v24;
    local success, result = pcall(render, p20, v24);

    if not success then
        warn("[MannequinPresentation]", result);
    end;
end;

local function clear() -- Line: 169
    -- upvalues: u4 (copy)
    for i in pairs(u4) do
        local v25 = u4[i];

        if v25 then
            u4[i] = nil;
            v25.rig:Destroy();
            v25.anchor:Destroy();
        end;
    end;
end;

local function follow(p26) -- Line: 175
    -- upvalues: u5 (ref), u4 (copy), TileIndex (copy), track (copy), FOREGROUND (copy)
    if p26 == u5 then
        return;
    end;

    for i in pairs(u4) do
        local v27 = u4[i];

        if v27 then
            u4[i] = nil;
            v27.rig:Destroy();
            v27.anchor:Destroy();
        end;
    end;

    u5 = p26;

    if p26 then
        TileIndex.ForEach(track, p26, FOREGROUND);
    end;
end;

local u28 = TileIndex.Added(track);
local u31 = TileIndex.Removed(function(p29) -- Line: 138, Name: untrack
    -- upvalues: u4 (copy)
    local v30 = u4[p29];

    if not v30 then
        return;
    end;

    u4[p29] = nil;
    v30.rig:Destroy();
    v30.anchor:Destroy();
end);
local u35 = TileIndex.Changed(function(p32: any, p33: string) -- Line: 184
    -- upvalues: u4 (copy), render (copy)
    local v34 = u4[p32];

    if v34 and (p33 == "mannequin_clothes" or p33 == "TileFlags") then
        render(p32, v34);
    end;
end);
local u38 = TileIndex.WorldChanged(function(p36) -- Line: 188
    -- upvalues: u5 (ref), u4 (copy), TileIndex (copy), track (copy), FOREGROUND (copy)
    if p36 == u5 then
        return;
    end;

    for i in pairs(u4) do
        local v37 = u4[i];

        if v37 then
            u4[i] = nil;
            v37.rig:Destroy();
            v37.anchor:Destroy();
        end;
    end;

    u5 = p36;

    if p36 then
        TileIndex.ForEach(track, p36, FOREGROUND);
    end;
end);
local v39 = TileIndex.Current();

if v39 ~= u5 then
    for i in pairs(u4) do
        local v40 = u4[i];

        if v40 then
            u4[i] = nil;
            v40.rig:Destroy();
            v40.anchor:Destroy();
        end;
    end;

    u5 = v39;

    if v39 then
        TileIndex.ForEach(track, v39, FOREGROUND);
    end;
end;

script.Destroying:Once(function() -- Line: 192
    -- upvalues: u28 (copy), u31 (copy), u35 (copy), u38 (copy), u4 (copy), Folder (copy)
    u28();
    u31();
    u35();
    u38();

    for i in pairs(u4) do
        local v41 = u4[i];

        if v41 then
            u4[i] = nil;
            v41.rig:Destroy();
            v41.anchor:Destroy();
        end;
    end;

    Folder:Destroy();
end);