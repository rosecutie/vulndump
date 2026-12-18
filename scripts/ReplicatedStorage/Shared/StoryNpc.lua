-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ItemEffects = require(ReplicatedStorage.Shared.ItemEffects);
local TileConfig = require(ReplicatedStorage.Shared.TileConfig);
local TopianRig = require(ReplicatedStorage.Character.TopianRig);
local v1 = {};
local PIXEL_SIZE = TopianRig.PIXEL_SIZE;
local Vector3_new_ret = Vector3.new(TileConfig.TILE_SIZE_X, TileConfig.TILE_SIZE_Y, TileConfig.FOREGROUND_DEPTH);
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
local u3 = setmetatable({}, {
    __mode = "k"
});

local function dress(p4: any, p5: table, p6: number?) -- Line: 32
    -- upvalues: u2 (copy)
    if p6 then
        p4:SetSkinColor(p6);
    end;

    for i, v in pairs(u2) do
        v(p4, 0);
        local v7 = p5[i];

        if v7 and v7 ~= 0 then
            v(p4, v7);
        end;
    end;
end;

local function pose(p8: any, p9: string, p10: number, p11: number, p12: boolean, p13: boolean) -- Line: 41
    -- upvalues: ItemEffects (copy), u3 (copy)
    local ApplyPose = p8.ApplyPose;
    local v14 = {
        reach = 0,
        placing = false,
        fallProgress = 0,
        state = p9,
        facing = p10,
        stride = p11,
        blinking = p13,
        target = Vector2.zero,
        jitter = Vector2.zero
    };
    local v15;

    if p12 then
        v15 = ItemEffects.TalkColumn(os.clock());
    else
        v15 = nil;
    end;

    v14.talkingFrame = v15;
    v14.playmodTint = u3[p8];
    local success, result = pcall(ApplyPose, p8, v14);

    if not success then
        warn("[StoryNpc]", result);
    end;
end;

function v1.Spawn(p16: userdata, p17: table, p18: vector, p19: number, p20: number?, p21) -- Line: 64
    -- upvalues: Vector3_new_ret (copy), TopianRig (copy), u3 (copy), dress (copy), pose (copy)
    local Part = Instance.new("Part");
    Part.Name = "StoryNpc";
    Part.Anchored = true;
    Part.Transparency = 1;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3_new_ret;
    Part.Position = p18;
    Part.Parent = p16;
    local v22 = TopianRig.new(Part);
    v22.gui.Name = "StoryNpcRig";
    v22.gui.StudsOffsetWorldSpace = Vector3.new(0, 0, 0.11);

    if p21 then
        u3[v22] = p21;
    end;

    dress(v22, p17, p20);
    local v24 = {
        walked = 0,
        talking = false,
        rig = v22,
        anchor = Part,
        position = p18,
        facing = p19,
        blinkAt = os.clock() + math.random() * 3,

        Destroy = function(p23: table) -- Line: 84, Name: Destroy
            p23.rig:Destroy();
            p23.anchor:Destroy();
        end
    };
    pose(v22, "Idle", p19, 1, false, false);

    return v24;
end;

function v1.Step(p25: table, p26: vector, p27: number?) -- Line: 94
    -- upvalues: pose (copy)
    local Magnitude = (p26 - p25.position).Magnitude;

    if p27 then
        p25.facing = p27;
    end;

    if Magnitude > 0.001 then
        if not p27 then
            p25.facing = p26.X < p25.position.X and -1 or 1;
        end;

        p25.walked = p25.walked + Magnitude;
        p25.position = p26;
        p25.anchor.Position = p26;
    end;

    local os_clock_ret = os.clock();
    local v28;

    if p25.blinkAt <= os_clock_ret then
        v28 = os_clock_ret - p25.blinkAt < 0.12;

        if not v28 then
            p25.blinkAt = os_clock_ret + 2.8 + math.random() * 2;
        end;
    else
        v28 = false;
    end;

    local v29 = Magnitude > 0.001;
    local v30 = not v29 and 1 or math.floor(p25.walked / 6.4 * 16) + 1;
    pose(p25.rig, v29 and "Walk" or "Idle", p25.facing, v30, p25.talking and not v29, v28);
end;

function v1.Portrait(p31: userdata, p32: table, p33: number, p34: number?, p35: number?, p36: boolean?, p37) -- Line: 123
    -- upvalues: TopianRig (copy), u3 (copy), dress (copy), pose (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Portrait";
    Frame.BackgroundTransparency = 1;
    Frame.ClipsDescendants = true;
    Frame.Size = UDim2.fromOffset(p33, p33);
    Frame.Parent = p31;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Rig";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.BackgroundTransparency = 1;
    local Vector2_new_ret = Vector2.new(0, -8);
    local v38;

    if p36 then
        Vector2_new_ret = Vector2.new(0, -3);
        v38 = 44;
    else
        v38 = 34;
    end;

    local v39 = p33 * 0.9 / v38;
    Frame2.Size = UDim2.fromOffset(TopianRig.CANVAS_PX * v39, TopianRig.CANVAS_PX * v39);
    Frame2.Position = UDim2.new(0.5, -Vector2_new_ret.X * v39, 0.5, -Vector2_new_ret.Y * v39);
    Frame2.Parent = Frame;
    local Part = Instance.new("Part");
    Part.Name = "StoryPortraitRoot";
    local u40 = TopianRig.new(Part);
    u40.shadowGui.Enabled = false;
    u40:MountToCanvas(Frame2);

    if p37 then
        u3[u40] = p37;
    end;

    dress(u40, p32, p35);
    local u41 = false;
    local u42 = "Idle";
    local u43 = 1;
    local u44 = p34 or 1;

    local function redraw() -- Line: 150
        -- upvalues: pose (ref), u40 (copy), u42 (ref), u44 (ref), u43 (ref), u41 (ref), Frame2 (copy)
        pose(u40, u42, u44, u43, u41, false);
        u40:MountToCanvas(Frame2);
    end;

    pose(u40, u42, u44, u43, u41, false);
    u40:MountToCanvas(Frame2);

    return {
        frame = Frame,
        rig = u40,

        SetTalking = function(p45: boolean) -- Line: 157, Name: SetTalking
            -- upvalues: u41 (ref)
            u41 = p45;
        end,

        SetPose = function(p46: string, p47: number, p48: number) -- Line: 158, Name: SetPose
            -- upvalues: u42 (ref), u43 (ref), u44 (ref)
            u42 = p46;
            u43 = p47;
            u44 = p48;
        end,

        Redraw = redraw,

        Destroy = function() -- Line: 162, Name: Destroy
            -- upvalues: u40 (copy), Part (copy), Frame (copy)
            u40:Destroy();
            Part:Destroy();
            Frame:Destroy();
        end
    };
end;

v1.PIXEL = PIXEL_SIZE;

return v1;