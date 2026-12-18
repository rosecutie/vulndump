-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage.Shared;
local ChatEmotions = require(Shared.ChatEmotions);
local ItemAtlas = require(Shared.ItemAtlas);
local ItemIcon = require(Shared.ItemIcon);
local TileConfig = require(Shared.TileConfig);
local TileIndex = require(Shared.TileIndex);
local TileMath = require(Shared.TileMath);
local TopianRig = require(ReplicatedStorage.Character.TopianRig);
local LocalPlayer = Players.LocalPlayer;
local PIXEL_SIZE = TopianRig.PIXEL_SIZE;
local PORTRAIT = TileConfig.ActionType.PORTRAIT;
local FLIPPED = TileConfig.TileFlag.FLIPPED;
local FOREGROUND = TileConfig.Layers.FOREGROUND;
local Vector3_new_ret = Vector3.new(TileConfig.TILE_SIZE_X, TileConfig.TILE_SIZE_Y, TileConfig.FOREGROUND_DEPTH);
local Vector3_new_ret2 = Vector3.new(0, -7.5 * PIXEL_SIZE, 0.065);
local u1 = {};
local u2 = nil;
local Folder = Instance.new("Folder");
Folder.Name = "PortraitAnchors";
Folder.Parent = workspace;

local function isPortrait(p3) -- Line: 48
    -- upvalues: ItemAtlas (copy), PORTRAIT (copy), FOREGROUND (copy)
    local id = p3.id;
    local v4;

    if id then
        v4 = ItemAtlas[id];
    else
        v4 = nil;
    end;

    local v5;

    if v4 == nil or v4.kind ~= PORTRAIT then
        v5 = false;
    else
        v5 = p3.layer == FOREGROUND;
    end;

    return v5;
end;

local function decodeColor(p6: number?) -- Line: 54
    if not p6 or p6 < 0 then
        return nil;
    end;

    local v7 = bit32.rshift(p6, 16) % 256;
    local v8 = bit32.rshift(p6, 8) % 256;

    return Color3.fromRGB(v7, v8, p6 % 256);
end;

local u9 = (1 / 0);
local u10 = (1 / 0);

