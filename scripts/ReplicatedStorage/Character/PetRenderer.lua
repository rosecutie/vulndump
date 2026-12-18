-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local GameAudio = require(Shared.GameAudio);
local ItemTint = require(Shared.ItemTint);
local NativePunchSprites = require(Shared.NativePunchSprites);
local PetSprites = require(Shared.PetSprites);
local PolluxFlight = require(script.Parent.PolluxFlight);
local PunchEffects = require(Shared.PunchEffects);
local TileConfig = require(Shared.TileConfig);
local TileIndex = require(Shared.TileIndex);
local Zombie = require(Shared.Zombie);
local PunchRenderer = require(script.Parent.PunchRenderer);
local WinterFx = require(script.Parent.WinterFx);
local u1 = TileConfig.TILE_SIZE_Y / 32;
local u2 = { 0, 1, 0, 2 };
local u3 = { 0, 1, 0, 2, 0, 1, 0, 2 };
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
local Color3_fromRGB_ret = Color3.fromRGB(4, 12, 20);
local Random_new_ret = Random.new();
local u4 = {};
u4.__index = u4;
local NONE = TileConfig.CollisionType.NONE;

local function standable(p5: number, p6: number) -- Line: 88
    -- upvalues: TileIndex (copy), TileConfig (copy), NONE (copy)
    local v7 = TileIndex.At("Foreground", p5, p6);

    if v7 then
        v7 = v7:GetAttribute("ItemId");
    end;

    local v8;

    if typeof(v7) == "number" then
        v8 = TileConfig.GetItem(v7);
    else
        v8 = nil;
    end;

    local v9;

    if v8 == nil then
        v9 = false;
    else
        v9 = v8.collisionType ~= NONE;
    end;

    return v9;
end;

local function groundAt(p10: number, p11: number) -- Line: 97
    -- upvalues: TileConfig (copy), u1 (copy), TileIndex (copy), NONE (copy)
    local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
    local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;
    local math_floor_ret = math.floor((p10 * u1 + TILE_SIZE_X / 2) / TILE_SIZE_X);
    local math_floor_ret2 = math.floor((-p11 * u1 - 0.01 + TILE_SIZE_Y / 2) / TILE_SIZE_Y);

    for i = math_floor_ret2 + 1, math_floor_ret2 - 3, -1 do
        local v12 = TileIndex.At("Foreground", math_floor_ret, i);

        if v12 then
            v12 = v12:GetAttribute("ItemId");
        end;

        local v13;

        if typeof(v12) == "number" then
            v13 = TileConfig.GetItem(v12);
        else
            v13 = nil;
        end;

        local v14;

        if v13 == nil then
            v14 = false;
        else
            v14 = v13.collisionType ~= NONE;
        end;

        local v15;

        if v14 then
            local v16 = TileIndex.At("Foreground", math_floor_ret, i + 1);

            if v16 then
                v16 = v16:GetAttribute("ItemId");
            end;

            local v17;

            if typeof(v16) == "number" then
                v17 = TileConfig.GetItem(v16);
            else
                v17 = nil;
            end;

            local v18;

            if v17 == nil then
                v18 = false;
            else
                v18 = v17.collisionType ~= NONE;
            end;

            if not v18 then
                return -((i + 0.5) * TILE_SIZE_Y) / u1;
            end;

            v15 = i;
        else
            v15 = i;
        end;
    end;

    return nil;
end;

local u19 = { "sniff", "bow", "toss", "toss", "wag" };
local u20 = {
    sniff = 1.8,
    bow = 1.4,
    toss = 2.6,
    wag = 2
};

local function cellAt(p21: any, p22: number) -- Line: 114
    return p21.x + p22 % p21.frames * 64, p21.y;
end;

