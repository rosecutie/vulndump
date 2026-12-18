-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Kinematics2D = require(script.Parent.Kinematics2D);
local TileMath = require(script.Parent.TileMath);
local TileConfig = require(script.Parent.TileConfig);
local PlaymodItems = require(script.Parent.PlaymodItems);
local StaffVisibility = require(script.Parent.StaffVisibility);
local Zombie = require(script.Parent.Zombie);
local TopianRig = require(ReplicatedStorage:WaitForChild("Character"):WaitForChild("TopianRig"));
local u8 = {
    PreviewingPhainon = function(p1: userdata) -- Line: 25, Name: PreviewingPhainon
        -- upvalues: Zombie (copy)
        local v2;

        if p1:GetAttribute("PhainonPreview") == true then
            v2 = game:GetService("RunService"):IsStudio() and p1:GetAttribute(Zombie.ATTRIBUTE) ~= true;
        else
            v2 = false;
        end;

        return v2;
    end,

    MAX_CODE = 23,
    MAX_PACKET = 32,
    TRACTOR_SPEED = 150,
    HARVEST_MOUNTS = table.freeze({
        [898] = true,
        [1830] = true,
        [1966] = true,
        [9650] = true,
        [10504] = true
    }),
    DOUBLE_JUMP_HANDS = table.freeze({
        [17034] = true,
        [17036] = true,
        [17038] = true,
        [17040] = true,
        [17042] = true
    }),

    Encode = function(p3: number, p4: boolean, p5: boolean, p6: boolean) -- Line: 40, Name: Encode
        return p3 + 1 + (p4 and 3 or 0) + (p5 and 6 or 0) + (p6 and 12 or 0);
    end,

    Decode = function(p7: number) -- Line: 45, Name: Decode
        return p7 % 3 - 1, p7 // 3 % 2 == 1, p7 // 6 % 2 == 1, p7 >= 12;
    end
};
u8.NEUTRAL = u8.Encode(0, false, false, false);