local function wrenchCell() -- Line: 64
    -- upvalues: LocalPlayer (copy), TileMath (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    if Character then
        return TileMath.WorldToGrid(Character.Position);
    end;

    return (1 / 0), (1 / 0);
end;

local function updateWrenchOverlay(p11: any, p12: table) -- Line: 71
    -- upvalues: LocalPlayer (copy), u9 (ref), u10 (ref), TileConfig (copy), ItemIcon (copy)
    local painted = p12.painted;

    if painted then
        if LocalPlayer:GetAttribute("WrenchActive") == true and math.abs(p11.x - u9) <= 3 then
            painted = math.abs(p11.y - u10) <= 3;
        else
            painted = false;
        end;
    end;

    local wrenchGui = p12.wrenchGui;

    if not painted then
        if wrenchGui then
            wrenchGui.Enabled = false;
        end;

        return;
    end;

    if not wrenchGui then
        wrenchGui = Instance.new("BillboardGui");
        wrenchGui.Name = "PortraitWrench";
        wrenchGui.Adornee = p12.anchor;
        wrenchGui.Size = UDim2.fromScale(TileConfig.TILE_SIZE_X, TileConfig.TILE_SIZE_Y);
        wrenchGui.StudsOffsetWorldSpace = Vector3.new(0, 0, 0.08);
        wrenchGui.LightInfluence = 0;
        wrenchGui.MaxDistance = 200;
        wrenchGui.Parent = p12.anchor;
        ItemIcon.Sprite(wrenchGui, "tile_grid_overlay.png", Vector2.new(64, 0), 32, UDim2.fromScale(1, 1));
        p12.wrenchGui = wrenchGui;
    end;

    wrenchGui.Enabled = true;
end;

local function refreshAllWrenches() -- Line: 96
    -- upvalues: u9 (ref), u10 (ref), LocalPlayer (copy), TileMath (copy), u1 (copy), updateWrenchOverlay (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    local v13, v14;

    if Character then
        v13, v14 = TileMath.WorldToGrid(Character.Position);
    else
        v13 = (1 / 0);
        v14 = (1 / 0);
    end;

    u9 = v13;
    u10 = v14;

    for i, v in pairs(u1) do
        updateWrenchOverlay(i, v);
    end;
end;

local function render(p15: any, p16: table) -- Line: 103
    -- upvalues: FLIPPED (copy), updateWrenchOverlay (copy), ChatEmotions (copy)
    local Attribute = p15:GetAttribute("portrait_data");
    local Attribute2 = p15:GetAttribute("TileFlags");
    local v17 = typeof(Attribute2) == "number" and bit32.band(Attribute2, FLIPPED) ~= 0 and -1 or 1;
    local v18 = typeof(Attribute) ~= "string" and "" or Attribute;
    local v19 = v18 .. ":" .. v17;

    if v19 == p16.key then
        return;
    end;

    p16.key = v19;
    local rig = p16.rig;

    if v18 == "" then
        p16.painted = false;
        rig.gui.Enabled = false;
        updateWrenchOverlay(p15, p16);

        return;
    end;

    local string_split_ret = string.split(v18, ",");
    local v20 = tonumber(string_split_ret[1]) or 1;
    local v21 = tonumber(string_split_ret[2]) or 0;
    local v22 = tonumber(string_split_ret[3]);
    local v23;

    if v22 and v22 >= 0 then
        local v24 = bit32.rshift(v22, 16) % 256;
        local v25 = bit32.rshift(v22, 8) % 256;
        v23 = Color3.fromRGB(v24, v25, v22 % 256);
    else
        v23 = nil;
    end;

    local v26 = tonumber(string_split_ret[4]);
    local v27;

    if v26 and v26 >= 0 then
        local v28 = bit32.rshift(v26, 16) % 256;
        local v29 = bit32.rshift(v26, 8) % 256;
        v27 = Color3.fromRGB(v28, v29, v26 % 256);
    else
        v27 = nil;
    end;

    local v30 = tonumber(string_split_ret[5]) or 0;
    local v31 = tonumber(string_split_ret[6]) or 0;
    local v32 = tonumber(string_split_ret[7]) or 0;
    p16.painted = true;
    rig.gui.Enabled = true;
    rig:SetSkinColor(v21);
    rig:EquipFaceItem(0);
    rig:EquipHat(0);
    rig:EquipHair(0);

    if v30 ~= 0 then
        rig:EquipFaceItem(v30);
    end;

    if v31 ~= 0 then
        rig:EquipHat(v31);
    end;

    if v32 ~= 0 then
        rig:EquipHair(v32);
    end;

    local v33 = v20 - 1;
    local v34;

    if v33 > 0 then
        v34 = ChatEmotions.FaceCell(v33);
    else
        v34 = nil;
    end;

    rig:ApplyPose({
        state = "Idle",
        stride = 1,
        reach = 0,
        placing = false,
        fallProgress = 0,
        blinking = false,
        headOnly = true,
        facing = v17,
        target = Vector2.zero,
        jitter = Vector2.zero,
        hairColor = v23,
        eyeColor = v27,
        actionFace = v34
    });
    updateWrenchOverlay(p15, p16);
end;

local function track(p35) -- Line: 170
    -- upvalues: ItemAtlas (copy), PORTRAIT (copy), FOREGROUND (copy), u1 (copy), u2 (ref), Vector3_new_ret (copy), Folder (copy), TopianRig (copy), Vector3_new_ret2 (copy), render (copy)
    local id = p35.id;
    local v36;

    if id then
        v36 = ItemAtlas[id];
    else
        v36 = nil;
    end;

    local v37;

    if v36 == nil or v36.kind ~= PORTRAIT then
        v37 = false;
    else
        v37 = p35.layer == FOREGROUND;
    end;

    if not (v37 and (not u1[p35] and p35.world == u2)) then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = p35.Name;
    Part.Anchored = true;
    Part.Transparency = 1;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3_new_ret;
    Part.Position = p35.Position;
    Part.Parent = Folder;
    local v38 = TopianRig.new(Part);
    v38.gui.Name = "PortraitRig";
    v38:SetScale(0.68);
    v38.gui.StudsOffsetWorldSpace = Vector3_new_ret2;
    v38.gui.Enabled = false;
    v38.shadowGui.Enabled = false;
    local v39 = {
        wrenchGui = nil,
        key = "",
        painted = false,
        rig = v38,
        anchor = Part
    };
    u1[p35] = v39;
    local success, result = pcall(render, p35, v39);

    if not success then
        warn("[PortraitPresentation]", result);
    end;
end;

local function clear() -- Line: 197
    -- upvalues: u1 (copy)
    for i in pairs(u1) do
        local v40 = u1[i];

        if v40 then
            u1[i] = nil;

            if v40.wrenchGui then
                v40.wrenchGui:Destroy();
            end;

            v40.rig:Destroy();
            v40.anchor:Destroy();
        end;
    end;
end;

local function follow(p41) -- Line: 201
    -- upvalues: u2 (ref), u1 (copy), TileIndex (copy), track (copy), FOREGROUND (copy)
    if p41 == u2 then
        return;
    end;

    for i in pairs(u1) do
        local v42 = u1[i];

        if v42 then
            u1[i] = nil;

            if v42.wrenchGui then
                v42.wrenchGui:Destroy();
            end;

            v42.rig:Destroy();
            v42.anchor:Destroy();
        end;
    end;

    u2 = p41;

    if p41 then
        TileIndex.ForEach(track, p41, FOREGROUND);
    end;
end;

local u43 = LocalPlayer:GetAttributeChangedSignal("WrenchActive"):Connect(refreshAllWrenches);
local u46 = RunService.Heartbeat:Connect(function() -- Line: 209
    -- upvalues: LocalPlayer (copy), u1 (copy), TileMath (copy), u9 (ref), u10 (ref), updateWrenchOverlay (copy)
    if LocalPlayer:GetAttribute("WrenchActive") ~= true or next(u1) == nil then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    local v44, v45;

    if Character then
        v44, v45 = TileMath.WorldToGrid(Character.Position);
    else
        v44 = (1 / 0);
        v45 = (1 / 0);
    end;

    if v44 ~= u9 or v45 ~= u10 then
        u9 = v44;
        u10 = v45;

        for i, v in pairs(u1) do
            updateWrenchOverlay(i, v);
        end;
    end;
end);
local u47 = TileIndex.Added(track);
local u50 = TileIndex.Removed(function(p48) -- Line: 161, Name: untrack
    -- upvalues: u1 (copy)
    local v49 = u1[p48];

    if not v49 then
        return;
    end;

    u1[p48] = nil;

    if v49.wrenchGui then
        v49.wrenchGui:Destroy();
    end;

    v49.rig:Destroy();
    v49.anchor:Destroy();
end);
local u54 = TileIndex.Changed(function(p51: any, p52: string) -- Line: 222
    -- upvalues: u1 (copy), render (copy)
    local v53 = u1[p51];

    if v53 and (p52 == "portrait_data" or p52 == "TileFlags") then
        render(p51, v53);
    end;
end);
local u57 = TileIndex.WorldChanged(function(p55) -- Line: 226
    -- upvalues: u2 (ref), u1 (copy), TileIndex (copy), track (copy), FOREGROUND (copy)
    if p55 == u2 then
        return;
    end;

    for i in pairs(u1) do
        local v56 = u1[i];

        if v56 then
            u1[i] = nil;

            if v56.wrenchGui then
                v56.wrenchGui:Destroy();
            end;

            v56.rig:Destroy();
            v56.anchor:Destroy();
        end;
    end;

    u2 = p55;

    if p55 then
        TileIndex.ForEach(track, p55, FOREGROUND);
    end;
end);
local v58 = TileIndex.Current();

if v58 ~= u2 then
    for i in pairs(u1) do
        local v59 = u1[i];

        if v59 then
            u1[i] = nil;

            if v59.wrenchGui then
                v59.wrenchGui:Destroy();
            end;

            v59.rig:Destroy();
            v59.anchor:Destroy();
        end;
    end;

    u2 = v58;

    if v58 then
        TileIndex.ForEach(track, v58, FOREGROUND);
    end;
end;

script.Destroying:Once(function() -- Line: 229
    -- upvalues: u43 (copy), u46 (copy), u47 (copy), u50 (copy), u54 (copy), u57 (copy), u1 (copy), Folder (copy)
    u43:Disconnect();
    u46:Disconnect();
    u47();
    u50();
    u54();
    u57();

    for i in pairs(u1) do
        local v60 = u1[i];

        if v60 then
            u1[i] = nil;

            if v60.wrenchGui then
                v60.wrenchGui:Destroy();
            end;

            v60.rig:Destroy();
            v60.anchor:Destroy();
        end;
    end;

    Folder:Destroy();
end);