local function bigFrame(p23: any, p24: any, p25: number, p26: boolean, p27, p28: number) -- Line: 120
    if p25 < p23.attackUntil then
        local attack = p24.attack;
        local math_floor_ret = math.floor(p23.frameTime * 10);

        return attack.x + math_floor_ret % attack.frames * 64, attack.y, 0, nil, 0;
    end;

    local jump = p24.jump;
    local v29 = p25 - p23.hopAt;

    if jump and v29 < 0.5 then
        return jump.x + (v29 < 0.08 and 0 or 1) % jump.frames * 64, jump.y, math.sin(3.141592653589793 * v29 / 0.5) * -12, nil, 0;
    end;

    if jump and math.abs(p27.Y) > 3 then
        return jump.x + 1 % jump.frames * 64, jump.y, 0, nil, 0;
    end;

    if p26 then
        local run = p24.run;
        local v30, v31;

        if p23.running and run then
            local math_floor_ret = math.floor(p23.frameTime * 13);
            v30 = run.x + math_floor_ret % run.frames * 64;
            v31 = run.y;
        else
            local walk = p24.walk;
            local math_floor_ret = math.floor(p23.frameTime * 10);
            v30 = walk.x + math_floor_ret % walk.frames * 64;
            v31 = walk.y;
        end;

        return v30, v31, 0, nil, 0;
    end;

    local v32 = p25 - p23.actAt;
    local act = p23.act;
    local sniff = p24.sniff;
    local bow = p24.bow;
    local carry = p24.carry;

    if act == "sniff" and sniff then
        local math_floor_ret = math.floor(v32 * 6);

        return sniff.x + math_floor_ret % sniff.frames * 64, sniff.y, 0, nil, 0;
    end;

    if act == "bow" and bow then
        local math_floor_ret = math.floor(v32 * 9);

        return bow.x + math_floor_ret % bow.frames * 64, bow.y, 0, nil, 0;
    end;

    if act ~= "toss" or not (carry and jump) then
        local idle = p24.idle;
        local math_floor_ret = math.floor(p23.frameTime * 9);

        return idle.x + math_floor_ret % idle.frames * 64, idle.y, 0, nil, 0;
    end;

    local v33;

    if v32 >= 0.68 and v32 < 1.25 then
        local v34 = (v32 - 0.68) / 0.57;
        v33 = Vector2.new(p28 * (23 + 6 * v34), -14 - 176 * v34 * (1 - v34) - 10 * v34);
    else
        v33 = nil;
    end;

    local v35 = math.floor(v32 * 16) % 4;
    local v36 = 0;
    local v37, v38;

    if v32 < 0.6 then
        local math_floor_ret = math.floor(v32 * 8);
        v37 = carry.x + math_floor_ret % carry.frames * 64;
        v38 = carry.y;
    elseif v32 < 0.75 then
        local skill = p24.skill;
        v37 = skill.x + 1 % skill.frames * 64;
        v38 = skill.y;
    elseif v32 < 1 then
        local skill = p24.skill;
        v37 = skill.x + 2 % skill.frames * 64;
        v38 = skill.y;
    elseif v32 < 1.1 then
        v37 = jump.x + 0 % jump.frames * 64;
        v38 = jump.y;
    elseif v32 < 1.4 then
        v37 = jump.x + 1 % jump.frames * 64;
        v38 = jump.y;
        v36 = math.sin(3.141592653589793 * (v32 - 1.1) / 0.3) * -10;
    else
        local math_floor_ret = math.floor(v32 * 8);
        v37 = carry.x + math_floor_ret % carry.frames * 64;
        v38 = carry.y;
    end;

    return v37, v38, v36, v33, v35;
end;

function u4.new(p39: userdata, p40: any, p41: number, p42: number) -- Line: 187
    -- upvalues: AssetImages (copy), ItemTint (copy), PunchRenderer (copy), PetSprites (copy), WinterFx (copy), PolluxFlight (copy), u4 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "PetSprite";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    local v43;

    if p40.big then
        v43 = p40.big.sheet;
    else
        v43 = not p40.sheet and "flytopian_pets.png" or p40.sheet.sheet;
    end;

    ImageLabel.Image = AssetImages.Get(v43);

    if p40.rainbow then
        ImageLabel.ImageColor3 = ItemTint.RainbowColor(os.clock(), 2);
    elseif p40.tint then
        ImageLabel.ImageColor3 = p40.tint;
    end;

    ImageLabel.ZIndex = 9;
    ImageLabel.Parent = p39;
    local v44 = nil;
    local v45 = p40.big and p40.big.aura;

    if v45 then
        v44 = Instance.new("ImageLabel");
        v44.Name = "PetAura";
        v44.BackgroundTransparency = 1;
        v44.AnchorPoint = Vector2.new(0.5, 0.5);
        v44.ResampleMode = Enum.ResamplerMode.Pixelated;
        v44.Image = ImageLabel.Image;
        v44.ImageRectOffset = Vector2.new(v45.x, v45.y);
        v44.ImageRectSize = Vector2.new(v45.size, v45.size);
        v44.ZIndex = 7;
        v44.Parent = p39;
    end;

    local v46 = {
        frameTime = 0,
        walking = false,
        attackFacing = 1,
        nextFlame = (1 / 0),
        attackStart = 0,
        attackUntil = 0,
        attackTarget = nil,
        nextPrint = 0,
        printSide = 1,
        running = false,
        hopAt = (-1 / 0),
        ownerState = "",
        act = nil,
        actAt = 0,
        sprite = ImageLabel,
        spec = p40,
        updatedAt = p41,
        lastPunch = p42
    };
    local v47;

    if p40.legendary then
        v47 = PunchRenderer.new();
    else
        v47 = nil;
    end;

    v46.flames = v47;
    v46.petPunch = p42;
    v46.aura = v44;
    v46.prints = {};
    local v48;

    if p40 == PetSprites[17110] then
        v48 = WinterFx.new(p39, p41);
    else
        v48 = nil;
    end;

    v46.winter = v48;
    local v49;

    if p40 == PetSprites[17112] then
        v49 = PolluxFlight.new(p39, ImageLabel);
    else
        v49 = nil;
    end;

    v46.dragon = v49;
    v46.bat = p40.flying and (p40.big and p40.big.sheet == "zzz_vesper.png") and {
        facing = 1,
        velocity = Vector2.zero,
        swoop = Vector2.zero,
        pulseAt = p41,
        readyAt = p41
    } or nil;
    v46.nextAct = p41 + 2;
    local v50 = {
        center = Vector3.new(0, 0, 0),
        at = 0,
        legendary = p40.legendary == true
    };
    local v51;

    if p40.legendary then
        v51 = Vector2.new(48, -13);
    else
        v51 = Vector2.new(8, -16) * (p40.big and p40.big.worldScale or 1);
    end;

    v50.mouth = v51;
    v46.mouth = v50;

    return setmetatable(v46, u4);