function u8.Pack(p9: table) -- Line: 51
    local table_create_ret = table.create(#p9);

    for i, v in ipairs(p9) do
        table_create_ret[i] = v + 65;
    end;

    return string.char(table.unpack(table_create_ret));
end;

function u8.Unpack(p10: string) -- Line: 58
    -- upvalues: u8 (copy)
    local v11 = #p10;

    if v11 == 0 or u8.MAX_PACKET < v11 then
        return nil;
    end;

    local table_create_ret = table.create(v11);

    for i = 1, v11 do
        local v12 = string.byte(p10, i) - 65;

        if v12 < 0 or u8.MAX_CODE < v12 then
            return nil;
        end;

        table_create_ret[i] = v12;
        local _ = i;
    end;

    return table_create_ret;
end;

u8.GLIDE_ITEMS = table.freeze({
    HandId = table.freeze({
        [1020] = true,
        [1876] = true
    }),
    FeetId = table.freeze({
        [3074] = true
    }),
    BackId = table.freeze({
        [1762] = true,
        [4880] = true,
        [3308] = true,
        [1784] = true,
        [17230] = true,
        [17232] = true,
        [17282] = true,
        [17284] = true,
        [17290] = true,
        [17292] = true
    }),
    PantsId = table.freeze({
        [4946] = true
    }),
    ChestId = table.freeze({
        [5200] = true
    })
});
u8.TRIPLE_JUMP_BACKS = table.freeze({
    [17230] = true,
    [17232] = true
});
u8.FLIGHT_BACKS = table.freeze({
    [17230] = true,
    [17232] = true
});
u8.MORPH_FLIGHT_BACKS = table.freeze({
    [17276] = true,
    [17278] = true,
    [17282] = true,
    [17284] = true
});
local u13 = { "HatId", "HairId", "FaceItemId", "ShirtId", "PantsId", "FeetId", "HandId", "BackId", "ChestId", "AncesId" };
u8.SLIPPERY_ITEMS = table.freeze({
    [2234] = true,
    [7408] = true,
    [7410] = true,
    [8374] = true,
    [9078] = true,
    [10404] = true,
    [14076] = true
});
local v14 = {
    FeetId = true,
    BackId = true,
    ItemTransformed = true,
    WorldName = true,
    [Zombie.ATTRIBUTE] = true,
    [Zombie.RIFT_HAND] = true,
    PhainonPreview = true,
    GlitchboardPreview = true,
    PlaymodRunSpeed = true,
    PlaymodDoubleJump = true,
    PlaymodFrozen = true,
    PlaymodHighJump = true,
    PlaymodSpikeproof = true,
    PlaymodInverted = true,
    SurgeryPatient = true,
    TradeLocked = true,
    Xenonite = true
};

local function hasHighJump(p15: userdata) -- Line: 122
    -- upvalues: PlaymodItems (copy), u13 (copy), Zombie (copy), TopianRig (copy)
    if p15:GetAttribute("PlaymodHighJump") == true then
        return true;
    end;

    if PlaymodItems.Wears(p15, PlaymodItems.HIGH_JUMP) then
        return true;
    end;

    for _, v in u13 do
        local v16 = Zombie.Worn(p15, v);

        if typeof(v16) == "number" and TopianRig.HIGH_JUMP[v16] then
            return true;
        end;
    end;

    return false;
end;

local function wearsSlipperyItem(p17: userdata) -- Line: 145
    -- upvalues: u13 (copy), Zombie (copy), u8 (copy)
    for _, v in u13 do
        local v18 = Zombie.Worn(p17, v);

        if typeof(v18) == "number" and u8.SLIPPERY_ITEMS[v18] then
            return true;
        end;
    end;

    return false;
end;

local function wearsGlideItem(p19: userdata) -- Line: 110
    -- upvalues: PlaymodItems (copy), u8 (copy), Zombie (copy)
    if PlaymodItems.Wears(p19, PlaymodItems.SLOW_FALL) then
        return true;
    end;

    for i, v in u8.GLIDE_ITEMS do
        local v20 = Zombie.Worn(p19, i);

        if typeof(v20) == "number" and v[v20] then
            return true;
        end;
    end;

    return false;
end;

for _, v in u13 do
    v14[v] = true;
end;

for i in u8.GLIDE_ITEMS do
    v14[i] = true;
end;

u8.LIMIT_ATTRIBUTES = table.freeze(v14);

function u8.WorldModel(p21: userdata) -- Line: 169
    local Attribute = p21:GetAttribute("WorldName");
    local Worlds = workspace:FindFirstChild("Worlds");

    if typeof(Attribute) == "string" and Worlds then
        return Worlds:FindFirstChild(Attribute);
    end;

    return nil;
end;

local function worldAntiGravity(p22: userdata) -- Line: 175
    -- upvalues: u8 (copy)
    local v23 = u8.WorldModel(p22);
    local v24;

    if v23 == nil then
        v24 = false;
    else
        v24 = v23:GetAttribute("AntiGravity") == true;
    end;

    return v24;
end;

function u8.RefreshLive(p25: table, p26: userdata) -- Line: 183
    -- upvalues: u8 (copy), StaffVisibility (copy)
    local v27 = u8.WorldModel(p26);
    local v28;

    if v27 == nil then
        v28 = false;
    else
        v28 = v27:GetAttribute("AntiGravity") == true;
    end;

    p25.antiGravity = v28;
    p25.ghost = StaffVisibility.GhostCharacter(p26);
end;

u8.SHELL_COOLDOWN = 20;
u8.SHELL_GRACE = 0.45;
u8.MOONWARD_GRACE = 3;

function u8.RefreshWinter(p29: table, p30: userdata, p31: number) -- Line: 194
    -- upvalues: u8 (copy)
    local v32 = not (p29.frozen or p29.ghost);

    if v32 then
        if p30:GetAttribute("WinterEnabled") == true then
            v32 = false;
            local Attribute = p30:GetAttribute("WinterEpoch");
            local v33 = p30.Character and p30.Character:GetAttribute("WorldEpoch");

            if Attribute == v33 then
                v32 = not (p30:GetAttribute("GameTeam") or p30:GetAttribute("AdventureEndsAt")) and not p30:GetAttribute("PetBattleActive");
            end;
        else
            v32 = false;
        end;
    end;

    p29.winter = v32;
    local v34;

    if v32 then
        v34 = p30:GetAttribute("WinterSteps") == true;
    else
        v34 = v32;
    end;

    p29.winterSteps = v34;
    local v35;

    if v32 then
        v35 = p30:GetAttribute("WinterShellReadyAt");
    else
        v35 = nil;
    end;

    local v36;

    if typeof(v35) == "number" then
        v36 = p31 < v35 - u8.SHELL_COOLDOWN + u8.SHELL_GRACE;
    else
        v36 = false;
    end;

    p29.shellGrace = v36;
    local Character = p30.Character;

    if Character and not (v32 or (p29.frozen or p29.ghost)) then
        local Attribute = Character:GetAttribute("LunaraWardAt");

        if typeof(Attribute) == "number" and p31 < Attribute + u8.MOONWARD_GRACE then
            p29.shellGrace = Character:GetAttribute("LunaraWardEpoch") == Character:GetAttribute("WorldEpoch");
        end;
    end;
end;

function u8.Limits(p37: userdata) -- Line: 216
    -- upvalues: Zombie (copy), u8 (copy), TopianRig (copy), PlaymodItems (copy), Kinematics2D (copy), wearsGlideItem (copy), StaffVisibility (copy), hasHighJump (copy), wearsSlipperyItem (copy)
    local v38 = Zombie.Worn(p37, "FeetId");
    local v39;

    if typeof(v38) == "number" then
        v39 = u8.HARVEST_MOUNTS[v38] == true;
    else
        v39 = false;
    end;

    local v40;

    if v39 then
        v40 = u8.TRACTOR_SPEED;
    else
        v40 = nil;
    end;

    local Attribute = p37:GetAttribute("PlaymodRunSpeed");

    if typeof(Attribute) == "number" then
        v40 = math.min(v40 or Attribute, Attribute);
    end;

    local v41 = Zombie.Worn(p37, "BackId");
    local v42 = typeof(v41) == "number" and TopianRig.HasDoubleJump(v41) or u8.PreviewingPhainon(p37) or (u8.DOUBLE_JUMP_HANDS[Zombie.Worn(p37, "HandId")] == true and true or (PlaymodItems.Wears(p37, PlaymodItems.DOUBLE_JUMP) or p37:GetAttribute("PlaymodDoubleJump") == true));
    local Xenonite = require(script.Parent.Xenonite);
    local v43 = Xenonite.Apply(p37, "DOUBLE_JUMP", v42);
    local v44 = Xenonite.Flags(p37);
    local v45 = false;

    if v44 ~= 0 then
        local runSpeed = Kinematics2D.GAME.runSpeed;

        if Xenonite.HasFlag(v44, "FORCE_SPEED") then
            v40 = math.max(v40 or runSpeed, runSpeed + 150);
        elseif Xenonite.HasFlag(v44, "BLOCK_SPEED") then
            v40 = math.min(v40 or runSpeed, runSpeed);
            v45 = true;
        end;
    end;

    local v46;

    if typeof(v41) == "number" and u8.MORPH_FLIGHT_BACKS[v41] == true then
        v46 = p37:GetAttribute("ItemTransformed") == true;
    else
        v46 = false;
    end;

    local v47 = {};
    local v48 = u8.WorldModel(p37);
    local v49;

    if v48 == nil then
        v49 = false;
    else
        v49 = v48:GetAttribute("AntiGravity") == true;
    end;

    v47.antiGravity = v49;
    v47.speedLimit = v40;
    v47.frozen = (p37:GetAttribute("PlaymodFrozen") == true or p37:GetAttribute("SurgeryPatient") == true) and true or p37:GetAttribute("TradeLocked") == true;
    v47.doubleJump = v43;
    v47.maxAirJumps = v43 and ((typeof(v41) == "number" and u8.TRIPLE_JUMP_BACKS[v41] or v46) and 2 or 1) or 0;
    v47.flight = typeof(v41) == "number" and u8.FLIGHT_BACKS[v41] == true and true or v46;
    v47.harvesting = v39;
    v47.feetId = v38;
    v47.glide = wearsGlideItem(p37) or v46;
    v47.ghost = StaffVisibility.GhostCharacter(p37);
    local v50;

    if Xenonite.Apply(p37, "HIGH_JUMP", (hasHighJump(p37))) then
        v50 = Kinematics2D.GAME.highJumpGravity;
    else
        v50 = nil;
    end;

    v47.gravity = v50;
    v47.spikeproof = p37:GetAttribute("PlaymodSpikeproof") == true;
    v47.inverted = p37:GetAttribute("PlaymodInverted") == true;
    v47.slippery = wearsSlipperyItem(p37);
    local v51 = not v45 and PlaymodItems.Wears(p37, PlaymodItems.SPEEDY_WATER);
    v47.speedyInWater = v51;

    return v47;
end;

u8.PUSH_ACTION = 60;

function u8.PushDirection(p52: any, p53: number?) -- Line: 284
    -- upvalues: u8 (copy), TileConfig (copy)
    if not p52 or p52.actionType ~= u8.PUSH_ACTION then
        return nil;
    end;

    local v54;

    if typeof(p53) == "number" then
        v54 = bit32.band(p53, TileConfig.TileFlag.FLIPPED) ~= 0;
    else
        v54 = false;
    end;

    return v54 and -1 or 1;
end;

u8.CONVEYOR_ACTION = 144;

function u8.ConveyorDirection(p55: any, p56: number?) -- Line: 292
    -- upvalues: u8 (copy), TileConfig (copy)
    if not p55 or p55.actionType ~= u8.CONVEYOR_ACTION then
        return nil;
    end;

    local v57;

    if typeof(p56) == "number" then
        v57 = bit32.band(p56, TileConfig.TileFlag.FLIPPED) ~= 0;
    else
        v57 = false;
    end;

    return v57 and -1 or 1;
end;

u8.GHOST_SPEED = Kinematics2D.GAME.runSpeed;
local u58 = u8.GHOST_SPEED * Kinematics2D.STEP // 1;
local World = TileConfig.World;
local v59 = Kinematics2D.GAME.hitW / 2;
u8.GHOST_BOUNDS = table.freeze({
    minX = World.MinX * 32 - 16 + v59,
    maxX = (World.MinX + World.Width - 1) * 32 + 16 - v59,
    minY = World.MinY * 32 - 16,
    maxY = (World.MinY + World.Height - 1) * 32 + 16 - Kinematics2D.GAME.hitH
});

function u8.GhostStep(p60: any, p61: number, p62: boolean, p63: boolean) -- Line: 314
    -- upvalues: u8 (copy), u58 (copy), Kinematics2D (copy)
    local GHOST_BOUNDS = u8.GHOST_BOUNDS;
    local v64 = (p62 and 1 or 0) - (p63 and 1 or 0);
    p60.px = math.clamp(p60.px + p61 * u58, GHOST_BOUNDS.minX, GHOST_BOUNDS.maxX);
    p60.py = math.clamp(p60.py + v64 * u58, GHOST_BOUNDS.minY, GHOST_BOUNDS.maxY);
    local v65 = v64 * u8.GHOST_SPEED;
    p60.pvx = p61 * u8.GHOST_SPEED;
    p60.pvy = v65;
    p60.remX = 0;
    p60.remY = 0;
    p60.grounded = false;
    p60.lavaBounce = false;
    p60.isBouncing = false;
    p60.knocked = false;
    p60.inWater = false;
    p60.onIce = false;
    p60.gliding = false;
    p60.jumpSuppressed = false;
    p60.winterFall = nil;
    p60.winterPlatform = nil;
    p60.winterHover = nil;
    p60.winterLaunch = nil;
    p60.winterRescue = nil;
    p60.ghost = true;
    Kinematics2D.Sync(p60);
end;

function u8.Step(p66: any, p67: number, p68: table, p69: table, p70: boolean) -- Line: 331
    -- upvalues: u8 (copy), TileMath (copy), Kinematics2D (copy)
    local v71, v72, v73, v74 = u8.Decode(p67);

    if p69.frozen then
        v71 = 0;
        v72 = false;
        v73 = false;
        v74 = false;
    end;

    if p69.inverted then
        v71 = -v71;
    end;

    if p69.ghost then
        u8.GhostStep(p66, v71, v72 or v73, v74);

        return false, nil, nil, nil, nil;
    end;

    p66.ghost = nil;
    local v75, v76 = TileMath.WorldToGrid((Vector3.new(p66.x, p66.y - Kinematics2D.PIXEL, 0)));
    p66.inWater = p68.water(v75, v76);
    local v77;

    if p68.push then
        v77 = p68.push(v75, v76);
    else
        v77 = nil;
    end;

    local v78;

    if p66.grounded and p68.conveyor then
        local v79, v80 = TileMath.WorldToGrid((Vector3.new(p66.x, p66.y - Kinematics2D.ROOT_OFFSET - Kinematics2D.PIXEL, 0)));
        v78 = p68.conveyor(v79, v80);
    else
        v78 = nil;
    end;

    local speedLimit = p69.speedLimit;

    if p69.speedyInWater and (p66.inWater and not p69.harvesting) then
        speedLimit = math.min(600, (speedLimit or Kinematics2D.GAME.runSpeed) + 100);
    end;

    local v81, v82, v83, v84, v85 = Kinematics2D.Step(p66, v74 and (not v72 and p70) and 0 or v71, v72, v73, p68.solid, speedLimit, p69.maxAirJumps, p66.onIce == true, p69.glide, p69.antiGravity, p69.gravity, p69.spikeproof or p69.shellGrace, v77, p69.flight, v74, v78, p69.winter, p69.winterSteps);

    if p66.grounded then
        local v86, v87 = TileMath.WorldToGrid((Vector3.new(p66.x, p66.y - Kinematics2D.ROOT_OFFSET - Kinematics2D.PIXEL, 0)));
        p66.onIce = p69.slippery == true and true or p68.ice(v86, v87);
    end;

    return v81, v82, v83, v84, v85;
end;

function u8.Flags(p88) -- Line: 368
    return (p88.grounded and 1 or 0) + (p88.lavaBounce and 2 or 0) + (p88.isBouncing and 4 or 0) + (p88.inWater and 8 or 0) + (p88.onIce and 16 or 0) + (p88.knocked and 32 or 0) + (p88.flightActive and 64 or 0) + (p88.jumpSuppressed and 128 or 0) + (p88.winterPlatform and 256 or 0) + (p88.winterHover and 512 or 0) + (p88.winterFall or 0) * 1024;
end;

function u8.Restore(p89: any, p90: number, p91: number, p92: number, p93: number, p94: number, p95: number, p96: number, p97: number) -- Line: 377
    -- upvalues: Kinematics2D (copy)
    p89.px = p90;
    p89.py = p91;
    p89.pvx = p92;
    p89.pvy = p93;
    p89.remX = p94;
    p89.remY = p95;
    p89.grounded = bit32.btest(p96, 1);
    p89.lavaBounce = bit32.btest(p96, 2);
    p89.isBouncing = bit32.btest(p96, 4);
    p89.inWater = bit32.btest(p96, 8);
    p89.onIce = bit32.btest(p96, 16);
    p89.knocked = bit32.btest(p96, 32);
    p89.flightActive = bit32.btest(p96, 64) and true or nil;
    p89.jumpSuppressed = bit32.btest(p96, 128) and true or nil;
    p89.winterPlatform = bit32.btest(p96, 256) and true or nil;
    p89.winterHover = bit32.btest(p96, 512) and true or nil;
    local v98;

    if p96 >= 1024 then
        v98 = math.floor(p96 / 1024);
    else
        v98 = nil;
    end;

    p89.winterFall = v98;
    p89.winterLaunch = nil;
    p89.winterRescue = nil;
    p89.airJumpsRemaining = p97 % 8;
    local v99 = (p97 - p97 % 8) / 8;

    if v99 <= 0 then
        v99 = nil;
    end;

    p89.flightUsed = v99;
    Kinematics2D.Sync(p89);
end;

function u8.PackAir(p100) -- Line: 400
    return (p100.airJumpsRemaining or 0) + 8 * (p100.flightUsed or 0);
end;

function u8.Copy(p101, p102) -- Line: 404
    -- upvalues: u8 (copy)
    u8.Restore(p102, p101.px, p101.py, p101.pvx, p101.pvy, p101.remX, p101.remY, u8.Flags(p101), u8.PackAir(p101));
end;

function u8.Motion(p103: any, p104: boolean) -- Line: 410
    -- upvalues: Kinematics2D (copy)
    return p103.ghost and (p103.vx == 0 and p103.vy == 0 and "Idle" or "Walk") or (p103.inWater and not p104 and "Swim" or (p103.winterHover and "Idle" or (p103.winterPlatform and (math.abs(p103.vx) > 8 * Kinematics2D.PIXEL and "Walk" or "Idle") or (p103.grounded and (math.abs(p103.vx) > 8 * Kinematics2D.PIXEL and "Walk" or (p104 and "Sit" or "Idle")) or (p103.vy > 0 and "Jump" or "Fall")))));
end;

return u8;