end;

local function positionName(p52: any, p53, p54, p55: number) -- Line: 236
    local nameTag = p52.nameTag;

    if not nameTag then
        return;
    end;

    local UDim2_fromScale_ret = UDim2.fromScale(140 / p53.X, 9.5 / p53.Y);
    nameTag.Size = UDim2_fromScale_ret;
    local v56 = p54.Y - p55 - 2;
    nameTag.Position = UDim2.fromScale(0.5 + p54.X / p53.X, 0.5 + v56 / p53.Y);
    local nameShadow = p52.nameShadow;

    if nameShadow then
        nameShadow.Size = UDim2_fromScale_ret;
        nameShadow.Position = UDim2.fromScale(0.5 + (p54.X + 0.75) / p53.X, 0.5 + (v56 + 0.75) / p53.Y);
    end;
end;

local function publishMouth(p57: any, p58: userdata?, p59, p60: number) -- Line: 250
    -- upvalues: u1 (copy), PunchRenderer (copy)
    if not p58 then
        return;
    end;

    local mouth = p57.mouth;
    mouth.center = Vector3.new(p59.X * u1, -p59.Y * u1, p60);
    mouth.at = os.clock();
    PunchRenderer.PetMouths[p58] = mouth;
end;

local function flyVesper(p61: any, p62: table, p63: any, p64: number, p65: number, p66: number, p67, p68, p69: number, p70: string, p71: number, p72: vector?, p73: number?, p74: vector?) -- Line: 258
    -- upvalues: GuiService (copy), u1 (copy), positionName (copy)
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v75 = p68 - Vector2.new(p69 * 42, 27);
    local v76 = (p61.position or v75) - v75;

    if p61.position and v76.Magnitude <= 350 then
        local math_exp_ret = math.exp(p66 * -15);
        local v77 = (p62.velocity + v76 * 15) * p66;
        v75 = v75 + (v76 + v77) * math_exp_ret;
        p62.velocity = (p62.velocity - v77 * 15) * math_exp_ret;
    else
        local Vector2_zero = Vector2.zero;
        p62.velocity = Vector2.zero;
        p62.swoop = Vector2_zero;
        p62.facing = p69;
        p62.readyAt = p65;
        p62.pulseAt = p65;
        local sprite = p61.sprite;
        p61.attackUntil = 0;
        sprite.Rotation = 0;
    end;

    p61.position = v75;
    local v78 = v75 - p68;
    local math_max_ret = math.max(0, 1 - (v78.X / 42) ^ 2);
    local Vector2_new_ret = Vector2.new(v78.X, math.clamp(v78.Y, -44, -17) - math_max_ret * math_max_ret * (ReducedMotionEnabled and 13 or 26));
    local math_max_ret2 = math.max(p71, p73 or 0);

    if p62.readyAt < math_max_ret2 and (p61.attackUntil + 0.16 <= math_max_ret2 and (math_max_ret2 <= p65 and p65 - math_max_ret2 < 0.2)) then
        if p71 < math_max_ret2 then
            p72 = p74;
        end;

        p61.attackStart = math_max_ret2;
        p61.attackUntil = math_max_ret2 + 0.24;
        local v79;

        if p72 then
            v79 = Vector2.new(p72.X, -p72.Y) / u1;
        else
            v79 = p68;
        end;

        p61.attackTarget = v79;

        if math_max_ret2 - p62.pulseAt > 0.75 then
            p62.pulseAt = math_max_ret2;
        end;
    end;

    local v80 = p65 < p61.attackUntil;
    local v81;

    if v80 and p61.attackTarget then
        v81 = p61.attackTarget - (p68 + Vector2_new_ret);
    else
        v81 = -Vector2_new_ret;
    end;

    if math.abs(v81.X) > 3 then
        p62.facing = math.sign(v81.X);
    end;

    local v82;

    if v80 and not ReducedMotionEnabled then
        local v83 = 13 / math.max(1, v81.Magnitude);
        v82 = v81 * math.min(0.35, v83);
    else
        v82 = Vector2.zero;
    end;

    p62.swoop = p62.swoop:Lerp(v82, 1 - math.exp(-(v80 and 19 or 11) * p66));
    local Magnitude = p62.velocity.Magnitude;

    if Magnitude > 310 then
        p61.running = true;
    elseif Magnitude < 205 then
        p61.running = false;
    end;

    local v84 = (Magnitude > 24 or (p70 == "Walk" or p70 == "Jump")) and true or p70 == "Fall";
    local v85;

    if p61.running and p63.run then
        v85 = p63.run;
    elseif v84 then
        v85 = p63.walk;
    else
        v85 = p63.idle;
    end;

    p61.frameTime = (p61.frameTime + p66 * (math.min(1.65, Magnitude / 290) + 1.85)) % 1;
    local math_floor_ret = math.floor(p61.frameTime * v85.frames);
    local v86 = v85.x + math_floor_ret % v85.frames * 64;
    local y = v85.y;

    if v80 then
        local attack = p63.attack;
        local math_floor_ret2 = math.floor((p65 - p61.attackStart) / 0.24 * p63.attack.frames);
        v86 = attack.x + math_floor_ret2 % attack.frames * 64;
        y = attack.y;
    end;

    local math_clamp_ret = math.clamp(p62.velocity.Y * 0.045 + p62.swoop.Y * 1.8, -20, 20);
    local sprite = p61.sprite;
    local math_clamp_ret2 = math.clamp(p62.velocity.X * (0.018 - math_max_ret * 0.045) + p62.facing * math_clamp_ret, -23, 23);
    sprite.Rotation = ReducedMotionEnabled and 0 or sprite.Rotation + (math_clamp_ret2 - sprite.Rotation) * (1 - math.exp(p66 * -14));

    if not ReducedMotionEnabled then
        local v87 = math.sin(p65 * 3.1) * 2.5 + math.sin(p61.frameTime * 2 * 3.141592653589793) * 0.85;
        Vector2_new_ret = Vector2_new_ret + (p62.swoop + Vector2.new(math.sin(p65 * 1.9) * 2, v87));
    end;

    local v88 = p64 * 64;
    local v89 = ReducedMotionEnabled and 1 or 1 - math_max_ret ^ 4 * 0.33;
    sprite.ImageRectOffset = Vector2.new(v86 + (p62.facing < 0 and 64 or 0), y);
    sprite.ImageRectSize = Vector2.new(p62.facing * 64, 64);
    sprite.Size = UDim2.fromScale(v88 * v89 / p67.X, v88 / p67.Y);
    sprite.Position = UDim2.fromScale(0.5 + Vector2_new_ret.X / p67.X, 0.5 + Vector2_new_ret.Y / p67.Y);
    local aura = p61.aura;

    if aura then
        if p65 - p62.pulseAt > 3.8 then
            p62.pulseAt = p65;
        end;

        local v90 = (p65 - p62.pulseAt) / 0.78;
        aura.Visible = not ReducedMotionEnabled and v90 < 1;

        if aura.Visible then
            local v91 = v88 * (v90 * 1.25 + 0.7);
            aura.Size = UDim2.fromScale(v91 / p67.X, v91 / p67.Y);
            aura.Position = sprite.Position;
            aura.ImageTransparency = 1 - math.sin(3.141592653589793 * v90) * 0.62;
        end;
    end;

    p61.mouth.mouth = Vector2.new((v80 and 4 or 2) * v89, v80 and 4 or 1) * p64;
    positionName(p61, p67, Vector2_new_ret, v88 / 2);

    return p68 + Vector2_new_ret;
end;

function u4.Update(p92: any, p93: userdata, p94: vector, p95, p96: number, p97: number, p98: string, p99: boolean, p100: number, p101: vector?, p102: number?, p103: number?, p104: vector?) -- Line: 339
    -- upvalues: WinterFx (copy), u1 (copy), PunchRenderer (copy), positionName (copy), flyVesper (copy), groundAt (copy), Random_new_ret (copy), u20 (copy), u19 (copy), u3 (copy), u2 (copy), NativePunchSprites (copy), PunchEffects (copy), Zombie (copy), GameAudio (copy), bigFrame (copy), ItemTint (copy)
    local math_clamp_ret = math.clamp(p96 - p92.updatedAt, 0, 0.1);
    p92.updatedAt = p96;
    p92.sprite.Visible = p99;

    if p92.nameTag then
        p92.nameTag.Visible = p99;
    end;

    if p92.nameShadow then
        p92.nameShadow.Visible = p99;
    end;

    if p92.aura then
        p92.aura.Visible = p99;
    end;

    if p92.stick and not p99 then
        p92.stick.Visible = false;
    end;

    for _, v in ipairs(p92.prints) do
        v.label.Visible = p99;
    end;

    local flames = p92.flames;
    local winter = p92.winter;
    local dragon = p92.dragon;

    if not p99 then
        p92.position = nil;
        p92.ground = nil;
        p92.lastPunch = p100;
        p92.nextFlame = (1 / 0);

        if flames then
            flames:Clear();
        end;

        if winter then
            WinterFx.Hide(winter, p96);
        end;

        if dragon then
            dragon:Hide();
        end;

        return;
    end;

    local v105 = Vector2.new(p94.X, -p94.Y) / u1;
    local v106 = p93.Adornee and p93.Adornee.Parent;
    local v107 = Vector2.new(p93.Size.X.Scale, p93.Size.Y.Scale) / u1;

    if winter then
        if v106 then
            local StudsOffsetWorldSpace = p93.StudsOffsetWorldSpace;
            WinterFx.Update(winter, v106, p96, v107, v105, Vector2.new(-StudsOffsetWorldSpace.X, StudsOffsetWorldSpace.Y) / u1);
        else
            WinterFx.Hide(winter, p96);
        end;
    end;

    local flying = p92.spec.flying;
    local v108 = p92.spec.legendary == true;
    local big = p92.spec.big;
    local v109 = big and (big.worldScale or 1) or 1;

    if dragon then
        local v110, v111 = dragon:Step(p96, math_clamp_ret, v107, v105, p97, p98, v109, p100, p101, p103, p104);
        p92.position = v110;
        p92.mouth.mouth = Vector2.new(math.abs(v111.X), v111.Y);
        local Z = p94.Z;

        if v106 then
            local mouth = p92.mouth;
            mouth.center = Vector3.new(v110.X * u1, -v110.Y * u1, Z);
            mouth.at = os.clock();
            PunchRenderer.PetMouths[v106] = mouth;
        end;

        local math_rad_ret = math.rad(dragon.pitch);
        local math_sin_ret = math.sin(math_rad_ret);
        positionName(p92, v107, v110 - v105, (math.abs(math_sin_ret) * 15 + 48) * v109);

        return;
    end;

    if p92.bat and big then
        local v112 = flyVesper(p92, p92.bat, big, v109, p96, math_clamp_ret, v107, v105, p97, p98, p100, p101, p103, p104);

        if not v106 then
            return;
        end;

        local mouth = p92.mouth;
        mouth.center = Vector3.new(v112.X * u1, -v112.Y * u1, p94.Z);
        mouth.at = os.clock();
        PunchRenderer.PetMouths[v106] = mouth;

        return;
    end;

    local v113;

    if p98 == "Jump" then
        v113 = false;
    else
        v113 = p98 ~= "Fall";
    end;

    if v113 or not p92.ground then
        p92.ground = v105.Y;
    end;

    local ground = p92.ground;
    local v114 = v108 and 46 or (big and 40 or (flying and 32 or 24));
    local Vector2_new = Vector2.new;
    local v115 = v105.X - p97 * v114;
    local v116;

    if flying then
        v116 = v105.Y - (v108 and 36 or 20);
    else
        v116 = math.max(ground, v105.Y);
    end;

    local v117 = Vector2_new(v115, v116);

    if winter and winter.airborne then
        v117 = v105 - Vector2.new(p97 * v114, 1);
    elseif big and not flying then
        local v118 = ground + 16;
        local X = v117.X;
        local v119 = nil;

        for _, v in ipairs({ 1, 0.5, 0 }) do
            local v120 = v105.X - p97 * v114 * v;
            v119 = groundAt(v120, v118);

            if v119 then
                X = v120;
                break;
            end;
        end;

        v117 = Vector2.new(X, (v119 or v118) - 32 * v109);
    end;

    local v121 = p92.position or v117;
    local v122 = v117 - v121;
    local Magnitude = v122.Magnitude;

    if (flying and 350 or 60) < Magnitude then
        p92.ground = v105.Y;
        v121 = v117;
    elseif Magnitude > 0 then
        if big then
            if math.abs(v122.X) > 40 then
                p92.running = true;
            elseif Magnitude < 10 then
                p92.running = false;
            end;
        end;

        local v123 = big and p92.running and 560 or 350;
        local v124;

        if flying then
            local v125 = Magnitude * (1 - math.exp(math_clamp_ret * -8));
            v124 = math.min(math_clamp_ret * 800, v125);
        else
            v124 = v123 * math_clamp_ret;
        end;

        v121 = v121 + v122 * math.min(1, v124 / Magnitude);
    end;

    p92.position = v121;
    local v126 = not flying and (Magnitude > 0.5 and true or p98 == "Walk");

    if v126 ~= p92.walking then
        p92.frameTime = 0;
    end;

    if big then
        if p98 == "Jump" and (p92.ownerState ~= "Jump" and not v126) then
            p92.hopAt = p96;
        end;

        local act = p92.act;

        if v126 or p96 < p92.attackUntil then
            p92.act = nil;
            p92.nextAct = p96 + Random_new_ret:NextNumber(1.5, 3);
        elseif act and p96 - p92.actAt >= (u20[act] or 2) then
            p92.act = nil;
            p92.nextAct = p96 + Random_new_ret:NextNumber(3, 6);
        elseif not act and p92.nextAct <= p96 then
            p92.act = u19[Random_new_ret:NextInteger(1, #u19)];
            p92.actAt = p96;
        end;
    end;

    p92.ownerState = p98;
    p92.walking = v126;
    p92.frameTime = p92.frameTime + math_clamp_ret;
    local math_floor_ret = math.floor(p92.frameTime * 10);
    local v127;

    if v108 then
        v127 = u3[math_floor_ret % #u3 + 1];
    elseif flying or v126 then
        v127 = u2[math_floor_ret % #u2 + 1];
    else
        v127 = not p92.spec.chew and 0 or math.floor(p92.frameTime * 2) % 2 + 4;
    end;

    local v128;

    if flying or math.abs(v122.X) <= 0.5 then
        v128 = p97;
    else
        v128 = math.sign(v122.X);
    end;

    local v129 = not flying and 0 or math.sin(p92.frameTime * 2 * 3.141592653589793) * 4;
    local v130 = v121 + Vector2.new(0, v129);

    if p100 ~= p92.petPunch and p100 <= p96 then
        p92.petPunch = p100;
        local v131;

        if v106 and v106:IsA("Model") then
            v131 = NativePunchSprites.Effects[PunchEffects.Resolve(v106)];
        else
            v131 = nil;
        end;

        local v132;

        if big == nil or v106 == nil then
            v132 = false;
        else
            v132 = v106:IsA("Model") and Zombie.RiftHand(v106) ~= nil;
        end;

        if (v131 and v131.pet or v132) and p96 - p100 < 0.25 then
            p92.attackStart = p100;
            p92.attackUntil = p100 + 0.25;
            p92.attackFacing = p101 and (p101.X >= v130.X * u1 and 1 or -1) or p97;
            local v133;

            if p101 then
                v133 = Vector2.new(p101.X, -p101.Y) / u1;
            else
                v133 = nil;
            end;

            p92.attackTarget = v133;
        end;
    end;

    local v134 = p96 < p92.attackUntil;

    if v134 then
        v128 = p92.attackFacing;
        v127 = not (v108 or (big or (p92.spec.sheet or flying))) and 5 or v127;

        if p92.spec.lunge and p92.attackTarget then
            local math_clamp_ret2 = math.clamp(p96 - p92.attackStart, 0, 0.25);
            local v135;

            if math_clamp_ret2 <= 0.2 then
                v135 = math_clamp_ret2 * 5;
            else
                v135 = math.max(0, (0.25 - math_clamp_ret2) * 20);
            end;

            v130 = v130:Lerp(p92.attackTarget, v135);
        end;
    end;

    local Z = p94.Z;

    if v106 then
        local mouth = p92.mouth;
        mouth.center = Vector3.new(v130.X * u1, -v130.Y * u1, Z);
        mouth.at = os.clock();
        PunchRenderer.PetMouths[v106] = mouth;
    end;

    if flames then
        local v136 = p96 - p100;
        local v137;

        if p100 > 0 and v136 >= 0 then
            v137 = v136 < 0.25;
        else
            v137 = false;
        end;

        if p100 ~= p92.lastPunch and v136 >= 0 then
            p92.lastPunch = p100;
            p92.nextFlame = not v137 and (1 / 0) or math.floor(v136 / 0.02);

            if p101 and p101.X ~= v130.X * u1 then
                p97 = math.sign(p101.X - v130.X * u1);
            end;

            p92.attackFacing = p97;

            if v137 then
                GameAudio.Play("DragonBreath", p94);
            end;
        end;

        if v137 and p92.nextFlame < (1 / 0) then
            v128 = p92.attackFacing;
            v127 = v127 + 3;

            if p92.nextFlame < 10 and p92.nextFlame * 0.02 <= v136 then
                local Vector3_new_ret = Vector3.new((v130.X + v128 * 48) * u1, -(v130.Y - 13) * u1, p94.Z + 0.3);
                local v138;

                if p101 then
                    v138 = Vector3.new(p101.X, p101.Y, Vector3_new_ret.Z) - Vector3_new_ret;
                else
                    v138 = Vector3.new(v128 * 64 * u1, 0, 0);
                end;

                local v139;

                if v138.Magnitude > 0.001 then
                    local math_atan2_ret = math.atan2(-v138.Y, v138.X);
                    v139 = math.deg(math_atan2_ret);
                elseif v128 < 0 then
                    v139 = 180;
                else
                    v139 = 0;
                end;

                while p92.nextFlame < 10 and p92.nextFlame * 0.02 <= v136 do
                    local v140 = p100 + p92.nextFlame * 0.02;

                    for i = 1, 3 do
                        local v141 = v139 + Random_new_ret:NextNumber(-5, 5);
                        local math_rad_ret = math.rad(v141);
                        local math_cos_ret = math.cos(math_rad_ret);
                        local v142 = -math.sin(math_rad_ret);
                        local v143 = Vector3.new(math_cos_ret, v142, 0) * v138.Magnitude;
                        local v144 = Random_new_ret:NextNumber(-4, 4);
                        local v145 = Random_new_ret:NextNumber(-4, 4);
                        local v146 = v143 + Vector3.new(v144, v145, 0) * u1;
                        local v147 = Random_new_ret:NextNumber(-4, 4);
                        local v148 = Random_new_ret:NextNumber(-4, 4);
                        local v149 = Vector3_new_ret + Vector3.new(v147, v148, 0) * u1;
                        flames:Add(89, v149, v149 + v146, v140, nil, v139 - 90);
                        local _ = i;
                    end;

                    p92.nextFlame = p92.nextFlame + 1;
                end;
            end;
        end;

        flames:Step(p96);
    end;

    local v150 = v108 and 128 or (big and 64 or 32);
    local v151 = (v108 or big) and 64 or 32;
    local v152 = p92.spec.x + v127 % (v108 and 3 or 6) * v150;
    local v153 = p92.spec.y + ((not v108 or v127 < 3) and 0 or v151);
    local sheet = p92.spec.sheet;

    if sheet then
        local v154;

        if p98 == "Jump" and sheet.rise then
            v154 = sheet.rise;
        elseif p98 == "Fall" and sheet.fall then
            v154 = sheet.fall;
        elseif (v126 or flying) and sheet.move then
            v154 = sheet.move;
        else
            v154 = sheet.stand or sheet.move;
        end;

        if v154 then
            local keys = v154.keys;
            local v155 = keys[1];
            local v156;

            if v154 == sheet.move then
                v156 = not sheet.stand and not (v126 or flying);
            else
                v156 = false;
            end;

            if not v156 then
                local v157 = p92.frameTime * 1000 % v154.period;

                for _, v in keys do
                    if v157 < v[1] then
                        break;
                    end;

                    v155 = v;
                end;
            end;

            v152 = v155[2] * 32;
            v153 = v155[3] * 32;
        end;
    end;

    local v158, v159;

    if big then
        local v160;
        v152, v153, v160, v158, v159 = bigFrame(p92, big, p96, v126, v122, v128);
        v130 = v130 + Vector2.new(0, v160);
    else
        v158 = nil;
        v159 = 0;
    end;

    local v161 = v130 - v105;
    local v162;

    if winter and v106 then
        local v163;

        if p98 == "Idle" then
            v163 = not (v126 or v134) and p96 - p100 > 0.6;
        else
            v163 = false;
        end;

        local v164, v165;
        v161, v152, v153, v164, v165 = WinterFx.Pose(winter, v106, p96, v107, v161, v128, p102 or 1, v163, v152, v153);
        p92.sprite.Rotation = v165;
        v109 = v109 * v164;
        v162 = winter.duo and 10 or 0;

        if v164 < 1 then
            if p92.nameTag then
                p92.nameTag.Visible = false;
            end;

            if p92.nameShadow then
                p92.nameShadow.Visible = false;
            end;
        end;
    else
        v162 = 0;
    end;

    p92.sprite.ImageRectOffset = Vector2.new(v152 + (v128 >= 0 and 0 or v150), v153);
    p92.sprite.ImageRectSize = Vector2.new(v150 * v128, v151);
    p92.sprite.Size = UDim2.fromScale(v150 * v109 / v107.X, v151 * v109 / v107.Y);
    p92.sprite.Position = UDim2.fromScale(0.5 + v161.X / v107.X, 0.5 + v161.Y / v107.Y);

    if p92.spec.rainbow then
        p92.sprite.ImageColor3 = ItemTint.RainbowColor(os.clock(), 2);
    elseif p92.spec.tint then
        p92.sprite.ImageColor3 = p92.spec.tint;
    end;

    local aura = p92.aura;

    if aura then
        local v166;

        if big and (big.sheet == "zzz_lunara.png" and v106) then
            v166 = v106:GetAttribute("LunaraWardAt");
        else
            v166 = nil;
        end;

        local v167;

        if typeof(v166) == "number" then
            local v168 = 1 - (workspace:GetServerTimeNow() - v166) / 3;
            v167 = math.clamp(v168, 0, 1);
        else
            v167 = 0;
        end;

        local v169 = 64 * v109 * (math.sin(p96 * 2.2) * 0.05 + 1.25 + v167 * 0.5);
        aura.Size = UDim2.fromScale(v169 / v107.X, v169 / v107.Y);
        aura.Position = UDim2.fromScale(0.5 + v161.X / v107.X, 0.5 + (v161.Y - 6 * v109) / v107.Y);
        aura.ImageTransparency = (math.sin(p96 * 2.2) * 0.12 + 0.25) * (1 - v167);
    end;

    local v170;

    if big then
        v170 = big.stick;
    else
        v170 = big;
    end;

    if v170 and v158 then
        local stick = p92.stick;

        if not stick then
            stick = Instance.new("ImageLabel");
            stick.Name = "PetStick";
            stick.BackgroundTransparency = 1;
            stick.AnchorPoint = Vector2.new(0.5, 0.5);
            stick.ResampleMode = Enum.ResamplerMode.Pixelated;
            stick.Image = p92.sprite.Image;
            stick.ZIndex = 10;
            stick.Parent = p93;
            p92.stick = stick;
        end;

        local v171 = v161 + v158;
        stick.Visible = true;
        stick.ImageRectOffset = Vector2.new(v170.x + v159 * v170.size, v170.y);
        stick.ImageRectSize = Vector2.new(v170.size, v170.size);
        stick.Size = UDim2.fromScale(v170.size / v107.X, v170.size / v107.Y);
        stick.Position = UDim2.fromScale(0.5 + v171.X / v107.X, 0.5 + v171.Y / v107.Y);
    elseif p92.stick then
        p92.stick.Visible = false;
    end;

    if big then
        big = big.paw;
    end;

    if big then
        if v126 and (v113 and not (winter and winter.airborne)) and p92.nextPrint <= p96 then
            p92.nextPrint = p96 + 0.28;
            p92.printSide = -p92.printSide;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "PawPrint";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.Image = p92.sprite.Image;
            ImageLabel.ImageRectOffset = Vector2.new(big.x, big.y);
            ImageLabel.ImageRectSize = Vector2.new(big.size, big.size);
            ImageLabel.ZIndex = 6;
            ImageLabel.Parent = p93;
            local prints = p92.prints;
            local v172 = {
                label = ImageLabel,
                born = p96,
                at = v130 + Vector2.new(p92.printSide * 9, 30) * v109
            };
            table.insert(prints, v172);
        end;

        for i = #p92.prints, 1, -1 do
            local v173 = p92.prints[i];
            local v174 = (p96 - v173.born) / 0.9;
            local v175;

            if v174 >= 1 then
                v173.label:Destroy();
                table.remove(p92.prints, i);
                v175 = i;
            else
                local v176 = v173.at - v105;
                v173.label.Size = UDim2.fromScale(big.size * v109 / v107.X, big.size * v109 / v107.Y);
                v173.label.Position = UDim2.fromScale(0.5 + v176.X / v107.X, 0.5 + v176.Y / v107.Y);
                v173.label.ImageTransparency = v174 * v174;
                v175 = i;
            end;
        end;
    end;

    positionName(p92, v107, v161, v151 * v109 / 2 + v162);
end;

function u4.SetName(p177: any, p178: string?) -- Line: 650
    -- upvalues: Font_new_ret (copy), Color3_fromRGB_ret (copy)
    local nameTag = p177.nameTag;
    local nameShadow = p177.nameShadow;

    if not p178 then
        if nameTag then
            nameTag:Destroy();
            p177.nameTag = nil;
        end;

        if nameShadow then
            nameShadow:Destroy();
            p177.nameShadow = nil;
        end;

        return;
    end;

    if not nameShadow then
        nameShadow = Instance.new("TextLabel");
        nameShadow.Name = "PetNameShadow";
        nameShadow.AnchorPoint = Vector2.new(0.5, 1);
        nameShadow.BackgroundTransparency = 1;
        nameShadow.FontFace = Font_new_ret;
        nameShadow.TextColor3 = Color3_fromRGB_ret;
        nameShadow.TextTransparency = 0.58;
        nameShadow.TextScaled = true;
        nameShadow.ZIndex = 9;
        nameShadow.Parent = p177.sprite.Parent;
        p177.nameShadow = nameShadow;
    end;

    if not nameTag then
        nameTag = Instance.new("TextLabel");
        nameTag.Name = "PetName";
        nameTag.AnchorPoint = Vector2.new(0.5, 1);
        nameTag.BackgroundTransparency = 1;
        nameTag.FontFace = Font_new_ret;
        nameTag.TextColor3 = Color3.new(1, 1, 1);
        nameTag.TextStrokeTransparency = 1;
        nameTag.TextScaled = true;
        nameTag.ZIndex = 10;
        nameTag.Parent = p177.sprite.Parent;
        p177.nameTag = nameTag;
    end;

    if nameShadow.Text ~= p178 then
        nameShadow.Text = p178;
    end;

    nameShadow.Visible = p177.sprite.Visible;

    if nameTag.Text ~= p178 then
        nameTag.Text = p178;
    end;

    nameTag.Visible = p177.sprite.Visible;
end;

function u4.Destroy(p179) -- Line: 700
    if p179.dragon then
        p179.dragon:Destroy();
    end;

    if p179.winter then
        p179.winter.layer:Destroy();
    end;

    if p179.nameShadow then
        p179.nameShadow:Destroy();
    end;

    if p179.nameTag then
        p179.nameTag:Destroy();
    end;

    if p179.aura then
        p179.aura:Destroy();
    end;

    if p179.stick then
        p179.stick:Destroy();
    end;

    for _, v in ipairs(p179.prints) do
        v.label:Destroy();
    end;

    p179.sprite:Destroy();
    local flames = p179.flames;

    if flames then
        flames:Destroy();
    end;
end;

return u4;